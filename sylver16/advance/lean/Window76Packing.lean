import Window76Transfers
namespace Sylver.Window76
open Fourth76

private theorem separated {m a b : Int} (fm : m∈fixed) (lo : 43≤a) (odd : a%2=1)
    (lt : a<b) (same : a%8=b%8)
    (left : PPos (adjoin (row a) m)) (right : PPos (adjoin (row b) m)) : False := by
  have divis : m%4=0 ∧ 0≤m := by simp [fixed] at fm; omega
  have rules : MonoidRules (adjoin base m) :=
    adjoin_rules (rep_rules (by intro c hc; simp at hc; omega)) divis.2
  have mult : ∀ {z}, base z → z%4=0 := by
    intro z hz
    induction hz with
    | zero => decide
    | @step z c _ hc ih => simp at hc; omega
  have legalA : legal (adjoin base m) (2*a) := by
    refine ⟨by omega,?_⟩
    rintro ⟨k,z,hz,e⟩
    have h:=mult hz
    have product : ((k:Int)*m)%4=0 := by rw [Int.mul_emod,divis.1]; simp
    omega
  have h:=mulRep (coin (C:=[16,40,76]) (c:=16) (by decide)) ((b-a)/8).toNat
  have inc : adjoin (adjoin base m) (2*a) (2*b) :=
    ⟨1,_,old_mem m h,by omega⟩
  change PPos (adjoin (adjoin base (2*a)) m) at left
  change PPos (adjoin (adjoin base (2*b)) m) at right
  rw [shift_comm] at left right
  exact comparable_not_both rules legalA (by omega) inc left right

def shifts (q : Int) := gaps.flatMap (fun d =>
  [q-2*d,q+2*d,2*(q-2*d),2*(q+2*d)])

theorem five_rows (prior : earlier) (more : extra) (qs : List Int)
    (uniq : qs.Nodup) (many : 4<qs.length)
    (valid : ∀ q∈qs, 43≤q ∧ q%2=1) (same : ∀ a∈qs, ∀ b∈qs, a%8=b%8)
    (noShift : ∀ q∈qs, ∀ m∈shifts q, legal (row q) m → ¬PPos (adjoin (row q) m)) :
    NPos base := by
  classical
  apply Classical.byContradiction
  intro no
  have find (q : Int) (hq : q∈qs) : ∃ m∈fixed, PPos (adjoin (row q) m) := by
    obtain ⟨lo,odd⟩:=valid q hq
    obtain ⟨m,inside,hm,p⟩:=witness_or_win (by omega) odd (all_exclusions lo odd prior more) no
    rcases List.mem_append.mp inside with h|h
    · exact ⟨m,h,p⟩
    · exact False.elim (noShift q hq m h hm p)
  let f (q : Int) : Int := if h : q∈qs then (find q h).choose else 0
  have good (q : Int) (h : q∈qs) : f q∈fixed ∧ PPos (adjoin (row q) (f q)) := by
    simpa [f,h] using (find q h).choose_spec
  have nd : (qs.map f).Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ uniq
    intro a b ha hb ne eq
    obtain ⟨ma,pa⟩:=good a ha
    obtain ⟨_,pb⟩:=good b hb
    rw [←eq] at pb
    by_cases lt : a<b
    · exact separated ma (valid a ha).1 (valid a ha).2 lt (same a ha b hb) pa pb
    · exact separated ma (valid b hb).1 (valid b hb).2 (by omega) (same b hb a ha) pb pa
  have sub : qs.map f ⊆ fixed := by
    intro n h
    obtain ⟨q,hq,rfl⟩:=List.mem_map.mp h
    exact (good q hq).1
  have bound:=Fourth76.count_in nd sub
  simp [fixed] at bound
  omega

end Sylver.Window76
#print axioms Sylver.Window76.five_rows
