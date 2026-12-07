import RootModelRows

namespace Sylver.RootModels
open LastEven

theorem listed : rows.map (fun r => (r.m,r.w))=evenWitnesses++oddWitnesses := by decide +kernel

private theorem scale_rep (C : List Int) (d n : Int) :
    Rep (C.map (d*·)) n ↔ ∃ z, Rep C z ∧ n=d*z := by
  constructor
  · intro h
    induction h with
    | zero => exact ⟨0,.zero,by simp⟩
    | @step x y _ hy ih =>
      obtain ⟨j,hj,rfl⟩ := ih
      obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hy
      exact ⟨j+c,.step hj hc,by simp [Int.mul_add]⟩
  · rintro ⟨z,h,rfl⟩
    induction h with
    | zero => simpa using (Rep.zero (coins:=C.map (d*·)))
    | @step x y _ hy ih =>
      rw [Int.mul_add]; exact .step ih (List.mem_map.mpr ⟨y,hy,rfl⟩)

theorem exact {r : Row} (hr : r∈rows) (n : Int) :
    adjoin (adjoin root r.m) r.w n ↔
      ∃ z, Model.member r.gaps r.F z=true ∧ n=(r.divisor:Int)*z := by
  have c:=List.all_eq_true.mp checked r hr
  simp only [ok,Bool.and_eq_true,beq_iff_eq,List.contains_iff_mem] at c
  obtain ⟨⟨⟨eq,pos⟩,gen⟩,valid⟩ := c
  have model := Model.exact_model (fun x hx => of_decide_eq_true (List.all_eq_true.mp pos x hx)) gen valid
  rw [←append_coin,←append_coin]
  change Rep (coins r) n ↔ _
  rw [←eq,scale_rep,model]

end Sylver.RootModels
#print axioms Sylver.RootModels.exact
