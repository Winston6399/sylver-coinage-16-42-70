"""Classify all finite-test rows of the winning fourth move 62 after 16,42,82."""
from argparse import ArgumentParser
from pathlib import Path
import json
import sqlite3
import sys

sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'arena'))
from parity import bits, close, half_gaps
from project import project
from read_boards import FiniteBoards, initial_gaps
from winning_set import classify


def atlas(base, extra):
    coins = (16,42,62,82)
    h = half_gaps([c//2 for c in coins])
    won, periods = project(base,False,extra)
    dbs = [sqlite3.connect(f'{p.resolve().as_uri()}?mode=ro',uri=True) for p in (base,*extra)]
    boards = [FiniteBoards(d) for d in dbs]
    rows = {}
    for m in sorted({2*d for d in bits(h)} | {d for d in bits(h) if d>=3 and d%2}):
        dest = (*coins,m)
        if m%2:
            res = boards[0].responses(initial_gaps(dest))
            assert res['outcome']=='N' and res['winning'] and not res['unknown']
            row = dict(wins=res['winning'],complete=True,legal=res['legal'])
        else:
            k = close(h,m//2)
            j = max((i for i,b in enumerate(boards) if not k&~b.root),key=lambda i:boards[i].top)
            res = classify(dest,dbs[j],boards[j],won,periods)
            if res['unknown_odd_through_limit']:
                raise ValueError(('missing odd outcomes',m))
            row = dict(wins=sorted(res['winning_odd']+res['winning_even']),
                       complete=res['complete'],odd_cutoff=res['odd_cutoff'],
                       through=res['checked_through'],unknown_even=res['unknown_even'])
        if not row['wins']:
            raise ValueError(('no winning response',m))
        rows[m] = row
    for d in dbs:
        d.close()
    return dict(coins=coins,rows=rows,complete_rows=sum(z['complete'] for z in rows.values()),
                odd_rows=sum(m%2 for m in rows))


if __name__=='__main__':
    p = ArgumentParser(description=__doc__)
    p.add_argument('out',type=Path)
    p.add_argument('base',type=Path)
    p.add_argument('extra',nargs='+',type=Path)
    a = p.parse_args()
    result = atlas(a.base,a.extra)
    a.out.write_text(json.dumps(result,indent=2)+'\n',encoding='utf8')
    print(result['complete_rows'],len(result['rows']),sum(len(v['wins']) for v in result['rows'].values()))
