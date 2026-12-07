"""Check the eight shifted tests by Apéry membership and symmetry."""
from argparse import ArgumentParser
import json
from pathlib import Path
from window76 import apery, member, symmetric

def audit(last):
    checked = 0
    for q in range(17, last+1, 2):
        e = 2*q
        T = (16,20,28,e)
        E = (*T,e+12)
        H = tuple(n//2 for n in E)
        ap = apery(H)
        f = max(ap)-len(ap)
        if f != q+12 or not symmetric(H):
            raise ValueError(("half",q))
        if member(T,e+12):
            raise ValueError(("redundant paired move",q))
        wanted = {s for s in (q-6,q+2,q+4,q+12)}
        wanted |= {2*s for s in wanted}
        observed = set()
        for x in range(2, 2*f+17):
            if member(E,x):
                continue
            checked += 1
            if member((*T,x),e+12):
                continue
            if x in (8,24):
                t = 5 if x==24 else 30 if q==19 else 26
                prior = (16,20,28,x,t)
                if member((*E,x),t) or not all(member(prior,z) for z in (e,e+12)):
                    raise ValueError(("failed fixed transfer",q,x,t))
                continue
            if x%2 and symmetric((*E,x)):
                continue
            observed.add(x)
        if observed != wanted:
            raise ValueError((q,observed-wanted,wanted-observed))
        if any(symmetric((*H,x//2)) for x in wanted if x%2==0):
            raise ValueError(("short even candidate",q))
    return dict(first=17, last=last, rows=(last-17)//2+1, exact_remaining=8,
                legal_options_checked=checked)

if __name__ == "__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("--last",type=int,default=511)
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args()
    if a.last<17 or a.last%2!=1:
        p.error("expected an odd bound at least 17")
    result=audit(a.last)
    a.out.write_text(json.dumps(result,indent=2)+"\n",encoding="utf8")
    print(result)
