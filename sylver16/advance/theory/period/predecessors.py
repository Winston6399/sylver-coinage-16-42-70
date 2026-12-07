"""All positions containing 16 that reach the certified even P in one move."""
from collections import Counter
from argparse import ArgumentParser
from math import gcd
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[2]))
from ideal_index import adjoin, gap_mask, indices

TARGET = (16,30,38,40,58)


def predecessors(move,coins=TARGET):
    half = [z//2 for z in coins if z != move]
    if not half or gcd(*half)!=1:
        raise ValueError('the monoid after omitting this generator must have gcd two')
    initial = gap_mask(half)
    target = gap_mask([z//2 for z in coins])
    if not (initial>>(move//2))&1:
        raise ValueError('the target list must consist of minimal generators')
    seen = {initial}
    todo = [initial]
    while todo:
        current = todo.pop()
        for n in indices(current & ~target):
            child = adjoin(current,n)
            if child >> (move//2) & 1 and child not in seen:
                seen.add(child)
                todo.append(child)
    assert all(adjoin(h,move//2)==target for h in seen)
    return seen


def groups(coins=TARGET):
    out = {}
    counts = Counter()
    if 16 not in coins or any(v<=0 or v%2 for v in coins) or len(set(coins))!=len(coins):
        raise ValueError('expected distinct positive even generators including 16')
    for w in coins:
        if w==16:continue
        rows = predecessors(w,coins)
        assert not rows.intersection(out)
        out.update((x,w) for x in rows)
        for k,extra in enumerate(((),(40,),(40,68,86),(40,68,86,58))):
            counts[w,k] = sum(all(not((h>>(n//2))&1) for n in extra) for h in rows)
    return out,counts


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument('--target',type=int,nargs='+',default=TARGET)
    a=p.parse_args()
    out,counts=groups(a.target)
    for w in a.target:
        if w==16:continue
        print(w,*(counts[w,k] for k in range(4)))
    print("distinct",len(out))

