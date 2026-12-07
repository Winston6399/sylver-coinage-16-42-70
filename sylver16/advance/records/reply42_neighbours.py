"""Reproduce the two adjacent losing boards and the least reply after 16,42,50."""
from pathlib import Path
import json
import sys

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'frontier'))
from layer_root import adjoin,classify,gap_mask,halves,indices,prove,read_first_hits


def vector(coins,name):
    h=gap_mask(coins)
    groups=sorted(halves(h),key=lambda g:(g.bit_count(),g))
    data=read_first_hits(HERE/name,h,groups)
    return h,groups,data


def common_predecessors():
    base=gap_mask((8,19,21))
    a,b=(adjoin(base,x) for x in (18,25))
    intersection=a|b
    free=list(indices(base&~intersection))
    valid=set()
    for subset in range(1<<len(free)):
        gaps=base^sum(1<<x for j,x in enumerate(free) if subset>>j&1)
        small=[j for j in range(gaps.bit_length()) if not gaps>>j&1]
        if not any(gaps>>(x+y)&1 for x in small for y in small):
            valid.add(gaps)
    reached={base}
    pending=[base]
    while pending:
        g=pending.pop()
        for x in indices(g&~intersection):
            child=adjoin(g,x)
            if child not in reached:
                reached.add(child)
                pending.append(child)
    if valid!=reached or not all(adjoin(g,18)==a and adjoin(g,25)==b for g in valid):
        raise ValueError('common predecessor lists differ')
    return dict(first_half=a,second_half=b,half_base=base,free=free,
                count=len(valid),half_masks=sorted(valid))


def verify():
    for e,gens in ((36,(8,18,19,21)),(50,(8,19,21,25))):
        prefix='42-38-36' if e==36 else '42-50-38'
        _,groups,data=vector(gens,prefix+'-first.json')
        generated=json.loads(json.dumps(prove(data,groups,expected='P')))
        if generated!=json.loads((HERE/(prefix+'-proof.json')).read_text()):
            raise ValueError(('losing root',e))
    root,groups,data=vector((8,21,25),'42-50-domain-first139.json')
    label=classify(data,groups)[0]
    earlier=[2*m for m in indices(root) if 2*m<38]
    if data['through']<37 or data['hits'][groups.index(root)] or any(label[adjoin(root,m//2)]!='N' for m in earlier):
        raise ValueError('smaller winning move after 16,42,50')
    common=common_predecessors()
    if common!=json.loads((HERE/'42-38-two-winning-replies.json').read_text()):
        raise ValueError('common predecessor certificate')
    return dict(least_after_16_42_50=38,smaller_legal_even=earlier,
                common_predecessors=common['count'])


if __name__=='__main__':
    print(json.dumps(verify()))
