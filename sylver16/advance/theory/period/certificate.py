"""Replay P roots and find a certified P reply from every smaller odd alternative."""
import argparse
from array import array
import gzip
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
sys.path[:0]=[str(HERE.parents[2]),str(HERE.parents[2]/'frontier-note')]
from check import gaps_of
from verify_cold import Checker, moves
from period import close


def verify_odd(checker, even, odd, complete=False, also=()):
    H=gaps_of([x//2 for x in even])
    winners={odd,*also}
    end=odd+2*(H.bit_length()-1) if complete else odd
    if min(winners)!=odd or max(winners)>end or any(w<3 or w%2==0 for w in winners):
        raise ValueError('the supplied odd winners lie outside the requested range')
    for w in winners:
        if not checker.p(gaps_of((*even,w))):
            raise ValueError(f'P destination proof failed: {even}, {w}')
    for t in range(3,end+1,2):
        if t in winners: continue
        if any(w<t and not (H>>((t-w)//2)&1) for w in winners): continue
        g=gaps_of((*even,t))
        if 2*g.bit_count()==g.bit_length(): continue
        if not any(checker.p(close(g,w)) for w in moves(g)):
            raise ValueError(f'no certified winning move after {even}, {t}')
    print('certified',('all winning odd moves' if complete else 'least winning odd move'),sorted(winners),'for',even,
          'with',checker.lib.statistic(0),'verified P nodes',flush=True)


def verify(library, hints, even, odd, export=None, complete=False, also=()):
    raw=hints.read_bytes()
    if raw[:2]==b'\x1f\x8b': raw=gzip.decompress(raw)
    checker=Checker(library,raw,22)
    del raw
    verify_odd(checker,even,odd,complete,also)
    if export:
        used=array('Q',sorted(x&~15 for x in checker.p_table if x&15==1))
        export.write_bytes(gzip.compress(used.tobytes(),compresslevel=7,mtime=0))


if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('library',type=Path)
    p.add_argument('hints',type=Path)
    p.add_argument('odd',type=int)
    p.add_argument('even',type=int,nargs='+')
    p.add_argument('--export',type=Path)
    p.add_argument('--complete',action='store_true')
    p.add_argument('--also',type=int,nargs='*',default=[])
    a=p.parse_args()
    verify(a.library,a.hints,a.even,a.odd,a.export,a.complete,a.also)
