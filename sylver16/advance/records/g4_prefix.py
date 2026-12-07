"""Cross-check the G=(16,20,28) prefix using ordinary and parity computations."""
import argparse
import json
import sqlite3
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "arena"))
from read_boards import FiniteBoards, initial_gaps, child_gaps
from parity import half_gaps

BASE = (16,20,28)


def compare(folder):
    half = {}
    witnesses = {}
    layer109=folder/"advance-g4-109-layer-hits.jsonl"
    hits109=[json.loads(line) for line in layer109.read_text().splitlines()] if layer109.exists() else []
    ordinary = {}
    for anchor in (171,173,301,303):
        p = folder/f"advance-g4-cone-{anchor}.json"
        if p.exists():
            for x,(v,w) in json.loads(p.read_text())["rows"].items():
                x=int(x)
                if x in ordinary and ordinary[x][0]!=v: raise ValueError(x)
                ordinary[x]=(v,w)
    domains=[(79,"envelope-79-deep"),(109,"envelope-109"),(157,"columns-157")]
    if (folder/"advance-g4-columns-291.sqlite").exists(): domains.append((291,"columns-291"))
    for q,name in domains:
        path = folder / f"advance-g4-{name}.sqlite"
        with sqlite3.connect(f"{path.resolve().as_uri()}?mode=ro", uri=True) as db:
            boards = FiniteBoards(db)
            assert boards.root == half_gaps((8,10,14,q),511)
            for t in range(3, q+1, 2):
                g = initial_gaps((*BASE,t))
                v = boards.outcome(g)
                if v:
                    if t in half and half[t]!=v: raise ValueError(t)
                    half[t] = v
            # An N parent needs only one P child. Its child may belong to
            # this database even when the parent is outside the half domain.
            for t,(outcome,w) in ordinary.items():
                if outcome!="N" or t in half: continue
                g=initial_gaps((*BASE,t))
                assert w>=2 and (g>>w)&1
                child=boards.outcome(child_gaps(g,w))
                if child=="N": raise ValueError(("ordinary witness failed",t,w))
                if child=="P": half[t]="N"
            if q==79:
                for x in range(90,131,4):
                    h = half_gaps((8,10,14,x//2),255)
                    assert (boards.root | h)==boards.root
                    w, = db.execute("SELECT win FROM blocks WHERE h=?", (str(h),)).fetchone()
                    witnesses[x]=w
            if q==109:
                for hit in hits109:
                    x=hit["even_move"]
                    h=half_gaps((8,10,14,x//2),255)
                    assert (boards.root | h)==boards.root
                    w,=db.execute("SELECT win FROM blocks WHERE h=?",(str(h),)).fetchone()
                    if w:
                        assert w==hit["first_odd"]
                        witnesses[x]=w
    hits = [json.loads(line) for line in (folder/"advance-g4-watched-hits.jsonl").read_text().splitlines()]
    for x,w in witnesses.items():
        if x>130: continue
        assert any(r["even_move"]==x and r["first_odd"]==w for r in hits)
        assert w%2==1 and w>=3
    deep=folder/"advance-g4-109-deep.jsonl"
    if deep.exists():
        for line in deep.read_text().splitlines():
            info=json.loads(line)
            if "even_move" not in info or not info["first_odd"]: continue
            x,w=info["even_move"],info["first_odd"]
            if any(r["even_move"]==x and r["first_odd"]==w for r in hits109):
                assert info["half"]==half_gaps((8,10,14,x//2),255)
                witnesses[x]=w
    checked = {}
    for x in sorted(ordinary.keys() & half.keys()):
        if ordinary[x][0] != half[x]: raise ValueError(x)
        checked[x]=ordinary[x]
    prefix=1
    while checked.get(prefix+2, [None])[0]=="N": prefix+=2
    return dict(base=BASE,even_least_odd=witnesses,odd_both=checked,odd_prefix=prefix)


if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("folder",type=Path)
    p.add_argument("output",type=Path)
    a=p.parse_args()
    result=compare(a.folder)
    a.output.write_text(json.dumps(result,indent=2)+"\n",encoding="utf8")
    print(result["odd_prefix"],result["even_least_odd"])
