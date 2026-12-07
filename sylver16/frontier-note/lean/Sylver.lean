import Std

namespace Sylver

/-- Nonnegative sums of the named integer generators. -/
inductive Rep (coins : List Int) : Int → Prop where
  | zero : Rep coins 0
  | step {n c} : Rep coins n → c ∈ coins → Rep coins (n+c)

theorem coin {C : List Int} {c : Int} (h : c ∈ C) : Rep C c := by
  simpa using Rep.step (.zero (coins := C)) h

theorem addRep {C : List Int} {a b : Int} (ha : Rep C a) (hb : Rep C b) :
    Rep C (a+b) := by
  induction hb with
  | zero => simpa using ha
  | step _ h ih => simpa [Int.add_assoc] using Rep.step ih h

theorem mulRep {C : List Int} {c : Int} (h : Rep C c) (m : Nat) :
    Rep C (↑m*c) := by
  induction m with
  | zero => simpa using (Rep.zero (coins := C))
  | succ m ih => simpa [Int.natCast_succ, Int.add_mul] using addRep ih h

def ray (w n : Int) := w ≤ n ∧ (n-w)%4=0
def rows (x a b n : Int) := ray 0 n ∨ ray (2*a) n ∨ ray x n ∨ ray (x+2*b) n
def small (u x : Int) := min u x
def smallOdd (a k : Int) := if k%2=1 then min a k else a
def core (u x k : Int) : List Int := [4,2*u,x,x+2*k]

theorem rayRep {C : List Int} {w n : Int} (four : (4:Int) ∈ C)
    (hw : Rep C w) (h : ray w n) : Rep C n := by
  obtain ⟨_,_⟩ := h
  have ht : n = w + ↑(((n-w)/4).toNat)*(4:Int) := by omega
  rw [ht]
  exact addRep hw (mulRep (coin four) _)

theorem row_description (u x k : Int) (hu : u%2=1) (hx : x%2=1)
    (up : 0<u) (xp : 0<x) (kp : 0≤k) (n : Int) :
    Rep (core u x k) n ↔ rows x (small u x) (smallOdd (small u x) k) n := by
  let a := small u x
  let b := smallOdd a k
  change _ ↔ rows x a b n
  have ha : a=u ∨ a=x := by dsimp [a,small]; omega
  have ha' : a≤u ∧ a≤x := by dsimp [a,small]; omega
  have hb : b=a ∨ (b=k ∧ k%2=1) := by dsimp [b,smallOdd]; split <;> omega
  have hb' : b≤a ∧ (k%2=1 → b≤k) := by dsimp [b,smallOdd]; split <;> omega
  have ao : a%2=1 := by omega
  have bo : b%2=1 := by omega
  have ap : 0<a := by omega
  have bp : 0<b := by omega
  constructor
  · intro h
    induction h with
    | zero => exact Or.inl ⟨by omega,by omega⟩
    | @step m c _ hc ih =>
      simp [core] at hc
      unfold rows ray at ih ⊢
      rcases hc with h|h|h|h <;> subst c <;>
        rcases ih with h|h|h|h <;> rcases h with ⟨_,_⟩ <;> omega
  · have four : (4:Int) ∈ core u x k := by simp [core]
    have cx : Rep (core u x k) x := coin (by simp [core])
    have ca : Rep (core u x k) (2*a) := by
      rcases ha with h|h
      · rw [h]; exact coin (by simp [core])
      · rw [h]; simpa [Int.two_mul] using addRep cx cx
    have cb : Rep (core u x k) (x+2*b) := by
      rcases hb with h|⟨h,_⟩
      · rw [h]; exact addRep cx ca
      · rw [h]; exact coin (by simp [core])
    rintro (h|h|h|h)
    · exact rayRep four .zero h
    · exact rayRep four ca h
    · exact rayRep four cx h
    · exact rayRep four cb h

def greatestGap (S : Int → Prop) (F : Int) := ¬S F ∧ ∀ n, F<n → S n
def symmetric (S : Int → Prop) (F : Int) := ∀ n, S n ↔ ¬S (F-n)

theorem row_gap (x a b : Int) (hx : x%2=1) (ha : a%2=1) (hb : b%2=1)
    (p : 0<a) (v : 0<b) (hax : a≤x) :
    greatestGap (rows x a b) (max (2*a) (x+2*b)-4) := by
  unfold greatestGap rows ray
  constructor
  · omega
  · intro n hn; omega

private theorem mod_four (n : Int) : ∃ j : Int,
    n=4*j ∨ n=4*j+1 ∨ n=4*j+2 ∨ n=4*j+3 := by
  exact ⟨n/4, by omega⟩

private theorem odd_four {n : Int} (h : n%2=1) :
    ∃ j : Int, n=4*j+1 ∨ n=4*j+3 := by
  obtain ⟨j,hj⟩ := mod_four n
  exact ⟨j,by omega⟩

private theorem row_at (x a b w n : Int) (hx : x%2=1) (ha : a%2=1) (hb : b%2=1)
    (hw : w=0 ∨ w=2*a ∨ w=x ∨ w=x+2*b) (hn : (n-w)%4=0) :
    rows x a b n ↔ w≤n := by
  unfold rows ray
  rcases hw with rfl|rfl|rfl|rfl <;> omega

theorem row_symmetry (x a b : Int) (hx : x%2=1) (ha : a%2=1) (hb : b%2=1)
    (p : 0<b) (hab : b≤a) (hax : a≤x) :
    symmetric (rows x a b) (max (2*a) (x+2*b)-4) ↔ b=a := by
  constructor
  · intro h
    have h₁ := h (x+2*b-4)
    have h₂ := h (2*a-4)
    unfold rows ray at h₁ h₂
    omega
  · rintro rfl n
    rw [show max (2*b) (x+2*b)=x+2*b by omega]
    have choose : ∃ w, (w=0 ∨ w=2*b ∨ w=x ∨ w=x+2*b) ∧ (n-w)%4=0 := by
      by_cases h₀ : n%4=0
      · exact ⟨0,by omega⟩
      by_cases h₁ : (n-2*b)%4=0
      · exact ⟨2*b,by omega⟩
      by_cases h₂ : (n-x)%4=0
      · exact ⟨x,by omega⟩
      exact ⟨x+2*b,by omega⟩
    obtain ⟨w,hw,hn⟩ := choose
    rw [row_at x b b w n hx hb hb hw hn,
        row_at x b b (x+2*b-w) _ hx hb hb (by omega) (by omega)]
    omega

/-- A complete residue decomposition of the actual four-coin monoid. -/
def fourRows (H : Int → Prop) (s n : Int) : Prop :=
  ∃ h, H h ∧ (n=4*h ∨ n=s+4*h ∨ n=2*s+4*h ∨ n=3*s+4*h)

theorem lift_repr (u q s n : Int) :
    Rep [16,8*u,4*q,s] n ↔ fourRows (Rep [4,2*u,q,s]) s n := by
  constructor
  · intro h
    induction h with
    | zero => exact ⟨0,.zero,Or.inl (by omega)⟩
    | @step m c _ hc ih =>
      obtain ⟨v,hv,hm⟩ := ih
      simp at hc
      rcases hc with h|h|h|h <;> subst c
      · exact ⟨v+4, .step hv (by simp),by omega⟩
      · exact ⟨v+2*u, .step hv (by simp),by omega⟩
      · exact ⟨v+q, .step hv (by simp),by omega⟩
      · rcases hm with h|h|h|h
        · exact ⟨v,hv,by omega⟩
        · exact ⟨v,hv,by omega⟩
        · exact ⟨v,hv,by omega⟩
        · exact ⟨v+s,.step hv (by simp),by omega⟩
  · rintro ⟨v,hv,hm⟩
    have cs : Rep [16,8*u,4*q,s] s := coin (by simp)
    have base : Rep [16,8*u,4*q,s] (4*v) := by
      clear hm
      induction hv with
      | zero => simpa using (Rep.zero (coins := [16,8*u,4*q,s]))
      | @step m c _ hc ih =>
        simp at hc
        rw [Int.mul_add]
        apply addRep ih
        rcases hc with h|h|h|h <;> subst c
        · exact coin (by simp)
        · rw [show 4*(2*u)=8*u by omega]; exact coin (by simp)
        · exact coin (by simp)
        · exact mulRep cs 4
    rcases hm with h|h|h|h <;> rw [h]
    · exact base
    · exact addRep cs base
    · exact addRep (mulRep cs 2) base
    · exact addRep (mulRep cs 3) base

private theorem coordinates (s n : Int) (hs : s%2=1) :
    ∃ v, n=4*v ∨ n=s+4*v ∨ n=2*s+4*v ∨ n=3*s+4*v := by
  by_cases h₀ : n%4=0
  · exact ⟨n/4,by omega⟩
  by_cases h₁ : (n-s)%4=0
  · exact ⟨(n-s)/4,by omega⟩
  by_cases h₂ : (n-2*s)%4=0
  · exact ⟨(n-2*s)/4,by omega⟩
  obtain ⟨i,hi⟩ := odd_four hs
  obtain ⟨j,hj⟩ := mod_four n
  exact ⟨(n-3*s)/4,by rcases hi with rfl|rfl <;> rcases hj with rfl|rfl|rfl|rfl <;> omega⟩

private theorem in_row {H : Int → Prop} {s v n : Int} (hs : s%2=1)
    (hn : n=4*v ∨ n=s+4*v ∨ n=2*s+4*v ∨ n=3*s+4*v) :
    fourRows H s n ↔ H v := by
  constructor
  · rintro ⟨w,hw,h⟩
    have : w=v := by omega
    simpa [this] using hw
  · intro h; exact ⟨v,h,hn⟩

theorem lift_gap {H : Int → Prop} {s F : Int} (hs : s%2=1) (sp : 0<s)
    (g : greatestGap H F) : greatestGap (fourRows H s) (3*s+4*F) := by
  constructor
  · rw [in_row (v:=F) hs (by omega)]; exact g.1
  · intro n hn
    obtain ⟨v,hv⟩ := coordinates s n hs
    exact (in_row hs hv).2 (g.2 v (by omega))

theorem lift_symmetry {H : Int → Prop} {s F : Int} (hs : s%2=1) :
    symmetric (fourRows H s) (3*s+4*F) ↔ symmetric H F := by
  constructor
  · intro h n
    have hh := h (4*n)
    rwa [in_row (v:=n) hs (by omega), in_row (v:=F-n) hs (by omega)] at hh
  · intro h n
    obtain ⟨v,hv⟩ := coordinates s n hs
    rw [in_row hs hv,in_row (v:=F-v) hs (by omega)]
    exact h v

end Sylver
