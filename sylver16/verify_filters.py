"""Closed-form filters and direct residue checks for third and fourth moves."""
from argparse import ArgumentParser
from math import gcd

from verify_fourth_ply import invariants


def third_is_ender(r, s):
    if r < 2 or r % 2 or not r % 16 or s < 3 or not s % 2:
        raise ValueError("expected a legal even second and a nonfatal odd third move")
    d = gcd(16, r)
    m = 16 // d
    x, y = sorted((r // d, s))
    j = (y * pow(x, -1, m)) % m
    return y >= j*x or (m == 8 and x % 3 == 0 and 5*(x//3) == y)


def fourfold_is_ender(q, s):
    if q < 1 or not q % 2 or s < 3 or not s % 2:
        raise ValueError("expected odd q >= 1 and odd s >= 3")
    x, y = sorted((q, s))
    if x == 1:
        return True
    if x == 3:
        return y != 5
    return y-x not in (2, 6)


def audit(maximum):
    third_count = fourth_count = 0
    for r in range(2, maximum + 1, 2):
        if r % 16:
            for s in range(3, maximum + 1, 2):
                f, g = invariants((16, r, s))
                if not f % 2 or third_is_ender(r, s) != (2*g == f+1):
                    raise ValueError((r, s, f, g))
                third_count += 1
    for q in range(1, maximum + 1, 2):
        for s in range(3, maximum + 1, 2):
            f, g = invariants((16, 40, 4*q, s))
            if not f % 2 or fourfold_is_ender(q, s) != (2*g == f+1):
                raise ValueError((q, s, f, g))
            fourth_count += 1
    return third_count, fourth_count


if __name__ == "__main__":
    p = ArgumentParser(description=__doc__)
    p.add_argument("--maximum", type=int, default=501)
    args = p.parse_args()
    if args.maximum < 3:
        p.error("--maximum must be at least 3")
    third, fourth = audit(args.maximum)
    print(f"Verified {third} odd third moves and {fourth} odd fourth moves after 4q.")
