"""Generate kernel proofs of small fourth-move tables from ordinary moves."""
from argparse import ArgumentParser
from pathlib import Path
import json
import sys

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parents[2]))
from finite_checks import initial_gaps,child_gaps
from make_finite_strategy import legal,p_position

def natlist(items):
    return '['+','.join(map(str,items))+']'

def pairs(items):
    return '['+','.join(f'({a},{b})' for a,b in items)+']'

def main(m,output=None):
    title={3:'Three',5:'Five',7:'Seven',9:'Nine'}[m]
    data=json.loads((HERE.parent/f'atlas-{m}.json').read_text())
    base=initial_gaps((16,m))
    bound=base.bit_length()
    rows=[]
    labels=[]
    index={}
    def visit(g):
        if g in index:return index[g]
        p=p_position(g)
        options=[(m,child_gaps(g,m)) for m in legal(g)]
        if not p:
            options=[min((x for x in options if p_position(x[1])),
                         key=lambda x:(x[1] not in index,x[1].bit_count(),x[0]))]
        edges=[(m,visit(child)) for m,child in options]
        index[g]=len(rows)
        rows.append(f'⟨{g},{str(p).lower()},{pairs(edges)}⟩')
        labels.append(f'({g},{str(p).lower()})')
        return index[g]
    cells=[]
    wins=[]
    for r in data['even_classes']:
        mid=child_gaps(base,r) if r else base
        for s in data['odd_classes']:
            g=child_gaps(mid,s) if s else mid
            visit(g)
            p=p_position(g)
            if p:wins.append([r,s])
            cell=f'⟨{r},{s},{mid},{g},{str(p).lower()}⟩'
            cells.append(f'({cell},{index[g]})' if m>=7 else cell)
    if wins!=data['p_cells']:raise ValueError('ordinary minimax and published table disagree')
    lines=['import OrderedAtlas' if m>=7 else 'import AtlasCertificate',f'namespace Sylver.{title}Atlas','open FiniteStrategy AtlasCertificate',
           'set_option maxRecDepth 100000','set_option maxHeartbeats 100000000','',
           f'def base : Nat := {base}',f'def evens : List Nat := {natlist(data["even_classes"])}',
           f'def odds : List Nat := {natlist(data["odd_classes"])}',f'def wins : List (Nat×Nat) := {pairs(wins)}',
           'private def a0 : Array Label := #[]','private theorem h0 : sound a0 := emptySound']
    for start in range(0,len(rows),45):
        k=start//45
        lines.extend([f'private def b{k} : List Row := [',',\n'.join(rows[start:start+45])+']'])
        if m>=7:
            lines.extend([f'private def a{k+1} : Array Label := #['+','.join(labels[:start+45])+']',
                          f'private theorem h{k+1} : sound a{k+1} := by',
                          f'  have e : labels a{k} b{k}=a{k+1} := by decide +kernel',
                          f'  rw [←e]; exact labels_sound h{k} (by decide +kernel)'])
        else:
            lines.extend([f'private def a{k+1} := labels a{k} b{k}',
                          f'private theorem h{k+1} : sound a{k+1} := labels_sound h{k} (by decide +kernel)'])
    if m>=7:
        lines.extend(['private def indexed : List (Cell×Nat) := [',',\n'.join(cells)+']',
                      'private def cells := indexed.map Prod.fst'])
    else:
        lines.extend(['private def cells : List Cell := [',',\n'.join(cells)+']'])
    lines.extend([
                  f'private theorem root : adjoin (Rep [16]) {m} = state base := by',
                  '  rw [←append_coin]',
                  f'  exact root_model (L:={bound-1}) (d:={m}) (by intro c h; simp at h; omega)',
                  '    (by decide) (by decide +kernel) (by decide +kernel)','',
                  f'/-- The P destinations of a legal fourth move {m}, for arbitrary even r and odd s. -/',
                  f'theorem all_{title.lower()} (r s : Nat) (er : r%2=0) (os : s%2=1) (ss : 3≤s) :',
                  f'    PPos (adjoin (adjoin (adjoin (Rep [16]) r) s) {m}) ↔',
                  '      (coord base r,coord base s)∈wins := by',
                  '  have rules : MonoidRules (Rep [16]) := rep_rules (by intro c hc; simp at hc; omega)',
                  '  rw [FourthAtlas.reduced_board rules (Int.natCast_nonneg r) (by decide),root,',
                  '    coord_index base r,coord_index base s]',
                  '  apply lookup_iff (evens:=evens) (odds:=odds) (cells:=cells)',
                  f'  · exact coord_mem (b:={bound}) (allow:=fun x => decide (x%2=0)) (by decide +kernel)',
                  '      (by decide) (by simp [er]) (by decide +kernel)',
                  f'  · exact coord_mem (b:={bound}) (allow:=fun x => decide (3≤x ∧ x%2=1)) (by decide +kernel)',
                  '      (by decide) (by simp [ss,os]) (by decide +kernel)',
                  '  · apply complete_by_grid <;> decide +kernel' if m>=7 else '  · decide +kernel',
                  f'  · exact checked_by_index (a:=a{k+1}) (rows:=indexed) (by decide +kernel)' if m>=7 else
                  f'  · exact (by decide +kernel : cells.all (cellOK a{k+1} base)=true)',
                  f'  · exact h{k+1}',f'end Sylver.{title}Atlas',''])
    (output or HERE/f'Atlas{title}.lean').write_text('\n'.join(lines),encoding='utf-8')
    print(len(rows),'strategy rows;',len(cells),'cells;',len(wins),'P cells')

if __name__=='__main__':
    parser=ArgumentParser(description=__doc__)
    parser.add_argument('fourth',type=int,choices=(3,5,7,9))
    parser.add_argument('--output',type=Path)
    args=parser.parse_args()
    main(args.fourth,args.output)
