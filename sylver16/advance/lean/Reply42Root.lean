import SymmetricHalf

namespace Sylver.Reply42Root

abbrev half : List Int := [8,19,21,25]
abbrev board := Rep [16,38,42,50]
private abbrev mask : Nat := 36170173733338878
def moves : List Int := [2,3,4,5,6,7,8,9,10,11,12,13,14,15,17,18,20,22,23,24,26,
  28,30,31,34,36,39,40,44,46,47,52,55,56,60,62,68,72,78,94,110]

theorem size : moves.length=41 ∧ moves.Nodup := by decide +kernel

private theorem model : Rep half = fun n => Model.member mask 55 n=true := by
  apply Model.exact_model (d:=8)
  · intro c hc; simp [half] at hc; omega
  · decide
  · decide +kernel

theorem from_41 (out : ∀ m∈moves, NPos (adjoin board m)) : PPos board := by
  have pos : ∀ c∈half, 0≤c := by intro c hc; simp [half] at hc; omega
  have top : greatestGap (Rep half) 55 := by rw [model]; exact Model.gap_sound (by decide +kernel)
  have sym : symmetric (Rep half) 55 := by
    rw [model]; exact (Model.sym_sound (g:=mask) (L:=55) (F:=55) (by decide +kernel)).2 (by decide +kernel)
  have cover : ∀ i : Fin 56, Model.member mask 55 i.val=false →
      (1≤(i.val:Int) → 2*(i.val:Int)∈moves) ∧
      (3≤(i.val:Int) → (i.val:Int)%2=1 → (i.val:Int)∈moves) := by decide +kernel
  have atGap {x : Int} (lo : 1≤x) (hi : x≤55) (gap : ¬Rep half x) :
      2*x∈moves ∧ (3≤x → x%2=1 → x∈moves) := by
    have eq : (x.toNat:Int)=x := by omega
    rw [model] at gap
    have h := cover ⟨x.toNat,by omega⟩ (by simpa [eq] using gap)
    simp only [eq] at h
    exact ⟨h.1 lo,h.2⟩
  exact SymmetricHalf.certify pos top sym (by decide)
    (fun x a b g => out _ (atGap a b g).1)
    (fun x a b odd g => out _ ((atGap (by omega) b g).2 a odd))

end Sylver.Reply42Root
#print axioms Sylver.Reply42Root.from_41
