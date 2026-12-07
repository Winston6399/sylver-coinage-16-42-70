import Costs
import SymmetricHalf

namespace Sylver.Reply70Diagonal
open Advance

def coins (a k : Int) : List Int := [8,3*a,5*a,a+8*k,2*a+8*k]
def W (a k i : Int) : Int :=
  if i=0 then 0 else if i=1 then a+8*k else if i=2 then 2*a+8*k else
  if i=3 then 3*a else if i=4 then 4*a+8*k else if i=5 then 5*a else
  if i=6 then 6*a else 7*a+8*k

private theorem pos {a k : Int} (ap : 1≤a) (kp : 0≤k) :
    ∀ c ∈ coins a k, 0≤c := by intro c hc; simp [coins] at hc; omega

private theorem rows {a k : Int} (odd : a%2=1) (ap : 1≤a) (kp : 0≤k) (lim : k≤a) :
    Advance.Model (coins a k) a (W a k) := by
  have align : ∀ i, 0≤i → i<8 → idx a (W a k i)=i := by
    intro i hi hb
    rcases eight_cases hi hb with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
      rcases odd_cases odd with h|h|h|h <;> simp [W,idx,h] <;> omega
  have c3 : Rep (coins a k) (3*a) := coin (by simp [coins])
  have c5 : Rep (coins a k) (5*a) := coin (by simp [coins])
  have c1 : Rep (coins a k) (a+8*k) := coin (by simp [coins])
  have c2 : Rep (coins a k) (2*a+8*k) := coin (by simp [coins])
  refine ⟨align,?_,by simp [W],?_⟩
  · intro i h b
    rcases eight_cases h b with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> simp [W]
    · exact .zero
    · exact c1
    · exact c2
    · exact c3
    · exact (show 3*a+(a+8*k)=4*a+8*k by omega) ▸ addRep c3 c1
    · exact c5
    · exact (show 3*a+3*a=6*a by omega) ▸ addRep c3 c3
    · exact (show 5*a+(2*a+8*k)=7*a+8*k by omega) ▸ addRep c5 c2
  · intro i hi hb c hc
    have i8 : idx a 8=0 := by simp [idx]
    have i3 := align 3 (by decide) (by decide)
    have i5 := align 5 (by decide) (by decide)
    have i1 := align 1 (by decide) (by decide)
    have i2 := align 2 (by decide) (by decide)
    simp [W] at i3 i5 i1 i2
    simp [coins] at hc
    rcases hc with rfl|rfl|rfl|rfl|rfl <;> simp only [i8,i3,i5,i1,i2] <;>
      rcases eight_cases hi hb with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> simp [W] <;> omega

set_option maxHeartbeats 1000000 in
theorem exact {a k : Int} (odd : a%2=1) (ap : 1≤a) (kp : 0≤k) (lim : k≤a) :
    greatestGap (Rep (coins a k)) (7*a+8*k-8) ∧ symmetric (Rep (coins a k)) (7*a+8*k-8) := by
  have m:=rows odd ap kp lim
  have eight : (8:Int)∈coins a k := by simp [coins]
  have at7 := m.aligned 7 (by decide) (by decide)
  have fidx : idx a (7*a+8*k-8)=7 := by
    have a7 : idx a (7*a+8*k)=7 := by simpa [W] using at7
    exact ((idx_eq odd).2 (show ((7*a+8*k-8)-(7*a+8*k))%8=0 by omega)).trans a7
  have g : greatestGap (Rep (coins a k)) (7*a+8*k-8) := by
    constructor
    · rw [model_iff m odd eight,fidx]; simp [W]; omega
    · intro n hn
      rw [model_iff m odd eight]
      have hb:=idx_range a n
      have eq := (idx_eq odd).1 (m.aligned _ hb.1 hb.2)
      have maxW : W a k (idx a n)≤7*a+8*k := by
        rcases eight_cases hb.1 hb.2 with h|h|h|h|h|h|h|h <;> rw [h] <;> simp [W] <;> omega
      omega
  have s : Advance.Sym (coins a k) := by
    apply (model_sym m odd eight (pos ap kp)).2
    refine ⟨7,by decide,by decide,by decide,?_⟩
    intro i hi hb
    rcases eight_cases hi hb with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> simp [W] <;> omega
  obtain ⟨f,top,sy⟩:=s
  have eq : f=7*a+8*k-8 := by
    apply Classical.byContradiction
    intro ne
    rcases (show f<7*a+8*k-8 ∨ 7*a+8*k-8<f by omega) with l|l
    · exact g.1 (top.2 _ l)
    · exact top.1 (g.2 _ l)
  exact ⟨g,eq ▸ sy⟩

theorem adjacent {a k n : Int} (odd : a%2=1) (ap : 1≤a) (kp : 0≤k) (lt : k<a) :
    (Rep (coins a k) n ∧ ¬Rep (coins a (k+1)) n) ↔
      n∈([a+8*k,2*a+8*k,4*a+8*k,7*a+8*k]:List Int) := by
  have m:=rows odd ap kp (by omega : k≤a)
  have next:=rows odd ap (by omega : 0≤k+1) (by omega : k+1≤a)
  have hb:=idx_range a n
  have cong := (idx_eq odd).1 (m.aligned _ hb.1 hb.2)
  rw [model_iff m odd (by simp [coins]),model_iff next odd (by simp [coins])]
  have a1:=m.aligned 1 (by decide) (by decide)
  have a2:=m.aligned 2 (by decide) (by decide)
  have a4:=m.aligned 4 (by decide) (by decide)
  have a7:=m.aligned 7 (by decide) (by decide)
  simp [W] at a1 a2 a4 a7
  constructor
  · intro h
    rcases eight_cases hb.1 hb.2 with e|e|e|e|e|e|e|e <;>
      rw [e] at h cong <;> simp [W] at h cong ⊢ <;> omega
  · intro h
    simp at h
    rcases h with rfl|rfl|rfl|rfl <;> simp [a1,a2,a4,a7,W] <;> omega

theorem large_odd_loses {a k t : Int} (odd : a%2=1) (ap : 2≤a) (kp : 0≤k)
    (lim : k≤a) (ot : t%2=1) (bound : 7*a+8*k-8<t) :
    NPos (adjoin (Rep ((coins a k).map (2*·))) t) := by
  obtain ⟨g,s⟩ := exact odd (by omega : 1≤a) kp lim
  exact SymmetricHalf.member_N (pos (by omega) kp) g s (by omega) ot (by omega) (g.2 _ bound)

end Sylver.Reply70Diagonal
#print axioms Sylver.Reply70Diagonal.exact
#print axioms Sylver.Reply70Diagonal.adjacent
#print axioms Sylver.Reply70Diagonal.large_odd_loses
