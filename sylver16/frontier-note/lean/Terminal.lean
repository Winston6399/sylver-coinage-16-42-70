import Game

namespace Sylver

/-- A finite list containing all safe moves certifies determinacy. -/
theorem finite_outcome (L : List Int) {S : Int → Prop} (zero : S 0)
    (cover : ∀ m, legal S m → m ∈ L) : PPos S ∨ NPos S := by
  classical
  by_cases has : ∃ m, legal S m ∧ PPos (adjoin S m)
  · obtain ⟨m,hm,p⟩ := has; exact Or.inr (.mk m hm p)
  · apply Or.inl; constructor
    intro m hm
    let L' := L.erase m
    have mem := cover m hm
    have smaller : L'.length < L.length := by
      dsimp [L']; rw [List.length_erase_of_mem mem]; have := List.length_pos_of_mem mem; omega
    have next : ∀ x, legal (adjoin S m) x → x ∈ L' := by
      intro x hx
      have ne : x ≠ m := by rintro rfl; exact hx.2 ⟨1,0,zero,by simp⟩
      have old := cover x ⟨hx.1,fun h => hx.2 (old_mem m h)⟩
      exact (List.mem_erase_of_ne ne).2 old
    rcases finite_outcome L' (old_mem m zero) next with p|n
    · exact False.elim (has ⟨m,hm,p⟩)
    · exact n
termination_by L.length

theorem finite_of_gap {S : Int → Prop} {F : Int} (z : S 0) (g : greatestGap S F) :
    PPos S ∨ NPos S := by
  apply finite_outcome ((List.range (F.toNat+1)).map Int.ofNat) z
  intro m hm
  have le : m≤F := by
    apply Classical.byContradiction; intro h; exact hm.2 (g.2 _ (by omega))
  simp only [List.mem_map,List.mem_range]
  exact ⟨m.toNat,by have := hm.1; omega,by change (m.toNat:Int)=m; have := hm.1; omega⟩

theorem ender_N {S : Int → Prop} {F : Int} (r : MonoidRules S)
    (g : greatestGap S F) (big : 2≤F) (e : ender S F) : NPos S :=
  (finite_of_gap r.zero g).resolve_left (no_P_at_ender r g big e)

theorem terminal_P {S : Int → Prop} (r : MonoidRules S) (two : S 2) (three : S 3) :
    PPos S := by
  have all (i : Nat) : S (2+↑i) := by
    induction i using Nat.strongRecOn with
    | ind i ih =>
      by_cases small : i<2
      · have : i=0 ∨ i=1 := by omega
        rcases this with rfl|rfl
        · exact two
        · exact three
      · have h := r.add (ih (i-2) (by omega)) two
        exact (show (2+((i-2:Nat):Int))+2=2+↑i by omega) ▸ h
  constructor
  intro m hm
  have h := all (m-2).toNat
  exact False.elim (hm.2 ((show 2+((m-2).toNat:Int)=m by have := hm.1; omega) ▸ h))

theorem one_missing_N {S : Int → Prop} (r : MonoidRules S)
    (one : (S 2 ∧ ¬S 3) ∨ (¬S 2 ∧ S 3)) : NPos S := by
  rcases one with ⟨a,b⟩|⟨a,b⟩
  · exact .mk 3 ⟨by decide,b⟩ (terminal_P (adjoin_rules r (by decide)) (old_mem 3 a)
      ⟨1,0,r.zero,by decide⟩)
  · exact .mk 2 ⟨by decide,a⟩ (terminal_P (adjoin_rules r (by decide))
      ⟨1,0,r.zero,by decide⟩ (old_mem 2 b))
end Sylver
