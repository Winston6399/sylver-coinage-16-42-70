import SymmetricHalf
import LastEven

namespace Sylver.QuarterWindow

structure Data where
  coins : List Int
  pos : ∀ c∈coins, 0≤c
  F : Int
  positive : 1≤F
  gap : greatestGap (Rep coins) F
  sym : symmetric (Rep coins) F
  gaps : List Int
  cover : ∀ d, 0≤d → d∉gaps → Rep coins d

abbrev doubles (C : List Int) := C.map (2*·)
abbrev base (a : Data) := Rep (doubles (doubles a.coins))
abbrev hc (a : Data) (q : Int) := doubles a.coins ++ [q]
abbrev row (a : Data) (q : Int) := adjoin (base a) (2*q)
def options (ds : List Int) (q : Int) := ds.flatMap (fun d =>
  [4*d,q-2*d,q+2*d,2*(q-2*d),2*(q+2*d)])

theorem count (ds : List Int) (q : Int) : (options ds q).length=5*ds.length := by
  induction ds with
  | nil => rfl
  | cons d xs ih =>
    simp only [options,List.flatMap_cons,List.length_append] at *
    simp only [List.length_cons,List.length_nil] at *
    omega

private theorem base_iff (a : Data) (n : Int) : base a n ↔ ∃ k, Rep a.coins k ∧ n=4*k := by
  rw [show base a = Rep (doubles (doubles a.coins)) by rfl,SymmetricHalf.doubled]
  constructor
  · rintro ⟨w,hw,ed⟩
    obtain ⟨k,hk,ek⟩:=(SymmetricHalf.doubled a.coins w).1 hw
    exact ⟨k,hk,by omega⟩
  · rintro ⟨k,hk,eq⟩
    exact ⟨2*k,(SymmetricHalf.doubled a.coins _).2 ⟨k,hk,rfl⟩,by omega⟩

private theorem rules (a : Data) : MonoidRules (base a) := by
  apply rep_rules
  intro c h
  obtain ⟨w,hw,rfl⟩:=List.mem_map.mp h
  obtain ⟨z,hz,rfl⟩:=List.mem_map.mp hw
  have := a.pos z hz
  omega

private theorem scaled (a : Data) {d : Int} (hd : Rep a.coins d) : base a (4*d) :=
  (base_iff a _).2 ⟨d,hd,rfl⟩

private theorem half (a : Data) {q : Int} (kq : Rep a.coins q) :
    Rep (hc a q) = twoRows (Rep a.coins) q := by
  change Rep ((a.coins.map (2*·))++[q]) = _
  rw [double_repr,append_coin,absorbed (rep_rules a.pos) kq]

private theorem row_model (a : Data) (q : Int) : row a q = Rep (doubles (hc a q)) := by
  change adjoin (Rep _) (2*q) = _
  rw [←append_coin]
  simp [doubles,hc]

private theorem half_pos (a : Data) {q : Int} (lo : 3≤q) : ∀ c∈hc a q, 0≤c := by
  intro c h
  simp [hc,doubles] at h
  rcases h with ⟨b,hb,rfl⟩|rfl
  · have:=a.pos b hb; omega
  · omega

private theorem listed {ds : List Int} {d : Int} (hd : d∈ds) (q : Int) :
    ∀ n ∈ [4*d,q-2*d,q+2*d,2*(q-2*d),2*(q+2*d)], n∈options ds q :=
  fun _ h => List.mem_flatMap.mpr ⟨d,hd,h⟩

private theorem difference (a : Data) {q s : Int} (qo : q%2=1) (so : s%2=1)
    (outside : s∉options a.gaps q ∨ 2*s∉options a.gaps q) :
    (s≤q → Rep a.coins ((q-s)/2)) ∧ (q≤s → Rep a.coins ((s-q)/2)) := by
  constructor
  · intro le; apply a.cover _ (by omega); intro h
    have l:=listed h q
    have eq : q-2*((q-s)/2)=s := by omega
    rw [eq] at l
    rcases outside with n|n
    · exact n (l _ (by simp))
    · exact n (l _ (by simp))
  · intro le; apply a.cover _ (by omega); intro h
    have l:=listed h q
    have eq : q+2*((s-q)/2)=s := by omega
    rw [eq] at l
    rcases outside with n|n
    · exact n (l _ (by simp))
    · exact n (l _ (by simp))

private theorem restore (a : Data) {q m : Int} (hm : 2≤m) (h : adjoin (base a) m (2*q)) :
    adjoin (row a q) m = adjoin (base a) m := by
  change adjoin (adjoin (base a) (2*q)) m = _
  rw [shift_comm,absorbed (adjoin_rules (rules a) (by omega)) h]

theorem classify (a : Data) {q m : Int} (lo : 3≤q) (qo : q%2=1) (kq : Rep a.coins q)
    (legalM : legal (row a q) m) (out : m∉options a.gaps q) :
    NPos (adjoin (row a q) m) ∨ adjoin (row a q) m = adjoin (base a) m := by
  have safe:=legalM.1
  by_cases odd : m%2=1
  · have dif:=difference a qo odd (Or.inl out)
    by_cases le : m≤q
    · exact Or.inr (restore a safe ⟨2,4*((q-m)/2),scaled a (dif.1 le),by omega⟩)
    · left
      rw [row_model]
      have g : greatestGap (Rep (hc a q)) (q+2*a.F) := half a kq ▸ two_gap qo (by omega) a.gap
      have sy : symmetric (Rep (hc a q)) (q+2*a.F) := half a kq ▸ (two_sym qo).2 a.sym
      have fp:=a.positive
      apply SymmetricHalf.member_N (half_pos a lo) g sy (by omega) odd safe
      rw [half a kq]
      exact ⟨(m-q)/2,dif.2 (by omega),by omega⟩
  by_cases four : m%4=0
  · exfalso
    by_cases h : m/4∈a.gaps
    · exact out (listed h q m (List.mem_cons.mpr (Or.inl (by omega))))
    · have r:=scaled a (a.cover _ (by omega : 0≤m/4) h)
      rw [show 4*(m/4)=m by omega] at r
      exact legalM.2 (old_mem _ r)
  let s:=m/2
  have eq : m=2*s := by dsimp [s]; omega
  have so : s%2=1 := by dsimp [s]; omega
  have dif:=difference a qo so (Or.inr (eq ▸ out))
  by_cases le : s≤q
  · exact Or.inr (restore a safe ⟨1,4*((q-s)/2),scaled a (dif.1 le),by omega⟩)
  · exact False.elim (legalM.2 ⟨1,4*((s-q)/2),scaled a (dif.2 (by omega)),by omega⟩)

theorem from_tests (a : Data) {q : Int} (lo : 3≤q) (qo : q%2=1) (kq : Rep a.coins q)
    (test : ∀ m∈options a.gaps q, legal (row a q) m → NPos (adjoin (row a q) m)) :
    NPos (base a) := by
  let b:=2*(q+2*a.F+1)
  have tail : ∀ n, b≤n → n%2=0 → row a q n := by
    intro n big ev
    rw [row_model]
    apply (SymmetricHalf.doubled _ _).2
    have g : greatestGap (Rep (hc a q)) (q+2*a.F) := half a kq ▸ two_gap qo (by omega) a.gap
    exact ⟨n/2,g.2 _ (by dsimp [b] at big; omega),by omega⟩
  have result : PPos (row a q) ∨ NPos (row a q) := by
    apply LastEven.even_outcome ((List.range (b.toNat+1)).map Int.ofNat) (old_mem _ (rules a).zero) b tail
    intro m hm even
    have le : m<b := by apply Classical.byContradiction; intro nh; exact hm.2 (tail m (by omega) even)
    exact List.mem_map.mpr ⟨m.toNat,List.mem_range.mpr (by omega),by change (m.toNat:Int)=m; have := hm.1; omega⟩
  rcases result with p|⟨m,hm,p⟩
  · apply NPos.mk (2*q) ⟨by omega,?_⟩ p
    intro h
    obtain ⟨_,_,e⟩:=(base_iff a _).1 h
    omega
  by_cases inside : m∈options a.gaps q
  · exact False.elim (incompatibleP p (test m inside hm))
  rcases classify a lo qo kq hm inside with n|he
  · exact False.elim (incompatibleP p n)
  · exact .mk m ⟨hm.1,fun h => hm.2 (old_mem _ h)⟩ (he ▸ p)

theorem witness_if_losing (a : Data) {q : Int} (lo : 3≤q) (qo : q%2=1)
    (kq : Rep a.coins q) (losing : PPos (base a)) :
    ∃ m∈options a.gaps q, legal (row a q) m ∧ PPos (adjoin (row a q) m) := by
  obtain ⟨all⟩:=losing
  have legalQ : legal (base a) (2*q) := by
    refine ⟨by omega,?_⟩
    intro h
    obtain ⟨_,_,eq⟩:=(base_iff a _).1 h
    omega
  obtain ⟨m,hm,p⟩:=all (2*q) legalQ
  refine ⟨m,?_,hm,p⟩
  apply Classical.byContradiction
  intro out
  rcases classify a lo qo kq hm out with n|he
  · exact incompatibleP p n
  · exact incompatibleP (he ▸ p) (all m ⟨hm.1,fun h => hm.2 (old_mem _ h)⟩)

end Sylver.QuarterWindow
#print axioms Sylver.QuarterWindow.from_tests

#print axioms Sylver.QuarterWindow.witness_if_losing
