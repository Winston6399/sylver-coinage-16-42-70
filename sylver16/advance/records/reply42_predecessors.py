"""Enumerate by subset closure and, independently, by adjoining generators."""
from itertools import combinations
from pathlib import Path
import json
import sys

sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from ideal_index import gap_mask, indices, adjoin

ATOMS=(8,19,21,25)


def classify(m,atoms=ATOMS):
    full=gap_mask(atoms)
    base=gap_mask(tuple(a for a in atoms if a!=m))
    free=list(indices(base&~full&~(1<<m)))
    limit=base.bit_length()-1
    valid=set()
    for k in range(len(free)+1):
        for members in combinations(free,k):
            gaps=base^sum(1<<a for a in members)
            small=[x for x in range(1,limit+1) if not (gaps>>x)&1]
            if all(not (gaps>>(x+y))&1 for x in small for y in small if x+y<=limit):
                valid.add(gaps)
    reached={base}
    pending=[base]
    while pending:
        g=pending.pop()
        for x in indices(g&~full&~(1<<m)):
            child=adjoin(g,x)
            if child>>m&1 and child not in reached:
                pending.append(child)
                reached.add(child)
    if valid!=reached or any(adjoin(g,m)!=full for g in reached):
        raise ValueError('predecessor enumeration disagreed')
    counts={}
    for g in valid:
        missing=(g&~full).bit_count()
        counts[missing]=counts.get(missing,0)+1
    return dict(winning_move=2*m,half_free=free,base_F=limit,
                count=len(valid),by_missing_members=dict(sorted(counts.items())),
                half_gap_masks=list(map(str,sorted(valid))))


if __name__=='__main__':
    from argparse import ArgumentParser
    parser=ArgumentParser(description=__doc__)
    parser.add_argument("--atoms",type=int,nargs="+",default=ATOMS)
    parser.add_argument("--out",type=Path)
    args=parser.parse_args()
    atoms=tuple(sorted(set(args.atoms)))
    if not atoms or atoms[0]!=8:parser.error("the least half atom must be 8")
    full=gap_mask(atoms)
    for m in atoms:
        if any(not (full>>i)&1 and not (full>>(m-i))&1 for i in range(1,m)):
            parser.error(f"{m} is decomposable")
    result=json.dumps([classify(a,atoms) for a in atoms if a!=8],indent=2)
    if args.out:args.out.write_text(result+"\n")
    else:print(result)
