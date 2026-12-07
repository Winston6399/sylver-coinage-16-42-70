import Window76Chains
namespace Sylver.Window76.Chains
open Fourth76

def witness : List Code := [(1,4),(1,12),(1,22),(0,100),(1,30),(1,42),(1,50),
                            (2,-8),(2,28),(2,52)]

private def band (m z : Int) :=
  (z%16=0 ∧ 0≤z) ∨ (z%16=4 ∧ m≤z) ∨ (z%16=8 ∧ 40≤z) ∨ (z%16=12 ∧ 76≤z)

private theorem baseBand {z : Int} (hz : base z) : band 116 z := by
  induction hz with
  | zero => unfold band; decide
  | @step n c _ hc ih =>
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hc
    rcases hc with rfl|rfl|rfl <;> unfold band at * <;> omega

private theorem fixedBand {z : Int} (hz : adjoin base 100 z) : band 100 z := by
  obtain ⟨k,s,hs,rfl⟩:=hz
  have h:=baseBand hs
  change band 100 (s+(k:Int)*100)
  cases k with
  | zero => unfold band at *; simp; omega
  | succ k =>
    have hv : ((k.succ:Int)*100)%4=0 := by omega
    have hspos : 0≤s := by unfold band at h; omega
    have hsmod : s%4=0 := by unfold band at h; omega
    unfold band
    omega

private theorem movingTest {q x y : Int} (lo : 43≤q) (hx : q≤x) (hy : y≤2*q+52)
    (impossible : ∀ j ∈ ([0,1]:List Int), ∀ k ∈ ([0,1,2,3]:List Int),
      ¬band 116 (y-j*(2*q)-k*x)) : ¬adjoin (row q) x y := by
  rintro ⟨k,_,⟨j,s,hs,rfl⟩,eq⟩
  have hb:=baseBand hs
  have spos : 0≤s := by unfold band at hb; omega
  have jpos : 0≤(j:Int)*(2*q) := Int.mul_nonneg (by omega) (by omega)
  have kpos : 0≤(k:Int)*x := Int.mul_nonneg (by omega) (by omega)
  have bj : (j:Int)≤1 := by
    apply Classical.byContradiction; intro no
    have h:=Int.mul_le_mul_of_nonneg_right (show (2:Int)≤j by omega) (show 0≤2*q by omega)
    omega
  have bk : (k:Int)≤3 := by
    apply Classical.byContradiction; intro no
    have h:=Int.mul_le_mul_of_nonneg_right (show (4:Int)≤k by omega) (show 0≤x by omega)
    omega
  apply impossible j (by simp; omega) k (by simp; omega)
  rwa [show y-(j:Int)*(2*q)-(k:Int)*x=s by omega]

private theorem fixedTest {q y : Int} (lo : 43≤q) (hy : y≤2*q+52)
    (impossible : ∀ j ∈ ([0,1]:List Int), ¬band 100 (y-j*(2*q))) :
    ¬adjoin (row q) 100 y := by
  rw [shift_comm]
  rintro ⟨j,s,hs,eq⟩
  have hb:=fixedBand hs
  have spos : 0≤s := by unfold band at hb; omega
  have bj : (j:Int)≤1 := by
    apply Classical.byContradiction; intro no
    have h:=Int.mul_le_mul_of_nonneg_right (show (2:Int)≤j by omega) (show 0≤2*q by omega)
    omega
  apply impossible j (by simp; omega)
  rwa [show y-(j:Int)*(2*q)=s by omega]

set_option maxRecDepth 20000
set_option maxHeartbeats 100000000

theorem noncontainment {q : Int} (lo : 43≤q) (odd : q%2=1)
    {a b : Code} (ha : a∈witness) (hb : b∈witness) (ne : a≠b) :
    ¬adjoin (row q) (value q a) (value q b) := by
  simp only [witness,List.mem_cons,List.not_mem_nil,or_false] at ha hb
  rcases ha with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
    rcases hb with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals first | exact (ne rfl).elim | clear ne
  all_goals simp only [value,Int.one_mul,Int.zero_mul,Int.zero_add]
  all_goals first
    | apply fixedTest lo (by omega)
      intro j hj
      simp only [List.mem_cons,List.not_mem_nil,or_false] at hj
      rcases hj with rfl|rfl <;> unfold band <;> omega
    | apply movingTest lo (by omega) (by omega)
      intro j hj k hk
      simp only [List.mem_cons,List.not_mem_nil,or_false] at hj hk
      rcases hj with rfl|rfl <;> rcases hk with rfl|rfl|rfl|rfl <;> unfold band <;> omega

private theorem ten_codes : witness.length=10 ∧ witness.Nodup ∧ witness ⊆ codes := by
  decide +kernel

theorem legal_witness {q : Int} (lo : 43≤q) (odd : q%2=1) {b : Code} (hb : b∈witness) :
    legal (row q) (value q b) := by
  constructor
  · simp only [witness,List.mem_cons,List.not_mem_nil,or_false] at hb
    rcases hb with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> simp [value] <;> omega
  · intro h
    by_cases eq : b=(0,100)
    · exact noncontainment lo odd (a:=(1,4)) (by decide) hb (by rw [eq]; decide) (old_mem _ h)
    · exact noncontainment lo odd (a:=(0,100)) (by decide) hb (Ne.symm eq) (old_mem _ h)

theorem ten_distinct {q : Int} (lo : 43≤q) (odd : q%2=1) :
    (witness.map (value q)).length=10 ∧ (witness.map (value q)).Nodup := by
  refine ⟨by simpa using ten_codes.1, List.pairwise_map.mpr ?_⟩
  apply List.Pairwise.imp_of_mem _ ten_codes.2.1
  intro a b ha hb ne eq
  apply noncontainment lo odd ha hb ne
  exact ⟨1,0,(adjoin_rules (rep_rules (by intro c hc; simp at hc; omega)) (by omega)).zero,
    by omega⟩

theorem exact_width {q : Int} (lo : 43≤q) (odd : q%2=1) :
    (∀ xs : List Int, xs.Nodup → xs ⊆ menu q → antichain q xs → xs.length≤10) ∧
    ∃ xs : List Int, xs.length=10 ∧ xs.Nodup ∧ xs ⊆ menu q ∧
      (∀ x ∈ xs, legal (row q) x) ∧ antichain q xs := by
  refine ⟨antichain_at_most_ten q, witness.map (value q),
    (ten_distinct lo odd).1,(ten_distinct lo odd).2,?_,?_,?_⟩
  · intro x hx
    obtain ⟨c,hc,rfl⟩:=List.mem_map.mp hx
    rw [←covers]
    exact List.mem_map.mpr ⟨c,ten_codes.2.2 hc,rfl⟩
  · intro x hx
    obtain ⟨c,hc,rfl⟩:=List.mem_map.mp hx
    exact legal_witness lo odd hc
  · intro x hx y hy lt
    obtain ⟨a,ha,rfl⟩:=List.mem_map.mp hx
    obtain ⟨b,hb,rfl⟩:=List.mem_map.mp hy
    exact noncontainment lo odd ha hb (by intro eq; subst b; omega)

end Sylver.Window76.Chains
#print axioms Sylver.Window76.Chains.noncontainment
#print axioms Sylver.Window76.Chains.ten_distinct
#print axioms Sylver.Window76.Chains.exact_width
