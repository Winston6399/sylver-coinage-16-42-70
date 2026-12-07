"""Audit the type-two game reduction on all numerical semigroups of bounded genus."""
from argparse import ArgumentParser
from itertools import combinations
import json
from pathlib import Path
from harvest_odd import generators
from window76 import member, symmetric, apery

def audit(gmax, qmax):
    counts={}
    rows=0
    options=0
    for g in range(2,gmax+1):
        counts[g]=0
        for ds in combinations(range(1,2*g),g):
            D=set(ds)
            F=ds[-1]
            if any(x not in D and d-x not in D for d in ds for x in range(1,d)):
                continue
            pf=[a for a in ds if all(d<=a or d-a in D for d in ds)]
            if len(pf)!=2:
                continue
            counts[g]+=1
            a,_=pf
            c=F-a
            k=tuple(generators(sum(1<<d for d in ds)))
            B=[u for u in range(c-F,F+1) if member(k,F-u) and not member(k,c-u)]
            if len(B)!=a+1:
                raise ValueError(("shift count",ds,B))
            fixed=[4*d for d in ds if not member((*k,d),c)]
            base=tuple(4*v for v in k)
            for q in range(F+1+(F%2),qmax+1,2):
                T=(*base,2*q)
                y=2*q+4*c
                E=(*T,y)
                h=tuple(v//2 for v in E)
                ap=apery(h)
                if member(T,y) or max(ap)-len(ap)!=q+2*F or not symmetric(h):
                    raise ValueError(("pair model",ds,q))
                listed=set(fixed)
                for u in B:
                    listed.update((q+2*u,2*(q+2*u)))
                for x in range(2,2*(q+2*F)+18):
                    if member(E,x):
                        continue
                    options+=1
                    if x in listed or member((*T,x),y) or (x%2 and symmetric((*E,x))):
                        continue
                    raise ValueError(("uncovered option",ds,q,x))
                rows+=1
    return dict(max_genus=gmax,max_odd_parameter=qmax,semigroups=sum(counts.values()),
                by_genus=counts,rows=rows,legal_moves_checked=options)

if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("--genus",type=int,default=9)
    p.add_argument("--max-q",type=int,default=65)
    p.add_argument("--out",type=Path,required=True)
    ar=p.parse_args()
    result=audit(ar.genus,ar.max_q)
    ar.out.write_text(json.dumps(result,indent=2)+"\n",encoding="utf8")
    print(result)
