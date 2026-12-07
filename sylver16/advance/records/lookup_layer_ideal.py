"""Compare one arbitrary finite board in a layer checkpoint and a half-first database."""
from argparse import ArgumentParser
from pathlib import Path
import gzip
import json
import sqlite3
import sys
from fixed76_lookup import components,initial_gaps

sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'arena'))
from search import IdealIndex,halves
from read_boards import FiniteBoards


def verify(coins,snapshot,database):
    board=initial_gaps(coins)
    h,t,i=components(board)
    with gzip.open(snapshot,'rb') as src:
        fmt,domain,n,r,top=json.loads(src.readline())
        if fmt!='profile-v2' or h&~domain or not max(3,top-2*r)<=t<=top:
            raise ValueError('profile is outside the retained layer window')
        groups=sorted(halves(domain),key=lambda g:(g.bit_count(),g))
        sizes=[IdealIndex(k).count(k) for k in groups]
        if sum(sizes)!=n:
            raise ValueError('incorrect number of profiles')
        index=IdealIndex(h)
        j=index.rank(i)
        if index.unrank(j)!=i:
            raise ValueError('ideal index failed to round trip')
        z=sum(sizes[:groups.index(h)])+j
        src.seek(4*len(groups)*(r+2)+(t//2%(r+1))*((n+3)//4)+z//4,1)
        raw=src.read(1)
        if len(raw)!=1:
            raise ValueError('truncated layer')
        tag=(raw[0]>>(2*(z%4)))&3
    with sqlite3.connect(database.resolve().as_uri()+'?mode=ro',uri=True) as db:
        label=FiniteBoards(db).outcome(board)
    if tag not in (0,1) or label!=('P' if tag else 'N'):
        raise ValueError(('engines disagree',coins,t,j,tag,label))
    return dict(coins=coins,outcome=label,genus=board.bit_count(),F=board.bit_length()-1,
                half=h,anchor=t,ideal=i,rank=j,domain=domain,profiles=n,through=top)


if __name__=='__main__':
    p=ArgumentParser(description=__doc__)
    p.add_argument('snapshot',type=Path)
    p.add_argument('database',type=Path)
    p.add_argument('coins',type=int,nargs='+')
    p.add_argument('--out',type=Path)
    a=p.parse_args()
    s=json.dumps(verify(a.coins,a.snapshot,a.database))
    if a.out:a.out.write_text(s+'\n',encoding='utf8')
    print(s)
