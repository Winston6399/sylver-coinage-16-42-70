"""Test replies to the outstanding fourth moves using completed parity blocks."""
from argparse import ArgumentParser
from collections import defaultdict
from contextlib import ExitStack, closing
from pathlib import Path
import json
import sqlite3
import sys
from pool_opening_replies import all_even, bits, close, load_blocks

DIR=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(DIR/"arena"))
from read_boards import FiniteBoards, child_gaps, initial_gaps
from parity import half_gaps


def scan(paths, frontier, cases):
    blocks=load_blocks(paths)
    labels=all_even(blocks)
    queries=defaultdict(list)
    rows={}

    def add(h,parent,m,gaps=None):
        if h not in blocks:
            rows[parent]["unknown"]+=1
            return
        queries[blocks[h][3]].append((h,parent,m,gaps))

    for e in cases:
        f=frontier[str(e)]
        for m in f["remaining_even"]+f["remaining_odd"]:
            parent=(e,m)
            out=rows[parent]=dict(witnesses=[],unknown=0)
            if m%2:
                g=initial_gaps((16,40,e,m))
                h=sum(1<<(x//2) for x in bits(g) if not x%2)
                for w in bits(g&~2):
                    child=child_gaps(g,w)
                    hh=sum(1<<(x//2) for x in bits(child) if not x%2)
                    add(hh,parent,w,child)
            else:
                h=half_gaps((8,20,e//2,m//2),3*(e//2)+12)
                for d in bits(h):
                    hh=close(h,d)
                    if labels.get(hh)=="P":
                        out["witnesses"].append(2*d)
                    elif labels.get(hh)!="N":
                        out["unknown"]+=1
                    if d>=3 and d%2:
                        add(hh,parent,d)
                # The unfixed odd tail requires a separate proof for a long half.
                out["tail_open"]=h.bit_length()!=2*h.bit_count()
    for path,group in queries.items():
        with closing(sqlite3.connect(path.resolve().as_uri()+"?mode=ro",uri=True)) as db:
            reader=FiniteBoards(db)
            for h,parent,w,g in sorted(group,key=lambda x:x[0]):
                value=reader.outcome(g) if g is not None else reader.pure(h,w)
                if value=="P":
                    rows[parent]["witnesses"].append(w)
                elif value is None:
                    rows[parent]["unknown"]+=1
            reader.group.cache_clear()
    return {f"{e},{m}":dict(witnesses=sorted(r["witnesses"]),unknown=r["unknown"],
                              tail_open=r.get("tail_open",False))
            for (e,m),r in rows.items()}


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("frontier",type=Path)
    p.add_argument("paths",type=Path,nargs="+")
    p.add_argument("--cases",type=int,nargs="+",required=True)
    p.add_argument("--out",type=Path,required=True)
    args=p.parse_args()
    result=scan(args.paths,json.loads(args.frontier.read_text()),args.cases)
    args.out.write_text(json.dumps(result,indent=2)+"\n",encoding="utf8")
