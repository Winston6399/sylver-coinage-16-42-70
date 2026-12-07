"""Recompute any of the eight ordinary P witnesses for row 282."""
from argparse import ArgumentParser
import json
from pathlib import Path
from g4_odd_cone import BYTE16, columns, initial_gaps, make_library
from window76 import member

ROOT = (16,20,28,282,294)
REPLIES = {135:185,143:377,145:82,153:287,270:315,286:565,290:575,306:159}


def replay(library, test, slots, budget):
    witness = REPLIES[test]
    if member(ROOT,test) or member((*ROOT,test),witness):
        raise ValueError("illegal step of the ordinary witness")
    g = initial_gaps((*ROOT,test,witness))
    shape = columns(g)
    lib, buffers = make_library(library,shape,22,slots)
    lib.reset_work(budget)
    raw = lib.evaluate(BYTE16(*shape))
    if raw != 0:
        raise ValueError(("P outcome not established",test,raw))
    return dict(test=test,witness=witness,raw=raw,F=g.bit_length()-1,genus=g.bit_count())


if __name__ == "__main__":
    p = ArgumentParser(description=__doc__)
    p.add_argument("library",type=Path)
    p.add_argument("--tests",type=int,nargs="+",choices=sorted(REPLIES),default=sorted(REPLIES))
    p.add_argument("--slots",type=int,default=25)
    p.add_argument("--budget",type=int,default=10_000_000_000)
    args = p.parse_args()
    for test in args.tests:
        print(json.dumps(replay(args.library,test,args.slots,args.budget)),flush=True)
