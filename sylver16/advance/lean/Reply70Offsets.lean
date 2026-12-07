import Reply70Pairs

namespace Sylver.Reply70Offsets
open SymmetricMax Reply70Pairs

/-- The larger number is already present if the positive half-distance
belongs to the half-monoid. -/
private theorem filled {C : List Int} {x y : Int} (eq : y=x+2*((y-x)/2))
    (mem : Rep C ((y-x)/2)) : adjoin (Rep (C.map (2*·))) x y := by
  exact ⟨1,2*((y-x)/2),(SymmetricHalf.doubled C _).2 ⟨_,mem,rfl⟩,by omega⟩

theorem forward {C : List Int} {x y : Int} (ox : x%2=1) (oy : y%2=1)
    (w : wins (adjoin (Rep (C.map (2*·))) x) y) : ¬Rep C ((y-x)/2) :=
  fun h => w.1.2 (filled (by omega) h)

theorem backward {C : List Int} {x y : Int} (pos : ∀ c∈C,0≤c)
    (ox : x%2=1) (oy : y%2=1) (n : NPos (adjoin (Rep (C.map (2*·))) y))
    (w : wins (adjoin (Rep (C.map (2*·))) x) y) : ¬Rep C ((x-y)/2) := by
  intro h
  have gen := filled (C:=C) (x:=y) (y:=x) (by omega) h
  have baseRules : MonoidRules (Rep (C.map (2*·))) := by
    apply rep_rules
    intro v hv
    obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hv
    have := pos c hc
    omega
  have rule := adjoin_rules baseRules (m:=y) (by have := w.1.1; omega)
  have p := w.2
  rw [shift_comm,absorbed rule gen] at p
  exact incompatibleP p n

private abbrev C70 : List Int := [8,21,35]
private theorem model : Rep C70 = fun n => Model.member 159077798240416743839795969790 97 n=true := by
  apply Model.exact_model (d:=8)
  · intro c hc; simp [C70] at hc; omega
  · decide
  · decide +kernel

private theorem gap : greatestGap (Rep C70) 97 := by
  rw [model]; exact Model.gap_sound (by decide +kernel)

private theorem highN {q : Int} (big : 97<q) (odd : q%2=1) : NPos (adjoin board q) := by
  apply SymmetricHalf.member_N (C:=C70) (F:=97) (by intro c hc; simp [C70] at hc; omega)
    gap _ (by decide) odd (by omega) (gap.2 _ big)
  rw [model]
  exact (Model.sym_sound (g:=159077798240416743839795969790) (L:=97) (F:=97)
    (by decide +kernel)).2 (by decide +kernel)

def offsets : List Int := ((List.range 98).map Int.ofNat).filter
  (fun d => !Model.member 159077798240416743839795969790 97 d)
theorem count : offsets.length=49 := by decide +kernel

private theorem positive_gap {d : Int} (lo : 0≤d) (h : ¬Rep C70 d) : d∈offsets := by
  have bound : d≤97 := by apply Classical.byContradiction; intro hi; exact h (gap.2 _ (by omega))
  apply List.mem_filter.mpr
  refine ⟨List.mem_map.mpr ⟨d.toNat,List.mem_range.mpr (by omega),by change (d.toNat:Int)=d; omega⟩,?_⟩
  rw [model] at h
  simpa using h

theorem distance {t q : Int} (ot : t%2=1) (oq : q%2=1)
    (nq : NPos (adjoin board q)) (w : wins (adjoin board t) q) :
    ((max t q - min t q)/2)∈offsets := by
  by_cases le : t≤q
  · rw [Int.max_eq_right le,Int.min_eq_left le]
    exact positive_gap (by omega) (forward (C:=C70) ot oq w)
  · have e : q≤t := by omega
    rw [Int.max_eq_left e,Int.min_eq_right e]
    exact positive_gap (by omega) (backward (C:=C70)
      (by intro c hc; simp [C70] at hc; omega) ot oq nq w)

theorem high_distance {t q : Int} (ot : t%2=1) (oq : q%2=1)
    (hq : 97<q) (w : wins (adjoin board t) q) :
    ((max t q-min t q)/2)∈offsets := distance ot oq (highN hq oq) w

end Sylver.Reply70Offsets
#print axioms Sylver.Reply70Offsets.high_distance
