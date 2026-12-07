"""Check the two even exclusions that extend the independently replayed bound to 230."""
from argparse import ArgumentParser
from pathlib import Path
import json
import sys

sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"frontier"))
from layer_root import classify, gap_mask, halves, read_first_hits


def verify(first, second, odd_scan):
    observations = {}
    for path, generators in [(first,[8,10,14,109]), (second,[8,10,14,105,111])]:
        root = gap_mask(generators)
        groups = sorted(halves(root), key=lambda h:(h.bit_count(),h))
        data = read_first_hits(path,root,groups)
        top = data["through"]
        for h,w in zip(groups,data["hits"]):
            if h in observations:
                v,t = observations[h]
                if v != w and ((v and v<=top) or (w and w<=t)):
                    raise ValueError(("inconsistent first hits",h,v,w))
                if t>=top:
                    continue
            observations[h] = w,top
    groups = sorted(observations,key=lambda h:(h.bit_count(),h))
    # The smaller global cutoff suffices for the symmetry tests. A nonzero
    # witness from a deeper run remains valid at its original depth.
    data = dict(through=min(t for _,t in observations.values()),
                hits=[observations[h][0] for h in groups])
    labels,_,_,_ = classify(data,groups)
    if labels[root] != "P":
        raise ValueError("the 210+222 board has not been proved losing")
    scan = json.loads(odd_scan.read_text())
    if scan["half"]!=gap_mask([8,10,14,113,115]) or scan["through"]<115 or 115 not in scan["odd_wins"]:
        raise ValueError("missing P witness at 115")
    # Adding 115 automatically generates 230, so the 226+230 auxiliary
    # board with 115 has the same monoid as the 226 board with 115.
    return {222:210,226:115}


if __name__=="__main__":
    p=ArgumentParser(description=__doc__)
    for name in ("first","second","odd_scan"):
        p.add_argument(name,type=Path)
    a=p.parse_args()
    print(verify(a.first,a.second,a.odd_scan))
