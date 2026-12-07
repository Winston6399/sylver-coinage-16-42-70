"""Independent replay of the fourth-move boundary at 56. Python 3.10+."""
from functools import lru_cache
from pathlib import Path
import csv
import sys


def gaps_of(coins):
    reached = [True]
    run = 1
    gaps = 0
    while run < min(coins):
        n = len(reached)
        present = any(c <= n and reached[n - c] for c in coins)
        reached.append(present)
        if present:
            run += 1
        else:
            gaps |= 1 << n
            run = 0
    return gaps


def add_coin(gaps, x):
    # A closed gap has the form k*x + an old member, k positive.
    result = gaps
    for shift in range(x, gaps.bit_length(), x):
        result &= ~((~gaps) << shift)
    return result


def moves(gaps):
    bits = gaps & ~2
    while bits:
        bit = bits & -bits
        yield bit.bit_length() - 1
        bits -= bit


@lru_cache(maxsize=750_000)
def is_n(gaps):
    # With just one of 2 and 3 missing, naming it forces the opponent to 1.
    if (gaps & 12) != 12:
        return bool(gaps & 12)
    if 2 * gaps.bit_count() == gaps.bit_length():
        return True
    return any(not is_n(add_coin(gaps, x)) for x in moves(gaps))


def candidates(u, q):
    return {s for s in range(3, q + 2*u, 2)
            if abs(s-q) % 4 == 2 and abs(s-q)//2 < min(u, q, s)}


def verify_boundary():
    sys.path.append(str(Path(__file__).resolve().parents[1]))
    from replay_dag import verify
    with Path(__file__).with_name("boundary.csv").open() as stream:
        rows = list(csv.DictReader(stream))
    indexed = {(int(row["q"]), int(row["s"])): int(row["reply"]) for row in rows}
    expected = {(q, s) for q in range(1, 14, 2) for s in candidates(7, q)}
    if set(indexed) != expected or len(rows) != len(expected):
        raise ValueError("candidate coverage mismatch")
    for (q, s), reply in indexed.items():
        gaps = gaps_of((16, 56, 4*q, s))
        coins = (16, 56, 4*q, s)
        if reply:
            if reply not in moves(gaps):
                raise ValueError((q, s, reply, "illegal"))
            gaps = add_coin(gaps, reply)
            coins += (reply,)
        certificate = Path(__file__).with_name("p-"+"-".join(map(str,coins))+".gz")
        if certificate.exists():
            verify(certificate, coins)
        elif is_n(gaps):
            raise ValueError((q, s, reply, "proposed P position failed"))
        print("checked", q, s, reply, flush=True)
    print("P fourth moves:", [k for k, v in indexed.items() if not v])
    for move,reply in ((44,33),(52,21),(70,21)):
        root = (16,40,68,86,move,reply)
        path = Path(__file__).with_name(f"p-16-40-68-86-{move}-{reply}.gz")
        print("frontier",move,reply,verify(path,root), flush=True)


def verify_formula():
    n = 0
    for u in range(1, 24, 2):
        for q in range(1, 40, 2):
            for s in range(3, 62, 2):
                x = min(q, s)
                k = abs(q-s)//2
                a = min(u, x)
                b = min(a, k) if k % 2 else a
                h = gaps_of((4, 2*u, q, s))
                f = max(2*a-4, x+2*b-4)
                if h.bit_length()-1 != f or 2*h.bit_count() != a+x+b-3:
                    raise ValueError(("H", u, q, s))
                t = gaps_of((16, 8*u, 4*q, s))
                # Directly test whether every nonmaximal safe move closes F.
                F = t.bit_length()-1
                ender = all(not (add_coin(t, z) >> F & 1) for z in moves(t) if z != F)
                if ender == (s in candidates(u, q)) or F != 4*f + 3*s:
                    raise ValueError(("T", u, q, s))
                n += 1
    print(n, "parameter triples checked")


if __name__ == "__main__":
    if sys.argv[1:] == ["--formula"]:
        verify_formula()
    else:
        verify_boundary()
