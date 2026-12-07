import TypeTwoCount

namespace Sylver.OpeningFamily
open TypeTwo
abbrev coins (m : Int) : List Int := [4,4*m+1,4*m+3]
def shape (m z : Int) := ray 0 z ∨ ray (4*m+1) z ∨ ray (8*m+2) z ∨ ray (4*m+3) z

theorem apery {m : Int} (hm : 1≤m) (z : Int) : Rep (coins m) z ↔ shape m z := by
  constructor
  · intro h
    induction h with
    | zero => exact Or.inl ⟨by omega,by decide⟩
    | @step n v _ hv ih =>
      simp [coins] at hv
      unfold shape ray at ih ⊢
      rcases hv with rfl|rfl|rfl <;> rcases ih with h|h|h|h <;> obtain ⟨_,_⟩:=h <;> omega
  · intro h
    have x : Rep (coins m) (4*m+1) := coin (by simp [coins])
    have y : Rep (coins m) (4*m+3) := coin (by simp [coins])
    have t : Rep (coins m) (8*m+2) := (show 4*m+1+(4*m+1)=8*m+2 by omega) ▸ addRep x x
    have four : (4:Int)∈coins m := by simp [coins]
    rcases h with h|h|h|h
    · exact rayRep four .zero h
    · exact rayRep four x h
    · exact rayRep four t h
    · exact rayRep four y h

def classes (m z : Int) := (z%4=0 ∧ 0≤z) ∨ (z%4=1 ∧ 4*m+1≤z) ∨
  (z%4=2 ∧ 8*m+2≤z) ∨ (z%4=3 ∧ 4*m+3≤z)

private theorem residue (z : Int) : z%4=0 ∨ z%4=1 ∨ z%4=2 ∨ z%4=3 := by omega

theorem by_classes {m : Int} (hm : 1≤m) (z : Int) : Rep (coins m) z ↔ classes m z := by
  rw [apery hm]; unfold classes shape ray; rcases residue z with h|h|h|h <;> omega

set_option maxHeartbeats 3000000 in
def data (m : Int) (hm : 1≤m) : Data where
  C := coins m
  pos := by intro v hv; simp [coins] at hv; omega
  a := 4*m-1
  F := 8*m-2
  apos := by omega
  af := by omega
  top := by
    constructor
    · rw [by_classes hm]; unfold classes; omega
    · intro z hz; rw [by_classes hm]; unfold classes; omega
  missing := by rw [by_classes hm]; unfold classes; omega
  maximal := by intro z hz; simp only [by_classes hm,classes]; rcases residue z with h|h|h|h <;> omega
  shift := by intro z hz; simp only [by_classes hm,classes]; rcases residue z with h|h|h|h <;> omega

def offsets (m u : Int) :=
  (2≤u ∧ u≤8*m-2 ∧ u%4=2) ∨ (1-4*m≤u ∧ u≤4*m-3 ∧ u%4=1)
def fixed (m d : Int) :=
  (0<d ∧ d≤8*m-2 ∧ d%4=2) ∨ (0<d ∧ d≤4*m-3 ∧ d%4=1 ∧ 4*m-1<3*d)
def menu (m q x : Int) :=
  (∃ d, x=4*d ∧ fixed m d) ∨ ∃ u, offsets m u ∧ (x=q+2*u ∨ x=2*(q+2*u))

theorem offsets_exact {m : Int} (hm : 1≤m) (u : Int) :
    u∈TypeTwo.offsets (data m hm) ↔ offsets m u := by
  rw [offset_spec]
  change (Rep (coins m) (8*m-2-u) ∧ ¬ Rep (coins m) ((8*m-2)-(4*m-1)-u)) ↔ _
  simp only [by_classes hm,classes,offsets]
  rcases residue u with h|h|h|h <;> omega

private theorem fixed_subset {m d : Int} (hm : 1≤m) (hd : 0<d)
    (gap : ¬Rep (coins m) d) (fail : ¬adjoin (Rep (coins m)) d (4*m-1)) : fixed m d := by
  have restore (t : Nat) (e : ray 0 (4*m-1-(t:Int)*d)) : False := by
    exact fail ⟨t,_,rayRep (by simp [coins]) .zero e,by omega⟩
  have one := restore 1
  have three := restore 3
  change ray 0 (4*m-1-1*d) → False at one
  change ray 0 (4*m-1-3*d) → False at three
  unfold ray at one three
  rw [by_classes hm] at gap
  unfold classes at gap
  unfold fixed
  rcases residue d with h|h|h|h
  · omega
  · right
    have cong : (4*m-1-3*d-0)%4=0 := by simp [Int.sub_emod,Int.mul_emod,h]
    refine ⟨hd,by omega,h,?_⟩
    apply Classical.byContradiction
    intro nh
    exact three ⟨by omega,cong⟩
  · left; exact ⟨hd,by omega,h⟩
  · have cong : (4*m-1-1*d-0)%4=0 := by simp [Int.sub_emod,h]
    exact False.elim (one ⟨by omega,cong⟩)

theorem exclude {m q : Int} (hm : 1≤m) (hq : 8*m-2<q) (odd : q%2=1)
    (tests : ∀ x, menu m q x → legal (E (data m hm) q) x → NPos (adjoin (E (data m hm) q) x)) :
    NPos (T (data m hm) q) := by
  apply TypeTwo.exclude (data m hm) hq odd
  intro x h
  apply tests
  rcases h with ⟨d,eq,pos,gap,fail⟩|⟨u,yes,no,eq⟩
  · left
    apply Exists.intro d ∘ And.intro eq
    apply fixed_subset hm pos gap
    simpa [data,c,show 8*m-2-(4*m-1)=4*m-1 by omega] using fail
  · right
    exact ⟨u,(offsets_exact hm u).1 ((offset_spec _ u).2 ⟨yes,no⟩),eq⟩

end Sylver.OpeningFamily
#print axioms Sylver.OpeningFamily.exclude
