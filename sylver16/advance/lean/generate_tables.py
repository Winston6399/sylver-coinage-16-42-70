"""Emit the four explicit Apéry tables and their Lean proofs."""
from pathlib import Path

# Rows are indexed by the residue in units of x. Each word is a sum
# of the three represented weights x, a, b. Bars denote the minimum.
tables = {
    1: ["0", "x", "xx", "xxx", "a", "ax", "axx", "axxx"],
    3: ["0", "x", "xx", "b", "a|bx", "ax|bxx", "axx|bb", "ab|bbx"],
    5: ["0", "x", "xx", "xxx", "a", "b", "bx", "bxx"],
    7: ["0", "x", "xx", "xxx|ab", "a", "ax|bbb", "axx|bb", "b"],
}
top = {1:"x",3:"3*x",5:"a+x",7:"a+3*x"}
def weight(word):
    if "|" in word:
        l,r = word.split("|")
        return f"(min {weight(l)} {weight(r)})"
    return "("+"+".join(word)+")"
def proof(word):
    if "|" in word:
        l,r=word.split("|")
        return f"(least {proof(l)} {proof(r)})"
    if len(word)==1:
        return {"0":"goodZero","x":"D.hx","a":"D.ha","b":"D.hb"}[word]
    return f"(plus D.odd {proof(word[:-1])} {proof(word[-1])})"

def enum(name):
    return f"rcases eight_cases (i:={name}) (by omega) (by omega) with h|h|h|h|h|h|h|h <;> subst {name}"

lines=["import Costs","namespace Sylver.Advance","set_option maxHeartbeats 1000000"]
for t, words in tables.items():
    W=f"weights{t}"
    bname="_b" if t==1 else "b"
    lines.append(f"def {W} (x a {bname} : Int) : Int → Int")
    lines.extend(f"  | {i if i<7 else '_'} => {weight(w)}" for i,w in enumerate(words))
    params=f"{{C : List Int}} {{x a b : Int}} (D : Costs C x a b {t}) (cap : b≤{top[t]})"
    lines.extend([f"theorem model{t} {params} : Model C x ({W} x a b) := by",
        "  have goodZero : Good C x 0 0 := ⟨.zero,by simp [idx]⟩",
        "  apply assemble D _ rfl","  · intro i ip ib",f"    {enum('i')}"])
    lines.extend(f"    · exact {proof(w)}" for w in words)
    lines.extend(["  · intro i ip ib","    obtain ⟨xp,ap,ax,xb⟩ := D.positive",
        f"    {enum('i')} <;> simp [{W}] <;> omega"])
    special=" ∨ (a=4*x ∧ 3*b=5*x)" if t==7 else ""
    lines.extend([f"theorem classification{t} {params} : Sym C ↔ b={top[t]}{special} := by",
        f"  rw [model_sym (model{t} D cap) D.odd D.eight D.nonneg]",
        "  obtain ⟨xp,ap,ax,xb⟩ := D.positive","  constructor","  · rintro ⟨j,jp,jb,jo,h⟩"])
    lines.extend(f"    have p{i} := h {i} (by decide) (by decide)" for i in range(1,8))
    lines.extend(["    have js : j=1 ∨ j=3 ∨ j=5 ∨ j=7 := by omega",
        "    rcases js with h|h|h|h <;> subst j <;>",
        f"      simp [{W}] at p1 p2 p3 p4 p5 p6 p7 <;> omega",
        "  · intro eq"])
    if t==7:lines.append("    rcases eq with eq|⟨eq,eq'⟩")
    for j in ([7,5] if t==7 else [7]):
        ident="    · " if t==7 else "    "
        indent="      " if t==7 else "    "
        lines.extend([ident+f"refine ⟨{j},by decide,by decide,by decide,?_⟩",
            indent+"intro i ip ib",indent+enum("i")+f" <;> simp [{W}] <;> omega"])
lines.append("end Sylver.Advance")
Path(__file__).with_name("ApTables.lean").write_text("\n".join(lines)+"\n",encoding="utf-8")
