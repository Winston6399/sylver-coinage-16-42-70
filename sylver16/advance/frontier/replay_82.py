"""Verify the winning reply 53 to the fifth move 82, by either computation."""
import argparse
import ctypes
import gzip
from pathlib import Path
import sys

from verify_strip import BASE, HERE, PROJECT
from finite_checks import initial_gaps
from verify_cold import Checker

ROOT = (*BASE,82,53)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument("--cold",type=Path,help="compiled verify_cold library")
    group.add_argument("--enumerate",type=Path,help="compiled enumerate library")
    parser.add_argument("--moves",type=int,nargs="+",default=ROOT,
                        help="override the position for a fresh enumeration")
    args = parser.parse_args()
    moves = tuple(args.moves)
    from math import gcd
    if 16 not in moves or min(moves)<2 or gcd(*moves)!=1:
        parser.error("the enumeration requires a finite position containing 16")
    gaps = initial_gaps(moves)
    if gaps.bit_length()>240:
        parser.error("this key format accepts Frobenius numbers through 239")
    if moves==ROOT:
        assert gaps.bit_length()-1 == 163 and gaps.bit_count() == 96
    if args.cold:
        if moves!=ROOT:
            parser.error("the supplied certificate belongs to the default position")
        raw = gzip.decompress((HERE / "82-53-p.gz").read_bytes())
        checker = Checker(args.cold,raw,24)
        assert checker.p(gaps), "independent strategy verification failed"
        print("P",sorted(ROOT),"certified P states",checker.lib.statistic(0))
    else:
        sys.path.insert(0,str(PROJECT/"discovery"))
        from frontier38 import make_library, BYTE16, heights
        lib,buffers = make_library(args.enumerate,[0]+[15]*15,2,26)
        lib.enumerate_root.argtypes = [ctypes.POINTER(ctypes.c_ubyte),ctypes.c_uint64]
        lib.enumerated_nodes.restype = lib.enumerated_p.restype = ctypes.c_uint64
        result = lib.enumerate_root(BYTE16(*heights(gaps)),4_000_000_000)
        assert result in (0,1), ("incomplete enumeration",result)
        if moves==ROOT:
            assert result==0
        print("P" if result==0 else "N",sorted(moves),"enumerated boards",lib.enumerated_nodes(),
              "P boards",lib.enumerated_p())


if __name__ == "__main__":
    main()
