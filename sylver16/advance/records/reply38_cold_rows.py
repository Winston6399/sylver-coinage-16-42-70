"""Replay small finite branches from ordinary gap sets, with no parity data as input."""
from functools import cache
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from finite_checks import initial_gaps, child_gaps


def moves(gaps):
    mask = gaps & ~2
    while mask:
        bit = mask & -mask
        yield bit.bit_length()-1
        mask ^= bit


@cache
def first(gaps):
    return next((m for m in moves(gaps) if not first(child_gaps(gaps,m))), 0)


def replay():
    rows = {}
    for q in range(3,86,2):
        gaps = initial_gaps((16,38,72,q))
        if gaps.bit_count() <= 60:
            rows[q] = [m for m in moves(gaps) if not first(child_gaps(gaps,m))]
    return dict(rows=rows, different_positions=first.cache_info().misses)


if __name__ == "__main__":
    print(json.dumps(replay(), indent=2))
