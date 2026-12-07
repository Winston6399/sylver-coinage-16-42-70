"""Classify an odd fourth move for every even second and odd third after 16."""
from argparse import ArgumentParser
import ctypes as C
import json
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
sys.path[:0]=[str(HERE.parents[1]/'discovery'),str(HERE.parents[1]/'frontier-note'),str(HERE.parents[1])]
from frontier38 import BYTE16,heights,make_library
from finite_checks import initial_gaps,child_gaps
from ledger import minimal
from verify_cold import Checker,key


def reduce_pair(r,s,m):
    if r<2 or r%2 or r%16==0 or s<3 or s%2==0:
        raise ValueError('expected a legal even second and a safe odd third')
    if m<3 or m%2==0:
        raise ValueError('expected a safe odd fourth')
    represented=[True]+[False]*m
    for coin in (16,r,s):
        for n in range(coin,m+1):
            represented[n] |= represented[n-coin]
    if represented[m]:
        return None
    base=initial_gaps((16,m))
    return (r if base>>r&1 else 0,s if base>>s&1 else 0)


def ordinary_replay(library,base,pool,slots):
    lib=C.CDLL(str(library.resolve()))
    word=C.c_uint64
    ptr=C.POINTER(word)
    lib.init_replay.argtypes=[C.POINTER(C.c_ubyte),C.c_void_p,word,C.c_void_p,ptr,word]
    lib.replay_key.argtypes=[ptr]
    lib.replay_key.restype=lib.replayed_nodes.restype=word
    lib.replay_root.argtypes=[ptr,C.c_int]
    labels=(C.c_ubyte*(1<<slots))()
    cache=(word*(1<<22))()
    shape=heights(base)
    if not lib.init_replay(BYTE16(*shape),pool,1<<slots,labels,cache,len(cache)):
        raise ValueError('wide verifier rejected domain')
    def check(g,outcome):
        # Retain the caller-owned verifier storage for the whole replay.
        _=labels,cache
        words=(word*8)(*((g>>(64*i))&((1<<64)-1) for i in range(8)))
        offset=0
        expected=0
        for bound,column in zip(shape,heights(g)):
            expected|=column<<offset
            offset+=bound.bit_length()
        if lib.replay_key(words)!=expected:
            raise ValueError('independent residue-column encodings disagree')
        return lib.replay_root(words,int(outcome==0))
    return check,lib.replayed_nodes


def atlas(enumerator,verifier,m,slots,wide=False):
    base=initial_gaps((16,m))
    if m<3 or m%2==0 or base.bit_length()>(496 if wide else 240):
        raise ValueError('fourth move exceeds the selected verifier domain')
    lib,storage=make_library(enumerator,heights(base),2,slots)
    lib.enumerate_root.argtypes=[C.POINTER(C.c_ubyte),C.c_uint64]
    lib.known_descendant.argtypes=[C.POINTER(C.c_ubyte)]
    lib.enumerated_p.restype=lib.enumerated_nodes.restype=C.c_uint64
    lib.export_hints.argtypes=[C.POINTER(C.c_uint64),C.c_uint64]
    lib.export_hints.restype=C.c_uint64
    # For 3 the sole root has 3 already generated. Its P children are all elementary.
    if lib.enumerate_root(BYTE16(*heights(base)),1_000_000_000) not in (0,1):
        raise ValueError('incomplete ordinary enumeration')
    if wide:
        check,proved=ordinary_replay(verifier,base,storage[-1],slots)
    else:
        n=lib.enumerated_p()
        buf=(C.c_uint64*n)()
        if lib.export_hints(buf,n)!=n:
            raise ValueError('missing hints')
        checker=Checker(verifier,bytes(buf),20)
        checker.lib.check_n_root.argtypes=[C.c_uint64]
        def check(g,v):
            return checker.p(g) if v==0 else checker.lib.check_n_root(key(g))
        def proved():
            return checker.lib.statistic(0)
    evens=[0]+[r for r in range(2,base.bit_length(),2) if base>>r&1]
    odds=[0]+[s for s in range(3,base.bit_length(),2) if base>>s&1]
    outcomes={}
    wins=[]
    core=[]
    for r in evens:
        even_root=child_gaps(base,r) if r else base
        for s in odds:
            g=child_gaps(even_root,s) if s else even_root
            if g not in outcomes:
                b=heights(g)
                v=int(bool(b[2] or b[3])) if not b[2] or not b[3] else lib.known_descendant(BYTE16(*b))
                if v not in (0,1):
                    raise ValueError('unclassified cell')
                if not check(g,v):
                    raise ValueError(('strategy replay failed',m,r,s,v))
                outcomes[g]=v
            if not outcomes[g]:
                wins.append((r,s))
                if r and s and len(minimal((16,m,r,s)))==4:
                    core.append((r,s))
    return dict(fourth=m,F=base.bit_length()-1,even_classes=evens,odd_classes=odds,
                cells=len(evens)*len(odds),distinct_boards=len(outcomes),
                p_cells=wins,four_minimal_generators=core,enumerated_boards=lib.enumerated_nodes(),
                independent_P_nodes=proved())


if __name__=='__main__':
    p=ArgumentParser(description=__doc__)
    p.add_argument('enumerator',type=Path)
    p.add_argument('verifier',type=Path)
    p.add_argument('fourth',type=int)
    p.add_argument('output',type=Path)
    p.add_argument('--wide',action='store_true')
    p.add_argument('--slots',type=int,default=21)
    a=p.parse_args()
    row=atlas(a.enumerator,a.verifier,a.fourth,a.slots,a.wide)
    a.output.write_text(json.dumps(row)+'\n',encoding='utf-8')
    print(row['fourth'],row['cells'],row['distinct_boards'],len(row['p_cells']),
          len(row['four_minimal_generators']),row['independent_P_nodes'],flush=True)
