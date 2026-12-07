"""Find three-move P witnesses in a union of previously computed parity domains."""
from argparse import ArgumentParser
from collections import defaultdict
import json
from pathlib import Path
import sqlite3
import struct
import sys
import zlib

sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"theory"/"period"))
from period import analyze, bits, close


def minimal_generators(h):
    # With 8 present every integer above F+8 decomposes as 8+(n-8).
    members = ((1 << (h.bit_length()+8))-1) & ~h & ~1
    candidates = members
    result = []
    while candidates:
        b = candidates & -candidates
        n = b.bit_length()-1
        result.append(n)
        candidates &= ~b & ~(members << n)
    return result


def load_blocks(paths):
    records = {}
    for path in paths:
        with sqlite3.connect(path.resolve().as_uri()+"?mode=ro",uri=True,timeout=120) as db:
            tag,_,limit,_ = db.execute("select domain from metadata").fetchone()[0].split("/")
            if tag != "parity-v1":
                raise ValueError(("unexpected database",path))
            top = int(limit)
            for raw,n,w in db.execute("select h,n,win from blocks"):
                h = int(raw)
                if h >> 8 & 1:
                    continue
                if h in records:
                    old_top,_,old_w,_ = records[h]
                    if (w and w<=old_top and w!=old_w) or (old_w and old_w<=top and w!=old_w):
                        raise ValueError(("inconsistent prefix",h))
                    if old_top >= top:
                        continue
                records[h] = (top,n,w,path)
    return records


def all_even(records):
    periods = {h for h in (14,174,206,2734)
               if (cycle:=analyze(h,steps=1000))["status"]=="period" and not cycle["odd_wins"]}
    labels = {}
    for h in sorted(records):
        top,n,w,path = records[h]
        kids = [labels.get(close(h,d)) for d in bits(h)]
        bounded = h and h.bit_length()==2*h.bit_count() and h.bit_length()-1<=top
        if w or "P" in kids:
            labels[h] = "N"
        elif (bounded or h in periods) and all(c=="N" for c in kids):
            labels[h] = "P"
        else:
            labels[h] = "?"
    return labels


def search(paths):
    records = load_blocks(paths)
    labels = all_even(records)
    even,odd = [],[]
    needed = defaultdict(list)
    for h,(top,n,_,path) in records.items():
        extra = [g for g in minimal_generators(h) if g!=8]
        if labels[h]=="P" and len(extra)<=2:
            even.append([2*g for g in extra])
        if len(extra)==2:
            for u,s in (extra,extra[::-1]):
                if s>=3 and s%2 and s<=top:
                    needed[path].append((h,n,u,s))
    checked=[]
    for path,queries in needed.items():
        with sqlite3.connect(path.resolve().as_uri()+"?mode=ro",uri=True) as db:
            for h,n,u,s in queries:
                blob, = db.execute("select data from blocks where h=?",(str(h),)).fetchone()
                data=zlib.decompress(blob)
                row_bytes=(n+7)//8
                for pos in range(0,len(data),row_bytes+4):
                    t,=struct.unpack_from("<I",data,pos)
                    if t==s and data[pos+4+(n-1)//8] & (1<<((n-1)%8)):
                        odd.append([2*u,s])
                        break
                checked.append([2*u,s])
    return dict(domains=len(paths),distinct_halves=len(records),odd_roots_checked=len(checked),
                tested_odd=sorted(checked),
                even_destinations=sorted(even),odd_destinations=sorted(odd))


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("paths",type=Path,nargs="+")
    p.add_argument("--out",required=True,type=Path)
    a=p.parse_args()
    result=search(a.paths)
    a.out.write_text(json.dumps(result,indent=2)+"\n",encoding="utf8")
    print(result)
