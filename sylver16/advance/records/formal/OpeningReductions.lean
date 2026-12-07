import Enders

namespace Sylver.OpeningReductions

private theorem map_coins {A B : List Int} (f : ∀ c ∈ A, Rep B c)
    {n : Int} (h : Rep A n) : Rep B n := by
  induction h with
  | zero => exact .zero
  | step _ hc ih => exact addRep ih (f _ hc)

private theorem omit_88 (s : Int) : Rep [16,88,44,s]=Rep [16,44,s] := by
  funext n; apply propext
  constructor
  · apply map_coins
    intro c hc
    simp at hc
    rcases hc with rfl|rfl|rfl|rfl
    · exact coin (by simp)
    · exact mulRep (coin (c:=44) (by simp)) 2
    · exact coin (by simp)
    · exact coin (by simp)
  · apply map_coins
    intro c hc
    simp at hc
    rcases hc with rfl|rfl|rfl <;> exact coin (by simp)

/-- All exceptional safe odd third moves after the reply 44. -/
theorem second_44 (t : Int) (tp : 3≤t) (odd : t%2=1) :
    ∃ F, greatestGap (Rep [16,44,t]) F ∧
      (¬ender (Rep [16,44,t]) F ↔
        t=5 ∨ t=9 ∨ t=13 ∨ t=17 ∨ t=21 ∨ t=25 ∨ t=29) := by
  have e := arithmetic_ender 11 11 t (by decide) (by decide) tp (by decide) (by decide) odd
  dsimp only at e
  rw [show (8:Int)*11=88 by decide,show (4:Int)*11=44 by decide,omit_88] at e
  refine ⟨_,e.1,?_⟩
  rw [e.2]
  omega

/-- The three intervening reply-40 rows, uniformly in the attempted odd move. -/
theorem reply_40_rows (q t : Int) (range : q=23 ∨ q=25 ∨ q=27)
    (tp : 3≤t) (odd : t%2=1) :
    ∃ F, greatestGap (Rep [16,40,4*q,t]) F ∧
      (¬ender (Rep [16,40,4*q,t]) F ↔
        t=q-6 ∨ t=q-2 ∨ t=q+2 ∨ t=q+6) := by
  have e := arithmetic_ender 5 q t (by decide) (by omega) tp (by decide) (by omega) odd
  dsimp only at e
  rw [show (8:Int)*5=40 by decide] at e
  refine ⟨_,e.1,?_⟩
  rw [e.2]
  omega

end Sylver.OpeningReductions
