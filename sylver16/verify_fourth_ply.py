"""Arithmetic ender filter and independent Apéry audit of fourth-ply.md."""

import argparse
from heapq import heappop, heappush


def in_single(t, n):
    """Membership in <8, 20, t> for positive odd inputs t, n >= 3."""
    if t == 3:
        return n not in (5, 7, 13)
    base = t if (n - t) % 4 == 0 else 3 * t
    distance = n - base
    return distance >= 0 and distance not in (4, 12)


def is_ender(q, s):
    """Ender status of <16,40,2q,s>, for odd q,s >= 3."""
    if any(x < 3 or x % 2 == 0 for x in (q, s)):
        raise ValueError("q and s must be odd integers at least 3")
    return in_single(q, s) or in_single(s, q) or {q, s} == {3, 5}


def nonender_count(q):
    if q < 23 or q % 2 == 0:
        raise ValueError("the counting formula needs odd q >= 23")
    last_first = (q - 3) // 4
    last_third = (q - 9) // 4
    residue = q % 3
    count_third = (last_third - residue) // 3 + 1
    for excluded in (1, 3):
        if excluded <= last_third and excluded % 3 == residue:
            count_third -= 1
    return q + 4 - last_first - count_third


def apery(generators):
    """Shortest paths on residue classes give the exact minima, without ceiling."""
    modulus = min(generators)
    minimum = [None] * modulus
    minimum[0] = 0
    queue = [(0, 0)]
    while queue:
        value, residue = heappop(queue)
        if minimum[residue] != value:
            continue
        for step in generators:
            candidate = value + step
            destination = candidate % modulus
            if minimum[destination] is None or candidate < minimum[destination]:
                minimum[destination] = candidate
                heappush(queue, (candidate, destination))
    if None in minimum:
        raise ValueError("the generators do not have gcd one")
    return minimum


def invariants(generators):
    minima = apery(generators)
    modulus = len(minima)
    genus = sum((value - residue) // modulus for residue, value in enumerate(minima))
    return max(minima) - modulus, genus


def audit(limit):
    pairs = 0
    count_rows = 0
    for q in range(3, limit + 1, 2):
        frobenius_single, _ = invariants((8, 20, q))
        unpruned = 0
        # Include the conductor and several redundant s above it.
        for s in range(3, frobenius_single + 18, 2):
            actual_f, actual_g = invariants((16, 40, 2 * q, s))
            actual_symmetry = actual_f == 2 * actual_g - 1
            if actual_symmetry != is_ender(q, s):
                raise AssertionError((q, s, actual_f, actual_g))
            unpruned += not actual_symmetry
            pairs += 1
        if q >= 23:
            if unpruned != nonender_count(q):
                raise AssertionError((q, unpruned, nonender_count(q)))
            count_rows += 1
    return pairs, count_rows


def membership(coins, limit):
    """Unbounded coin sums through the largest generator being compared."""
    reached = bytearray(limit + 1)
    reached[0] = 1
    for coin in coins:
        for n in range(coin, limit + 1):
            reached[n] |= reached[n - coin]
    return reached


def audit_reply_68():
    """Verify fourth- and fifth-move legality and equality of both monoids.

    The P designations (and the search-only tag on 52) come from the sources
    in reply68.md. This function independently verifies the arithmetic routes.
    """
    base = (16, 40, 68)
    rows = [
        (4, 6, (4, 6)), (8, 14, (8, 14)),
        (12, 14, (12, 14, 16)), (20, 34, (16, 20, 34)),
        (24, 10, (10, 16, 24)), (28, 38, (16, 28, 38, 40)),
        (36, 58, (16, 36, 40, 58)), (52, 54, (16, 40, 52, 54)),
        (22, 12, (12, 16, 22)), (30, 17, (16, 17, 30, 40)),
        (38, 28, (16, 28, 38, 40)), (46, 20, (16, 20, 46)),
    ]
    for fourth, fifth, target in rows:
        if membership(base, fourth)[fourth]:
            raise AssertionError(("illegal fourth", fourth))
        fourth_position = base + (fourth,)
        if membership(fourth_position, fifth)[fifth]:
            raise AssertionError(("illegal fifth", fourth, fifth))
        both = fourth_position + (fifth,)
        n = max(*both, *target)
        if membership(both, n) != membership(target, n):
            raise AssertionError(("distinct generated monoids", both, target))
    half_minima = apery((4, 10, 17))
    gap_moves = [
        4 * n for n in range(1, max(half_minima))
        if n < half_minima[n % 4]
    ]
    if gap_moves != [4, 8, 12, 20, 24, 28, 36, 44, 52, 60, 76, 92]:
        raise AssertionError(gap_moves)
    return len(rows)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-q", type=int, default=301)
    args = parser.parse_args()
    if args.max_q < 3:
        parser.error("--max-q must be at least 3")
    checked, rows = audit(args.max_q)
    print(f"Verified {checked} fourth-move positions, {rows} count rows.")
    print(f"Verified {audit_reply_68()} monoid identities in the 68 branch.")
