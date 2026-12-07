"""Independently replay all odd attempts on an even position, up to a given anchor."""
from argparse import ArgumentParser
from array import array
import ctypes as C
from functools import cache
import json
from math import gcd
import mmap
from pathlib import Path
import sqlite3
import struct
import tempfile
import time
import zlib

U, D, B = C.c_uint64, C.c_uint32, C.c_ubyte
PB = C.POINTER(B)


class Group(C.Structure):
    _fields_ = [('h', U), ('ideals', C.POINTER(U)), ('size', D), ('mask', D),
                ('index', C.POINTER(D)), ('first_win', D), ('rows', C.POINTER(PB))]


class MappedTables:
    """Back index tables with temporary files, so the OS can evict cold pages."""
    def __init__(self,folder):
        self.folder=folder
        self.files=[]
        self.block=None
        self.offset=0

    def allocate(self,ctype,count):
        length=C.sizeof(ctype)*count
        if self.block is None or self.offset+length>len(self.block):
            f=tempfile.TemporaryFile(dir=self.folder)
            f.truncate(max(64<<20,length))
            self.block=mmap.mmap(f.fileno(),0)
            self.files.append((f,self.block))
            self.offset=0
        view=(ctype*count).from_buffer(self.block,self.offset)
        self.offset=(self.offset+length+7)&~7
        return view


def bits(n):
    while n:
        b=n & -n
        yield b.bit_length()-1
        n-=b


def half_gaps(coins,limit=127):
    if min(coins)<1 or gcd(*coins)!=1:
        raise ValueError('the even half must have positive generators and gcd one')
    members={0}
    for n in range(1,limit+1+min(coins)):
        if any(n-c in members for c in coins):members.add(n)
    if not all(v in members for v in range(limit+1,limit+1+min(coins))):
        raise ValueError(f'half Frobenius number exceeds {limit}')
    return sum(1<<n for n in range(limit+1) if n not in members)


def close(g,m):
    for k in range(m,g.bit_length()):
        if not (g>>(k-m))&1:g &= ~(1<<k)
    return g


def groups_of(root):
    todo=[root]
    known={root}
    while todo:
        h=todo.pop()
        for d in bits(h):
            new=close(h,d)
            if new not in known:
                known.add(new)
                todo.append(new)
    return sorted(known)


@cache
def direct(g):
    return not any(direct(close(g,m)) for m in bits(g & ~2))


def direct_check(h,i,t,result):
    if any(not ((i>>a | i>>(n-t-a))&1)
           for n in bits(h) if n>=t for a in range(n-t+1)):
        return 0
    gaps=sum(1<<(2*x) for x in bits(h))
    gaps+=sum(1<<(2*x+t) for x in bits(i))+sum(1<<m for m in range(1,t,2))
    if direct(gaps)!=result:raise ValueError(('profile mismatch',h,i,t,gaps,result))
    return 1


def run(library,coins,top,control=False,report=None,database=None,backing=None,prioritize=(),seed_database=None,borrow_database=None):
    lib=C.CDLL(str(library.resolve()))
    lib.get_ideals.argtypes=[U,C.POINTER(U)]
    lib.get_ideals.restype=D
    lib.index_group.argtypes=[C.POINTER(Group)]
    lib.index_group.restype=None
    lib.compute_row.argtypes=[C.POINTER(Group),D,D]
    lib.compute_row.restype=C.c_int
    columns=hasattr(lib,'set_column_domain')
    width=lib.set_column_domain() if columns else 128
    root=half_gaps(coins,width-1)
    if columns:
        if root>>8&1:raise ValueError('column indexing requires 8 in the even half')
        field=(width-1).bit_length()
    else:
        lib.set_domain.argtypes=[U,U]
        width=lib.set_domain(root&((1<<64)-1),root>>64)
    if not width:raise ValueError('root exceeds the selected native coordinate format')
    positions=list(bits(root))
    def coords(h):
        if columns:
            ends=list(bits(h&~(h>>8)))
            return sum(v<<(field*(7-len(ends)+j)) for j,v in enumerate(ends))
        return h if width==64 else sum(1<<j for j,v in enumerate(positions) if (h>>v)&1)
    def expand(x):
        if columns:
            ends=[(x>>shift)&(width-1) for shift in range(0,7*field,field)]
            return sum(1<<n for v in ends if v for n in range(v,0,-8))
        return x if width==64 else sum(1<<positions[j] for j in bits(x))
    db=None
    seed=None
    donors=[]
    sources={}
    unavailable=set()
    if borrow_database:
        if control:raise ValueError('control checks require a fresh search')
        paths=[borrow_database] if isinstance(borrow_database,Path) else borrow_database
        for path in paths:
            donor=sqlite3.connect(f'{path.resolve().as_uri()}?mode=ro',uri=True,timeout=2)
            donors.append(donor)
            try:
                tag,_,coverage,_=donor.execute('SELECT domain FROM metadata').fetchone()[0].split('/')
                available=donor.execute('SELECT h FROM blocks').fetchall()
            except sqlite3.OperationalError as err:
                if err.sqlite_errorcode not in (sqlite3.SQLITE_BUSY,sqlite3.SQLITE_LOCKED):raise
                continue
            if tag!='parity-v1' or int(coverage)<top:
                raise ValueError(f'{path}: borrowed blocks must cover the requested odd range')
            for (raw,) in available:
                h=int(raw)
                if not h&~root:sources.setdefault(h,donor)
    if seed_database:
        if control:raise ValueError('control checks require a fresh search')
        seed=sqlite3.connect(f'{seed_database.resolve().as_uri()}?mode=ro',uri=True,timeout=60)
        tag,seed_root,seed_top,_=seed.execute('SELECT domain FROM metadata').fetchone()[0].split('/')
        seed_top=int(seed_top)
        if tag!='parity-v1' or root&~int(seed_root) or seed_top>=top:
            raise ValueError('seed must contain the selected domain at a smaller odd bound')
    if database:
        db=sqlite3.connect(database)
        db.execute('CREATE TABLE IF NOT EXISTS metadata (domain TEXT PRIMARY KEY)')
        config=f'parity-v1/{root}/{top}/{width}'
        with db:
            if not db.execute('SELECT 1 FROM metadata').fetchone():
                db.execute('INSERT INTO metadata VALUES (?)',(config,))
            if db.execute('SELECT domain FROM metadata').fetchall()!=[(config,)]:
                raise ValueError('checkpoint domain or bound mismatch')
            db.execute('CREATE TABLE IF NOT EXISTS blocks (h TEXT PRIMARY KEY, n INTEGER, win INTEGER, data BLOB)')
    halves=groups_of(root)
    groups=(Group*len(halves))()
    for j,h in enumerate(halves):groups[j].h=coords(h)
    options={}
    for move in prioritize:
        if move<2 or move%2 or not (root>>(move//2))&1:raise ValueError(f'illegal even move {move}')
        options[close(root,move//2)]=move
    targets=list(options)
    # A subset of the gaps of a priority root has every dependency inside
    # the same subset. Numeric ordering within each block remains topological.
    order=sorted(range(len(halves)),key=lambda j:next(
        (i for i,target in enumerate(targets) if not halves[j]&~target),len(targets)))
    mapped=MappedTables(backing) if backing else None
    retained=[]
    total=checked=0
    start=time.monotonic()
    for seq,k in enumerate(order):
        h=halves[k]
        coordinate=coords(h)
        count=lib.get_ideals(coordinate,None)
        masks=(U*count)()
        if lib.get_ideals(coordinate,masks)!=count:raise ValueError('ideal count mismatch')
        # A subset is smaller as an unsigned integer, giving topological order.
        ordered=array('Q',sorted(masks))
        if len(ordered)!=count or ordered[-1]!=coordinate or any(a>=b for a,b in zip(ordered,ordered[1:])):
            raise ValueError('invalid ideal order')
        if mapped:
            masks=mapped.allocate(U,count)
            C.memmove(masks,ordered.buffer_info()[0],8*count)
        else:masks=(U*count).from_buffer(ordered)
        size=1<<(count+count//2).bit_length()
        table=mapped.allocate(D,size) if mapped else (D*size)()
        rows=(PB*(top//2+1))()
        groups[k]=Group(coordinate,masks,count,size-1,table,0,rows)
        group=groups[k]
        lib.index_group(C.byref(group))
        saved=[]
        retained.append((masks,table,rows,saved))
        total+=count
        stride=(count+7)//8
        previous=db.execute('SELECT n,win,data FROM blocks WHERE h=?',(str(h),)).fetchone() if db else None
        reusable=None
        if not previous and h in sources and sources[h] not in unavailable:
            try:
                reusable=sources[h].execute('SELECT n,win,data FROM blocks WHERE h=?',(str(h),)).fetchone()
            except sqlite3.OperationalError as err:
                if err.sqlite_errorcode not in (sqlite3.SQLITE_BUSY,sqlite3.SQLITE_LOCKED):raise
                unavailable.add(sources[h])
        inherited=None
        if seed and not (previous or reusable):
            inherited=seed.execute('SELECT n,win,data FROM blocks WHERE h=?',(str(h),)).fetchone()
            if not inherited:raise ValueError(('missing completed seed block',h))
        loaded=previous or reusable or inherited
        if loaded and not control:
            length,win,blob=loaded
            if length!=count:raise ValueError('checkpoint ideal count mismatch')
            group.first_win=win if win<=top else 0
            data=zlib.decompress(blob)
            if len(data)%(stride+4):raise ValueError('truncated group data')
            for offset in range(0,len(data),stride+4):
                t,=struct.unpack_from('<I',data,offset)
                if t>top:continue
                if mapped:
                    row=mapped.allocate(B,stride)
                    C.memmove(row,data[offset+4:offset+4+stride],stride)
                else:row=(B*stride).from_buffer_copy(data,offset+4)
                rows[t//2]=C.cast(C.addressof(row),PB)
                saved.append(row)
        # Compressing an ambient gap domain preserves integer order on
        # every subset. The ideal indices in this block therefore survive
        # restriction to a subdomain, including records made by another DLL.
        begin=seed_top+2 if inherited else 3
        for t in (() if (previous or reusable) and not control else range(begin,top+1,2)):
            if group.first_win and t>group.first_win+2*(h.bit_length()-1) and not control:
                break
            row=(B*stride)()
            rows[t//2]=C.cast(C.addressof(row),PB)
            n=lib.compute_row(groups,k,t)
            if n<0:raise ValueError(('invalid child',k,h,t,n))
            if control:
                for j,i in enumerate(ordered):
                    checked+=direct_check(h,expand(i),t,bool(row[j//8]>>(j%8)&1))
            if n:
                if mapped:
                    dest=mapped.allocate(B,stride)
                    C.memmove(dest,row,stride)
                    row=dest
                    rows[t//2]=C.cast(C.addressof(row),PB)
                saved.append(row)
            else:
                rows[t//2]=PB()
        if db and not previous:
            data=b''.join(struct.pack('<I',t)+C.string_at(rows[t//2],stride)
                          for t in range(3,top+1,2) if rows[t//2])
            db.execute('INSERT INTO blocks VALUES (?,?,?,?)',(str(h),count,group.first_win,zlib.compress(data,1)))
            if seq%25==0 or h in options:db.commit()
        if seq%250==0 or seq+1==len(halves) or h in options:
            result=dict(half=h,groups=seq+1,total_groups=len(halves),profiles=total,
                        through=top,first_odd=group.first_win or None,
                        controls=checked,seconds=round(time.monotonic()-start,2))
            if h in options:result['even_move']=options[h]
            if report:report(result)
    if db:
        db.commit()
        db.close()
    if seed:seed.close()
    for donor in donors:donor.close()
    return result


if __name__=='__main__':
    p=ArgumentParser(description=__doc__)
    p.add_argument('library',type=Path)
    p.add_argument('half_generators',type=int,nargs='+')
    p.add_argument('--through',type=int,required=True)
    p.add_argument('--control',action='store_true',help='check every legal profile by ordinary minimax (small cases)')
    p.add_argument('--log',type=Path)
    p.add_argument('--database',type=Path,help='save completed half-semigroups and resume by exact domain')
    p.add_argument('--backing',type=Path,help='directory for discardable memory-mapped working tables')
    p.add_argument('--prioritize',type=int,nargs='+',default=(),help='compute the descendants of these actual even moves first')
    p.add_argument('--from-database',type=Path,help='extend completed blocks from a lower bound in an enclosing domain')
    p.add_argument('--borrow-database',type=Path,action='append',help='reuse completed blocks through at least the requested bound; repeat for additional sources')
    a=p.parse_args()
    if a.through<3 or a.through%2==0:p.error('expected an odd bound at least 3')
    def record(row):
        line=json.dumps(row)
        print(line,flush=True)
        if a.log:
            with a.log.open('a',encoding='utf-8') as out:print(line,file=out)
    run(a.library,a.half_generators,a.through,a.control,record,a.database,a.backing,a.prioritize,a.from_database,a.borrow_database)
