import Fourth76
namespace Sylver.Fourth76

private theorem ray16 {a c : Int} (hc : base c) (le : c≤a) (same : (a-c)%16=0) :
    base a := by
  have h:=addRep hc (mulRep (coin (C:=[16,40,76]) (c:=16) (by decide)) ((a-c)/16).toNat)
  rwa [show c+(((a-c)/16).toNat:Int)*16=a by omega] at h

def six : List Int := [8,24,12,28,44,60]
def residues : List Int := [2,4,6,10,14]

theorem among_five (odds : ∀ a, a%2=1 → ¬win a)
    (excluded : ∀ a ∈ six, ¬win a) {a : Int} (w : win a) : a%16 ∈ residues := by
  have hpos:=w.1.1
  have outside:=w.1.2
  have odd:=odds a
  have exc : a∉six := fun h => excluded a h w
  simp [six] at exc
  have h0 : a%16≠0 := fun h => outside (ray16 (c:=0) .zero (by omega) (by omega))
  have h8 : a%16≠8 := fun h => outside (ray16 (c:=40) (coin (by decide)) (by omega) (by omega))
  have h12 : a%16≠12 := fun h => outside (ray16 (c:=76) (coin (by decide)) (by omega) (by omega))
  simp [residues]
  by_cases p : a%2=1
  · exact False.elim (odd p w)
  · omega

theorem count_in {xs ys : List Int} (nd : xs.Nodup) (inc : xs ⊆ ys) :
    xs.length≤ys.length := by
  induction xs generalizing ys with
  | nil => simp
  | cons a xs ih =>
    obtain ⟨notMem,tail⟩:=List.nodup_cons.mp nd
    have ha : a∈ys := inc (List.mem_cons_self ..)
    have sub : xs ⊆ ys.erase a := by
      intro b hb
      have ne : b≠a := by intro he; subst b; exact notMem hb
      exact (List.mem_erase_of_ne ne).mpr (inc (List.mem_cons_of_mem a hb))
    have h:=ih tail sub
    rw [List.length_erase_of_mem ha] at h
    have pos:=List.length_pos_of_mem ha
    simp only [List.length_cons]
    omega

theorem at_most_five (odds : ∀ a, a%2=1 → ¬win a)
    (excluded : ∀ a ∈ six, ¬win a) (xs : List Int)
    (nd : xs.Nodup) (hw : ∀ a ∈ xs, win a) : xs.length≤5 := by
  let f:=fun (x : Int) => x%16
  have inj : (xs.map f).Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ nd
    intro a b ha hb ne
    by_cases lt : a<b
    · exact distinct_residues (hw a ha) (hw b hb) lt
    · exact Ne.symm (distinct_residues (hw b hb) (hw a ha) (by omega))
  have sub : xs.map f ⊆ residues := by
    intro r hr
    obtain ⟨a,ha,rfl⟩:=List.mem_map.mp hr
    exact among_five odds excluded (hw a ha)
  simpa [residues] using count_in inj sub

end Sylver.Fourth76
#print axioms Sylver.Fourth76.at_most_five
