import SymmetricHalf

namespace Sylver.SymmetricMax

abbrev board (C : List Int) := Rep (C.map (2*·))
def wins (S : Int → Prop) (x : Int) := legal S x ∧ PPos (adjoin S x)

private theorem rules {C : List Int} (pos : ∀ c∈C, 0≤c) : MonoidRules (board C) := by
  apply rep_rules
  intro n hn
  obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hn
  have := pos c hc
  omega

private theorem mirror {C : List Int} {F n : Int} (sym : symmetric (Rep C) F)
    (gap : ¬Rep C n) : Rep C (F-n) := by
  apply Classical.byContradiction
  intro h
  exact gap ((sym n).2 h)

theorem stays_legal {C : List Int} {F x : Int} (pos : ∀ c∈C, 0≤c)
    (top : greatestGap (Rep C) F) (fp : 1≤F) (old : legal (board C) x)
    (ne : x≠2*F) : legal (adjoin (board C) (2*F)) x := by
  refine ⟨old.1,?_⟩
  rintro ⟨k,z,hz,e⟩
  obtain ⟨j,hj,rfl⟩ := (SymmetricHalf.doubled C z).1 hz
  have nonneg := (rep_rules pos).nonneg hj
  cases k with
  | zero => simp at e; exact old.2 (e ▸ (SymmetricHalf.doubled C _).2 ⟨j,hj,rfl⟩)
  | succ k =>
    have a := Int.mul_nonneg (Int.natCast_nonneg k) (show 0≤F by omega)
    simp only [Int.natCast_succ,Int.add_mul,Int.one_mul] at e
    rw [Int.mul_left_comm (k:Int) 2 F] at e
    have eq : x=2*(j+(k:Int)*F+F) := by omega
    have gt : F<j+(k:Int)*F+F := by omega
    exact old.2 ((SymmetricHalf.doubled C _).2 ⟨_,top.2 _ gt,eq⟩)

theorem restores {C : List Int} {F x : Int} (sym : symmetric (Rep C) F)
    (old : legal (board C) x) (eligible : x%2=0 ∨ ¬Rep C x) :
    adjoin (board C) x (2*F) := by
  by_cases ev : x%2=0
  · have eq : x=2*(x/2) := by omega
    have gap : ¬Rep C (x/2) := fun h => old.2 ((SymmetricHalf.doubled C _).2 ⟨_,h,eq⟩)
    have h := mirror sym gap
    exact ⟨1,2*(F-x/2),(SymmetricHalf.doubled C _).2 ⟨_,h,rfl⟩,by omega⟩
  · have h := mirror sym (eligible.resolve_left ev)
    exact ⟨2,2*(F-x),(SymmetricHalf.doubled C _).2 ⟨_,h,rfl⟩,by omega⟩

theorem transfer {C : List Int} {F x : Int} (pos : ∀ c∈C, 0≤c)
    (top : greatestGap (Rep C) F) (sym : symmetric (Rep C) F) (fp : 1≤F)
    (ne : x≠2*F) : wins (board C) x ↔
      wins (adjoin (board C) (2*F)) x ∧ (x%2=0 ∨ ¬Rep C x) := by
  constructor
  · rintro ⟨hx,p⟩
    have eligible : x%2=0 ∨ ¬Rep C x := by
      by_cases even : x%2=0
      · exact Or.inl even
      · exact Or.inr (fun h => incompatibleP p
          (SymmetricHalf.member_N pos top sym (by omega) (by omega) hx.1 h))
    refine ⟨⟨stays_legal pos top fp hx ne,?_⟩,eligible⟩
    rw [shift_comm,absorbed (adjoin_rules (rules pos) (m:=x) (by have := hx.1; omega))
      (restores sym hx eligible)]
    exact p
  · rintro ⟨⟨hx,p⟩,eligible⟩
    have old : legal (board C) x := ⟨hx.1,fun h => hx.2 (old_mem _ h)⟩
    rw [shift_comm,absorbed (adjoin_rules (rules pos) (m:=x) (by have := hx.1; omega))
      (restores sym old eligible)] at p
    exact ⟨old,p⟩

theorem unique_max {C : List Int} {F : Int} (pos : ∀ c∈C, 0≤c)
    (top : greatestGap (Rep C) F) (sym : symmetric (Rep C) F) (fp : 1≤F)
    (p : PPos (adjoin (board C) (2*F))) (x : Int) : wins (board C) x ↔ x=2*F := by
  constructor
  · intro win
    apply Classical.byContradiction
    intro ne
    obtain ⟨⟨h,w⟩,_⟩ := (transfer pos top sym fp ne).1 win
    obtain ⟨opts⟩ := p
    exact incompatibleP w (opts x h)
  · rintro rfl
    refine ⟨⟨by omega,?_⟩,p⟩
    intro h
    obtain ⟨j,hj,e⟩ := (SymmetricHalf.doubled C _).1 h
    exact top.1 ((show j=F by omega) ▸ hj)


private theorem opening42_model : Rep [8,21] = fun n => Model.member 699631555525008941982163677266263318396670 139 n=true := by
  apply Model.exact_model (d:=8)
  · intro x hx; simp at hx; omega
  · decide
  · decide +kernel

theorem opening42 {x : Int} (ne : x≠278) : wins (Rep [16,42]) x ↔
    wins (adjoin (Rep [16,42]) 278) x ∧ (x%2=0 ∨ ¬Rep [8,21] x) := by
  apply transfer (C:=[8,21]) (F:=139)
  · intro v hv; simp at hv; omega
  · rw [opening42_model]; exact Model.gap_sound (by decide +kernel)
  · rw [opening42_model]
    exact (Model.sym_sound (g:=699631555525008941982163677266263318396670) (L:=139) (F:=139) (by decide +kernel)).2 (by decide +kernel)
  · decide
  · exact ne

private theorem third70_model : Rep [8,21,35] = fun n => Model.member 159077798240416743839795969790 97 n=true := by
  apply Model.exact_model (d:=8)
  · intro x hx; simp at hx; omega
  · decide
  · decide +kernel

theorem third70 {x : Int} (ne : x≠194) : wins (Rep [16,42,70]) x ↔
    wins (adjoin (Rep [16,42,70]) 194) x ∧ (x%2=0 ∨ ¬Rep [8,21,35] x) := by
  apply transfer (C:=[8,21,35]) (F:=97)
  · intro v hv; simp at hv; omega
  · rw [third70_model]; exact Model.gap_sound (by decide +kernel)
  · rw [third70_model]
    exact (Model.sym_sound (g:=159077798240416743839795969790) (L:=97) (F:=97) (by decide +kernel)).2 (by decide +kernel)
  · decide
  · exact ne

end Sylver.SymmetricMax
#print axioms Sylver.SymmetricMax.transfer
#print axioms Sylver.SymmetricMax.unique_max
#print axioms Sylver.SymmetricMax.opening42
#print axioms Sylver.SymmetricMax.third70
