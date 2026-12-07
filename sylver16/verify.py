"""Replay the paper's analytic checks and all finite claims for odd q <= 21."""
import csv
import argparse
import sys
from pathlib import Path

from finite_checks import verify as cold_check
from replay_dag import verify as check_strategy
from verify_filters import audit, fourfold_is_ender
from verify_fourth_ply import audit as audit_twice_odd, audit_reply_68

HERE = Path(__file__).resolve().parent
STRATEGIES = [(17, 23, 145), (19, 25, 118)]


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--native", type=Path, help="compiled verify_cold library")
    p.add_argument("--odd-only", action="store_true",
                   help="check the odd-move results without native code")
    args = p.parse_args()
    library = args.native or HERE / "bin" / "verify_cold.dll"
    if not args.odd_only and not (args.native or sys.platform == "win32"):
        p.error("provide --native ./verify_cold.so or use --odd-only")
    print("Third and fourfold tests:", audit(501), flush=True)
    print("Twice-odd test and counts:", audit_twice_odd(501), flush=True)
    print("Arithmetic identities for move 68:", audit_reply_68(), flush=True)
    covered = set()
    with (HERE / "finite_checks.csv").open(encoding="utf-8-sig", newline="") as stream:
        for row in csv.DictReader(stream):
            q, s, t = (int(row[k]) for k in ("q", "fourth", "fifth"))
            observed = cold_check(q, s, t)
            if list(map(str, observed)) != list(row.values()):
                raise ValueError(f"cold replay mismatch for {(q, s, t)}")
            if (q, s) in covered:
                raise ValueError(f"duplicate row: {(q, s)}")
            covered.add((q, s))
    print(f"{len(covered)} cold replays passed", flush=True)
    for q, s, t in STRATEGIES:
        cert = HERE / "certificates" / f"{4*q}-{s}-{t}.gz"
        print(cert.name, check_strategy(cert, [16,40,4*q,s,t]), flush=True)
        covered.add((q, s))
    # By the fourfold theorem, s > q+6 always produces an ender.
    required = {(q,s) for q in range(1,22,2) for s in range(3,q+7,2)
                if not fourfold_is_ender(q, s)}
    if covered != required:
        raise ValueError(f"incorrect exception coverage: {covered ^ required}")
    print(f"Verified all {len(required)} exceptions for odd q from 1 to 21.")
    if not args.odd_only:
        from verify_cold import verify, self_test
        sequence = (16,40,116,35)
        self_test(library, sequence)
        verify(library, HERE / "certificates/116-35-verified.gz",
               HERE / "responses-116.csv", None, 24, sequence)


if __name__ == "__main__":
    main()
