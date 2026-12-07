"""Find and prove all winning third moves after 16 and one fixed odd reply."""
from argparse import ArgumentParser
import ctypes as C
import json
from pathlib import Path

from fourth_atlas import BYTE16,heights,make_library,ordinary_replay,initial_gaps,child_gaps


if __name__=='__main__':
    p=ArgumentParser(description=__doc__)
    p.add_argument('enumerator',type=Path)
    p.add_argument('verifier',type=Path)
    p.add_argument('second',type=int)
    p.add_argument('--slots',type=int,required=True)
    p.add_argument('--out',type=Path,required=True)
    p.add_argument('--save-hints',type=Path)
    p.add_argument('--workers',type=int,default=1)
    a=p.parse_args()
    m=a.second
    if m<3 or m%2==0:raise ValueError('expected a safe odd second')
    g=initial_gaps((16,m))
    shape=heights(g)
    if g.bit_length()>496 or max(shape)>31 or sum(x.bit_length() for x in shape)>64:
        raise ValueError('out of domain')
    lib,storage=make_library(a.enumerator,shape,2,a.slots)
    lib.enumerate_root.argtypes=[C.POINTER(C.c_ubyte),C.c_uint64]
    lib.known_descendant.argtypes=[C.POINTER(C.c_ubyte)]
    lib.enumerated_nodes.restype=lib.enumerated_p.restype=C.c_uint64
    parent=lib.enumerate_root(BYTE16(*shape),8_000_000_000)
    if parent not in (0,1):raise ValueError(('incomplete root',lib.enumerated_nodes(),lib.enumerated_p()))
    options=[]
    for n in range(2,g.bit_length()):
        if not (g>>n)&1:continue
        child=child_gaps(g,n)
        b=heights(child)
        result=int(bool(b[2] or b[3])) if not b[2] or not b[3] else lib.known_descendant(BYTE16(*b))
        if result not in (0,1):raise ValueError('unknown child')
        options.append((child,result,n))
    wins=[n for _,v,n in options if not v]
    if bool(wins)!=bool(parent):raise ValueError('inconsistent root')
    row=dict(coins=[16,m],legal=len(options),winning_moves=wins,F=g.bit_length()-1,
             enumerated_boards=lib.enumerated_nodes(),enumerated_P=lib.enumerated_p(),replayed=False)
    print(row,flush=True)
    a.out.with_suffix('.candidate.json').write_text(json.dumps(row)+'\n',encoding='utf-8')
    if a.save_hints:
        temp=a.save_hints.with_suffix('.partial')
        with temp.open('wb') as stream:
            stream.write(memoryview(storage[-1]).cast('B'))
        temp.replace(a.save_hints)
    check,verified=ordinary_replay(a.verifier,g,storage[-1],a.slots)
    def replay(option):
        child,v,n=option
        if not check(child,v):raise ValueError(('independent proof incomplete',n))
    ordered=sorted(options,key=lambda opt:opt[0].bit_count())
    if a.workers==1:
        for option in ordered: replay(option)
    else:
        from concurrent.futures import ThreadPoolExecutor
        if not hasattr(C.CDLL(str(a.verifier.resolve())),'concurrent_replay'):
            raise ValueError('parallel replay requires THREAD_REPLAY')
        with ThreadPoolExecutor(a.workers) as pool:
            list(pool.map(replay,ordered))
    row.update(replayed=True,verified_P=verified())
    a.out.write_text(json.dumps(row)+'\n',encoding='utf-8')
    print(row,flush=True)
