import Game
namespace Sylver.Period

def boundedTranslate (S : Int → Prop) (m : Int) (k : Nat) (n : Int) :=
  ∃ j : Nat, j<k ∧ ∃ a, S a ∧ n=a+↑j*m

/-- One doubling step in the ordinary-gap-bitset verifier. -/
theorem prefix_double (S : Int → Prop) (m : Int) (k : Nat) (n : Int) :
    boundedTranslate S m (2*k) n ↔ boundedTranslate S m k n ∨ boundedTranslate S m k (n-↑k*m) := by
  constructor
  · rintro ⟨j,hj,a,ha,eq⟩
    by_cases small : j<k
    · exact Or.inl ⟨j,small,a,ha,eq⟩
    · right
      refine ⟨j-k,by omega,a,ha,?_⟩
      have le : k≤j := by omega
      rw [Int.ofNat_sub le,Int.sub_mul]
      omega
  · rintro (⟨j,hj,a,ha,eq⟩|⟨j,hj,a,ha,eq⟩)
    · exact ⟨j,by omega,a,ha,eq⟩
    · refine ⟨k+j,by omega,a,ha,?_⟩
      rw [Int.natCast_add,Int.add_mul]
      omega

/-- Above this coefficient bound the restricted translates give full membership. -/
theorem prefix_complete {S : Int → Prop} (rules : MonoidRules S)
    {m n : Int} (mp : 0<m) {k : Nat} (bound : n<↑k*m) :
    adjoin S m n ↔ boundedTranslate S m k n := by
  constructor
  · rintro ⟨j,a,ha,eq⟩
    refine ⟨j,?_,a,ha,eq⟩
    apply Classical.byContradiction
    intro bad
    have le : (k:Int)≤j := by omega
    have product := Int.mul_le_mul_of_nonneg_right le (by omega : 0≤m)
    have := rules.nonneg ha
    omega
  · rintro ⟨j,_,a,ha,eq⟩
    exact ⟨j,a,ha,eq⟩

/-- When a smaller move absorbs a larger one, it remains a winning reply. -/
theorem restore {S : Int → Prop} (rules : MonoidRules S) {w t : Int}
    (hw : legal S w) (ht : w<t) (inside : adjoin S w t) (p : PPos (adjoin S w)) :
    NPos (adjoin S t) := by
  have safe : legal (adjoin S t) w := by
    refine ⟨hw.1, ?_⟩
    rintro ⟨k,z,hz,h⟩
    cases k with
    | zero => simp at h; exact hw.2 (h ▸ hz)
    | succ k =>
      have := rules.nonneg hz
      have := Int.mul_nonneg (Int.natCast_nonneg k) (show 0≤t by have := hw.1; omega)
      simp [Int.add_mul] at h
      omega
  apply NPos.mk w safe
  rw [shift_comm, absorbed (adjoin_rules rules (by have := hw.1; omega)) inside]
  exact p

def base : List Int := [16,30,40,58,68]

private theorem progression {a n : Int} (ha : Rep base a)
    (le : a≤n) (r : (n-a)%16=0) : Rep base n := by
  have eq : n=a+↑(((n-a)/16).toNat)*(16:Int) := by omega
  rw [eq]
  exact addRep ha (mulRep (coin (by simp [base])) _)

/-- The even part contains the entire even tail starting at 84. -/
theorem even_conductor {n : Int} (b : 84≤n) (e : n%2=0) : Rep base n := by
  have a : Rep base 30 := coin (by simp [base])
  have c : Rep base 40 := coin (by simp [base])
  have d : Rep base 58 := coin (by simp [base])
  have f : Rep base 68 := coin (by simp [base])
  have r : n%16=0 ∨ n%16=2 ∨ n%16=4 ∨ n%16=6 ∨ n%16=8 ∨ n%16=10 ∨ n%16=12 ∨ n%16=14 := by omega
  rcases r with r|r|r|r|r|r|r|r
  · exact progression .zero (by omega) (by omega)
  · exact progression (addRep c d) (by omega) (by omega)
  · exact progression f (by omega) (by omega)
  · exact progression (addRep a c) (by omega) (by omega)
  · exact progression c (by omega) (by omega)
  · exact progression d (by omega) (by omega)
  · exact progression (addRep a a) (by omega) (by omega)
  · exact progression a (by omega) (by omega)

private theorem even_base {n : Int} (m : Rep base n) : n%2=0 := by
  induction m with
  | zero => decide
  | @step n c _ h ih =>
    simp [base] at h
    rcases h with h|h|h|h|h <;> omega

/-- The finite P proof for move 55 implies the genuinely infinite tail of N outcomes. -/
theorem beyond137 (p : PPos (adjoin (Rep base) 55)) {t : Int}
    (large : 137<t) (odd : t%2=1) : NPos (adjoin (Rep base) t) := by
  have rules : MonoidRules (Rep base) := rep_rules (by intro c h; simp [base] at h; omega)
  have legal55 : legal (Rep base) 55 := ⟨by decide, fun h => by have := even_base h; omega⟩
  apply restore rules legal55 (by omega) _ p
  exact ⟨1,t-55,even_conductor (by omega) (by omega),by omega⟩

def row58 : List Int := [16,40,68,86,58]

private theorem row58_step {a n : Int} (ha : Rep row58 a)
    (le : a≤n) (r : (n-a)%16=0) : Rep row58 n := by
  have eq : n=a+↑(((n-a)/16).toNat)*(16:Int) := by omega
  rw [eq]
  exact addRep ha (mulRep (coin (by simp [row58])) _)

theorem row58_conductor {n : Int} (b : 112≤n) (e : n%2=0) : Rep row58 n := by
  have a : Rep row58 40 := coin (by simp [row58])
  have c : Rep row58 68 := coin (by simp [row58])
  have d : Rep row58 86 := coin (by simp [row58])
  have f : Rep row58 58 := coin (by simp [row58])
  have r : n%16=0 ∨ n%16=2 ∨ n%16=4 ∨ n%16=6 ∨ n%16=8 ∨ n%16=10 ∨ n%16=12 ∨ n%16=14 := by omega
  rcases r with r|r|r|r|r|r|r|r
  · exact row58_step .zero (by omega) (by omega)
  · exact row58_step (addRep a f) (by omega) (by omega)
  · exact row58_step c (by omega) (by omega)
  · exact row58_step d (by omega) (by omega)
  · exact row58_step a (by omega) (by omega)
  · exact row58_step f (by omega) (by omega)
  · exact row58_step (addRep a c) (by omega) (by omega)
  · exact row58_step (addRep c f) (by omega) (by omega)

theorem beyond197 (p : PPos (adjoin (Rep row58) 87)) {t : Int}
    (large : 197<t) (odd : t%2=1) : NPos (adjoin (Rep row58) t) := by
  have rules : MonoidRules (Rep row58) := rep_rules (by intro c h; simp [row58] at h; omega)
  have parity : ∀ {n}, Rep row58 n → n%2=0 := by
    intro n hn
    induction hn with
    | zero => decide
    | @step n c _ hc ih =>
      simp [row58] at hc
      rcases hc with hc|hc|hc|hc|hc <;> omega
  have leg : legal (Rep row58) 87 := ⟨by decide, fun h => by have := parity h; omega⟩
  apply restore rules leg (by omega) _ p
  exact ⟨1,t-87,row58_conductor (by omega) (by omega),by omega⟩

#print axioms beyond137
#print axioms beyond197
end Sylver.Period
