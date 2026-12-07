"""Count and index normalized ideals of a cofinite numerical semigroup.

A gap mask has bit d set when d is missing. Input may have arbitrary width.
Only standard Python is required.
"""
from functools import cache
from math import gcd


def indices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


class IdealIndex:
    """Index ideal gap sets in increasing order as nonnegative integers."""

    def __init__(self, half):
        self.half = half
        self.forced = [
            sum(1 << z for z in range(1, d+1)
                if (half >> z) & 1 and not (half >> (d-z)) & 1)
            for d in range(half.bit_length())
        ]

        @cache
        def count(unset):
            if unset == 0:
                return 1
            d = unset.bit_length() - 1
            return count(unset ^ (1 << d)) + count(unset & ~self.forced[d])
        self.count = count

    def rank(self, gaps):
        """Return a dense zero-based index for one ideal."""
        if gaps & ~self.half:
            raise ValueError("ideal must contain the half")
        unset = self.half
        index = 0
        while unset:
            d = unset.bit_length()-1
            small = unset ^ (1 << d)
            if gaps & (1 << d):
                forced = self.forced[d]
                if forced & ~gaps:
                    raise ValueError("the proposed gap set is not a down-set")
                index += self.count(small)
                unset &= ~forced
            else:
                unset = small
        return index

    def unrank(self, index):
        if not 0 <= index < self.count(self.half):
            raise ValueError("index outside the ideal lattice")
        unset = self.half
        gaps = 0
        while unset:
            d = unset.bit_length()-1
            small = unset ^ (1 << d)
            count = self.count(small)
            if index >= count:
                index -= count
                gaps |= self.forced[d]
                unset &= ~self.forced[d]
            else:
                unset = small
        return gaps


def adjoin(mask, n):
    stride = n
    while stride < mask.bit_length():
        mask &= (mask << stride) | ((1 << stride)-1)
        stride *= 2
    return mask


def halves(root):
    found = {root}
    todo = [root]
    while todo:
        current = todo.pop()
        for n in indices(current):
            child = adjoin(current,n)
            if child not in found:
                found.add(child)
                todo.append(child)
    return found


def count_arena(root):
    return sum(IdealIndex(h).count(h) for h in halves(root))


def gap_mask(coins):
    if not coins or min(coins)<1 or gcd(*coins)!=1:
        raise ValueError("expected positive generators of a numerical semigroup")
    members = [True]
    run = 1
    gaps = 0
    while run < min(coins):
        n = len(members)
        present = any(n >= c and members[n-c] for c in coins)
        members.append(present)
        if not present:
            gaps |= 1 << n
        run = run+1 if present else 0
    return gaps


if __name__ == "__main__":
    from argparse import ArgumentParser
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("generators", nargs="+", type=int)
    parser.add_argument("--arena", action="store_true")
    args = parser.parse_args()
    if min(args.generators) < 1 or gcd(*args.generators) != 1:
        parser.error("the half must have positive generators and gcd one")
    mask = gap_mask(args.generators)
    index = IdealIndex(mask)
    print("F", mask.bit_length()-1, "genus", mask.bit_count(), "ideals", index.count(mask))
    if args.arena:
        print("profiles including all reachable halves", count_arena(mask), flush=True)

