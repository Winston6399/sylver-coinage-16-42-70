"""Recover untouched odd third moves in the 2026 opening-16 scan."""
from argparse import ArgumentParser
from hashlib import sha1
import json
from math import gcd
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
sys.path[:0]=[str(HERE.parent),str(HERE.parents[1])]
from ideal_index import gap_mask,indices
from finite_checks import initial_gaps

HASHES=('0242d719b0a1874a2e22c5210be4f0a578cf7f09',
        '257406b3de15ea2c45284776d31ebb7a87ab149e','e4859e3f6214e4c72acadf959e7b092ac6345393')


def source(path,digest):
    data=path.read_bytes().replace(b'\r\n',b'\n')
    if sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()!=digest:
        raise ValueError(f'unexpected source {path}')
    return {r['r']:r for r in map(json.loads,data.splitlines())}


def unfinished(paths):
    first,second,third=(source(p,h) for p,h in zip(paths,HASHES))
    cells=[]
    for r,v in first.items():
        if v['answer'] or v['swept']==v['candidates']:continue
        d=gcd(16,r)
        candidates=[s for s in indices(gap_mask((16//d,r//d))) if s>=3 and s%2]
        candidates.sort(key=lambda s:(initial_gaps((16,r,s)).bit_length(),s))
        if len(candidates)!=v['candidates']:raise ValueError(('candidate count',r))
        n=v['swept']
        for stage in (second,third):
            record=stage.get(r)
            if not record:continue
            count=len(record['rows'])
            if [x[0] for x in record['rows']]!=candidates[n:n+count]:
                raise ValueError(('candidate order mismatch',r))
            n+=count
        cells.extend((r,s) for s in candidates[n:])
    return cells


if __name__=='__main__':
    p=ArgumentParser(description=__doc__)
    p.add_argument('paths',type=Path,nargs=3)
    p.add_argument('--out',type=Path)
    a=p.parse_args()
    cells=unfinished(a.paths)
    print(len(cells),'open cells in',len({r for r,s in cells}),'even reply sweeps.')
    if a.out:a.out.write_text(json.dumps(cells)+'\n',encoding='utf-8')
