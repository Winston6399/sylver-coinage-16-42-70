import Game
namespace Sylver.Fourth76

abbrev base := Rep [16,40,76]
def win (x : Int) := legal base x ∧ PPos (adjoin base x)

theorem distance {a b : Int} (wa : win a) (wb : win b) (lt : a<b) :
    ¬base (b-a) := by
  intro h
  have r : MonoidRules base := rep_rules (by intro c hc; simp at hc; omega)
  exact comparable_not_both r wa.1 lt ⟨1,b-a,h,by omega⟩ wa.2 wb.2

theorem distinct_residues {a b : Int} (wa : win a) (wb : win b) (lt : a<b) :
    a%16≠b%16 := by
  intro eq
  apply distance wa wb lt
  have h:=mulRep (coin (C:=[16,40,76]) (c:=16) (by decide)) ((b-a)/16).toNat
  rwa [show (((b-a)/16).toNat:Int)*16=b-a by omega] at h

private theorem lift4 {n : Int} (h : Rep [4,10,19] n) : base (4*n) := by
  induction h with
  | zero => exact .zero
  | @step z c _ hc ih =>
    rw [Int.mul_add]
    exact .step ih (by simp at hc ⊢; omega)

private theorem conductor {n : Int} (hn : 26≤n) : Rep [4,10,19] n := by
  have four : (4:Int)∈[4,10,19] := by decide
  have ten : Rep [4,10,19] 10 := coin (by decide)
  have nineteen : Rep [4,10,19] 19 := coin (by decide)
  by_cases a : n%4=0
  · exact rayRep four .zero (by unfold ray; omega)
  by_cases b : n%4=1
  · exact rayRep four (addRep ten nineteen) (by unfold ray; omega)
  by_cases c : n%4=2
  · exact rayRep four ten (by unfold ray; omega)
  · exact rayRep four nineteen (by unfold ray; omega)

theorem span {a b : Int} (wa : win a) (wb : win b) (lt : a<b)
    (same : a%4=b%4) : b-a≤100 := by
  apply Classical.byContradiction
  intro large
  apply distance wa wb lt
  have h:=lift4 (conductor (n:=(b-a)/4) (by omega))
  rwa [show 4*((b-a)/4)=b-a by omega] at h

end Sylver.Fourth76
#print axioms Sylver.Fourth76.distinct_residues
#print axioms Sylver.Fourth76.span
