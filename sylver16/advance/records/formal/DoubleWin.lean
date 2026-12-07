import WinFive
import WinThirteen

namespace Sylver.FiniteStrategy

private theorem base_even {n : Int} (h : Rep [16,40,18] n) : n%2=0 := by
  induction h with
  | zero => decide
  | step _ hc ih => simp at hc; omega

/-- In the original misère game, the fourth mover can win by naming either
5 or 13. Both legality and the losing outcome of the resulting position
are statements in the original game semantics. -/
theorem double_win :
    (legal (Rep [16,40,18]) 5 ∧ PPos (adjoin (Rep [16,40,18]) 5)) ∧
    (legal (Rep [16,40,18]) 13 ∧ PPos (adjoin (Rep [16,40,18]) 13)) := by
  have five : ¬Rep [16,40,18] 5 := by intro h; have := base_even h; omega
  have thirteen : ¬Rep [16,40,18] 13 := by intro h; have := base_even h; omega
  exact ⟨⟨⟨by decide,five⟩,by rw [←append_coin]; exact winsFive⟩,
    ⟨⟨by decide,thirteen⟩,by rw [←append_coin]; exact winsThirteen⟩⟩

end Sylver.FiniteStrategy
