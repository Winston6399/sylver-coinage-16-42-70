"""Classify many odd moves of (16,20,28) in a single ordinary finite enumeration."""
from argparse import ArgumentParser
import ctypes as C
import json
from pathlib import Path

from fourth_atlas import BYTE16,heights,make_library,initial_gaps,child_gaps

BASE=(16,20,28)
LANES=tuple((((1<<(16*127))-1)//65535)<<r for r in range(16))


def columns(gaps):
    if gaps.bit_length()>2032:raise ValueError('board beyond the ordinary column limit')
    return tuple((gaps&lane).bit_count() for lane in LANES)


def sweep(library,m,slots):
    root=initial_gaps((*BASE,m))
    shape=columns(root)
    if m<3 or m%2!=1:
        raise ValueError('unsupported odd anchor')
    lib,storage=make_library(library,shape,2,slots)
    if not hasattr(lib,'maximum_frobenius') or lib.maximum_frobenius()<root.bit_length()-1:
        raise ValueError('build the current ordinary enumerator')
    lib.enumerate_root.argtypes=[C.POINTER(C.c_ubyte),C.c_uint64]
    lib.known_descendant.argtypes=[C.POINTER(C.c_ubyte)]
    lib.enumerated_nodes.restype=lib.enumerated_p.restype=C.c_uint64
    if lib.enumerate_root(BYTE16(*shape),12_000_000_000) not in (0,1):
        raise ValueError('ordinary cone incomplete')
    def outcome(g):
        v=lib.known_descendant(BYTE16(*columns(g)))
        if v not in (0,1):raise ValueError('board outside the completed cone')
        return v
    rows={}
    for t in range(3,m+1,2):
        g=initial_gaps((*BASE,t))
        if g>>m&1:continue
        if not outcome(g):
            rows[t]=['P',None]
            continue
        w=next(x for x in range(2,g.bit_length()) if g>>x&1 and not outcome(child_gaps(g,x)))
        rows[t]=['N',w]
    return dict(anchor=m,root_F=root.bit_length()-1,nodes=lib.enumerated_nodes(),
                P_nodes=lib.enumerated_p(),rows=rows)


if __name__=='__main__':
    p=ArgumentParser(description=__doc__)
    p.add_argument('library',type=Path)
    p.add_argument('anchor',type=int)
    p.add_argument('--slots',type=int,required=True)
    p.add_argument('--out',type=Path,required=True)
    a=p.parse_args()
    row=sweep(a.library,a.anchor,a.slots)
    a.out.write_text(json.dumps(row)+'\n')
    print(a.anchor,row['nodes'],'winning odd moves',[t for t,v in row['rows'].items() if v[0]=='P'])
