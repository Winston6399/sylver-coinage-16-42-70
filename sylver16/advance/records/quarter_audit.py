"""Check the 5g cover on every symmetric numerical semigroup of small positive genus."""
from argparse import ArgumentParser
from itertools import product
from pathlib import Path
import json
from window76 import member,symmetric
from harvest_odd import generators


def quarters(g):
    f=2*g-1
    for sides in product((False,True),repeat=g-1):
        gaps={f}
        gaps.update(f-i if b else i for i,b in enumerate(sides,1))
        if any(i not in gaps and d-i not in gaps for d in gaps for i in range(1,d)):
            continue
        yield gaps,generators(sum(1<<d for d in gaps))


def check(gmax,qmax):
    total=0
    rows=0
    options=0
    by_genus={}
    for g in range(1,gmax+1):
        count=0
        for gaps,k in quarters(g):
            count+=1
            f=2*g-1
            base=tuple(4*c for c in k)
            for q in range(3,qmax+1,2):
                if q in gaps:
                    continue
                rows+=1
                board=(*base,2*q)
                listed={4*d for d in gaps}
                for d in gaps:
                    for s in (q-2*d,q+2*d):
                        listed.update((s,2*s))
                if len(listed)!=5*g:
                    raise ValueError(("duplicate labels",k,q))
                # Includes the full even gap range and an extra period of residues.
                for m in range(2,2*(q+2*f)+1+16):
                    if member(board,m):
                        continue
                    options+=1
                    if m in listed or member((*base,m),2*q):
                        continue
                    if m%2 and symmetric((*board,m)):
                        continue
                    raise ValueError(("missed non-restoring option",k,q,m))
        by_genus[g]=count
        total+=count
    return dict(max_genus=gmax,max_odd_parameter=qmax,quarters=total,counts=by_genus,
                rows=rows,legal_moves_checked=options)


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("--genus",type=int,default=8)
    p.add_argument("--max-q",type=int,default=61)
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args()
    result=check(a.genus,a.max_q)
    a.out.write_text(json.dumps(result,indent=2)+"\n",encoding="utf8")
    print(result)
