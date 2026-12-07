"""Recover the entire winning set at an all-even position when both tails close."""
from argparse import ArgumentParser
import json
from pathlib import Path
import sqlite3

from parity import bits,close,half_gaps
from project import project
from read_boards import FiniteBoards,initial_gaps


def classify(coins,db,boards,wins,periods):
    if not coins or any(c<2 or c%2 for c in coins):raise ValueError('expected positive even coins')
    h=half_gaps([c//2 for c in coins],max(127,boards.root.bit_length()-1))
    if h & ~boards.root:raise ValueError('position outside the chosen database')
    row=db.execute('SELECT win FROM blocks WHERE h=?',(str(h),)).fetchone()
    first=row[0] if row else None
    r=h.bit_length()-1
    period=periods.get(h)
    if first:
        cutoff=first+2*max(0,close(h,first).bit_length()-1)
        reason='restoration'
    elif h and 2*h.bit_count()==r+1:
        cutoff=r
        reason='symmetric half'
    elif row and period is not None:
        # One entire period must be contained in the observed prefix.
        cutoff=max(3,period[0]+2*(period[1]-1))
        reason='period'
    else:
        cutoff=None
        reason=None
    odds=[]
    seen=[]
    limit=min(boards.top,cutoff) if cutoff is not None else boards.top
    for s in range(3,limit+1,2):
        result=boards.pure(h,s)
        if result=='P':odds.append(s)
        if result is None:seen.append(s)
    evens=[2*d for d in bits(h) if wins.get(close(h,d))==0]
    missing=[2*d for d in bits(h) if wins.get(close(h,d)) is None]
    return dict(coins=coins,winning_odd=odds,winning_even=evens,
                unknown_even=missing,unknown_odd_through_limit=seen,checked_through=limit,
                odd_cutoff=cutoff,odd_reason=reason,
                complete=not missing and not seen and cutoff is not None and cutoff<=boards.top)


def main():
    p=ArgumentParser(description=__doc__)
    p.add_argument('database',type=Path)
    p.add_argument('--supplement',type=Path,nargs='+',default=(),
                   help='additional exact all-even outcomes or tail periods')
    p.add_argument('--coins',type=int,nargs='+',action='append',required=True)
    p.add_argument('--out',type=Path)
    a=p.parse_args()
    wins,periods=project(a.database,False,a.supplement)
    with sqlite3.connect(f'{a.database.resolve().as_uri()}?mode=ro',uri=True,timeout=60) as db:
        db.execute('BEGIN')
        boards=FiniteBoards(db)
        result=[classify(coins,db,boards,wins,periods) for coins in a.coins]
    msg=json.dumps(result)
    if a.out:a.out.write_text(msg+'\n',encoding='utf-8')
    else:print(msg)


if __name__=='__main__':main()
