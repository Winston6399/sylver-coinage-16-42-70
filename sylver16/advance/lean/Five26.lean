import SymmetricHalf

namespace Sylver.Five26

def half : List Int := [8,13,17,20,23]
def root : List Int := [16,26,34,40,46]
def evenMoves : List Int := [2,4,6,8,10,12,14,18,20,22,24,28,30,36,38,44,54,70]
def oddMoves : List Int := [3,5,7,9,11,15,19,27,35]
private def mask : Nat := 0x8084cdefe

private theorem model : Rep half = fun n => Model.member mask 35 n=true := by
  apply Model.exact_model (d:=8)
  · intro c hc; simp [half] at hc; omega
  · decide
  · decide +kernel

theorem bounds : greatestGap (Rep half) 35 ∧ symmetric (Rep half) 35 := by
  rw [model]
  have gap : Model.gapCheck mask 35 35=true := by decide +kernel
  exact ⟨Model.gap_sound gap,(Model.sym_sound gap).2 (by decide +kernel)⟩

private theorem listed {j : Int} (lo : 1≤j) (hi : j≤35) (gap : ¬Rep half j) :
    2*j∈evenMoves ∧ (3≤j → j%2=1 → j∈oddMoves) := by
  have check : (List.range 36).all (fun k : Nat => decide
    (1≤(k:Int) → Model.member mask 35 k=false → 2*(k:Int)∈evenMoves ∧
      (3≤(k:Int) → (k:Int)%2=1 → (k:Int)∈oddMoves)))=true := by decide +kernel
  have line := of_decide_eq_true (List.all_eq_true.mp check j.toNat (List.mem_range.mpr (by omega)))
  have cast : (j.toNat:Int)=j := by omega
  rw [cast] at line; rw [model] at gap
  exact line lo (by simpa using gap)

theorem from_27 (ev : ∀ m∈evenMoves, NPos (adjoin (Rep root) m))
    (od : ∀ m∈oddMoves, NPos (adjoin (Rep root) m)) : PPos (Rep root) := by
  apply SymmetricHalf.certify (C:=half) (F:=35) (by intro c h; simp [half] at h; omega)
      bounds.1 bounds.2 (by decide)
  · intro d lo hi gap; exact ev _ (listed lo hi gap).1
  · intro d lo hi odd gap; exact od _ ((listed (by omega) hi gap).2 lo odd)

end Sylver.Five26
