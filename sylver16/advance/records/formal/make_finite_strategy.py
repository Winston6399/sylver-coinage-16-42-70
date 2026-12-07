"""Generate kernel-checkable P strategy rows for the two odd wins at 16,40,18."""

from functools import cache
from pathlib import Path
import argparse
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1]))
from small_thirds import after, gaps


def legal(mask):
    return [m for m in range(2,mask.bit_length()) if mask >> m & 1]


@cache
def p_position(mask):
    return all(not p_position(after(mask,m)) for m in legal(mask))


def rows_for(root):
    rows = []
    indices = {}

    def visit(mask):
        if mask in indices:
            return indices[mask]
        options = [(m,after(mask,m)) for m in legal(mask)]
        if not p_position(mask):
            winner = min((v for v in options if p_position(v[1])),
                         key=lambda v: (v[1] not in indices, v[1].bit_count(), v[0]))
            options = [winner]
        edges = [(move,visit(child)) for move,child in options]
        indices[mask] = len(rows)
        rows.append((mask,p_position(mask),edges))
        return len(rows)-1

    visit(root)
    return rows


def individual_proofs(rows):
    """Compile small modules independently so the kernel can reclaim its workspace."""
    previous='FiniteStrategy'
    for start in range(0,len(rows),128):
        module=f'ThirteenBlock{start//128:02d}'
        lines=[f'import {previous}','','namespace Sylver.FiniteStrategy.ThirteenCert','']
        for j in range(start,min(start+128,len(rows))):
            lines.extend(one_row(rows,j))
        lines.extend(['end Sylver.FiniteStrategy.ThirteenCert',''])
        (HERE/f'{module}.lean').write_text('\n'.join(lines),encoding='utf-8')
        previous=module
    return previous


def one_row(rows,j):
    mask,isp,edges=rows[j]
    value=str(isp).lower()
    moves=','.join(f'({m},{k})' for k,(m,_) in enumerate(edges))
    evidence='emptySound'
    for _,child in edges:
        cm,cp,_=rows[child]
        evidence=f'pushSound (k:=({cm},{str(cp).lower()})) ({evidence}) step{child}'
    return [f'theorem step{j} : meaning ({mask},{value}) :=',
            f'  row_sound (r:=⟨{mask},{value},[{moves}]⟩)',
            f'    ({evidence}) (by decide +kernel)','']


def write(last):
    coins = [16,40,18,last]
    root = gaps(coins)
    assert p_position(root)
    rows = rows_for(root)
    letters = {5:'Five',13:'Thirteen'}[last]
    lines = ['import FiniteStrategy', '', 'namespace Sylver.FiniteStrategy', '',
             'set_option maxRecDepth 40000','set_option maxHeartbeats 10000000','']
    names = []
    separate = len(rows)>250
    for start in ([] if separate else range(0,len(rows),100)):
        name = f'part{letters}{start//100}'
        names.append(name)
        lines.append(f'private def {name} : List Row := [')
        for mask,p,edges in rows[start:start+100]:
            moves = ','.join(f'({m},{i})' for m,i in edges)
            lines.append(f'  ⟨{mask},{str(p).lower()},[{moves}]⟩,')
        lines[-1] = lines[-1][:-1]+']'
        lines.append('')
    table = ' ++ '.join(names)
    if separate:
        lines[0]='import '+individual_proofs(rows)
    else:
        lines.append(f'private def witness{letters} : List Row := '+table)
    lines.extend(['',f'theorem wins{letters} : PPos (Rep [16,40,18,{last}]) := by',
                  f'  rw [root_model (g:={root}) (L:={root.bit_length()-1}) (d:={last})',
                  '    (by intro c h; simp at h; omega) (by decide)',
                  '    (by decide +kernel) (by decide +kernel)]',
                  f'  exact ThirteenCert.step{len(rows)-1}' if separate else f'  exact cold_P (rows:=witness{letters}) (by decide +kernel)',
                  '', 'end Sylver.FiniteStrategy', ''])
    (HERE/f'Win{letters}.lean').write_text('\n'.join(lines),encoding='utf-8')
    print(last,len(rows),'rows',sum(len(v[2]) for v in rows),'edges')


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('last',type=int,choices=(5,13))
    write(parser.parse_args().last)
