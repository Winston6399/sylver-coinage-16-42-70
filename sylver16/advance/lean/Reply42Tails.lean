import Model
import Tail

namespace Sylver.Reply42Tails

structure Row where
  base : List Int
  w : Int
  F : Nat
  gaps : Nat
  deriving DecidableEq

def rows : List Row := [
  ⟨[16, 42, 62], 35, 165, 0x2000208024882498a49ba69bb6bbf6fbf6fffefffe⟩,
  ⟨[16, 42, 66], 267, 419, 0x8000a000a020a028a028a828aa28aa2aaa2aaa2aaaaaaaaaaaaaaaaaaaaaaaaaaabaaabeaabeaebeafbeafbfafbfefbfefffefffe⟩,
  ⟨[16, 42, 46, 82], 557, 675, 0x800080008022a822a822a8aaa8aaa8aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaeaaaeaaaeabbfebbfebbfefffefffe⟩,
  ⟨[16, 42, 62, 66], 753, 887, 0x8000800080228022a022a8a2a8aaa8aaa8aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaeaaaeaaaeabbeabbfabbfefbfefffefffe⟩,
  ⟨[16, 42, 52, 62, 108], 743, 877, 0x200020002208a208a208a228aa2aaa2aaa2aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaeaaaeaaaeebbeebbeebbeefbfefffefffe⟩,
  ⟨[16, 42, 60, 62], 373, 503, 0x800080008028802a802a8a2a8aaa8aaa8aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaeaaaeaaaeabeeabfeabfefbfefffefffe⟩]

abbrev coins (r : Row) := r.base++[r.w]

def ok (r : Row) : Bool :=
  decide (2≤r.w ∧ r.w≤r.F ∧ r.w%2=1 ∧ (16:Int)∈r.base ∧
    ∀ c∈r.base, 0<c ∧ c%2=0) &&
  Model.valid (coins r) r.gaps r.F 16 && Model.gapCheck r.gaps r.F r.F

set_option maxRecDepth 20000
set_option maxHeartbeats 20000000
theorem checked : rows.all ok = true := by decide +kernel

theorem largest {r : Row} (hr : r∈rows) : greatestGap (Rep (coins r)) r.F := by
  have h := List.all_eq_true.mp checked r hr
  simp only [ok,Bool.and_eq_true,decide_eq_true_eq] at h
  obtain ⟨⟨⟨lo,_,_,sixteen,basePos⟩,model⟩,endTest⟩ := h
  have pos : ∀ c∈coins r, 0<c := by
    intro c hc
    rcases List.mem_append.mp hc with a|b
    · exact (basePos c a).1
    · simp at b; omega
  rw [Model.exact_model pos (List.mem_append_left [r.w] sixteen) model]
  exact Model.gap_sound endTest

theorem after_cutoff {r : Row} (hr : r∈rows) {t : Int} (large : (r.F:Int)<t)
    (win : PPos (Rep (coins r))) : NPos (adjoin (Rep r.base) t) := by
  have h := List.all_eq_true.mp checked r hr
  simp only [ok,Bool.and_eq_true,decide_eq_true_eq] at h
  obtain ⟨⟨⟨lo,hi,odd,_,basePos⟩,_⟩,_⟩ := h
  have rules : MonoidRules (Rep r.base) := rep_rules (fun c hc => Int.le_of_lt (basePos c hc).1)
  have even {n : Int} (mem : Rep r.base n) : n%2=0 := by
    induction mem with
    | zero => decide
    | step _ hc ih => have := (basePos _ hc).2; omega
  have legal_w : legal (Rep r.base) r.w := ⟨lo,fun m => by have := even m; omega⟩
  have eq : Rep (coins r)=adjoin (Rep r.base) r.w := append_coin r.base r.w
  apply Period.restore rules legal_w (by omega)
  · rw [←eq]; exact (largest hr).2 _ large
  · rwa [←eq]

end Sylver.Reply42Tails
#print axioms Sylver.Reply42Tails.largest
#print axioms Sylver.Reply42Tails.after_cutoff
