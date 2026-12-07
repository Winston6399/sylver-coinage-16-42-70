"""Read and check witnesses for every obligation in LastEven.root_iff."""
from argparse import ArgumentParser
import json
from pathlib import Path
import sqlite3
import sys

sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"arena"))
from parity import bits,close,half_gaps
from project import project
from read_boards import FiniteBoards,initial_gaps

BASE=(16,40,68,86)


def prove(path):
    h=half_gaps((8,20,34,43))
    assert h.bit_length()==90 and h.bit_count()==45
    assert all(((h>>i)^(h>>(89-i))) & 1 for i in range(90))
    wins,_=project(path,False)
    if wins.get(h)!=0: raise ValueError("root outcome missing or not P")
    even={}
    odd={}
    with sqlite3.connect(f"{path.resolve().as_uri()}?mode=ro",uri=True) as db:
        b=FiniteBoards(db)
        for gap in bits(h):
            e=2*gap
            half=close(h,gap)
            w=wins.get(half)
            if not w: raise ValueError(("unclassified or winning even option",e))
            if w%2:
                assert b.outcome(initial_gaps((*BASE,e,w)))=="P"
            else:
                assert (half>>(w//2))&1 and wins.get(close(half,w//2))==0
            even[e]=w
            if gap>1 and gap%2:
                ans=b.responses(initial_gaps((*BASE,gap)))
                assert ans["outcome"]=="N" and ans["winning"]
                odd[gap]=ans["winning"][0]
    assert (len(even),len(odd))==(45,32)
    return dict(coins=BASE,outcome="P",half_F=89,even=even,exceptional_odd=odd)


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("database",type=Path)
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args()
    a.out.write_text(json.dumps(prove(a.database),indent=2)+"\n",encoding="utf8")
