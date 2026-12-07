import FourGenerators
import OddSurvivors
namespace Sylver.Advance

private theorem bounded_gap {S : Int → Prop} (neg : ¬S (-1)) (m : Nat)
    (bound : ∀ n, (m:Int)≤n → S n) : ∃ f, greatestGap S f := by
  induction m with
  | zero => exact ⟨-1,neg,fun n h => bound n (by omega)⟩
  | succ k ih =>
    by_cases h : S k
    · apply ih; intro n hn
      by_cases eq : n=k
      · exact eq ▸ h
      · exact bound n (by omega)
    · exact ⟨k,h,fun n hn => bound n (by omega)⟩

private theorem unique_gap {S : Int → Prop} {a b : Int}
    (aa : greatestGap S a) (bb : greatestGap S b) : a=b := by
  by_cases h : a<b
  · exact False.elim (bb.1 (aa.2 _ h))
  by_cases h : b<a
  · exact False.elim (aa.1 (bb.2 _ h))
  omega

theorem redundant_iff {u x y : Int} (up : 0<u) (xp : 0<x) (uo : u%2=1)
    (xo : x%2=1) (yo : y%2=1) :
    Rep [8,4*u,x] y ↔ OddFourth.redundant u x y := by
  have B := base_costs up xp uo xo
  rw [model_iff (model1 B (by omega)) xo B.eight]
  unfold idx OddFourth.redundant
  rcases odd_cases xo with h|h|h|h <;> rcases odd_cases yo with k|k|k|k <;>
    rw [h,k] <;> simp [weights1] <;> omega

/-- The non-ender predicate on actual play, with the exact arithmetic list of exceptions. -/
theorem actual_criterion (u q s : Int) (up : 0<u) (qp : 0<q) (sp : 3≤s)
    (uo : u%2=1) (qo : q%2=1) (so : s%2=1) :
    ∃ F, greatestGap (Rep [16,8*u,2*q,s]) F ∧
      (¬ender (Rep [16,8*u,2*q,s]) F ↔ OddFourth.survives u q s) := by
  let x := min q s
  let y := max q s
  have xs : x=q ∧ y=s ∨ x=s ∧ y=q := by dsimp [x,y]; omega
  have xp : 0<x := by omega
  have xy : x≤y := by dsimp [x,y]; omega
  have xo : x%2=1 := by omega
  have yo : y%2=1 := by omega
  let H := Rep [8,4*u,x,y]
  have B := base_costs up xp uo xo
  obtain ⟨b,bg,_⟩ := (classification1 B (by omega)).2 rfl
  have rules : MonoidRules H := by
    apply rep_rules; intro c hc; simp at hc; omega
  have neg : ¬H (-1) := by intro h; have := rules.nonneg h; omega
  obtain ⟨f,fg⟩ := bounded_gap neg (b+1).toNat (by
    intro n hn; have mem := bg.2 n (by omega)
    change Rep ([8,4*u,x] ++ [y]) n
    rw [append_coin]; exact old_mem y mem)
  have ff : -1≤f := by
    by_cases h : f < -1
    · exact False.elim (neg (fg.2 _ h))
    · omega
  have perm : Rep [8,4*u,q,s]=H := by
    apply rep_congr; intro c; simp at ⊢
    rcases xs with ⟨a,b⟩|⟨a,b⟩ <;> rw [a,b] <;> simp [or_comm]
  have lift : Rep [16,8*u,2*q,s]=twoRows H s := by
    have e := double_repr [8,4*u,q] s
    simp only [List.map_cons,List.map_nil,List.cons_append,List.nil_append] at e
    rw [show (2:Int)*8=16 by decide,show 2*(4*u)=8*u by omega,perm] at e
    exact e
  let F := s+2*f
  have gg : greatestGap (Rep [16,8*u,2*q,s]) F := by rw [lift]; exact two_gap so (by omega) fg
  refine ⟨F,gg,?_⟩
  have eq : Sym [8,4*u,x,y] ↔ symmetric H f :=
    ⟨fun ⟨k,g,h⟩ => (unique_gap g fg) ▸ h,fun h => ⟨f,fg,h⟩⟩
  have rs : MonoidRules (Rep [16,8*u,2*q,s]) := by
    apply rep_rules; intro c hc; simp at hc; omega
  have ee : ender (Rep [16,8*u,2*q,s]) F ↔ symmetric H f := by
    by_cases big : 2≤F
    · rw [ender_iff_sym rs gg (by dsimp [F]; omega) big,lift,two_sym so]
    · have one : F=1 := by dsimp [F] at *; omega
      have minus : f = -1 := by dsimp [F] at one; omega
      constructor
      · intro _ n
        constructor
        · intro hn hc; have := rules.nonneg hn; have := rules.nonneg hc; omega
        · intro hh
          by_cases h : f<n
          · exact fg.2 n h
          · exact False.elim (hh (fg.2 _ (by omega)))
      · intro _ m hm h; have := hm.1; omega
  rw [ee,←eq,four_generator_classification u x y up xp xy uo xo yo,
      redundant_iff up xp uo xo yo]
  change (¬(OddFourth.redundant u x y ∨ _)) ↔
    ¬OddFourth.redundant u x y ∧ ¬OddFourth.exceptional u x y
  have ex : (∃ h : Int, 0<h ∧ h%2=1 ∧ x=3*h ∧ y=5*h ∧ x≤u) ↔ OddFourth.exceptional u x y := by
    unfold OddFourth.exceptional
    constructor
    · rintro ⟨h,_,_,_,_,_⟩; omega
    · intro h; exact ⟨x/3,by omega,by omega,by omega,by omega,by omega⟩
  rw [ex,not_or]
end Sylver.Advance
