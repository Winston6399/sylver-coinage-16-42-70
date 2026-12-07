"""Classify finite fifth-move boards by looking up their children across parity domains."""
from argparse import ArgumentParser
from collections import defaultdict
from contextlib import closing
from pathlib import Path
import json
import sqlite3
import struct
import sys
import zlib

from fourth_atlas import initial_gaps
from pool_opening_replies import load_blocks

sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from ideal_index import IdealIndex, adjoin, indices


def components(g):
    # The smallest odd member exists since the board is cofinite.
    t=1
    while g>>t&1:
        t+=2
    h=sum(1<<(v//2) for v in indices(g) if v%2==0)
    i=sum(1<<((v-t)//2) for v in indices(g) if v>t and v%2)
    return h,t,i


def lookup(boards,blocks):
    labels={}
    requests=defaultdict(lambda:defaultdict(list))
    for g in boards:
        if g==2:
            labels[g]="P"
        elif g&12!=12 or g.bit_length() in (2*g.bit_count(),2*g.bit_count()-1):
            # For even F=2g-2, only the middle gap can lack a complementary
            # member. Playing that gap already generates F by doubling.
            labels[g]="N"
        else:
            h,t,i=components(g)
            if h in blocks and t<=blocks[h][0]:
                requests[blocks[h][3]][h].append((t,i,g))
    for path,groups in requests.items():
        with closing(sqlite3.connect(path.resolve().as_uri()+"?mode=ro",uri=True,timeout=120)) as db:
            for h,queries in groups.items():
                n,blob=db.execute("select n,data from blocks where h=?",(str(h),)).fetchone()
                data=zlib.decompress(blob)
                stride=4+(n+7)//8
                if len(data)%stride:raise ValueError("incomplete parity block")
                starts={struct.unpack_from("<I",data,k)[0]:k+4 for k in range(0,len(data),stride)}
                index=None
                for t,i,g in queries:
                    win=False
                    if t in starts:
                        if index is None:
                            index=IdealIndex(h)
                            if index.count(h)!=n:raise ValueError("ideal count mismatch")
                        j=index.rank(i)
                        win=bool(data[starts[t]+j//8]>>(j%8)&1)
                    labels[g]="P" if win else "N"
    return labels


def evaluate(roots,blocks,depth):
    nodes=set(roots.values())
    layers=[]
    labels={}
    for distance in range(depth+1):
        labels.update(lookup(nodes-labels.keys(),blocks))
        if distance==depth:break
        unresolved=nodes-labels.keys()
        layers.append(unresolved)
        nodes={adjoin(g,m) for g in unresolved for m in indices(g&~2)}
    reasons={}
    for layer in reversed(layers):
        for g in layer:
            if g in labels:continue
            children={m:labels.get(adjoin(g,m)) for m in indices(g&~2)}
            w=next((m for m,v in children.items() if v=="P"),None)
            if w is not None:
                labels[g]="N"
                reasons[g]=w
            elif all(v=="N" for v in children.values()):
                labels[g]="P"
    return [dict(e=e,q=q,label=labels.get(g,"?"),reply=reasons.get(g))
            for (e,q),g in roots.items()]


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("paths",type=Path,nargs="+")
    p.add_argument("--first",type=int,default=41)
    p.add_argument("--last",type=int,default=125)
    p.add_argument("--depth",type=int,choices=(1,2),default=1)
    p.add_argument("--even",type=int,nargs="+",default=[52,68,84,100])
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args()
    if a.first<3 or a.first%2!=1 or any(e<2 or e%2 for e in a.even):
        p.error("expected an odd first parameter and positive even moves")
    roots={(e,q):initial_gaps((16,40,76,e,q)) for e in a.even for q in range(a.first,a.last+1,2)}
    result=evaluate(roots,load_blocks(a.paths),a.depth)
    a.out.write_text(json.dumps(result,indent=2)+"\n",encoding="utf8")
    print("P",[(r["e"],r["q"]) for r in result if r["label"]=="P"],
          "unresolved",sum(r["label"]=="?" for r in result),"of",len(result))
