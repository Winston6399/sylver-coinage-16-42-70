import Terminal
import Model

namespace Sylver.SymmetricHalf

theorem doubled (C : List Int) (n : Int) :
    Rep (C.map (2*·)) n ↔ ∃ j, Rep C j ∧ n=2*j := by
  constructor
  · intro p
    induction p with
    | zero => exact ⟨0,.zero,by omega⟩
    | @step _ _ _ hs ih =>
      obtain ⟨j,hj,rfl⟩ := ih
      obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hs
      exact ⟨j+c,.step hj hc,by omega⟩
  · rintro ⟨j,h,rfl⟩
    induction h with
    | zero => exact .zero
    | @step z s _ hs ih =>
      rw [Int.mul_add]; exact .step ih (List.mem_map.mpr ⟨s,hs,rfl⟩)

theorem member_N {C : List Int} {F m : Int} (pos : ∀ c∈C, 0≤c)
    (g : greatestGap (Rep C) F) (sym : symmetric (Rep C) F) (fp : 0≤F)
    (odd : m%2=1) (safe : 2≤m) (member : Rep C m) :
    NPos (adjoin (Rep (C.map (2*·))) m) := by
  have eq : adjoin (Rep (C.map (2*·))) m = twoRows (Rep C) m := by
    rw [←append_coin,double_repr,append_coin,absorbed (rep_rules pos) member]
  have gap : greatestGap (adjoin (Rep (C.map (2*·))) m) (m+2*F) := by
    rw [eq]; exact two_gap odd (by omega) g
  have finalSym : symmetric (adjoin (Rep (C.map (2*·))) m) (m+2*F) := by
    rw [eq,two_sym odd]; exact sym
  have r : MonoidRules (Rep (C.map (2*·))) := by
    apply rep_rules; intro v hv
    obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hv
    have := pos c hc; omega
  have rules := adjoin_rules r (m:=m) (by omega)
  exact ender_N rules gap (by omega) ((ender_iff_sym rules gap (by omega) (by omega)).2 finalSym)

private theorem small_model :
    Rep [2,3] = fun n => Model.member 2 1 n=true := by
  apply Model.exact_model (d:=2)
  · intro c hc; simp at hc; omega
  · decide
  · decide +kernel

/-- For a symmetric half it suffices to certify even gap moves and
the odd gaps above one. Both finite checks are phrased in the actual game. -/
theorem certify {C : List Int} {F : Int} (pos : ∀ c∈C, 0≤c)
    (g : greatestGap (Rep C) F) (sym : symmetric (Rep C) F) (fp : 0≤F)
    (ev : ∀ d : Int, 1≤d → d≤F → ¬Rep C d →
      NPos (adjoin (Rep (C.map (2*·))) (2*d)))
    (od : ∀ d : Int, 3≤d → d≤F → d%2=1 → ¬Rep C d →
      NPos (adjoin (Rep (C.map (2*·))) d)) :
    PPos (Rep (C.map (2*·))) := by
  constructor; intro m hm
  have p:=hm.1
  by_cases even : m%2=0
  · let d:=m/2
    have eq : m=2*d := by dsimp [d]; omega
    have gap : ¬Rep C d := fun mem => hm.2 ((doubled C m).2 ⟨d,mem,eq⟩)
    have bound : d≤F := by apply Classical.byContradiction; intro h; exact gap (g.2 _ (by omega))
    rw [eq]; exact ev d (by omega) bound gap
  · by_cases mem : Rep C m
    · exact member_N pos g sym fp (by omega) p mem
    · have bound : m≤F := by apply Classical.byContradiction; intro h; exact mem (g.2 _ (by omega))
      exact od m (by omega) bound (by omega) mem

/-- An unconditional proof for the classical infinite position {4,6}. -/
theorem four_six : PPos (Rep [4,6]) := by
  have g : greatestGap (Rep [2,3]) 1 := by
    rw [small_model]; exact Model.gap_sound (by decide +kernel)
  have sym : symmetric (Rep [2,3]) 1 := by
    rw [small_model]
    exact (Model.sym_sound (g:=2) (L:=1) (F:=1) (by decide +kernel)).2 (by decide +kernel)
  constructor; intro m hm
  have p:=hm.1
  by_cases e : m%2=0
  · have eq : m=2 := by
      apply Classical.byContradiction; intro notTwo
      apply hm.2
      apply (doubled [2,3] m).2
      exact ⟨m/2,g.2 _ (by omega),by omega⟩
    subst m
    apply one_missing_N (adjoin_rules (rep_rules (by intro c hc; simp at hc; omega)) (by decide))
    left; refine ⟨⟨1,0,.zero,by decide⟩,?_⟩
    rintro ⟨k,a,ha,h⟩
    obtain ⟨j,_,ej⟩ := (doubled [2,3] _).1 ha
    omega
  · exact member_N (C:=[2,3]) (by intro c hc; simp at hc; omega) g sym (by decide)
      (by omega) p (g.2 _ (by omega))

end Sylver.SymmetricHalf
