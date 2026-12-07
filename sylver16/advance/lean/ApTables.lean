import Costs
namespace Sylver.Advance
set_option maxHeartbeats 1000000
def weights1 (x a _b : Int) : Int → Int
  | 0 => (0)
  | 1 => (x)
  | 2 => (x+x)
  | 3 => (x+x+x)
  | 4 => (a)
  | 5 => (a+x)
  | 6 => (a+x+x)
  | _ => (a+x+x+x)
theorem model1 {C : List Int} {x a b : Int} (D : Costs C x a b 1) (cap : b≤x) : Model C x (weights1 x a b) := by
  have goodZero : Good C x 0 0 := ⟨.zero,by simp [idx]⟩
  apply assemble D _ rfl
  · intro i ip ib
    rcases eight_cases (i:=i) (by omega) (by omega) with h|h|h|h|h|h|h|h <;> subst i
    · exact goodZero
    · exact D.hx
    · exact (plus D.odd D.hx D.hx)
    · exact (plus D.odd (plus D.odd D.hx D.hx) D.hx)
    · exact D.ha
    · exact (plus D.odd D.ha D.hx)
    · exact (plus D.odd (plus D.odd D.ha D.hx) D.hx)
    · exact (plus D.odd (plus D.odd (plus D.odd D.ha D.hx) D.hx) D.hx)
  · intro i ip ib
    obtain ⟨xp,ap,ax,xb⟩ := D.positive
    rcases eight_cases (i:=i) (by omega) (by omega) with h|h|h|h|h|h|h|h <;> subst i <;> simp [weights1] <;> omega
theorem classification1 {C : List Int} {x a b : Int} (D : Costs C x a b 1) (cap : b≤x) : Sym C ↔ b=x := by
  rw [model_sym (model1 D cap) D.odd D.eight D.nonneg]
  obtain ⟨xp,ap,ax,xb⟩ := D.positive
  constructor
  · rintro ⟨j,jp,jb,jo,h⟩
    have p1 := h 1 (by decide) (by decide)
    have p2 := h 2 (by decide) (by decide)
    have p3 := h 3 (by decide) (by decide)
    have p4 := h 4 (by decide) (by decide)
    have p5 := h 5 (by decide) (by decide)
    have p6 := h 6 (by decide) (by decide)
    have p7 := h 7 (by decide) (by decide)
    have js : j=1 ∨ j=3 ∨ j=5 ∨ j=7 := by omega
    rcases js with h|h|h|h <;> subst j <;>
      simp [weights1] at p1 p2 p3 p4 p5 p6 p7 <;> omega
  · intro eq
    refine ⟨7,by decide,by decide,by decide,?_⟩
    intro i ip ib
    rcases eight_cases (i:=i) (by omega) (by omega) with h|h|h|h|h|h|h|h <;> subst i <;> simp [weights1] <;> omega
def weights3 (x a b : Int) : Int → Int
  | 0 => (0)
  | 1 => (x)
  | 2 => (x+x)
  | 3 => (b)
  | 4 => (min (a) (b+x))
  | 5 => (min (a+x) (b+x+x))
  | 6 => (min (a+x+x) (b+b))
  | _ => (min (a+b) (b+b+x))
theorem model3 {C : List Int} {x a b : Int} (D : Costs C x a b 3) (cap : b≤3*x) : Model C x (weights3 x a b) := by
  have goodZero : Good C x 0 0 := ⟨.zero,by simp [idx]⟩
  apply assemble D _ rfl
  · intro i ip ib
    rcases eight_cases (i:=i) (by omega) (by omega) with h|h|h|h|h|h|h|h <;> subst i
    · exact goodZero
    · exact D.hx
    · exact (plus D.odd D.hx D.hx)
    · exact D.hb
    · exact (least D.ha (plus D.odd D.hb D.hx))
    · exact (least (plus D.odd D.ha D.hx) (plus D.odd (plus D.odd D.hb D.hx) D.hx))
    · exact (least (plus D.odd (plus D.odd D.ha D.hx) D.hx) (plus D.odd D.hb D.hb))
    · exact (least (plus D.odd D.ha D.hb) (plus D.odd (plus D.odd D.hb D.hb) D.hx))
  · intro i ip ib
    obtain ⟨xp,ap,ax,xb⟩ := D.positive
    rcases eight_cases (i:=i) (by omega) (by omega) with h|h|h|h|h|h|h|h <;> subst i <;> simp [weights3] <;> omega
theorem classification3 {C : List Int} {x a b : Int} (D : Costs C x a b 3) (cap : b≤3*x) : Sym C ↔ b=3*x := by
  rw [model_sym (model3 D cap) D.odd D.eight D.nonneg]
  obtain ⟨xp,ap,ax,xb⟩ := D.positive
  constructor
  · rintro ⟨j,jp,jb,jo,h⟩
    have p1 := h 1 (by decide) (by decide)
    have p2 := h 2 (by decide) (by decide)
    have p3 := h 3 (by decide) (by decide)
    have p4 := h 4 (by decide) (by decide)
    have p5 := h 5 (by decide) (by decide)
    have p6 := h 6 (by decide) (by decide)
    have p7 := h 7 (by decide) (by decide)
    have js : j=1 ∨ j=3 ∨ j=5 ∨ j=7 := by omega
    rcases js with h|h|h|h <;> subst j <;>
      simp [weights3] at p1 p2 p3 p4 p5 p6 p7 <;> omega
  · intro eq
    refine ⟨7,by decide,by decide,by decide,?_⟩
    intro i ip ib
    rcases eight_cases (i:=i) (by omega) (by omega) with h|h|h|h|h|h|h|h <;> subst i <;> simp [weights3] <;> omega
def weights5 (x a b : Int) : Int → Int
  | 0 => (0)
  | 1 => (x)
  | 2 => (x+x)
  | 3 => (x+x+x)
  | 4 => (a)
  | 5 => (b)
  | 6 => (b+x)
  | _ => (b+x+x)
theorem model5 {C : List Int} {x a b : Int} (D : Costs C x a b 5) (cap : b≤a+x) : Model C x (weights5 x a b) := by
  have goodZero : Good C x 0 0 := ⟨.zero,by simp [idx]⟩
  apply assemble D _ rfl
  · intro i ip ib
    rcases eight_cases (i:=i) (by omega) (by omega) with h|h|h|h|h|h|h|h <;> subst i
    · exact goodZero
    · exact D.hx
    · exact (plus D.odd D.hx D.hx)
    · exact (plus D.odd (plus D.odd D.hx D.hx) D.hx)
    · exact D.ha
    · exact D.hb
    · exact (plus D.odd D.hb D.hx)
    · exact (plus D.odd (plus D.odd D.hb D.hx) D.hx)
  · intro i ip ib
    obtain ⟨xp,ap,ax,xb⟩ := D.positive
    rcases eight_cases (i:=i) (by omega) (by omega) with h|h|h|h|h|h|h|h <;> subst i <;> simp [weights5] <;> omega
theorem classification5 {C : List Int} {x a b : Int} (D : Costs C x a b 5) (cap : b≤a+x) : Sym C ↔ b=a+x := by
  rw [model_sym (model5 D cap) D.odd D.eight D.nonneg]
  obtain ⟨xp,ap,ax,xb⟩ := D.positive
  constructor
  · rintro ⟨j,jp,jb,jo,h⟩
    have p1 := h 1 (by decide) (by decide)
    have p2 := h 2 (by decide) (by decide)
    have p3 := h 3 (by decide) (by decide)
    have p4 := h 4 (by decide) (by decide)
    have p5 := h 5 (by decide) (by decide)
    have p6 := h 6 (by decide) (by decide)
    have p7 := h 7 (by decide) (by decide)
    have js : j=1 ∨ j=3 ∨ j=5 ∨ j=7 := by omega
    rcases js with h|h|h|h <;> subst j <;>
      simp [weights5] at p1 p2 p3 p4 p5 p6 p7 <;> omega
  · intro eq
    refine ⟨7,by decide,by decide,by decide,?_⟩
    intro i ip ib
    rcases eight_cases (i:=i) (by omega) (by omega) with h|h|h|h|h|h|h|h <;> subst i <;> simp [weights5] <;> omega
def weights7 (x a b : Int) : Int → Int
  | 0 => (0)
  | 1 => (x)
  | 2 => (x+x)
  | 3 => (min (x+x+x) (a+b))
  | 4 => (a)
  | 5 => (min (a+x) (b+b+b))
  | 6 => (min (a+x+x) (b+b))
  | _ => (b)
theorem model7 {C : List Int} {x a b : Int} (D : Costs C x a b 7) (cap : b≤a+3*x) : Model C x (weights7 x a b) := by
  have goodZero : Good C x 0 0 := ⟨.zero,by simp [idx]⟩
  apply assemble D _ rfl
  · intro i ip ib
    rcases eight_cases (i:=i) (by omega) (by omega) with h|h|h|h|h|h|h|h <;> subst i
    · exact goodZero
    · exact D.hx
    · exact (plus D.odd D.hx D.hx)
    · exact (least (plus D.odd (plus D.odd D.hx D.hx) D.hx) (plus D.odd D.ha D.hb))
    · exact D.ha
    · exact (least (plus D.odd D.ha D.hx) (plus D.odd (plus D.odd D.hb D.hb) D.hb))
    · exact (least (plus D.odd (plus D.odd D.ha D.hx) D.hx) (plus D.odd D.hb D.hb))
    · exact D.hb
  · intro i ip ib
    obtain ⟨xp,ap,ax,xb⟩ := D.positive
    rcases eight_cases (i:=i) (by omega) (by omega) with h|h|h|h|h|h|h|h <;> subst i <;> simp [weights7] <;> omega
theorem classification7 {C : List Int} {x a b : Int} (D : Costs C x a b 7) (cap : b≤a+3*x) : Sym C ↔ b=a+3*x ∨ (a=4*x ∧ 3*b=5*x) := by
  rw [model_sym (model7 D cap) D.odd D.eight D.nonneg]
  obtain ⟨xp,ap,ax,xb⟩ := D.positive
  constructor
  · rintro ⟨j,jp,jb,jo,h⟩
    have p1 := h 1 (by decide) (by decide)
    have p2 := h 2 (by decide) (by decide)
    have p3 := h 3 (by decide) (by decide)
    have p4 := h 4 (by decide) (by decide)
    have p5 := h 5 (by decide) (by decide)
    have p6 := h 6 (by decide) (by decide)
    have p7 := h 7 (by decide) (by decide)
    have js : j=1 ∨ j=3 ∨ j=5 ∨ j=7 := by omega
    rcases js with h|h|h|h <;> subst j <;>
      simp [weights7] at p1 p2 p3 p4 p5 p6 p7 <;> omega
  · intro eq
    rcases eq with eq|⟨eq,eq'⟩
    · refine ⟨7,by decide,by decide,by decide,?_⟩
      intro i ip ib
      rcases eight_cases (i:=i) (by omega) (by omega) with h|h|h|h|h|h|h|h <;> subst i <;> simp [weights7] <;> omega
    · refine ⟨5,by decide,by decide,by decide,?_⟩
      intro i ip ib
      rcases eight_cases (i:=i) (by omega) (by omega) with h|h|h|h|h|h|h|h <;> subst i <;> simp [weights7] <;> omega
end Sylver.Advance
