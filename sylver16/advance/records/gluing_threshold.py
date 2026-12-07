"""Exact non-restoring moves computed in the unscaled semigroup."""
from math import gcd
from itertools import combinations
import json
from odd_gluing import reachable


def thresholds(base, d, q):
    # base is the set of nonnegative gaps, also regarded as a membership oracle.
    f = max(base)
    if d < 2 or q < 2 or gcd(q,d) != 1 or q in base:
        raise ValueError("invalid gluing")
    rows = {}
    for u in sorted(base):
        if f-u not in base:
            continue
        bound = 0
        for k in range(2,f//u+1):
            w = f-k*u
            if w in base:
                continue
            h = 0
            while w-(h+1)*q >= 0 and w-(h+1)*q not in base:
                h += 1
            bound = max(bound,(d*(h+1)+k-1)//k)
        rows[u] = min(bound,d)
    return rows


def check_case(gaps, gens, d, q):
    f = max(gaps)
    rows = thresholds(gaps,d,q)
    t = (d-1)*q+d*f
    actual = reachable([d*c for c in gens]+[q],t)
    assert not actual[t]
    expected = sorted(i*q+d*u for u,first in rows.items() for i in range(first,d))
    explicit = [n for n in range(2,t) if not actual[n]
                and not any(actual[v] for v in range(t-n,-1,-n))]
    assert explicit == expected
    return dict(t=t, rows=rows, moves=explicit)


def gaps_of(coins):
    # A consecutive run of length min(coins) proves the remainder of the tail.
    bound = max(coins)
    while True:
        b = reachable(coins,bound)
        if all(b[-min(coins):]):
            return {i for i,v in enumerate(b) if not v}
        bound *= 2


def chain_bounds(coins, target):
    # Comparability means that after taking the smaller number the larger
    # one is generated. Each chain contains at most one winning reply.
    t = target['t']
    candidates = target['moves']
    edges = {}
    for x in candidates:
        view = reachable([*coins,t,x],t)
        edges[x] = [y for y in candidates if y>x and view[y]]
    matches = {}
    def extend(x,seen):
        for y in edges[x]:
            if y in seen:
                continue
            seen.add(y)
            if y not in matches or extend(matches[y],seen):
                matches[y]=x
                return True
        return False
    for x in candidates:
        extend(x,set())
    successor = {x:y for y,x in matches.items()}
    chains = []
    for x in candidates:
        if x in matches:
            continue
        path = [x]
        while path[-1] in successor:
            path.append(successor[path[-1]])
        chains.append(path)
    opposite = next(a for a in combinations(candidates,len(chains))
                    if all(y not in edges[x] for x,y in combinations(a,2)))
    assert sorted(x for path in chains for x in path)==candidates
    return dict(chains=chains,antichain=opposite)


def audit():
    count = 0
    cases = 0
    wraps = 0
    for f in range(1,11):
        for mask in range(1 << (f-1)):
            s = [i for i in range(1,f) if mask>>(i-1)&1]
            gaps = set(range(1,f+1)) - set(s)
            if any(x+y in gaps for x in s for y in s):
                continue
            count += 1
            gens = s + list(range(f+1,2*f+2))
            for d in range(2,8):
                for q in range(2,25):
                    if q in gaps or gcd(d,q)!=1:
                        continue
                    row = check_case(gaps,gens,d,q)
                    cases += 1
                    stable_q = q+d*(f+1)
                    if row['rows'] != thresholds(gaps,d,stable_q):
                        wraps += 1
    targets = {}
    for q in (109,117,125):
        gens = [8,19,q]
        targets[q] = check_case(gaps_of(gens),gens,2,q)
        targets[q].update(chain_bounds([16,38,q],targets[q]))
    return dict(semigroups=count, gluings=cases, finite_q_changes=wraps, reply38=targets)


if __name__ == '__main__':
    print(json.dumps(audit(),indent=2))
