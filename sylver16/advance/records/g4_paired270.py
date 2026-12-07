"""Reconstruct the eight-test proof at 270 and the resulting contiguous bound."""
from argparse import ArgumentParser
import json
from pathlib import Path
import sys
from g4_odd_cone import BYTE16, columns, initial_gaps, make_library
from window76 import member
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"frontier"))
from layer_root import adjoin, gap_mask, halves, read_first_hits

def verify(records, library):
    root = gap_mask((8,10,14,135))
    groups = sorted(halves(root), key=lambda h:(h.bit_count(),h))
    layer = read_first_hits(records/"g4-270-layer-first.json",root,groups)
    hits = dict(zip(groups,layer["hits"]))
    pair = adjoin(root,141)
    shifts = (129,137,139,147)
    first = {s:hits[adjoin(pair,s)] for s in shifts}
    if any(w==0 for w in first.values()):
        raise ValueError("missing even-child witness")
    # <E,s> is the pure odd position with saturated half <E/2,s>.
    # If its first winning odd is greater than s, playing s gives N.
    need = [s for s in shifts if first[s]<=s]
    if need != [129]:
        raise ValueError((first,need))
    base = (16,20,28,270,282,129)
    if member(base,95):
        raise ValueError("illegal ordinary reply")
    gaps = initial_gaps((*base,95))
    shape = columns(gaps)
    lib, memory = make_library(library,shape,22,23)
    lib.reset_work(2_000_000_000)
    if lib.evaluate(BYTE16(*shape)) != 0:
        raise ValueError("ordinary game at 95 did not verify as P")
    ledger = json.loads((records/"g4-bound270.json").read_text())
    new_odds = {}
    for odd, even in ((277,70),(279,42)):
        record = json.loads((records/f"g4-odd-{odd}.json").read_text())
        if (record["half"] != gap_mask((8,10,14,even//2)) or odd not in record["odd_wins"]
            or record["through"] < odd or member((16,20,28,odd),even)):
            raise ValueError(("uncertified odd fourth",odd,even))
        new_odds[odd]=even
    e = ledger["first_unexcluded"]
    if e != 270:
        raise ValueError("unexpected starting boundary")
    while (member(tuple(ledger["base"]),e) or str(e) in ledger["odd"]
           or str(e) in ledger["even_from_90"] or e in new_odds or e==270):
        e += 1
    if e != 282: raise ValueError(("prefix mismatch",e))
    return dict(new_odd_witnesses=new_odds,base=ledger["base"],first_unexcluded=e,prior_bound=270,
                pair=[270,282],first_winning_odds_after_even={2*s:w for s,w in first.items()},
                odd_N_by_first_greater=[s for s in shifts if first[s]>s],
                odd_N_by_ordinary_reply={"129":95},ordinary_P_genus=gaps.bit_count(),
                next_even_witnesses={x:ledger["even_from_90"][str(x)] for x in (274,278)})

if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    p.add_argument("library",type=Path)
    p.add_argument("--out",type=Path,required=True)
    a=p.parse_args()
    data=verify(Path(__file__).resolve().parent,a.library)
    a.out.write_text(json.dumps(data,indent=2)+"\n",encoding="utf8")
    print(data)
