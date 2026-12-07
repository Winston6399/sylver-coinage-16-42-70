import Model

namespace Sylver.Reply42Parents

abbrev base : List Int := [8,19,21]
abbrev left := base ++ [18]
abbrev right := base ++ [25]
def free : List Int := [44,52,60,68]
def suffixes : List (List Int) := [free,[52,60,68],[60,68],[68],[]]
private theorem base_model : Rep base = fun n => Model.member 296342083207106592510 68 n = true := by
  apply Model.exact_model (d:=8)
  · intro c h; simp [base] at h; omega
  · decide
  · decide +kernel

private theorem left_model : Rep left = fun n => Model.member 565161103654654 68 n = true := by
  apply Model.exact_model (d:=8)
  · intro c h; simp [left,base] at h; omega
  · decide
  · decide +kernel

private theorem right_model : Rep right = fun n => Model.member 36170173733338878 68 n = true := by
  apply Model.exact_model (d:=8)
  · intro c h; simp [right,base] at h; omega
  · decide
  · decide +kernel

theorem intersection (n : Int) : Rep left n ∧ Rep right n ↔ Rep base n ∨ n∈free := by
  rw [left_model,right_model,base_model]
  by_cases lo : n<0
  · simp [Model.member,free,show ¬0≤n by omega]; omega
  by_cases hi : 68<n
  · simp [Model.member,hi,show 0≤n by omega]
  have check : ∀ i : Fin 69, (Model.member 565161103654654 68 i.val=true ∧ Model.member 36170173733338878 68 i.val=true) ↔
      Model.member 296342083207106592510 68 i.val=true ∨ (i.val:Int)∈free := by decide +kernel
  have eq : (n.toNat:Int)=n := by omega
  simpa only [eq] using check ⟨n.toNat,by omega⟩

theorem classification {A : Int → Prop} (rules : MonoidRules A)
    (l : adjoin A 18 = Rep left) (r : adjoin A 25 = Rep right) :
    ∃ L∈suffixes, A = fun n => Rep base n ∨ n∈L := by
  classical
  have small {c : Int} (hc : c∈base) : A c := by
    have H : adjoin A 25 c := by rw [r]; exact coin (List.mem_append_left [25] hc)
    obtain ⟨k,z,hz,eq⟩ := H
    have hn := rules.nonneg hz
    have cap : c<25 := by simp [base] at hc; omega
    have hk : k=0 := by omega
    have zc : z=c := by simp [hk] at eq; omega
    simpa [←zc] using hz
  have lower {n : Int} (h : Rep base n) : A n := by
    induction h with
    | zero => exact rules.zero
    | step _ hc ih => exact rules.add ih (small hc)
  let L := free.filter (fun n => decide (A n))
  have form : A = fun n => Rep base n ∨ n∈L := by
    funext n; apply propext
    constructor
    · intro h
      have lh := old_mem 18 h
      have rh := old_mem 25 h
      rw [l] at lh
      rw [r] at rh
      rcases (intersection n).1 ⟨lh,rh⟩ with core|extra
      · exact Or.inl core
      · exact Or.inr (List.mem_filter.mpr ⟨extra,by simpa using h⟩)
    · rintro (h|h)
      · exact lower h
      · simpa using (List.mem_filter.mp h).2
  have a8 : A 8 := small (by decide)
  have next (n : Int) (hn : A n) : A (n+8) := rules.add hn a8
  refine ⟨L,?_,form⟩
  by_cases a : A 44
  · have b : A 52 := next 44 a
    have c : A 60 := next 52 b
    have d : A 68 := next 60 c
    simp [L,free,suffixes,a,b,c,d]
  by_cases b : A 52
  · have c : A 60 := next 52 b
    have d : A 68 := next 60 c
    simp [L,free,suffixes,a,b,c,d]
  by_cases c : A 60
  · have d : A 68 := next 60 c
    simp [L,free,suffixes,a,b,c,d]
  by_cases d : A 68 <;> simp [L,free,suffixes,a,b,c,d]


private theorem realize {C : List Int} {L : List Int} {g : Nat}
    (pos : ∀ c∈C, 0<c) (eight : (8:Int)∈C) (bnd : ∀ n∈L, 0≤n ∧ n≤68)
    (shape : Model.valid C g 68 8=true)
    (l : Model.valid (C++[18]) 565161103654654 68 8=true)
    (r : Model.valid (C++[25]) 36170173733338878 68 8=true)
    (table : ∀ i : Fin 69, Model.member g 68 i.val=true ↔
      Model.member 296342083207106592510 68 i.val=true ∨ (i.val:Int)∈L) :
    ∃ A, MonoidRules A ∧ A=(fun n => Rep base n ∨ n∈L) ∧
      adjoin A 18=Rep left ∧ adjoin A 25=Rep right := by
  refine ⟨Rep C,rep_rules (fun c h => Int.le_of_lt (pos c h)),?_,?_,?_⟩
  · rw [Model.exact_model pos eight shape]
    funext n; apply propext; rw [base_model]
    by_cases lo : n<0
    · have absent : n∉L := fun h => by have := bnd n h; omega
      simp [Model.member,show ¬0≤n by omega,absent]
    by_cases hi : 68<n
    · simp [Model.member,hi,show 0≤n by omega]
    have eq : (n.toNat:Int)=n := by omega
    simpa only [eq] using table ⟨n.toNat,by omega⟩
  · rw [←append_coin,left_model]
    apply Model.exact_model (d:=8) _ (List.mem_append_left [18] eight) l
    intro c h
    rcases List.mem_append.mp h with mem|mem
    · exact pos c mem
    · simp at mem; omega
  · rw [←append_coin,right_model]
    apply Model.exact_model (d:=8) _ (List.mem_append_left [25] eight) r
    intro c h
    rcases List.mem_append.mp h with mem|mem
    · exact pos c mem
    · simp at mem; omega

theorem realizability : ∀ L∈suffixes, ∃ A, MonoidRules A ∧
    A=(fun n => Rep base n ∨ n∈L) ∧ adjoin A 18=Rep left ∧ adjoin A 25=Rep right := by
  intro L h
  simp only [suffixes,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl
  · apply realize (C:=[8, 19, 21, 44]) (g:=36735331333504766)
    · intro c hc; simp at hc; omega
    · decide
    · intro n hn; simp [free] at hn <;> omega
    · decide +kernel
    · decide +kernel
    · decide +kernel
    · decide +kernel
  · apply realize (C:=[8, 19, 21, 52]) (g:=36752923519549182)
    · intro c hc; simp at hc; omega
    · decide
    · intro n hn; simp at hn <;> omega
    · decide +kernel
    · decide +kernel
    · decide +kernel
    · decide +kernel
  · apply realize (C:=[8, 19, 21, 60]) (g:=41256523146919678)
    · intro c hc; simp at hc; omega
    · decide
    · intro n hn; simp at hn <;> omega
    · decide +kernel
    · decide +kernel
    · decide +kernel
    · decide +kernel
  · apply realize (C:=[8, 19, 21, 68]) (g:=1194178027753766654)
    · intro c hc; simp at hc; omega
    · decide
    · intro n hn; simp at hn <;> omega
    · decide +kernel
    · decide +kernel
    · decide +kernel
    · decide +kernel
  · apply realize (C:=[8, 19, 21]) (g:=296342083207106592510)
    · intro c hc; simp at hc; omega
    · decide
    · intro n hn; simp at hn <;> omega
    · decide +kernel
    · decide +kernel
    · decide +kernel
    · decide +kernel


theorem required_move {A S : Int → Prop} {x a : Int}
    (rules : MonoidRules A) (xp : 0<x) (target : adjoin A x=S)
    (atom : S a) (missing : ¬A a)
    (indec : ∀ t, S t → S (a-t) → t=0 ∨ t=a) : x=a := by
  have hx : S x := by rw [←target]; exact ⟨1,0,rules.zero,by simp⟩
  rw [←target] at atom
  obtain ⟨k,z,hz,eq⟩ := atom
  cases k with
  | zero => simp at eq; exact False.elim (missing (eq ▸ hz))
  | succ n =>
    have remainder : S (a-x) := by
      rw [←target]
      exact ⟨n,z,hz,by simp only [Int.natCast_succ,Int.add_mul,Int.one_mul] at eq; omega⟩
    rcases indec x hx remainder with h|h <;> omega

theorem all_common_sources {A : Int → Prop} {x y : Int} (rules : MonoidRules A)
    (xp : 0<x) (yp : 0<y) (l : adjoin A x=Rep left) (r : adjoin A y=Rep right) :
    x=18 ∧ y=25 ∧ ∃ L∈suffixes, A = fun n => Rep base n ∨ n∈L := by
  have nonnegative_left := rep_rules (C:=left) (by intro c hc; simp [left,base] at hc; omega)
  have nonnegative_right := rep_rules (C:=right) (by intro c hc; simp [right,base] at hc; omega)
  have xl : x=18 := by
    apply required_move rules xp l (coin (by decide))
    · intro ha
      have hh := old_mem y ha
      rw [r,right_model] at hh
      exact (by decide : Model.member 36170173733338878 68 18 ≠ true) hh
    · intro t ht hu
      have h0 := nonnegative_left.nonneg ht
      have h1 := nonnegative_left.nonneg hu
      rw [left_model] at ht hu
      have tab : ∀ i : Fin 19, Model.member 565161103654654 68 i.val=true →
        Model.member 565161103654654 68 (18-(i.val:Int))=true →
        (i.val:Int)=0 ∨ (i.val:Int)=18 := by decide +kernel
      have eq : (t.toNat:Int)=t := by omega
      simpa only [eq] using tab ⟨t.toNat,by omega⟩ (by simpa [eq] using ht) (by simpa [eq] using hu)
  have yr : y=25 := by
    apply required_move rules yp r (coin (by decide))
    · intro ha
      have hh := old_mem x ha
      rw [l,left_model] at hh
      exact (by decide : Model.member 565161103654654 68 25 ≠ true) hh
    · intro t ht hu
      have h0 := nonnegative_right.nonneg ht
      have h1 := nonnegative_right.nonneg hu
      rw [right_model] at ht hu
      have tab : ∀ i : Fin 26, Model.member 36170173733338878 68 i.val=true →
        Model.member 36170173733338878 68 (25-(i.val:Int))=true →
        (i.val:Int)=0 ∨ (i.val:Int)=25 := by decide +kernel
      have eq : (t.toNat:Int)=t := by omega
      simpa only [eq] using tab ⟨t.toNat,by omega⟩ (by simpa [eq] using ht) (by simpa [eq] using hu)
  exact ⟨xl,yr,classification rules (xl ▸ l) (yr ▸ r)⟩

end Sylver.Reply42Parents
#print axioms Sylver.Reply42Parents.classification
#print axioms Sylver.Reply42Parents.realizability
#print axioms Sylver.Reply42Parents.all_common_sources
