"""Count every one-move predecessor containing 16 of the P target 16,42,70."""
from itertools import product
from hashlib import sha256
from argparse import ArgumentParser
from pathlib import Path
import json
from opening70_projection import ROOT,adjoin,gap_mask,indices

def apery(h):
    return [next(i for i in range(r,h.bit_length()+9,8) if not(h>>i)&1) for r in range(8)]

def enumerate_predecessors(m):
    base=gap_mask((8,56-m))
    lower=apery(ROOT);upper=apery(base)
    valid=set()
    for w in product(*(range(a,b+1,8) for a,b in zip(lower,upper))):
        if w[m%8]<=m:continue
        if any(w[(i+j)%8]>w[i]+w[j] for i in range(1,8) for j in range(i,8)):continue
        h=sum(1<<i for r in range(8) for i in range(r,w[r],8))
        valid.add(h)
    bfs={base}
    stack=[base]
    while stack:
        h=stack.pop()
        for d in indices(h&~ROOT&~(1<<m)):
            child=adjoin(h,d)
            if (child>>m)&1 and child not in bfs:
                stack.append(child);bfs.add(child)
    assert bfs==valid and all(adjoin(h,m)==ROOT for h in valid)
    digest=sha256()
    for h in sorted(valid):digest.update(f"{h}\n".encode())
    return dict(move=2*m,parents=len(valid),mask_sha256=digest.hexdigest(),least=min(valid),largest=max(valid))

if __name__=="__main__":
    p=ArgumentParser(description=__doc__);p.add_argument("--out",type=Path)
    a=p.parse_args()
    result=[enumerate_predecessors(m) for m in (21,35)]
    if a.out:a.out.write_text(json.dumps(result,indent=2)+"\n")
    print(result)
