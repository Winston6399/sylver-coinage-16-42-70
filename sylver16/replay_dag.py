"""Check a finite P-strategy file in the <QB> gzip format, with Python alone."""
import argparse
import gzip
import struct
from pathlib import Path
from math import gcd

from finite_checks import initial_gaps

RECORD = struct.Struct("<QB")
MASKS = [sum(1 << j for j in range(i, 240, 16)) for i in range(16)]


def adjoin(gaps, n):
    members = ~gaps
    shift = n
    while shift < gaps.bit_length():
        members |= members << shift
        shift *= 2
    return ~members


def position_key(gaps):
    # Each class is a prefix of gaps, since 16 is already represented.
    return sum((gaps & mask).bit_count() << (4*i) for i, mask in enumerate(MASKS))


def verify(path, coins):
    if 16 not in coins or gcd(*coins) != 1 or min(coins) < 2:
        raise ValueError("a finite position containing 16 is required")
    for index, n in enumerate(coins):
        reachable = bytearray(n + 1)
        reachable[0] = 1
        for m in coins[:index]:
            for i in range(m, n + 1):
                reachable[i] |= reachable[i-m]
        if reachable[n]:
            raise ValueError(f"illegal move {n}")
    root = initial_gaps(coins)
    if root.bit_length() > 240:
        raise ValueError("the certificate format requires F <= 239")
    data = gzip.decompress(path.read_bytes())
    replies = dict(RECORD.iter_unpack(data))
    if len(data) != RECORD.size * len(replies):
        raise ValueError("duplicate certificate keys")
    del data
    visited = {}
    checked_replies = 0

    def prove(gaps, expected_p):
        nonlocal checked_replies
        if gaps in visited:
            if visited[gaps] != expected_p:
                raise ValueError("conflicting required outcomes")
            return
        visited[gaps] = expected_p
        # When exactly one of 2 and 3 is missing, naming it wins.
        if (gaps & 12) != 12:
            actual_p = (gaps & 12) == 0
        elif 2*gaps.bit_count() == gaps.bit_length():
            actual_p = False  # symmetric, F > 1
        elif expected_p:
            safe = gaps & ~2
            while safe:
                bit = safe & -safe
                prove(adjoin(gaps, bit.bit_length()-1), False)
                safe -= bit
            return
        else:
            move = replies[position_key(gaps)]
            if move < 2 or not ((gaps >> move) & 1):
                raise ValueError(f"illegal certified move {move}")
            checked_replies += 1
            prove(adjoin(gaps, move), True)
            return
        if actual_p != expected_p:
            raise ValueError("incorrect terminal or symmetric label")

    prove(root, True)
    if checked_replies != len(replies):
        raise ValueError("unreachable strategy records")
    return len(visited), checked_replies


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("certificate", type=Path)
    p.add_argument("moves", type=int, nargs="+")
    args = p.parse_args()
    nodes, replies = verify(args.certificate, args.moves)
    print(f"P {args.moves}: {nodes} distinct nodes, {replies} explicit winning replies")
