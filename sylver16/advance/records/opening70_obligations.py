"""Extract a sufficient set of unconfirmed odd wins for an all-even P proof."""
from argparse import ArgumentParser
from pathlib import Path
import json
from opening70_projection import HERE, ROOT, ordered, adjoin, indices, analyze

INDEPENDENT = ["42-66-layer419-first.json","42-82-layer-first.json",
    "42-62-crosscheck.json#independent","42-50-half-first513.json",
    "38-50-half-first513.json","38-42-half-first513.json","38-72-layer-first.json",
    "54-layer-first.json","60-62-first.json","60-74-first.json","g4-270-layer-first.json"]

def obligations(reference,low):
    root=reference["root"]
    group=ordered(root)
    index=set(group)
    support={}
    def add(v):
        gs=ordered(v["root"])
        assert len(gs)==len(v["hits"])
        for h,w in zip(gs,v["hits"]):
            if h not in index:continue
            a,prior=support.get(h,(0,0))
            if (w and w<=a and w!=prior) or (prior and prior<=v["through"] and w!=prior):
                raise ValueError(("independent inputs disagree",h,w,prior))
            if v["through"]>a:support[h]=(v["through"],w)
    add(low)
    for src in INDEPENDENT:
        f,_,k=src.partition("#")
        data=json.loads((HERE/f).read_text())
        add(data[k] if k else data)
    periodic=set()
    for h in (14,174,206,2734):
        a=analyze(h,steps=1000)
        if a["status"]=="period" and not a["odd_wins"]:periodic.add(h)
    labels={}
    for h,w in zip(group,reference["hits"]):
        top,old=support[h]
        if (w and w<=top and w!=old) or (old and old<=reference["through"] and w!=old):
            raise ValueError(("engines disagree",h,w,old))
        kids=[labels[adjoin(h,d)] for d in indices(h)]
        candidates=[req for status,req in kids if status=="P"]
        if old:candidates.append(set())
        elif w:candidates.append({(h,w)})
        if candidates:
            labels[h]=("N",min(candidates,key=lambda z:(len(z),sorted(z))))
        elif (h in periodic or h.bit_length()==2*h.bit_count() and h.bit_length()-1<=top
              and old==0) and all(status=="N" for status,req in kids):
            labels[h]=("P",set().union(*(req for status,req in kids)))
        else:labels[h]=("?",set())
    status,req=labels[root]
    assert status=="P"
    out=[]
    for h,w in sorted(req):
        ds=[v for v in range(1,h.bit_length()+9) if not h>>v&1]
        gens=[v for v in ds if not any(v-u in ds for u in ds if u<v)]
        out.append(dict(half=h,half_generators=gens,odd_win=w,genus=h.bit_count(),F=h.bit_length()-1))
    return dict(root=root,lower_prefix=low["through"],target="P",sufficient_odd_witnesses=out,
                independent_inputs=INDEPENDENT)


def check_pair():
    reference=json.loads((HERE/"42-70-78-92-half513.json").read_text())
    prefix=json.loads((HERE/"42-70-first97.json").read_text())
    result=obligations(reference,prefix)
    recorded=json.loads((HERE/"42-70-78-92-obligations.json").read_text())
    assert result==recorded
    ind=json.loads((HERE/"42-70-78-92-layer133.json").read_text())
    ext=json.loads((HERE/"42-70-78-92-independent155.json").read_text())
    assert ind["root"]==reference["root"] and ind["states"]==reference["states"]
    assert ind["hits"]==[w if w<=ind["through"] else 0 for w in reference["hits"]]
    groups=ordered(ind["root"])
    for item in result["sufficient_odd_witnesses"]:
        h=item["half"]
        w=ext["least_odd_win"] if ext["half"]==h else ind["hits"][groups.index(h)]
        assert w==item["odd_win"]
    return dict(checked=result["sufficient_odd_witnesses"],common_halves=len(groups),
        common_profiles=ind["states"],through=ind["through"],extra_through=ext["through"],outcome="P")


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("reference",type=Path,nargs="?")
    p.add_argument("--out",type=Path)
    a=p.parse_args()
    data=obligations(json.loads(a.reference.read_text()),json.loads((HERE/"42-70-first97.json").read_text())) if a.reference else check_pair()
    if a.out:a.out.write_text(json.dumps(data,indent=2)+"\n")
    print(data)
