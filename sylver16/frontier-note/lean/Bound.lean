import Game

namespace Sylver

theorem append_coin (C : List Int) (s : Int) :
    Rep (C ++ [s]) = adjoin (Rep C) s := by
  funext n
  apply propext
  constructor
  · intro h
    induction h with
    | zero => exact old_mem s .zero
    | @step n c _ hc ih =>
      obtain ⟨k,z,hz,rfl⟩ := ih
      simp at hc
      rcases hc with h|rfl
      · exact ⟨k,z+c,.step hz h,by omega⟩
      · exact ⟨k+1,z,hz,by simp [Int.add_mul]; omega⟩
  · rintro ⟨k,z,hz,rfl⟩
    apply addRep _ (mulRep (coin (by simp)) k)
    induction hz with
    | zero => exact .zero
    | step _ h ih => exact .step ih (by simp [h])

def oddWinners (u q s : Int) :=
  3≤s ∧ s%2=1 ∧ legal (Rep [16,8*u,4*q]) s ∧ PPos (Rep [16,8*u,4*q,s])

theorem winner_mod_four {u q s : Int} (up : 0<u) (qp : 0<q)
    (uo : u%2=1) (qo : q%2=1) (h : oddWinners u q s) :
    s%4=(q+2)%4 := by
  obtain ⟨sp,so,_,p⟩ := h
  obtain ⟨g,crit⟩ := arithmetic_ender u q s up qp sp uo qo so
  have rules : MonoidRules (Rep [16,8*u,4*q,s]) := by
    apply rep_rules; intro c hc; simp at hc; omega
  have gap2 : ¬Rep [16,8*u,4*q,s] 2 := by
    have aux {n} (hn : Rep [16,8*u,4*q,s] n) : n=0 ∨ 3≤n := by
      induction hn with
      | zero => omega
      | step _ hc ih => simp at hc; omega
    intro h; have := aux h; omega
  have ne := fun en => no_P_at_ender rules g (by
    apply Int.le_of_not_gt
    intro lt
    exact gap2 (g.2 2 lt)) en p
  have hk := (crit.1 ne).1
  omega

theorem equal_residue {u q x y : Int} (up : 0<u) (qp : 0<q)
    (hx : oddWinners u q x) (hy : oddWinners u q y) (eq : x%16=y%16) :
    x=y := by
  let C := [16,8*u,4*q]
  have rules : MonoidRules (Rep C) := by
    apply rep_rules; intro c hc; simp [C] at hc; omega
  have excl {a b : Int} (aWin : oddWinners u q a) (bWin : oddWinners u q b)
      (lt : a<b) (same : a%16=b%16) : False := by
    have ap := aWin.2.2.2
    have bp := bWin.2.2.2
    change PPos (Rep (C ++ [a])) at ap
    change PPos (Rep (C ++ [b])) at bp
    rw [append_coin] at ap bp
    apply comparable_not_both rules aWin.2.2.1 lt _ ap bp
    let k := ((b-a)/16).toNat
    exact ⟨1,↑k*16,mulRep (coin (by simp [C])) k,by dsimp [k]; omega⟩
  by_cases h : x<y
  · exact False.elim (excl hx hy h eq)
  by_cases h' : y<x
  · exact False.elim (excl hy hx h' eq.symm)
  omega

/-- The set of winning odd moves injects into a four-element type. -/
theorem at_most_four (u q : Int) (up : 0<u) (qp : 0<q) (uo : u%2=1) (qo : q%2=1) :
    ∃ f : {s // oddWinners u q s} → Fin 4, ∀ a b, f a = f b → a=b := by
  let f (a : {s // oddWinners u q s}) : Fin 4 :=
    ⟨((a.val%16)/4).toNat,by omega⟩
  refine ⟨f,?_⟩
  intro a b h
  have eq := congrArg Fin.val h
  dsimp [f] at eq
  have ha := winner_mod_four up qp uo qo a.property
  have hb := winner_mod_four up qp uo qo b.property
  apply Subtype.ext
  apply equal_residue up qp a.property b.property
  omega
end Sylver
