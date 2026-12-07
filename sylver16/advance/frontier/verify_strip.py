"""Certify a complete rectangle of odd sixth moves using the P-only checker."""
import argparse
import csv
import gzip
import sys
from pathlib import Path

if not __debug__:
    raise RuntimeError("Run the certificate checkers with Python assertions enabled.")

HERE = Path(__file__).resolve().parent
PROJECT = HERE.parents[1]
sys.path.insert(0, str(PROJECT))
from finite_checks import initial_gaps, child_gaps
from verify_cold import Checker, ender

BASE = (16, 40, 68, 86)
ROWS = (58, 60, 62, 66, 74, 76, 78, 82, 90, 92, 94, 98, 106,
        110, 114, 122, 130, 138, 146, 162, 178)


def verify(library, top, folder=HERE):
    with (folder / f"odd-{top}.csv").open(newline="") as stream:
        entries = [(int(r["even"]), int(r["odd"]), int(r["winning_reply"]))
                   for r in csv.DictReader(stream)]
    expected = [(e, s) for e in ROWS for s in range(3, top+1, 2)]
    if [(e, s) for e, s, _ in entries] != expected:
        raise ValueError("missing, repeated or unexpected case")
    binary = gzip.decompress((folder / f"odd-{top}-p.gz").read_bytes())
    check = Checker(library, binary, 24)
    targets = set()
    trivial = 0
    half = initial_gaps((8, 20, 34, 43))
    for e, s, move in entries:
        if not (half >> (e//2)) & 1:
            raise ValueError(f"illegal even fifth move {e}")
        # The prefix through e contains only even generators, so s is legal.
        gaps = initial_gaps((*BASE, e, s))
        if move == -1:
            if not ender(gaps):
                raise ValueError(f"invalid ender at {e}, {s}")
            trivial += 1
            continue
        if move < 2 or not (gaps >> move) & 1:
            raise ValueError(f"illegal reply {move} at {e}, {s}")
        targets.add(child_gaps(gaps, move))
    for target in sorted(targets, key=int.bit_count):
        if not check.p(target):
            raise ValueError(f"unproved P target {target}")
    print(f"Certified {len(entries)} cases, {trivial} literal enders, "
          f"{len(targets)} distinct P destinations, "
          f"{check.lib.statistic(0)} certified P states.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("library", type=Path)
    parser.add_argument("--top", type=int, default=35)
    args = parser.parse_args()
    verify(args.library, args.top)
