import G4Reflection
import SymmetricHalf
import LastEven
namespace Sylver.EdgeTen
open G4Reflection

abbrev G := Rep [16,20,28]
abbrev T (q : Int) := adjoin G (2*q)
abbrev E (q : Int) := adjoin (T q) (2*q+12)
abbrev H (q : Int) := Rep [8,10,14,q,q+6]
def menu (q : Int) : List Int :=
  [8,24,q-6,q+2,q+4,q+12,2*(q-6),2*(q+2),2*(q+4),2*(q+12)]

private theorem gr : MonoidRules G := rep_rules (by intro c hc; simp at hc; omega)

private theorem lift {d : Int} (h : K d) : G (4*d) := by
  have r:=base_rep h
  clear h
  induction r with
  | zero => exact .zero
  | @step z c _ hc ih =>
    rw [Int.mul_add]
    exact .step ih (by simp at hc ⊢; omega)

private theorem base_shape {z : Int} (hz : G z) : z%4=0 ∧ (z=0 ∨ 16≤z) := by
  induction hz with
  | zero => decide
  | @step z c _ hc ih => simp at hc; omega

private theorem pair_legal {q : Int} (hi : 7≤q) (odd : q%2=1) :
    legal (T q) (2*q+12) := by
  refine ⟨by omega,?_⟩
  rintro ⟨k,z,hz,e⟩
  have props := base_shape hz
  cases k with
  | zero => simp at e; omega
  | succ k =>
    cases k with
    | zero => simp at e; omega
    | succ k =>
      have non:=Int.mul_nonneg (Int.natCast_nonneg k) (show 0≤2*q by omega)
      simp [Int.natCast_succ,Int.add_mul] at e
      omega

private theorem model (q : Int) : E q = Rep ([8,10,14,q,q+6].map (2*·)) := by
  unfold E T
  rw [←append_coin,←append_coin]
  simp [Int.mul_add]

private theorem gap {q : Int} (hi : 7≤q) (odd : q%2=1) :
    greatestGap (H q) (q+12) := by
  unfold H
  rw [generated odd (by omega)]
  constructor
  · simp [board,I,show (q+12)%2≠0 by omega] <;> omega
  · intro n hn
    unfold board K I
    split <;> omega

private theorem corridor {q s : Int} (hi : 7≤q) (qo : q%2=1) (so : s%2=1)
    (out : s∉menu q ∨ 2*s∉menu q) : K ((q+6-s)/2) ∨ H q s := by
  unfold H
  rw [generated qo (by omega)]
  simp only [board,show s%2≠0 by omega,if_false]
  simp [menu] at out
  unfold K I
  omega

private theorem split {q m : Int} (hi : 7≤q) (qo : q%2=1)
    (hm : legal (E q) m) (outside : m∉menu q) :
    NPos (adjoin (E q) m) ∨ adjoin (T q) m (2*q+12) := by
  have lo:=hm.1
  by_cases odd : m%2=1
  · rcases corridor hi qo odd (Or.inl outside) with k|mem
    · exact Or.inr ⟨2,_,old_mem _ (lift k),by omega⟩
    · left
      rw [model]
      exact SymmetricHalf.member_N (by intro c hc; simp at hc; omega) (gap hi qo)
        (generated qo (by omega) ▸ converse qo) (by omega) odd lo mem
  by_cases four : m%4=0
  · have bad : ¬K (m/4) := by
      intro k
      have mem:=old_mem (2*q+12) (old_mem (2*q) (lift k))
      apply hm.2
      exact (show 4*(m/4)=m by omega) ▸ mem
    simp [menu] at outside
    unfold K at bad
    have self : T q (2*q) := ⟨1,0,.zero,by simp⟩
    by_cases small : m=4
    · exact Or.inr ⟨3,_,self,by omega⟩
    · exact Or.inr ⟨1,_,self,by omega⟩
  have eq : 2*(m/2)=m := by omega
  have no : 2*(m/2)∉menu q := by rwa [eq]
  rcases corridor hi qo (show (m/2)%2=1 by omega) (Or.inr no) with k|mem
  · exact Or.inr ⟨1,_,old_mem _ (lift k),by omega⟩
  · apply False.elim
    apply hm.2
    rw [model]
    exact (SymmetricHalf.doubled _ _).2 ⟨m/2,mem,eq.symm⟩

theorem exclude {q : Int} (hi : 7≤q) (qo : q%2=1)
    (tests : ∀ m∈menu q, legal (E q) m → NPos (adjoin (E q) m)) : NPos (T q) := by
  let b:=2*(q+14)
  have tail : ∀ n, b≤n → n%2=0 → E q n := by
    intro n hn ne
    rw [model]
    exact (SymmetricHalf.doubled _ _).2 ⟨n/2,(gap hi qo).2 _ (by dsimp [b] at hn; omega),by omega⟩
  have dec : PPos (E q) ∨ NPos (E q) := by
    apply LastEven.even_outcome ((List.range (b.toNat+1)).map Int.ofNat)
      (old_mem _ (old_mem _ gr.zero)) b tail
    intro m hm even
    have le : m<b := by apply Classical.byContradiction; intro nh; exact hm.2 (tail m (by omega) even)
    exact List.mem_map.mpr ⟨m.toNat,List.mem_range.mpr (by omega),by change (m.toNat:Int)=m; have := hm.1; omega⟩
  rcases dec with p|⟨m,hm,p⟩
  · exact .mk _ (pair_legal hi qo) p
  by_cases inside : m∈menu q
  · exact False.elim (incompatibleP p (tests m inside hm))
  rcases split hi qo hm inside with n|restore
  · exact False.elim (incompatibleP p n)
  · have rules := adjoin_rules (adjoin_rules gr (m:=2*q) (by omega)) (m:=m) (by have:=hm.1; omega)
    change PPos (adjoin (adjoin (T q) (2*q+12)) m) at p
    rw [shift_comm,absorbed rules restore] at p
    exact .mk m ⟨hm.1,fun h => hm.2 (old_mem _ h)⟩ p

theorem ten_witness {q : Int} (hi : 7≤q) (qo : q%2=1) (root : PPos (T q)) :
    ∃ m∈menu q, legal (E q) m ∧ PPos (adjoin (E q) m) := by
  obtain ⟨all⟩:=root
  obtain ⟨m,hm,p⟩:=all _ (pair_legal hi qo)
  by_cases inside : m∈menu q
  · exact ⟨m,inside,hm,p⟩
  rcases split hi qo hm inside with n|restore
  · exact False.elim (incompatibleP p n)
  · have rules := adjoin_rules (adjoin_rules gr (m:=2*q) (by omega)) (m:=m) (by have:=hm.1; omega)
    change PPos (adjoin (adjoin (T q) (2*q+12)) m) at p
    rw [shift_comm,absorbed rules restore] at p
    exact False.elim (incompatibleP p (all m ⟨hm.1,fun h => hm.2 (old_mem _ h)⟩))

end Sylver.EdgeTen
#print axioms Sylver.EdgeTen.exclude
