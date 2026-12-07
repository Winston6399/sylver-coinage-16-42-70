"""Inductively validate a P-only hint archive for a four-move position.

Linux: clang -O3 -std=c11 -mssse3 -fPIC -shared verify_cold.c -o verify_cold.so
Windows (Clang and LLD, x86-64):
  clang -O3 -std=c11 -mssse3 -fno-stack-protector -c verify_cold.c -o verify_cold.obj
  lld-link /dll /noentry /out:verify_cold.dll verify_cold.obj
Run: python verify_cold.py LIBRARY HINTS RESPONSES [--moves 16 40 62 61]
Default position: 16,40,116,35. Optional --export writes a smaller archive.
Run the built-in small positive and negative controls with LIBRARY --self-test.
"""
import argparse
import csv
import ctypes as ct
from functools import cache
import gzip
from pathlib import Path
import struct

from finite_checks import initial_gaps, child_gaps

U = ct.c_uint64
RECORD = struct.Struct("<Q")
MASKS = [sum(1 << n for n in range(r, 240, 16)) for r in range(16)]
DEFAULT_MOVES = (16, 40, 116, 35)


def key(gaps):
    if gaps.bit_length() > 240 or gaps & MASKS[0]:
        raise ValueError("packing requires F <= 239 and a monoid containing 16")
    return sum((gaps & mask).bit_count() << (8*(r % 8) + 4*(r // 8))
               for r, mask in enumerate(MASKS))


def moves(g):
    remain = g & ~2
    while remain:
        bit = remain & -remain
        yield bit.bit_length() - 1
        remain ^= bit


def ender(g):
    f = g.bit_length() - 1
    return f > 1 and all((child_gaps(g, n) >> f) & 1 == 0
                         for n in moves(g) if n != f)


class Checker:
    def __init__(self, library, data, cache_bits):
        if len(data) % 8:
            raise ValueError("incomplete 64-bit hint")
        count = len(data)//8
        slots = 1 << max(2, (2*count).bit_length())
        self.p_table = (U * slots)()
        self.n_cache = (U * (1 << cache_bits))()
        self.lib = ct.CDLL(str(library.resolve()))
        self.lib.initialize.argtypes = [ct.POINTER(U), U, ct.POINTER(U), U]
        self.lib.initialize.restype = None
        self.lib.initialize(self.p_table, slots, self.n_cache, len(self.n_cache))
        self.lib.load_hints.argtypes = [ct.c_char_p, U]
        if self.lib.load_hints(data, len(data)) != 1:
            raise ValueError("bad hint archive")
        self.lib.check_root.argtypes = [U]
        self.lib.transition.argtypes = [U, ct.c_int]
        self.lib.transition.restype = U
        self.lib.statistic.argtypes = [ct.c_int]
        self.lib.statistic.restype = U

    def p(self, gaps):
        return self.lib.check_root(key(gaps)) == 1


def checked_root(sequence):
    if len(sequence) != 4 or sequence[0] != 16 or min(sequence) < 2:
        raise ValueError("four safe moves starting with 16 are required")
    for i, move in enumerate(sequence):
        reachable = bytearray(move + 1)
        reachable[0] = 1
        for coin in sequence[:i]:
            for value in range(coin, move + 1):
                reachable[value] |= reachable[value - coin]
        if reachable[move]:
            raise ValueError(f"illegal move {move} in {sequence}")
    gaps = initial_gaps(sequence)
    key(gaps)  # Validate the gap-column encoding before loading any hints.
    return gaps


def self_test(lib, sequence=DEFAULT_MOVES):
    root = initial_gaps((16, 7, 12))
    seen = set()

    @cache
    def npos(g):
        seen.add(g)
        kids = [npos(child_gaps(g, x)) for x in moves(g)]
        return any(not n for n in kids)

    npos(root)
    hints = b"".join(RECORD.pack(key(g)) for g in seen if not npos(g))
    checker = Checker(lib, hints, 10)
    for g in seen:
        if checker.p(g) == npos(g):
            raise ValueError("wrong small-state outcome")
        for x in moves(g):
            if checker.lib.transition(key(g), x) != key(child_gaps(g, x)):
                raise ValueError("Apéry transition mismatch")
    # False P claims for every N node must never produce false success.
    corrupt = b"".join(RECORD.pack(key(g)) for g in seen)
    checker = Checker(lib, corrupt, 10)
    for g in seen:
        if checker.p(g) == npos(g):
            raise ValueError("spurious positive from corrupt P data")
    frontier = checked_root(sequence)
    tested = 0
    for x in moves(frontier):
        g = child_gaps(frontier, x)
        for y in moves(g):
            if checker.lib.transition(key(g), y) != key(child_gaps(g, y)):
                raise ValueError("frontier transition mismatch")
            tested += 1
    print(f"Positive and adversarial tests passed on {len(seen)} states; "
          f"{tested} two-move frontier transitions matched.", flush=True)


def verify(library, archive, responses, export, cache_bits, sequence=DEFAULT_MOVES):
    root = checked_root(sequence)
    data = archive.read_bytes()
    if data[:2] == b"\x1f\x8b":
        data = gzip.decompress(data)
    checker = Checker(library, data, cache_bits)
    del data
    seen = set()
    unique = set()
    with responses.open(encoding="utf-8-sig", newline="") as f:
        for row in csv.DictReader(f):
            fifth, sixth = int(row["fifth"]), row["witness"]
            if fifth < 2 or fifth >= root.bit_length() or not (root >> fifth) & 1 or fifth in seen:
                raise ValueError(f"illegal or duplicated fifth move {fifth}")
            seen.add(fifth)
            child = child_gaps(root, fifth)
            if sixth == "ender":
                if not ender(child):
                    raise ValueError(f"unjustified ender at {fifth}")
            else:
                reply = int(sixth)
                if reply < 2 or reply >= child.bit_length() or not (child >> reply) & 1:
                    raise ValueError(f"illegal reply {fifth},{reply}")
                target = child_gaps(child, reply)
                if target in unique:
                    continue
                if not checker.p(target):
                    print(f"failed N hint key {checker.lib.statistic(3):016x}", flush=True)
                    raise ValueError(f"unverified P endpoint {fifth},{reply}")
                unique.add(target)
                print(f"proved {fifth},{reply}; distinct endpoints {len(unique)}", flush=True)
    if seen != set(moves(root)):
        raise ValueError("incomplete fifth-move coverage")
    p_count, n_calls = (checker.lib.statistic(i) for i in range(2))
    position = ",".join(map(str, sequence))
    print(f"P {position}; safe options {len(seen)}, distinct finite P endpoints {len(unique)}, "
          f"certified P hints {p_count}, nontrivial N checks {n_calls}.", flush=True)
    if export:
        with export.open("wb") as raw, gzip.GzipFile(filename="",fileobj=raw,mode="wb",mtime=0) as out:
            for slot in checker.p_table:
                if slot & 15 == 1:
                    out.write(RECORD.pack(slot & ~15))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("library", type=Path)
    parser.add_argument("hints", nargs="?", type=Path)
    parser.add_argument("responses", nargs="?", type=Path)
    parser.add_argument("--self-test", action="store_true")
    parser.add_argument("--moves", nargs=4, type=int, default=DEFAULT_MOVES,
                        metavar=("M1", "M2", "M3", "M4"))
    parser.add_argument("--export", type=Path)
    parser.add_argument("--cache-bits", type=int, choices=range(10,27), default=24)
    args = parser.parse_args()
    if args.self_test:
        self_test(args.library, args.moves)
    else:
        if not args.hints or not args.responses:
            parser.error("provide both a hint archive and the response table")
        verify(args.library, args.hints, args.responses, args.export, args.cache_bits, args.moves)
