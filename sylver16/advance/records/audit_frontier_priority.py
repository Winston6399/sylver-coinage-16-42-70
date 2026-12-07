"""Audit direct labels and exact one-move transfers for the frontier hits."""
import argparse
import gzip
import hashlib
import json
from math import gcd
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
PROJECT = HERE.parents[1]
sys.path[:0] = [str(PROJECT), str(PROJECT/'frontier-note')]
from ledger import minimal, CERTIFIED, REPORTED, THIS_NOTE
from prior import rows, BASES
from finite_checks import initial_gaps

FIFTH = (16,40,68,86)
WINS = ((58,87),(60,127),(62,85),(66,515),(74,91),(76,83),(78,83),(82,53),(90,89),
        (92,645),(94,189),(98,261),(106,199),(110,277),(114,67),(122,109),(130,59),
        (138,271),(146,317),(162,137),(178,139))


def record_keys(cache, frozen, scan):
    data = cache.read_bytes()
    sha = hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()
    if sha != '62f5c160e3052b2fe5cae7f9dcdd47982675d047':
        raise ValueError('unexpected public cache')
    data = dict(row.split() for row in data.decode().splitlines())
    cache_labels = {tuple(map(int,k.split(','))):'P' if v=='1' else 'N'
                    for k,v in data.items()}
    raw = gzip.decompress(frozen.read_bytes())
    if hashlib.sha256(raw).hexdigest() != 'a12be34887e78877314dbaed3ee7e23546c50e16365f17b25a9661911ea30092':
        raise ValueError('unexpected frozen snapshot')
    facts = json.loads(raw)['facts']
    frozen_labels = {tuple(f['position']):f['outcome'] for f in facts.values()}
    recovered, skipped = rows(scan)
    if skipped:
        raise ValueError(skipped)
    scan_p, scan_n = set(recovered), set()

    def consume(record):
        child = record.get('child')
        if isinstance(child,str) and record.get('status')=='resolved' and record.get('reply'):
            coins = tuple(map(int,child.split(',')))
            scan_n.add(minimal(coins))
            scan_p.add(minimal((*coins,record['reply'])))
        if isinstance(child,str) and record.get('refuted'):
            scan_p.add(minimal(tuple(map(int,child.split(',')))))

    for path in sorted(scan.glob('*.out')):
        base = BASES.get(path.name)
        err = path.with_suffix('.err')
        if err.exists():
            matches = re.findall(r'--odd-list \S+ ((?:\d+ ?)+?)(?:;|\)|$)',
                                 err.read_text(errors='replace'),re.M)
            if matches:
                base = tuple(map(int,matches[-1].split()))
        for line in path.read_text(errors='replace').splitlines():
            m=re.match(r'move=(\d+) N winning_move=(\d+)', line)
            if m:
                if not base:
                    raise ValueError(path)
                scan_n.add(minimal((*base,int(m[1]))))
    for path in sorted(scan.glob('*.jsonl')):
        for line in path.read_text().splitlines():
            consume(json.loads(line))
    for path in sorted(scan.glob('evidence_*.json')):
        record = json.loads(path.read_text())
        for row in record['rows']:
            child = (*record['position'], row['obligation'])
            scan_n.add(minimal(child))
            scan_p.add(minimal((*child,row['reply'])))
    for path in sorted(scan.glob('*.log')):
        for line in path.read_text(errors='replace').splitlines():
            if line.startswith('{'):
                try:
                    consume(json.loads(line))
                except json.JSONDecodeError:
                    pass
            entry = re.search(r"D=\(([\d, ]+)\)",line)
            if not entry:
                continue
            child = tuple(map(int,re.findall(r'\d+',entry[1])))
            answer = re.search(r'N \(odd obligation (\d+) wins\)',line)
            if answer:
                scan_n.add(minimal(child))
                scan_p.add(minimal((*child,int(answer[1]))))
            if re.search(r'\) P(?:\s|$)',line):
                scan_p.add(minimal(child))
            for winning in re.findall(r"\((\d+), 'is a known P-position'\)",line):
                scan_p.add(minimal((*child,int(winning))))
    ppos = json.loads((scan/'sicherman_ppos.json').read_text())['positions']
    pub = {k for k,v in cache_labels.items() if v=='P'}
    pub.update(k for k,v in frozen_labels.items() if v=='P')
    pub |= scan_p | set(CERTIFIED) | set(REPORTED) | {minimal(p) for p in ppos}
    print('cache keys',len(cache_labels),'frozen records',len(facts),'frozen keys',len(frozen_labels),
          'recovered scan P',len(scan_p),'scan N',len(scan_n),'public P union',len(pub))
    return cache_labels, frozen_labels, scan_p, scan_n, pub


def transfers(base, pset):
    fixed = set(base)
    moves = set()
    for dest in pset:
        extra = set(dest)-fixed
        if len(extra)==1:
            move,=extra
            if minimal((*base,move))==dest:
                moves.add(move)
    return sorted(moves)


def audit(cache,frozen,scan):
    C,F,P,N,public = record_keys(cache,frozen,scan)
    local = set(THIS_NOTE)
    # Include every explicitly named P target in the previous bound-56 DAGs.
    for path in (PROJECT/'frontier-note').glob('p-*.gz'):
        local.add(minimal(tuple(map(int,path.stem[2:].split('-')))))
    for path in (PROJECT/'certificates').glob('*.gz'):
        if path.stem=='116-35-verified':
            local.add(minimal((16,40,116,35)))
        elif path.stem in ('68-23-145','76-25-118'):
            local.add(minimal((16,40,*map(int,path.stem.split('-')))))
    for e,t in WINS:
        parent = minimal((*FIFTH,e))
        target = minimal((*parent,t))
        gaps=initial_gaps(target)
        print('row',e,t,'canonical parent',parent,'P key',target,
              'F',gaps.bit_length()-1,'genus',gaps.bit_count())
        for key in (parent,target):
            print(' direct',key,'cache',C.get(key),'frozen',F.get(key),
                  'scan P',key in P,'scan N',key in N,'public P',key in public,
                  'prior local named P',key in local)
        print(' parent-to-P, public',transfers(parent,public),'previous local named',transfers(parent,local))
        possible_ancestors = sorted(k for k in public if gcd(*k)==1 and
                                    all(not ((gaps>>n)&1) for n in k))
        print('finite public P roots whose monoid is contained in the target',possible_ancestors)
        print('finite prior local DAG roots whose monoid is contained in the target',
              sorted(k for k in local if gcd(*k)==1 and all(not ((gaps>>n)&1) for n in k)))


if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    for k in ('cache','frozen','scan'):
        p.add_argument(k,type=Path)
    args=p.parse_args()
    audit(args.cache,args.frozen,args.scan)
