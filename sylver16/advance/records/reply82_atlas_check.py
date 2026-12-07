"""Compare each of the 57 local winning sets with the layer-first recurrence."""
from argparse import ArgumentParser
from collections import defaultdict
from pathlib import Path
import gzip
import json
import sys

from fixed76_lookup import adjoin, components, indices, initial_gaps
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'frontier'))
from layer_root import analyze, classify, gap_mask, halves, read_first_hits
from ideal_index import IdealIndex


def finite_rows(path):
    root=gap_mask((8,21,31,41))
    requests=defaultdict(list)
    for m in indices(root):
        if m<3 or not m%2:
            continue
        g=initial_gaps((16,42,62,82,m))
        for y in indices(g&~2):
            requests[adjoin(g,y)].append((m,y))
    result={m:[] for m in indices(root) if m>=3 and m%2}
    with gzip.open(path,'rb') as f:
        tag,domain,n,r,top=json.loads(f.readline())
        gs=sorted(halves(domain),key=lambda k:(k.bit_count(),k))
        pos={}
        start=0
        for k in gs:
            pos[k]=start
            start+=IdealIndex(k).count(k)
        if tag!='profile-v2' or start!=n:
            raise ValueError('wrong layer format or profile count')
        idx={}
        wanted=[]
        for g in requests:
            h,t,i=components(g)
            if h not in pos or not max(3,top-2*r)<=t<=top:
                raise ValueError('finite row outside snapshot')
            if h not in idx:
                idx[h]=IdealIndex(h)
            j=pos[h]+idx[h].rank(i)
            wanted.append(((t//2%(r+1))*((n+3)//4)+j//4,2*(j%4),g))
        f.seek(4*len(gs)*(r+2),1)
        last=-1
        for offset,shift,g in sorted(wanted):
            if offset!=last:
                f.seek(offset-last-1,1)
                byte=f.read(1)[0]
                last=offset
            bit=(byte>>shift)&3
            if bit>1:
                raise ValueError('invalid finite game')
            if bit:
                for m,y in requests[g]:
                    result[m].append(y)
    return dict(distinct=len(requests),rows={str(m):sorted(v) for m,v in result.items()})


def check(atlas, layer, odds, finite, pairs, small):
    root=gap_mask((8,21,31,41))
    gs=sorted(halves(root),key=lambda k:(k.bit_count(),k))
    first=layer if isinstance(layer,dict) else read_first_hits(layer,root,gs)
    assert first['root']==root and len(first['hits'])==len(gs)
    label,_,children,_=classify(first,gs)
    assert odds['half']==root and odds['states']==first['states'] and odds['through']==first['through']
    h=small['half']
    group=sorted(halves(h),key=lambda k:(k.bit_count(),k))
    local,_,links,_=classify(small['layer'],group)
    for g in group:
        if local[g]!='?':
            continue
        if any(local[k]=='P' for k in links[g].values()):
            local[g]='N'
        elif all(local[k]=='N' for k in links[g].values()) and str(g) in small['periods']:
            cycle=analyze(g,steps=18000)
            assert cycle==small['periods'][str(g)] and cycle['status']=='period' and not cycle['odd_wins']
            local[g]='P'
    assert local[h]=='N' and h==adjoin(adjoin(root,4),6)
    label[h]='N'
    for x,y,run in pairs:
        k=adjoin(adjoin(root,x//2),y//2)
        assert k==run['half'] and run['least_odd_win'] in run['odd_wins']
        label[k]='N'
    total=0
    for raw,row in atlas['rows'].items():
        m=int(raw)
        if m%2:
            wins=finite['rows'][raw]
        else:
            h=adjoin(root,m//2)
            labs={v:label[k] for v,k in children[h].items()}
            assert '?' not in labs.values()
            ow=odds['child_odd_wins'][raw]
            if ow:
                firstwin=ow[0]
                cutoff=firstwin+2*max(0,adjoin(h,firstwin).bit_length()-1)
            else:
                assert h.bit_length()==2*h.bit_count()
                cutoff=h.bit_length()-1
            assert cutoff<=odds['through'] and all(w<=cutoff for w in ow)
            wins=sorted([v for v,lab in labs.items() if lab=='P']+ow)
        assert row['complete'] and wins==row['wins'],(m,wins,row)
        total+=len(wins)
    assert len(atlas['rows'])==57 and len(finite['rows'])==19
    return dict(rows=57,finite_odd_rows=19,even_rows=38,winning_entries=total,
                finite_boards=finite['distinct'],through=first['through'])


if __name__=='__main__':
    p=ArgumentParser(description=__doc__)
    p.add_argument('--capture',nargs=4,type=Path,metavar=('LAYER','ODDS','A','B'))
    p.add_argument('--finite-snapshot',type=Path)
    args=p.parse_args()
    read=lambda path:json.loads(path.read_text(encoding='utf8'))
    fp=HERE/'42-82-finite-replay.json'
    if args.finite_snapshot:
        fp.write_text(json.dumps(finite_rows(args.finite_snapshot))+'\n',encoding='utf8')
    packed=HERE/'42-82-atlas-independent.json'
    if args.capture:
        layer,odds,a,b=args.capture
        root=gap_mask((8,21,31,41))
        gs=sorted(halves(root),key=lambda k:(k.bit_count(),k))
        data=dict(first=read_first_hits(layer,root,gs),odds=read(odds),
                  pairs=[[22,28,read(a)],[40,70,read(b)]])
    else:
        data=read(packed)
    out=check(read(HERE/'42-82-local-atlas.json'),data['first'],data['odds'],read(fp),
              data['pairs'],read(HERE/'42-82-small-period.json'))
    if args.capture:
        packed.write_text(json.dumps(data)+'\n',encoding='utf8')
    (HERE/'42-82-atlas-check.json').write_text(json.dumps(out,indent=2)+'\n',encoding='utf8')
    print(out)
