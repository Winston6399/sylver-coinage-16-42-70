"""Replay a pair of mutually refuting even replies in the opening 16,42,70."""
from argparse import ArgumentParser
from pathlib import Path
import json
import sqlite3
from opening70_projection import HERE,ROOT,ordered,adjoin
from opening70_obligations import obligations
from layer_root import read_first_hits,prove

def evaluate(e,f,db,checkpoint):
    pair=adjoin(adjoin(ROOT,e//2),f//2)
    assert pair==adjoin(adjoin(ROOT,f//2),e//2)
    groups=ordered(pair)
    name=f"42-70-{e}-{f}"
    output=HERE/(name+"-half513.json")
    if db:
        with sqlite3.connect(db.resolve().as_uri()+"?mode=ro",uri=True,timeout=180) as con:
            tag,root,top,_=con.execute("select domain from metadata").fetchone()[0].split("/")
            assert (tag,int(root),int(top))==("parity-v1",ROOT,513)
            heads={int(h):(n,w) for h,n,w in con.execute("select h,n,win from blocks")}
        data=dict(root=pair,through=513,states=sum(heads[h][0] for h in groups),
                  hits=[heads[h][1] for h in groups])
        output.write_text(json.dumps(data,separators=(",",":"))+"\n")
    else:
        data=read_first_hits(output,pair,groups)
    proof=prove(data,groups)
    (HERE/(name+"-proof.json")).write_text(json.dumps(proof,indent=2)+"\n")
    low=read_first_hits(checkpoint,ROOT,ordered(ROOT))
    overlap=dict(zip(ordered(ROOT),low["hits"]))
    assert all(overlap[h]==(w if w<=low["through"] else 0) for h,w in zip(groups,data["hits"]))
    needed=obligations(data,low)
    (HERE/(name+"-obligations.json")).write_text(json.dumps(needed,indent=2)+"\n")
    if not needed["sufficient_odd_witnesses"]:
        report=dict(root=pair,outcome="P",common_halves=len(groups),normalized_states=data["states"],
                    independently_compared_through=low["through"],remaining=[])
        (HERE/(name+"-independent-check.json")).write_text(json.dumps(report,indent=2)+"\n")
    print("pair",e,f,"root",proof["outcome"],"labels",proof["proof_labels"],"halves",len(groups),
          "states",data["states"],"overlap",low["through"],"remaining",needed["sufficient_odd_witnesses"])

if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("e",type=int);p.add_argument("f",type=int)
    p.add_argument("checkpoint",type=Path)
    p.add_argument("--db",type=Path)
    args=p.parse_args()
    evaluate(args.e,args.f,args.db,args.checkpoint)
