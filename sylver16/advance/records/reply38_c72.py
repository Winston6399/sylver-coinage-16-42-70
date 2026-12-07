"""Read the seven residual witnesses and the odd obligations at 16,38,72."""
from argparse import ArgumentParser
from pathlib import Path
import json
import sqlite3
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'arena'))
from parity import half_gaps, close, bits
from read_boards import FiniteBoards

TARGETS = {68:257,78:367,84:139,100:245,106:137,116:229,154:119}
HALF = (8,19,36)


def proof(db, completed):
    boards = FiniteBoards(db)
    half = half_gaps(HALF)
    if boards.root != half or boards.top < 367:
        raise ValueError("expected the 8,19,36 domain through at least 367")
    rows = {}
    for move,witness in TARGETS.items():
        h = close(half,move//2)
        cell = db.execute('select win from blocks where h=?',(str(h),)).fetchone()
        if cell is None:
            if completed:
                raise ValueError(("missing witness block",move))
            continue
        if boards.pure(h,witness) != 'P':
            raise ValueError(("invalid published witness",move,witness))
        first = cell[0]
        if first is None or not (3 <= first <= witness) or boards.pure(h,first) != 'P':
            raise ValueError(("invalid first odd win",move,first))
        radius = close(h,first).bit_length()-1
        limit = first+2*max(0,radius)
        upto = min(boards.top,limit)
        odd_wins = []
        for q in range(3,upto+1,2):
            value = boards.pure(h,q)
            if value is None:
                raise ValueError(("missing finite odd position",move,q))
            if value == 'P':
                odd_wins.append(q)
        rows[move] = dict(published_P=witness,first_odd_P=first,odd_wins=odd_wins,
                          checked_through=upto,restoration_cutoff=limit,complete_odd=upto==limit)
    odd = {q:boards.pure(half,q) for q in bits(half) if q>=3 and q%2}
    if completed and set(odd.values()) != {'N'}:
        raise ValueError(("unconfirmed odd obligations",odd))
    return dict(board=[16,38,72],through=boards.top,blocks=db.execute('select count(*) from blocks').fetchone()[0],
                residual=rows,pending=sorted(TARGETS.keys()-rows.keys()),odd=odd)


if __name__ == '__main__':
    p = ArgumentParser(description=__doc__)
    p.add_argument('database',type=Path)
    p.add_argument('--allow-partial',action='store_true')
    p.add_argument('--out',type=Path,required=True)
    a = p.parse_args()
    with sqlite3.connect(a.database.resolve().as_uri()+'?mode=ro',uri=True,timeout=60) as db:
        db.execute('BEGIN')
        result=proof(db,not a.allow_partial)
    a.out.write_text(json.dumps(result,indent=2)+'\n',encoding='utf8')
    print(result['residual'],result['pending'])
