"""Project the complete half-first table to a small all-even proof at 16,38,72."""
from argparse import ArgumentParser
import json
from pathlib import Path
import sqlite3
import sys

sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'frontier'))
from layer_root import gap_mask,halves,prove


def extract(path):
    root=gap_mask((8,19,36))
    groups=sorted(halves(root),key=lambda g:(g.bit_count(),g))
    with sqlite3.connect(path.resolve().as_uri()+'?mode=ro',uri=True,timeout=60) as db:
        db.execute('BEGIN')
        identity,=db.execute('select domain from metadata').fetchone()
        _,domain,through,_=identity.split('/')
        if int(domain)!=root:
            raise ValueError("wrong half-semigroup domain")
        table={int(h):(n,w) for h,n,w in db.execute('select h,n,win from blocks')}
    if set(table)!=set(groups):
        raise ValueError(("incomplete domain",len(table),len(groups)))
    return groups,dict(root=root,through=int(through),states=sum(v[0] for v in table.values()),
                       hits=[table[h][1] or 0 for h in groups])


if __name__=='__main__':
    p=ArgumentParser(description=__doc__)
    p.add_argument('database',type=Path)
    p.add_argument('--hits',type=Path,required=True)
    p.add_argument('--proof',type=Path,required=True)
    a=p.parse_args()
    groups,data=extract(a.database)
    a.hits.write_text(json.dumps(data)+'\n',encoding='utf8')
    result=prove(data,groups,expected='P')
    a.proof.write_text(json.dumps(result,indent=2)+'\n',encoding='utf8')
    print(result['proof_labels'],result['normalized_states'])
