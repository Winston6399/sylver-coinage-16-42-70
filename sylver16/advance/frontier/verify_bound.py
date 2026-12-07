"""Recompute a slice of the opening-16 move table from raw game rules."""
import argparse
import ctypes
from pathlib import Path
import sys
from verify_strip import BASE, ROWS, PROJECT
from finite_checks import initial_gaps
sys.path.insert(0,str(PROJECT/"discovery"))
from frontier38 import BYTE16, heights, make_library


def run(library, pairs, expected):
    lib,buffers=make_library(library,[0]+[15]*15,2,26)
    lib.enumerate_root.argtypes=[ctypes.POINTER(ctypes.c_ubyte),ctypes.c_uint64]
    jobs=sorted(((initial_gaps((*BASE,e,t)),e,t) for e,t in pairs),key=lambda x:x[0].bit_count())
    wins=[]
    for g,e,t in jobs:
        if g.bit_length()>240:
            raise ValueError("board exceeds sixteen-column storage")
        status=lib.enumerate_root(BYTE16(*heights(g)),4_000_000_000)
        if status not in (0,1):
            raise ValueError(f"incomplete enumeration at {e},{t}: {status}")
        if status==0:wins.append((e,t))
    if set(wins)!=set(expected):
        raise ValueError(f"unexpected winning moves: {wins}")
    print(f"Checked {len(jobs)} positions; winning pairs {wins}.",flush=True)


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("library",type=Path)
    mode=p.add_mutually_exclusive_group(required=True)
    mode.add_argument("--least-87",action="store_true")
    mode.add_argument("--column",type=int,choices=range(3,54,2))
    a=p.parse_args()
    if a.least_87:
        run(a.library,[(58,t) for t in range(3,88,2)],[(58,87)])
    else:
        run(a.library,[(e,a.column) for e in ROWS],[(82,53)] if a.column==53 else [])

