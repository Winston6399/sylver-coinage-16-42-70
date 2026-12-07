"""Normalize candidates from the three-move search and compare each to earlier labels."""
from argparse import ArgumentParser
import csv
import json
from pathlib import Path

from audit_frontier_priority import record_keys,initial_gaps,minimal


def collect(paths):
    replies=set()
    for path in paths:
        if path.suffix=='.json':
            row=json.loads(path.read_text())
            if row['completed']:
                replies.update(map(tuple,row['replies']))
        else:
            with path.open() as src:
                replies.update(tuple(map(int,row)) for row in list(csv.reader(src))[1:])
    return sorted(replies)


if __name__=='__main__':
    p=ArgumentParser(description=__doc__)
    p.add_argument('sources',nargs='+',type=Path)
    p.add_argument('--reference',nargs=3,required=True,type=Path)
    p.add_argument('--out',type=Path,required=True)
    p.add_argument('--batch',type=Path)
    p.add_argument('--genus',type=int,default=90)
    a=p.parse_args()
    cache,frozen,ps,ns,old=record_keys(*a.reference)
    rows=[]
    for r,s,m in collect(a.sources):
        parent=minimal((16,r,s))
        dest=minimal((*parent,m))
        g=initial_gaps(dest)
        if cache.get(dest)=='N' or frozen.get(dest)=='N' or dest in ns:
            raise ValueError(('prior N contradicts P',dest))
        rows.append((r,s,m,' '.join(map(str,dest)),g.bit_length()-1,g.bit_count(),
                     cache.get(parent)=='N' or frozen.get(parent)=='N' or parent in ns,dest in old))
    cols=('second','third','winning_fourth','destination','F','genus','parent_public_N','destination_public_P')
    def write(path,data):
        with path.open('w',newline='',encoding='utf-8') as out:
            w=csv.writer(out,lineterminator='\n');w.writerow(cols);w.writerows(data)
    write(a.out,rows)
    if a.batch:
        selected=[row for row in rows if len(row[3].split())==4 and row[4]<=239 and
                  row[5]<=a.genus and not row[6] and not row[7]]
        write(a.batch,selected)
        print('Selected',len(selected),'four-generator witnesses from',len(rows),'candidates.')
