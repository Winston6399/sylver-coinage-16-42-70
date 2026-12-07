"""Continue a large odd-anchor row using certified streams for its even children."""
from argparse import ArgumentParser
from array import array
import ctypes as C
from hashlib import sha256
import json
from math import lcm
from pathlib import Path
import sqlite3
import struct
import zlib

from parity import B, D, PB, U, Group, bits, close, half_gaps
from project import project


def source(path):
    db = sqlite3.connect(path.resolve().as_uri() + '?mode=ro', uri=True)
    tag, domain, top, _ = db.execute('select domain from metadata').fetchone()[0].split('/')
    if tag != 'parity-v1':
        raise ValueError('unexpected database format')
    _, periods = project(path, False)
    return db, int(domain), int(top), periods


def stored(db, h):
    result = db.execute('select n,win,data from blocks where h=?', (str(h),)).fetchone()
    if result is None:
        raise ValueError(('missing block', h))
    n, w, blob = result
    size = (n + 7) // 8
    raw = zlib.decompress(blob)
    if len(raw) % (4 + size):
        raise ValueError('truncated block')
    rows = {struct.unpack_from('<I', raw, j)[0]: raw[j+4:j+4+size]
            for j in range(0, len(raw), 4 + size)}
    return n, w, rows


def extend(library, coins, seed, supplements, stop, audit=None):
    h = half_gaps(coins)
    r = h.bit_length() - 1
    sources = [source(p) for p in [seed, *supplements]]
    baseline, domain, top, _ = sources[0]
    if h & ~domain or top <= 3*r+3 or stop <= top or stop % 2 == 0:
        raise ValueError('expected a long enough odd prefix and a larger odd endpoint')
    nroot, first, prefix = stored(baseline, h)
    if first:
        raise ValueError(('root already has a winning odd', first))
    groups = sorted({close(h, d) for d in bits(h & ~2)} | {h})
    lib = C.CDLL(str(library.resolve()))
    lib.set_domain.argtypes = [U, U]
    width = lib.set_domain(h & ((1<<64)-1), h >> 64)
    if width not in (64, 128) or hasattr(lib, 'set_column_domain'):
        raise ValueError('expected the narrow or wide parity library')
    positions = list(bits(h))
    def coords(k):
        return k if width == 64 else sum(1<<j for j, p in enumerate(positions) if k>>p & 1)
    lib.get_ideals.argtypes = [U, C.POINTER(U)]
    lib.get_ideals.restype = D
    lib.index_group.argtypes = [C.POINTER(Group)]
    lib.compute_row.argtypes = [C.POINTER(Group), D, D]
    lib.compute_row.restype = C.c_int
    table = (Group*len(groups))()
    retain = []
    certs = {}
    for j, k in enumerate(groups):
        key = coords(k)
        stream = (PB*(stop//2+1))()
        retain.append(stream)
        table[j].h, table[j].rows = key, stream
        if k != h:
            providers = [s for s in sources if not k & ~s[1] and s[3].get(k)]
            if not providers:
                raise ValueError(('missing certified proper child', k))
            db, _, bound, periods = max(providers, key=lambda s:s[2])
            n, w, rows = stored(db, k)
            start, period = periods[k]
            certs[k] = [start, period, w]
            def get(t):
                if t <= bound:
                    return rows.get(t)
                if w and t >= start:
                    return None
                rep = start + 2*(((t-start)//2) % period)
                if t < start or rep > bound or (rep-t) % 2:
                    raise ValueError(('child stream needs a longer prefix', k, t, bound, start))
                return rows.get(rep)
            sampled = {t: raw for t in range(top+2,stop+1,2) if (raw:=get(t))}
        else:
            n = nroot
            sampled = {t: row for t,row in prefix.items() if t >= top-2*r}
        if not sampled and k != h:
            continue
        count = lib.get_ideals(key,None)
        if count != n:
            raise ValueError('different ideal counts')
        masks = (U*n)()
        lib.get_ideals(key,masks)
        ordered = array('Q',sorted(masks))
        ideals = (U*n).from_buffer(ordered)
        length = 1 << (n+n//2).bit_length()
        index = (D*length)()
        table[j] = Group(key,ideals,n,length-1,index,0,stream)
        lib.index_group(C.byref(table[j]))
        retain.extend((ordered,ideals,index))
        buffers = {}
        for t, raw in sampled.items():
            if raw not in buffers:
                buffers[raw] = (B*len(raw)).from_buffer_copy(raw)
            stream[t//2] = C.cast(C.addressof(buffers[raw]),PB)
        retain.append(buffers)
    t0 = max(v[0] for v in certs.values())
    period = lcm(*(v[1] for v in certs.values()))
    rowbytes = (nroot+7)//8
    symbol = {b'':0}
    history = {}
    def label(raw):
        if raw not in symbol:
            symbol[raw] = len(symbol)
        return symbol[raw]
    window = [label(prefix.get(t,b'')) for t in range(top-2*(r-1),top+1,2)]
    root = table[len(groups)-1]
    rootrows = [None]*(r+1)
    dig = sha256()
    if audit:
        refdb = sqlite3.connect(audit.resolve().as_uri()+'?mode=ro',uri=True)
        _, _, audit_top, _ = refdb.execute('select domain from metadata').fetchone()[0].split('/')
        _, _, reference = stored(refdb,h)
        refdb.close()
    else:
        audit_top, reference = 0, {}
    result = dict(half=h, generators=coins, seed_through=top, ideals=nroot, radius=r,
                  proper_children=len(certs), child_tail_start=t0, child_period=period)
    for t in range(top+2,stop+1,2):
        if t >= t0:
            state = ((t//2)%period,tuple(window))
            previous = history.get(state)
            if previous is not None:
                result.update(cycle_from=previous,cycle_odd_steps=(t-previous)//2)
                break
            history[state] = t
        row = (B*rowbytes)()
        root.rows[t//2] = C.cast(C.addressof(row),PB)
        count = lib.compute_row(table,len(groups)-1,t)
        if count < 0:
            raise ValueError(('invalid tail transition',t,count))
        raw = bytes(row) if count else b''
        if not count:
            root.rows[t//2] = PB()
        rootrows[(t//2)%(r+1)] = row if count else None
        if t <= int(audit_top) and raw != reference.get(t,b''):
            raise ValueError(('independent prefix mismatch',t))
        window = window[1:] + [label(raw)]
        dig.update(struct.pack('<I',t))
        dig.update(raw)
        if root.first_win:
            result['first_odd'] = root.first_win
            break
    result.update(last_computed=t-2 if 'cycle_from' in result else t,
                  distinct_row_values=len(symbol), extension_sha256=dig.hexdigest())
    for db, *_ in sources:
        db.close()
    return result


if __name__ == '__main__':
    p = ArgumentParser(description=__doc__)
    p.add_argument('library',type=Path)
    p.add_argument('seed',type=Path)
    p.add_argument('out',type=Path)
    p.add_argument('--half',type=int,nargs='+',required=True)
    p.add_argument('--through',type=int,required=True)
    p.add_argument('--supplement',type=Path,nargs='*',default=[])
    p.add_argument('--audit',type=Path)
    a = p.parse_args()
    ans = extend(a.library,a.half,a.seed,a.supplement,a.through,a.audit)
    a.out.write_text(json.dumps(ans,indent=2)+'\n',encoding='utf8')
    print(ans)
