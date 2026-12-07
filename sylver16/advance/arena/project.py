"""Infer exact all-even outcomes and certified tail periods from finished blocks."""
import argparse
from math import lcm
from pathlib import Path
import sqlite3
import struct
import zlib

from parity import bits, close, half_gaps


def inferred_period(blob,count,r,top,children):
    """Return (first odd anchor, period in odd steps), or None."""
    if any(c is None for c in children):return None
    period=lcm(*(p for _,p in children))
    earliest=max([3*r+1,5]+[a for a,_ in children])
    stride=(count+7)//8
    data=zlib.decompress(blob)
    if len(data)%(stride+4):raise ValueError('bad block')
    rows={}
    for off in range(0,len(data),stride+4):
        t,=struct.unpack_from('<I',data,off)
        rows[t]=data[off+4:off+4+stride]
    # The r previous odd layers determine all nearby smaller odd options.
    # More distant moves go to pure roots whose P hit would have been recorded.
    for p in range(period,(top+2-earliest)//2+1,period):
        nxt=top-2*p+2
        if nxt-2*r<3:break
        if all(rows.get(top-2*j)==rows.get(top-2*j-2*p) for j in range(r)):
            start=nxt-2*r
            # The recurrence proves the infinite tail. Extend its starting
            # anchor backwards only where the actual recorded rows agree.
            while start>3 and rows.get(start-2)==rows.get(start-2+2*p):
                start-=2
            return start,p
    return None


def project(path,frontier,supplements=()):
    extra_wins={}
    extra_periods={}
    for extra in supplements:
        evidence,tails=project(extra,False)
        for h,v in evidence.items():
            if v is None:continue
            if h in extra_wins and (v==0)!=(extra_wins[h]==0):
                raise ValueError(('disagreeing supplementary outcomes',h))
            extra_wins[h]=v
        for h,t in tails.items():
            if t is not None:
                old=extra_periods.get(h)
                if old is None or t[0]+2*t[1]<old[0]+2*old[1]:
                    extra_periods[h]=t
    with sqlite3.connect(f'{path.resolve().as_uri()}?mode=ro',uri=True,timeout=60) as db:
        (identity,),=db.execute('SELECT domain FROM metadata').fetchall()
        tag,root,top,width=identity.split('/')
        if tag!='parity-v1':raise ValueError(identity)
        root,top=int(root),int(top)
        wins,periods,reason={},{},{}
        keys=sorted((int(h),n,w) for h,n,w in db.execute('SELECT h,n,win FROM blocks'))
        for h,n,w in keys:
            r=h.bit_length()-1
            children={d:close(h,d) for d in bits(h)}
            if not all(ch in wins for ch in children.values()):
                raise ValueError('incomplete dependency prefix')
            if w:
                # An odd anchor greater than w+2F(H+w) always permits w.
                limit=w+2*max(0,close(h,w).bit_length()-1)
                periods[h]=(limit+2,1)
            else:
                blob,=db.execute('SELECT data FROM blocks WHERE h=?',(str(h),)).fetchone()
                periods[h]=inferred_period(blob,n,r,top,[periods[ch] for d,ch in children.items() if d>1])
            even=next((2*d for d,ch in children.items() if wins[ch]==0),None)
            symmetric=bool(h) and 2*h.bit_count()==r+1 and top>=r
            if w:
                wins[h],reason[h]=w,'odd'
            elif even:
                wins[h],reason[h]=even,'even'
            elif (symmetric or periods[h]) and all(wins[ch] is not None for ch in children.values()):
                wins[h],reason[h]=0,'P by symmetry' if symmetric else 'P by period'
            else:wins[h],reason[h]=None,'open'
            if h in extra_wins:
                v=extra_wins[h]
                if wins[h] is None:
                    wins[h],reason[h]=v,'supplementary exact computation'
                elif (wins[h]==0)!=(v==0):
                    raise ValueError(('inconsistent independent bounds',h))
            # A certified stream at a higher bound may start beyond this
            # database. It is valid for use by later groups, but by itself
            # says nothing about unseen early pure odd moves at this group.
            if h in extra_periods:
                t=extra_periods[h]
                old=periods[h]
                if old is None or t[0]+2*t[1]<old[0]+2*old[1]:
                    periods[h]=t
        print(f'Completed {len(keys)} half-semigroups, {sum(p is not None for p in periods.values())} proved tails, '
              f'{sum(w==0 for w in wins.values())} all-even P, {sum(w is None for w in wins.values())} open.')
        if frontier:
            base=half_gaps((8,20,34,43))
            result=[]
            for d in bits(base):
                ch=close(base,d)
                if ch in wins:result.append((2*d,wins[ch],reason[ch]))
                else:
                    w=next((2*v for v in bits(ch) if wins.get(close(ch,v))==0),None)
                    if w:result.append((2*d,w,'even via completed P child'))
            print('Completed fifth moves:',result)
        if root in wins:print('Domain root:',wins[root],reason[root],'tail:',periods[root])
        return wins,periods


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('database',type=Path)
    p.add_argument('--frontier',action='store_true')
    p.add_argument('--supplement',type=Path,nargs='+',default=(),
                   help='reuse certified outcomes and eventual periods from other exact runs')
    a=p.parse_args()
    project(a.database,a.frontier,a.supplement)
