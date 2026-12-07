"""Classify children of the actual 16,40,2q even roots across saved domains."""
from argparse import ArgumentParser
from collections import defaultdict
from pathlib import Path
import json
import sqlite3
import struct
import zlib
from pool_opening_replies import load_blocks, all_even, bits, close


def scan(paths, last):
    records = load_blocks(paths)
    labels = all_even(records)
    rows = {}
    requests = defaultdict(lambda: defaultdict(list))
    for q in range(5,last//2+1,2):
        # K=<2,5> has gaps 1,3. Rows jq+4K (0<=j<4) are disjoint.
        F = 3*q+12
        members = {j*q+4*x for j in range(4) for x in range(F//4+1) if x not in (1,3)}
        h = sum(1<<x for x in range(F+1) if x not in members)
        if h.bit_length()!=F+1 or h.bit_count()*2!=F+1:
            raise ValueError(("incorrect half",q))
        result = dict(winning_even=[],winning_odd=[],unknown_even=[],unknown_odd=[])
        for d in bits(h):
            ch=close(h,d)
            outcome=labels.get(ch)
            if outcome=="P":
                result["winning_even"].append(2*d)
            elif outcome!="N":
                result["unknown_even"].append(2*d)
            if d<3 or not d%2:
                continue
            if ch not in records or d>records[ch][0]:
                result["unknown_odd"].append(d)
            else:
                requests[records[ch][3]][ch].append((2*q,d))
        rows[2*q]=result
    for path,groups in requests.items():
        with sqlite3.connect(path.resolve().as_uri()+"?mode=ro",uri=True) as db:
            for h,queries in groups.items():
                n,blob=db.execute("select n,data from blocks where h=?",(str(h),)).fetchone()
                data=zlib.decompress(blob)
                stride=(n+7)//8+4
                hits={struct.unpack_from("<I",data,p)[0] for p in range(0,len(data),stride)
                      if data[p+4+(n-1)//8] & (1<<((n-1)%8))}
                for m,t in queries:
                    if t in hits:
                        rows[m]["winning_odd"].append(t)
    return rows


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("paths",type=Path,nargs="+")
    p.add_argument("--last",type=int,default=398)
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args()
    result=scan(a.paths,a.last)
    a.out.write_text(json.dumps(result,indent=2)+"\n",encoding="utf8")
