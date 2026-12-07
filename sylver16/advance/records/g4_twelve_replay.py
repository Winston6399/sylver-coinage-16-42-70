"""Replay the four residual labels that decide the response 12 after G+222."""
from argparse import ArgumentParser
from contextlib import closing
import json
from pathlib import Path
import sqlite3
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"arena"))
from parity import close, half_gaps
from read_boards import FiniteBoards

def replay(path):
    h = half_gaps((6,8,10,111,113),511)
    tests = ((109,None,"N"),(115,None,"N"),(218,5821,"P"),(230,2683,"P"))
    rows = []
    with closing(sqlite3.connect(path.resolve().as_uri()+"?mode=ro",uri=True)) as db:
        boards = FiniteBoards(db)
        for move, reply, expected in tests:
            if reply is None:
                label = boards.pure(h,move)
            else:
                if not h >> (move//2) & 1 or reply < 3 or reply%2 != 1:
                    raise ValueError(("illegal",move,reply))
                label = boards.pure(close(h,move//2),reply)
            if label != expected: raise ValueError((move,reply,label,expected))
            rows.append(dict(move=move,reply=reply,queried_label=label))
    return rows

if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("database",type=Path)
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args()
    result=replay(a.database)
    a.out.write_text(json.dumps(result,indent=2)+"\n",encoding="utf8")
    print(result)
