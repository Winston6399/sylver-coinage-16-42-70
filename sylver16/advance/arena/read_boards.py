"""Read finite game outcomes by ordinary moves from a half-first database."""
from argparse import ArgumentParser
from functools import lru_cache
import json
from pathlib import Path
import sqlite3
import struct
import sys
import zlib

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE.parent), str(HERE.parents[1])]
from finite_checks import initial_gaps, child_gaps
from ideal_index import IdealIndex, indices, gap_mask

BASE = (16, 40, 68, 86)


class FiniteBoards:
    def __init__(self, db):
        self.db = db
        domain, = db.execute('SELECT domain FROM metadata').fetchone()
        tag, root, top, _ = domain.split('/')
        if tag != 'parity-v1':
            raise ValueError(domain)
        self.root, self.top = int(root), int(top)

    @lru_cache(maxsize=64)
    def group(self, h):
        row = self.db.execute('SELECT n,data FROM blocks WHERE h=?', (str(h),)).fetchone()
        if row is None:
            return None
        n, blob = row
        index = IdealIndex(h)
        if n != index.count(h):
            raise ValueError('group size mismatch')
        width = (n+7)//8
        data = zlib.decompress(blob)
        if len(data) % (width+4):
            raise ValueError('truncated half block')
        layers = {}
        for off in range(0, len(data), width+4):
            t, = struct.unpack_from('<I', data, off)
            layers[t] = memoryview(data)[off+4:off+4+width]
        return index, layers

    def outcome(self, gaps):
        t = 1
        while (gaps >> t) & 1:
            t += 2
        if t < 3:
            raise ValueError('position after naming 1')
        h = sum(1 << (v//2) for v in indices(gaps) if v%2 == 0)
        i = sum(1 << ((v-t)//2) for v in indices(gaps) if v%2 and v > t)
        if h & ~self.root or t > self.top:
            return None
        block = self.group(h)
        if block is None:
            return None
        index, rows = block
        j = index.rank(i)
        row = rows.get(t)
        return 'P' if row is not None and row[j//8] >> (j%8) & 1 else 'N'

    def responses(self, gaps):
        moves = {'P': [], 'N': [], None: []}
        for m in indices(gaps & ~2):
            moves[self.outcome(child_gaps(gaps, m))].append(m)
        result = self.outcome(gaps)
        if moves['P'] and result == 'P' or not moves['P'] and not moves[None] and result == 'N':
            raise ValueError('contradictory parent and child labels')
        return dict(outcome=result, winning=moves['P'], unknown=moves[None], legal=gaps.bit_count()-1)

    def pure(self, half, odd):
        """Query <2H,odd>; its odd row is odd+2<H,odd>."""
        from parity import close
        if odd<3 or odd%2!=1: raise ValueError("expected a safe odd move")
        h=close(half,odd)
        if h & ~self.root or odd>self.top: return None
        block=self.group(h)
        if block is None: return None
        index,rows=block
        # The full gap mask is the last normalized ideal in integer order.
        j=index.count(h)-1
        row=rows.get(odd)
        return 'P' if row is not None and row[j//8]>>(j%8)&1 else 'N'


def main():
    p = ArgumentParser(description=__doc__)
    p.add_argument('database', type=Path)
    p.add_argument('--moves', type=int, nargs='+')
    p.add_argument('--odd-fifths', action='store_true')
    p.add_argument('--compare-cones', type=Path, nargs='+',
                   help='cross-check every available database label against independent column enumerations')
    p.add_argument('--out', type=Path)
    a = p.parse_args()
    with sqlite3.connect(f'{a.database.resolve().as_uri()}?mode=ro', uri=True) as db:
        db.execute('BEGIN')
        boards = FiniteBoards(db)
        if a.compare_cones:
            tested = set()
            waiting = set()
            def compare(gaps, expected):
                observed = boards.outcome(gaps)
                if observed is None:
                    waiting.add(gaps)
                elif observed != expected:
                    raise ValueError(('cone disagreement', gaps, expected, observed))
                else:
                    tested.add(gaps)
            for path in a.compare_cones:
                cone = json.loads(path.read_text(encoding='utf-8'))
                columns = cone.get('subcolumns', [
                    dict(odd=cone['odd'], tested=cone['legal_even_fifths'], winning=cone['winning_rows'])])
                for column in columns:
                    for e in column['tested']:
                        compare(initial_gaps((*BASE,e,column['odd'])),
                                'P' if e in column['winning'] else 'N')
                for s, wins in cone.get('odd_fifth_winning_replies', {}).items():
                    g = initial_gaps((*BASE,int(s)))
                    compare(g, 'N' if wins else 'P')
                    for m in indices(g & ~2):
                        compare(child_gaps(g,m), 'P' if m in wins else 'N')
            result = dict(distinct_checked=len(tested), pending_groups_for_distinct_boards=len(waiting))
        elif a.odd_fifths:
            half = gap_mask([v//2 for v in BASE])
            result = {s: boards.responses(initial_gaps((*BASE,s)))
                      for s in indices(half) if s>1 and s%2}
        elif a.moves:
            result = boards.responses(initial_gaps(a.moves))
        else:
            p.error('choose --moves, --odd-fifths or --compare-cones')
    msg = json.dumps(result)
    if a.out:
        a.out.write_text(msg+'\n', encoding='utf-8')
    else:
        print(msg)


if __name__ == '__main__':
    main()
