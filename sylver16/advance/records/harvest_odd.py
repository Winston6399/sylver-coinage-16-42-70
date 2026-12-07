"""Recover canonical P positions from first odd hits at every completed half block."""
from argparse import ArgumentParser
from functools import lru_cache
import json
from pathlib import Path
import sqlite3
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/"arena"))
from parity import close


@lru_cache(maxsize=200000)
def generators(h):
    m=1
    while h>>m&1:
        m+=1
    bound=max(m,h.bit_length()-1+m)
    members=((1<<(bound+1))-2)&~h
    needed=members
    result=[]
    while needed:
        bit=needed & -needed
        k=bit.bit_length()-1
        result.append(k)
        needed &= ~bit & ~(members<<k)
    return tuple(result)


def pool(paths):
    facts={}
    for path in paths:
        with sqlite3.connect(path.resolve().as_uri()+"?mode=ro",uri=True,timeout=120) as db:
            rows=db.execute("SELECT h,win FROM blocks WHERE win>0").fetchall()
        for mask,w in rows:
            h=int(mask)
            half=close(h,w)
            k=tuple(sorted([w]+[2*c for c in generators(half) if c!=w]))
            if k not in facts:
                facts[k]=(path.name,mask,w)
    return facts


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("out",type=Path)
    p.add_argument("dbs",type=Path,nargs="+")
    a=p.parse_args()
    items=pool(a.dbs)
    print("unique canonical P positions",len(items))
    a.out.write_text(json.dumps([[k,*row] for k,row in sorted(items.items())])+"\n",encoding="utf8")
