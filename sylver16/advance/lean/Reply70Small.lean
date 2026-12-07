import Reply70Pairs
import RootLocalSteps

namespace Sylver.Reply70Small
open SymmetricMax Reply70Pairs FiniteStrategy

theorem row3 : wins (adjoin board 3) 2 := by
  constructor
  · refine ⟨by decide,?_⟩
    rw [←append_coin]
    change ¬Rep [16,42,70,3] 2
    rw [Model.exact_model (g:=613576118) (L:=29) (d:=16)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel)]
    decide +kernel
  · rw [←append_coin,←append_coin]
    change PPos (Rep [16,42,70,3,2])
    rw [root_model (g:=2) (L:=1) (d:=16)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) (by decide +kernel)]
    exact RootLocalSteps.step0

theorem row5 : wins (adjoin board 5) 18 := by
  constructor
  · refine ⟨by decide,?_⟩
    rw [←append_coin]
    change ¬Rep [16,42,70,5] 18
    rw [Model.exact_model (g:=595065340418751454) (L:=59) (d:=16)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel)]
    decide +kernel
  · rw [←append_coin,←append_coin]
    change PPos (Rep [16,42,70,5,18])
    rw [root_model (g:=692747230) (L:=29) (d:=16)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) (by decide +kernel)]
    exact RootLocalSteps.step110

theorem row7 : wins (adjoin board 7) 6 := by
  constructor
  · refine ⟨by decide,?_⟩
    rw [←append_coin]
    change ¬Rep [16,42,70,7] 6
    rw [Model.exact_model (g:=623853318571110061225983870) (L:=89) (d:=16)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel)]
    decide +kernel
  · rw [←append_coin,←append_coin]
    change PPos (Rep [16,42,70,7,6])
    rw [root_model (g:=167742) (L:=17) (d:=16)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) (by decide +kernel)]
    exact RootLocalSteps.step30

theorem row9 : wins (adjoin board 9) 10 := by
  constructor
  · refine ⟨by decide,?_⟩
    rw [←append_coin]
    change ¬Rep [16,42,70,9] 10
    rw [Model.exact_model (g:=2402806302948013571582) (L:=71) (d:=16)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel)]
    decide +kernel
  · rw [←append_coin,←append_coin]
    change PPos (Rep [16,42,70,9,10])
    rw [root_model (g:=10769070590) (L:=33) (d:=16)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) (by decide +kernel)]
    exact RootLocalSteps.step298

def remaining := gaps.filter (fun q => !([3,5,7,9]:List Int).contains q)
theorem count : remaining.length=21 := by decide +kernel

theorem from_21 (rows : ∀ q∈remaining, ∃ z, wins (adjoin board q) z)
    {q : Int} (lo : 3≤q) (odd : q%2=1) : NPos (adjoin board q) := by
  apply odd_exclusion _ lo odd
  intro m hm
  by_cases small : m∈([3,5,7,9]:List Int)
  · simp only [List.mem_cons,List.not_mem_nil,or_false] at small
    rcases small with rfl|rfl|rfl|rfl
    · exact ⟨2,row3⟩
    · exact ⟨18,row5⟩
    · exact ⟨6,row7⟩
    · exact ⟨10,row9⟩
  · exact rows _ (List.mem_filter.mpr ⟨hm,by simpa using small⟩)

end Sylver.Reply70Small
#print axioms Sylver.Reply70Small.from_21
