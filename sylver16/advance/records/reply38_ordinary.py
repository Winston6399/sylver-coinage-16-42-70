"""Prove one of the seven published residual moves for the second reply 38."""
from argparse import ArgumentParser
import json
from pathlib import Path
from fourth_atlas import BYTE16, heights, initial_gaps, make_library, ordinary_replay

CANDIDATES={84:139,154:119,106:137,116:229,100:245,68:257,78:367}

def verify(enum,checker,move,slots,budget):
    odd=CANDIDATES[move]
    return verify_board(enum,checker,(16,38,72,move,odd),slots,budget)


def verify_board(enum,checker,base,slots,budget):
    gaps=initial_gaps(base)
    shape=heights(gaps)
    if gaps.bit_length()>512 or max(shape)>32 or sum(v.bit_length() for v in shape)>64:
        raise ValueError(("unsupported columns",shape))
    lib,storage=make_library(enum,shape,23,slots)
    lib.reset_work(budget)
    result=lib.evaluate(BYTE16(*shape))
    if result!=0: raise ValueError(("finite P proof unavailable",base,result))
    check,used=ordinary_replay(checker,gaps,storage[-1],slots)
    if not check(gaps,0): raise ValueError(("independent P proof failed",base))
    return dict(coins=base,outcome="P",frobenius=gaps.bit_length()-1,genus=gaps.bit_count(),
                root_safe_moves=gaps.bit_count()-1,verified_P=used())

if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("enum",type=Path)
    p.add_argument("checker",type=Path)
    p.add_argument("move",type=int,choices=sorted(CANDIDATES))
    p.add_argument("--slots",type=int,default=26)
    p.add_argument("--budget",type=int,default=4_000_000_000)
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args()
    row=verify(a.enum,a.checker,a.move,a.slots,a.budget)
    a.out.write_text(json.dumps(row,indent=2)+"\n",encoding="utf8")
    print(row)
