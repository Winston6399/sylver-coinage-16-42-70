import Terminal

namespace Sylver.Gluing

/-- Integer Bézout form of coprimality. -/
def Bezout (d q : Int) := ∃ b c : Int, b*q+c*d=1
def base (K : Int → Prop) (d q n : Int) :=
  ∃ j : Nat, ∃ u : Int, K u ∧ n=(j:Int)*q+d*u

private theorem scale {K : Int → Prop} (r : MonoidRules K) {q : Int} (kq : K q)
    {v : Int} (nonneg : 0≤v) : K (v*q) := by
  have all : ∀ j : Nat, K ((j:Int)*q) := by
    intro j; induction j with
    | zero => simpa using r.zero
    | succ j ih => simpa [Int.add_mul] using r.add ih kq
  simpa [Int.toNat_of_nonneg nonneg] using all v.toNat

theorem coords {d q : Int} (hd : 0<d) (cop : Bezout d q) (n : Int) :
    ∃ i u : Int, 0≤i ∧ i<d ∧ n=i*q+d*u := by
  obtain ⟨b,c,e⟩:=cop
  have div:=Int.mul_ediv_add_emod (n*b) d
  refine ⟨(n*b)%d,n*c+((n*b)/d)*q,Int.emod_nonneg _ (by omega),Int.emod_lt_of_pos _ hd,?_⟩
  grind

private theorem same_row {d q i u j v : Int} (hd : 0<d) (cop : Bezout d q)
    (eq : i*q+d*u=j*q+d*v) : i%d=j%d := by
  obtain ⟨b,c,e⟩:=cop
  have mult : i=j+d*((v-u)*b+(i-j)*c) := by grind
  exact calc i%d = (j+d*((v-u)*b+(i-j)*c))%d := congrArg (·%d) mult
             _ = j%d := by simp

theorem row {K : Int → Prop} (r : MonoidRules K) {d q i u : Int} (hd : 0<d)
    (cop : Bezout d q) (kq : K q) (lo : 0≤i) (hi : i<d) :
    base K d q (i*q+d*u) ↔ K u := by
  constructor
  · rintro ⟨j,v,hv,e⟩
    have mod:=same_row hd cop e
    rw [Int.emod_eq_of_lt lo hi] at mod
    have div:=Int.mul_ediv_add_emod (j:Int) d
    have nonneg := Int.ediv_nonneg (Int.natCast_nonneg j) (show 0≤d by omega)
    have eq : u=v+((j:Int)/d)*q := by
      apply Int.eq_of_mul_eq_mul_left (show d≠0 by omega)
      grind
    rw [eq]
    exact r.add hv (scale r kq nonneg)
  · intro h
    exact ⟨i.toNat,u,h,by rw [Int.toNat_of_nonneg lo]⟩

abbrev top (d q F : Int) := (d-1)*q+d*F

/-- Exact membership of the complement after k copies of an arbitrary move. -/
theorem complement {K : Int → Prop} (r : MonoidRules K) {d q : Int} (hd : 0<d)
    (cop : Bezout d q) (kq : K q) (i u F k : Int) :
    base K d q (top d q F-k*(i*q+d*u)) ↔ K (F-k*u-(k*i/d)*q) := by
  have remainder:=Int.mul_ediv_add_emod (k*i) d
  have lo:=Int.emod_nonneg (k*i) (show d≠0 by omega)
  have hi:=Int.emod_lt_of_pos (k*i) hd
  have eq : top d q F-k*(i*q+d*u) =
      (d-1-(k*i)%d)*q + d*(F-k*u-(k*i/d)*q) := by unfold top; grind
  rw [eq]
  exact row r hd cop kq (by omega) (by omega)

theorem restored {K : Int → Prop} (r : MonoidRules K) {d q : Int} (hd : 0<d)
    (cop : Bezout d q) (kq : K q) (i u F : Int) :
    adjoin (base K d q) (i*q+d*u) (top d q F) ↔
    ∃ k : Nat, K (F-(k:Int)*u-((k:Int)*i/d)*q) := by
  constructor
  · rintro ⟨k,z,hz,e⟩
    exact ⟨k,(complement r hd cop kq i u F k).1 ((show z=top d q F-(k:Int)*(i*q+d*u) by omega) ▸ hz)⟩
  · rintro ⟨k,h⟩
    exact ⟨k,_,(complement r hd cop kq i u F k).2 h,by omega⟩

theorem rules {K : Int → Prop} (r : MonoidRules K) {d q : Int} (hd : 0≤d) (hq : 0≤q) :
    MonoidRules (base K d q) where
  zero := ⟨0,0,r.zero,by simp⟩
  nonneg := by
    rintro _ ⟨j,u,hu,rfl⟩
    exact Int.add_nonneg (Int.mul_nonneg (Int.natCast_nonneg j) hq) (Int.mul_nonneg hd (r.nonneg hu))
  add := by
    rintro _ _ ⟨i,u,hu,rfl⟩ ⟨j,v,hv,rfl⟩
    exact ⟨i+j,u+v,r.add hu hv,by simp [Int.add_mul,Int.mul_add]; omega⟩

theorem greatest {K : Int → Prop} (r : MonoidRules K) {d q F : Int} (hd : 0<d)
    (hq : 0≤q) (cop : Bezout d q) (kq : K q) (g : greatestGap K F) :
    greatestGap (base K d q) (top d q F) := by
  constructor
  · exact fun h => g.1 ((row r hd cop kq (show 0≤d-1 by omega) (by omega)).1 h)
  · intro n hn
    obtain ⟨i,u,lo,hi,eq⟩:=coords hd cop n
    rw [eq]
    apply (row r hd cop kq lo hi).2
    apply g.2
    apply Classical.byContradiction
    intro h
    have e:=Int.mul_le_mul_of_nonneg_right (show i≤d-1 by omega) hq
    have f:=Int.mul_le_mul_of_nonneg_left (show u≤F by omega) (show 0≤d by omega)
    unfold top at hn; omega

/-- Beyond the conductor, restoration is equivalent to a k in the base
    semigroup for which the coefficient of q has not wrapped modulo d. -/
theorem stable {K : Int → Prop} (r : MonoidRules K) {d q i u F : Int} (hd : 0<d)
    (cop : Bezout d q) (kq : K q) (large : F<q) (qp : 0<q) (lo : 0≤i) (up : 0≤u) :
    adjoin (base K d q) (i*q+d*u) (top d q F) ↔
    ∃ k : Nat, K (F-(k:Int)*u) ∧ (k:Int)*i<d := by
  rw [restored r hd cop kq]
  constructor
  · rintro ⟨k,member⟩
    have e:=Int.mul_nonneg (Int.natCast_nonneg k) lo
    have div:=Int.ediv_nonneg e (show 0≤d by omega)
    have f:=Int.mul_nonneg (Int.natCast_nonneg k) up
    have n:=r.nonneg member
    have z : (k:Int)*i/d=0 := by
      apply Classical.byContradiction
      intro nz
      have h:=Int.mul_le_mul_of_nonneg_right (show 1≤(k:Int)*i/d by omega) (show 0≤q by omega)
      simp at h; omega
    exact ⟨k,by simpa [z] using member,
      (Int.ediv_lt_iff_lt_mul hd).1 (show (k:Int)*i/d<1 by omega) |> (by simpa using ·)⟩
  · rintro ⟨k,h,lt⟩
    have z:=Int.ediv_eq_zero_of_lt (Int.mul_nonneg (Int.natCast_nonneg k) lo) lt
    exact ⟨k,by simpa [z] using h⟩

/-- The finite inequalities whose maximum is the exceptional-row cutoff. -/
theorem cutoff_spec {K : Int → Prop} (r : MonoidRules K) {d q i u F : Int} (hd : 0<d)
    (cop : Bezout d q) (kq : K q) (qp : 0<q) (lo : 0≤i) (hi : i<d)
    (up : 0<u) (fgap : ¬K F) (reflected : ¬K (F-u)) :
    adjoin (base K d q) (i*q+d*u) (top d q F) ↔
    ∃ k : Nat, 2≤k ∧ (k:Int)≤F/u ∧ ∃ h : Int, 0≤h ∧
      K (F-(k:Int)*u-h*q) ∧ (k:Int)*i<(h+1)*d := by
  rw [restored r hd cop kq]
  constructor
  · rintro ⟨k,member⟩
    have div:=Int.ediv_nonneg (Int.mul_nonneg (Int.natCast_nonneg k) lo) (show 0≤d by omega)
    have offset:=Int.mul_nonneg div (show 0≤q by omega)
    have bound:=r.nonneg member
    have first : 2≤k := by
      cases k with
      | zero => exact False.elim (fgap (by simpa using member))
      | succ k => cases k with
        | zero =>
          have z:=Int.ediv_eq_zero_of_lt lo hi
          exact False.elim (reflected (by simpa [z] using member))
        | succ k => omega
    refine ⟨k,first,(Int.le_ediv_iff_mul_le up).2 (by omega),_,div,member,?_⟩
    exact (Int.ediv_lt_iff_lt_mul hd).1 (by omega)
  · rintro ⟨k,_,_,h,_,member,limit⟩
    have bound := (Int.ediv_lt_iff_lt_mul hd).2 limit
    have extra := scale r kq (show 0≤h-(k:Int)*i/d by omega)
    refine ⟨k,?_⟩
    have s:=r.add member extra
    exact (show (F-(k:Int)*u-h*q)+(h-(k:Int)*i/d)*q=F-(k:Int)*u-((k:Int)*i/d)*q by grind) ▸ s

theorem restore_downward {K : Int → Prop} (r : MonoidRules K) {d q i j u F : Int}
    (hd : 0<d) (cop : Bezout d q) (kq : K q) (le : i≤j) :
    adjoin (base K d q) (j*q+d*u) (top d q F) →
    adjoin (base K d q) (i*q+d*u) (top d q F) := by
  rw [restored r hd cop kq,restored r hd cop kq]
  rintro ⟨k,h⟩
  have scaled:=Int.mul_le_mul_of_nonneg_left le (Int.natCast_nonneg k)
  have div:=Int.ediv_le_ediv hd scaled
  have extra:=scale r kq (show 0≤(k:Int)*j/d-(k:Int)*i/d by omega)
  have s:=r.add h extra
  refine ⟨k,?_⟩
  exact (show (F-(k:Int)*u-((k:Int)*j/d)*q)+((k:Int)*j/d-(k:Int)*i/d)*q=
    F-(k:Int)*u-((k:Int)*i/d)*q by grind) ▸ s

/-- When the paired gap is a midpoint, k=2 is the last possible
    multiplicity. The floor is zero exactly in the lower half of the rows. -/
theorem midpoint {K : Int → Prop} (r : MonoidRules K) {d q i a : Int} (hd : 0<d)
    (cop : Bezout d q) (kq : K q) (qp : 0<q) (ap : 0<a) (lo : 0≤i) (hi : i<d)
    (missing : ¬K a) (frob : ¬K (2*a)) :
    adjoin (base K d q) (i*q+d*a) (top d q (2*a)) ↔ 2*i<d := by
  rw [restored r hd cop kq]
  constructor
  · rintro ⟨k,h⟩
    have div:=Int.ediv_nonneg (Int.mul_nonneg (Int.natCast_nonneg k) lo) (show 0≤d by omega)
    have n:=r.nonneg h
    have scaled:=Int.mul_nonneg div (show 0≤q by omega)
    have bound : k≤2 := by
      apply Classical.byContradiction
      intro e
      have above:=Int.mul_le_mul_of_nonneg_right (show 3≤(k:Int) by omega) (show 0≤a by omega)
      omega
    have cases : k=0 ∨ k=1 ∨ k=2 := by omega
    rcases cases with rfl|rfl|rfl
    · exact False.elim (frob (by simpa using h))
    · have z:=Int.ediv_eq_zero_of_lt lo hi
      exact False.elim (missing (by simpa [z,show 2*a-a=a by omega] using h))
    · change 0≤2*a-2*a-(2*i/d)*q at n
      change 0≤2*i/d at div
      have z : 2*i/d=0 := by
        apply Classical.byContradiction; intro nz
        have p:=Int.mul_pos (show 0<2*i/d by omega) qp
        omega
      have a1 := (Int.ediv_lt_iff_lt_mul hd).1 (show 2*i/d<1 by omega)
      simpa using a1
  · intro lt
    have z:=Int.ediv_eq_zero_of_lt (show 0≤2*i by omega) lt
    exact ⟨2,by simpa [z] using r.zero⟩

def exceptional (d q a x : Int) := ∃ i : Int, 0≤i ∧ i<d ∧ d≤2*i ∧ x=i*q+d*a

theorem pseudo_exact {K : Int → Prop} (r : MonoidRules K) {d q a x : Int}
    (hd : 0<d) (qp : 0<q) (ap : 0<a) (cop : Bezout d q) (kq : K q)
    (missing : ¬K a) (frob : ¬K (2*a)) (sym : ∀ u, ¬K u → ¬K (2*a-u) → u=a)
    (gap : ¬base K d q x) :
    ¬adjoin (base K d q) x (top d q (2*a)) ↔ exceptional d q a x := by
  constructor
  · intro fail
    obtain ⟨i,u,lo,hi,e⟩:=coords hd cop x
    have gu : ¬K u := fun h => gap (e ▸ (row r hd cop kq lo hi).2 h)
    have gr : ¬K (2*a-u) := by
      intro h
      have t : base K d q ((d-1-i)*q+d*(2*a-u)) :=
        (row r hd cop kq (by omega) (by omega)).2 h
      exact fail ⟨1,_,t,by unfold top; grind⟩
    have mid:=sym u gu gr
    subst u
    have bad : ¬2*i<d := fun h => fail (e ▸ (midpoint r hd cop kq qp ap lo hi missing frob).2 h)
    exact ⟨i,lo,hi,by omega,e⟩
  · rintro ⟨i,lo,hi,upper,rfl⟩ h
    have := (midpoint r hd cop kq qp ap lo hi missing frob).1 h
    omega

theorem transfer {S : Int → Prop} (r : MonoidRules S) {F x : Int}
    (p : PPos S) (l : legal (adjoin S F) x) (w : PPos (adjoin (adjoin S F) x)) :
    ¬adjoin S x F := by
  intro h
  have old : legal S x := ⟨l.1,fun m => l.2 (old_mem F m)⟩
  rw [shift_comm,absorbed (adjoin_rules r (by have:=l.1; omega)) h] at w
  obtain ⟨opts⟩:=p
  exact incompatibleP w (opts x old)

theorem pseudo_winner {K : Int → Prop} (r : MonoidRules K) {d q a : Int}
    (hd : 2≤d) (qp : 2≤q) (ap : 0<a) (cop : Bezout d q) (kq : K q)
    (missing : ¬K a) (g : greatestGap K (2*a)) (sym : ∀ u, ¬K u → ¬K (2*a-u) → u=a)
    (p : PPos (base K d q)) :
    ∃ x, exceptional d q a x ∧ legal (adjoin (base K d q) (top d q (2*a))) x ∧
      PPos (adjoin (adjoin (base K d q) (top d q (2*a))) x) := by
  have F:=greatest r (show 0<d by omega) (show 0≤q by omega) cop kq g
  have pos:=Int.mul_pos (show 0<d-1 by omega) (show 0<q by omega)
  have aux:=Int.mul_pos (show 0<d by omega) (show 0<2*a by omega)
  have t : legal (base K d q) (top d q (2*a)) := ⟨by unfold top; omega,F.1⟩
  have pp:=p
  obtain ⟨opts⟩:=pp
  obtain ⟨x,l,w⟩:=opts _ t
  have no:=transfer (rules r (by omega) (by omega)) p l w
  exact ⟨x,(pseudo_exact r (by omega) (by omega) ap cop kq missing g.1 sym
    (fun h => l.2 (old_mem _ h))).1 no,l,w⟩

def menu (d q a : Int) : List Int :=
  (List.range (d/2).toNat).map fun (j : Nat) => (d-d/2+(j:Int))*q+d*a

theorem menu_length (d q a : Int) : (menu d q a).length=(d/2).toNat := by simp [menu]

theorem menu_nodup (d q a : Int) (qp : 0<q) : (menu d q a).Nodup := by
  unfold menu List.Nodup
  apply List.Pairwise.map _ _ List.nodup_range
  intro i j ne eq
  apply ne
  have mul : (d-d/2+(i:Int))*q=(d-d/2+(j:Int))*q := by omega
  have := Int.eq_of_mul_eq_mul_right (show q≠0 by omega) mul
  omega

theorem menu_exact {d q a x : Int} (hd : 2≤d) : x∈menu d q a ↔ exceptional d q a x := by
  simp only [menu,List.mem_map,List.mem_range]
  constructor
  · rintro ⟨j,h,e⟩
    exact ⟨d-d/2+(j:Int),by omega,by omega,by omega,e.symm⟩
  · rintro ⟨i,lo,hi,upper,rfl⟩
    refine ⟨(i-(d-d/2)).toNat,by omega,?_⟩
    rw [show d-d/2+((i-(d-d/2)).toNat:Int)=i by omega]

theorem menu_legal {K : Int → Prop} (r : MonoidRules K) {d q a x : Int}
    (hd : 2≤d) (qp : 2≤q) (ap : 0<a) (cop : Bezout d q) (kq : K q) (miss : ¬K a)
    (entry : x∈menu d q a) : legal (adjoin (base K d q) (top d q (2*a))) x := by
  obtain ⟨i,lo,hi,upper,rfl⟩:=(menu_exact hd).1 entry
  have nonneg:=Int.mul_nonneg lo (show 0≤q by omega)
  have term:=Int.mul_le_mul_of_nonneg_left (show 1≤a by omega) (show 0≤d by omega)
  have neg:=Int.mul_nonneg (show 0≤d-1-i by omega) (show 0≤q by omega)
  have less : i*q+d*a<top d q (2*a) := by unfold top; grind
  have big : 2≤i*q+d*a := by simp at term; omega
  refine ⟨big,?_⟩
  rintro ⟨k,z,hz,e⟩
  have nz:=(rules r (show 0≤d by omega) (show 0≤q by omega)).nonneg hz
  cases k with
  | zero =>
    simp at e
    exact miss ((row r (by omega) cop kq lo hi).1 (e ▸ hz))
  | succ k =>
    have n:=Int.mul_nonneg (Int.natCast_nonneg k) (show 0≤top d q (2*a) by omega)
    simp [Int.add_mul] at e; omega

private theorem same_chain {K : Int → Prop} (r : MonoidRules K) {d q a F i j : Int}
    (hd : 0≤d) (qp : 0<q) (fp : 0≤F) (ij : i<j)
    (l : legal (adjoin (base K d q) F) (i*q+d*a)) :
    PPos (adjoin (adjoin (base K d q) F) (i*q+d*a)) →
    ¬PPos (adjoin (adjoin (base K d q) F) (j*q+d*a)) := by
  have h:=Int.mul_lt_mul_of_pos_right ij qp
  apply comparable_not_both (adjoin_rules (rules r hd (by omega)) fp) l (by omega)
  have b : base K d q ((j-i)*q) := ⟨(j-i).toNat,0,r.zero,by rw [Int.toNat_of_nonneg (by omega)]; simp⟩
  exact ⟨1,_,old_mem _ b,by grind⟩

theorem unique_test {K : Int → Prop} (r : MonoidRules K) {d q a : Int}
    (hd : 2≤d) (qp : 2≤q) (ap : 0<a) (cop : Bezout d q) (kq : K q)
    (missing : ¬K a) (g : greatestGap K (2*a)) (sym : ∀ u, ¬K u → ¬K (2*a-u) → u=a)
    (p : PPos (base K d q)) {x y : Int}
    (lx : legal (adjoin (base K d q) (top d q (2*a))) x)
    (ly : legal (adjoin (base K d q) (top d q (2*a))) y)
    (wx : PPos (adjoin (adjoin (base K d q) (top d q (2*a))) x))
    (wy : PPos (adjoin (adjoin (base K d q) (top d q (2*a))) y)) : x=y := by
  have R:=rules r (show 0≤d by omega) (show 0≤q by omega)
  have bound : 0≤top d q (2*a) := Int.add_nonneg
    (Int.mul_nonneg (by omega) (by omega)) (Int.mul_nonneg (by omega) (by omega))
  obtain ⟨i,_,_,_,rfl⟩:=(pseudo_exact r (by omega) (by omega) ap cop kq missing g.1 sym
    (fun h => lx.2 (old_mem _ h))).1 (transfer R p lx wx)
  obtain ⟨j,_,_,_,rfl⟩:=(pseudo_exact r (by omega) (by omega) ap cop kq missing g.1 sym
    (fun h => ly.2 (old_mem _ h))).1 (transfer R p ly wy)
  rcases Int.lt_trichotomy i j with lt|eq|gt
  · exact False.elim (same_chain r (by omega) (by omega) bound lt lx wx wy)
  · rw [eq]
  · exact False.elim (same_chain r (by omega) (by omega) bound gt ly wy wx)

theorem all_tests {K : Int → Prop} (r : MonoidRules K) {d q a : Int}
    (hd : 2≤d) (qp : 2≤q) (ap : 0<a) (cop : Bezout d q) (kq : K q)
    (missing : ¬K a) (g : greatestGap K (2*a)) (sym : ∀ u, ¬K u → ¬K (2*a-u) → u=a)
    (tests : ∀ x∈menu d q a, NPos (adjoin (adjoin (base K d q) (top d q (2*a))) x)) :
    NPos (base K d q) := by
  apply (finite_of_gap (rules r (by omega) (by omega)).zero (greatest r (by omega) (by omega) cop kq g)).resolve_left
  intro p
  obtain ⟨x,e,_,w⟩:=pseudo_winner r hd qp ap cop kq missing g sym p
  exact incompatibleP w (tests x ((menu_exact hd).2 e))

end Sylver.Gluing
#print axioms Sylver.Gluing.restored
#print axioms Sylver.Gluing.stable
#print axioms Sylver.Gluing.cutoff_spec
#print axioms Sylver.Gluing.restore_downward
#print axioms Sylver.Gluing.midpoint
#print axioms Sylver.Gluing.pseudo_winner
#print axioms Sylver.Gluing.unique_test
#print axioms Sylver.Gluing.all_tests
