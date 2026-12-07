"""Compute fifth-move sets for every Quiet End obligation after 16,38,72."""
from argparse import ArgumentParser
from pathlib import Path
import json
import sqlite3
import sys

sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'arena'))
from parity import bits, close, half_gaps
from project import project
from read_boards import FiniteBoards,initial_gaps
from winning_set import classify

BASE = (16,38,72)


def finite_atlas(path, base, extra=()):
    wins,periods=project(path,False,extra)
    root=half_gaps([x//2 for x in base])
    if any(x%2 for x in base) or not root or root.bit_length()!=2*root.bit_count():
        raise ValueError("the finite obligation list requires a symmetric even half")
    expected={2*u for u in bits(root)} | {u for u in bits(root) if u>=3 and u%2}
    rows={}
    with sqlite3.connect(path.resolve().as_uri()+'?mode=ro',uri=True,timeout=60) as db:
        db.execute('BEGIN')
        reader=FiniteBoards(db)
        for m in sorted(expected):
            if m%2:
                g=initial_gaps((*base,m))
                r=reader.responses(g)
                rows[m]=dict(wins=r['winning'],complete=not r['unknown'],
                             unclassified=r['unknown'],legal=r['legal'],direct=r['outcome'])
            else:
                h=close(root,m//2)
                if not db.execute('select 1 from blocks where h=?',(str(h),)).fetchone():
                    rows[m]=dict(complete=False,wins=[],missing_block=True)
                    continue
                r=classify([*base,m],db,reader,wins,periods)
                rows[m]=dict(wins=sorted(r['winning_even']+r['winning_odd']),complete=r['complete'],
                             unknown_even=r['unknown_even'],unknown_odd=r['unknown_odd_through_limit'],
                             cutoff=r['odd_cutoff'],through=r['checked_through'],reason=r['odd_reason'])
        blocks=db.execute('select count(*) from blocks').fetchone()[0]
    return rows,blocks


def atlas(path, supplement=None, extra=()):
    rows,blocks=finite_atlas(path,BASE,extra)
    if len(rows)!=68:
        raise ValueError("incorrect set of opening obligations")
    if supplement:
        extended,ep=project(supplement,False,extra)
        with sqlite3.connect(supplement.resolve().as_uri()+'?mode=ro',uri=True,timeout=60) as db:
            r=classify([*BASE,78],db,FiniteBoards(db),extended,ep)
        if r['odd_cutoff'] is not None and r['checked_through']>=r['odd_cutoff'] and not r['unknown_odd_through_limit']:
            new=sorted(r['winning_even']+r['winning_odd'])
            if not set(rows[78]['wins'])<=set(new):
                raise ValueError("inconsistent extension at move 78")
            rows[78]=dict(wins=new,complete=r['complete'],unknown_even=r['unknown_even'],unknown_odd=[],
                          cutoff=r['odd_cutoff'],through=r['checked_through'],reason=r['odd_reason'])
    return dict(base=BASE,blocks=blocks,complete_rows=sum(r['complete'] for r in rows.values()),
                rows_with_witness=sum(bool(r['wins']) for r in rows.values()),rows=rows)


if __name__=='__main__':
    p=ArgumentParser(description=__doc__)
    p.add_argument('database',type=Path)
    p.add_argument('--supplement78',type=Path)
    p.add_argument('--extra',type=Path,nargs='+',default=())
    p.add_argument('--out',type=Path,required=True)
    a=p.parse_args()
    result=atlas(a.database,a.supplement78,a.extra)
    a.out.write_text(json.dumps(result,indent=2)+'\n',encoding='utf8')
    print(result['complete_rows'],result['rows_with_witness'])
