"""Frobenius responses for <16,2b,7b-8s> at the top of a two-generator gap column."""
from argparse import ArgumentParser
from pathlib import Path
import json
from gluing_threshold import gaps_of, thresholds
from window76 import apery, member


def formula(b,s):
    if s<1 or b<=8*s or b%2==0:raise ValueError("requires b odd and b>8s>0")
    q=7*b-8*s
    moves=[]
    for i in range(1,7):
        for j in range(1,s+1):
            u=i*b-8*j
            moves.append(q+2*u)
            if j*(7//i)<=s:moves.append(2*u)
    n=9*s+s//2+s//3+s//7
    assert len(set(moves))==n
    return q,3*q-16,sorted(moves)


def direct(b,s):
    q=7*b-8*s
    coins=(16,2*b,q)
    ap=apery(coins)
    T=max(ap)-16
    return q,T,[x for x in range(2,T) if not member(coins,x)
                and not member((*coins,x),T)]


def verify():
    checked=0
    for s in range(1,12):
        for b in range(8*s+1,8*s+24,2):
            q,T,moves=formula(b,s)
            h=gaps_of((8,b,q))
            ds=thresholds(h,2,q)
            actual=sorted(i*q+2*u for u,lo in ds.items() for i in range(lo,2))
            assert T==q+2*max(h) and moves==actual
            assert direct(b,s)==(q,T,moves)
            checked+=1
    examples={}
    for b in (19,21):
        for s in (1,2,3):
            q,T,moves=direct(b,s)
            examples[f"{2*b},{q}"]=dict(second=2*b,third=q,largest_gap=T,
                                         exceptions=moves,count=len(moves))
    return dict(independent_parameter_checks=checked,examples=examples)


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args()
    a.out.write_text(json.dumps(verify(),indent=2)+"\n",encoding="utf8")
