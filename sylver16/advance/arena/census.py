"""Compare all-even P conclusions of the two game recurrences and the public ledger."""
from argparse import ArgumentParser
from array import array
import csv
import gzip
import json
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
from parity import bits,close,groups_of
from project import project


def layer_conclusions(snapshot,known_p=()):
    with gzip.open(snapshot,'rb') as src:
        tag,root,_,_,top=json.loads(src.readline())
        if tag!='profile-v2' or sys.byteorder!='little':
            raise ValueError('unsupported snapshot layout')
        groups=sorted(groups_of(root),key=lambda h:(h.bit_count(),h))
        wins=array('I')
        wins.frombytes(src.read(4*len(groups)))
        if len(wins)!=len(groups) or wins.itemsize!=4:
            raise ValueError('truncated winner vector')
    outcomes={}
    for h,w in zip(groups,wins):
        if h in known_p:
            if w or any(outcomes[close(h,d)]==0 for d in bits(h)):
                raise ValueError(('supplied P disagrees with a proven winning move',h))
            outcomes[h]=0
            continue
        if w:
            if w%2!=1 or not 3<=w<=top:raise ValueError('invalid odd winner')
            outcomes[h]=w
            continue
        children=[(2*d,outcomes[close(h,d)]) for d in bits(h)]
        winning=next((m for m,v in children if v==0),None)
        r=h.bit_length()-1
        if winning:
            outcomes[h]=winning
        elif h and r<=top and 2*h.bit_count()==r+1 and all(v is not None for _,v in children):
            outcomes[h]=0
        else:
            outcomes[h]=None
    return outcomes


def minimal_coins(h):
    # Every integer above 2F+1 splits as (F+1)+(n-F-1) except
    # possibly 2F+2 itself, which also splits in the same way.
    if not h:return (2,)
    return tuple(2*n for n in range(1,2*h.bit_length())
                 if not (h>>n)&1 and
                 all(((h>>j)|(h>>(n-j)))&1 for j in range(1,n//2+1)))


def main():
    sys.path.insert(0,str(HERE.parent/'records'))
    from audit_frontier_priority import record_keys
    p=ArgumentParser(description=__doc__)
    p.add_argument('database',type=Path)
    p.add_argument('snapshots',nargs='+',type=Path)
    p.add_argument('--reference',type=Path,nargs=3,
                   metavar=('CACHE','FROZEN','SCAN'),required=True)
    p.add_argument('--out',type=Path,required=True)
    a=p.parse_args()
    groups,_=project(a.database,False)
    independent={}
    for snapshot in a.snapshots:
        for h,v in layer_conclusions(snapshot).items():
            if v is None:continue
            if h in independent and (v==0)!=(independent[h]==0):
                raise ValueError(('layer disagreement',h))
            independent[h]=v
    for h,v in independent.items():
        if groups.get(h) is not None and (v==0)!=(groups[h]==0):
            raise ValueError(('independent outcome disagreement',h,v,groups[h]))
    cache,frozen,pkeys,nkeys,prior=record_keys(*a.reference)
    records=[]
    for h,v in independent.items():
        if v!=0 or groups.get(h)!=0 or any((h>>n)&1 for n in (8,20,34,43)):continue
        coins=minimal_coins(h)
        if coins[0]!=16:continue
        if coins in nkeys or cache.get(coins)=='N' or frozen.get(coins)=='N':
            raise ValueError(('prior public N label',coins))
        extra=sorted(set(coins)-{16,40,68,86})
        records.append((len(extra),' '.join(map(str,coins)),h.bit_length()-1,h.bit_count(),
                        ' '.join(map(str,extra)),int(coins in prior)))
    with a.out.open('w',newline='',encoding='utf-8') as out:
        writer=csv.writer(out,lineterminator='\n')
        writer.writerow(('distance_from_R','minimal_generators','half_F','half_genus','minimal_added_moves','named_public_P'))
        writer.writerows(sorted(records))
    print('Minimum generator 16:',len(records),'independently decided all-even P,',
          sum(not r[-1] for r in records),'absent from checked names.')


if __name__=='__main__':
    main()
