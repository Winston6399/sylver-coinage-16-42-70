"""Check the P proof at 16,42,70, or report the remaining all-even options."""
from pathlib import Path
from argparse import ArgumentParser
import sqlite3
import json
from opening70_projection import HERE,ROOT,ordered,adjoin,indices
from layer_root import classify,prove,read_first_hits

def extract(db,root=ROOT,bound=513):
    groups=ordered(root)
    with sqlite3.connect(db.resolve().as_uri()+"?mode=ro",uri=True,timeout=180) as con:
        tag,h,top,_=con.execute("select domain from metadata").fetchone()[0].split("/")
        assert (tag,int(h),int(top))==("parity-v1",root,bound)
        blocks={int(k):(n,w) for k,n,w in con.execute("select h,n,win from blocks")}
    if len(blocks)!=len(groups):raise ValueError(f"only {len(blocks)} of {len(groups)} groups committed")
    return dict(root=root,through=bound,states=sum(blocks[h][0] for h in groups),hits=[blocks[h][1] for h in groups])

SUP=552282289918

def augment(data,aux,groups):
    # The prefix stays at its actual depth. The separate positive witness
    # affects just one N label; it gives no negative information above it.
    assert aux["root"]==SUP and aux["through"]==557 and aux["hits"][-1]==557
    j=groups.index(SUP)
    assert data["hits"][j]==0 and data["through"]<557
    hits=data["hits"].copy()
    hits[j]=557
    return dict(data,hits=hits)

def compare(main,ind,half_extra,layer_extra):
    assert main["root"]==ind["root"]==ROOT and main["states"]==ind["states"]
    cap=min(main["through"],ind["through"])
    assert [x if x<=cap else 0 for x in main["hits"]]==[x if x<=cap else 0 for x in ind["hits"]]
    groups=ordered(ROOT)
    states={}
    assert half_extra==layer_extra
    main=augment(main,half_extra,groups)
    ind=augment(ind,layer_extra,groups)
    for name,vector in [("half",main),("layer",ind)]:
        labels,replies,children,_=classify(vector,groups)
        states[name]=dict(root=labels[ROOT],unknown=sorted(e for e,k in children[ROOT].items() if labels[k]=="?"),
              winning=sorted(e for e,k in children[ROOT].items() if labels[k]=="P"),
              counter={e:replies[k] for e,k in children[ROOT].items() if labels[k]=="N"})
    result=dict(supplement=dict(half=SUP,generators=[8,11,21,34,36],win=557,groups=len(half_extra["hits"]),states=half_extra["states"]),shared_groups=len(groups),shared_states=main["states"],shared_through=cap,computations=states)
    if states["half"]["root"]=="P":
        result["half_proof"]=prove(main,groups)

    if states["layer"]["root"]=="P":result["layer_proof"]=prove(ind,groups)
    return result

if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("layer",type=Path)
    p.add_argument("--db",type=Path)
    p.add_argument("--extra-db",type=Path)
    p.add_argument("--extra-layer",type=Path)
    p.add_argument("--out",type=Path)
    a=p.parse_args()
    file=HERE/"42-70-half513.json"
    if a.db:
        main=extract(a.db)
        file.write_text(json.dumps(main,separators=(",",":"))+"\n")
    else:main=read_first_hits(file,ROOT,ordered(ROOT))
    ind=read_first_hits(a.layer,ROOT,ordered(ROOT))
    hfile=HERE/"42-70-chief557-half-first.json";lfile=HERE/"42-70-chief557-layer-first.json"
    if a.extra_db:
        extra=extract(a.extra_db,SUP,557)
        hfile.write_text(json.dumps(extra,separators=(",",":"))+"\n")
    if a.extra_layer:
        extra=read_first_hits(a.extra_layer,SUP,ordered(SUP))
        lfile.write_text(json.dumps(extra,separators=(",",":"))+"\n")
    result=compare(main,ind,read_first_hits(hfile,SUP,ordered(SUP)),read_first_hits(lfile,SUP,ordered(SUP)))
    if a.out:a.out.write_text(json.dumps(result,indent=2)+"\n")
    print("common",result["shared_groups"],result["shared_through"])
    print([(k,v["root"],v["unknown"],v["winning"]) for k,v in result["computations"].items()])
    print("supplement",result["supplement"])
