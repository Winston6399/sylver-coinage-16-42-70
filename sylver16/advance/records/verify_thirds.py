"""Generate and independently replay finite P witnesses for opening-16 third moves."""
from argparse import ArgumentParser
import ctypes as C
import csv
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
sys.path[:0]=[str(HERE.parents[1]/'discovery'),str(HERE.parents[1])]
from frontier38 import BYTE16,heights,make_library
from finite_checks import initial_gaps,child_gaps
from verify_cold import Checker


def verify(enumerator,verifier,table,slots):
    with table.open() as src:
        rows=[tuple(map(int,row[:3])) for row in list(csv.reader(src))[1:]]
    if not rows or len(set(rows))!=len(rows):
        raise ValueError('empty or repeated claims')
    roots=set()
    for r,s,m in rows:
        g=initial_gaps((16,r,s))
        if r<2 or r%2 or r%16==0 or s<3 or s%2==0 or m<2 or not (g>>m)&1:
            raise ValueError(('illegal move',r,s,m))
        dest=initial_gaps((16,r,s,m))
        if dest!=child_gaps(g,m) or dest.bit_length()>240:
            raise ValueError(('root out of bounds',r,s,m))
        roots.add(dest)
    lib,storage=make_library(enumerator,[0]+[15]*15,2,slots)
    lib.enumerate_root.argtypes=[C.POINTER(C.c_ubyte),C.c_uint64]
    lib.enumerated_p.restype=C.c_uint64
    lib.export_hints.argtypes=[C.POINTER(C.c_uint64),C.c_uint64]
    lib.export_hints.restype=C.c_uint64
    # Classify large common cones first. Later contained targets return directly.
    for g in sorted(roots,key=int.bit_count,reverse=True):
        if lib.enumerate_root(BYTE16(*heights(g)),2_000_000_000)!=0:
            raise ValueError(('unproven P on ordinary enumeration',hex(g)))
    n=lib.enumerated_p()
    data=(C.c_uint64*n)()
    if lib.export_hints(data,n)!=n:
        raise ValueError('incomplete hints')
    chk=Checker(verifier,bytes(data),22)
    for g in sorted(roots,key=int.bit_count):
        if not chk.p(g):
            raise ValueError(('failed independent strategy replay',hex(g)))
    parents=len(set((r,s) for r,s,m in rows))
    print(len(rows),'replies;',parents,'distinct third moves;',len(roots),'distinct P roots;',
          n,'P hints;',chk.lib.statistic(0),'independently verified P nodes.',flush=True)


if __name__=='__main__':
    p=ArgumentParser(description=__doc__)
    for name in ('enumerator','verifier','table'):
        p.add_argument(name,type=Path)
    p.add_argument('--slots',type=int,default=24)
    a=p.parse_args()
    verify(a.enumerator,a.verifier,a.table,a.slots)
