import Game
namespace Sylver.LateOdd

/-- The checked odd prefix at B+2s ends with a winning move w. -/
def firstOdd (C : Int → Prop) (w : Int) :=
  w%2=1 ∧ legal C w ∧ PPos (adjoin C w) ∧
  ∀ t, t%2=1 → t<w → legal C t → NPos (adjoin C t)

theorem odd_and_double {B : Int → Prop} (rules : MonoidRules B) {s w : Int}
    (safe : legal B s) (odd : s%2=1) (late : s<w)
    (first : firstOdd (adjoin B (2*s)) w) :
    NPos (adjoin B s) ∧ NPos (adjoin B (2*s)) := by
  have pos:=safe.1
  have move : legal (adjoin B (2*s)) s := by
    refine ⟨pos,?_⟩
    rintro ⟨k,z,mem,eq⟩
    have nn:=rules.nonneg mem
    cases k with
    | zero => simp at eq; exact safe.2 (eq ▸ mem)
    | succ k =>
      have non:=Int.mul_nonneg (Int.natCast_nonneg k) (show 0≤2*s by omega)
      simp [Int.natCast_succ,Int.add_mul] at eq
      omega
  have two : adjoin B s (2*s) := ⟨2,0,rules.zero,by simp⟩
  have N:=first.2.2.2 s odd late move
  rw [shift_comm,absorbed (adjoin_rules rules (by omega)) two] at N
  exact ⟨N,.mk w first.2.1 first.2.2.1⟩

end Sylver.LateOdd
#print axioms Sylver.LateOdd.odd_and_double
