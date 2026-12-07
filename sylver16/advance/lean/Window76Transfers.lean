import Window76
namespace Sylver.Window76
open Fourth76

def pairs : List (Int × Int) := [(4,6),(8,14),(12,14),(20,34),(24,10),(28,34),(36,50),(44,30),(60,82)]
def earlier := ∀ p ∈ pairs, legal (adjoin base p.1) p.2 ∧ PPos (adjoin (adjoin base p.1) p.2)

private theorem beyond {C : List Int} {g L d : Nat}
    (pos : ∀ c ∈ C, 0<c) (gen : (d:Int)∈C) (ok : Model.valid C g L d=true)
    {q : Int} (high : (L:Int)<q) : Rep (C.map (2*·)) (2*q) := by
  apply (SymmetricHalf.doubled C _).2
  refine ⟨q,?_,rfl⟩
  rw [Model.exact_model pos gen ok]
  simp [Model.member,high,show 0≤q by omega]

private theorem transfers {p : Int × Int} (hp : p∈pairs) {q : Int} (hq : 85≤q) :
    adjoin (adjoin base p.1) p.2 (2*q) := by
  simp only [pairs,List.mem_cons,List.not_mem_nil,or_false] at hp
  rcases hp with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · change adjoin (adjoin (Rep [16,40,76]) 4) 6 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,2,3].map (2*·)) (2*q)
    exact beyond (g:=2) (L:=1) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) (by omega)
  · change adjoin (adjoin (Rep [16,40,76]) 8) 14 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,4,7].map (2*·)) (2*q)
    exact beyond (g:=140910) (L:=17) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) (by omega)
  · change adjoin (adjoin (Rep [16,40,76]) 12) 14 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,6,7].map (2*·)) (2*q)
    exact beyond (g:=134718) (L:=17) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) (by omega)
  · change adjoin (adjoin (Rep [16,40,76]) 20) 34 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,10,17].map (2*·)) (2*q)
    exact beyond (g:=552455437054) (L:=39) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) (by omega)
  · change adjoin (adjoin (Rep [16,40,76]) 24) 10 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,12,5].map (2*·)) (2*q)
    exact beyond (g:=543454) (L:=19) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) (by omega)
  · change adjoin (adjoin (Rep [16,40,76]) 28) 34 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,14,17].map (2*·)) (2*q)
    exact beyond (g:=8831202279166) (L:=43) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) (by omega)
  · change adjoin (adjoin (Rep [16,40,76]) 36) 50 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,18,25].map (2*·)) (2*q)
    exact beyond (g:=36170259969539838) (L:=55) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) (by omega)
  · change adjoin (adjoin (Rep [16,40,76]) 44) 30 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,22,15].map (2*·)) (2*q)
    exact beyond (g:=565175521279742) (L:=49) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) (by omega)
  · change adjoin (adjoin (Rep [16,40,76]) 60) 82 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,30,41].map (2*·)) (2*q)
    exact beyond (g:=9709342910043031740546814) (L:=83) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) (by omega)

private theorem carry {S : Int → Prop} (rules : MonoidRules S) {a t : Int}
    (ha : 0≤a) (lt : t<a) (legalT : legal S t) (win : PPos (adjoin S t))
    (inside : adjoin S t a) : NPos (adjoin S a) := by
  refine .mk t ⟨legalT.1,?_⟩ ?_
  · rintro ⟨k,z,hz,eq⟩
    have nz:=rules.nonneg hz
    cases k with
    | zero => simp at eq; exact legalT.2 (eq ▸ hz)
    | succ j =>
      have h:=Int.mul_nonneg (Int.natCast_nonneg j) ha
      simp [Int.natCast_succ,Int.add_mul] at eq
      omega
  · rw [shift_comm,absorbed (adjoin_rules rules (by have := legalT.1; omega)) inside]
    exact win

private theorem fixed_exclusions (facts : earlier) {q : Int} (hq : 85≤q) :
    ∀ m∈old, NPos (adjoin (row q) m) := by
  intro m hm
  have inMap : m∈pairs.map Prod.fst := hm
  obtain ⟨p,hp,rfl⟩:=List.mem_map.mp inMap
  have lohi : 0≤p.1 ∧ p.2≤82 := by
    simp only [pairs,List.mem_cons,List.not_mem_nil,or_false] at hp
    rcases hp with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide
  change NPos (adjoin (adjoin base (2*q)) p.1)
  rw [shift_comm]
  exact carry (adjoin_rules (rep_rules (by intro c hc; simp at hc; omega)) lohi.1)
    (by omega) (by omega) (facts p hp).1 (facts p hp).2 (transfers hp hq)

theorem from_56 {q : Int} (hq : 85≤q) (qo : q%2=1)
    (facts : earlier) (tests : ∀ n∈menu q, legal (row q) n → NPos (adjoin (row q) n)) : NPos base :=
  window_implies_win (by omega) qo (fixed_exclusions facts hq) tests

def extraPairs : List (Int × Int) := [(36,58),(60,54),(28,38),(44,66),(60,74)]
def known (p : Int × Int) := legal (adjoin base p.1) p.2 ∧ PPos (adjoin (adjoin base p.1) p.2)
def extra := ∀ p∈extraPairs, known p


private def records : List ((Int × Int) × (Nat × Nat)) := [
  ((4,6),(2,1)),
  ((8,14),(140910,17)),
  ((12,14),(134718,17)),
  ((20,34),(552455437054,39)),
  ((24,10),(543454,19)),
  ((28,34),(8831202279166,43)),
  ((36,50),(36170259969539838,55)),
  ((44,30),(565175521279742,49)),
  ((60,82),(9709342910043031740546814,83)),
  ((36,58),(578724143343271678,59)),
  ((60,54),(592611266014334615294,69)),
  ((28,38),(35324606988030,45)),
  ((44,66),(148152850601412067070,67)),
  ((60,74),(606833931881828825628414,79))]
private theorem by_model {C : List Int} {g L d : Nat}
    (pos : ∀ c ∈ C, 0<c) (gen : (d:Int)∈C) (ok : Model.valid C g L d=true)
    {q : Int} (mem : Model.member g L q=true) : Rep (C.map (2*·)) (2*q) := by
  apply (SymmetricHalf.doubled C _).2
  exact ⟨q,Model.exact_model pos gen ok ▸ mem,rfl⟩

private theorem recover {v : (Int × Int) × (Nat × Nat)} (hv : v∈records)
    {q : Int} (mem : Model.member v.2.1 v.2.2 q=true) :
    adjoin (adjoin base v.1.1) v.1.2 (2*q) := by
  simp only [records,List.mem_cons,List.not_mem_nil,or_false] at hv
  rcases hv with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · change adjoin (adjoin (Rep [16,40,76]) 4) 6 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,2,3].map (2*·)) (2*q)
    exact by_model (g:=2) (L:=1) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) mem
  · change adjoin (adjoin (Rep [16,40,76]) 8) 14 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,4,7].map (2*·)) (2*q)
    exact by_model (g:=140910) (L:=17) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) mem
  · change adjoin (adjoin (Rep [16,40,76]) 12) 14 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,6,7].map (2*·)) (2*q)
    exact by_model (g:=134718) (L:=17) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) mem
  · change adjoin (adjoin (Rep [16,40,76]) 20) 34 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,10,17].map (2*·)) (2*q)
    exact by_model (g:=552455437054) (L:=39) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) mem
  · change adjoin (adjoin (Rep [16,40,76]) 24) 10 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,12,5].map (2*·)) (2*q)
    exact by_model (g:=543454) (L:=19) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) mem
  · change adjoin (adjoin (Rep [16,40,76]) 28) 34 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,14,17].map (2*·)) (2*q)
    exact by_model (g:=8831202279166) (L:=43) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) mem
  · change adjoin (adjoin (Rep [16,40,76]) 36) 50 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,18,25].map (2*·)) (2*q)
    exact by_model (g:=36170259969539838) (L:=55) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) mem
  · change adjoin (adjoin (Rep [16,40,76]) 44) 30 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,22,15].map (2*·)) (2*q)
    exact by_model (g:=565175521279742) (L:=49) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) mem
  · change adjoin (adjoin (Rep [16,40,76]) 60) 82 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,30,41].map (2*·)) (2*q)
    exact by_model (g:=9709342910043031740546814) (L:=83) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) mem
  · change adjoin (adjoin (Rep [16,40,76]) 36) 58 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,18,29].map (2*·)) (2*q)
    exact by_model (g:=578724143343271678) (L:=59) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) mem
  · change adjoin (adjoin (Rep [16,40,76]) 60) 54 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,30,27].map (2*·)) (2*q)
    exact by_model (g:=592611266014334615294) (L:=69) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) mem

  · change adjoin (adjoin (Rep [16,40,76]) 28) 38 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,14,19].map (2*·)) (2*q)
    exact by_model (g:=35324606988030) (L:=45) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) mem
  · change adjoin (adjoin (Rep [16,40,76]) 44) 66 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,22,33].map (2*·)) (2*q)
    exact by_model (g:=148152850601412067070) (L:=67) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) mem
  · change adjoin (adjoin (Rep [16,40,76]) 60) 74 (2*q)
    rw [←append_coin,←append_coin]
    change Rep ([8,20,38,30,37].map (2*·)) (2*q)
    exact by_model (g:=606833931881828825628414) (L:=79) (d:=8)
      (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) mem

private def check (q m : Int) := records.any (fun v =>
  decide (v.1.1=m ∧ 0≤m ∧ v.1.2<2*q) && Model.member v.2.1 v.2.2 q)

private theorem coverage : ∀ i : Fin 21, old.all (check (43+2*(i.val:Int)))=true := by
  decide +kernel

theorem all_exclusions {q : Int} (hq : 43≤q) (qo : q%2=1)
    (prior : earlier) (more : extra) : ∀ m∈old, NPos (adjoin (row q) m) := by
  by_cases high : 85≤q
  · exact fixed_exclusions prior high
  intro m hm
  let i : Fin 21 := ⟨((q-43)/2).toNat,by omega⟩
  have eq : 43+2*(i.val:Int)=q := by dsimp [i]; omega
  have h:=List.all_eq_true.mp (coverage i) m hm
  rw [eq] at h
  obtain ⟨v,hv,checks⟩:=List.any_eq_true.mp h
  simp only [Bool.and_eq_true,decide_eq_true_eq] at checks
  obtain ⟨⟨he,lo,lt⟩,mem⟩:=checks
  have source : v.1∈pairs ∨ v.1∈extraPairs := by
    have all : records.all (fun w => decide (w.1∈pairs ∨ w.1∈extraPairs))=true := by decide +kernel
    exact of_decide_eq_true (List.all_eq_true.mp all v hv)
  have k : known v.1 := source.elim (prior _) (more _)
  subst m
  change NPos (adjoin (adjoin base (2*q)) v.1.1)
  rw [shift_comm]
  exact carry (adjoin_rules (rep_rules (by intro c hc; simp at hc; omega)) lo)
    (by omega) lt k.1 k.2 (recover hv mem)

theorem from_56_at_43 {q : Int} (hq : 43≤q) (qo : q%2=1)
    (prior : earlier) (more : extra)
    (tests : ∀ n∈menu q, legal (row q) n → NPos (adjoin (row q) n)) : NPos base :=
  window_implies_win (by omega) qo (all_exclusions hq qo prior more) tests

theorem witness_at_43 {q : Int} (hq : 43≤q) (qo : q%2=1)
    (prior : earlier) (more : extra) (root : PPos base) :
    ∃ m∈menu q, legal (row q) m ∧ PPos (adjoin (row q) m) :=
  window_witness (by omega) qo (all_exclusions hq qo prior more) root

def shortRows : List Int := (List.range 21).map (fun (i : Nat) => 4*(i:Int)+2)

theorem four_and_windows (prior : earlier) (more : extra)
    (odds : ∀ m, legal base m → m%2=1 → NPos (adjoin base m))
    (small : ∀ m∈shortRows, NPos (adjoin base m)) :
    PPos base ↔ (∀ m∈fixed, legal base m → NPos (adjoin base m)) ∧
      ∀ q, 43≤q → q%2=1 → ∃ m∈menu q, legal (row q) m ∧ PPos (adjoin (row q) m) := by
  constructor
  · intro p
    obtain ⟨all⟩ := p
    exact ⟨fun m _ hm => all m hm,fun _ hq qo => witness_at_43 hq qo prior more (.mk all)⟩
  · rintro ⟨fix,windows⟩
    constructor
    intro m hm
    have lo:=hm.1
    by_cases odd : m%2=1
    · exact odds m hm odd
    by_cases four : m%4=0
    · rcases multiple_cases hm four with h|h
      · exact fix m h hm
      · have inMap : m∈pairs.map Prod.fst := h
        obtain ⟨p,hp,rfl⟩:=List.mem_map.mp inMap
        exact .mk p.2 (prior p hp).1 (prior p hp).2
    by_cases low : m<86
    · apply small
      change m∈(List.range 21).map (fun (i : Nat) => 4*(i:Int)+2)
      exact List.mem_map.mpr ⟨(m/4).toNat,List.mem_range.mpr (by omega),by omega⟩
    · obtain ⟨s,_,hs,p⟩:=windows (m/2) (by omega) (by omega)
      have e : 2*(m/2)=m := by omega
      exact e ▸ (show NPos (row (m/2)) from .mk s hs p)

end Sylver.Window76
#print axioms Sylver.Window76.from_56_at_43
#print axioms Sylver.Window76.witness_at_43
#print axioms Sylver.Window76.four_and_windows
