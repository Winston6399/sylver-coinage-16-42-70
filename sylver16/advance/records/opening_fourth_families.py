"""Classify every odd third move refuted by a specified even fourth move."""
from argparse import ArgumentParser
import json
from pathlib import Path
import sys

sys.path.insert(0,str(Path(__file__).resolve().parents[1]/"arena"))
from search import gap_mask,search

PAIRS=((78,22),(122,22),(138,22),(70,26),(102,26),(166,26))

def solve(library,second,fourth):
    half=gap_mask((8,second//2,fourth//2))
    # adjoin(h,w) has no gaps above F(h). Once the first winning odd
    # w is found, the previously proved restoration bound is at most w+2F(h).
    top=2*half.bit_length()+1
    while True:
        result=search(library,half,top,all_odd=True)
        if result["complete_odd"]:
            return dict(second=second,fourth=fourth,**result)
        cutoff=result["odd_cutoff"]
        top=cutoff if cutoff is not None else 2*top+1

def compare(cases,paths):
    from fixed76_lookup import initial_gaps,load_blocks,lookup
    blocks=load_blocks(paths)
    for case in cases:
        e,w=case["second"],case["fourth"]
        boards={q:initial_gaps((16,e,w,q)) for q in range(3,case["odd_cutoff"]+1,2)}
        labels=lookup(set(boards.values()),blocks)
        missing=[q for q,g in boards.items() if g not in labels]
        if missing:
            raise ValueError(("missing half-first evidence",e,w,missing))
        wins=[q for q,g in boards.items() if labels[g]=="P"]
        if wins!=case["odd_wins"] or any(q<=w or w>=e or w%16==0 for q in wins):
            raise ValueError(("winning set or fourth-move legality mismatch",e,w,wins))
        print(e,w,"confirmed",len(boards),"odd anchors",wins,flush=True)

if __name__=="__main__":
    parser=ArgumentParser(description=__doc__)
    parser.add_argument("library",type=Path)
    parser.add_argument("out",type=Path)
    parser.add_argument("--compare",nargs="+",type=Path,
                        help="compare a completed layer result with independent half-first tables")
    args=parser.parse_args()
    if args.compare:
        result=json.loads(args.out.read_text())
        if [(r["second"],r["fourth"]) for r in result]!=list(PAIRS):
            raise ValueError("incomplete family list")
        compare(result,args.compare)
    else:
        result=[]
        for e,w in PAIRS:
            result.append(solve(args.library,e,w))
            args.out.write_text(json.dumps(result,indent=2)+"\n",encoding="utf8")
