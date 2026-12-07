import OpeningFamily

namespace Sylver.OddFourth

abbrev C (m q : Int) : List Int := [16,16*m+4,16*m+12,q]
abbrev B (m q : Int) := Rep (C m q)
abbrev a (m : Int) := 4*m-1
abbrev t (m q : Int) := 3*q+8*a m
abbrev x (m q : Int) := 2*q+4*a m
abbrev y (m q : Int) := 3*q+4*a m
abbrev E (m q : Int) := adjoin (B m q) (t m q)
abbrev K (m : Int) := Rep (OpeningFamily.coins m)

private theorem model {m q : Int} (kq : K m q) (n : Int) :
    B m q n ↔ fourRows (K m) q n := by
  have scaled {z : Int} (h : K m z) : B m q (4*z) := by
    induction h with
    | zero => exact .zero
    | @step z c _ hc ih =>
      simp [OpeningFamily.coins] at hc
      rw [Int.mul_add]
      apply addRep ih
      rcases hc with rfl|rfl|rfl
      · exact coin (by simp [C])
      · rw [show 4*(4*m+1)=16*m+4 by omega]; exact coin (by simp [C])
      · rw [show 4*(4*m+3)=16*m+12 by omega]; exact coin (by simp [C])
  have cq : B m q q := coin (by simp [C])
  constructor
  · intro h
    induction h with
    | zero => exact ⟨0,.zero,Or.inl (by omega)⟩
    | @step z c _ hc ih =>
      obtain ⟨u,hu,eq⟩:=ih
      simp [C] at hc
      rcases hc with rfl|rfl|rfl|rfl
      · exact ⟨u+4,.step hu (by simp [OpeningFamily.coins]),by omega⟩
      · exact ⟨u+(4*m+1),.step hu (by simp [OpeningFamily.coins]),by omega⟩
      · exact ⟨u+(4*m+3),.step hu (by simp [OpeningFamily.coins]),by omega⟩
      · rcases eq with e|e|e|e
        · exact ⟨u,hu,by omega⟩
        · exact ⟨u,hu,by omega⟩
        · exact ⟨u,hu,by omega⟩
        · exact ⟨_,addRep hu kq,by omega⟩
  · rintro ⟨u,hu,e|e|e|e⟩ <;> rw [e]
    · exact scaled hu
    · exact addRep cq (scaled hu)
    · exact addRep (mulRep cq 2) (scaled hu)
    · exact addRep (mulRep cq 3) (scaled hu)

private def row (q n u : Int) := n=4*u ∨ n=q+4*u ∨ n=2*q+4*u ∨ n=3*q+4*u
private theorem coords {q : Int} (odd : q%2=1) (n : Int) : ∃ u, row q n u := by
  by_cases e : n%4=0
  · exact ⟨n/4,Or.inl (by omega)⟩
  by_cases f : (n-q)%4=0
  · exact ⟨(n-q)/4,Or.inr (Or.inl (by omega))⟩
  by_cases g : (n-2*q)%4=0
  · exact ⟨(n-2*q)/4,Or.inr (Or.inr (Or.inl (by omega)))⟩
  have mq : q=4*(q/4)+1 ∨ q=4*(q/4)+3 := by omega
  have mn : n=4*(n/4) ∨ n=4*(n/4)+1 ∨ n=4*(n/4)+2 ∨ n=4*(n/4)+3 := by omega
  exact ⟨(n-3*q)/4,Or.inr (Or.inr (Or.inr (by rcases mq with h|h <;> rcases mn with k|k|k|k <;> omega)))⟩

private theorem atRow {m q n u : Int} (odd : q%2=1) (kq : K m q) (e : row q n u) :
    B m q n ↔ K m u := by
  rw [model kq]; constructor
  · rintro ⟨v,hv,h⟩
    unfold row at e
    have eq : v=u := by omega
    exact eq ▸ hv
  · exact fun h => ⟨u,h,e⟩

private theorem rules {m q : Int} (hm : 1≤m) (hq : 2≤q) : MonoidRules (B m q) := by
  apply rep_rules; intro c hc; simp [C] at hc; omega

theorem top {m q : Int} (hm : 1≤m) (hq : 2≤q) (odd : q%2=1) (kq : K m q) :
    greatestGap (B m q) (t m q) := by
  have eq : B m q = fourRows (K m) q := funext fun n => propext (model kq n)
  rw [eq,show t m q=3*q+4*(8*m-2) by unfold t a; omega]
  exact lift_gap odd (by omega) (OpeningFamily.data m hm).top

theorem exceptions {m q n : Int} (hm : 1≤m) (hq : 2≤q) (odd : q%2=1) (kq : K m q)
    (gap : ¬B m q n) :
    ¬adjoin (B m q) n (t m q) ↔ n=x m q ∨ n=y m q := by
  have cq : B m q q := coin (by simp [C])
  constructor
  · intro fail
    obtain ⟨u,hu⟩:=coords odd n
    have left := fun h => gap ((atRow odd kq hu).2 h)
    have reflected : row q (t m q-n) (2*a m-u) := by unfold row t at *; omega
    have right : ¬K m (2*a m-u) := fun h =>
      fail ⟨1,_,(atRow odd kq reflected).2 h,by omega⟩
    change ¬Rep (OpeningFamily.coins m) u at left
    change ¬Rep (OpeningFamily.coins m) (2*a m-u) at right
    simp only [OpeningFamily.by_classes hm,OpeningFamily.classes,a] at left right
    have mid : u=a m := by unfold a; omega
    rcases hu with h|h|h|h
    · exact False.elim (fail ⟨2,_,mulRep cq 3,by unfold t; omega⟩)
    · exact False.elim (fail ⟨2,_,cq,by unfold t; omega⟩)
    · left; unfold x; omega
    · right; unfold y; omega
  · intro e
    have half : t m q<2*n := by unfold t x y a at *; omega
    have pos : 0<n := by unfold x y a at e; omega
    have r : row q (t m q-n) (a m) := by unfold row t x y at *; omega
    have miss : ¬B m q (t m q-n) := fun h => (OpeningFamily.data m hm).missing ((atRow odd kq r).1 h)
    rintro ⟨k,z,hz,eq⟩
    have nz := (rules hm hq).nonneg hz
    cases k with
    | zero => simp at eq; exact (top hm hq odd kq).1 (eq ▸ hz)
    | succ k =>
      cases k with
      | zero => simp at eq; exact miss ((show z=t m q-n by omega) ▸ hz)
      | succ k =>
        have := Int.mul_nonneg (Int.natCast_nonneg k) (show 0≤n by omega)
        simp [Int.add_mul] at eq; omega

theorem restrict_winner {m q n : Int} (hm : 1≤m) (hq : 2≤q) (odd : q%2=1) (kq : K m q)
    (p : PPos (B m q)) (l : legal (E m q) n) (w : PPos (adjoin (E m q) n)) :
    n=x m q ∨ n=y m q := by
  have o : legal (B m q) n := ⟨l.1,fun h => l.2 (old_mem _ h)⟩
  apply (exceptions hm hq odd kq o.2).1
  intro restore
  unfold E at w
  rw [shift_comm,absorbed (adjoin_rules (rules hm hq) (by have:=o.1; omega)) restore] at w
  obtain ⟨opts⟩:=p
  exact incompatibleP w (opts n o)

theorem winner_exists {m q : Int} (hm : 1≤m) (hq : 2≤q) (odd : q%2=1) (kq : K m q)
    (p : PPos (B m q)) :
    ∃ n, (n=x m q ∨ n=y m q) ∧ legal (E m q) n ∧ PPos (adjoin (E m q) n) := by
  have l : legal (B m q) (t m q) := ⟨by unfold t a; omega,(top hm hq odd kq).1⟩
  have pn := p
  obtain ⟨opts⟩:=pn
  obtain ⟨n,ln,w⟩:=opts _ l
  exact ⟨n,restrict_winner hm hq odd kq p ln w,ln,w⟩

theorem unique_winner {m q n v : Int} (hm : 1≤m) (hq : 2≤q) (odd : q%2=1) (kq : K m q)
    (p : PPos (B m q)) (ln : legal (E m q) n) (lv : legal (E m q) v)
    (pn : PPos (adjoin (E m q) n)) (pv : PPos (adjoin (E m q) v)) : n=v := by
  have en:=restrict_winner hm hq odd kq p ln pn
  have ev:=restrict_winner hm hq odd kq p lv pv
  have R : MonoidRules (E m q) := adjoin_rules (rules hm hq) (by unfold t a; omega)
  have absorb : adjoin (E m q) (x m q) (y m q) :=
    ⟨1,q,old_mem _ (coin (by simp [C])),by unfold x y; omega⟩
  have cmp := fun (l : legal (E m q) (x m q)) =>
    comparable_not_both R l (show x m q<y m q by unfold x y; omega) absorb
  rcases en with rfl|rfl <;> rcases ev with rfl|rfl
  · rfl
  · exact False.elim (cmp ln pn pv)
  · exact False.elim (cmp lv pv pn)
  · rfl

theorem two_tests {m q : Int} (hm : 1≤m) (hq : 2≤q) (odd : q%2=1) (kq : K m q)
    (first : NPos (adjoin (E m q) (x m q))) (second : NPos (adjoin (E m q) (y m q))) :
    NPos (B m q) := by
  apply (finite_of_gap (rules hm hq).zero (top hm hq odd kq)).resolve_left
  intro p
  obtain ⟨n,eq,_,w⟩:=winner_exists hm hq odd kq p
  rcases eq with rfl|rfl
  · exact incompatibleP w first
  · exact incompatibleP w second

end Sylver.OddFourth
#print axioms Sylver.OddFourth.exceptions
#print axioms Sylver.OddFourth.unique_winner
#print axioms Sylver.OddFourth.two_tests
