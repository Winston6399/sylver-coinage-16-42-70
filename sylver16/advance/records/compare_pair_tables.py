"""Compare third-move claims against named P keys and complete older two-coin tables."""
from argparse import ArgumentParser
import csv
import json
from pathlib import Path
from audit_frontier_priority import minimal,record_keys,transfers


def pair_facts(catalog):
    facts={}
    wins=set()
    for key,row in catalog.items():
        base=minimal(tuple(map(int,key.split(','))))
        answers=set(row['win'])
        if row.get('p'):wins.add(base)
        for n in answers:wins.add(minimal((*base,n)))
        facts[base]=(answers,row.get('complete',False) or row.get('p',False),row.get('p',False))
    return facts,wins


def old_label(target,facts):
    key=set(target)
    for base,(winners,complete,is_p) in facts.items():
        if target==base and (is_p or winners):return 'P' if is_p else 'N'
        if not complete:continue
        diff=key-set(base)
        if len(diff)!=1:continue
        m,=diff
        if minimal((*base,m))==target:return 'P' if m in winners else 'N'
    return None


if __name__=='__main__':
    p=ArgumentParser(description=__doc__)
    p.add_argument('mn_catalog',type=Path)
    p.add_argument('table',type=Path)
    p.add_argument('--reference',nargs=3,type=Path,required=True)
    p.add_argument('--out',type=Path,required=True)
    a=p.parse_args()
    c,f,pub_p,pub_n,old=record_keys(*a.reference)
    prior,added=pair_facts(json.loads(a.mn_catalog.read_text()))
    with a.table.open() as src:
        parents=sorted({(int(v['second']),int(v['third'])) for v in csv.DictReader(src)})
    records=[]
    for r,s in parents:
        key=minimal((16,r,s))
        named=bool(c.get(key) or f.get(key) or key in pub_n or key in pub_p)
        inferred=old_label(key,prior)
        if inferred=='P' or key in old|added:raise ValueError(('conflicting older P',key))
        older=transfers(key,old|added)
        records.append((r,s,named,' '.join(map(str,older)),inferred or '',not (named or older or inferred)))
    with a.out.open('w',newline='') as out:
        w=csv.writer(out,lineterminator='\n')
        w.writerow(('second','third','public_direct','named_old_replies','older_pair_implication','no_checked_old_solution'))
        w.writerows(records)
    print(len(old|added),'named P;',len(records),'parents;',
          sum(row[-1] for row in records),'without a checked old solution')
