import RootRemaining
import RootMore

namespace Sylver.Root54Targets
open LastEven

def four : List (Int × Int) := [(26,11),(22,15),(41,11),(13,18)]
def required := RootRemaining.required.filter (fun r => !four.contains r)

private theorem extra : NamedP four := by
  intro r hr
  simp only [four,List.mem_cons,List.not_mem_nil,or_false] at hr
  rcases hr with rfl|rfl|rfl|rfl
  · exact RootExtensions.win_26_11
  · exact RootExtensions.win_22_15
  · exact RootExtensions.win_41_11
  · exact RootExtensions.win_13_18

theorem transposed_11_26 : PPos (adjoin (adjoin root 11) 26) := by
  rw [shift_comm]
  exact RootExtensions.win_26_11

theorem transposed_15_22 : PPos (adjoin (adjoin root 15) 22) := by
  rw [shift_comm]
  exact RootExtensions.win_22_15

theorem count : required.length=54 := by decide +kernel

theorem from_54_targets (assumed : NamedP required) : PPos root := by
  apply RootRemaining.from_58_targets
  intro r hr
  by_cases h : r ∈ four
  · exact extra r h
  · apply assumed r
    exact List.mem_filter.mpr ⟨hr,by simpa [List.contains_iff_mem] using h⟩

end Sylver.Root54Targets
#print axioms Sylver.Root54Targets.from_54_targets

