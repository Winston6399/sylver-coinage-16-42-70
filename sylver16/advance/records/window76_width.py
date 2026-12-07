"""Certify a ten-element antichain in the fifth-move menu for every odd q >= 43."""
from itertools import permutations
from window76 import apery, member


# Move (a,b) means a*q+b. The fixed generator 100 is part of the optional base.
WITNESSES = ((1,4),(1,12),(1,22),(0,100),(1,30),(1,42),(1,50),
             (2,-8),(2,28),(2,52))
BASE = (16,40,76)


def can_represent(target, extra=None, first=43):
    """Decide whether an odd q >= first realizes target in <BASE,2q,extra>."""
    coins = BASE if extra != (0,100) else (*BASE,100)
    residues = apery(coins)
    # y <= 2q+52 < 4q, and every moving extra x is >= q.
    # Thus 2q can occur at most once and a moving x at most three times.
    moving = extra is not None and extra[0] != 0
    x = extra if moving else (0,0)
    for j in range(2):
        for k in range(4 if moving else 1):
            slope = target[0]-2*j-k*x[0]
            offset = target[1]-k*x[1]
            for q in range(first,first+16,2):
                z = slope*q+offset
                minimum = residues[z%16]
                if minimum is not None and (slope>0 or z>=minimum):
                    return True
    return False


def verify():
    assert len(set(WITNESSES))==10
    for y in WITNESSES:
        assert not can_represent(y), ("illegal candidate",y)
    for x,y in permutations(WITNESSES,2):
        assert not can_represent(y,x), ("comparable candidates",x,y)
    for q in range(43,256,2):
        moves=[a*q+b for a,b in WITNESSES]
        assert len(set(moves))==10
        board=(*BASE,2*q)
        for m in moves:
            assert not member(board,m)
        for x,y in permutations(moves,2):
            assert not member((*board,x),y)
    return dict(first_odd=43,forms=WITNESSES,ordered_noncontainments=90,
                direct_odd_parameters=len(range(43,256,2)))


if __name__=="__main__":
    import json
    print(json.dumps(verify()))
