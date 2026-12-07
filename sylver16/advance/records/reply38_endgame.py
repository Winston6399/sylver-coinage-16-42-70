"""Find every reply to the Frobenius move at the losing odd destinations."""
from argparse import ArgumentParser
import json
from pathlib import Path
import sqlite3
from gluing_threshold import gaps_of, check_case
from reply38_c72 import HALF, FiniteBoards
from read_boards import initial_gaps, child_gaps


def verify(db, positions):
    b=FiniteBoards(db)
    output=[]
    for e,q in positions:
        half=[*HALF,e//2,q]
        structure=check_case(gaps_of(half),half,2,q)
        g=initial_gaps((16,38,72,e,q))
        t=structure['t']
        if b.outcome(g)!='P' or g.bit_length()-1!=t:
            raise ValueError(("incorrect P board or Frobenius number",e,q))
        end=child_gaps(g,t)
        predicted=[x for x in structure['moves'] if b.outcome(child_gaps(end,x))=='P']
        direct=b.responses(end)
        if direct['unknown'] or not predicted or direct['winning']!=predicted:
            raise ValueError(("disagreement with full reply enumeration",e,q))
        output.append(dict(fourth=e,fifth=q,F=t,legal_after_F=direct['legal'],
                           exceptions=structure['moves'],winning_after_F=predicted))
    return output


if __name__=='__main__':
    p=ArgumentParser(description=__doc__)
    p.add_argument('database',type=Path)
    p.add_argument('--pair',type=int,nargs=2,action='append',required=True)
    p.add_argument('--out',type=Path,required=True)
    a=p.parse_args()
    with sqlite3.connect(a.database.resolve().as_uri()+'?mode=ro',uri=True,timeout=60) as db:
        db.execute('BEGIN')
        rows=verify(db,a.pair)
    a.out.write_text(json.dumps(rows,indent=2)+'\n',encoding='utf8')
    print([(r['fourth'],r['fifth'],r['winning_after_F']) for r in rows])
