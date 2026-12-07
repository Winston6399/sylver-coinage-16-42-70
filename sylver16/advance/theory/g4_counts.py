"""Count the gcd-four campaign's complete half-semigroup/ideal domains by finite boxes."""
from argparse import ArgumentParser
from collections import Counter
from itertools import product
from math import comb
from pathlib import Path
import sys

sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from ideal_index import IdealIndex,count_arena,gap_mask,halves

K=gap_mask((4,5,7))
SMALL=127


def sumset(gaps_a,gaps_b):
    """The sumset on 0,...,6; bits mark members in the returned mask."""
    return SMALL & sum_union([(~gaps_b & SMALL)<<x for x in range(7) if not gaps_a>>x&1])


def sum_union(masks):
    result=0
    for mask in masks:result|=mask
    return result


def boxes():
    idx=IdealIndex(K)
    ideals=[idx.unrank(i) for i in range(idx.count(K))]
    sums={(x,y):sumset(x,y) for x,y in product(ideals,repeat=2)}
    profiles,groups,root=Counter(),Counter(),Counter()
    for e in ideals:
        if sums[e,e]&e:continue
        rows=[v for v in ideals if not sums[e,v]&v]
        for B,A,C in product(rows,repeat=3):
            permitted_b=[b for b in range(8) if not (sums[A,B]<<b)&C]
            permitted_a=[a for a in range(8) if not B>>a&1]
            for b,c in product(permitted_b,range(8)):
                if (sums[B,B]<<(2*b+2*c+1))&e or (sums[B,C]<<(b+2*c+1))&A:continue
                for a in permitted_a:
                    kind=((a,b,c).count(7),a+b+c)
                    profiles[kind]+=1
                    if b==0 and A==e and C==B:groups[kind]+=1
                    if a==0 and e==K and B==K:root[kind]+=1
    return groups,root,profiles


def count(table,n):
    return sum(v*((int(n==s) if k==0 else comb(n-s+k-1,k-1)) if n>=s else 0)
               for (k,s),v in table.items())


def polynomial(table):
    # For n>=21 all nonpoint boxes are full stars-and-bars polynomials.
    a,b,c=(count(table,n) for n in (21,22,23))
    return a,b-a,c-2*b+a


if __name__=='__main__':
    p=ArgumentParser(description=__doc__)
    p.add_argument('--verify',nargs='*',type=int,default=[])
    args=p.parse_args()
    tables=boxes()
    print('Newton coefficients in n-21',*[polynomial(t) for t in tables])
    for q in args.verify:
        if q<7 or q%2!=1:raise ValueError('expected an odd q at least 7')
        h=gap_mask((8,10,14,q))
        expected=len(halves(h)),IdealIndex(h).count(h),count_arena(h)
        actual=tuple(count(t,(q-1)//2) for t in tables)
        if actual!=expected:raise ValueError((q,actual,expected))
        print(q,actual)
