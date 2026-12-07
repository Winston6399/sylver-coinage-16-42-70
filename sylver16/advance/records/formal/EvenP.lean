import Terminal
import Model
import SymmetricHalf

namespace Sylver.EvenP
open Model

def half : List Int := [8,15,19,20,29]
def root : List Int := [16,30,38,40,58]
private def mask : Nat := 2207720570622

def evenReplies : List (Int × Int) :=
  [(2,3),(4,6),(6,7),(8,29),(10,9),(12,27),(14,8),(18,5),(20,21),
   (22,23),(24,49),(26,21),(28,11),(34,21),(36,85),(42,33),(44,17),
   (50,13),(52,29),(66,87),(82,35)]

def oddReplies : List (Int × Int) :=
  [(5,18),(7,6),(9,10),(11,28),(13,19),(17,44),(21,20),(25,67),(33,8),(41,31)]

private theorem half_model : Rep half = fun n => member mask 48 n = true := by
  apply exact_model (d:=8)
  · intro c hc; simp [half] at hc; omega
  · decide
  · decide +kernel

theorem half_invariants :
    greatestGap (Rep half) 41 ∧ symmetric (Rep half) 41 := by
  rw [half_model]
  have g : gapCheck mask 48 41 = true := by decide +kernel
  exact ⟨gap_sound g,(sym_sound g).2 (by decide +kernel)⟩

private theorem root_nonneg : ∀ c ∈ root, 0≤c := by intro c hc; simp [root] at hc; omega
private theorem half_nonneg : ∀ c ∈ half, 0≤c := by intro c hc; simp [half] at hc; omega

theorem root_mem (n : Int) : Rep root n ↔ ∃ j, Rep half j ∧ n=2*j := by
  change Rep (half.map (2*·)) n ↔ _
  constructor
  · intro p
    induction p with
    | zero => exact ⟨0,.zero,by omega⟩
    | @step z s _ hs ih =>
      obtain ⟨j,hj,rfl⟩ := ih
      obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hs
      exact ⟨j+c,.step hj hc,by omega⟩
  · rintro ⟨j,h,rfl⟩
    induction h with
    | zero => exact .zero
    | @step z s _ hs ih =>
      rw [Int.mul_add]; exact .step ih (List.mem_map.mpr ⟨s,hs,rfl⟩)

private theorem nonnegative_moves {m : Int} (hm : legal (Rep root) m) : 0<m := by
  have := hm.1; omega

private theorem all_gaps_enumerated :
    (List.range 42).all (fun i =>
      decide (member mask 48 i = false →
        (2*(i:Int) ∈ evenReplies.map Prod.fst) ∧
        (i%2=1 → 3≤i → i=3 ∨ (i:Int) ∈ oddReplies.map Prod.fst)))=true := by
  decide +kernel

private theorem exceptional {j : Int} (nn : 0≤j) (gap : ¬Rep half j) :
    2*j ∈ evenReplies.map Prod.fst ∧
    (j%2=1 → 3≤j → j=3 ∨ j ∈ oddReplies.map Prod.fst) := by
  have bound : j≤41 := by
    by_cases h : j≤41
    · exact h
    · exact False.elim (gap (half_invariants.1.2 j (by omega)))
  have tab := List.all_eq_true.mp all_gaps_enumerated j.toNat
    (List.mem_range.mpr (by omega))
  have eq : (j.toNat:Int)=j := by omega
  simp only [decide_eq_true_eq,eq] at tab
  rw [half_model] at gap
  have no : member mask 48 j = false := by simpa using gap
  exact ⟨(tab no).1,fun jo jp => by
    rcases (tab no).2 (by omega) (by omega) with h|h
    · exact Or.inl (by omega)
    · exact Or.inr h⟩

private theorem absorbed_odd_N {m : Int} (odd : m%2=1) (mp : 0<m) (mem : Rep half m) :
    NPos (adjoin (Rep root) m) := by
  have eq : adjoin (Rep root) m = twoRows (Rep half) m := by
    rw [←append_coin]
    change Rep (half.map (2*·) ++ [m])=_
    rw [double_repr,append_coin,absorbed (rep_rules half_nonneg) mem]
  have gg : greatestGap (adjoin (Rep root) m) (m+2*41) := by
    rw [eq]; exact two_gap odd mp half_invariants.1
  have sy : symmetric (adjoin (Rep root) m) (m+2*41) := by
    rw [eq,two_sym odd]; exact half_invariants.2
  have R := adjoin_rules (rep_rules root_nonneg) (show 0≤m by omega)
  exact ender_N R gg (by omega) ((ender_iff_sym R gg (by omega) (by omega)).2 sy)

private theorem three_N : NPos (adjoin (Rep root) 3) := by
  have R := adjoin_rules (rep_rules root_nonneg) (m:=3) (by decide)
  apply one_missing_N R
  apply Or.inr
  refine ⟨?_,⟨1,0,.zero,by decide⟩⟩
  rintro ⟨k,z,hz,h⟩
  have pos := (rep_rules root_nonneg).nonneg hz
  have eq : k=0 := by omega
  subst k; simp at h
  obtain ⟨j,jh,je⟩ := (root_mem z).1 hz
  have jo : j=1 := by omega
  rw [jo,half_model] at jh
  exact (by decide : ¬member mask 48 1 = true) jh

/-- The 21 even and 10 odd children whose outcomes suffice. -/
def NamedN (table : List (Int × Int)) : Prop :=
  ∀ m ∈ table.map Prod.fst, NPos (adjoin (Rep root) m)

theorem from_finite_N (ev : NamedN evenReplies) (od : NamedN oddReplies) :
    PPos (Rep [16,30,38,40,58]) := by
  change PPos (Rep root)
  constructor
  intro m hm
  have mp := nonnegative_moves hm
  by_cases h : m%2=0
  · have e : m=2*(m/2) := by omega
    have gap : ¬Rep half (m/2) := fun bad => hm.2 ((root_mem m).2 ⟨_,bad,e⟩)
    exact ev m (e.symm ▸ (exceptional (by omega) gap).1)
  · have mo : m%2=1 := by omega
    by_cases mem : Rep half m
    · exact absorbed_odd_N mo mp mem
    · rcases (exceptional (by omega) mem).2 mo (by have := hm.1; omega) with eq|listed
      · exact eq ▸ three_N
      · exact od m listed

/-- Finite membership search for checking legality of an explicitly named reply. -/
private def afterMember (m w : Int) :=
  (List.range (w.toNat+1)).any (fun k =>
    let z := w-(k:Int)*m
    decide (0≤z ∧ z%2=0) && member mask 48 (z/2))

private theorem seen_after {m w : Int} (mp : 1≤m) (has : adjoin (Rep root) m w) :
    afterMember m w = true := by
  obtain ⟨k,z,mem,h⟩ := has
  obtain ⟨j,jh,zj⟩ := (root_mem z).1 mem
  have zn := (rep_rules root_nonneg).nonneg mem
  have km := Int.mul_nonneg (Int.natCast_nonneg k) (show 0≤m-1 by omega)
  rw [Int.mul_sub,Int.mul_one] at km
  apply List.any_eq_true.mpr
  refine ⟨k,List.mem_range.mpr (by omega),?_⟩
  simp only [Bool.and_eq_true,decide_eq_true_eq]
  rw [show w-(k:Int)*m=z by omega,show z/2=j by omega]
  rw [half_model] at jh
  exact ⟨⟨zn,by omega⟩,jh⟩

private def movesLegal (table : List (Int × Int)) :=
  table.all (fun r => decide (1≤r.1 ∧ 2≤r.2) && !afterMember r.1 r.2)

private theorem legal_checks : movesLegal evenReplies=true ∧ movesLegal oddReplies=true := by
  decide +kernel

/-- The external certificates need establish only the P labels after the
explicit responses. Each response's legality is checked in Lean. -/
def NamedP (table : List (Int × Int)) : Prop :=
  ∀ r ∈ table, PPos (adjoin (adjoin (Rep root) r.1) r.2)

private theorem from_destinations {table : List (Int × Int)} (given : NamedP table)
    (checked : movesLegal table=true) : NamedN table := by
  intro m inList
  obtain ⟨r,hr,rfl⟩ := List.mem_map.mp inList
  have ok := List.all_eq_true.mp checked r hr
  simp only [Bool.and_eq_true,decide_eq_true_eq,Bool.not_eq_true'] at ok
  apply NPos.mk r.2 ⟨ok.1.2,?_⟩ (given r hr)
  intro bad
  have yes := seen_after ok.1.1 bad
  simp [ok.2] at yes

theorem from_finite_P (even_destinations : NamedP evenReplies)
    (odd_destinations : NamedP oddReplies) :
    PPos (Rep [16,30,38,40,58]) :=
  from_finite_N (from_destinations even_destinations legal_checks.1)
                (from_destinations odd_destinations legal_checks.2)

def finiteReplies : List (Int × Int) :=
  (evenReplies ++ oddReplies).filter (fun r => decide (r.1%2=1 ∨ r.2%2=1))

private def twoCoinCheck (a b z : Int) :=
  (List.range 20).any (fun i => (List.range 20).any (fun j =>
    decide (z=(i:Int)*a+(j:Int)*b)))

private theorem twoCoinSound {a b z : Int} (found : twoCoinCheck a b z=true) :
    Rep [a,b] z := by
  obtain ⟨i,_,hi⟩ := List.any_eq_true.mp found
  obtain ⟨j,_,hj⟩ := List.any_eq_true.mp hi
  have eq := of_decide_eq_true hj
  rw [eq]
  exact addRep (mulRep (coin (by simp)) i) (mulRep (coin (by simp)) j)

private theorem mapRep {C D : List Int} (coins : ∀ c ∈ C, Rep D c)
    {n : Int} (hn : Rep C n) : Rep D n := by
  induction hn with
  | zero => exact .zero
  | step _ hc ih => exact addRep ih (coins _ hc)

private theorem collapse {a b : Int} (good : root.all (twoCoinCheck a b)=true) :
    adjoin (adjoin (Rep root) a) b = Rep [a,b] := by
  rw [←append_coin,←append_coin]
  funext n; apply propext
  constructor
  · apply mapRep
    intro c hc
    rcases List.mem_append.mp hc with left|right
    · rcases List.mem_append.mp left with h|one
      · exact twoCoinSound (List.all_eq_true.mp good c h)
      · have eq : c=a := List.mem_singleton.mp one
        exact coin (by simp [eq])
    · have eq : c=b := List.mem_singleton.mp right
      exact coin (by simp [eq])
  · apply mapRep
    intro c hc
    simp at hc
    rcases hc with rfl|rfl <;> exact coin (by simp)

private theorem finite_or_classic :
    (evenReplies ++ oddReplies).all (fun r =>
      decide (r ∈ finiteReplies ∨ r=(4,6) ∨ r=(14,8)))=true := by decide +kernel

/-- The remaining independent premises are 29 explicit finite P targets
and the classical P positions generated by {4,6} and {8,14}. -/
theorem from_finite_and_classic (finite_targets : NamedP finiteReplies)
    (fourSix : PPos (Rep [4,6])) (eightFourteen : PPos (Rep [8,14])) :
    PPos (Rep [16,30,38,40,58]) := by
  have all : NamedP (evenReplies ++ oddReplies) := by
    intro r hr
    have cases' := of_decide_eq_true (List.all_eq_true.mp finite_or_classic r hr)
    rcases cases' with f|rfl|rfl
    · exact finite_targets r f
    · change PPos (adjoin (adjoin (Rep root) 4) 6)
      rw [collapse (a:=4) (b:=6) (by decide +kernel)]
      exact fourSix
    · change PPos (adjoin (adjoin (Rep root) 14) 8)
      rw [collapse (a:=14) (b:=8) (by decide +kernel),
        rep_congr (A:=[14,8]) (B:=[8,14]) (by intro c; simp [or_comm])]
      exact eightFourteen
  exact from_finite_P (fun r h => all r (List.mem_append_left _ h))
                      (fun r h => all r (List.mem_append_right _ h))

theorem table_sizes : evenReplies.length=21 ∧ oddReplies.length=10 ∧ finiteReplies.length=29 :=
  by decide +kernel

theorem from_finite_and_eight_fourteen (finite_targets : NamedP finiteReplies)
    (eightFourteen : PPos (Rep [8,14])) : PPos (Rep [16,30,38,40,58]) :=
  from_finite_and_classic finite_targets SymmetricHalf.four_six eightFourteen

end Sylver.EvenP
