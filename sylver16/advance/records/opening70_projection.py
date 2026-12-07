"""Project archived odd first hits onto 16,42,70, keeping undecided even moves."""
import argparse
import json
from pathlib import Path
import sqlite3
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "frontier"))
from layer_root import adjoin, analyze, gap_mask, halves, indices, read_first_hits

ROOT = gap_mask((8, 21, 35))
VECTORS = ["42-70-first97.json", "42-70-26-60-half513.json", "42-66-layer419-first.json", "42-82-layer-first.json",
    "42-50-half-first513.json", "38-50-half-first513.json", "38-42-half-first513.json",
    "60-74-first.json", "parent54-first.json", "38-72-high-first.json", "54-layer-first.json",
    "60-62-first.json", "42-62-crosscheck.json#independent", "42-66-crosscheck.json#base",
    "42-54-78-30-first.json","g4-270-layer-first.json","g4-first109.json",
    "g4-222-standalone-first.json"]
def ordered(h):
    return sorted(halves(h), key=lambda k:(k.bit_count(), k))


def snapshot(path):
    groups = ordered(ROOT)
    with sqlite3.connect(path.resolve().as_uri() + "?mode=ro", uri=True) as db:
        tag, root, top, _ = db.execute("select domain from metadata").fetchone()[0].split("/")
        assert (tag, int(root), int(top)) == ("parity-v1", ROOT, 97)
        results = {int(h):(n, w) for h,n,w in db.execute("select h,n,win from blocks")}
    if len(results) != len(groups):
        raise ValueError(("incomplete run",len(results),len(groups)))
    return dict(root=ROOT,states=sum(results[h][0] for h in groups),through=97,
                hits=[results[h][1] for h in groups])


def report(extension=None, *, all_labels=False):
    groups = ordered(ROOT)
    domain = set(groups)
    first = {}
    for filename in VECTORS:
        name,_,part=filename.partition("#")
        path=HERE/name
        raw=json.loads(path.read_text())
        raw=raw[part] if part else raw
        other=ordered(raw["root"])
        v=raw if part else read_first_hits(path,raw["root"],other)
        if len(v["hits"])!=len(other) or any(t and (t<3 or t%2==0 or t>v["through"]) for t in v["hits"]):
            raise ValueError(("invalid source vector",filename))
        for h,w in zip(other,v["hits"]):
            if h not in domain:
                continue
            top,previous = first.get(h,(0,0))
            if (w and w<=top and previous!=w) or (previous and previous<=v["through"] and previous!=w):
                raise ValueError(("overlap disagrees", filename,h,w,previous))
            if v["through"]>top:
                first[h] = (v["through"],w)
    if extension:
        with sqlite3.connect(extension.resolve().as_uri()+"?mode=ro",uri=True,timeout=120) as db:
            tag,root,limit,_=db.execute("select domain from metadata").fetchone()[0].split("/")
            if tag!="parity-v1" or int(root)!=ROOT:raise ValueError("different extension domain")
            limit=int(limit)
            for key,w in db.execute("select h,win from blocks"):
                h=int(key)
                bound,old=first[h]
                if (w and w<=bound and w!=old) or (old and old<=limit and old!=w):
                    raise ValueError(("continuation first hit conflicts",h,w,old))
                if limit>bound:first[h]=(limit,w)
    stable = set()
    for h in (14,174,206,2734):
        c = analyze(h,steps=1000)
        if c["status"]=="period" and not c["odd_wins"]:
            stable.add(h)
    labels = {}
    for h in groups:
        top, w = first[h]
        child = {2*d:labels[adjoin(h,d)] for d in indices(h)}
        wins = ([w] if w else [])+[x for x,(state,_) in child.items() if state=="P"]
        all_odds_lose = h in stable or h.bit_length()==2*h.bit_count() and h.bit_length()-1<=top
        closed = all_odds_lose and all(state=="N" for state,_ in child.values())
        labels[h] = ("N",wins) if wins else ("P",[]) if closed else ("?",[])
    if all_labels:return labels
    edges = {2*d:labels[adjoin(ROOT,d)] for d in indices(ROOT)}
    return dict(position=[16,42,70], half_F=97, first_odd=first[ROOT][1],
                status=labels[ROOT][0], even_replies=edges,
                winning_even=[x for x,(l,_) in edges.items() if l=="P"],
                unresolved_even=[x for x,(l,_) in edges.items() if l=="?"],
                sources=VECTORS)


if __name__ == "__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--snapshot",type=Path)
    p.add_argument("--out",type=Path)
    p.add_argument("--extension",type=Path,help="project completed groups of a longer native run")
    a=p.parse_args()
    if a.snapshot:
        (HERE/VECTORS[0]).write_text(json.dumps(snapshot(a.snapshot),separators=(",",":"))+"\n")
    result=report(a.extension)
    if a.out:a.out.write_text(json.dumps(result,indent=2)+"\n")
    print(result["status"],"first odd",result["first_odd"],"winning even",result["winning_even"],
          "unresolved even",result["unresolved_even"])
