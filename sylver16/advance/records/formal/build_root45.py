"""Generate the ordinary-game Lean certificate for 45 followed by 11 at the main root."""
from functools import cache
from pathlib import Path
import re
import sys

PROJECT = Path(__file__).resolve().parents[3]
sys.path.insert(0,str(PROJECT))
from finite_checks import initial_gaps, child_gaps

LEAN = PROJECT/"advance"/"lean"
FORMAL = Path(__file__).resolve().parent
OUT = LEAN/"Root45Certificate.lean"


def generate():
    known = {}
    for path in sorted([*LEAN.glob("*.lean"), *FORMAL.glob("*.lean")]):
        if path == OUT:
            continue
        source = path.read_text(encoding="utf8")
        ns = re.search(r"^namespace ([\w.]+)",source,re.M)
        if not ns:
            continue
        for name,g,label in re.findall(r"theorem (\w+) : meaning \((\d+),(true|false)\)",source):
            known[int(g)] = (label=="true", f"{ns[1]}.{name}", path.stem)

    @cache
    def solve(g):
        if g in known:
            return known[g][0],0,[]
        losses, wins = [], []
        for m in range(2,g.bit_length()):
            if not g >> m & 1:
                continue
            child = child_gaps(g,m)
            is_p,cost,_ = solve(child)
            (wins if is_p else losses).append((cost,child,m))
            if is_p and cost==0:
                break
        if wins:
            cost,c,m = min(wins)
            return False,1+cost,[(m,c)]
        return True,1+sum(v for v,_,_ in losses),[(m,c) for _,c,m in losses]

    modules = {"Root54Targets"}
    declarations = []
    names = {}
    def certify(g):
        if g in known:
            modules.add(known[g][2])
            return known[g][1]
        if g in names:
            return names[g]
        is_p,_,edges = solve(g)
        proof = "emptySound"
        moves = []
        for i,(m,c) in enumerate(edges):
            reference = certify(c)
            child_label = str(not is_p).lower()
            proof = f"pushSound (k:=({c},{child_label})) ({proof}) {reference}"
            moves.append(f"({m},{i})")
        name = f"node{len(names)}"
        names[g] = name
        entry = f"{g},{str(is_p).lower()}"
        declarations.append(f"private theorem {name} : meaning ({entry}) :=\n"
                            f"  row_sound (r:=⟨{entry},[{','.join(moves)}]⟩)\n"
                            f"    ({proof}) (by decide +kernel)\n")
        return name

    g = initial_gaps((16,40,68,86,45,11))
    if not solve(g)[0]:
        raise ValueError("45,11 did not lead to P")
    proof = certify(g)
    header = "\n".join(f"import {m}" for m in sorted(modules))
    body = "\n".join(declarations)
    OUT.write_text(f"""{header}

namespace Sylver.Root45Certificate
open LastEven FiniteStrategy
set_option maxRecDepth 10000
set_option maxHeartbeats 10000000

{body}
theorem outcome : PPos (adjoin (adjoin root 45) 11) := by
  rw [←append_coin,←append_coin]
  change PPos (Rep [16,40,68,86,45,11])
  rw [root_model (g:={g}) (L:={g.bit_length()-1}) (d:=16)
    (by intro c h; simp at h; omega) (by decide) (by decide +kernel) (by decide +kernel)]
  exact {proof}

def required := Root54Targets.required.filter (fun r => r != (45,11))
theorem count : required.length=53 := by decide +kernel

theorem from_53_targets (given : NamedP required) : PPos root := by
  apply Root54Targets.from_54_targets
  intro r hr
  by_cases eq : r=(45,11)
  · subst r; exact outcome
  · apply given r
    exact List.mem_filter.mpr ⟨hr,by simp [eq]⟩

end Sylver.Root45Certificate
#print axioms Sylver.Root45Certificate.outcome
#print axioms Sylver.Root45Certificate.from_53_targets
""",encoding="utf8")
    print(len(names),"new checked game positions")


if __name__=="__main__":
    generate()
