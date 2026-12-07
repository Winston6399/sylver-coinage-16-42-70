"""Combine exact parity readouts, quiet enders and recorded P destinations after 16,40."""
from argparse import ArgumentParser
from collections import defaultdict
from itertools import combinations
from pathlib import Path
import json
from audit_frontier_priority import minimal, record_keys, initial_gaps
from pool_opening_replies import close


def refine(qrows, cases, cache, frozen, scan):
    current, historic, _, old_n, old_p = record_keys(cache,frozen,scan)
    records=Path(__file__).resolve().parent
    local=set()
    witnesses=json.loads((records.parent/"frontier"/"R-witnesses.json").read_text())
    for tag in ("even","exceptional_odd"):
        for m,w in witnesses[tag].items():
            local.add(minimal((16,40,68,86,int(m),w)))
    atlas=json.loads((records/"38-72-atlas-2049.json").read_text())
    for m,row in atlas["rows"].items():
        for w in row["wins"]:
            local.add(minimal((16,38,72,int(m),w)))
    lookup=defaultdict(list)
    pool=old_p|local
    for dest in pool:
        if len(dest)<=5:
            for u in dest:
                lookup[tuple(n for n in dest if n!=u)].append((u,dest))
    report={}
    for e in cases:
        row=qrows[str(e)]
        wins=list(row["winning_even"])+list(row["winning_odd"])
        missing=[]
        solutions={}
        for m in row["unknown_even"]+row["unknown_odd"]:
            key=minimal((16,40,e,m))
            if key in pool:
                wins.append(m)
                continue
            if current.get(key)=="N" or historic.get(key)=="N" or key in old_n:
                solutions[m]="recorded N"
                continue
            if m%2:
                g=initial_gaps(key)
                if g.bit_length()>2 and 2*g.bit_count()==g.bit_length():
                    solutions[m]="quiet ender"
                    continue
            choices=(a for n in range(len(key)+1) for a in combinations(key,n))
            w=next((w for a in choices for w,dest in lookup[a]
                    if w not in key and minimal((*key,w))==dest),None)
            if w is not None:
                solutions[m]=w
            else:
                missing.append(m)
        report[e]=dict(wins=sorted(set(wins)),remaining_even=sorted(m for m in missing if not m%2),
                       remaining_odd=sorted(m for m in missing if m%2),additional_labels=solutions)
    return report


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("union",type=Path)
    p.add_argument("cache",type=Path)
    p.add_argument("frozen",type=Path)
    p.add_argument("scan",type=Path)
    p.add_argument("cases",type=int,nargs="+")
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args()
    result=refine(json.loads(a.union.read_text()),a.cases,a.cache,a.frozen,a.scan)
    a.out.write_text(json.dumps(result,indent=2)+"\n",encoding="utf8")
    for e,row in result.items():
        print(e,row["wins"],len(row["remaining_even"]),row["remaining_odd"])
