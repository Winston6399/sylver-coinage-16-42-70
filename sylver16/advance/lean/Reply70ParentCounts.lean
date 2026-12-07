import Costs
namespace Sylver.Reply70ParentCounts
open Advance

def data (x y z t i : Int) : Int :=
  if i=0 then 0 else if i=1 then 105 else if i=2 then 42+8*x else if i=3 then 35
  else if i=4 then 84+8*y else if i=5 then 21+8*z else if i=6 then 70 else 63+8*t

def closed (w : Int → Int) : Prop :=
  ∀ i : Int, 0≤i → i<8 → ∀ j : Int, 0≤j → j<8 → w ((i+j)%8)≤w i+w j

def box (x y z t : Int) : Prop :=
  0≤x ∧ x≤21 ∧ 0≤y ∧ y≤7 ∧ 1≤z ∧ z≤28 ∧ 0≤t ∧ t≤14

def constraints (x y z t : Int) : Prop :=
  y≤2*x ∧ t≤7+y ∧ x≤7+t ∧ x≤14+y ∧ x≤2*z ∧ t≤x+z ∧
  y≤z+t ∧ z≤21+y ∧ z≤7+x ∧ z≤14+t

set_option maxHeartbeats 2000000 in
theorem omit21 {x y z t : Int} (b : box x y z t) :
    closed (data x y z t) ↔ constraints x y z t := by
  rcases b with ⟨_,_,_,_,_,_,_,_⟩
  constructor
  · intro f
    have c1:=f 1 (by decide) (by decide) 4 (by decide) (by decide)
    have c2:=f 2 (by decide) (by decide) 2 (by decide) (by decide)
    have c3:=f 2 (by decide) (by decide) 3 (by decide) (by decide)
    have c4:=f 2 (by decide) (by decide) 5 (by decide) (by decide)
    have c5:=f 3 (by decide) (by decide) 4 (by decide) (by decide)
    have c6:=f 3 (by decide) (by decide) 7 (by decide) (by decide)
    have c7:=f 4 (by decide) (by decide) 6 (by decide) (by decide)
    have c8:=f 5 (by decide) (by decide) 5 (by decide) (by decide)
    have c9:=f 5 (by decide) (by decide) 7 (by decide) (by decide)
    have c10:=f 6 (by decide) (by decide) 7 (by decide) (by decide)
    simp [data] at c1 c2 c3 c4 c5 c6 c7 c8 c9 c10
    unfold constraints; omega
  · rintro ⟨_,_,_,_,_,_,_,_,_,_⟩ i a b j c d
    rcases eight_cases a b with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
      rcases eight_cases c d with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> simp [data] <;> omega

def data35 (u v i : Int) : Int :=
  if i=0 then 0 else if i=1 then 105 else if i=2 then 42 else if i=3 then 35+8*u
  else if i=4 then 84 else if i=5 then 21 else if i=6 then 70+8*v else 63

set_option maxHeartbeats 1500000 in
theorem omit35 {u v : Int} (a : 1≤u) (b : u≤14) (c : 0≤v) (d : v≤7) :
    closed (data35 u v) ↔ v≤2*u ∧ u≤7+v := by
  constructor
  · intro f
    have first:=f 3 (by decide) (by decide) 3 (by decide) (by decide)
    have second:=f 5 (by decide) (by decide) 6 (by decide) (by decide)
    simp [data35] at first second; omega
  · rintro ⟨_,_⟩ i p q j r s
    rcases eight_cases p q with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
      rcases eight_cases r s with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> simp [data35] <;> omega

def lower (x y t : Nat) := max 1 (max ((x+1)/2) (max (t-x) (y-t)))
def upper (x y t : Nat) := min 28 (min (21+y) (min (7+x) (14+t)))
def countZ (x y t : Nat) :=
  if y≤2*x ∧ t≤7+y ∧ x≤7+t ∧ x≤14+y then upper x y t+1-lower x y t else 0

theorem interval {x y z t : Nat} (h : y≤2*x ∧ t≤7+y ∧ x≤7+t ∧ x≤14+y) :
   (1≤z ∧ z≤28 ∧ constraints x y z t) ↔ lower x y t≤z ∧ z≤upper x y t := by
  unfold constraints lower upper
  omega

def count21 := ((List.range 22).map fun x =>
  ((List.range 8).map fun y => ((List.range 15).map (countZ x y)).sum).sum).sum
def count35 := ((List.range 14).map fun j =>
  min 7 (2*(j+1))+1-((j+1)-7)).sum

set_option maxRecDepth 10000 in
theorem exact_counts : count21=11428 ∧ count35=75 ∧ count21+count35=11503 := by decide +kernel
end Sylver.Reply70ParentCounts
#print axioms Sylver.Reply70ParentCounts.omit21
#print axioms Sylver.Reply70ParentCounts.omit35
#print axioms Sylver.Reply70ParentCounts.exact_counts
