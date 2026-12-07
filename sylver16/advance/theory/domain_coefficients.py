"""Compute the three eventual coefficients directly from a semigroup's gaps."""
from argparse import ArgumentParser
from itertools import product
from pathlib import Path
import sys

sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from ideal_index import IdealIndex, count_arena, gap_mask, halves, indices


def coefficients(k):
    """Return L,M,T with D=L*binom(n+2,2)-M*(n+1)+T for n>=2c-2."""
    c=k.bit_length()
    window=(1<<c)-1
    labels=missing=constant=0
    for e in halves(k):
        index=IdealIndex(e)
        ideals=[index.unrank(i) for i in range(index.count(e))]
        sums={}
        for x,y in product(ideals,repeat=2):
            bits=0
            for i in indices(window & ~x):
                bits |= (window & ~y)<<i
            sums[x,y]=bits & window
        for a,b,z in product(ideals,repeat=3):
            bad_a=list(indices(b))
            bad_b=[i for i in range(c) if (sums[a,b]<<i)&z]
            defects=sum(
                bool((sums[b,b]<<(2*i+2*j+1))&e or (sums[b,z]<<(i+2*j+1))&a)
                for i in range(c-1) if i not in bad_b for j in range(c-1-i)
            )
            labels+=1
            missing+=len(bad_a)+len(bad_b)
            constant+=sum(bad_a)+sum(bad_b)+len(bad_a)*len(bad_b)-defects
    return labels,missing,constant


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("generators",type=int,nargs="+")
    p.add_argument("--check",type=int,default=3,help="number of odd roots to enumerate at the bound")
    opts=p.parse_args()
    from math import gcd,comb
    if min(opts.generators)<1 or gcd(*opts.generators)!=1: p.error("expected a numerical semigroup")
    k=gap_mask(opts.generators)
    L,M,T=coefficients(k)
    n0=max(0,2*k.bit_length()-2)
    print("conductor",k.bit_length(),"onset bound",n0,"coefficients",L,M,T)
    for n in range(n0,n0+opts.check):
        q=2*n+1
        h=gap_mask([2*g for g in opts.generators]+[q])
        expected=L*comb(n+2,2)-M*(n+1)+T
        actual=count_arena(h)
        if actual!=expected: raise ValueError((n,actual,expected))
        print(n,actual)
