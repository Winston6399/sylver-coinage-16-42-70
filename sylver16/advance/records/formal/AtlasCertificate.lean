import FiniteStrategy
import FourthAtlas

namespace Sylver.AtlasCertificate
open FiniteStrategy

def labels (a : Array Label) : List Row → Array Label
  | [] => a
  | r::rs => labels (a.push (label r)) rs

def proofOK (a : Array Label) : List Row → Bool
  | [] => true
  | r::rs => rowOK a r && proofOK (a.push (label r)) rs

theorem labels_sound {rs : List Row} {a : Array Label} (h : sound a)
    (ok : proofOK a rs=true) : sound (labels a rs) := by
  induction rs generalizing a with
  | nil => exact h
  | cons r rs ih =>
    simp only [proofOK,Bool.and_eq_true] at ok
    exact ih (pushSound h (row_sound h ok.1)) ok.2

/-- An entry names its coordinate and the two consecutive finite masks. -/
structure Cell where
  r : Nat
  s : Nat
  mid : Nat
  final : Nat
  isP : Bool
  deriving Inhabited

def edge0 (g m h : Nat) := if m=0 then h==g else edge g m h

theorem edge0_sound {g m h : Nat} (v : edge0 g m h=true) :
    adjoin (state g) m = state h := by
  by_cases z : m=0
  · subst m
    simp [edge0] at v
    subst h
    funext n; apply propext
    constructor
    · rintro ⟨k,x,hx,eq⟩; simp at eq; simpa [eq] using hx
    · exact old_mem 0
  · exact edge_sound (by omega) (by simpa [edge0,z] using v)

def cellOK (a : Array Label) (g : Nat) (c : Cell) :=
  edge0 g c.r c.mid && edge0 c.mid c.s c.final && a.contains (c.final,c.isP)

theorem cell_sound {a : Array Label} {g : Nat} {c : Cell} (h : sound a)
    (v : cellOK a g c=true) :
    let S := adjoin (adjoin (state g) c.r) c.s
    if c.isP then PPos S else NPos S := by
  simp only [cellOK,Bool.and_eq_true] at v
  dsimp only
  rw [edge0_sound v.1.1,edge0_sound v.1.2]
  exact h _ (Array.contains_iff_mem.mp v.2)

def coord (g n : Nat) : Nat := if g.testBit n then n else 0

theorem coord_index (g x : Nat) : FourthAtlas.index (state g) x = (coord g x : Nat) := by
  classical
  cases h : g.testBit x <;> simp [FourthAtlas.index,state,coord,h]

theorem coord_mem {g b n : Nat} {xs : List Nat} {allow : Nat → Bool}
    (fits : g<2^b) (zero : 0∈xs) (hn : allow n=true)
    (verified : (List.range b).all (fun i => !allow i || xs.contains (coord g i))=true) :
    coord g n∈xs := by
  by_cases small : n<b
  · have h := List.all_eq_true.mp verified n (List.mem_range.mpr small)
    simpa [hn] using h
  · have p := Nat.pow_le_pow_right (by decide : 0<2) (show b≤n by omega)
    simpa [coord,Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le fits p)] using zero

def complete (evens odds : List Nat) (wins : List (Nat×Nat)) (cells : List Cell) :=
  evens.all (fun i => odds.all (fun j => cells.any (fun c =>
    c.r==i && c.s==j && c.isP==wins.contains (i,j))))

theorem lookup_iff {g : Nat} {a : Array Label} {evens odds : List Nat}
    {wins : List (Nat×Nat)} {cells : List Cell} {i j : Nat}
    (hi : i∈evens) (hj : j∈odds) (tab : complete evens odds wins cells=true)
    (checked : cells.all (cellOK a g)=true) (h : sound a) :
    PPos (adjoin (adjoin (state g) i) j) ↔ (i,j)∈wins := by
  obtain ⟨c,hc,hit⟩ := List.any_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp tab i hi) j hj)
  simp only [Bool.and_eq_true,beq_iff_eq] at hit
  have v := cell_sound h (List.all_eq_true.mp checked c hc)
  rw [hit.1.1,hit.1.2,hit.2] at v
  by_cases w : (i,j)∈wins
  · simpa [w] using v
  · have n : NPos (adjoin (adjoin (state g) i) j) := by simpa [w] using v
    exact ⟨fun p => False.elim (incompatibleP p n),fun v => False.elim (w v)⟩

end Sylver.AtlasCertificate
