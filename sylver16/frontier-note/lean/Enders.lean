import Sylver
namespace Sylver

def legal (S : Int → Prop) (m : Int) := 2≤m ∧ ¬S m
def adjoin (S : Int → Prop) (m n : Int) := ∃ k : Nat, ∃ z, S z ∧ n=z+↑k*m
def ender (S : Int → Prop) (F : Int) := ∀ m, legal S m → m<F → adjoin S m F

structure MonoidRules (S : Int → Prop) : Prop where
  zero : S 0
  nonneg : ∀ {z}, S z → 0≤z
  add : ∀ {z w}, S z → S w → S (z+w)

theorem rep_rules {C : List Int} (pos : ∀ c ∈ C, (0:Int)≤c) :
    MonoidRules (Rep C) where
  zero := .zero
  nonneg := by
    intro z h
    induction h with
    | zero => omega
    | step _ hc ih => have := pos _ hc; omega
  add := addRep

theorem ender_iff_sym {S : Int → Prop} {F : Int} (M : MonoidRules S)
    (G : greatestGap S F) (odd : F%2=1) (big : 2≤F) :
    ender S F ↔ symmetric S F := by
  constructor
  · intro e n
    constructor
    · intro hn hc
      have := M.add hn hc
      exact G.1 ((show n+(F-n)=F by omega) ▸ this)
    · intro hc
      apply Classical.byContradiction
      intro hn
      have h₁ : 0<n := by
        apply Classical.byContradiction
        intro h
        by_cases hh : n=0
        · exact hn (hh ▸ M.zero)
        · exact hc (G.2 _ (by omega))
      have h₂ : 0<F-n := by
        apply Classical.byContradiction
        intro h
        by_cases hh : F-n=0
        · exact hc (hh ▸ M.zero)
        · exact hn (G.2 _ (by omega))
      let m := max n (F-n)
      have hm : m=n ∨ m=F-n := by dsimp [m]; omega
      have half : F<2*m := by dsimp [m]; omega
      have lm : legal S m := ⟨by omega,by rcases hm with h|h <;> simp_all⟩
      obtain ⟨k,z,hz,hk⟩ := e m lm (by omega)
      have hz₀ := M.nonneg hz
      cases k with
      | zero => simp at hk; exact G.1 (hk ▸ hz)
      | succ k =>
        cases k with
        | zero =>
          simp at hk
          rcases hm with h|h
          · exact hc ((show z=F-n by omega) ▸ hz)
          · exact hn ((show z=n by omega) ▸ hz)
        | succ k =>
          have hmul := Int.mul_nonneg (Int.natCast_nonneg k) (show 0≤m by omega)
          simp [Int.natCast_succ,Int.add_mul] at hk
          omega
  · intro sym m hm _
    have h : S (F-m) := by
      apply Classical.byContradiction
      intro h
      exact hm.2 ((sym m).2 h)
    exact ⟨1,F-m,h,by simp⟩

theorem rep_congr {A B : List Int} (h : ∀ c, c ∈ A ↔ c ∈ B) :
    Rep A = Rep B := by
  have incl {C D : List Int} (i : ∀ c ∈ C, c ∈ D) {n} (p : Rep C n) : Rep D n := by
    induction p with
    | zero => exact .zero
    | step _ hc ih => exact .step ih (i _ hc)
  funext n
  exact propext ⟨incl (fun c hc => (h c).1 hc),incl (fun c hc => (h c).2 hc)⟩

theorem arithmetic_ender (u q s : Int) (up : 0<u) (qp : 0<q) (sp : 3≤s)
    (uo : u%2=1) (qo : q%2=1) (so : s%2=1) :
    let x := min q s
    let k := (max q s - x)/2
    let a := small u x
    let b := smallOdd a k
    let F := 3*s+4*(max (2*a) (x+2*b)-4)
    greatestGap (Rep [16,8*u,4*q,s]) F ∧
      (¬ender (Rep [16,8*u,4*q,s]) F ↔ k%2=1 ∧ k<min u (min q s)) := by
  dsimp only
  let x := min q s
  let k := (max q s - x)/2
  let a := small u x
  let b := smallOdd a k
  let f := max (2*a) (x+2*b)-4
  change greatestGap _ (3*s+4*f) ∧ (¬ender (Rep [16,8*u,4*q,s]) (3*s+4*f) ↔ k%2=1 ∧ k<min u x)
  have cases' : (q=x ∧ s=x+2*k) ∨ (s=x ∧ q=x+2*k) := by dsimp [x,k]; omega
  have xo : x%2=1 := by omega
  have xp : 0<x := by omega
  have kp : 0≤k := by dsimp [k,x]; omega
  have ca : a=u ∨ a=x := by dsimp [a,small]; omega
  have cb : b=a ∨ (b=k ∧ k%2=1) := by dsimp [b,smallOdd]; split <;> omega
  have ax : a≤x := by dsimp [a,small]; omega
  have ba : b≤a := by dsimp [b,smallOdd]; split <;> omega
  have ao : a%2=1 := by omega
  have bo : b%2=1 := by omega
  have bp : 0<b := by omega
  have hf : -1≤f := by dsimp [f]; omega
  have H : Rep [4,2*u,q,s] = rows x a b := by
    have hc : Rep [4,2*u,q,s] = Rep (core u x k) := by
      apply rep_congr
      intro c
      simp only [core,List.mem_cons,List.not_mem_nil,or_false]
      rcases cases' with ⟨h,h'⟩|⟨h,h'⟩ <;> rw [h,h'] <;> simp [or_comm]
    rw [hc]
    funext n
    exact propext (row_description u x k uo xo up xp kp n)
  have T : Rep [16,8*u,4*q,s] = fourRows (rows x a b) s := by
    rw [←H]; funext n; exact propext (lift_repr u q s n)
  have g : greatestGap (Rep [16,8*u,4*q,s]) (3*s+4*f) := by
    rw [T]; exact lift_gap so (by omega) (row_gap x a b xo ao bo (by omega) bp ax)
  refine ⟨g,?_⟩
  have rules : MonoidRules (Rep [16,8*u,4*q,s]) := by
    apply rep_rules
    intro c hc
    simp at hc; omega
  rw [ender_iff_sym rules g (by omega) (by omega),T,lift_symmetry so,
      row_symmetry x a b xo ao bo bp ba ax]
  dsimp [b,smallOdd,a,small]; split <;> omega

end Sylver
