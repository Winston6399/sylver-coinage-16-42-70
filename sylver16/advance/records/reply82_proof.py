"""Reconstruct the losing target after 16,42,82,62 from two finite calculations."""
from argparse import ArgumentParser
from pathlib import Path
import json
import sqlite3
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'frontier'))
from layer_root import adjoin, classify, gap_mask, halves, prove, read_first_hits


def verify(seed=None, late=None, independent=None):
    h = gap_mask((8,21,31,41))
    gs = sorted(halves(h),key=lambda k:(k.bit_count(),k))
    path = HERE/'42-82-half-first.json'
    if seed:
        with sqlite3.connect(seed.resolve().as_uri()+'?mode=ro',uri=True) as db:
            tag, root, top, _ = db.execute('select domain from metadata').fetchone()[0].split('/')
            rows = {int(k):(n,w) for k,n,w in db.execute('select h,n,win from blocks')}
        assert tag=='parity-v1' and int(root)==h and int(top)==513 and set(rows)==set(gs)
        first = dict(root=h,through=513,states=sum(n for n,w in rows.values()),
                     hits=[rows[k][1] for k in gs])
        extra = {}
        for m,dbpath in zip((46,66),late,strict=True):
            k = adjoin(h,m//2)
            with sqlite3.connect(dbpath.resolve().as_uri()+'?mode=ro',uri=True) as db:
                _, root, b, _ = db.execute('select domain from metadata').fetchone()[0].split('/')
                assert int(root)==k
                w, = db.execute('select win from blocks where h=?',(str(k),)).fetchone()
            assert 513 < w <= int(b)
            extra[str(m)] = w
        path.write_text(json.dumps(dict(prefix=first,extra=extra))+'\n',encoding='utf8')
    packed = json.loads(path.read_text())
    first, extra = packed['prefix'],packed['extra']
    labels,_,ch,_ = classify(first,gs)
    pending = [m for m,k in ch[h].items() if labels[k]=='?']
    assert pending==[46,66] and all(labels[k]!='P' for k in ch[h].values())
    assert first['hits'][-1]==0 and h.bit_length()==2*h.bit_count()
    assert extra=={'46':557,'66':753}
    for m, w in extra.items():
        assert first['hits'][gs.index(ch[h][int(m)])]==0
        # Only the existence of this win is added. The symmetric P tests
        # still use 513; no other half is assumed to have been searched further.
    augmented = {**first,'hits':list(first['hits'])}
    for m,w in extra.items():
        augmented['hits'][gs.index(ch[h][int(m)])] = w
    proof = prove(augmented,gs)
    out = dict(position=[16,42,62,82],outcome=proof['outcome'],F=75,genus=38,
               prefix=513,halves=len(gs),profiles=first['states'],late=extra,
               even_replies=proof['even_replies'])
    other_path = HERE/'42-82-layer-first.json'
    if independent:
        other = read_first_hits(independent,h,gs)
    elif other_path.exists():
        other = read_first_hits(other_path,h,gs)
    else:
        return out
    assert other['through']>=753 and other['states']==first['states']
    assert [w if w<=513 else 0 for w in other['hits']]==first['hits']
    for m,w in extra.items():
        assert other['hits'][gs.index(ch[h][int(m)])]==w
    independent_proof = prove(other,gs)
    assert independent_proof['outcome']=='P' and len(independent_proof['even_replies'])==38
    if independent:
        other_path.write_text(json.dumps(other)+'\n',encoding='utf8')
    out['independent_through'] = other['through']
    return out


if __name__=='__main__':
    p = ArgumentParser(description=__doc__)
    p.add_argument('--import-half-first',nargs=3,type=Path,metavar=('BASE','A','B'))
    p.add_argument('--import-layer',type=Path)
    p.add_argument('--out',type=Path)
    a = p.parse_args()
    files = a.import_half_first
    ans = verify(files[0] if files else None,files[1:] if files else None,a.import_layer)
    if a.out:
        a.out.write_text(json.dumps(ans,indent=2)+'\n',encoding='utf8')
    print(ans)
