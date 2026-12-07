"""Determine every winning even third move refuted by a fixed odd fourth at reply 44."""
from argparse import ArgumentParser
import ctypes as C
import json
from pathlib import Path
from fourth_atlas import BYTE16, heights, make_library, ordinary_replay, initial_gaps, child_gaps
from window76 import member

def classify(enumerator, verifier, t, slots):
    g = initial_gaps((16, 44, t))
    shape = heights(g)
    if g.bit_length() > 496 or max(shape) > 31 or sum(x.bit_length() for x in shape) > 64:
        raise ValueError("outside the two verifiers' domains")
    lib, memory = make_library(enumerator, shape, 2, slots)
    lib.enumerate_root.argtypes = [C.POINTER(C.c_ubyte), C.c_uint64]
    lib.known_descendant.argtypes = [C.POINTER(C.c_ubyte)]
    lib.enumerated_nodes.restype = C.c_uint64
    if lib.enumerate_root(BYTE16(*shape), 2_000_000_000) != 1:
        raise ValueError(("expected a completed N root", t))
    check, count = ordinary_replay(verifier, g, memory[-1], slots)
    if not check(g, 1):
        raise ValueError(("root replay failed", t))
    hits = []
    checked = 0
    for e in range(2, g.bit_length(), 2):
        if member((16, 44), e) or not (g >> e & 1):
            continue
        child = child_gaps(g, e)
        b = heights(child)
        label = (int(bool(b[2] or b[3])) if not b[2] or not b[3]
                 else lib.known_descendant(BYTE16(*b)))
        if label not in (0, 1) or not check(child, label):
            raise ValueError(("child replay failed", t, e, label))
        if label == 0:
            hits.append(e)
        checked += 1
    return dict(odd=t, frobenius=g.bit_length()-1, relevant_even=checked,
                refuted_even_thirds=hits, enumerated=lib.enumerated_nodes(), replayed_P=count())

if __name__ == "__main__":
    p = ArgumentParser(description=__doc__)
    p.add_argument("enumerator", type=Path)
    p.add_argument("verifier", type=Path)
    p.add_argument("odd", type=int)
    p.add_argument("--slots", type=int, default=23)
    a = p.parse_args()
    if a.odd < 3 or a.odd % 2 == 0:
        p.error("the odd fourth move must be at least three")
    # A fresh invocation gives the C enumerator its own coverage cache and hash table.
    print(json.dumps(classify(a.enumerator, a.verifier, a.odd, a.slots)))
