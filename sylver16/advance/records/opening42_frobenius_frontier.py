"""Classify the exceptional second replies when a high odd third move meets F."""
from argparse import ArgumentParser
from pathlib import Path
import json
from fixed76_lookup import adjoin,indices,initial_gaps,load_blocks,evaluate


def compute(q,blocks,depth):
    g=initial_gaps((16,42,q))
    f=g.bit_length()-1
    after=adjoin(g,f)
    roots={(q,x):adjoin(after,x) for x in indices(after&~2) if adjoin(g,x)>>f&1}
    return dict(q=q,F=f,depth=depth,rows=evaluate(roots,blocks,depth))


if __name__=='__main__':
    p=ArgumentParser(description=__doc__)
    p.add_argument('out',type=Path)
    p.add_argument('databases',nargs='+',type=Path)
    p.add_argument('--depth',type=int,choices=(0,1,2),default=1)
    a=p.parse_args()
    blocks=load_blocks(a.databases)
    rows=[]
    for q in (139,131,123):
        rows.append(compute(q,blocks,a.depth))
        a.out.write_text(json.dumps(rows,indent=2)+'\n',encoding='utf8')
        print(q,[r['label'] for r in rows[-1]['rows']],flush=True)
