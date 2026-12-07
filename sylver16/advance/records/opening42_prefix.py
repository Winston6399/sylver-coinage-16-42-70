"""Independently verify each even third move below 62 after 16,42."""
from argparse import ArgumentParser
from pathlib import Path
import json
import sys
from reply38_ordinary import verify_board
from fourth_atlas import minimal
from window76 import member

HERE=Path(__file__).resolve().parent
sys.path[:0]=[str(HERE.parent/"arena"),str(HERE.parent/"frontier")]
from search import gap_mask,search,halves
from layer_root import classify,prove,read_first_hits

def verify(rows,layer,enum,checker,directory):
    legal=[e for e in range(2,62,2) if not member((16,42),e)]
    if [r["third"] for r in rows]!=legal:
        raise ValueError("the proposed table does not cover the legal even prefix")
    out={}
    for row in rows:
        e,w=row["third"],row["fourth"]
        raw=(16,42,e,w)
        coins=minimal(raw)
        if w<2 or member(raw[:-1],w) or list(coins)!=row["coins"]:
            raise ValueError(("illegal response or wrong normalization",e,w))
        key=",".join(map(str,coins))
        if key in out:continue
        if w%2:
            result=verify_board(enum,checker,raw,23,1_000_000_000)
        else:
            h=gap_mask([g//2 for g in coins])
            gs=sorted(halves(h),key=lambda v:(v.bit_count(),v))
            file=directory/("root-"+key+".gz")
            for top in (513,2049,8193):
                search(layer,h,top,checkpoint=file,all_odd=True)
                data=read_first_hits(file,h,gs)
                label=classify(data,gs)[0][h]
                if label=="P":break
                if label=="N":raise ValueError(("unexpected N destination",key))
            result=prove(data,gs)
            result["hits"]=data["hits"]
        out[key]=result
        print(e,w,key,"P",flush=True)
        (directory/"prefix-proof.json").write_text(json.dumps(out)+"\n",encoding="utf8")
    return out

if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    for name in ("layer","enumerator","checker","directory"):
        p.add_argument(name,type=Path)
    a=p.parse_args()
    a.directory.mkdir(exist_ok=True,parents=True)
    verify(json.loads((HERE/"42-even-prefix60.json").read_text()),a.layer,a.enumerator,
           a.checker,a.directory)
