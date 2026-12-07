"""Check the explicit opening family using shortest-path Apéry membership."""
from argparse import ArgumentParser
import json
from pathlib import Path
from window76 import member, apery

def check(last):
    fixed_count = shift_count = 0
    for m in range(1, last+1):
        coins = (4, 4*m+1, 4*m+3)
        F = max(apery(coins))-4
        a = 4*m-1
        assert F == 8*m-2
        gaps = {i for i in range(1, F+1) if not member(coins, i)}
        maximal = {i for i in gaps if all(member(coins, i+k) for k in coins)}
        assert maximal == {a,F} and len(gaps) == 4*m
        fixed = {d for d in gaps if not member((*coins,d), a)}
        expected = {4*j+2 for j in range(2*m)}
        expected.update(4*j+1 for j in range(m) if 3*(4*j+1)>a)
        assert fixed == expected
        offsets = {u for u in range(-a, F+1) if member(coins,F-u) and not member(coins,a-u)}
        assert offsets == {v+4*j for v in (2,1-4*m) for j in range(2*m)}
        assert len(fixed)+2*len(offsets) == 11*m-(m+2)//3
        fixed_count += len(fixed)
        shift_count += len(offsets)
    return dict(first_m=1,last_m=last,total_fixed=fixed_count,total_offsets=shift_count)

if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("--last",type=int,default=128)
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args()
    if a.last<1: p.error("expected at least one parameter")
    result=check(a.last)
    a.out.write_text(json.dumps(result,indent=2)+"\n",encoding="utf8")
    print(result)
