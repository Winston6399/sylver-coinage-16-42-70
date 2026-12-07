"""Portable comparison of the two complete fourth-move sets after 16,42."""
from argparse import ArgumentParser
from pathlib import Path
import json
import sqlite3
import sys

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'frontier'))
from layer_root import adjoin, classify, gap_mask, halves, read_first_hits


def from_db(path,groups):
    with sqlite3.connect(path.resolve().as_uri()+'?mode=ro',uri=True) as db:
        _,root,top,_=db.execute('select domain from metadata').fetchone()[0].split('/')
        rows={int(k):(n,w) for k,n,w in db.execute('select h,n,win from blocks')}
    assert set(groups)==set(rows) and groups[-1]==int(root)
    return dict(root=int(root),through=int(top),states=sum(n for n,w in rows.values()),
                hits=[rows[h][1] for h in groups])


def raw_hit(path,coins):
    k=gap_mask(tuple(v//2 for v in coins))
    with sqlite3.connect(path.resolve().as_uri()+'?mode=ro',uri=True) as db:
        _,root,bound,_=db.execute('select domain from metadata').fetchone()[0].split('/')
        assert int(root)==k
        w,=db.execute('select win from blocks where h=?',(str(k),)).fetchone()
        assert 513<w<=int(bound)
    return str(k),w


def verify(m,data):
    h=gap_mask((8,21,m//2))
    gs=sorted(halves(h),key=lambda k:(k.bit_count(),k))
    left,right=data['base'],data['independent']
    common=min(left['through'],right['through'])
    assert len(gs)==len(left['hits'])==len(right['hits'])
    assert left['states']==right['states'] and left['root']==right['root']==h
    assert [a if a<=common else 0 for a in left['hits']]==[b if b<=common else 0 for b in right['hits']]
    extra={int(k):v for k,v in data['extra'].items()}
    def evens(d,hits):
        aug={**d,'hits':[w or hits.get(k,0) for k,w in zip(gs,d['hits'])]}
        labs,_,opts,_=classify(aug,gs)
        assert all(labs[k]!='?' for k in opts[h].values())
        return sorted(x for x,k in opts[h].items() if labs[k]=='P')
    a=evens(left,extra)
    if m==66:
        wdata=json.loads((HERE/'42-82-layer-first.json').read_text())
        wg=sorted(halves(wdata['root']),key=lambda k:(k.bit_count(),k))
        child=adjoin(h,31)
        assert wdata['hits'][wg.index(child)]==753
        b=evens(right,{child:753})
    else:
        b=evens(right,{})
    row=data['winning_set']
    independent=data['odd']
    assert a==b==row['winning_even'] and independent['half']==h
    assert row['complete'] and independent['complete_odd']
    assert independent['odd_wins']==row['winning_odd']
    w=left['hits'][-1]
    cutoff=w+2*max(0,adjoin(h,w).bit_length()-1)
    assert w==row['winning_odd'][0] and row['odd_cutoff']==independent['odd_cutoff']==cutoff
    assert independent['through']>=cutoff
    return dict(coins=[16,42,m],winners=sorted(a+row['winning_odd']),cutoff=cutoff,
                groups=len(gs),profiles=left['states'],compared_through=common)


if __name__=='__main__':
    p=ArgumentParser(description=__doc__)
    p.add_argument('move',type=int,choices=(62,66))
    p.add_argument('--capture',type=Path,nargs=6,metavar=('BASE','LAYER','ODD','A','B','C'))
    args=p.parse_args()
    m=args.move
    path=HERE/f'42-{m}-crosscheck.json'
    if args.capture:
        db,layer,odd,da,dbb,dc=args.capture
        h=gap_mask((8,21,m//2))
        gs=sorted(halves(h),key=lambda k:(k.bit_count(),k))
        extra=dict([raw_hit(da,(16,42,46,82)),raw_hit(dbb,(16,42,62,66)),raw_hit(dc,(16,42,52,62,108))])
        data=dict(base=from_db(db,gs),independent=read_first_hits(layer,h,gs),
                  odd=json.loads(odd.read_text()),extra=extra,
                  winning_set=json.loads((HERE/f'42-{m}-winning-set.json').read_text())[0])
    else:
        data=json.loads(path.read_text())
    print(verify(m,data))
    if args.capture:
        path.write_text(json.dumps(data)+'\n',encoding='utf8')
