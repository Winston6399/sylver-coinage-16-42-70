"""Verify the three complete winning sets by both game recurrences from fresh tables."""
from argparse import ArgumentParser
from pathlib import Path
import sqlite3
import tempfile

from census import layer_conclusions
from parity import bits,close,half_gaps,run
from project import project
from read_boards import FiniteBoards
from search import search
from winning_set import classify

CASES=(
    ((16,26,34,40),231,(46,),(77,)),
    ((16,26,40,46),253,(34,),(177,)),
    ((16,34,40,46),231,(26,),(59,63)),
)


def main():
    p=ArgumentParser(description=__doc__)
    p.add_argument('half_first',type=Path)
    p.add_argument('layer_first',type=Path)
    a=p.parse_args()
    # The layer-first check uses exactly two published small P positions.
    # The half-first check below independently computes its required subgames.
    anchors={half_gaps((4,10,13)),half_gaps((6,8,9))}
    with tempfile.TemporaryDirectory() as folder:
        for coins,top,even,odd in CASES:
            half=tuple(c//2 for c in coins)
            h=half_gaps(half)
            dbfile=Path(folder)/f'{h}.sqlite'
            run(a.half_first,half,1025,database=dbfile)
            wins,periods=project(dbfile,False)
            with sqlite3.connect(dbfile) as db:
                first=classify(coins,db,FiniteBoards(db),wins,periods)
            if not first['complete'] or tuple(first['winning_even'])!=even or tuple(first['winning_odd'])!=odd:
                raise ValueError(('half-first disagreement',first))
            snapshot=Path(folder)/f'{h}.gz'
            second=search(a.layer_first,h,top,checkpoint=snapshot,all_odd=True)
            results=layer_conclusions(snapshot,anchors)
            children=[(2*d,results[close(h,d)]) for d in bits(h)]
            if (not second['complete_odd'] or tuple(second['odd_wins'])!=odd
                    or any(v is None for _,v in children) or tuple(m for m,v in children if v==0)!=even):
                raise ValueError(('layer-first disagreement',coins,second,children))
            print(coins,'winning evens',even,'winning odds',odd,flush=True)


if __name__=='__main__':main()
