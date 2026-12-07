import SymmetricHalf
import LastEven
namespace Sylver.TypeTwo

abbrev dbl (C : List Int) := C.map (2*·)
structure Data where
  C : List Int
  pos : ∀ v∈C, 0≤v
  a : Int
  F : Int
  apos : 0<a
  af : a<F
  top : greatestGap (Rep C) F
  missing : ¬Rep C a
  /-- Every nonnegative gap is below one of the two maximal gaps in the semigroup order. -/
  maximal : ∀ v, 0≤v → ¬Rep C v → Rep C (F-v) ∨ Rep C (a-v)
  shift : ∀ v, 0<v → Rep C v → Rep C (a+v)

def pseudo (C : List Int) (f : Int) :=
  0<f ∧ ¬Rep C f ∧ ∀ k, 0<k → Rep C k → Rep C (f+k)

theorem dominated {C : List Int} {a F : Int} (top : greatestGap (Rep C) F)
    (only : ∀ f, pseudo C f → f=a ∨ f=F) (n : Int) (lo : 0≤n) (gap : ¬Rep C n) :
    Rep C (F-n) ∨ Rep C (a-n) := by
  have aux (N : Nat) : ∀ v : Int, 0≤v → ¬Rep C v → (F-v).toNat=N →
      Rep C (F-v) ∨ Rep C (a-v) := by
    induction N using Nat.strongRecOn with
    | ind N ih =>
      intro v low missing count
      have vpos : 0<v := by
        by_cases zero : v=0
        · exact False.elim (missing (zero ▸ Rep.zero))
        · omega
      by_cases maximal : ∀ k, 0<k → Rep C k → Rep C (v+k)
      · rcases only v ⟨vpos,missing,maximal⟩ with rfl|rfl
        · right; rw [Int.sub_self]; exact .zero
        · left; rw [Int.sub_self]; exact .zero
      · have existsK : ∃ k, 0<k ∧ Rep C k ∧ ¬Rep C (v+k) := by
          apply Classical.byContradiction
          intro none
          apply maximal
          intro k kp present
          exact Classical.byContradiction (fun no => none ⟨k,kp,present,no⟩)
        obtain ⟨k,kp,present,no⟩:=existsK
        have le : v+k≤F := by
          apply Classical.byContradiction
          intro nh
          exact no (top.2 _ (by omega))
        rcases ih (F-(v+k)).toNat (by omega) (v+k) (by omega) no rfl with h|h
        · exact Or.inl ((show (F-(v+k))+k=F-v by omega) ▸ addRep h present)
        · exact Or.inr ((show (a-(v+k))+k=a-v by omega) ▸ addRep h present)
  exact aux _ n lo gap rfl

def of_type_two (C : List Int) (pos : ∀ z∈C, 0≤z) (a F : Int) (lt : a<F)
    (top : greatestGap (Rep C) F) (pa : pseudo C a)
    (only : ∀ f, pseudo C f → f=a ∨ f=F) : Data :=
  ⟨C,pos,a,F,pa.1,lt,top,pa.2.1,dominated top only,pa.2.2⟩

abbrev K (A : Data) := Rep A.C
abbrev c (A : Data) := A.F-A.a
def I (A : Data) (v : Int) := ¬K A (A.F-v)
abbrev S (A : Data) := Rep (dbl (dbl A.C))
abbrev T (A : Data) (q : Int) := adjoin (S A) (2*q)
abbrev y (A : Data) (q : Int) := 2*q+4*c A
abbrev E (A : Data) (q : Int) := adjoin (T A q) (y A q)
abbrev hc (A : Data) (q : Int) := dbl A.C ++ [q,q+2*c A]
abbrev H (A : Data) (q : Int) := Rep (hc A q)
def rows (A : Data) (q n : Int) := if n%2=0 then K A (n/2) else I A ((n-q)/2)
def listed (A : Data) (q m : Int) :=
  (∃ d, m=4*d ∧ 0<d ∧ ¬K A d ∧ ¬adjoin (K A) d (c A)) ∨
  ∃ u, K A (A.F-u) ∧ ¬K A (c A-u) ∧ (m=q+2*u ∨ m=2*(q+2*u))

private theorem ideal (A : Data) (v : Int) : I A v ↔ K A v ∨ K A (v-c A) := by
  constructor
  · intro h
    by_cases hi : A.F<v
    · exact Or.inl (A.top.2 _ hi)
    · rcases A.maximal (A.F-v) (by omega) h with k|k
      · exact Or.inl ((show A.F-(A.F-v)=v by omega) ▸ k)
      · exact Or.inr ((show A.a-(A.F-v)=v-c A by dsimp [c]; omega) ▸ k)
  · rintro (hv|hv) k
    · have h:=addRep hv k
      exact A.top.1 ((show v+(A.F-v)=A.F by omega) ▸ h)
    · have h:=addRep hv k
      exact A.missing ((show v-c A+(A.F-v)=A.a by dsimp [c]; omega) ▸ h)

private theorem ipos (A : Data) {v : Int} (h : I A v) : 0≤v := by
  apply Classical.byContradiction
  intro nh
  exact h (A.top.2 _ (by omega))

private theorem ik (A : Data) {v k : Int} (h : I A v) (hk : K A k) : I A (v+k) := by
  intro bad
  apply h
  exact (show k+(A.F-(v+k))=A.F-v by omega) ▸ addRep hk bad

private theorem model (A : Data) {q : Int} (hi : A.F<q) (qo : q%2=1) :
    H A q = rows A q := by
  funext n
  apply propext
  have cp : 0<c A := by dsimp [c]; have:=A.af; omega
  have step {z k : Int} (p : rows A q z) (hk : K A k) : rows A q (z+2*k) := by
    unfold rows at p ⊢
    by_cases ev : z%2=0
    · simp only [ev,if_true] at p
      rw [if_pos (by omega),show (z+2*k)/2=z/2+k by omega]
      exact addRep p hk
    · simp only [ev,if_false] at p
      rw [if_neg (by omega),show (z+2*k-q)/2=(z-q)/2+k by omega]
      exact ik A p hk
  have addOdd {z t : Int} (p : rows A q z) (ht : I A t) : rows A q (z+(q+2*t)) := by
    unfold rows at p ⊢
    by_cases ev : z%2=0
    · simp only [ev,if_true] at p
      rw [if_neg (by omega),show (z+(q+2*t)-q)/2=t+z/2 by omega]
      exact ik A ht p
    · simp only [ev,if_false] at p
      rw [if_pos (by omega)]
      have := ipos A p
      have := ipos A ht
      exact A.top.2 _ (by omega)
  have evenBase {v : Int} (k : K A v) : H A q (2*v) := by
    induction k with
    | zero => exact .zero
    | @step z d _ hd ih =>
      rw [Int.mul_add]
      exact .step ih (List.mem_append_left _ (List.mem_map.mpr ⟨_,hd,rfl⟩))
  constructor
  · intro p
    induction p with
    | zero => exact (show K A 0 from .zero)
    | @step z d _ hd ih =>
      rcases List.mem_append.mp hd with hd|hd
      · obtain ⟨k,hk,rfl⟩:=List.mem_map.mp hd
        exact step ih (coin hk)
      · simp only [List.mem_cons,List.not_mem_nil,or_false] at hd
        rcases hd with rfl|rfl
        · simpa using addOdd ih ((ideal A 0).2 (Or.inl .zero))
        · exact addOdd ih ((ideal A _).2 (Or.inr (by rw [Int.sub_self]; exact .zero)))
  · intro p
    unfold rows at p
    split at p
    · rename_i even
      exact (show 2*(n/2)=n by omega) ▸ evenBase p
    · rename_i odd
      rcases (ideal A _).1 p with k|k
      · have v:=addRep (coin (C:=hc A q) (c:=q) (by simp [hc])) (evenBase k)
        exact (show q+2*((n-q)/2)=n by omega) ▸ v
      · have v:=addRep (coin (C:=hc A q) (c:=q+2*c A) (by simp [hc])) (evenBase k)
        exact (show q+2*c A+2*((n-q)/2-c A)=n by omega) ▸ v

private theorem sy (A : Data) {q : Int} (hi : A.F<q) (qo : q%2=1) :
    symmetric (H A q) (q+2*A.F) := by
  rw [model A hi qo]
  intro n
  by_cases ev : n%2=0
  · simp only [rows,ev,if_true,show (q+2*A.F-n)%2≠0 by omega,if_false,I]
    rw [show A.F-(q+2*A.F-n-q)/2=n/2 by omega]
    exact Classical.not_not.symm
  · simp only [rows,ev,if_false,show (q+2*A.F-n)%2=0 by omega,if_true,I]
    rw [show (q+2*A.F-n)/2=A.F-(n-q)/2 by omega]

private theorem gap (A : Data) {q : Int} (hi : A.F<q) (qo : q%2=1) :
    greatestGap (H A q) (q+2*A.F) := by
  constructor
  · intro p
    have nn:=(sy A hi qo (q+2*A.F)).1 p
    rw [Int.sub_self] at nn
    exact nn .zero
  · intro n hn
    rw [model A hi qo]
    unfold rows
    split
    · exact A.top.2 _ (by have:=A.apos; have:=A.af; omega)
    · intro k
      have nz:=(rep_rules A.pos).nonneg k
      omega

private theorem scale (A : Data) (n : Int) : S A n ↔ ∃ k, K A k ∧ n=4*k := by
  rw [show S A=Rep (dbl (dbl A.C)) by rfl,SymmetricHalf.doubled]
  constructor
  · rintro ⟨j,h,rfl⟩
    obtain ⟨k,h,e⟩:=(SymmetricHalf.doubled A.C j).1 h
    exact ⟨k,h,by omega⟩
  · rintro ⟨k,h,rfl⟩
    exact ⟨2*k,(SymmetricHalf.doubled _ _).2 ⟨k,h,rfl⟩,by omega⟩

private theorem legalY (A : Data) {q : Int} (hi : A.F<q) (qo : q%2=1) :
    legal (T A q) (y A q) := by
  have cp : 0<c A ∧ c A<q := by dsimp [c]; have:=A.apos; have:=A.af; omega
  have qp : 0<q := by omega
  refine ⟨by dsimp [y]; omega,?_⟩
  rintro ⟨k,z,hz,e⟩
  obtain ⟨v,hv,rfl⟩:=(scale A z).1 hz
  have nz:=(rep_rules A.pos).nonneg hv
  unfold y at e
  cases k with
  | zero => simp at e; omega
  | succ k =>
    cases k with
    | zero =>
      simp at e
      have eq : v=c A := by omega
      have impossible:=A.shift _ cp.1 (eq ▸ hv)
      exact A.top.1 ((show A.a+c A=A.F by dsimp [c]; omega) ▸ impossible)
    | succ k =>
      cases k with
      | zero => simp at e; omega
      | succ k =>
        have non:=Int.mul_nonneg (Int.natCast_nonneg k) (show 0≤2*q by omega)
        simp [Int.natCast_succ,Int.add_mul] at e
        omega

private theorem eqE (A : Data) (q : Int) : E A q=Rep (dbl (hc A q)) := by
  unfold E T S hc dbl y
  rw [←append_coin,←append_coin]
  simp [List.map_append,Int.mul_add]
  rw [show 4*c A=2*(2*c A) by omega]

private theorem hpos (A : Data) {q : Int} (hi : A.F<q) : ∀ d∈hc A q, 0≤d := by
  intro d hd
  rcases List.mem_append.mp hd with hd|hd
  · obtain ⟨k,hk,rfl⟩:=List.mem_map.mp hd
    have:=A.pos k hk; omega
  · simp at hd
    have:=A.apos; have:=A.af
    dsimp [c] at hd
    omega

private theorem split (A : Data) {q m : Int} (hi : A.F<q) (qo : q%2=1)
    (hm : legal (E A q) m) (out : ¬listed A q m) :
    NPos (adjoin (E A q) m) ∨ adjoin (T A q) m (y A q) := by
  have lo:=hm.1
  have raiseK {k : Int} (hk : K A k) : S A (4*k) := (scale A _).2 ⟨k,hk,rfl⟩
  by_cases mult : m%4=0
  · right
    have eq : m=4*(m/4) := by omega
    have notrep : ¬K A (m/4) := fun k => hm.2 (eq ▸ old_mem _ (old_mem _ (raiseK k)))
    have can : adjoin (K A) (m/4) (c A) := by
      apply Classical.byContradiction
      intro nc
      exact out (Or.inl ⟨_,eq,by omega,notrep,nc⟩)
    obtain ⟨t,z,hz,hc⟩:=can
    refine ⟨t,4*z+2*q,⟨1,4*z,raiseK hz,by simp⟩,?_⟩
    unfold y
    rw [hc,Int.mul_add,Int.mul_left_comm 4 (t:Int),←eq]
    omega
  let s:=if m%2=1 then m else m/2
  have cases : m=s ∨ m=2*s := by dsimp [s]; split <;> omega
  have so : s%2=1 := by dsimp [s]; split <;> omega
  let u:=(s-q)/2
  have repS : s=q+2*u := by dsimp [u]; omega
  by_cases restore : K A (c A-u)
  · right
    rcases cases with eq|eq
    · exact ⟨2,_,old_mem _ (raiseK restore),by unfold y; omega⟩
    · exact ⟨1,_,old_mem _ (raiseK restore),by unfold y; omega⟩
  have iu : I A u := by
    intro k
    exact out (Or.inr ⟨u,k,restore,by omega⟩)
  have mem : H A q s := by
    rw [model A hi qo]
    simp only [rows,show s%2≠0 by omega,if_false]
    exact iu
  rcases cases with eq|eq
  · left
    rw [eqE,eq]
    exact SymmetricHalf.member_N (hpos A hi) (gap A hi qo) (sy A hi qo)
      (by have:=A.apos; have:=A.af; omega) so (by omega) mem
  · exact False.elim (hm.2 (eqE A q ▸ (SymmetricHalf.doubled _ m).2 ⟨s,mem,eq⟩))

theorem exclude (A : Data) {q : Int} (hi : A.F<q) (qo : q%2=1)
    (test : ∀ m, listed A q m → legal (E A q) m → NPos (adjoin (E A q) m)) :
    NPos (T A q) := by
  let b:=2*(q+2*A.F+2)
  have tail : ∀ n, b≤n → n%2=0 → E A q n := by
    intro n hn ne
    rw [eqE]
    exact (SymmetricHalf.doubled _ _).2
      ⟨n/2,(gap A hi qo).2 _ (by dsimp [b] at hn; omega),by omega⟩
  have dec : PPos (E A q) ∨ NPos (E A q) := by
    apply LastEven.even_outcome ((List.range (b.toNat+1)).map Int.ofNat)
      (old_mem _ (old_mem _ .zero)) b tail
    intro m hm ev
    have le : m<b := by apply Classical.byContradiction; intro nh; exact hm.2 (tail m (by omega) ev)
    exact List.mem_map.mpr ⟨m.toNat,List.mem_range.mpr (by omega),by change (m.toNat:Int)=m; have:=hm.1; omega⟩
  rcases dec with p|⟨m,hm,p⟩
  · exact .mk _ (legalY A hi qo) p
  by_cases inside : listed A q m
  · exact False.elim (incompatibleP p (test m inside hm))
  rcases split A hi qo hm inside with n|restore
  · exact False.elim (incompatibleP p n)
  · have rs : MonoidRules (S A) := by
      apply rep_rules
      intro d hd
      obtain ⟨k,hk,rfl⟩:=List.mem_map.mp hd
      obtain ⟨v,hv,rfl⟩:=List.mem_map.mp hk
      have:=A.pos v hv; omega
    have rules:=adjoin_rules (adjoin_rules rs (m:=2*q) (by have:=A.apos; have:=A.af; omega))
      (m:=m) (by have:=hm.1; omega)
    change PPos (adjoin (adjoin (T A q) (y A q)) m) at p
    rw [shift_comm,absorbed rules restore] at p
    exact .mk m ⟨hm.1,fun h => hm.2 (old_mem _ h)⟩ p

end Sylver.TypeTwo
#print axioms Sylver.TypeTwo.exclude
