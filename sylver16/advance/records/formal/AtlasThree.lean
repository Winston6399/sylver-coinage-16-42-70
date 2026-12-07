import AtlasCertificate
namespace Sylver.ThreeAtlas
open FiniteStrategy AtlasCertificate
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def base : Nat := 613576118
def evens : List Nat := [0,2,4,8,10,14,20,26]
def odds : List Nat := [0,5,7,11,13,17,23,29]
def wins : List (Nat×Nat) := [(2,0),(2,5),(2,7),(2,11),(2,13),(2,17),(2,23),(2,29)]
private def a0 : Array Label := #[]
private theorem h0 : sound a0 := emptySound
private def b0 : List Row := [
⟨2,true,[]⟩,
⟨613576118,false,[(2,0)]⟩,
⟨150,false,[(2,0)]⟩,
⟨2358,false,[(2,0)]⟩,
⟨9654,false,[(2,0)]⟩,
⟨9588150,false,[(2,0)]⟩,
⟨28086,false,[(2,0)]⟩,
⟨1207734,false,[(2,0)]⟩,
⟨76705206,false,[(2,0)]⟩,
⟨38,false,[(2,0)]⟩,
⟨6,false,[(2,0)]⟩,
⟨9398,false,[(2,0)]⟩,
⟨54,false,[(2,0)]⟩,
⟨1206,false,[(2,0)]⟩,
⟨149942,false,[(2,0)]⟩,
⟨438,false,[(2,0)]⟩,
⟨18870,false,[(2,0)]⟩,
⟨11702,false,[(2,0)]⟩,
⟨3510,false,[(2,0)]⟩,
⟨159158,false,[(2,0)]⟩,
⟨150966,false,[(2,0)]⟩,
⟨9596342,false,[(2,0)]⟩]
private def a1 := labels a0 b0
private theorem h1 : sound a1 := labels_sound h0 (by decide +kernel)
private def cells : List Cell := [
⟨0,0,613576118,613576118,false⟩,
⟨0,5,613576118,150,false⟩,
⟨0,7,613576118,2358,false⟩,
⟨0,11,613576118,9654,false⟩,
⟨0,13,613576118,9588150,false⟩,
⟨0,17,613576118,28086,false⟩,
⟨0,23,613576118,1207734,false⟩,
⟨0,29,613576118,76705206,false⟩,
⟨2,0,2,2,true⟩,
⟨2,5,2,2,true⟩,
⟨2,7,2,2,true⟩,
⟨2,11,2,2,true⟩,
⟨2,13,2,2,true⟩,
⟨2,17,2,2,true⟩,
⟨2,23,2,2,true⟩,
⟨2,29,2,2,true⟩,
⟨4,0,38,38,false⟩,
⟨4,5,38,6,false⟩,
⟨4,7,38,38,false⟩,
⟨4,11,38,38,false⟩,
⟨4,13,38,38,false⟩,
⟨4,17,38,38,false⟩,
⟨4,23,38,38,false⟩,
⟨4,29,38,38,false⟩,
⟨8,0,9398,9398,false⟩,
⟨8,5,9398,150,false⟩,
⟨8,7,9398,54,false⟩,
⟨8,11,9398,9398,false⟩,
⟨8,13,9398,1206,false⟩,
⟨8,17,9398,9398,false⟩,
⟨8,23,9398,9398,false⟩,
⟨8,29,9398,9398,false⟩,
⟨10,0,149942,149942,false⟩,
⟨10,5,149942,150,false⟩,
⟨10,7,149942,2358,false⟩,
⟨10,11,149942,438,false⟩,
⟨10,13,149942,149942,false⟩,
⟨10,17,149942,18870,false⟩,
⟨10,23,149942,149942,false⟩,
⟨10,29,149942,149942,false⟩,
⟨14,0,11702,11702,false⟩,
⟨14,5,11702,150,false⟩,
⟨14,7,11702,2358,false⟩,
⟨14,11,11702,9654,false⟩,
⟨14,13,11702,3510,false⟩,
⟨14,17,11702,11702,false⟩,
⟨14,23,11702,11702,false⟩,
⟨14,29,11702,11702,false⟩,
⟨20,0,159158,159158,false⟩,
⟨20,5,159158,150,false⟩,
⟨20,7,159158,2358,false⟩,
⟨20,11,159158,9654,false⟩,
⟨20,13,159158,150966,false⟩,
⟨20,17,159158,28086,false⟩,
⟨20,23,159158,159158,false⟩,
⟨20,29,159158,159158,false⟩,
⟨26,0,9596342,9596342,false⟩,
⟨26,5,9596342,150,false⟩,
⟨26,7,9596342,2358,false⟩,
⟨26,11,9596342,9654,false⟩,
⟨26,13,9596342,9588150,false⟩,
⟨26,17,9596342,28086,false⟩,
⟨26,23,9596342,1207734,false⟩,
⟨26,29,9596342,9596342,false⟩]
private theorem root : adjoin (Rep [16]) 3 = state base := by
  rw [←append_coin]
  exact root_model (L:=29) (d:=3) (by intro c h; simp at h; omega)
    (by decide) (by decide +kernel) (by decide +kernel)

/-- The P destinations of a legal fourth move 3, for arbitrary even r and odd s. -/
theorem all_three (r s : Nat) (er : r%2=0) (os : s%2=1) (ss : 3≤s) :
    PPos (adjoin (adjoin (adjoin (Rep [16]) r) s) 3) ↔
      (coord base r,coord base s)∈wins := by
  have rules : MonoidRules (Rep [16]) := rep_rules (by intro c hc; simp at hc; omega)
  rw [FourthAtlas.reduced_board rules (Int.natCast_nonneg r) (by decide),root,
    coord_index base r,coord_index base s]
  apply lookup_iff (evens:=evens) (odds:=odds) (cells:=cells)
  · exact coord_mem (b:=30) (allow:=fun x => decide (x%2=0)) (by decide +kernel)
      (by decide) (by simp [er]) (by decide +kernel)
  · exact coord_mem (b:=30) (allow:=fun x => decide (3≤x ∧ x%2=1)) (by decide +kernel)
      (by decide) (by simp [ss,os]) (by decide +kernel)
  · decide +kernel
  · exact (by decide +kernel : cells.all (cellOK a1 base)=true)
  · exact h1
end Sylver.ThreeAtlas
