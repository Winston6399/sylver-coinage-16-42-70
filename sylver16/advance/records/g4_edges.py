"""Exclude G+e using the short board reached by also playing e+12."""
from argparse import ArgumentParser
from pathlib import Path
import json
import sqlite3
import sys
sys.path.insert(0, str(Path(__file__).resolve().parents[1]/"arena"))
from parity import bits, close, half_gaps
from project import project
from read_boards import FiniteBoards
from window76 import member

def screen(paths, start, stop):
    data = []
    labels = {}
    for path in paths:
        w, _ = project(path, False)
        for h, v in w.items():
            if v is None:
                continue
            if h in labels and (labels[h] == 0) != (v == 0):
                raise ValueError(("inconsistent outcome", h))
            labels[h] = v
        db = sqlite3.connect(path.resolve().as_uri()+"?mode=ro", uri=True)
        db.execute("BEGIN")
        data.append((db, FiniteBoards(db)))
    rows = {}
    for e in range(start, stop+1, 4):
        if e % 4 != 2 or e < 14:
            raise ValueError(e)
        base = (16,20,28,e)
        augmented = (*base,e+12)
        h = half_gaps(tuple(c//2 for c in augmented), e+60)
        f = h.bit_length()-1
        if 2*h.bit_count() != f+1 or f != e//2+12:
            raise ValueError(("asymmetric pair",e))
        available = [b for db,b in data if not h & ~b.root and b.top >= f
                     and db.execute("select 1 from blocks where h=?",(str(h),)).fetchone()]
        if not available:
            continue
        b = available[0]
        unknown, bad, restoring_P, restoring_unknown = [], [], [], []
        for s in [*(2*d for d in bits(h)), *range(3, f+1, 2)]:
            if s%2:
                label = b.pure(h,s)
            else:
                k = close(h,s//2)
                v = labels.get(k)
                if v is None:
                    if any(labels.get(close(k,t)) == 0 for t in bits(k)):
                        v = -1
                label = None if v is None else "P" if v == 0 else "N"
            restored = member((*base,s),e+12)
            if label=="P":
                (restoring_P if restored else bad).append(s)
            if label is None:
                (restoring_unknown if restored else unknown).append(s)
        rows[e] = dict(frobenius_half=f, nonrestoring_P=bad, nonrestoring_unknown=unknown,
                       restoring_P=restoring_P, restoring_unknown=restoring_unknown,
                       proves_N=bool(restoring_P) or not (unknown or bad))
    for db,_ in data:
        db.close()
    return rows

if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("out",type=Path)
    p.add_argument("databases",type=Path,nargs="+")
    p.add_argument("--start",type=int,default=90)
    p.add_argument("--stop",type=int,default=302)
    a=p.parse_args()
    rows=screen(a.databases,a.start,a.stop)
    a.out.write_text(json.dumps(rows,indent=2)+"\n",encoding="utf8")
    print("proved N:",[e for e,r in rows.items() if r["proves_N"]])
    print("remaining:",[(e,r["nonrestoring_P"],r["nonrestoring_unknown"]) for e,r in rows.items() if not r["proves_N"]])
