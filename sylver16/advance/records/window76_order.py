"""Compute the exact stabilization threshold of all fifth-move comparisons."""
from argparse import ArgumentParser
from itertools import permutations
from pathlib import Path
import json

from gluing_threshold import gaps_of
from window76 import apery, member


K=(4,10,19)
BASE=tuple(4*x for x in K)
GAPS=gaps_of(K)
SIGNED=sorted(GAPS|{-d for d in GAPS})
FORMS=([(0,x) for x in (52,68,84,100)]+
       [(1,2*u) for u in SIGNED]+[(2,4*u) for u in SIGNED])


def stable_edge(x,y):
    a,b=x
    c,d=y
    if a==0:
        return c!=1 and member((*K,b//4),d//4)
    if a==1 and c==1:
        return (d-b)%4==0 and member(K,(d-b)//4)
    if a==1 and c==2:
        return member(K,d//4-b//2)
    if a==2 and c==2:
        return member(K,(d-b)//4)
    return False


def possible(y,x=None,first=83):
    """Whether at least one odd q >= first permits this representation."""
    assert first>=83 and first%2
    fixed=x is not None and x[0]==0
    residues=apery((*BASE,x[1]) if fixed else BASE)
    moving=x is not None and not fixed
    a,b=x if moving else (0,0)
    # Every target is at most 2q+100. A moving x is at least q-50.
    # For q >= 83, 4q > 2q+100 and 9(q-50) > 2q+100.
    for j in (0,1):
        for k in range(9 if moving else 1):
            A=y[0]-2*j-k*a
            B=y[1]-k*b
            for q in range(first,first+16,2):
                z=A*q+B
                least=residues[z%16]
                if least is not None and (A>0 or z>=least):
                    return True
    return False


def direct(q):
    moves=[a*q+b for a,b in FORMS]
    root=(*BASE,2*q)
    assert len(set(moves))==len(moves) and all(not member(root,m) and m>1 for m in moves)
    return {(x,y) for x,y in permutations(range(len(moves)),2)
            if member((*root,moves[x]),moves[y])}


def verify():
    assert all(not possible(y) for y in FORMS)
    edges={(i,j) for i,j in permutations(range(len(FORMS)),2)
           if stable_edge(FORMS[i],FORMS[j])}
    # Each true case in stable_edge supplies a representation for all q.
    # Test all other comparisons by exact progression arithmetic.
    for i,j in permutations(range(len(FORMS)),2):
        if (i,j) not in edges:
            assert not possible(FORMS[j],FORMS[i]), (FORMS[i],FORMS[j])
    for q in range(83,260,2):
        assert direct(q)==edges, q
    before=direct(81)
    extra=[(FORMS[i],FORMS[j]) for i,j in sorted(before-edges)]
    assert extra==[((1,-50),(1,12))] and not edges-before
    return dict(first_odd=83,count=len(edges),forms=FORMS,edges=sorted(edges),
                extra_at_81=extra,direct_rows=len(range(83,260,2)))


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args()
    result=verify()
    a.out.write_text(json.dumps(result,separators=(",",":"))+"\n",encoding="utf8")
    print("stable from",result["first_odd"],"strict comparisons",result["count"])
