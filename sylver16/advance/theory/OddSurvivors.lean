import Std

namespace OddFourth

/-- The two possible residues of the smaller odd generator modulo four. -/
def redundant (u x y : Int) : Prop :=
  (0 ≤ y-x ∧ (y-x)%4=0 ∧ ((y-x)%8=0 ∨ 4*min u x ≤ y-x)) ∨
  (0 ≤ y-3*x ∧ (y-3*x)%4=0 ∧ ((y-3*x)%8=0 ∨ 4*min u x ≤ y-3*x))

def exceptional (u x y : Int) := 3*y=5*x ∧ x≤u

/-- Semigroup classification expressed with the odd coins in ascending order. -/
def survives (u q s : Int) : Prop :=
  let x := min q s
  let y := max q s
  ¬redundant u x y ∧ ¬exceptional u x y

def fringe (d u a : Int) : Prop := ∃ l : Int, d=4*l ∧ 0<l ∧ l%2=1 ∧ l<u ∧ l<a

theorem fringe_iff (d u a : Int) :
    fringe d u a ↔ 0<d ∧ d%8=4 ∧ d<4*u ∧ d<4*a := by
  constructor
  · rintro ⟨l,hl⟩
    omega
  · intro h
    exact ⟨d/4,by omega⟩

def central (u q s : Int) : Prop :=
  (s-3*q)%4=0 ∧ q<3*s ∧ s<3*q ∧ ¬exceptional u q s ∧ ¬exceptional u s q

private theorem ordered (u x y : Int) (xp : 0<x) (le : x≤y)
    (xo : x%2=1) (yo : y%2=1) :
    (¬redundant u x y ∧ ¬exceptional u x y) ↔
    central u x y ∨ fringe (y-x) u x ∨ fringe (y-3*x) u x := by
  have rev : ¬exceptional u y x := by unfold exceptional; omega
  have lo : x<3*y := by omega
  by_cases same : (y-x)%4=0
  · have opp : (y-3*x)%4≠0 := by omega
    have nf : ¬fringe (y-3*x) u x := by rw [fringe_iff]; omega
    have ex : ¬exceptional u x y := by unfold exceptional; omega
    simp [central, redundant, same, opp, rev, nf, ex, fringe_iff]
    omega
  · have opp : (y-3*x)%4=0 := by omega
    have nf : ¬fringe (y-x) u x := by rw [fringe_iff]; omega
    by_cases os : y<3*x
    · have nf' : ¬fringe (y-3*x) u x := by rw [fringe_iff]; omega
      simp [central, redundant,same,opp,nf,nf',rev,lo,os, show ¬3*x≤y by omega]
    · have ex : ¬exceptional u x y := by unfold exceptional; omega
      simp [central, redundant,same,opp,nf,ex,rev,lo,os,fringe_iff]
      omega

private theorem central_swap (u q s : Int) : central u q s ↔ central u s q := by
  unfold central
  have h : (s-3*q)%4=0 ↔ (q-3*s)%4=0 := by omega
  rw [h]
  simp [and_comm, and_left_comm, and_assoc]

/-- The central progression and the four disjoint outer sets. -/
theorem decomposition (u q s : Int) (_up : 0<u) (qp : 0<q) (sp : 0<s)
    (qo : q%2=1) (so : s%2=1) :
    survives u q s ↔ central u q s ∨ fringe (s-q) u q ∨ fringe (q-s) u s ∨
      fringe (s-3*q) u q ∨ fringe (q-3*s) u s := by
  unfold survives
  by_cases order : q≤s
  · rw [Int.min_eq_left order, Int.max_eq_right order,ordered u q s qp order qo so]
    have h : ¬fringe (q-s) u s := by rw [fringe_iff]; omega
    have h' : ¬fringe (q-3*s) u s := by rw [fringe_iff]; omega
    simp [h,h']
  · have le : s≤q := by omega
    rw [Int.min_eq_right le, Int.max_eq_left le,ordered u s q sp le so qo,central_swap u s q]
    have h : ¬fringe (s-q) u q := by rw [fringe_iff]; omega
    have h' : ¬fringe (s-3*q) u q := by rw [fringe_iff]; omega
    simp [h,h']

theorem central_progression (u q s : Int) :
    central u q s ↔ (∃ j : Int, 1≤j ∧ 3*j<2*q ∧ s=3*q-4*j) ∧
      ¬exceptional u q s ∧ ¬exceptional u s q := by
  constructor
  · rintro ⟨mod',lo,hi,ex₁,ex₂⟩
    exact ⟨⟨(3*q-s)/4,by omega⟩,ex₁,ex₂⟩
  · rintro ⟨⟨j,hj⟩,ex₁,ex₂⟩
    exact ⟨by omega, by omega, by omega, ex₁, ex₂⟩

theorem universal_ratio (u q s : Int) (up : 0<u) (qp : 0<q) (sp : 0<s)
    (qo : q%2=1) (so : s%2=1) (h : survives u q s) : q<7*s ∧ s<7*q := by
  have hh := (decomposition u q s up qp sp qo so).1 h
  simp only [central,fringe_iff] at hh
  omega

end OddFourth
