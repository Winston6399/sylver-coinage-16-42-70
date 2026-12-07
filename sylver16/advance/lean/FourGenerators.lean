import ApTables
import Threshold
import Enders

namespace Sylver.Advance

theorem half_cost {u x : Int} (uo : u%2=1) (xo : x%2=1)
    (C : List Int) (hu : 4*u ∈ C) (hx : x ∈ C) :
    Good C x (4*min u x) 4 := by
  constructor
  · by_cases h : u≤x
    · rw [Int.min_eq_left h]; exact coin hu
    · rw [Int.min_eq_right (by omega : x≤u)]
      exact mulRep (coin hx) 4
  · unfold idx
    rcases odd_cases xo with h|h|h|h <;> rw [h] <;> omega

theorem base_costs {u x : Int} (up : 0<u) (xp : 0<x) (uo : u%2=1) (xo : x%2=1) :
    Costs [8,4*u,x] x (4*min u x) x 1 := by
  have eqx : idx x x=1 := by
    unfold idx; rcases odd_cases xo with h|h|h|h <;> rw [h] <;> decide
  refine ⟨xo,⟨xp,by omega,by omega,by omega⟩,by simp,?_,
    ⟨coin (by simp),eqx⟩,half_cost uo xo _ (by simp) (by simp),
    ⟨coin (by simp),eqx⟩,?_⟩
  · intro z hz; simp at hz; omega
  · intro z hz
    simp at hz
    rcases hz with rfl|h|h
    · exact Or.inl ⟨by simp [idx],by decide⟩
    · refine Or.inr (Or.inl ⟨?_,by omega⟩)
      rw [h]; unfold idx; rcases odd_cases xo with h|h|h|h <;> rw [h] <;> omega
    · exact Or.inr (Or.inr (Or.inl ⟨h ▸ eqx,by omega⟩))

theorem lift_costs {u x y a t b : Int} (base : Costs [8,4*u,x] x a x 1)
    (hp : 0<y) (cost : x≤b ∧ b≤y)
    (hy : idx x y=t) (hb : Good [8,4*u,x,y] x b t) :
    Costs [8,4*u,x,y] x a b t := by
  have lift {n : Int} (h : Rep [8,4*u,x] n) : Rep [8,4*u,x,y] n := by
    induction h with
    | zero => exact .zero
    | step _ hc ih => apply Rep.step ih; simp at hc ⊢; rcases hc with h|h|h <;> simp [h]
  refine ⟨base.odd,⟨base.positive.1,base.positive.2.1,base.positive.2.2.1,cost.1⟩,
    by simp,?_,⟨lift base.hx.1,base.hx.2⟩,⟨lift base.ha.1,base.ha.2⟩,hb,?_⟩
  · intro v hv
    change v ∈ [8,4*u,x] ++ [y] at hv
    simp only [List.mem_append,List.mem_singleton] at hv
    rcases hv with h|rfl
    · exact base.nonneg _ h
    · omega
  · intro v hv
    change v ∈ [8,4*u,x] ++ [y] at hv
    simp only [List.mem_append,List.mem_singleton] at hv
    rcases hv with h|rfl
    · rcases base.steps v h with h|h|h|h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inl h))
    · exact Or.inr (Or.inr (Or.inr ⟨hy,cost.2⟩))

theorem four_generator_classification (u x y : Int) (up : 0<u) (xp : 0<x)
    (xy : x≤y) (uo : u%2=1) (xo : x%2=1) (yo : y%2=1) :
    Sym [8,4*u,x,y] ↔ Rep [8,4*u,x] y ∨
      ∃ h : Int, 0<h ∧ h%2=1 ∧ x=3*h ∧ y=5*h ∧ x≤u := by
  let a := 4*min u x
  let t := idx x y
  let W := weights1 x a x
  have B := base_costs up xp uo xo
  have M : Model [8,4*u,x] x W := model1 B (by omega)
  have yr : Rep [8,4*u,x] y ↔ W t≤y := model_iff M xo B.eight y
  have tr := idx_range x y
  have to := (idx_parity x y xo).trans yo
  have cases' : t=1 ∨ t=3 ∨ t=5 ∨ t=7 := by dsimp [t]; omega
  by_cases red : Rep [8,4*u,x] y
  · have eq : Rep [8,4*u,x,y]=Rep [8,4*u,x] := by
      change Rep ([8,4*u,x] ++ [y])=_
      rw [append_coin,absorbed (rep_rules B.nonneg) red]
    change (∃ f, greatestGap _ f ∧ symmetric _ f) ↔ _
    rw [eq]
    exact ⟨fun _ => Or.inl red,fun _ => (classification1 B (by omega)).2 rfl⟩
  · have cap : y<W t := by by_cases h : W t≤y; exact False.elim (red (yr.2 h)); omega
    have D : Costs [8,4*u,x,y] x a y t :=
      lift_costs B (by omega) ⟨xy,by omega⟩ rfl
        ⟨coin (by simp),by dsimp [t]; have := idx_range x y; omega⟩
    have cap' := cap
    have hidx : (x=3*(x/3) ∧ y=5*(x/3)) → t=7 := by
      intro h
      dsimp [t,idx]
      rcases odd_cases xo with h|h|h|h <;> rw [h] <;> omega
    rw [or_iff_right red]
    rcases cases' with h|h|h|h <;> rw [h] at D cap'
    · simp [W,weights1] at cap'; omega
    · rw [classification3 D (by simp [W,weights1] at cap'; omega)]
      simp [W,weights1] at cap'
      constructor
      · omega
      · rintro ⟨k,_,_,hk,hy,_⟩; have := hidx (by omega); omega
    · rw [classification5 D (by simp [W,weights1] at cap'; omega)]
      simp [W,weights1] at cap'
      constructor
      · omega
      · rintro ⟨k,_,_,hk,hy,_⟩; have := hidx (by omega); omega
    · rw [classification7 D (by simp [W,weights1] at cap'; omega)]
      simp [W,weights1] at cap'
      dsimp [a]
      constructor
      · intro hyp; exact ⟨x/3,by omega,by omega,by omega,by omega,by omega⟩
      · rintro ⟨k,_,_,_,_,_⟩; omega
end Sylver.Advance
