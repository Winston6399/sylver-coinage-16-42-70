"""Count every overmonoid of <4K,q> exactly, grouping by four residue rows."""
from argparse import ArgumentParser
from functools import lru_cache
from itertools import product
from domain_coefficients import IdealIndex,gap_mask,halves,indices


def count(k,q):
    if q<3 or not q%2: raise ValueError("expected odd q>=3")
    c=k.bit_length()
    # q,2q,3q give a represented ceiling in each nonzero row.
    top={i*q%4:i*q//4 for i in (1,2,3)}
    ztop=top[3]
    full=(1<<(ztop+1))-1
    @lru_cache(None)
    def fails(i,j,target):
        sums=0
        for x in range(c):
            if not i>>x&1: sums|=(~j)<<x
        return tuple(s for s in range(c) if (sums<<s)&target)
    @lru_cache(None)
    def allowed(bad,offset,slope):
        # Return the z such that offset+slope*z is nonnegative and allowed.
        return sum(1<<z for z in range(ztop+1)
                   if offset+slope*z>=0 and offset+slope*z not in bad)
    total=hard=0
    for e in halves(k):
        idx=IdealIndex(e)
        ideals=[idx.unrank(j) for j in range(idx.count(e))]
        for a,b,d in product(ideals,repeat=3):
            ab=fails(a,b,d); ad=fails(a,d,e); bd=fails(b,d,a); dd=fails(d,d,b)
            aa=fails(a,a,b); bb=fails(b,b,e)
            root=full if q%4==1 else allowed(tuple(indices(d)),q//4,-1)
            for x in range(top[1]+1):
                if q%4==1 and a>>(q//4-x)&1: continue
                mask=root & allowed(ad,x+1,1)
                for y in range(min(top[2],2*x)+1):
                    if 2*x-y in aa or 2*y+1 in bb: continue
                    z=mask & allowed(ab,x+y,-1) & allowed(bd,y+1-x,1) & allowed(dd,1-y,2)
                    total+=z.bit_count()
                    if y: hard+=(z&~1).bit_count()
    return total,hard


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("odd",nargs="+",type=int)
    a=p.parse_args()
    for q in a.odd:
        print(q,*count(gap_mask((4,5,7)),q),flush=True)
