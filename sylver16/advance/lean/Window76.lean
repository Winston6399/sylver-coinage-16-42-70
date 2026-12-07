import Fourth76Count
import SymmetricHalf
import LastEven
namespace Sylver.Window76
open Fourth76

def K := Rep [4,10,19]
def gaps : List Int := [1,2,3,5,6,7,9,11,13,15,17,21,25]
def fixed : List Int := [52,68,84,100]
def old : List Int := [4,8,12,20,24,28,36,44,60]
def menu (q : Int) := fixed ++ gaps.flatMap (fun d =>
  [q-2*d,q+2*d,2*(q-2*d),2*(q+2*d)])
theorem size (q : Int) : (menu q).length=56 := by rfl

private abbrev mask : Nat := 35826414
private theorem kmodel : K = fun n => Model.member mask 25 n = true := by
  apply Model.exact_model (d:=4)
  · intro c hc; simp at hc; omega
  · decide
  · decide +kernel
private theorem gap : greatestGap K 25 := by
  rw [kmodel]; exact Model.gap_sound (by decide +kernel)
private theorem sym : symmetric K 25 := by
  rw [kmodel]; exact (Model.sym_sound (by decide +kernel)).2 (by decide +kernel)
private theorem kmem {d : Int} (hd : 0≤d) (h : d∉gaps) : K d := by
  by_cases gt : 25<d
  · exact gap.2 d gt
  · have test : ∀ i : Fin 26, (i.val:Int)∉gaps → Model.member mask 25 i.val=true := by decide +kernel
    have eq : (d.toNat:Int)=d := by omega
    rw [kmodel,←eq]
    exact test ⟨d.toNat,by omega⟩ (by simpa [eq] using h)

private theorem lift {d : Int} (h : K d) : base (4*d) := by
  change Rep [4,10,19] d at h
  induction h with
  | zero => exact .zero
  | @step z c _ hc ih => rw [Int.mul_add]; exact .step ih (by simp at hc ⊢; omega)

private theorem member_shift (q d : Int) (hd : d∈gaps) :
    q-2*d ∈ menu q ∧ q+2*d ∈ menu q ∧
    2*(q-2*d) ∈ menu q ∧ 2*(q+2*d) ∈ menu q := by
  have incl : ∀ n ∈ [q-2*d,q+2*d,2*(q-2*d),2*(q+2*d)], n∈menu q := by
    intro n hn
    exact List.mem_append_right _ (List.mem_flatMap.mpr ⟨d,hd,hn⟩)
  exact ⟨incl _ (by simp),incl _ (by simp),incl _ (by simp),incl _ (by simp)⟩

private theorem forward {q s : Int} (qo : q%2=1) (so : s%2=1) (order : q≤s)
    (out : s∉menu q ∨ 2*s∉menu q) : K ((s-q)/2) := by
  apply kmem (by omega)
  intro h
  have v:=member_shift q ((s-q)/2) h
  rw [show q+2*((s-q)/2)=s by omega] at v
  rcases out with a|b
  · exact a v.2.1
  · exact b v.2.2.2

private theorem backward {q s : Int} (qo : q%2=1) (so : s%2=1) (order : s≤q)
    (out : s∉menu q ∨ 2*s∉menu q) : K ((q-s)/2) := by
  apply kmem (by omega)
  intro h
  have v:=member_shift q ((q-s)/2) h
  rw [show q-2*((q-s)/2)=s by omega] at v
  rcases out with a|b
  · exact a v.1
  · exact b v.2.2.1

abbrev H (q : Int) := Rep [8,20,38,q]
abbrev row (q : Int) := adjoin base (2*q)
private theorem hrows {q : Int} (hq : 26≤q) : H q = twoRows K q := by
  change Rep (([4,10,19].map (2*·)) ++ [q]) = _
  rw [double_repr,append_coin,absorbed (rep_rules (by intro c hc; simp at hc; omega)) (gap.2 q (by omega))]
  rfl
private theorem row_model (q : Int) : row q = Rep ([8,20,38,q].map (2*·)) := by
  change adjoin (Rep [16,40,76]) (2*q) = _
  rw [←append_coin]; rfl
private theorem high_odd {q s : Int} (hq : 26≤q) (qo : q%2=1) (so : s%2=1)
    (safe : 2≤s) (mem : H q s) : NPos (adjoin (row q) s) := by
  have g : greatestGap (H q) (q+2*25) := hrows hq ▸ two_gap qo (by omega) gap
  have sy : symmetric (H q) (q+2*25) := hrows hq ▸ (two_sym qo).2 sym
  rw [row_model]
  exact SymmetricHalf.member_N (by intro c hc; simp at hc; omega) g sy (by omega) so safe mem



private theorem rule : MonoidRules base := rep_rules (by intro c hc; simp at hc; omega)
private theorem restore {q m : Int} (hm : 2≤m) (h : adjoin base m (2*q)) :
    adjoin (row q) m = adjoin base m := by
  change adjoin (adjoin base (2*q)) m = _
  rw [shift_comm,absorbed (adjoin_rules rule (by omega)) h]

private theorem split {q m : Int} (hq : 26≤q) (qo : q%2=1)
    (safe : legal (row q) m) (outside : m∉menu q)
    (priorNine : ∀ n∈old, NPos (adjoin (row q) n)) :
    NPos (adjoin (row q) m) ∨ (m<2*q ∧ adjoin (row q) m = adjoin base m) := by
  have lo:=safe.1
  by_cases odd : m%2=1
  · by_cases lt : m≤q
    · have k:=backward qo odd lt (Or.inl outside)
      exact Or.inr ⟨by omega,restore lo ⟨2,4*((q-m)/2),lift k,by omega⟩⟩
    · left
      apply high_odd hq qo odd lo
      rw [hrows hq]
      exact ⟨(m-q)/2,forward qo odd (by omega) (Or.inl outside),by omega⟩
  by_cases mult : m%4=0
  · left
    have dg : m/4∈gaps := by
      apply Classical.byContradiction
      intro no
      have h:=old_mem (2*q) (lift (kmem (d:=m/4) (by omega) no))
      rw [show 4*(m/4)=m by omega] at h
      exact safe.2 h
    have nf : m∉fixed := fun hm => outside (List.mem_append_left _ hm)
    apply priorNine
    simp [gaps] at dg
    simp [fixed] at nf
    simp [old]
    omega
  let r:=m/2
  have eq : m=2*r := by dsimp [r]; omega
  have ro : r%2=1 := by dsimp [r]; omega
  have out2 : 2*r∉menu q := eq ▸ outside
  by_cases lt : r<q
  · right
    exact ⟨by omega,restore lo ⟨1,4*((q-r)/2),lift (backward qo ro (by omega) (Or.inr out2)),by omega⟩⟩
  · have rep : row q m := ⟨1,4*((r-q)/2),lift (forward qo ro (by omega) (Or.inr out2)),by omega⟩
    exact False.elim (safe.2 rep)

private theorem legal_row {q : Int} (hq : 26≤q) (qo : q%2=1) : legal base (2*q) := by
  refine ⟨by omega,?_⟩
  have mult : ∀ {n}, base n → n%4=0 := by
    intro n h
    induction h with
    | zero => decide
    | @step z c _ hc ih => simp at hc; omega
  intro mem
  have := mult mem
  omega

private theorem determinate {q : Int} (hq : 26≤q) (qo : q%2=1) :
    PPos (row q) ∨ NPos (row q) := by
  let b:=2*(q+52)
  have tail : ∀ n, b≤n → n%2=0 → row q n := by
    intro n hn ne
    rw [row_model]
    apply (SymmetricHalf.doubled _ n).2
    have g : greatestGap (H q) (q+2*25) := hrows hq ▸ two_gap qo (by omega) gap
    exact ⟨n/2,g.2 _ (by dsimp [b] at hn; omega),by omega⟩
  apply LastEven.even_outcome ((List.range (b.toNat+1)).map Int.ofNat) (old_mem _ rule.zero) b tail
  intro m hm even
  have le : m<b := by apply Classical.byContradiction; intro nh; exact hm.2 (tail m (by omega) even)
  exact List.mem_map.mpr ⟨m.toNat,List.mem_range.mpr (by omega),by change (m.toNat:Int)=m; have := hm.1; omega⟩

theorem window_implies_win {q : Int} (hq : 26≤q) (qo : q%2=1)
    (priorNine : ∀ n∈old, NPos (adjoin (row q) n))
    (tests : ∀ n∈menu q, legal (row q) n → NPos (adjoin (row q) n)) : NPos base := by
  rcases determinate hq qo with p|⟨m,hm,p⟩
  · exact .mk (2*q) (legal_row hq qo) p
  by_cases inside : m∈menu q
  · exact False.elim (incompatibleP p (tests m inside hm))
  rcases split hq qo hm inside priorNine with n|⟨_,he⟩
  · exact False.elim (incompatibleP p n)
  · exact .mk m ⟨hm.1,fun h => hm.2 (old_mem _ h)⟩ (he ▸ p)

theorem window_witness {q : Int} (hq : 26≤q) (qo : q%2=1)
    (priorNine : ∀ n∈old, NPos (adjoin (row q) n)) (root : PPos base) :
    ∃ m∈menu q, legal (row q) m ∧ PPos (adjoin (row q) m) := by
  obtain ⟨all⟩ := root
  obtain ⟨m,hm,p⟩ := all (2*q) (legal_row hq qo)
  by_cases inside : m∈menu q
  · exact ⟨m,inside,hm,p⟩
  rcases split hq qo hm inside priorNine with n|⟨_,he⟩
  · exact False.elim (incompatibleP p n)
  · exact False.elim (incompatibleP (he ▸ p) (all m ⟨hm.1,fun h => hm.2 (old_mem _ h)⟩))

theorem witness_or_win {q : Int} (hq : 26≤q) (qo : q%2=1)
    (priorNine : ∀ n∈old, NPos (adjoin (row q) n)) (no : ¬NPos base) :
    ∃ m∈menu q, legal (row q) m ∧ PPos (adjoin (row q) m) := by
  rcases determinate hq qo with p|⟨m,hm,p⟩
  · exact False.elim (no (.mk (2*q) (legal_row hq qo) p))
  by_cases inside : m∈menu q
  · exact ⟨m,inside,hm,p⟩
  rcases split hq qo hm inside priorNine with n|⟨_,he⟩
  · exact False.elim (incompatibleP p n)
  · exact False.elim (no (.mk m ⟨hm.1,fun h => hm.2 (old_mem _ h)⟩ (he ▸ p)))

theorem multiple_cases {m : Int} (hm : legal base m) (four : m%4=0) :
    m∈fixed ∨ m∈old := by
  have lo:=hm.1
  have dg : m/4∈gaps := by
    apply Classical.byContradiction
    intro out
    have h:=lift (kmem (d:=m/4) (by omega) out)
    exact hm.2 ((show 4*(m/4)=m by omega) ▸ h)
  simp [gaps] at dg
  simp [fixed,old]
  omega

end Sylver.Window76
#print axioms Sylver.Window76.window_implies_win

