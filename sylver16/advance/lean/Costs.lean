import ApModel
namespace Sylver.Advance

theorem eight_cases {i : Int} (a : 0≤i) (b : i<8) :
    i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 := by omega

def Good (C : List Int) (x n i : Int) := Rep C n ∧ idx x n=i%8

theorem plus {C : List Int} {x a b i j : Int} (odd : x%2=1)
    (pa : Good C x a i) (pb : Good C x b j) : Good C x (a+b) (i+j) :=
  ⟨addRep pa.1 pb.1,by rw [idx_add _ _ _ odd,pa.2,pb.2]; omega⟩

theorem least {C : List Int} {x a b i : Int} (pa : Good C x a i)
    (pb : Good C x b i) : Good C x (min a b) i := by
  by_cases h : a≤b
  · simpa [Int.min_eq_left h] using pa
  · simpa [Int.min_eq_right (by omega : b≤a)] using pb

structure Costs (C : List Int) (x a b t : Int) : Prop where
  odd : x%2=1
  positive : 0<x ∧ 0<a ∧ a≤4*x ∧ x≤b
  eight : (8:Int)∈C
  nonneg : ∀ v ∈ C, 0≤v
  hx : Good C x x 1
  ha : Good C x a 4
  hb : Good C x b t
  steps : ∀ z ∈ C, (idx x z=0 ∧ 0≤z) ∨ (idx x z=4 ∧ a≤z) ∨
                    (idx x z=1 ∧ x≤z) ∨ (idx x z=t ∧ b≤z)

theorem assemble {C : List Int} {x a b t : Int} (D : Costs C x a b t)
    (W : Int → Int) (zero : W 0=0)
    (built : ∀ i, 0≤i → i<8 → Good C x (W i) i)
    (edges : ∀ i, 0≤i → i<8 → W ((i+4)%8)≤W i+a ∧ W ((i+1)%8)≤W i+x ∧
                               W ((i+t)%8)≤W i+b) : Model C x W where
  aligned := fun i p q => by have := (built i p q).2; rwa [Int.emod_eq_of_lt p q] at this
  represented := fun i p q => (built i p q).1
  origin := zero
  stable := by
    intro i p q z hz
    obtain ⟨e,f,g⟩ := edges i p q
    rcases D.steps z hz with ⟨h,l⟩|⟨h,l⟩|⟨h,l⟩|⟨h,l⟩ <;> rw [h]
    · rw [Int.add_zero,Int.emod_eq_of_lt p q]; omega
    · omega
    · omega
    · omega
end Sylver.Advance
