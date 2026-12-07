import LastEven

namespace Sylver.RootConsequences
open LastEven

private theorem small_mod {C : List Int} {d t n : Int}
    (pos : ∀ c∈C, 0≤c) (small : ∀ c∈C, c≤t → c%d=0)
    (mem : Rep C n) (bound : n≤t) : n%d=0 := by
  induction mem with
  | zero => simp
  | @step z c p hc ih =>
    have cz:=pos c hc
    have nz:=(rep_rules pos).nonneg p
    have h₁:=ih (by omega)
    have h₂:=small c hc (by omega)
    rw [Int.add_emod,h₁,h₂]
    simp

private theorem base86 : adjoin (Rep [16,40,68]) 86=root := by
  rw [←append_coin]
  rfl

theorem third68 (p : PPos root) : NPos (Rep [16,40,68]) := by
  apply NPos.mk 86 ⟨by decide,?_⟩ (base86 ▸ p)
  intro h
  have z:=small_mod (C:=[16,40,68]) (d:=4) (t:=86)
    (by intro c hc; simp at hc; omega)
    (by intro c hc l; simp at hc; omega) h (by decide)
  omega

theorem third86 (p : PPos root) : NPos (Rep [16,40,86]) := by
  refine NPos.mk 68 ⟨by decide,?_⟩ ?_
  · intro h
    have z:=small_mod (C:=[16,40,86]) (d:=8) (t:=68)
      (by intro c hc; simp at hc; omega)
      (by intro c hc l; simp at hc; omega) h (by decide)
    omega
  · rw [←append_coin]
    change PPos (Rep [16,40,86,68])
    rw [rep_congr (B:=[16,40,68,86]) (by intro c; simp; omega)]
    exact p

theorem third68_86 (p : PPos root) : NPos (Rep [16,68,86]) := by
  refine NPos.mk 40 ⟨by decide,?_⟩ ?_
  · intro h
    have z:=small_mod (C:=[16,68,86]) (d:=16) (t:=40)
      (by intro c hc; simp at hc; omega)
      (by intro c hc l; simp at hc; omega) h (by decide)
    omega
  · rw [←append_coin]
    change PPos (Rep [16,68,86,40])
    rw [rep_congr (B:=[16,40,68,86]) (by intro c; simp; omega)]
    exact p

theorem infinite_predecessors (p : PPos root) (k : Nat) (hk : 0<k) :
    NPos (adjoin (Rep [16,40,68]) (86+(k:Int)*16)) := by
  let w : Int := 86+(k:Int)*16
  change NPos (adjoin (Rep [16,40,68]) w)
  refine NPos.mk 86 ⟨by decide,?_⟩ ?_
  · rw [←append_coin]
    intro h
    have hw : 86<w := by dsimp [w]; omega
    have z:=small_mod (C:=[16,40,68,w]) (d:=4) (t:=86)
      (by intro c hc; simp at hc; omega)
      (by intro c hc l; simp at hc; omega) h (by decide)
    omega
  · have hw : root w := addRep (coin (by decide)) (mulRep (coin (by decide)) k)
    have rules : MonoidRules root := rep_rules (by intro c hc; simp at hc; omega)
    rw [shift_comm,base86,absorbed rules hw]
    exact p

end Sylver.RootConsequences

#print axioms Sylver.RootConsequences.third68
#print axioms Sylver.RootConsequences.third86
#print axioms Sylver.RootConsequences.third68_86
#print axioms Sylver.RootConsequences.infinite_predecessors
