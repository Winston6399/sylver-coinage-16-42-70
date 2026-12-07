import Model
import Terminal

namespace Sylver.Opening42

structure Row where
  q : Int
  F : Nat
  gaps : Nat
  exceptions : List Nat
  deriving DecidableEq

def rows : List Row := [
  ⟨123, 359, 0x820082008220822082208a208a208a32ca32ca32ceb2ceb2ceb3eeb3eeb3eefbeefbeefbfefbfefbfefffefffe, [129, 134, 145, 150, 161, 166, 177, 182, 193, 198, 209, 214, 225, 230, 241, 257, 273, 289, 305, 321, 337, 353]⟩,
  ⟨131, 377, 0x200820082008220822082208a208a208a629a629a629ae69ae69ae6bbe6bbe6bbeefbeefbeefbfefbfefbfefffefffe, [110, 136, 141, 152, 157, 178, 183, 194, 199, 220, 225, 236, 241, 267, 283, 309, 325, 351, 367]⟩,
  ⟨139, 401, 0x2000200820082008220822082208a208a20ca22ca32ca32cab2ceb2ceb2eeb3eeb3eebbeefbeefbeefbfefbfefbfefffefffe, [152, 165, 194, 207, 236, 249, 291, 333, 375]⟩]

abbrev coins (r : Row) : List Int := [16,42,r.q]
abbrev board (r : Row) := Rep (coins r)
def restore (r : Row) (x : Nat) : Bool :=
  (List.range (r.F / x + 1)).any fun k => Model.member r.gaps r.F ((r.F:Int) - ↑(k*x))
def tests (r : Row) : List Nat :=
  (List.range (r.F+1)).filter fun x =>
    decide (2≤x) && !Model.member r.gaps r.F x && !restore r x
def ok (r : Row) : Bool :=
  decide (2≤r.q ∧ 2≤r.F) && Model.valid (coins r) r.gaps r.F 16 &&
    Model.gapCheck r.gaps r.F r.F && decide (tests r = r.exceptions)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem checked : rows.all ok = true := by decide +kernel

private theorem facts {r : Row} (hr : r∈rows) :
    (2≤r.q ∧ 2≤r.F) ∧ (board r = fun n => Model.member r.gaps r.F n = true) ∧
    greatestGap (board r) r.F ∧ tests r = r.exceptions := by
  have check := List.all_eq_true.mp checked r hr
  simp only [ok,Bool.and_eq_true,decide_eq_true_eq] at check
  obtain ⟨⟨⟨bounds,valid⟩,gap⟩,eq⟩ := check
  have pos : ∀ c ∈ coins r, 0<c := by intro c hc; simp [coins] at hc; omega
  have m := Model.exact_model pos (d:=16) (by simp [coins]) valid
  exact ⟨bounds,m,by unfold board; rw [m]; exact Model.gap_sound gap,eq⟩

private theorem restore_iff {r : Row} (hr : r∈rows) {x : Nat} (hx : 0<x) :
    restore r x=true ↔ adjoin (board r) x r.F := by
  obtain ⟨bounds,model,_,_⟩ := facts hr
  have pos : ∀ c ∈ coins r, 0≤c := by intro c hc; simp [coins] at hc; omega
  simp only [restore,List.any_eq_true,List.mem_range]
  constructor
  · rintro ⟨k,_,hk⟩
    refine ⟨k,(r.F:Int)-↑(k*x),?_,?_⟩
    · rw [model]; exact hk
    · simp
  · rintro ⟨k,z,hz,eq⟩
    have nonneg := (rep_rules pos).nonneg hz
    have bound : k*x ≤ r.F := by exact_mod_cast (show (↑(k*x):Int)≤r.F by push_cast; omega)
    refine ⟨k,by have := (Nat.le_div_iff_mul_le hx).2 bound; omega,?_⟩
    rw [show (r.F:Int)-↑(k*x)=z by push_cast; omega]
    simpa [model] using hz

theorem exact_exceptions {r : Row} (hr : r∈rows) (x : Nat) :
    x∈r.exceptions ↔ legal (board r) x ∧ ¬ adjoin (board r) x r.F := by
  obtain ⟨_,model,top,eq⟩ := facts hr
  rw [←eq]
  simp only [tests,List.mem_filter,List.mem_range,Bool.and_eq_true,decide_eq_true_eq,
    Bool.not_eq_true']
  constructor
  · rintro ⟨_,⟨bound,missing⟩,fail⟩
    refine ⟨⟨by omega,by rw [model]; simp [missing]⟩,?_⟩
    intro h
    have := (restore_iff hr (by omega : 0<x)).2 h
    simp_all
  · rintro ⟨⟨bound,gap⟩,fail⟩
    have hi : x≤r.F := by
      apply Classical.byContradiction
      intro h
      exact gap (top.2 _ (by omega))
    have missing : Model.member r.gaps r.F x=false := by rw [model] at gap; simpa using gap
    refine ⟨by omega,⟨by omega,missing⟩,?_⟩
    simpa using fun h => fail ((restore_iff hr (by omega : 0<x)).1 h)

theorem from_tests {r : Row} (hr : r∈rows)
    (nrows : ∀ x∈r.exceptions, NPos (adjoin (adjoin (board r) r.F) x)) :
    NPos (board r) := by
  obtain ⟨bounds,_,top,_⟩ := facts hr
  have rules : MonoidRules (board r) := rep_rules (by intro c hc; simp [coins] at hc; omega)
  apply (finite_of_gap rules.zero top).resolve_left
  intro p
  obtain ⟨opts⟩ := p
  obtain ⟨x,l,w⟩ := opts r.F ⟨by omega,top.1⟩
  have lx : legal (board r) x := ⟨l.1,fun h => l.2 (old_mem _ h)⟩
  have eq : (x.toNat:Int)=x := Int.toNat_of_nonneg (by have := lx.1; omega)
  have fail : ¬adjoin (board r) x r.F := by
    intro restore
    rw [shift_comm,absorbed (adjoin_rules rules (by have := lx.1; omega)) restore] at w
    exact incompatibleP w (opts x lx)
  have mem := (exact_exceptions hr x.toNat).2 (by simpa [eq] using And.intro lx fail)
  exact incompatibleP w (by simpa [eq] using nrows x.toNat mem)

end Sylver.Opening42
#print axioms Sylver.Opening42.exact_exceptions
#print axioms Sylver.Opening42.from_tests
