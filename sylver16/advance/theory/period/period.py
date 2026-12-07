"""Exact eventual-period search for long gcd-two positions 2H. Standard library."""
from argparse import ArgumentParser
from functools import lru_cache
from pathlib import Path
import json


def bits(g):
    while g:
        v = g & -g
        yield v.bit_length()-1
        g ^= v


def close(g, n):
    """Remove gap indices a+kn for every old non-gap a and k>=0."""
    shift = n
    while shift < g.bit_length():
        g &= (g << shift) | ((1 << shift)-1)
        shift *= 2
    return g


def extend(start, children):
    found = {start}
    todo = [start]
    while todo:
        for y in children(todo.pop()):
            if y not in found:
                found.add(y)
                todo.append(y)
    return sorted(found, key=lambda h: (h.bit_count(),h))


@lru_cache(None)
def finite_p(g):
    if (g & 12) != 12:
        return (g & 12)==0
    if 2*g.bit_count()==g.bit_length():
        return False
    return not any(finite_p(close(g,z)) for z in bits(g & ~2))


@lru_cache(None)
def doubles(g):
    return sum(1<<(2*n) for n in bits(g))


def position(h, i, t):
    return doubles(h) | (doubles(i)<<t) | (((1<<(t-1))-1)//3*2)


def first_odd(h, t):
    ht = close(h,t)
    return position(ht,ht,t)


def analyze(root, steps=100000, direct_limit=0):
    R = root.bit_length()-1
    assert R>0
    halves=extend(root,lambda h: (close(h,k) for k in bits(h)))
    ids={h:j for j,h in enumerate(halves)}
    states=[];blocks=[]
    for h in halves:
        start=len(states)
        ideals=extend(h,lambda i:(i & ~((~h)<<d) for d in bits(i)))
        states.extend((h,i) for i in ideals)
        blocks.append((start,len(states)))
    ix={e:j for j,e in enumerate(states)}
    root_indexes=[ix[h,h] for h in halves]
    row_roots=tuple(1<<i for i in root_indexes)
    edges=[]
    for j,(h,i) in enumerate(states):
        same=set(ix[close(h,d),close(i,d)] for d in bits(h))
        same.update(ix[h,i & ~((~h)<<d)] for d in bits(i))
        assert all(k<j for k in same)
        earlier=[1<<ix[h,h & ~((~i)<<d)] for d in range(1,R+1)]
        edges.append((sum(1<<k for k in same),earlier))
    t0=3*R+3
    if t0%2==0:t0+=1
    prefix=[];hit={}
    for t in range(3,t0-2*R,2):
        for h in halves:
            if finite_p(first_odd(h,t)):hit.setdefault(h,t)
    for t in range(t0-2*R,t0,2):
        p=0
        for j,(h,i) in enumerate(states):
            assert t>R
            if finite_p(position(h,i,t)):p |= 1<<j
        prefix.append(p)
    hist=list(reversed(prefix))
    seen={}
    for step in range(steps):
        t=t0+2*step
        key=(tuple(hist),frozenset(hit))
        if key in seen:
            return dict(status='period',start=seen[key],end=t,period=(t-seen[key])//2,
                        states=len(states),halves=len(halves),odd_wins=sorted(winners))
        seen[key]=t
        if step==0:
            winners={z for z in range(3,t0,2) if finite_p(first_odd(root,z))}
            if winners:
                return dict(status='win',move=min(winners),states=len(states),halves=len(halves))
        p=0
        for a,h in enumerate(halves):
            if h in hit: continue
            lo,hi=blocks[a]
            for j in range(lo,hi):
                local,past=edges[j]
                if not local&p and not any(v&row for v,row in zip(past,hist)):
                    p |= 1<<j
        if direct_limit and t<=direct_limit:
            assert all(bool(p>>j&1)==finite_p(position(h,i,t)) for j,(h,i) in enumerate(states))
        if p&row_roots[ids[root]]:
            return dict(status='win',move=t,states=len(states),halves=len(halves))
        leaving=hist[-1]
        for a,h in enumerate(halves):
            if leaving&row_roots[a]:hit.setdefault(h,t-2*R)
        hist=[p]+hist[:-1]
    return dict(status='unknown',last=t,states=len(states),halves=len(halves))


if __name__=='__main__':
    parser=ArgumentParser()
    parser.add_argument('mask',type=int)
    parser.add_argument('--steps',type=int,default=100000)
    parser.add_argument('--direct-limit',type=int,default=0)
    a=parser.parse_args()
    print(analyze(a.mask,a.steps,a.direct_limit),flush=True)
