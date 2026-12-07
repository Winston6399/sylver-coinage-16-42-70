import Sylver

namespace Sylver.G4Reflection

def K (x : Int) := x=0 ∨ x=4 ∨ x=5 ∨ 7≤x
def I (x : Int) := x=0 ∨ x=3 ∨ x=4 ∨ x=5 ∨ 7≤x

theorem reflection (x : Int) : I x ↔ ¬ K (6-x) := by
  unfold K I
  omega

theorem two_translates (x : Int) : I x ↔ K x ∨ K (x-3) := by
  unfold K I
  omega

/-- A symmetric half with fixed even row has a unique odd row at each anchor. -/
theorem only_row {S : Int → Prop} {q F : Int}
    (even : ∀ x, S (2*x) ↔ K x)
    (qodd : q%2=1) (member : S q)
    (least : ∀ x, x%2=1 → S x → q≤x)
    (sym : symmetric S F) :
    F=q+12 ∧ ∀ x, S (q+2*x) ↔ I x := by
  have parity : F%2=1 := by
    apply Classical.byContradiction
    intro h
    have eq : F-F/2=F/2 := by omega
    have s:=sym (F/2)
    rw [eq] at s
    by_cases m : S (F/2)
    · exact (s.mp m) m
    · exact m (s.mpr m)
  have g12 : ¬ S 12 := by
    intro h
    have k := (even 6).mp h
    unfold K at k
    omega
  have low : q≤F-12 := least _ (by omega) ((sym (F-12)).mpr (by
    rw [show F-(F-12)=12 by omega]
    exact g12))
  have gap := (sym q).mp member
  have e : F-q=2*((F-q)/2) := by omega
  rw [e] at gap
  have bound : ¬ K ((F-q)/2) := fun k => gap ((even _).mpr k)
  unfold K at bound
  have f : F=q+12 := by omega
  refine ⟨f,?_⟩
  intro x
  rw [sym, f, show q+12-(q+2*x)=2*(6-x) by omega, even, reflection]

def board (q n : Int) := if n%2=0 then K (n/2) else I ((n-q)/2)

theorem converse {q : Int} (qodd : q%2=1) : symmetric (board q) (q+12) := by
  intro n
  by_cases hn : n%2=0
  · simp only [board,hn,if_true,show (q+12-n)%2≠0 by omega,if_false]
    rw [reflection,show 6-(q+12-n-q)/2=n/2 by omega]
    exact Classical.not_not.symm
  · simp only [board,hn,if_false,show (q+12-n)%2=0 by omega,if_true]
    rw [reflection,show 6-(n-q)/2=(q+12-n)/2 by omega]

theorem base_rep {n : Int} (h : K n) : Rep [4,5,7] n := by
  have four : (4:Int) ∈ [4,5,7] := by decide
  have five : Rep [4,5,7] 5 := coin (by decide)
  have seven : Rep [4,5,7] 7 := coin (by decide)
  have ten : Rep [4,5,7] 10 := addRep five five
  unfold K at h
  by_cases a : n%4=0
  · exact rayRep four (.zero) (by unfold ray; omega)
  by_cases b : n%4=1
  · exact rayRep four five (by unfold ray; omega)
  by_cases c : n%4=2
  · exact rayRep four ten (by unfold ray; omega)
  · exact rayRep four seven (by unfold ray; omega)

private theorem lift_even (q : Int) {n : Int} (h : Rep [4,5,7] n) :
    Rep [8,10,14,q,q+6] (2*n) := by
  induction h with
  | zero => exact .zero
  | @step z c _ hc ih =>
    rw [Int.mul_add]
    exact .step ih (by simp at hc ⊢; omega)

theorem generated {q : Int} (qodd : q%2=1) (large : 5≤q) :
    Rep [8,10,14,q,q+6] = board q := by
  funext n
  apply propext
  constructor
  · intro rep
    induction rep with
    | zero => simp [board,K]
    | @step z c _ hc ih =>
      simp at hc
      unfold board K I at ih ⊢
      split at ih <;> split <;> omega
  · intro h
    unfold board at h
    split at h
    · rename_i he
      have k := lift_even q (base_rep h)
      rwa [show 2*(n/2)=n by omega] at k
    · rename_i ho
      rcases (two_translates _).mp h with k|k
      · have r := addRep (coin (C:=[8,10,14,q,q+6]) (c:=q) (by simp)) (lift_even q (base_rep k))
        rwa [show q+2*((n-q)/2)=n by omega] at r
      · have r := addRep (coin (C:=[8,10,14,q,q+6]) (c:=q+6) (by simp)) (lift_even q (base_rep k))
        rwa [show q+6+2*((n-q)/2-3)=n by omega] at r

end Sylver.G4Reflection
#print axioms Sylver.G4Reflection.only_row
#print axioms Sylver.G4Reflection.converse
#print axioms Sylver.G4Reflection.generated
