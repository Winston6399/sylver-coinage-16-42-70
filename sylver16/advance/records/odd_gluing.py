"""Independently enumerate numerical semigroups and ordinary coin positions."""
from functools import cache
from math import gcd
import json


def reachable(coins, bound):
    seen = bytearray(bound + 1)
    seen[0] = 1
    for n in range(1, bound + 1):
        seen[n] = any(n >= c and seen[n - c] for c in coins)
    return seen


def pseudo_bases(max_f):
    # The conductor fills the tail. Reflection picks one representative of
    # each pair except the required middle gap. Test closure independently.
    for a in range(1, max_f // 2 + 1):
        for mask in range(1 << (a - 1)):
            small = {0}
            for u in range(1, a):
                small.add(u if mask >> (u-1) & 1 else 2*a-u)
            if any(x+y <= 2*a and x+y not in small for x in small for y in small):
                continue
            # The conductor interval [c,2c) generates the entire filled tail.
            yield a, sorted(small - {0}) + list(range(2*a+1, 4*a+2))


def all_gluings():
    cases = bases = options = 0
    for a, gens in pseudo_bases(20):
        bases += 1
        for q in range(2, 26):
            if q not in gens and q <= 2*a:
                continue
            for d in range(2, 8):
                if gcd(q,d) != 1:
                    continue
                t = (d-1)*q+2*d*a
                # Derive board membership solely from the named generators.
                coins = [d*v for v in gens] + [q]
                board = reachable(coins, t+min(coins))
                assert not board[t] and all(board[t+1:])
                nonrestoring = []
                for n in range(2, t):
                    if board[n]:
                        continue
                    options += 1
                    if not any(board[v] for v in range(t-n,-1,-n)):
                        nonrestoring.append(n)
                expected = [i*q+d*a for i in range((d-1)//2+1,d)]
                assert nonrestoring == expected
                for j, n in enumerate(expected):
                    changed = reachable(coins+[n],t)
                    assert [v for v in range(t+1) if changed[v] != board[v]] == expected[j:]
                cases += 1
    return dict(bases=bases, gluings=cases, safe_moves_checked=options)


@cache
def winning(gaps):
    legal = gaps & ~2
    while legal:
        bit = legal & -legal
        n = bit.bit_length()-1
        if not winning(child(gaps,n)):
            return True
        legal ^= bit
    return False


def child(gaps,n):
    # Every old nongap plus k*n becomes a nongap.
    new = gaps
    for k in range(n,gaps.bit_length(),n):
        new &= (gaps << k) | ((1 << k)-1)
    return new


def game_sample():
    rows = []
    for q in range(5,26,2):
        t = 3*q+24
        seen = reachable([16,20,28,q],t)
        root = sum(1 << n for n,s in enumerate(seen) if not s)
        e = child(root,t)
        tests = [2*q+12,3*q+12]
        outcomes = [winning(child(e,n)) for n in tests]
        winners = [n for n in range(2,t) if e>>n&1 and not winning(child(e,n))]
        w = winning(root)
        assert not all(outcomes) or w
        assert w or (len(winners)==1 and winners[0] in tests)
        rows.append(dict(q=q, root='N' if w else 'P', tests=tests,
                         labels=['N' if b else 'P' for b in outcomes], e_winners=winners))
    return rows


if __name__ == '__main__':
    out = dict(structural=all_gluings(),game=game_sample())
    print(json.dumps(out,indent=2))
