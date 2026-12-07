import Enders
namespace Sylver.Advance

def idx (x n : Int) := (n%8*(x%8))%8
theorem idx_range (x n : Int) : 0≤idx x n ∧ idx x n<8 := by unfold idx; omega

theorem odd_cases {x : Int} (odd : x%2=1) :
    x%8=1 ∨ x%8=3 ∨ x%8=5 ∨ x%8=7 := by omega

theorem idx_eq {x n z : Int} (odd : x%2=1) :
    idx x n=idx x z ↔ (n-z)%8=0 := by
  unfold idx
  rcases odd_cases odd with h|h|h|h <;> rw [h] <;> omega

theorem idx_add (x n z : Int) (odd : x%2=1) :
    idx x (n+z)=(idx x n+idx x z)%8 := by
  unfold idx
  rcases odd_cases odd with h|h|h|h <;> rw [h] <;> omega

theorem idx_sub (x n z : Int) (odd : x%2=1) :
    idx x (n-z)=(idx x n-idx x z)%8 := by
  unfold idx
  rcases odd_cases odd with h|h|h|h <;> rw [h] <;> omega

theorem idx_parity (x n : Int) (odd : x%2=1) : idx x n%2=n%2 := by
  unfold idx; rcases odd_cases odd with h|h|h|h <;> rw [h] <;> omega

structure Model (coins : List Int) (x : Int) (W : Int → Int) : Prop where
  aligned : ∀ i, 0≤i → i<8 → idx x (W i)=i
  represented : ∀ i, 0≤i → i<8 → Rep coins (W i)
  origin : W 0=0
  stable : ∀ i, 0≤i → i<8 → ∀ c ∈ coins, W ((i+idx x c)%8)≤W i+c

theorem model_iff {coins : List Int} {x : Int} {W : Int → Int} (M : Model coins x W)
    (odd : x%2=1) (eight : (8:Int) ∈ coins) (n : Int) :
    Rep coins n ↔ W (idx x n)≤n := by
  constructor
  · intro hn
    induction hn with
    | zero => simp [idx,M.origin]
    | @step a c _ hc ih =>
      rw [idx_add _ _ _ odd]
      have := M.stable _ (idx_range x a).1 (idx_range x a).2 c hc
      omega
  · intro hn
    let w := W (idx x n)
    have ha := M.aligned _ (idx_range x n).1 (idx_range x n).2
    have hc : (n-w)%8=0 := (idx_eq odd).1 ha.symm
    have hr := M.represented _ (idx_range x n).1 (idx_range x n).2
    have eq : n=w+↑((n-w)/8).toNat*(8:Int) := by dsimp [w] at *; omega
    rw [eq]
    exact addRep hr (mulRep (coin eight) _)

def Sym (C : List Int) := ∃ F, greatestGap (Rep C) F ∧ symmetric (Rep C) F

theorem model_sym {C : List Int} {x : Int} {W : Int → Int} (M : Model C x W)
    (odd : x%2=1) (eight : (8:Int) ∈ C) (pos : ∀ c ∈ C, 0≤c) :
    Sym C ↔ ∃ j, 0≤j ∧ j<8 ∧ j%2=1 ∧
      ∀ i, 0≤i → i<8 → W i+W ((j-i)%8)=W j := by
  have atRow {n i : Int} (e : idx x n=i) : Rep C n ↔ W i≤n := by
    rw [model_iff M odd eight,e]
  have neg8 (n : Int) : idx x (n-8)=idx x n := (idx_eq odd).2 (by omega)
  constructor
  · rintro ⟨F,g,h⟩
    let j := idx x F
    have jr := idx_range x F
    have fg : W j=F+8 := by
      have lo : ¬W j≤F := fun z => g.1 ((atRow (n:=F) (i:=j) rfl).2 z)
      have hi := (atRow (n:=F+8) ((idx_eq odd).2 (by omega) : idx x (F+8)=j)).1
        (g.2 _ (by omega))
      change W j ≤ F+8 at hi
      have congr := (idx_eq odd).1 (M.aligned j jr.1 jr.2 : idx x (W j)=idx x F)
      omega
    have fo : F%2=1 := by
      by_cases e : F%2=1
      · exact e
      have B := h (F/2)
      rw [show F-F/2=F/2 by omega] at B
      exact False.elim (by by_cases p : Rep C (F/2) <;> simp_all)
    refine ⟨j,jr.1,jr.2,(idx_parity x F odd).trans fo,?_⟩
    intro i ip ib
    have atI := M.aligned i ip ib
    have ref : idx x (F-W i)=(j-i)%8 := by rw [idx_sub _ _ _ odd,atI]
    have r₁ := (h (W i)).1 (M.represented i ip ib)
    have low : ¬W ((j-i)%8)≤F-W i := fun z => r₁ ((atRow ref).2 z)
    have miss : ¬Rep C (W i-8) := fun z => (by have := (atRow ((neg8 _).trans atI)).1 z; omega)
    have other : Rep C (F-(W i-8)) := by
      apply Classical.byContradiction; intro h'; exact miss ((h _).2 h')
    have er : idx x (F-(W i-8))=(j-i)%8 := by rw [idx_sub _ _ _ odd,neg8,atI]
    have hi := (atRow er).1 other
    have congr := (idx_eq odd).1 (ref.trans (M.aligned _ (by omega) (by omega)).symm)
    omega
  · rintro ⟨j,jp,jb,_,pair⟩
    let F := W j-8
    have jf : idx x F=j := (neg8 _).trans (M.aligned _ jp jb)
    have reflect : symmetric (Rep C) F := by
      intro n
      have r := idx_range x n
      have eq := pair _ r.1 r.2
      have same := (idx_eq odd).1 (M.aligned _ r.1 r.2 : idx x (W (idx x n))=idx x n)
      rw [model_iff M odd eight,model_iff M odd eight,idx_sub _ _ _ odd,jf]
      dsimp [F]; omega
    refine ⟨F,⟨(fun z => by have := (atRow jf).1 z; dsimp [F] at *; omega),?_⟩,reflect⟩
    intro n hn
    apply (reflect n).2
    intro h
    have := (rep_rules pos).nonneg h
    omega
end Sylver.Advance
