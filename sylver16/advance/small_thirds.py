"""All odd fourth-move wins for 16,8u,2q with q<=9, all positive odd u.

Python 3.10+. Uses direct membership and exact minimax, no outcome database.
"""
from functools import cache


def gaps(coins):
    members = [True]
    run = 1
    mask = 0
    while run < min(coins):
        n = len(members)
        ok = any(c<=n and members[n-c] for c in coins)
        members.append(ok)
        run = run+1 if ok else 0
        if not ok:
            mask |= 1<<n
    return mask


def after(g, n):
    members = ~g
    for multiple in range(n,g.bit_length(),n):
        g &= ~(members << multiple)
    return g


@cache
def is_p(g):
    options = g & ~2
    while options:
        bit = options & -options
        if is_p(after(g, bit.bit_length()-1)):
            return False
        options -= bit
    return True


def run():
    for q in range(1,10,2):
        for u in range(1,q+1,2):
            half = gaps([8,4*u,q])
            wins = []
            # For s>F(half), gluing preserves the symmetric half.
            # For q=1 (the move 2), naming 3 makes the terminal position.
            for s in range(3,max(4,half.bit_length()),2):
                normalized = gaps([8,4*u,q,s])
                if normalized.bit_length()==2*normalized.bit_count() and q!=1:
                    continue
                if is_p(gaps([16,8*u,2*q,s])):
                    wins.append(s)
            print(q, u, ','.join(map(str,wins)) or '-', flush=True)

if __name__=="__main__":
    run()
