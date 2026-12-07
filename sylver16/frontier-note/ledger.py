"""Recompute even obligations and transfer cited results by monoid equality."""
import csv
import sys
from check import gaps_of
from itertools import combinations

CHAINS = ((60,76,92,178), (58,74,90,106,122,138),
          (62,78,94,110), (66,82,98,114,130,146,162))


def minimal(coins):
    coins = sorted(set(coins))
    limit = coins[-1]
    can = bytearray(limit+1)
    can[0] = 1
    kept = []
    for c in coins:
        if can[c]:
            continue
        kept.append(c)
        for n in range(c, limit+1):
            can[n] |= can[n-c]
    return tuple(kept)


# P destinations in the reply-40 report. The status applies to that destination.
CERTIFIED = [(2,3),(4,6),(8,14),(9,10,16),(12,14,16),(5,16,18),
             (16,20,34),(12,16,22),(10,16,24),(11,16,26,40),
             (16,28,38,40),(16,17,30,40),(16,36,40,58),(16,23,40,42),
             (16,30,40,44),(16,20,46),(11,16,40,50),(16,37,40,70),
             (16,36,40,78),(16,21,40,94),(16,33,40,102)]
REPORTED = [(16,40,52,54),(16,40,60,82),(16,40,44,66),(16,40,74,107),
            (16,35,40,116),(16,40,47,202),(16,40,53,214),(16,40,59,330),
            (16,36,40,50),(16,28,40,42)]
THIS_NOTE = [(16,21,40,68,70),(16,33,40,44,68,86),(16,21,40,52,86)]


def ledger():
    base = (16,40,68,86)
    half_gaps = gaps_of(tuple(c//2 for c in base))
    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow(("even_move","reply","minimal_P_generators","evidence","child_half_F","child_half_genus","ender_sixths_on_open_rows"))
    unresolved = set()
    last_enders = {}
    for h in range(1, half_gaps.bit_length()):
        if not (half_gaps >> h) & 1:
            continue
        child = base + (2*h,)
        gaps = gaps_of(tuple(x//2 for x in child))
        F, genus = gaps.bit_length()-1, gaps.bit_count()
        for group, label in ((THIS_NOTE,"local certificate"),
                             (CERTIFIED,"upstream certificate"),
                             (REPORTED,"upstream search")):
            found = False
            for known in group:
                dest = minimal(known)
                for m in dest:
                    if minimal(child) != dest and minimal((*child,m)) == dest:
                        writer.writerow((2*h,m," ".join(map(str,dest)),label,F,genus,""))
                        found = True
                        break
                if found:
                    break
            if found:
                break
        else:
            if not (F<=81 and 2*genus-1>F):
                raise ValueError("tail obstruction failed")
            enders = []
            half = tuple(x//2 for x in child)
            for t in range(3,F+1,2):
                after = gaps_of((*half,t))
                if 2*after.bit_count() == after.bit_length():
                    enders.append(t)
            last_enders[2*h] = max(enders,default=1)
            writer.writerow((2*h,"","","unresolved here",F,genus," ".join(map(str,enders))))
            unresolved.add(2*h)
    if unresolved != {x for chain in CHAINS for x in chain}:
        raise ValueError("chain cover does not equal the unresolved set")
    def comparable(x,y):
        return minimal((*base,x)) == minimal((*base,x,y))
    for chain in CHAINS:
        if not all(comparable(x,y) for x,y in zip(chain,chain[1:])):
            raise ValueError("incomparable chain elements")
    if any(comparable(x,y) for x,y in combinations(sorted(c[0] for c in CHAINS),2)):
        raise ValueError("the proposed antichain is not an antichain")
    if max(last_enders.values())!=35 or {e for e,t in last_enders.items() if t==35}!={110,138,178}:
        raise ValueError("sharp common ender threshold failed")


if __name__ == "__main__":
    ledger()
