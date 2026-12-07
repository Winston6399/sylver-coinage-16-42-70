"""Rebuild the shorter P certificate using the independent odd witness 919."""
from pathlib import Path
import argparse
import json
from opening70_close import HERE,ROOT,augment,ordered,adjoin,prove

def check():
    groups=ordered(ROOT)
    h=adjoin(ROOT,55)
    half=json.loads((HERE/"42-70-110-extension2049.json").read_text())
    layer=json.loads((HERE/"42-70-110-layer919.json").read_text())
    assert half["target_generators"]==[[8,21,35,55]]
    assert half["seed_top"]==513 and half["last"]==919
    assert half["first_odd"][str(h)]==layer["least_odd_win"]==919
    assert layer["half"]==h and layer["through"]==919
    results=[]
    for name,small in (("half","half"),("layer","layer")):
        data=json.loads((HERE/f"42-70-{name}513.json").read_text())
        aux=json.loads((HERE/f"42-70-chief557-{small}-first.json").read_text())
        with_extra=augment(data,aux,groups)
        key=groups.index(h)
        assert with_extra["hits"][key]==0
        with_extra["hits"][key]=919
        results.append(prove(with_extra,groups))
    assert results[0]==results[1] and results[0]["even_replies"][110]==919
    return dict(proof=results[0],additional_odd=919,independent_halves=layer["halves"],
                independent_types=layer["states"],extended_halves=half["active_groups"],
                extended_ideals=half["active_ideals"])

if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__);p.add_argument("--out",type=Path)
    a=p.parse_args();result=check()
    if a.out:a.out.write_text(json.dumps(result,indent=2)+"\n")
    print(result["proof"]["outcome"],result["proof"]["proof_labels"])
