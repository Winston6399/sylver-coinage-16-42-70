import OpeningFamily

namespace Sylver.OpeningFamily

def fixedList (m : Nat) : List Int :=
  ((List.range (2*m)).map (fun (j : Nat) => 4*(j:Int)+2)) ++
  ((List.range (m-(m+2)/3)).map (fun (j : Nat) => 4*((j:Int)+((m+2)/3:Nat))+1))

def offsetList (m : Nat) : List Int :=
  ((List.range (2*m)).map (fun (j : Nat) => 2+4*(j:Int))) ++
  ((List.range (2*m)).map (fun (j : Nat) => 1-4*(m:Int)+4*(j:Int)))

def tests (m : Nat) (q : Int) : List Int :=
  (fixedList m).map (4*·) ++ (offsetList m).map (fun u => q+2*u) ++
    (offsetList m).map (fun u => 2*(q+2*u))

theorem test_count (m : Nat) (q : Int) : (tests m q).length=11*m-(m+2)/3 := by
  simp only [tests,fixedList,offsetList,List.length_append,List.length_map,List.length_range]
  omega

private theorem fixed_mem {m : Nat} {d : Int} (h : fixed m d) : d∈fixedList m := by
  rcases h with ⟨lo,hi,r⟩|⟨lo,hi,r,cut⟩
  · apply List.mem_append.mpr ∘ Or.inl
    exact List.mem_map.mpr ⟨(d/4).toNat,List.mem_range.mpr (by omega),by omega⟩
  · apply List.mem_append.mpr ∘ Or.inr
    have eq : (((m+2)/3:Nat):Int)=((m:Int)+2)/3 := by omega
    exact List.mem_map.mpr ⟨(d/4-((m+2)/3:Nat)).toNat,List.mem_range.mpr (by omega),by omega⟩

private theorem offset_mem {m : Nat} {u : Int} (h : offsets m u) : u∈offsetList m := by
  rcases h with ⟨lo,hi,r⟩|⟨lo,hi,r⟩
  · apply List.mem_append.mpr ∘ Or.inl
    exact List.mem_map.mpr ⟨((u-2)/4).toNat,List.mem_range.mpr (by omega),by omega⟩
  · apply List.mem_append.mpr ∘ Or.inr
    exact List.mem_map.mpr ⟨((u-1+4*(m:Int))/4).toNat,List.mem_range.mpr (by omega),by omega⟩

theorem covers {m : Nat} {q x : Int} (h : menu m q x) : x∈tests m q := by
  rcases h with ⟨d,rfl,hd⟩|⟨u,hu,rfl|rfl⟩
  · exact List.mem_append.mpr (Or.inl (List.mem_append.mpr
      (Or.inl (List.mem_map.mpr ⟨d,fixed_mem hd,rfl⟩))))
  · exact List.mem_append.mpr (Or.inl (List.mem_append.mpr
      (Or.inr (List.mem_map.mpr ⟨u,offset_mem hu,rfl⟩))))
  · exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨u,offset_mem hu,rfl⟩))

theorem finite_test {m : Nat} {q : Int} (hm : 1≤(m:Int)) (hq : 8*(m:Int)-2<q) (odd : q%2=1)
    (checked : ∀ x∈tests m q, legal (TypeTwo.E (data m hm) q) x →
        NPos (adjoin (TypeTwo.E (data m hm) q) x)) :
    NPos (TypeTwo.T (data m hm) q) :=
  exclude hm hq odd (fun x h => checked x (covers h))

end Sylver.OpeningFamily
#print axioms Sylver.OpeningFamily.test_count
#print axioms Sylver.OpeningFamily.finite_test
