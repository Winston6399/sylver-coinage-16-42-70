"""Check that 42 is the least winning even third move after 16,70."""
import argparse
import json
from pathlib import Path
from opening70_close import HERE,ROOT,ordered,augment,classify
from opening70_projection import gap_mask,adjoin,indices
from fixed76_lookup import initial_gaps

def load(file):
    return json.loads((HERE/file).read_text())

def vectors(tag):
    a=load(f"70-reverse-{tag}-half.json")
    b=load(f"70-reverse-{tag}-layer.json")
    assert a==b
    return a

def check():
    main=load("42-70-half513.json");assert main==load("42-70-layer513.json")
    g=ordered(ROOT)
    base=augment(main,load("42-70-chief557-half-first.json"),g)
    labels=classify(base,g)[0]
    first=dict(zip(g,main["hits"]))
    extra={}
    for tag in [20,22,36]:
        v=vectors(tag);root=v["root"];gs=ordered(root)
        lab,rep,ch,_=classify(v,gs)
        if tag==36:
            assert set(m for m,h in ch[root].items() if lab[h]!="N")<=set((20,34))
            assert root.bit_length()==2*root.bit_count() and root.bit_length()-1<=v["through"] and v["hits"][-1]==0
            for m,z in [(20,34),(34,20)]:
                h=ch[root][m]
                assert h>>(z//2)&1 and adjoin(h,z//2)==gap_mask([8,10,17])
                assert extra[adjoin(h,z//2)]=="P"
        else:assert lab[root]=="P"
        extra[root]="P"
    aa=load("38-72-half-first.json");ab=load("38-72-layer-first.json")
    assert aa==ab and classify(aa,ordered(aa["root"]))[0][aa["root"]]=="P"
    extra[aa["root"]]="P"
    options={2:3,4:6,6:4,8:14,10:9,12:14,14:8,18:5,20:34,22:12,
             24:10,26:60,28:53,30:49,34:20,36:40,38:72,40:36}
    h0=gap_mask([8,35])
    assert sorted(options)==[2*d for d in indices(h0) if 2*d<42]
    for e,z in options.items():
        he=adjoin(h0,e//2)
        if z%2:
            if e in (28,30):
                v=vectors(e)
                assert v["root"]==he and v["hits"][-1]==z
            else:
                target=initial_gaps((16,70,e,z))
                assert not target>>42&1 and first[adjoin(ROOT,e//2)]==z
        else:
            assert he>>(z//2)&1
            dest=adjoin(he,z//2)
            assert extra.get(dest,labels.get(dest))=="P"
    return dict(position=[16,70],least_winning_even=42,lower_even_counters=options)

if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__);p.add_argument("--out",type=Path)
    a=p.parse_args();res=check()
    if a.out:a.out.write_text(json.dumps(res,indent=2)+"\n")
    print(res)
