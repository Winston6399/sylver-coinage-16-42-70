import Terminal
import Model
import Parity

namespace Sylver.LastEven

private def upto (n : Int) := (List.range (n.toNat+1)).map Int.ofNat

private theorem in_upto {x n : Int} (lo : 0≤x) (hi : x≤n) : x ∈ upto n := by
  apply List.mem_map.mpr
  exact ⟨x.toNat,List.mem_range.mpr (by omega),Int.toNat_of_nonneg lo⟩

/-- Determinacy when all sufficiently large even integers are represented.
An odd move leaves a finite game. Even moves shorten the finite even list. -/
theorem even_outcome (L : List Int) {S : Int → Prop} (zero : S 0) (B : Int)
    (tail : ∀ n, B≤n → n%2=0 → S n)
    (cover : ∀ m, legal S m → m%2=0 → m∈L) : PPos S ∨ NPos S := by
  classical
  by_cases has : ∃ m, legal S m ∧ PPos (adjoin S m)
  · obtain ⟨m,hm,p⟩ := has; exact Or.inr (.mk m hm p)
  · apply Or.inl; constructor; intro m hm
    have casesM : PPos (adjoin S m) ∨ NPos (adjoin S m) := by
      by_cases ev : m%2=0
      · have mem := cover m hm ev
        let L' := L.erase m
        have smaller : L'.length<L.length := by
          dsimp [L']; rw [List.length_erase_of_mem mem]; have := List.length_pos_of_mem mem; omega
        apply even_outcome L' (old_mem m zero) B (fun n hn e => old_mem m (tail n hn e))
        intro x hx e
        have ne : x≠m := by rintro rfl; exact hx.2 ⟨1,0,zero,by simp⟩
        apply (List.mem_erase_of_ne ne).2
        exact cover x ⟨hx.1,fun h => hx.2 (old_mem m h)⟩ e
      · apply finite_outcome (upto (B+m)) (old_mem m zero)
        intro x hx
        apply in_upto (by have := hx.1; omega)
        apply Classical.byContradiction; intro lt
        apply hx.2
        by_cases ex : x%2=0
        · exact old_mem m (tail x (by have := hm.1; omega) ex)
        · exact ⟨1,x-m,tail (x-m) (by omega) (by omega),by simp⟩
    exact casesM.resolve_left (fun p => has ⟨m,hm,p⟩)
termination_by L.length

private def half : List Int := [8,20,34,43]
abbrev root := Rep [16,40,68,86]
private def mask : Nat := 621397945699990283389697790

private theorem model : Rep half = fun n => Model.member mask 89 n=true := by
  apply Model.exact_model (d:=8)
  · intro c hc; simp [half] at hc; omega
  · decide
  · decide +kernel

private theorem invariants : greatestGap (Rep half) 89 ∧ symmetric (Rep half) 89 := by
  rw [model]
  have g : Model.gapCheck mask 89 89=true := by decide +kernel
  exact ⟨Model.gap_sound g,(Model.sym_sound g).2 (by decide +kernel)⟩

private theorem doubled (n : Int) : root n ↔ ∃ j, Rep half j ∧ n=2*j := by
  change Rep (half.map (2*·)) n ↔ _
  constructor
  · intro p
    induction p with
    | zero => exact ⟨0,.zero,by omega⟩
    | @step _ _ _ hs ih =>
      obtain ⟨j,hj,rfl⟩ := ih
      obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hs
      exact ⟨j+c,.step hj hc,by omega⟩
  · rintro ⟨j,h,rfl⟩
    induction h with
    | zero => exact .zero
    | @step z s _ hs ih =>
      rw [Int.mul_add]; exact .step ih (List.mem_map.mpr ⟨s,hs,rfl⟩)

private theorem rules : MonoidRules root := by
  apply rep_rules; intro c hc; simp at hc; omega

theorem move178 : legal root 178 := by
  refine ⟨by decide,?_⟩; intro h
  obtain ⟨j,hj,e⟩ := (doubled _).1 h
  exact invariants.1.1 ((show j=89 by omega) ▸ hj)

theorem absorbs178 {m : Int} (hm : legal root m) (even : m%2=0) :
    adjoin root m 178 := by
  let j:=m/2
  have eq : m=2*j := by dsimp [j]; omega
  have gap : ¬Rep half j := fun h => hm.2 ((doubled m).2 ⟨j,h,eq⟩)
  have complement : Rep half (89-j) := (invariants.2 _).2 (by rwa [show 89-(89-j)=j by omega])
  exact ⟨1,2*(89-j),(doubled _).2 ⟨_,complement,rfl⟩,by simp; omega⟩

def oddWinAt178 := ∃ m, legal (adjoin root 178) m ∧ m%2=1 ∧ PPos (adjoin (adjoin root 178) m)

theorem forced_odd (p : PPos root) : oddWinAt178 := by
  obtain ⟨opts⟩ := p
  obtain ⟨m,hm,child⟩ := opts 178 move178
  by_cases e : m%2=0
  · have old : legal root m := ⟨hm.1,fun h => hm.2 (old_mem 178 h)⟩
    rw [shift_comm,absorbed (adjoin_rules rules (by have := hm.1; omega)) (absorbs178 old e)] at child
    exact False.elim (incompatibleP child (opts m old))
  · exact ⟨m,hm,by omega,child⟩

/-- Whenever the odd move is a gap of the half, twice that move together
with an old even sum already represents 178. -/
theorem gap_absorbs178 {m : Int} (gap : ¬Rep [8,20,34,43] m) :
    adjoin root m 178 := by
  have complement : Rep half (89-m) := (invariants.2 _).2 (by
    rw [show 89-(89-m)=m by omega]; exact gap)
  exact ⟨2,2*(89-m),(doubled _).2 ⟨_,complement,rfl⟩,by simp; omega⟩

def oddWinInHalf := ∃ m, legal (adjoin root 178) m ∧ m%2=1 ∧
  Rep [8,20,34,43] m ∧ PPos (adjoin (adjoin root 178) m)

theorem forced_half (p : PPos root) : oddWinInHalf := by
  obtain ⟨m,hm,odd,win⟩ := forced_odd p
  by_cases member : Rep [8,20,34,43] m
  · exact ⟨m,hm,odd,member,win⟩
  · obtain ⟨opts⟩:=p
    have old : legal root m := ⟨hm.1,fun h => hm.2 (old_mem 178 h)⟩
    rw [shift_comm,absorbed (adjoin_rules rules (by have := hm.1; omega))
      (gap_absorbs178 member)] at win
    exact False.elim (incompatibleP win (opts m old))

theorem no_half_odd_implies_win (none : ¬oddWinInHalf) : NPos root := by
  have tail (n : Int) (hi : 180≤n) (e : n%2=0) : root n :=
    (doubled _).2 ⟨n/2,invariants.1.2 _ (by omega),by omega⟩
  have det := even_outcome (upto 178) rules.zero 180 tail (by
    intro m hm e
    apply in_upto (by have := hm.1; omega)
    apply Classical.byContradiction; intro lt
    exact hm.2 (tail _ (by omega) e))
  exact det.resolve_left (fun p => none (forced_half p))

theorem no_odd_implies_win (none : ¬oddWinAt178) : NPos root := by
  apply no_half_odd_implies_win
  rintro ⟨m,hm,odd,_,p⟩
  exact none ⟨m,hm,odd,p⟩

private theorem last_only (n : Int) : adjoin root 178 n ↔ root n ∨ n=178 := by
  constructor
  · rintro ⟨k,a,ha,e⟩
    obtain ⟨j,hj,ej⟩ := (doubled _).1 ha
    have h0 := rules.nonneg ha
    by_cases kz : k=0
    · subst k; simp at e; exact Or.inl (e.symm ▸ ha)
    · by_cases eq : n=178
      · exact Or.inr eq
      · left; apply (doubled _).2
        refine ⟨n/2,invariants.1.2 _ (by omega),by omega⟩
  · rintro (h|rfl)
    · exact old_mem _ h
    · exact ⟨1,0,rules.zero,by decide⟩

private theorem twice_old {m : Int} (member : Rep [8,20,34,43] m) :
    root (m+m) := (doubled _).2 ⟨m,member,by omega⟩

/-- For a pivotal candidate, adjoining 178 to the board after the odd
move changes membership only at 178 and 178+m. -/
theorem two_cells {m : Int} (member : Rep [8,20,34,43] m) (n : Int) :
    adjoin (adjoin root 178) m n ↔ adjoin root m n ∨ n=178 ∨ n=m+178 := by
  have h := twice_old member
  have a := absorbed rules h
  have b := absorbed (adjoin_rules rules (m:=178) (by decide)) (old_mem 178 h)
  rw [Parity.paired_adjoin (adjoin root 178) m n, b, Parity.paired_adjoin root m n,
      a, last_only n, last_only (n-m)]
  constructor
  · rintro ((h|h)|(h|h))
    · exact Or.inl (Or.inl h)
    · exact Or.inr (Or.inl h)
    · exact Or.inl (Or.inr h)
    · exact Or.inr (Or.inr (by omega))
  · rintro ((h|h)|h|h)
    · exact Or.inl (Or.inl h)
    · exact Or.inr (Or.inl h)
    · exact Or.inl (Or.inr h)
    · exact Or.inr (Or.inr (by omega))

private theorem even_root {n : Int} (h : root n) : n%2=0 := by
  obtain ⟨_,_,e⟩ := (doubled _).1 h
  omega

theorem other_even_legal {e m : Int} (he : legal root e) (even : e%2=0)
    (different : e≠178) (odd : m%2=1) (member : Rep [8,20,34,43] m) :
    legal (adjoin (adjoin root 178) m) e := by
  refine ⟨he.1,?_⟩
  rw [two_cells member,Parity.paired_adjoin,absorbed rules (twice_old member)]
  rintro ((h|h)|h|h)
  · exact he.2 h
  · have := even_root h; omega
  · exact different h
  · omega

/-- A P cell anywhere else in this column excludes the pivotal P cell. -/
theorem other_even_excludes {e m : Int} (he : legal root e) (even : e%2=0)
    (different : e≠178) (odd : m%2=1) (member : Rep [8,20,34,43] m)
    (p : PPos (adjoin (adjoin root e) m)) : NPos (adjoin (adjoin root 178) m) := by
  apply NPos.mk e (other_even_legal he even different odd member)
  rw [shift_comm (adjoin root 178) m e, shift_comm root 178 e,
      absorbed (adjoin_rules rules (by have := he.1; omega)) (absorbs178 he even)]
  exact p

private theorem half_nonneg : ∀ c∈half, 0≤c := by
  intro c hc; simp [half] at hc; omega

theorem odd_member_loses {m : Int} (odd : m%2=1) (pos : 2≤m)
    (member : Rep [8,20,34,43] m) : NPos (adjoin root m) := by
  have eq : adjoin root m = twoRows (Rep half) m := by
    rw [←append_coin]
    change Rep (half.map (2*·) ++ [m])=_
    rw [double_repr,append_coin,absorbed (rep_rules half_nonneg) member]
  have gap : greatestGap (adjoin root m) (m+2*89) := by
    rw [eq]; exact two_gap odd (by omega) invariants.1
  have sym : symmetric (adjoin root m) (m+2*89) := by
    rw [eq,two_sym odd]; exact invariants.2
  have r := adjoin_rules rules (m:=m) (by omega)
  exact ender_N r gap (by omega) ((ender_iff_sym r gap (by omega) (by omega)).2 sym)

def halfGaps : List Nat := (List.range 90).filter (fun k : Nat => !(Model.member mask 89 k))
def evenFifths := halfGaps.map (fun k : Nat => 2*(k:Int))
def oddFifths := (halfGaps.filter (fun k => 3≤k && k%2==1)).map Int.ofNat

theorem list_sizes : evenFifths.length=45 ∧ oddFifths.length=32 := by decide +kernel

private theorem gap_iff {j : Int} (hj : 0≤j) : j.toNat∈halfGaps ↔ ¬Rep half j := by
  have cast : (j.toNat:Int)=j := by omega
  simp only [halfGaps,List.mem_filter,List.mem_range,Bool.not_eq_true',cast,model]
  constructor
  · rintro ⟨_,bad⟩; simp [bad]
  · intro bad
    constructor
    · apply Classical.byContradiction; intro h
      have member := invariants.1.2 j (by omega)
      rw [model] at member; exact bad member
    · simpa using bad

/-- The four-move position is P exactly when its explicit finite list
of even and exceptional odd children are all N. -/
theorem root_iff : PPos root ↔
    (∀ m∈evenFifths, NPos (adjoin root m)) ∧
    (∀ m∈oddFifths, NPos (adjoin root m)) := by
  constructor
  · rintro ⟨all⟩
    constructor
    · intro m hm
      obtain ⟨k,hk,rfl⟩ := List.mem_map.mp hm
      have kg := (gap_iff (j:=(k:Int)) (by omega)).mp (by simpa using hk)
      apply all
      refine ⟨?_,?_⟩
      · apply Classical.byContradiction; intro h
        have z : k=0 := by omega
        subst k; exact kg .zero
      · intro bad
        obtain ⟨j,hj,e⟩ := (doubled _).1 bad
        have same : j=(k:Int) := by omega
        exact kg (same ▸ hj)
    · intro m hm
      obtain ⟨k,hk,rfl⟩ := List.mem_map.mp hm
      simp [List.mem_filter] at hk
      apply all
      change 2≤(k:Int) ∧ ¬root (k:Int)
      exact ⟨by omega,fun h => by have := even_root h; omega⟩
  · rintro ⟨ev,od⟩
    constructor; intro m hm
    by_cases even : m%2=0
    · let j:=m/2
      have eq : m=2*j := by dsimp [j]; omega
      have p := hm.1
      have hj : 0≤j := by omega
      have gap : ¬Rep half j := fun h => hm.2 ((doubled _).2 ⟨j,h,eq⟩)
      exact ev m (List.mem_map.mpr ⟨j.toNat,(gap_iff hj).2 gap,by
        have := Int.toNat_of_nonneg hj; omega⟩)
    · have p := hm.1
      have odd : m%2=1 := by omega
      by_cases mem : Rep half m
      · exact odd_member_loses odd p mem
      · apply od
        apply List.mem_map.mpr
        refine ⟨m.toNat,List.mem_filter.mpr ⟨(gap_iff (by omega)).2 mem,?_⟩,
          Int.toNat_of_nonneg (by omega)⟩
        simp; omega

def evenWitnesses : List (Int × Int) := [
  (2,3), (4,6), (6,7), (8,14), (10,9), (12,14),
  (14,9), (18,5), (20,34), (22,15), (24,10), (26,11),
  (28,38), (30,17), (34,79), (36,50), (38,79), (42,41),
  (44,33), (46,19), (50,61), (52,21), (54,52), (58,87),
  (60,127), (62,85), (66,515), (70,21), (74,91), (76,83),
  (78,83), (82,53), (90,89), (92,645), (94,189), (98,261),
  (106,199), (110,277), (114,67), (122,109), (130,59), (138,271),
  (146,317), (162,137), (178,139)]

def oddWitnesses : List (Int × Int) := [
  (3,2), (5,18), (7,6), (9,10), (11,26), (13,18),
  (15,22), (17,27), (19,26), (21,52), (23,145), (25,46),
  (27,17), (29,71), (31,30), (33,44), (35,39), (37,41),
  (39,35), (41,11), (45,11), (47,51), (49,22), (53,82),
  (55,42), (57,155), (61,50), (65,141), (69,111), (73,50),
  (81,114), (89,90)]

private def afterMember (m w : Int) :=
  (List.range (w.toNat+1)).any (fun k =>
    let z := w-(k:Int)*m
    decide (0≤z ∧ z%2=0) && Model.member mask 89 (z/2))

private theorem seen_after {m w : Int} (mp : 1≤m) (has : adjoin root m w) :
    afterMember m w = true := by
  obtain ⟨k,z,mem,h⟩ := has
  obtain ⟨j,jh,zj⟩ := (doubled z).1 mem
  have zn := rules.nonneg mem
  have km := Int.mul_nonneg (Int.natCast_nonneg k) (show 0≤m-1 by omega)
  rw [Int.mul_sub,Int.mul_one] at km
  apply List.any_eq_true.mpr
  refine ⟨k,List.mem_range.mpr (by omega),?_⟩
  simp only [Bool.and_eq_true,decide_eq_true_eq]
  rw [show w-(k:Int)*m=z by omega,show z/2=j by omega]
  rw [model] at jh
  exact ⟨⟨zn,by omega⟩,jh⟩

private def movesLegal (table : List (Int × Int)) :=
  table.all (fun r => decide (1≤r.1 ∧ 2≤r.2) && !afterMember r.1 r.2)

set_option maxRecDepth 10000 in
private theorem legal_checks : movesLegal evenWitnesses=true ∧ movesLegal oddWitnesses=true := by
  decide +kernel

/-- The external certificates need establish only the P labels after the
explicit responses. Each response's legality is checked in Lean. -/
def NamedP (table : List (Int × Int)) : Prop :=
  ∀ r ∈ table, PPos (adjoin (adjoin root r.1) r.2)

private theorem from_destinations {table : List (Int × Int)} (given : NamedP table)
    (checked : movesLegal table=true) : ∀ m ∈ table.map Prod.fst, NPos (adjoin root m) := by
  intro m inList
  obtain ⟨r,hr,rfl⟩ := List.mem_map.mp inList
  have ok := List.all_eq_true.mp checked r hr
  simp only [Bool.and_eq_true,decide_eq_true_eq,Bool.not_eq_true'] at ok
  apply NPos.mk r.2 ⟨ok.1.2,?_⟩ (given r hr)
  intro bad
  have yes := seen_after ok.1.1 bad
  simp [ok.2] at yes



private theorem witnessKeys : evenWitnesses.map Prod.fst=evenFifths ∧
    oddWitnesses.map Prod.fst=oddFifths := by decide +kernel

/-- Kernel-checked coverage and legality of the 77 computational witnesses. -/
theorem from_77_targets (e : NamedP evenWitnesses) (o : NamedP oddWitnesses) :
    PPos root := by
  apply root_iff.mpr
  rw [←witnessKeys.1,←witnessKeys.2]
  exact ⟨from_destinations e legal_checks.1,from_destinations o legal_checks.2⟩

end Sylver.LastEven
