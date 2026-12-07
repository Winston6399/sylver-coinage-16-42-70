import Window76
namespace Sylver.Window76.Chains
open Fourth76

abbrev Code := Int × Int
def value (q : Int) (c : Code) := c.1*q+c.2
def shifts (d : Int) : List Code := [(1,-2*d),(1,2*d),(2,-4*d),(2,4*d)]
def codes : List Code := fixed.map (fun n => (0,n)) ++ gaps.flatMap shifts

theorem covers (q : Int) : codes.map (value q) = menu q := by
  simp [codes,menu,List.map_flatMap,List.map_map,Function.comp_def,shifts,value,
    Int.mul_add, Int.sub_eq_add_neg]
  apply congrArg (fun (f : Int → List Int) => gaps.flatMap f)
  funext d
  dsimp
  simp only [List.cons.injEq]
  exact ⟨by omega, trivial, by omega, by omega, trivial⟩

def chains : List (List Code) := [
  [52,68,84,100].map (fun n => (0,n)),
  [-50,-34,-18,-2,14,30].map (fun n => (1,n)),
  [-42,-26,-10,6,22].map (fun n => (1,n)),
  [-30,-14,2,18,34,50].map (fun n => (1,n)),
  [-22,-6,10,26,42].map (fun n => (1,n)),
  [-12,4].map (fun n => (1,n)), [-4,12].map (fun n => (1,n)),
  [-100,-84,-68,-52,-36,-20,-4,12,28,44,60].map (fun n => (2,n)),
  [-60,-44,-28,-12,4,20,36,52,68,84].map (fun n => (2,n)),
  [-24,-8,8,24,100].map (fun n => (2,n))]

def color (c : Code) : Int := (chains.findIdx (fun xs => xs.contains c) : Nat)
def colors : List Int := [0,1,2,3,4,5,6,7,8,9]
private theorem colored : ∀ c ∈ codes, color c ∈ colors := by decide +kernel

private def step (x : Int) : Bool :=
  decide (0<x ∧ (x%16=0 ∨ (76≤x ∧ (x-76)%16=0)))

set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
private theorem differences : ∀ c ∈ codes, ∀ d ∈ codes,
    color c = color d → c.1=d.1 ∧ (c=d ∨ step (d.2-c.2) ∨ step (c.2-d.2)) := by
  decide +kernel

private theorem inBase {x : Int} (h : step x) : 0<x ∧ base x := by
  have facts : 0<x ∧ (x%16=0 ∨ (76≤x ∧ (x-76)%16=0)) := of_decide_eq_true h
  refine ⟨facts.1,?_⟩
  have ray (b : Int) (hb : base b) (le : b≤x) (mod : (x-b)%16=0) : base x := by
    have hh:=addRep hb (mulRep (coin (C:=[16,40,76]) (c:=16) (by decide)) ((x-b)/16).toNat)
    rwa [show b+(((x-b)/16).toNat:Int)*16=x by omega] at hh
  rcases facts.2 with a|⟨b,c⟩
  · exact ray 0 .zero (by omega) (by simpa using a)
  · exact ray 76 (coin (by decide)) b c

def wins (q x : Int) := legal (row q) x ∧ PPos (adjoin (row q) x)

def antichain (q : Int) (xs : List Int) := ∀ x ∈ xs, ∀ y ∈ xs,
  x<y → ¬adjoin (row q) x y

private theorem absorbed {q x y : Int} (h : step (y-x)) : x<y ∧ adjoin (row q) x y := by
  obtain ⟨lt,mem⟩:=inBase h
  exact ⟨by omega,1,y-x,old_mem _ mem,by omega⟩

theorem antichain_at_most_ten (q : Int) (xs : List Int) (nd : xs.Nodup)
    (covered : xs ⊆ menu q) (anti : antichain q xs) : xs.length≤10 := by
  classical
  have ex : ∀ x ∈ xs, ∃ c ∈ codes, value q c=x := by
    intro x hx
    exact List.mem_map.mp ((covers q) ▸ covered hx)
  let code (x : Int) := if h : x∈xs then (ex x h).choose else (0,0)
  have spec (x : Int) (h : x∈xs) : code x ∈ codes ∧ value q (code x)=x := by
    simpa [code,h] using (ex x h).choose_spec
  let f := fun x => color (code x)
  have inj : (xs.map f).Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ nd
    intro x y hx hy ne eq
    obtain ⟨cx,vx⟩:=spec x hx
    obtain ⟨cy,vy⟩:=spec y hy
    obtain ⟨grade,test⟩:=differences _ cx _ cy eq
    have delta : y-x=(code y).2-(code x).2 := by
      unfold value at vx vy
      rw [grade] at vx
      omega
    rcases test with same|s|s
    · rw [same] at vx; exact ne (vx.symm.trans vy)
    · obtain ⟨lt,mem⟩:=absorbed (q:=q) (x:=x) (y:=y) (delta.symm ▸ s)
      exact anti x hx y hy lt mem
    · have ds : step (x-y) := by rwa [show x-y=(code x).2-(code y).2 by omega]
      obtain ⟨lt,mem⟩:=absorbed (q:=q) ds
      exact anti y hy x hx lt mem
  have sub : xs.map f ⊆ colors := by
    intro a ha
    obtain ⟨x,hx,rfl⟩:=List.mem_map.mp ha
    exact colored _ (spec x hx).1
  simpa [colors] using count_in inj sub

theorem at_most_ten (q : Int) (pos : 0≤q) (xs : List Int) (nd : xs.Nodup)
    (covered : xs ⊆ menu q) (won : ∀ x ∈ xs, wins q x) : xs.length≤10 := by
  apply antichain_at_most_ten q xs nd covered
  intro x hx y hy lt mem
  have rules : MonoidRules (row q) :=
    adjoin_rules (rep_rules (by intro c hc; simp at hc; omega)) (by omega)
  exact comparable_not_both rules (won x hx).1 lt mem (won x hx).2 (won y hy).2

end Sylver.Window76.Chains
#print axioms Sylver.Window76.Chains.at_most_ten
