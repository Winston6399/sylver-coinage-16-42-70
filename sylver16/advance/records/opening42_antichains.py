"""Count candidate winning sets consistent with one-move containment."""
from functools import cache
from itertools import combinations
from pathlib import Path
import json


HERE=Path(__file__).resolve().parent


def containment(x, top):
    reachable=[True]+[False]*top
    for coin in (16,42,x):
        for n in range(coin,top+1):
            reachable[n] |= reachable[n-coin]
    return reachable


def classify(evens):
    candidates=sorted([*evens,123,131,139])
    n=len(candidates)
    rows=[containment(x,candidates[-1]) for x in candidates]
    relation={x:[y for y in candidates if x<y and row[y]]
              for x,row in zip(candidates,rows)}
    incompat=[sum(1<<j for j,y in enumerate(candidates)
                  if y in relation[x] or x in relation[y]) for x in candidates]
    @cache
    def polynomial(mask):
        if not mask:
            return (1,)
        j=max((i for i in range(n) if mask>>i&1),key=lambda i:(mask&incompat[i]).bit_count())
        dropped=mask^(1<<j)
        a=list(polynomial(dropped))
        b=polynomial(dropped&~incompat[j])
        a.extend([0]*max(0,len(b)+1-len(a)))
        for i,v in enumerate(b):
            a[i+1]+=v
        return tuple(a)
    def chains(values):
        left_for={}
        def augment(x,seen):
            for y in relation[x]:
                if y not in values or y in seen:
                    continue
                seen.add(y)
                if y not in left_for or augment(left_for[y],seen):
                    left_for[y]=x
                    return True
            return False
        for x in values:
            augment(x,set())
        nxt={x:y for y,x in left_for.items()}
        out=[]
        for x in values:
            if x not in left_for:
                row=[x]
                while row[-1] in nxt:
                    row.append(nxt[row[-1]])
                out.append(row)
        assert sorted(v for row in out for v in row)==sorted(values)
        return out
    odd=[i for i,x in enumerate(candidates) if x%2]
    evenmask=sum(1<<i for i,x in enumerate(candidates) if x%2==0)
    coefficients=polynomial((1<<n)-1)
    conditioned=[]
    for k in range(4):
        for chosen in combinations(odd,k):
            if any(incompat[i]>>j&1 for i,j in combinations(chosen,2)):
                continue
            allowed=evenmask
            for i in chosen:
                allowed &= ~incompat[i]
            conditioned.append(dict(odd=[candidates[i] for i in chosen],
                                    by_even_size=polynomial(allowed)))
    even_chains=chains(evens)
    assert len(even_chains)==len(polynomial(evenmask))-1
    assert len(chains(candidates))==len(coefficients)-1
    return dict(candidates=candidates,by_size=coefficients,conditioned=conditioned,
                even_chains=even_chains,chains=chains(candidates))


if __name__=='__main__':
    evens=json.loads((HERE/'42-even-current-frontier.json').read_text())['remaining']
    result=classify(evens)
    print(json.dumps(result,indent=2))
