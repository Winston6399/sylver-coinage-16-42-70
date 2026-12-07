"""Continue selected half-semigroups beyond a long prefix, freezing certified child streams."""
from argparse import ArgumentParser
from array import array
from collections import deque
from contextlib import redirect_stdout
import ctypes as C
from hashlib import sha256
from math import lcm
import zlib
import io
import json
from pathlib import Path
import sqlite3
import struct

from extend_one_half import B,D,PB,U,Group,bits,close,half_gaps,project,stored


def recurring_tail(row_ids,radius,first_anchor,last,children):
    """The last radius rows and simultaneous child phase determine the future."""
    if any(p is None for p in children):return None
    multiple=lcm(*(p for _,p in children))
    earliest=max([3*radius+5,first_anchor+2*radius]+[t for t,_ in children])
    for steps in range(multiple,(last+2-earliest)//2+1,multiple):
        start=last+2-2*steps
        if all(row_ids.get(t,0)==row_ids.get(t-2*steps,0)
               for t in range(last-2*(radius-1),last+1,2)):
            # The recorded windows also agree before the repeated future.
            # Push the proven phase backwards only over equal observed rows.
            start-=2*radius
            while start-2>=first_anchor and row_ids.get(start-2,0)==row_ids.get(start-2+2*steps,0):
                start-=2
            return start,steps
    return None


def search(library,seed,goals,limit,reference=None,cycles=False,all_hits=False):
    with sqlite3.connect(seed.resolve().as_uri()+"?mode=ro",uri=True,timeout=120) as db:
        # A completed group is immutable. Release each read lock between
        # queries so another process can append unrelated completed groups.
        tag,base,top,_=db.execute("select domain from metadata").fetchone()[0].split("/")
        base,top=int(base),int(top)
        root=half_gaps(goals[0])
        if tag!="parity-v1" or root&~base or not top<limit or limit%2!=1:
            raise ValueError("incompatible prefix or limit")
        targets=[half_gaps(coins) for coins in goals]
        if any(h&~root for h in targets) or top<=3*(root.bit_length()-1)+3:
            raise ValueError("first target must contain the other gap sets, with a sufficiently long seed")
        with redirect_stdout(io.StringIO()):
            _,periods=project(seed,False)
        headers={int(h):(n,w) for h,n,w in db.execute("select h,n,win from blocks")}
        # At anchors above 3F+3 all odd options preserve their half or are
        # covered by the earlier pure win. Only immediate even children
        # contribute other rows, and those are read at the current anchor.
        keys=set()
        active=set()
        todo=list(targets)
        while todo:
            h=todo.pop()
            if h in keys:continue
            keys.add(h)
            n,w=headers[h]
            cycle=periods.get(h)
            can_read=bool(w and top+2>w+2*max(0,close(h,w).bit_length()-1)
                or not w and cycle and cycle[0]+2*(cycle[1]-1)<=top)
            if not can_read:
                active.add(h)
                todo.extend(close(h,v) for v in bits(h&~2))
        ordered=sorted(keys)
        index={h:k for k,h in enumerate(ordered)}
        lib=C.CDLL(str(library.resolve()))
        lib.set_domain.argtypes=[U,U]
        width=lib.set_domain(root&((1<<64)-1),root>>64)
        if width not in (64,128) or hasattr(lib,'set_column_domain'):
            raise ValueError("expected a 64-bit or sparse 128-bit parity library")
        coords=list(bits(root))
        def pack(h):
            return h if width==64 else sum(1<<j for j,d in enumerate(coords) if h>>d&1)
        lib.get_ideals.argtypes=[U,C.POINTER(U)]
        lib.get_ideals.restype=D
        lib.index_group.argtypes=[C.POINTER(Group)]
        lib.compute_row.argtypes=[C.POINTER(Group),D,D]
        lib.compute_row.restype=C.c_int
        groups=(Group*len(keys))()
        keep=[]
        rings={}
        counts={}
        steady=set()
        row_ids={}
        symbols={}
        def mark(h,t,raw):
            # Compression is lossless. Equality of labels implies equality
            # of the full bit vectors; an empty stream uses label zero.
            if raw:
                val=zlib.compress(raw,1)
                sy=symbols[h]
                row_ids[h][t]=sy.setdefault(val,len(sy)+1)
        for k,h in enumerate(ordered):
            n,w,rows=stored(db,h)
            radius=max(0,h.bit_length()-1)
            stride=(n+7)//8
            stream=(PB*(limit//2+1))()
            keep.append(stream)
            key=pack(h)
            groups[k].h=key
            groups[k].rows=stream
            groups[k].first_win=w
            if h in active:
                rings[h]=deque()
                sample={t:v for t,v in rows.items() if t>=top+2-2*radius}
                counts[h]=stride
                if cycles and not w:
                    row_ids[h]={}
                    symbols[h]={}
                    for t,raw in sample.items():mark(h,t,raw)
            elif w:
                steady.add(h)
                continue
            else:
                start,period=periods[h]
                sample={}
                for t in range(top+2,limit+1,2):
                    rep=start+2*(((t-start)//2)%period)
                    if rep>top or t<start:raise ValueError("incomplete periodic provider")
                    if rep in rows:sample[t]=rows[rep]
                if not sample:continue
            masks=(U*n)()
            if lib.get_ideals(key,masks)!=n:raise ValueError("incorrect ideal count")
            sorted_masks=array('Q',sorted(masks))
            ideals=(U*n).from_buffer(sorted_masks)
            size=1<<(n+n//2).bit_length()
            table=(D*size)()
            groups[k]=Group(key,ideals,n,size-1,table,w,stream)
            lib.index_group(C.byref(groups[k]))
            keep.extend((sorted_masks,ideals,table))
            buffers={}
            for t,raw in sample.items():
                if raw not in buffers:buffers[raw]=(B*stride).from_buffer_copy(raw)
                stream[t//2]=C.cast(buffers[raw],PB)
            keep.append(buffers)
        compare={}
        if reference:
            with sqlite3.connect(reference.resolve().as_uri()+"?mode=ro",uri=True) as other:
                ft,domain,until,_=other.execute("select domain from metadata").fetchone()[0].split("/")
                if ft!="parity-v1" or int(until)<limit or root&~int(domain):raise ValueError("invalid audit range")
                for h in targets:compare[h]=stored(other,h)[2]
        dig=sha256()
        hits={h:headers[h][1] for h in targets if headers[h][1]}
        later_hits={h:[] for h in targets}
        last=top
        for t in range(top+2,limit+1,2):
            for h in ordered:
                if h not in active or h in steady:continue
                k=index[h]
                g=groups[k]
                w=g.first_win
                if w and t>w+2*max(0,close(h,w).bit_length()-1):
                    steady.add(h)
                    continue
                radius=h.bit_length()-1
                ring=rings[h]
                while ring and ring[0][0]<t-2*radius:
                    old,_=ring.popleft()
                    g.rows[old//2]=PB()
                row=(B*counts[h])()
                g.rows[t//2]=C.cast(row,PB)
                count=lib.compute_row(groups,k,t)
                if count<0:raise ValueError(("missing transition",h,t,count))
                if h in row_ids:
                    if g.first_win:
                        del row_ids[h],symbols[h]
                    elif count:mark(h,t,bytes(row))
                if count:ring.append((t,row))
                else:g.rows[t//2]=PB()
            for h in targets:
                g=groups[index[h]]
                ptr=g.rows[t//2]
                raw=C.string_at(ptr,(headers[h][0]+7)//8) if ptr else b''
                if h in compare and raw!=compare[h].get(t,b''):
                    raise ValueError(("reference stream disagrees",h,t))
                dig.update(str(h).encode()+b"/"+struct.pack("<I",t)+raw)
                if g.first_win:hits[h]=g.first_win
                # At t>F all t are in H, so the pure ideal is H. All
                # ideal masks are submasks of H, which is last in sorted order.
                if all_hits and raw:
                    j=headers[h][0]-1
                    if raw[j//8]>>(j%8)&1:later_hits[h].append(t)
            last=t
            if not all_hits and len(hits)==len(targets):break
        cycles_found={}
        if cycles:
            for h in ordered:
                if h not in active:continue
                first=groups[index[h]].first_win
                if first:
                    periods[h]=(first+2*max(0,close(h,first).bit_length()-1)+2,1)
                else:
                    r=h.bit_length()-1
                    children={close(h,d) for d in bits(h&~2)}
                    cycle=recurring_tail(row_ids[h],r,top+2-2*r,last,[periods.get(c) for c in children])
                    if cycle:
                        periods[h]=cycle
                        cycles_found[str(h)]=cycle
        proof={str(h):periods[h] for h in targets if not hits.get(h) and periods.get(h)}
        return dict(seed_top=top,last=last,target_generators=goals,
            **({"odd_wins_after_seed":{str(h):v for h,v in later_hits.items()}} if all_hits else {}),
            certified_no_odd_tail=proof,derived_periods=cycles_found,
            first_odd={str(h):hits.get(h) for h in targets},active_groups=len(active),
            boundary_groups=len(keys-active),active_ideals=sum(headers[h][0] for h in active),
            audited=bool(reference),row_digest=dig.hexdigest())


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("library",type=Path)
    p.add_argument("seed",type=Path)
    p.add_argument("--half",nargs="+",type=int,action="append",required=True)
    p.add_argument("--through",type=int,required=True)
    p.add_argument("--all-hits",action="store_true",help="record every pure odd win in the requested extension")
    p.add_argument("--cycles",action="store_true",help="certify repeated rows at the final anchor")
    p.add_argument("--audit",type=Path)
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args()
    ans=search(a.library,a.seed,a.half,a.through,a.audit,a.cycles,a.all_hits)
    a.out.write_text(json.dumps(ans,indent=2)+"\n")
    print(ans)
