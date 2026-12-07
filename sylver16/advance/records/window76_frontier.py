"""Test only fifth moves that can prevent a case-split proof for third move 76."""
from argparse import ArgumentParser
import json
from pathlib import Path
import sqlite3
import sys

from window76 import BASE,member,symmetric,apery
from audit_frontier_priority import minimal,record_keys,transfers
from compare_pair_tables import pair_facts
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/"arena"))
from read_boards import FiniteBoards,initial_gaps
from parity import half_gaps,close
from project import project


def scan(q,path,pool,tables):
    if q%2==0 or not member((4,10,19),q):
        raise ValueError("requires a safe odd in the symmetric quarter")
    e=2*q
    root=(*BASE,e)
    h=half_gaps((8,20,38,q),q+52)
    a=apery((8,20,38,q))
    f=max(a)-len(a)
    labels,_=project(path,False)
    rows={}
    with sqlite3.connect(path.resolve().as_uri()+"?mode=ro",uri=True) as db:
        boards=FiniteBoards(db)
        for m in range(2,2*f+1):
            if member(root,m) or member((*BASE,m),e):
                continue
            pos=(*root,m)
            if m%2 and symmetric(pos):
                continue
            k=minimal(pos)
            n=None
            if k in pool:
                n="P"
            elif any(t.get(k)=="N" for t in tables):
                n="N"
            if n is None:
                replies=transfers(k,pool)
                if replies:
                    n="N"
            if m%2:
                direct=boards.outcome(initial_gaps(pos))
            else:
                win=labels.get(close(h,m//2))
                direct=None if win is None else "N" if win else "P"
            if n and direct and n!=direct:
                raise ValueError(("disagreement",q,m,n,direct))
            rows[m]=n or direct or "?"
    return dict(q=q,even_frobenius_half=f,
                positive=[m for m,v in rows.items() if v=="P"],
                unknown=[m for m,v in rows.items() if v=="?"],
                negative=[m for m,v in rows.items() if v=="N"])


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("cache",type=Path)
    p.add_argument("frozen",type=Path)
    p.add_argument("scan",type=Path)
    p.add_argument("sicherman",type=Path)
    p.add_argument("q",type=int)
    p.add_argument("database",type=Path)
    p.add_argument("out",type=Path)
    a=p.parse_args()
    c,f,_,sn,pool=record_keys(a.cache,a.frozen,a.scan)
    _,added=pair_facts(json.loads(a.sicherman.read_text()))
    r=scan(a.q,a.database,pool|added,(c,f,dict.fromkeys(sn,"N")))
    a.out.write_text(json.dumps(r,indent=2)+"\n",encoding="utf8")
    print(r)
