"""Derive the opening branch from the layer engine and four small ordinary period checks."""
from argparse import ArgumentParser
from array import array
from collections import Counter
import gzip
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE.parent), str(HERE.parent / "theory" / "period")]
from ideal_index import adjoin, gap_mask, halves, indices
from period import analyze


def read_first_hits(path, root, groups):
    if path.suffix == ".json":
        data = json.loads(path.read_text(encoding="utf8"))
    else:
        with gzip.open(path, "rb") as stream:
            tag, mask, states, radius, top = json.loads(stream.readline())
            if tag != "profile-v2" or radius != root.bit_length()-1:
                raise ValueError("unexpected layer checkpoint")
            hits = array("I")
            hits.frombytes(stream.read(4*len(groups)))
            if sys.byteorder != "little":
                hits.byteswap()
            data = dict(root=mask, through=top, states=states, hits=hits.tolist())
    if data["root"] != root or len(data["hits"]) != len(groups):
        raise ValueError("root or enumeration size mismatch")
    if any(w and (w < 3 or w % 2 == 0 or w > data["through"]) for w in data["hits"]):
        raise ValueError("invalid first hit")
    return data


def classify(data, groups):
    top = data["through"]
    periods = {}
    for h in (14, 174, 206, 2734):
        cycle = analyze(h, steps=1000)
        if cycle["status"] != "period" or cycle["odd_wins"]:
            raise ValueError(("no exclusion of all odd moves", h, cycle))
        periods[h] = cycle
    label, replies, children = {}, {}, {}
    for h, first in zip(groups, data["hits"]):
        ch = {2*m: adjoin(h, m) for m in indices(h)}
        children[h] = ch
        if first:
            label[h], replies[h] = "N", first
            continue
        even = next((m for m, child in ch.items() if label[child] == "P"), None)
        if even is not None:
            label[h], replies[h] = "N", even
            continue
        symmetric = bool(h) and h.bit_length() == 2*h.bit_count() and h.bit_length()-1 <= top
        label[h] = "P" if (symmetric or h in periods) and all(label[k] == "N" for k in ch.values()) else "?"
    return label, replies, children, periods


def prove(data, groups, target=None, expected="P"):
    root, top = data["root"] if target is None else target, data["through"]
    label, replies, children, periods = classify(data, groups)
    if label.get(root) != expected:
        raise ValueError(("target outcome", label.get(root), "expected", expected))
    used = set()
    def visit(h):
        if h in used:
            return
        used.add(h)
        if label[h] == "P":
            for child in children[h].values():
                visit(child)
        elif replies[h] % 2 == 0:
            visit(children[h][replies[h]])
    visit(root)
    if expected == "N":
        for child in children[root].values():
            if label[child] != "?":
                visit(child)
    return dict(root=root, outcome=label[root], through=top, overmonoids=len(groups),
                normalized_states=data["states"], all_labels=dict(Counter(label.values())),
                proof_labels=dict(Counter(label[h] for h in used)),
                even_replies={m:replies[k] for m,k in children[root].items() if label[k]=="N"},
                winning_even=[m for m,k in children[root].items() if label[k]=="P"],
                unclassified_even=[m for m,k in children[root].items() if label[k]=="?"],
                no_winning_odd=(data["hits"][groups.index(root)]==0 and
                    ((root.bit_length()==2*root.bit_count() and root.bit_length()-1<=top)
                     or root in periods)),
                periodic_halves_used={h:periods[h] for h in sorted(used & periods.keys())})


if __name__ == "__main__":
    p = ArgumentParser(description=__doc__)
    p.add_argument("input", type=Path)
    p.add_argument("--write-hits", type=Path)
    p.add_argument("--domain",type=int,nargs="+",default=(8,20,34,43))
    p.add_argument("--target",type=int,nargs="+")
    p.add_argument("--expect",choices=("P","N"),default="P")
    p.add_argument("--out", type=Path, required=True)
    args = p.parse_args()
    root = gap_mask(args.domain)
    groups = sorted(halves(root), key=lambda h:(h.bit_count(),h))
    data = read_first_hits(args.input, root, groups)
    result = prove(data, groups,gap_mask(args.target) if args.target else root,args.expect)
    if args.write_hits:
        args.write_hits.write_text(json.dumps(data,separators=(",",":"))+"\n",encoding="utf8")
    args.out.write_text(json.dumps(result, indent=2)+"\n",encoding="utf8")
    print(result["outcome"], result["proof_labels"], list(result["periodic_halves_used"]))
