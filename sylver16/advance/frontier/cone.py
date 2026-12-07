"""Classify all 45 even fifth moves for one fixed odd reply, using one finite root."""
from argparse import ArgumentParser
import ctypes as C
import json
from pathlib import Path
import sys

from verify_strip import BASE,PROJECT
from finite_checks import initial_gaps,child_gaps
sys.path.insert(0,str(PROJECT/'discovery'))
from frontier38 import BYTE16,heights,make_library


def solve(library,t,slots,limit,subcolumns=False):
    if t<3 or t%2==0:raise ValueError('expected a safe odd sixth move')
    h=initial_gaps([m//2 for m in BASE])
    evens=[2*d for d in range(1,h.bit_length()) if h>>d&1]
    largest=evens[-1]
    root=initial_gaps((*BASE,largest,t))
    positions={e:initial_gaps((*BASE,e,t)) for e in evens}
    if any(g&~root for g in positions.values()):raise ValueError('root does not cover every fifth move')
    if root.bit_length()>544:raise ValueError('board exceeds the native height limit')
    maximum=heights(root)
    if max(maximum)>34 or sum(n.bit_length() for n in maximum)>64:
        raise ValueError('board exceeds the native key width')
    lib,storage=make_library(library,maximum,2,slots)
    lib.enumerate_root.argtypes=[C.POINTER(C.c_ubyte),C.c_uint64]
    lib.known_descendant.argtypes=[C.POINTER(C.c_ubyte)]
    lib.enumerated_nodes.restype=lib.enumerated_p.restype=C.c_uint64
    status=lib.enumerate_root(BYTE16(*maximum),limit)
    if status not in (0,1):
        raise RuntimeError(f'unfinished enumeration at {t}: {lib.enumerated_nodes()} visits')
    wins=[]
    for e,g in positions.items():
        v=lib.known_descendant(BYTE16(*heights(g)))
        if v not in (0,1):raise RuntimeError(('unclassified',t,e))
        if v==0:wins.append(e)
    result=dict(odd=t,legal_even_fifths=evens,winning_rows=wins,
                greatest_gap=root.bit_length()-1,genus=root.bit_count(),
                boards=lib.enumerated_nodes(),p_boards=lib.enumerated_p())
    if subcolumns:
        columns=[]
        old_odd_roots={}
        for s in range(3,t+1,2):
            covered=[]
            hits=[]
            for e in evens:
                g=initial_gaps((*BASE,e,s))
                if g&~root:continue
                status=lib.known_descendant(BYTE16(*heights(g)))
                if status not in (0,1):raise RuntimeError(('unclassified',s,e))
                covered.append(e)
                if status==0:hits.append(e)
            columns.append(dict(odd=s,tested=covered,winning=hits))
            if h>>s&1:
                old=initial_gaps((*BASE,s))
                if not old&~root:
                    responses=[]
                    for m in range(2,old.bit_length()):
                        if not old>>m&1:continue
                        ch=child_gaps(old,m)
                        v=lib.known_descendant(BYTE16(*heights(ch)))
                        if v not in (0,1):raise ValueError(('uncovered direct move',s,m))
                        if v==0:responses.append(m)
                    v=lib.known_descendant(BYTE16(*heights(old)))
                    if v!=int(bool(responses)):raise ValueError(('inconsistent fifth move',s))
                    old_odd_roots[s]=responses
        result['subcolumns']=columns
        result['odd_fifth_winning_replies']=old_odd_roots
    return result


if __name__=='__main__':
    p=ArgumentParser(description=__doc__)
    p.add_argument('library',type=Path)
    p.add_argument('odd',type=int)
    p.add_argument('--slots',type=int,default=27,choices=range(14,29))
    p.add_argument('--limit',type=int,default=6_000_000_000)
    p.add_argument('--out',type=Path)
    p.add_argument('--all-subcolumns',action='store_true',help='also read every covered cell in smaller odd columns')
    a=p.parse_args()
    result=solve(a.library,a.odd,a.slots,a.limit,a.all_subcolumns)
    line=json.dumps(result)
    if a.out:a.out.write_text(line+'\n',encoding='utf-8')
    if a.out and a.all_subcolumns:
        result.pop('subcolumns')
        print(json.dumps(result),flush=True)
    else:print(line,flush=True)
