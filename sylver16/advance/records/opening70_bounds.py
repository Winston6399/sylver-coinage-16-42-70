"""Verify the optimal counter bound for even fourth moves and the last odd admitting an even counter."""
from pathlib import Path
from argparse import ArgumentParser
import json
from opening70_close import HERE,ROOT,ordered,indices,adjoin,augment,classify

def read(name):
    return json.loads((HERE/name).read_text())

def sharp():
    groups=ordered(ROOT)
    major=read("42-70-complete-check.json")
    near=read("42-70-half513.json");ind=read("42-70-layer513.json")
    assert near==ind
    first=dict(zip(groups,near["hits"]))
    protected=augment(near,read("42-70-chief557-half-first.json"),groups)
    lab,_,kids,_=classify(protected,groups)
    hc=adjoin(ROOT,60)
    assert first[hc]==417 and all(lab[k]=="N" for k in kids[hc].values())
    response=major["half_proof"]["even_replies"]
    assert response==major["layer_proof"]["even_replies"] and max(response.values())==417
    caps={}
    no=[]
    all_first={}
    for d in indices(ROOT):
        e=2*d;h=adjoin(ROOT,d)
        if e in (68,110):
            last=1835 if e==68 else 919
            half=read("42-70-68-tail2049.json" if e==68 else "42-70-110-extension2049.json")
            layer=read(f"42-70-{e}-layer{last}.json")
            assert not first[h] and half["first_odd"][str(h)]==layer["least_odd_win"]==last
            assert layer["half"]==h and half["target_generators"]==[[8,21,35,d]]
            w=last
        else:w=first[h]
        if w:
            all_first[e]=w
            caps[e]=w+2*max(0,adjoin(h,w).bit_length()-1)
        else:
            assert h.bit_length()==2*h.bit_count() and near["through"]>=h.bit_length()-1
            no.append(e)
    assert no==[4,12,14] and max(all_first.values())==1835
    assert caps[68]==1997 and max(v for e,v in caps.items() if e!=68)==1097
    h=adjoin(ROOT,34)
    tail=read("42-70-68-full-tail.json");other=read("42-70-68-layer1997.json")
    values=tail["odd_wins_after_seed"][str(h)]
    assert tail["seed_top"]==513 and tail["last"]==other["through"]==1997
    assert other["complete_odd"] and values==other["odd_wins"] and min(values)==1835
    complete={}
    for e,last,limit,other_move in ((68,1835,1997,22),(110,919,1097,124)):
        he=adjoin(ROOT,e//2)
        tbl=read(f"42-70-{e}-full-tail.json")
        verify=read(f"42-70-{e}-layer{limit}.json")
        odds=tbl["odd_wins_after_seed"][str(he)]
        assert verify["least_odd_win"]==last and verify["complete_odd"] and verify["odd_cutoff"]==limit
        assert odds==verify["odd_wins"]==[last]
        children=kids[he]
        assert all(lab[k] in ("N","P") for k in children.values())
        assert [m for m,k in children.items() if lab[k]=="P"]==[other_move]
        complete[e]=[other_move,last]
    return dict(complete_fifth_moves=complete,optimal_counter_bound_even_fourths=417,attained_at=120,
                odd_counter_available=len(all_first),no_odd_counter=no,
                largest_least_odd=1835,largest_least_odd_at=68,even_move_first_odd=all_first,
                restoration_cutoffs=caps,high_except_68=1097,winning_odds_after_68=values,
                last_odd_fourth_admitting_even_counter=max(values),unique_even_counter_at_last=68)

if __name__=="__main__":
    p=ArgumentParser(description=__doc__);p.add_argument("--out",type=Path)
    a=p.parse_args();out=sharp()
    if a.out:a.out.write_text(json.dumps(out,indent=2)+"\n")
    print(out["optimal_counter_bound_even_fourths"],out["winning_odds_after_68"])
