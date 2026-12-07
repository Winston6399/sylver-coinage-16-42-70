"""Cold-check the odd-move exclusions at 16,44 and at 16,40,92 or 100."""

import argparse
import gzip
import math
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1]))
from finite_checks import initial_gaps, child_gaps
from verify_cold import Checker, ender

TABLES = {
    "second44.gz": {
        (16,44): {5:18, 9:10, 13:20, 17:73, 21:43, 25:26, 29:42},
    },
    "reply40-rows.gz": {
        (16,40,92): {17:27, 21:75, 25:43, 29:86},
        (16,40,100): {19:26, 23:27, 27:17, 31:37},
    },
    "reply40-108.gz": {
        (16,40,108): {21:62, 25:53, 29:42, 33:100},
    },
}


def check(library):
    for filename, rows in TABLES.items():
        checker = Checker(library, gzip.decompress((HERE / filename).read_bytes()), 23)
        for prefix, replies in rows.items():
            divisor = math.gcd(*prefix)
            base = tuple(c//divisor for c in prefix)
            gaps = initial_gaps(base)
            if 2*gaps.bit_count() != gaps.bit_length():
                raise ValueError((prefix, "base is not symmetric"))
            # Every larger odd t belongs to the base. The gluing theorem
            # then makes the actual child symmetric with odd greatest gap.
            for t in range(3, gaps.bit_length(), 2):
                position = initial_gaps((*prefix, t))
                if t not in replies:
                    if not ender(position):
                        raise ValueError((prefix, t, "uncovered nonender"))
                    continue
                if ender(position):
                    raise ValueError((prefix, t, "unexpected ender"))
                reply = replies[t]
                if not (position >> reply) & 1:
                    raise ValueError((prefix, t, reply, "illegal reply"))
                if not checker.p(child_gaps(position, reply)):
                    raise ValueError((prefix, t, reply, "P root failed"))
            if any(t % 2 != 1 or t < 3 or t >= gaps.bit_length() for t in replies):
                raise ValueError((prefix, "reply outside checked interval"))
            print(prefix, "base Frobenius", gaps.bit_length()-1,
                  "certified exceptional moves", list(replies),flush=True)
        print(filename, checker.lib.statistic(0), "cold P states",flush=True)


if __name__ == "__main__":
    args = argparse.ArgumentParser(description=__doc__)
    args.add_argument("library",type=Path)
    check(args.parse_args().library)
