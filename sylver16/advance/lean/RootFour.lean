import LastEven
import SymmetricHalf

namespace Sylver.RootFour
open LastEven

private theorem map_rep {C D : List Int} (coins : ∀ c∈C, Rep D c)
    {n : Int} (h : Rep C n) : Rep D n := by
  induction h with
  | zero => exact .zero
  | step _ hc ih => exact addRep ih (coins _ hc)

theorem win_4_6 : PPos (adjoin (adjoin root 4) 6) := by
  rw [←append_coin,←append_coin]
  change PPos (Rep [16,40,68,86,4,6])
  have four : Rep [4,6] 4 := coin (by decide)
  have six : Rep [4,6] 6 := coin (by decide)
  have eq : Rep [16,40,68,86,4,6] = Rep [4,6] := by
    funext n
    apply propext
    constructor
    · apply map_rep
      intro c hc
      simp at hc
      rcases hc with rfl|rfl|rfl|rfl|rfl|rfl
      · exact mulRep four 4
      · exact mulRep four 10
      · exact mulRep four 17
      · exact addRep (mulRep four 20) six
      · exact four
      · exact six
    · apply map_rep
      intro c hc
      exact coin (by simp at hc ⊢; omega)
  rw [eq]
  exact SymmetricHalf.four_six

end Sylver.RootFour
#print axioms Sylver.RootFour.win_4_6
