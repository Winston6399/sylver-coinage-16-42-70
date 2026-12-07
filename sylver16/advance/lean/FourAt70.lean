import SymmetricHalf

namespace Sylver.FourAt70

def half : List Int := [8,18,20,35]
def root : List Int := [16,36,40,70]
def evenMoves : List Int := [2,4,6,8,10,12,14,18,20,22,24,26,28,30,34,38,42,44,46,50,54,58,60,62,66,74,78,82,90,94,98,114,130]
def oddMoves : List Int := [3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,33,37,39,41,45,47,49,57,65]
private def mask : Nat := 0x20202a2a2eaeafefe

private theorem model : Rep half = fun n => Model.member mask 65 n=true := by
  apply Model.exact_model (d:=8)
  · intro c hc; simp [half] at hc; omega
  · decide
  · decide +kernel

theorem bounds : greatestGap (Rep half) 65 ∧ symmetric (Rep half) 65 := by
  rw [model]
  have gap : Model.gapCheck mask 65 65=true := by decide +kernel
  exact ⟨Model.gap_sound gap,(Model.sym_sound gap).2 (by decide +kernel)⟩

private theorem listed {j : Int} (lo : 1≤j) (hi : j≤65) (gap : ¬Rep half j) :
    2*j∈evenMoves ∧ (3≤j → j%2=1 → j∈oddMoves) := by
  have check : (List.range 66).all (fun k : Nat => decide
    (1≤(k:Int) → Model.member mask 65 k=false → 2*(k:Int)∈evenMoves ∧
      (3≤(k:Int) → (k:Int)%2=1 → (k:Int)∈oddMoves)))=true := by decide +kernel
  have line := of_decide_eq_true (List.all_eq_true.mp check j.toNat (List.mem_range.mpr (by omega)))
  have cast : (j.toNat:Int)=j := by omega
  rw [cast] at line; rw [model] at gap
  exact line lo (by simpa using gap)

theorem from_finite (ev : ∀ m∈evenMoves, NPos (adjoin (Rep root) m))
    (od : ∀ m∈oddMoves, NPos (adjoin (Rep root) m)) : PPos (Rep root) := by
  apply SymmetricHalf.certify (C:=half) (F:=65) (by intro c h; simp [half] at h; omega)
      bounds.1 bounds.2 (by decide)
  · intro d lo hi gap; exact ev _ (listed lo hi gap).1
  · intro d lo hi odd gap; exact od _ ((listed (by omega) hi gap).2 lo odd)

end Sylver.FourAt70
