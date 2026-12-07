import SymmetricHalf

namespace Sylver.Reply82

abbrev half : List Int := [8,21,31,41]
abbrev board := Rep [16,42,62,82]
private abbrev mask : Nat := 37927102639659806555902
def moves : List Int := [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 30, 33, 34, 35, 36, 38, 40, 43, 44, 46, 50, 51, 52, 54, 56, 59, 60, 66, 67, 68, 70, 72, 75, 76, 86, 88, 92, 102, 108, 118, 134, 150]

theorem size : moves.length=57 ∧ moves.Nodup := by decide +kernel

private theorem model : Rep half = fun n => Model.member mask 75 n=true := by
  apply Model.exact_model (d:=8)
  · intro c hc; simp [half] at hc; omega
  · decide
  · decide +kernel

theorem from_all (out : ∀ m∈moves, NPos (adjoin board m)) : PPos board := by
  have pos : ∀ c∈half, 0≤c := by intro c hc; simp [half] at hc; omega
  have top : greatestGap (Rep half) 75 := by rw [model]; exact Model.gap_sound (by decide +kernel)
  have sym : symmetric (Rep half) 75 := by
    rw [model]; exact (Model.sym_sound (g:=mask) (L:=75) (F:=75) (by decide +kernel)).2 (by decide +kernel)
  have cover : ∀ i : Fin 76, Model.member mask 75 i.val=false →
      (1≤(i.val:Int) → 2*(i.val:Int)∈moves) ∧
      (3≤(i.val:Int) → (i.val:Int)%2=1 → (i.val:Int)∈moves) := by decide +kernel
  have atGap {x : Int} (lo : 1≤x) (hi : x≤75) (gap : ¬Rep half x) :
      2*x∈moves ∧ (3≤x → x%2=1 → x∈moves) := by
    have eq : (x.toNat:Int)=x := by omega
    rw [model] at gap
    have h := cover ⟨x.toNat,by omega⟩ (by simpa [eq] using gap)
    simp only [eq] at h
    exact ⟨h.1 lo,h.2⟩
  exact SymmetricHalf.certify pos top sym (by decide)
    (fun x a b g => out _ (atGap a b g).1)
    (fun x a b odd g => out _ ((atGap (by omega) b g).2 a odd))

private theorem even_board {n : Int} (hn : board n) : n%2=0 := by
  induction hn with
  | zero => decide
  | @step z c hz hc ih => simp at hc; omega

theorem from_two_late_witnesses
    (other : ∀ m∈moves, m≠46 → m≠66 → NPos (adjoin board m))
    (a : PPos (adjoin (adjoin board 46) 557))
    (b : PPos (adjoin (adjoin board 66) 753)) : PPos board := by
  apply from_all
  intro m hm
  by_cases x : m=46
  · subst m
    apply NPos.mk 557 _ a
    refine ⟨by decide, ?_⟩
    rintro ⟨k,z,hz,e⟩
    have := even_board hz
    omega
  by_cases y : m=66
  · subst m
    apply NPos.mk 753 _ b
    refine ⟨by decide, ?_⟩
    rintro ⟨k,z,hz,e⟩
    have := even_board hz
    omega
  exact other m hm x y

theorem third82 (p : PPos board) : NPos (Rep [16,42,82]) := by
  apply NPos.mk 62
  · refine ⟨by decide, ?_⟩
    intro h
    have inv : ∀ n, Rep [16,42,82] n →
        n=0 ∨ n=16 ∨ n=32 ∨ n=42 ∨ n=48 ∨ n=58 ∨ n>62 := by
      intro n hn
      induction hn with
      | zero => decide
      | @step z c hz hc ih => simp at hc; omega
    have := inv _ h
    omega
  · change PPos (adjoin (Rep ([16,42]++[82])) 62)
    rw [append_coin,shift_comm,←append_coin,←append_coin]
    exact p

end Sylver.Reply82
#print axioms Sylver.Reply82.from_two_late_witnesses
#print axioms Sylver.Reply82.third82
