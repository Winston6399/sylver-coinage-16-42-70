import AtlasCertificate

namespace Sylver.AtlasCertificate
open FiniteStrategy

/-- Prove coverage with one comparison of ordered coordinate lists. -/
theorem complete_by_grid {evens odds : List Nat} {wins : List (Nat×Nat)}
    {cells : List Cell}
    (order : cells.map (fun c => (c.r,c.s))=evens.flatMap (fun r => odds.map (fun s => (r,s))))
    (values : cells.all (fun c => c.isP==wins.contains (c.r,c.s))=true) :
    complete evens odds wins cells=true := by
  apply List.all_eq_true.mpr; intro r hr
  apply List.all_eq_true.mpr; intro s hs
  have present : (r,s)∈cells.map (fun c => (c.r,c.s)) := by
    rw [order]
    exact List.mem_flatMap.mpr ⟨r,hr,List.mem_map.mpr ⟨s,hs,rfl⟩⟩
  obtain ⟨c,hc,eq⟩ := List.mem_map.mp present
  obtain ⟨rfl,rfl⟩ := Prod.mk.inj eq
  exact List.any_eq_true.mpr ⟨c,hc,by simpa using List.all_eq_true.mp values c hc⟩

/-- Validate each destination by its precise array index. -/
def indexedOK (a : Array Label) (g : Nat) (v : Cell×Nat) :=
  edge0 g v.1.r v.1.mid && edge0 v.1.mid v.1.s v.1.final &&
   (a[v.2]? == some (v.1.final,v.1.isP))

theorem checked_by_index {a : Array Label} {g : Nat} {rows : List (Cell×Nat)}
    (ok : rows.all (indexedOK a g)=true) :
    (rows.map Prod.fst).all (cellOK a g)=true := by
  apply List.all_eq_true.mpr; intro c hc
  obtain ⟨⟨c,i⟩,hv,rfl⟩ := List.mem_map.mp hc
  have eq := List.all_eq_true.mp ok (c,i) hv
  simp only [indexedOK,Bool.and_eq_true,beq_iff_eq] at eq
  simp only [cellOK,Bool.and_eq_true]
  exact ⟨eq.1,Array.contains_iff_mem.mpr (Array.mem_of_getElem? eq.2)⟩

end Sylver.AtlasCertificate
