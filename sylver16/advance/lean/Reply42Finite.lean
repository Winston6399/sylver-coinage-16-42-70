import Reply42Root
import RootLocalSteps
import ThirteenBlock00

namespace Sylver.Reply42Finite
open FiniteStrategy Reply42Root

private theorem row2 : NPos (adjoin board 2) := by
  apply NPos.mk 3
  · refine ⟨by decide, ?_⟩
    rw [←append_coin]
    change ¬Rep [16, 38, 42, 50, 2] 3
    intro h
    have inv : ∀ n, Rep [16, 38, 42, 50, 2] n → (n=0 ∨ n=2 ∨ n>3) := by
      intro n hn
      induction hn with
      | zero => decide
      | @step z c hz hc ih => simp at hc; omega
    have := inv _ h
    omega
  · rw [←append_coin,←append_coin]
    change PPos (Rep [16, 38, 42, 50, 2, 3])
    rw [root_model (g:=2) (L:=1) (d:=16)
      (by intro c h; simp at h; omega) (by decide) (by decide +kernel) (by decide +kernel)]
    exact Sylver.RootLocalSteps.step0

private theorem row3 : NPos (adjoin board 3) := by
  apply NPos.mk 2
  · refine ⟨by decide, ?_⟩
    rw [←append_coin]
    change ¬Rep [16, 38, 42, 50, 3] 2
    intro h
    have inv : ∀ n, Rep [16, 38, 42, 50, 3] n → (n=0 ∨ n>2) := by
      intro n hn
      induction hn with
      | zero => decide
      | @step z c hz hc ih => simp at hc; omega
    have := inv _ h
    omega
  · rw [←append_coin,←append_coin]
    change PPos (Rep [16, 38, 42, 50, 3, 2])
    rw [root_model (g:=2) (L:=1) (d:=16)
      (by intro c h; simp at h; omega) (by decide) (by decide +kernel) (by decide +kernel)]
    exact Sylver.RootLocalSteps.step0

private theorem row5 : NPos (adjoin board 5) := by
  apply NPos.mk 18
  · refine ⟨by decide, ?_⟩
    rw [←append_coin]
    change ¬Rep [16, 38, 42, 50, 5] 18
    intro h
    have inv : ∀ n, Rep [16, 38, 42, 50, 5] n → (n=0 ∨ n=5 ∨ n=10 ∨ n=15 ∨ n=16 ∨ n>18) := by
      intro n hn
      induction hn with
      | zero => decide
      | @step z c hz hc ih => simp at hc; omega
    have := inv _ h
    omega
  · rw [←append_coin,←append_coin]
    change PPos (Rep [16, 38, 42, 50, 5, 18])
    rw [root_model (g:=692747230) (L:=29) (d:=16)
      (by intro c h; simp at h; omega) (by decide) (by decide +kernel) (by decide +kernel)]
    exact Sylver.RootLocalSteps.step110

private theorem row6 : NPos (adjoin board 6) := by
  apply NPos.mk 7
  · refine ⟨by decide, ?_⟩
    rw [←append_coin]
    change ¬Rep [16, 38, 42, 50, 6] 7
    intro h
    have inv : ∀ n, Rep [16, 38, 42, 50, 6] n → (n=0 ∨ n=6 ∨ n>7) := by
      intro n hn
      induction hn with
      | zero => decide
      | @step z c hz hc ih => simp at hc; omega
    have := inv _ h
    omega
  · rw [←append_coin,←append_coin]
    change PPos (Rep [16, 38, 42, 50, 6, 7])
    rw [root_model (g:=167742) (L:=17) (d:=16)
      (by intro c h; simp at h; omega) (by decide) (by decide +kernel) (by decide +kernel)]
    exact Sylver.RootLocalSteps.step30

private theorem row7 : NPos (adjoin board 7) := by
  apply NPos.mk 6
  · refine ⟨by decide, ?_⟩
    rw [←append_coin]
    change ¬Rep [16, 38, 42, 50, 7] 6
    intro h
    have inv : ∀ n, Rep [16, 38, 42, 50, 7] n → (n=0 ∨ n>6) := by
      intro n hn
      induction hn with
      | zero => decide
      | @step z c hz hc ih => simp at hc; omega
    have := inv _ h
    omega
  · rw [←append_coin,←append_coin]
    change PPos (Rep [16, 38, 42, 50, 7, 6])
    rw [root_model (g:=167742) (L:=17) (d:=16)
      (by intro c h; simp at h; omega) (by decide) (by decide +kernel) (by decide +kernel)]
    exact Sylver.RootLocalSteps.step30

private theorem row9 : NPos (adjoin board 9) := by
  apply NPos.mk 10
  · refine ⟨by decide, ?_⟩
    rw [←append_coin]
    change ¬Rep [16, 38, 42, 50, 9] 10
    intro h
    have inv : ∀ n, Rep [16, 38, 42, 50, 9] n → (n=0 ∨ n=9 ∨ n>10) := by
      intro n hn
      induction hn with
      | zero => decide
      | @step z c hz hc ih => simp at hc; omega
    have := inv _ h
    omega
  · rw [←append_coin,←append_coin]
    change PPos (Rep [16, 38, 42, 50, 9, 10])
    rw [root_model (g:=10769070590) (L:=33) (d:=16)
      (by intro c h; simp at h; omega) (by decide) (by decide +kernel) (by decide +kernel)]
    exact Sylver.RootLocalSteps.step298

private theorem row10 : NPos (adjoin board 10) := by
  apply NPos.mk 9
  · refine ⟨by decide, ?_⟩
    rw [←append_coin]
    change ¬Rep [16, 38, 42, 50, 10] 9
    intro h
    have inv : ∀ n, Rep [16, 38, 42, 50, 10] n → (n=0 ∨ n>9) := by
      intro n hn
      induction hn with
      | zero => decide
      | @step z c hz hc ih => simp at hc; omega
    have := inv _ h
    omega
  · rw [←append_coin,←append_coin]
    change PPos (Rep [16, 38, 42, 50, 10, 9])
    rw [root_model (g:=10769070590) (L:=33) (d:=16)
      (by intro c h; simp at h; omega) (by decide) (by decide +kernel) (by decide +kernel)]
    exact Sylver.RootLocalSteps.step298

private theorem row18 : NPos (adjoin board 18) := by
  apply NPos.mk 5
  · refine ⟨by decide, ?_⟩
    rw [←append_coin]
    change ¬Rep [16, 38, 42, 50, 18] 5
    intro h
    have inv : ∀ n, Rep [16, 38, 42, 50, 18] n → (n=0 ∨ n>5) := by
      intro n hn
      induction hn with
      | zero => decide
      | @step z c hz hc ih => simp at hc; omega
    have := inv _ h
    omega
  · rw [←append_coin,←append_coin]
    change PPos (Rep [16, 38, 42, 50, 18, 5])
    rw [root_model (g:=692747230) (L:=29) (d:=16)
      (by intro c h; simp at h; omega) (by decide) (by decide +kernel) (by decide +kernel)]
    exact Sylver.RootLocalSteps.step110

def discharged : List Int := [2, 3, 5, 6, 7, 9, 10, 18]
def remaining := moves.filter (fun m => !discharged.contains m)
theorem count : remaining.length=33 := by decide +kernel

theorem from_33 (given : ∀ m∈remaining, NPos (adjoin board m)) : PPos board := by
  apply from_41
  intro m hm
  by_cases mem : m∈discharged
  · simp only [discharged,List.mem_cons,List.not_mem_nil,or_false] at mem
    rcases mem with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact row2
    · exact row3
    · exact row5
    · exact row6
    · exact row7
    · exact row9
    · exact row10
    · exact row18
  · exact given m (List.mem_filter.mpr ⟨hm,by simpa using mem⟩)

end Sylver.Reply42Finite
#print axioms Sylver.Reply42Finite.from_33
