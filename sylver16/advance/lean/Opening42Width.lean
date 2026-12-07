import Fourth76Count

namespace Sylver.Opening42Width
abbrev base := Rep [16,42]
def candidates : List Int := [70, 72, 78, 86, 92, 94, 98, 102, 104, 108, 110, 118, 120, 123, 124, 130, 131, 134, 136, 139, 146, 150, 152, 162, 166, 172, 178, 182, 188, 194, 198, 204, 214, 220, 230, 236, 246, 262, 278]
def chains : List (List Int) := [[70, 86, 102, 118, 134, 150, 166, 182, 198, 214, 230], [72, 104, 120, 136, 178, 262], [78, 94, 110, 152, 194, 278], [92, 108, 124, 172, 188, 220, 236], [98, 130, 146, 162, 204, 246], [123, 139], [131]]
def color (x : Int) : Int := (chains.findIdx (fun xs => xs.contains x) : Nat)
def wins (x : Int) := legal base x ∧ PPos (adjoin base x)
private def step (v : Int) : Bool :=
  (List.range 7).any fun j => decide (42*(j:Int)≤v ∧ (v-42*(j:Int))%16=0)

private theorem base_step {v : Int} (test : step v = true) : base v := by
  obtain ⟨j,_,good⟩ := List.any_eq_true.mp test
  have g : 42*(j:Int)≤v ∧ (v-42*(j:Int))%16=0 := of_decide_eq_true good
  have a := mulRep (coin (C:=[16,42]) (c:=42) (by decide)) j
  have b := mulRep (coin (C:=[16,42]) (c:=16) (by decide)) ((v-42*(j:Int))/16).toNat
  have e : (j:Int)*42 + (((v-42*(j:Int))/16).toNat:Int)*16 = v := by omega
  exact e ▸ addRep a b

set_option maxRecDepth 20000
set_option maxHeartbeats 10000000

private theorem checked : ∀ x∈candidates, ∀ y∈candidates, color x=color y →
    x<y → step (y-x)=true := by decide +kernel
private theorem colors : ∀ x∈candidates, color x∈([0,1,2,3,4,5,6]:List Int) := by decide +kernel
private theorem even_colors : ∀ x∈candidates, x%2=0 → color x∈([0,1,2,3,4]:List Int) := by decide +kernel

private theorem different {x y : Int} (hx : x∈candidates) (hy : y∈candidates)
    (lt : x<y) (a : wins x) (b : wins y) : color x ≠ color y := by
  intro eq
  have mem := base_step (checked x hx y hy eq lt)
  have absorb : adjoin base x y := ⟨1,y-x,mem,by omega⟩
  exact comparable_not_both (rep_rules (by intro c hc; simp at hc; omega)) a.1 lt absorb a.2 b.2

private theorem injective_colors (xs : List Int) (nd : xs.Nodup) (cover : xs⊆candidates)
    (win : ∀ x∈xs, wins x) : (xs.map color).Nodup := by
  apply List.pairwise_map.mpr
  apply List.Pairwise.imp_of_mem _ nd
  intro x y hx hy ne eq
  have ordered : x<y ∨ y<x := by omega
  rcases ordered with lt|gt
  · exact different (cover hx) (cover hy) lt (win x hx) (win y hy) eq
  · exact different (cover hy) (cover hx) gt (win y hy) (win x hx) eq.symm

theorem at_most_seven (xs : List Int) (nd : xs.Nodup) (cover : xs⊆candidates)
    (win : ∀ x∈xs, wins x) : xs.length≤7 := by
  have sub : xs.map color ⊆ ([0,1,2,3,4,5,6]:List Int) := by
    intro v hv
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hv
    exact colors x (cover hx)
  simpa using Fourth76.count_in (injective_colors xs nd cover win) sub

theorem at_most_five_even (xs : List Int) (nd : xs.Nodup) (cover : xs⊆candidates)
    (win : ∀ x∈xs, wins x) (even : ∀ x∈xs, x%2=0) : xs.length≤5 := by
  have sub : xs.map color ⊆ ([0,1,2,3,4]:List Int) := by
    intro v hv
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hv
    exact even_colors x (cover hx) (even x hx)
  simpa using Fourth76.count_in (injective_colors xs nd cover win) sub

end Sylver.Opening42Width
#print axioms Sylver.Opening42Width.at_most_seven
#print axioms Sylver.Opening42Width.at_most_five_even
