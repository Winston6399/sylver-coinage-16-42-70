"""Classify every immediate predecessor of R that contains the opening 16."""
from pathlib import Path
import json
import sys

sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from ideal_index import IdealIndex,adjoin,gap_mask,indices

ATOMS=(8,20,34,43)


def finite(m):
    h=gap_mask(ATOMS)
    start=gap_mask(tuple(x for x in ATOMS if x!=m))
    def children(g,lower):
        for d in indices((g & ~h) >> lower):
            x=d+lower
            if x==m: continue
            nxt=adjoin(g,x)
            if nxt>>m&1: yield x,nxt
    seen={start}
    todo=[start]
    while todo:
        for _,child in children(todo.pop(),0):
            if child not in seen:
                seen.add(child)
                todo.append(child)
    def sorted_extensions(g,lower):
        return 1+sum(sorted_extensions(nxt,x+1) for x,nxt in children(g,lower))
    assert len(seen)==sorted_extensions(start,0)
    assert all(adjoin(g,m)==h for g in seen)
    return len(seen)


def families():
    k=gap_mask((4,10,17))
    index=IdealIndex(k)
    ideals=[index.unrank(i) for i in range(index.count(k))]
    c=k.bit_length()
    # B is represented by a gap mask. a+B lies in K exactly when
    # every gap g>=a of K has g-a outside B.
    prefix={a:sum(not ((k>>a)&~b) for b in ideals) for a in range(1,c)}
    return dict(conductor=c,ideals=len(ideals),counts_by_minimum=prefix)


if __name__=="__main__":
    print(json.dumps(dict(reply40=finite(20),reply68=finite(34),reply86=families()),indent=2))
