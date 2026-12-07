"""Match moves and replies at a published, unreplayed finite leaf.

The root here follows 16,38,72, e, witness. Numbering in the CSV is relative
to this finite root. Unknown pairs remain unknown when a resource limit fires.
"""
import argparse
import csv
import ctypes as c
import gzip
from pathlib import Path
import sys
import time

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from finite_checks import initial_gaps
from replay_dag import adjoin

LEAVES = {84:139, 154:119, 106:137, 116:229, 100:245, 68:257, 78:367}
BYTE16 = c.c_ubyte * 16
MASKS = [sum(1 << n for n in range(i,544,16)) for i in range(16)]


def heights(gaps):
    return tuple((gaps & m).bit_count() for m in MASKS)


def legal(gaps):
    moves = gaps & ~2
    while moves:
        bit = moves & -moves
        yield bit.bit_length()-1
        moves -= bit


def make_library(path, maximum, slots, cold_slots):
    lib = c.CDLL(str(path.resolve()))
    lib.setup.argtypes = [c.c_void_p,c.c_void_p,c.c_uint64]
    lib.setup_cold.argtypes = [c.c_void_p,c.c_uint64]
    lib.reset_work.argtypes = [c.c_uint64]
    lib.shape.argtypes = lib.evaluate.argtypes = [c.POINTER(c.c_ubyte)]
    buffers = [c.create_string_buffer(size) for size in
               (8 << slots, 2 << slots, 8 << cold_slots)]
    lib.setup(buffers[0], buffers[1], 1 << slots)
    lib.setup_cold(buffers[2], 1 << cold_slots)
    width = lib.shape(BYTE16(*maximum))
    expected=lib.fixed_g4_width() if hasattr(lib,'fixed_g4_width') else sum(h.bit_length() for h in maximum)
    if width != expected:
        raise ValueError("kernel rejected root shape")
    return lib, buffers


def hunt(lib, gaps, seconds, out):
    t0 = time.monotonic()
    children = {x: adjoin(gaps,x) for x in legal(gaps)}
    responses = {}
    for x, child in children.items():
        delta = 2*child.bit_count()-child.bit_length()
        if delta <= 1 and child != 2:
            responses[x] = "ender"
        elif (child & 12) in (4,8):
            responses[x] = 2 if child & 4 else 3
    for x,child in children.items():
        if time.monotonic()-t0 >= seconds:
            break
        if x in responses:
            continue
        lib.reset_work(300000)
        move = lib.evaluate(BYTE16(*heights(child)))
        if 2 <= move < 65535:
            responses[x]=move
            if (children[move] >> x) & 1:
                responses.setdefault(move, x)
        if move == 0:
            print("Native search indicates a P child at", x, flush=True)
            break
    pairs = []
    for x, child in children.items():
        for y in legal(child):
            if y > x and (children[y] >> x) & 1:
                grand = adjoin(child,y)
                pairs.append((grand.bit_count(),x,y,BYTE16(*heights(grand))))
    pairs.sort(key=lambda p:p[:3])
    classified = set()
    for budget in (1000,10000,50000,250000,1000000,5000000,20000000):
        for _,x,y,b in pairs:
            if time.monotonic()-t0 >= seconds:
                break
            if (x in responses and y in responses) or (x,y) in classified:
                continue
            lib.reset_work(budget)
            value = lib.evaluate(b)
            if value == -2:
                raise ValueError("invalid shape")
            if value >= 0:
                classified.add((x,y))
            if value == 0:
                responses.setdefault(x,y)
                responses.setdefault(y,x)
        with out.open("w",newline="") as stream:
            table = csv.writer(stream)
            table.writerow(("move","response"))
            table.writerows((m,responses.get(m,"unknown")) for m in children)
        print(f"budget {budget}: covered {len(responses)}/{len(children)}",flush=True)
        if len(responses)==len(children) or time.monotonic()-t0 >= seconds:
            break


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--library",type=Path)
    p.add_argument("--obligation",type=int,choices=LEAVES)
    p.add_argument("--seconds",type=int,default=180)
    p.add_argument("--seed",type=Path)
    p.add_argument("--output",type=Path)
    args = p.parse_args()
    for e,w in LEAVES.items():
        root = initial_gaps((16,38,72,e,w))
        coords = heights(root)
        print(e,w,root.bit_length()-1,root.bit_count(),sum(h.bit_length() for h in coords),flush=True)
        if e==args.obligation:
            if not args.library or not args.output:
                p.error("provide --library and --output to run a search")
            lib, buffers = make_library(args.library, coords, 22, 24)
            if args.seed:
                raw = gzip.decompress(args.seed.read_bytes())
                lib.seed_nibbles.argtypes = [c.c_char_p,c.c_uint64]
                lib.seed_nibbles.restype = c.c_uint64
                print("seeded",lib.seed_nibbles(raw, len(raw)//8),flush=True)
            hunt(lib, root, args.seconds, args.output)


if __name__ == "__main__":
    main()
