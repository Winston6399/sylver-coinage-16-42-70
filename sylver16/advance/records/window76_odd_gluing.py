"""Symbolic exceptional replies for the 26 moving odd tests after 16,40,76."""
import json
from gluing_threshold import gaps_of, thresholds
from odd_gluing import reachable

BASE=(4,10,19)


def offset_table(gaps,v):
    f=max(gaps)
    def member(n):
        return n>=0 and n not in gaps
    def ideal(n):
        return member(n) or member(n-v)
    b=max(n for n in range(min(0,v)-1,f+1) if not ideal(n))
    a=[z for z in sorted(gaps) if not ideal(b-z)]
    limit=max(f+2*abs(v),2*f-2*b,2*b-4*v,1-2*v,
              max((4*z-2*b for z in a),default=0))
    start=limit+1 if limit%2==0 else limit+2
    moves=[]
    for z in a:
        # For u=2z, each k with b-kz in the fractional ideal permits
        # zero or one multiple of m beyond the row wrap.
        bound=0
        for k in range(2,(b-min(0,v))//z+1):
            if ideal(b-k*z):
                h=int(member(b-k*z-v))
                bound=max(bound,(2*(1+h)+k-1)//k)
        moves.extend((i,2*i*v+4*z) for i in range(min(2,bound),2))
        moves.extend((2+i,2*i*v+4*(b-z)) for i in range(2))
    return dict(v=v,b=b,A=a,first_odd=start,forms=sorted(moves))


def verify():
    gaps=gaps_of(BASE)
    data=[offset_table(gaps,v) for z in sorted(gaps) for v in (-z,z)]
    checked=0
    for row in data:
        v=row['v']
        for q in range(row['first_odd'],row['first_odd']+40,2):
            m=q+2*v
            half=gaps_of((8,20,38,q,m))
            assert max(half)==q+2*row['b']
            direct=thresholds(half,2,m)
            actual=sorted(i*m+2*u for u,lo in direct.items() for i in range(lo,2))
            symbolic=sorted(j*q+w for j,w in row['forms'])
            assert actual==symbolic
            t=3*q+2*v+4*row['b']
            seen=reachable((16,40,76,2*q,m),t+16)
            assert not seen[t] and all(seen[t+1:])
            ordinary=[n for n in range(2,t) if not seen[n]
                      and not any(seen[s] for s in range(t-n,-1,-n))]
            assert ordinary==symbolic
            checked+=1
    return dict(base=BASE,rows=data,checked=checked,
                uniform_first_odd=max(r['first_odd'] for r in data),
                max_forms=max(len(r['forms']) for r in data))


if __name__=='__main__':
    print(json.dumps(verify(),indent=2))
