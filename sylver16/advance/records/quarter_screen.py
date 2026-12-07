"""Screen actual second moves 4v with the symmetric-quarter test and named outcomes."""
from argparse import ArgumentParser
from collections import defaultdict
from functools import lru_cache
from itertools import combinations
import json
from math import gcd
from pathlib import Path
from audit_frontier_priority import minimal,record_keys
from compare_pair_tables import pair_facts
from window76 import apery,member,symmetric


class Catalog:
    def __init__(self,c,f,sp,sn,pool,pairs):
        self.pos=pool
        self.neg={k for d in (c,f) for k,v in d.items() if v=="N"}|sn
        self.pairs=pairs
        self.extra=defaultdict(list)
        for target in sorted(pool):
            for i,t in enumerate(target):
                self.extra[target[:i]+target[i+1:]].append((t,target))

    @lru_cache(maxsize=200000)
    def label(self,k):
        if k in self.pos:
            return "P"
        if k in self.neg:
            return "N"
        if gcd(*k)==1:
            a=apery(k)
            f=max(a)-len(a)
            if f==1:
                return "P"
            if symmetric(k):
                return "N"
        for l in range(len(k)+1):
            for part in combinations(k,l):
                for t,dest in self.extra.get(part,()):
                    if t not in k and not member(k,t) and all(member(dest,x) for x in k):
                        return "N"
                if part in self.pairs and self.pairs[part][1] and len(k)==l+1:
                    t,=set(k)-set(part)
                    if t not in self.pairs[part][0]:
                        return "N"
        return "?"


def screen(catalog,v,qmax):
    root=(16,4*v)
    quarter=(4,v)
    f=3*v-4
    gaps=[d for d in range(1,f+1) if not member(quarter,d)]
    out=[]
    for q in range(v,qmax+1,2):
        if not member(quarter,q):
            continue
        e=2*q
        nextk=minimal((*root,e))
        target={4*d for d in gaps}
        for d in gaps:
            for s in (q-2*d,q+2*d):
                target.update((s,2*s))
        unknown=[]
        p=[]
        for m in sorted(target):
            if m<2 or member(nextk,m) or member((*root,m),e):
                continue
            k=minimal((*nextk,m))
            label=catalog.label(k)
            if label=="P":
                p.append(m)
                break
            if label=="?":
                unknown.append(m)
        if not p:
            out.append({"second":4*v,"third":e,"unknown":unknown})
    return out


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    for n in ("cache","frozen","scan","sicherman","out"):
        p.add_argument(n,type=Path)
    p.add_argument("--native-odd",type=Path)
    p.add_argument("--max-q",type=int,default=81)
    p.add_argument("--v",type=int,nargs="+",required=True)
    a=p.parse_args()
    c,f,sp,sn,pool=record_keys(a.cache,a.frozen,a.scan)
    pairs,extra=pair_facts(json.loads(a.sicherman.read_text()))
    # Additional certified U,Y,Z nodes in the October opening ledger.
    ledger={minimal(row) for row in ((16,26,88),(16,28,58),(16,30,56),(16,23,36),
                                      (16,11,58),(16,37,62),(16,33,86),(16,17,90),
                                      (16,13,140),(16,21,156))}
    local={minimal(row) for row in ((16,40,68,86),(16,40,54,60),(16,40,54,52))}
    if a.native_odd:
        local.update(tuple(r[0]) for r in json.loads(a.native_odd.read_text()))
    catalog=Catalog(c,f,sp,sn,pool|extra|ledger|local,pairs)
    rows=sorted((r for v in a.v for r in screen(catalog,v,a.max_q)),key=lambda r:(len(r["unknown"]),r["second"],r["third"]))
    a.out.write_text(json.dumps(rows)+"\n",encoding="utf8")
    print([(r["second"],r["third"],len(r["unknown"])) for r in rows[:15]])
