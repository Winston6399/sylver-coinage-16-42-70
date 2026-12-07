"""Compare all parents of 16,42,70 with exact labels and one-move public P keys."""
import argparse
from collections import defaultdict
from functools import lru_cache
import hashlib
import json
from pathlib import Path
from audit_frontier_priority import record_keys, minimal
from opening70_predecessors import ROOT, gap_mask, indices, adjoin, apery


def parents(m):
    base = gap_mask((8, 56-m))
    seen = {base}
    stack = [base]
    while stack:
        h = stack.pop()
        for x in indices(h & ~ROOT & ~(1 << m)):
            child = adjoin(h, x)
            if child >> m & 1 and child not in seen:
                seen.add(child)
                stack.append(child)
    return sorted(seen)


def compare(cache, frozen, scan):
    C,F,_,N,P = record_keys(cache, frozen, scan)
    expected = json.loads(Path(__file__).with_name("42-70-all-predecessors.json").read_text())
    results = []
    for m, cert in zip((21,35),expected):
        H = parents(m)
        assert hashlib.sha256("".join(f"{h}\n" for h in H).encode()).hexdigest() == cert["mask_sha256"]
        A = [apery(h) for h in H]
        keys = [minimal((16, *(2*x for x in w[1:]))) for w in A]
        full = (1 << len(A))-1
        @lru_cache(None)
        def contains(n):
            if n%2: return 0
            return sum(1<<i for i,h in enumerate(H) if not (h>>(n//2)&1))
        cap = 2*max(map(max,A))
        buckets = [defaultdict(int) for _ in range(8)]
        for i,w in enumerate(A):
            for j,x in enumerate(w): buckets[j][2*x] |= 1<<i
        direct = sum(1<<i for i,k in enumerate(keys) if k in N or C.get(k)=="N" or F.get(k)=="N")
        assert all(k not in P for k in keys)
        covered = 0
        counts = defaultdict(int)
        samples = []
        for dest in sorted(P):
            if sum(x%2 for x in dest)>1: continue
            mask = 1
            bound = (1<<(cap+1))-1
            for g in dest:
                d=g
                while d<=cap:
                    mask |= mask<<d
                    mask &=bound
                    d*=2
            if not (mask>>16&1): continue
            subset = full
            for bucket in buckets:
                subset &= sum(bits for n,bits in bucket.items() if mask>>n&1)
                if not subset: break
            for x in dest:
                matches = subset & ~contains(x)
                for g in dest:
                    if g!=x: matches &= contains(g)
                if matches:
                    counts[x] += matches.bit_count()
                    covered |= matches
                    while matches:
                        bit=matches & -matches
                        i=bit.bit_length()-1
                        assert minimal((*keys[i],x))==dest
                        if len(samples)<5: samples.append([keys[i],x,dest])
                        matches ^= bit
        # Check the two earliest positions in each family by a direct canonical-key test.
        for i in (0,len(keys)-1):
            k=keys[i]
            found=any(len(extra:=set(d)-set(k))==1 and minimal((*k,*extra))==d for d in P)
            assert bool(covered>>i&1)==found
        results.append(dict(move=2*m,parents=len(H),direct_N=direct.bit_count(),
            one_move_to_prior_P=covered.bit_count(),either=(direct|covered).bit_count(),
            neither=len(H)-(direct|covered).bit_count(),by_move=dict(sorted(counts.items())),examples=samples))
    return results


if __name__=="__main__":
    p=argparse.ArgumentParser()
    for k in ("cache","frozen","scan","output"):p.add_argument(k,type=Path)
    a=p.parse_args()
    r=compare(a.cache,a.frozen,a.scan)
    a.output.write_text(json.dumps(r,indent=2)+"\n",encoding="utf8")
    print([{k:v for k,v in row.items() if k not in ("by_move","examples")} for row in r])
