import Model
import Tail

namespace Sylver.HighReply

def base : List Int := [16,40,68,86,60,130]
def coins := base ++ [1057]
private def mask : Nat := 0x800080888088808888888a8a8a8aaa8aaa8aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaeaaaeaeeeaeeeaeeeeeeefefefefffefffe
def gaps := (List.range 1196).filter (fun n : Nat => !Model.member mask 1195 n)

private theorem model : Rep coins = fun n => Model.member mask 1195 n=true := by
  apply Model.exact_model (d:=16)
  · intro c hc; simp [coins,base] at hc; omega
  · decide
  · set_option maxRecDepth 10000 in decide +kernel

theorem greatest : greatestGap (Rep coins) 1195 := by
  rw [model]
  apply Model.gap_sound (g:=mask) (L:=1195)
  set_option maxRecDepth 10000 in decide +kernel

theorem genus : gaps.length=604 := by
  set_option maxRecDepth 10000 in decide +kernel

theorem gap_iff {n : Nat} : n∈gaps ↔ ¬Rep coins n := by
  simp only [gaps,List.mem_filter,List.mem_range,Bool.not_eq_true']
  rw [model]
  constructor
  · intro h; simpa [h.2]
  · intro h
    have hi : n<1196 := by
      apply Classical.byContradiction; intro z
      have hit:=greatest.2 n (by omega)
      rw [model] at hit
      exact h hit
    exact ⟨hi,by simpa using h⟩

/-- A P proof at 1057 refutes every later trial above the largest gap. -/
theorem restored {t : Int} (hi : 1195<t) (p : PPos (Rep coins)) :
    NPos (adjoin (Rep base) t) := by
  have rules : MonoidRules (Rep base) := rep_rules (by intro c hc; simp [base] at hc; omega)
  have even {n} (hn : Rep base n) : n%2=0 := by
    induction hn with
    | zero => decide
    | step _ hc ih => simp [base] at hc; omega
  have leg : legal (Rep base) 1057 := ⟨by decide,fun h => by have := even h; omega⟩
  have eq : Rep coins=adjoin (Rep base) 1057 := append_coin base 1057
  apply Period.restore rules leg (by omega)
  · rw [←eq]; exact greatest.2 _ hi
  · rwa [←eq]

end Sylver.HighReply
