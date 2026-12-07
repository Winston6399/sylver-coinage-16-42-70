"""Cold replay of finite fifth-move witnesses after 16, 40, 4q, s.

No external packages, symmetry pruning or precomputed positions are used.
The two large cases (17, 23, 145) and (19, 25, 118) have separate strategy
certificates. Print a CSV report for the remaining cases. An optional
--case Q S MOVE replays any single proposed witness by cold search.
"""
import argparse
import csv
from functools import lru_cache
from math import gcd
import sys

# Each pair consists of the opponent's odd fourth move and a winning fifth move.
WITNESSES = {
    3: ((5, 9),),
    5: ((3, 2), (7, 6), (11, 61)),
    7: ((5, 17), (9, 10), (13, 75)),
    9: ((7, 6), (11, 39), (15, 42)),
    11: ((5, 18), (9, 10), (13, 18), (17, 27)),
    13: ((7, 6), (11, 26), (15, 17), (19, 15)),
    15: ((9, 10), (13, 18), (17, 21), (21, 17)),
    17: ((11, 26), (15, 22), (19, 26)),
    19: ((13, 18), (17, 27), (21, 33)),
    21: ((15, 22), (19, 26), (23, 42), (27, 17)),
}


def initial_gaps(coins):
    if min(coins) < 2 or gcd(*coins) != 1:
        raise ValueError("a finite position without 1 is required")
    # A complete run of length min(coins) certifies representability forever.
    represented = [True]
    run = 1
    gaps = 0
    while run < min(coins):
        n = len(represented)
        present = any(n >= c and represented[n - c] for c in coins)
        represented.append(present)
        if present:
            run += 1
        else:
            gaps |= 1 << n
            run = 0
    return gaps


def child_gaps(gaps, move):
    """A former gap closes iff subtracting k*move reaches the old monoid."""
    # Negative values of the complement represent all large non-gaps
    # automatically in Python's two's-complement bit operations.
    old_members = ~gaps
    new_gaps = gaps
    for shift in range(move, gaps.bit_length(), move):
        new_gaps &= ~(old_members << shift)
    return new_gaps


def verify(q, s, move):
    if q < 3 or q % 2 == 0 or s < 3 or s % 2 == 0 or move < 2:
        raise ValueError((q, s, move))
    third = 4 * q  # A legal move since 16 and 40 generate only multiples of 8.
    before = initial_gaps((16, 40, third, s))
    if not (before >> move) & 1:
        raise ValueError(f"illegal fifth move in {(q, s, move)}")
    root = initial_gaps((16, 40, third, s, move))
    if child_gaps(before, move) != root:
        raise AssertionError("two computations of the fifth move disagree")

    @lru_cache(maxsize=1_000_000)
    def is_n(gaps):
        # The nonfatal moves are all gap bits except 1. Their absence is P.
        moves = gaps & ~2
        while moves:
            first = moves & -moves
            if not is_n(child_gaps(gaps, first.bit_length() - 1)):
                return True
            moves ^= first
        return False

    n_position = is_n(root)
    states = is_n.cache_info().misses
    is_n.cache_clear()
    if n_position:
        raise AssertionError(f"claimed P-position classified N: {(q, s, move)}")
    return q, third, s, move, root.bit_length() - 1, root.bit_count(), "P", states


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--case", nargs=3, type=int, metavar=("Q", "S", "MOVE"))
    opts = parser.parse_args()
    cases = (tuple(opts.case),) if opts.case else (
        (q, s, move) for q, rows in WITNESSES.items() for s, move in rows
    )
    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow(("q", "third", "fourth", "fifth", "F", "genus", "outcome", "cold_states"))
    for case in cases:
        writer.writerow(verify(*case))
        sys.stdout.flush()


if __name__ == "__main__":
    main()
