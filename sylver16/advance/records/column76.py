"""Recover and independently replay all fifth moves after 16,40,76,w."""
from argparse import ArgumentParser
import ctypes as C
import json
from pathlib import Path
from fourth_atlas import BYTE16, heights, initial_gaps, child_gaps, make_library, ordinary_replay


def column(enumerator, verifier, w, slots, base=(16,40,76)):
    coins=(*base,w)
    g=initial_gaps(coins)
    shape=heights(g)
    if w<3 or not w%2 or g.bit_length()>496 or sum(x.bit_length() for x in shape)>64:
        raise ValueError("unsupported ordinary board")
    lib,storage=make_library(enumerator,shape,2,slots)
    lib.enumerate_root.argtypes=[C.POINTER(C.c_ubyte), C.c_uint64]
    lib.known_descendant.argtypes=[C.POINTER(C.c_ubyte)]
    lib.enumerated_nodes.restype=C.c_uint64
    result=lib.enumerate_root(BYTE16(*shape),12_000_000_000)
    if result not in (0,1):
        raise ValueError(("ordinary enumeration incomplete",w))
    check,nodes=ordinary_replay(verifier,g,storage[-1],slots)
    wins=[]
    for m in range(2,g.bit_length()):
        if not g>>m & 1:
            continue
        child=child_gaps(g,m)
        dims=heights(child)
        v=int(bool(dims[2] or dims[3])) if not dims[2] or not dims[3] else lib.known_descendant(BYTE16(*dims))
        if v not in (0,1) or not check(child,v):
            raise ValueError(("independent replay disagrees",w,m,v))
        if not v:
            wins.append(m)
    if bool(wins)!=bool(result):
        raise ValueError(("inconsistent root",w))
    return dict(coins=coins,winning=wins,legal=g.bit_count()-1,F=g.bit_length()-1,
                enumerated=lib.enumerated_nodes(),replayed_P=nodes())


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    for name in ("enumerator","verifier","out_dir"):
        p.add_argument(name,type=Path)
    p.add_argument("odds",type=int,nargs="+")
    p.add_argument("--slots",type=int,default=25)
    p.add_argument("--pair40",action="store_true",help="classify the three-move board 16,40,w")
    a=p.parse_args()
    for w in a.odds:
        base=(16,40) if a.pair40 else (16,40,76)
        row=column(a.enumerator,a.verifier,w,a.slots,base)
        (a.out_dir/f"{base[-1]}-column-{w}.json").write_text(json.dumps(row,indent=2)+"\n",encoding="utf8")
        print(row,flush=True)
