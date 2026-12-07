"""Combine ordinary odd fourth moves with exact all-even projections for G=(16,20,28)."""
from argparse import ArgumentParser
from pathlib import Path
import json
import sys

sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"arena"))
from parity import close, half_gaps
from project import project


def bound(domain, supplements, cones):
    table,_ = project(domain,False,supplements)
    odd = {}
    for path in cones:
        scan = json.loads(path.read_text())
        for s,(outcome,reply) in scan["rows"].items():
            s = int(s)
            if outcome == "N":
                if not reply or s % 2 == 0:
                    raise ValueError((s,reply))
                odd[s] = reply
    # Below 90 the earlier published even table and the move 12 -> 8 apply.
    even = {}
    for e in range(90, max(odd)+1, 4):
        h = half_gaps((8,10,14,e//2),511)
        w = table.get(h)
        if not w:
            continue
        if w % 2 == 0 and (not ((h >> (w//2)) & 1) or table.get(close(h,w//2)) != 0):
            raise ValueError(("uncertified even response",e,w))
        even[e] = w
    limit = 90
    while limit % 4 == 0 or limit in even or limit in odd:
        limit += 1
    return dict(base=[16,20,28], first_unexcluded=limit,
                earlier_even_through=86, odd=odd, even_from_90=even)


def layer_witnesses(path, limit):
    sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"frontier"))
    from layer_root import read_first_hits,classify,gap_mask,halves,indices,adjoin
    h=gap_mask([8,10,14,109])
    groups=sorted(halves(h),key=lambda g:(g.bit_count(),g))
    label,answer,_,_=classify(read_first_hits(path,h,groups),groups)
    replies={}
    for e in range(90,limit,4):
        g=gap_mask([8,10,14,e//2])
        if label.get(g)=="N":
            replies[e]=answer[g]
        else:
            win=next((2*d for d in indices(g) if label.get(adjoin(g,d))=="P"),None)
            if win is None:
                raise ValueError(("no independent even refutation",e))
            replies[e]=win
    return replies


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("domain",type=Path)
    p.add_argument("--supplements",type=Path,nargs="+",required=True)
    p.add_argument("--cones",type=Path,nargs="+",required=True)
    p.add_argument("--layer",type=Path,help="verify each new even exclusion from the independent 109 domain")
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args()
    r=bound(a.domain,a.supplements,a.cones)
    if a.layer:
        r["independent_even_from_90"]=layer_witnesses(a.layer,r["first_unexcluded"])
    a.out.write_text(json.dumps(r,indent=2)+"\n",encoding="utf8")
    print("First unexcluded fourth move:",r["first_unexcluded"])
