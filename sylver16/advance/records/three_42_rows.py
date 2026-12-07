"""Verify the winning sets and compare every available first hit of two engines."""
from argparse import ArgumentParser
from pathlib import Path
import json
import sys

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'frontier'))
from layer_root import adjoin,classify,gap_mask,halves,read_first_hits

PAIRS=((38,42),(38,50),(42,50))


def verify(a,b,checkpoint=None,result=None):
    stem=f'{a}-{b}'
    h=gap_mask((8,a//2,b//2))
    gs=sorted(halves(h),key=lambda g:(g.bit_count(),g))
    full=read_first_hits(HERE/(stem+'-half-first513.json'),h,gs)
    row,=json.loads((HERE/(stem+'-winning-set.json')).read_text())
    labels,_,children,_=classify(full,gs)
    even={m:labels[k] for m,k in children[h].items()}
    if '?' in even.values() or sorted(m for m,v in even.items() if v=='P')!=row['winning_even']:
        raise ValueError(('incomplete or conflicting even classification',stem))
    if checkpoint:
        other=read_first_hits(checkpoint,h,gs)
        odd=json.loads(result.read_text())
    else:
        packed=json.loads((HERE/(stem+'-second-engine.json')).read_text())
        other,odd=packed['first'],packed['run']
    top=other['through']
    first=full['hits'][-1]
    if top>full['through'] or [t if t<=top else 0 for t in full['hits']]!=other['hits']:
        raise ValueError(('first-hit vectors differ',stem))
    independent=classify(other,gs)[0]
    if any(independent[k]!=even[m] for m,k in children[h].items()):
        raise ValueError(('second-engine prefix falls short on even moves',stem))
    cutoff=first+2*max(0,adjoin(h,first).bit_length()-1)
    if not (first and row['complete'] and odd['complete_odd'] and
            odd['least_odd_win']==first and top==odd['through'] and
            top>=cutoff==odd['odd_cutoff']==row['odd_cutoff'] and
            odd['half']==h and odd['states']==other['states']==full['states'] and
            odd['odd_wins']==row['winning_odd']):
        raise ValueError(('odd classification differs',stem))
    if checkpoint:
        (HERE/(stem+'-second-engine.json')).write_text(json.dumps(dict(first=other,run=odd))+'\n')
    return dict(coins=row['coins'],winners=sorted(row['winning_even']+row['winning_odd']),
                groups=len(gs),states=full['states'],cross_checked_through=top,cutoff=cutoff)


if __name__=='__main__':
    p=ArgumentParser(description=__doc__)
    p.add_argument('--import-run',nargs=2,type=Path,metavar=('CHECKPOINT','RESULT'))
    p.add_argument('--pair',nargs=2,type=int)
    a=p.parse_args()
    if a.import_run and tuple(a.pair or ()) not in PAIRS:
        p.error('select one known pair for checkpoint import')
    for left,right in ([a.pair] if a.pair else PAIRS):
        print(json.dumps(verify(left,right,*(a.import_run or ()))),flush=True)
