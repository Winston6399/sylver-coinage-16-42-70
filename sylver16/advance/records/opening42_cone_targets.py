"""Transfer complete ordinary cones onto the high odd opening branches."""
from argparse import ArgumentParser
from pathlib import Path
import ctypes as C
import json
from fourth_atlas import BYTE16,heights,initial_gaps,make_library,ordinary_replay
from fixed76_lookup import adjoin,indices


def targets(y):
    for q in (123,131,139):
        g=initial_gaps((16,42,q))
        f=g.bit_length()-1
        for m in indices(g&~2):
            child=adjoin(g,m)
            if child>>y&1:
                yield (q,m,y),adjoin(child,y)
        after=adjoin(g,f)
        for x in indices(after&~2):
            child=adjoin(after,x)
            if (adjoin(g,x)>>f&1) and (child>>y&1):
                yield (q,f,x,y),adjoin(child,y)


def column(enum,verifier,y,slots):
    g=initial_gaps((16,42,y))
    shape=heights(g)
    if g.bit_length()>496 or sum(a.bit_length() for a in shape)>64:
        raise ValueError('unsupported cone')
    lib,storage=make_library(enum,shape,2,slots)
    lib.enumerate_root.argtypes=[C.POINTER(C.c_ubyte),C.c_uint64]
    lib.known_descendant.argtypes=[C.POINTER(C.c_ubyte)]
    lib.enumerated_nodes.restype=C.c_uint64
    if lib.enumerate_root(BYTE16(*shape),12_000_000_000) not in (0,1):
        raise ValueError(('incomplete cone',y))
    verify,nodes=ordinary_replay(verifier,g,storage[-1],slots)
    wins=[]
    checked={}
    for moves,board in targets(y):
        if board & ~g:
            raise ValueError(('not a descendant',moves))
        if board not in checked:
            v=lib.known_descendant(BYTE16(*heights(board)))
            if v not in (0,1) or not verify(board,v):
                raise ValueError(('invalid outcome',moves,v))
            checked[board]=v
        if checked[board]==0:
            wins.append(moves)
    return dict(anchor=y,distinct_targets=len(checked),enumerated=lib.enumerated_nodes(),
                replayed_P=nodes(),winning=wins)


if __name__=='__main__':
    p=ArgumentParser(description=__doc__)
    p.add_argument('enum',type=Path)
    p.add_argument('verifier',type=Path)
    p.add_argument('out',type=Path)
    p.add_argument('odds',type=int,nargs='+')
    p.add_argument('--slots',type=int,default=25)
    a=p.parse_args()
    rows=[]
    for y in a.odds:
        row=column(a.enum,a.verifier,y,a.slots)
        rows.append(row)
        a.out.write_text(json.dumps(rows,indent=2)+'\n',encoding='utf8')
        print(y,row['distinct_targets'],len(row['winning']),[v for v in row['winning'] if len(v)==4],flush=True)
