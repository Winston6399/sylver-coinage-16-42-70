"""Independently enumerate the 76 reduction by shortest paths in residue classes."""
from argparse import ArgumentParser
from heapq import heappop, heappush
from functools import lru_cache
from math import gcd
import json
from pathlib import Path

BASE=(16,40,76)
FIXED=(52,68,84,100)
OLD={4:6,8:14,12:14,20:34,24:10,28:34,36:50,44:30,60:82}


@lru_cache(maxsize=4096)
def apery(coins):
    mod=min(coins)
    dist=[None]*mod
    dist[0]=0
    queue=[(0,0)]
    while queue:
        n,r=heappop(queue)
        if dist[r]!=n:
            continue
        for c in coins:
            k=(r+c)%mod
            if dist[k] is None or n+c<dist[k]:
                dist[k]=n+c
                heappush(queue,(n+c,k))
    return tuple(dist)


def member(coins,n):
    a=apery(coins)
    w=a[n%len(a)]
    return w is not None and n>=w


def symmetric(coins):
    a=apery(coins)
    f=max(a)-len(a)
    genus=sum((v-r)//len(a) for r,v in enumerate(a))
    return 2*genus==f+1


def scan(q):
    root=(*BASE,2*q)
    gaps=[i for i in range(1,26) if not member((4,10,19),i)]
    expected=set(FIXED)
    for d in gaps:
        for s in (q-2*d,q+2*d):
            expected.update((s,2*s))
    residual=set()
    for m in range(2,2*q+113):
        if member(root,m):
            continue
        if m%4==0:
            if m in OLD:
                replies=[OLD[m]]
                replies.extend({28:[38],36:[58],44:[66],60:[54,74]}.get(m,[]))
                if not any(not member((*root,m),t) and member((*BASE,m,t),2*q) for t in replies):
                    raise ValueError(("fixed transfer",q,m,replies))
                continue
        elif member((*BASE,m),2*q):
            continue
        elif m%2 and symmetric((*root,m)):
            continue
        residual.add(m)
    if (q>=55 and len(expected)!=56) or residual-expected or (q>=77 and residual!=expected):
        raise ValueError((q,expected-residual,residual-expected))
    return len(residual)


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("--max-q",type=int,default=255)
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args()
    qs=list(range(43,a.max_q+1,2))
    if not qs:
        p.error("max-q must be at least 43")
    counts={q:scan(q) for q in qs}
    old={}
    for m,t in OLD.items():
        half=tuple(c//2 for c in (*BASE,m,t))
        if gcd(*half)!=1:
            raise ValueError((m,t))
        ap=apery(half)
        old[m]=max(ap)-len(ap)
    result=dict(first=qs[0],last=qs[-1],rows=len(qs),max_remaining=56,counts_below_77={q:n for q,n in counts.items() if q<77},exact_56_from=77,old_half_frobenius=old,
                tested_safe_integers=sum(2*q+111 for q in qs))
    a.out.write_text(json.dumps(result,indent=2)+"\n",encoding="utf8")
    print(result)
