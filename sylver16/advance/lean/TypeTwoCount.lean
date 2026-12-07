import TypeTwo
namespace Sylver.TypeTwo
attribute [local instance] Classical.propDecidable

private noncomputable def selectPrefix (P : Nat → Prop) (n : Nat) :=
  (List.range n).filter (fun i => decide (P i))
private noncomputable abbrev num (P : Nat → Prop) (n : Nat) := (selectPrefix P n).length

private theorem step (P : Nat → Prop) (n : Nat) :
    num P (n+1)=num P n + (if P n then 1 else 0) := by
  by_cases h : P n <;> simp [num,selectPrefix,List.range_succ,h]

private theorem balance (P Q : Nat → Prop) (n : Nat) :
    num (fun i => P i ∧ ¬Q i) n + num Q n =
    num P n + num (fun i => Q i ∧ ¬P i) n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [step]
    by_cases p : P n <;> by_cases q : Q n <;> simp [p,q] <;> omega

private theorem one (u n : Nat) : num (fun i => i=u) n = if u<n then 1 else 0 := by
  induction n with
  | zero => simp [num,selectPrefix]
  | succ n ih =>
    rw [step,ih]
    split <;> split <;> split <;> omega

private def kP (A : Data) (i : Nat) := K A (i:Int)
private def tr (A : Data) (i : Nat) := K A ((i:Int)-A.a)

private theorem low (A : Data) {n : Nat} (hn : n≤A.a.toNat) : num (tr A) n=0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have no : ¬tr A n := by
      intro h
      have nz:=(rep_rules A.pos).nonneg h
      have:=A.apos
      omega
    simp [step,no,ih (by omega)]

private theorem translate (A : Data) (n : Nat) :
    num (tr A) (A.a.toNat+n)=num (kP A) n := by
  induction n with
  | zero => exact low A (by omega)
  | succ n ih =>
    rw [show A.a.toNat+(n+1)=(A.a.toNat+n)+1 by omega,step,step,ih]
    have eq : tr A (A.a.toNat+n) ↔ kP A n := by
      unfold tr kP
      rw [show ((A.a.toNat+n:Nat):Int)-A.a=n by have:=A.apos; omega]
    simp [eq]

private theorem saturated (A : Data) (b : Nat) :
    num (kP A) (A.F.toNat+1+b) = num (kP A) (A.F.toNat+1)+b := by
  induction b with
  | zero => rfl
  | succ b ih =>
    rw [show A.F.toNat+1+(b+1)=(A.F.toNat+1+b)+1 by omega,step,ih]
    have yes : kP A (A.F.toNat+1+b) := A.top.2 _ (by have:=A.apos; have:=A.af; omega)
    rw [if_pos yes]
    omega

private theorem single (A : Data) (i : Nat) :
    tr A i ∧ ¬kP A i ↔ i=A.a.toNat := by
  constructor
  · rintro ⟨k,no⟩
    have nz:=(rep_rules A.pos).nonneg k
    have := A.apos
    by_cases hi : 0<(i:Int)-A.a
    · have yes:=A.shift _ hi k
      rw [show A.a+((i:Int)-A.a)=i by omega] at yes
      exact False.elim (no yes)
    · omega
  · intro e
    have same : (i:Int)=A.a := by have:=A.apos; omega
    unfold tr kP
    rw [same,Int.sub_self]
    exact ⟨.zero,A.missing⟩

noncomputable def offsets (A : Data) : List Int :=
  (selectPrefix (fun i => kP A i ∧ ¬tr A i) (A.F.toNat+1+A.a.toNat)).map (fun (i : Nat) => A.F-(i:Int))

theorem exact_count (A : Data) : (offsets A).length=A.a.toNat+1 := by
  unfold offsets
  rw [List.length_map]
  let n:=A.F.toNat+1+A.a.toNat
  have b:=balance (kP A) (tr A) n
  have same : (fun i => tr A i ∧ ¬kP A i)=(fun i => i=A.a.toNat) :=
    funext (fun i => propext (single A i))
  rw [same,one,if_pos (show A.a.toNat<n by dsimp [n]; omega)] at b
  have l:=translate A (A.F.toNat+1)
  have r:=saturated A A.a.toNat
  rw [show A.a.toNat+(A.F.toNat+1)=n by dsimp [n]; omega] at l
  change num (fun i => kP A i ∧ ¬tr A i) n=A.a.toNat+1
  change num (kP A) n=_ at r
  omega

theorem offset_spec (A : Data) (u : Int) :
    u∈offsets A ↔ K A (A.F-u) ∧ ¬K A (c A-u) := by
  constructor
  · intro h
    obtain ⟨k,hk,e⟩:=List.mem_map.mp h
    obtain ⟨_,test⟩:=List.mem_filter.mp hk
    have ok : kP A k ∧ ¬tr A k := @of_decide_eq_true _ (Classical.propDecidable _) test
    unfold kP tr at ok
    rw [show A.F-u=k by omega,show c A-u=(k:Int)-A.a by dsimp [c]; omega]
    exact ok
  · rintro ⟨yes,no⟩
    let k:=(A.F-u).toNat
    have nn:=(rep_rules A.pos).nonneg yes
    have eq : (k:Int)=A.F-u := by dsimp [k]; omega
    have bound : (k:Int)-A.a≤A.F := by
      apply Classical.byContradiction
      intro nh
      exact no (A.top.2 _ (by dsimp [c]; omega))
    unfold offsets selectPrefix
    apply List.mem_map.mpr
    refine ⟨k,List.mem_filter.mpr ⟨List.mem_range.mpr (by have:=A.apos; have:=A.af; omega),?_⟩,by omega⟩
    apply @decide_eq_true _ (Classical.propDecidable _)
    change K A (k:Int) ∧ ¬K A ((k:Int)-A.a)
    rw [eq,show A.F-u-A.a=c A-u by dsimp [c]; omega]
    exact ⟨yes,no⟩

end Sylver.TypeTwo
#print axioms Sylver.TypeTwo.exact_count
#print axioms Sylver.TypeTwo.offset_spec
