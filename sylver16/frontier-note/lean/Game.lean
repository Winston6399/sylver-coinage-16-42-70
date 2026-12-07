import Enders
namespace Sylver

mutual
  inductive PPos : (Int → Prop) → Prop
    | mk {S} (options : ∀ m, legal S m → NPos (adjoin S m)) : PPos S
  inductive NPos : (Int → Prop) → Prop
    | mk {S} (m : Int) (move : legal S m) (child : PPos (adjoin S m)) : NPos S
end

theorem incompatibleP {S} (p : PPos S) : NPos S → False := by
  apply PPos.rec (motive_1 := fun S _ => NPos S → False)
    (motive_2 := fun S _ => PPos S → False) (t := p)
  · intro S opts ih h
    obtain ⟨m,hm,child⟩ := h
    exact ih m hm child
  · intro S m hm child ih h
    obtain ⟨opts⟩ := h
    exact ih (opts m hm)

theorem old_mem {S : Int → Prop} (m : Int) {n : Int} (h : S n) : adjoin S m n :=
  ⟨0,n,h,by simp⟩

theorem shift_comm (S : Int → Prop) (x y : Int) :
    adjoin (adjoin S x) y = adjoin (adjoin S y) x := by
  funext n
  apply propext
  constructor <;> rintro ⟨a,_,⟨b,z,hz,rfl⟩,rfl⟩ <;>
    exact ⟨b,_,⟨a,z,hz,rfl⟩,by omega⟩

theorem adjoin_rules {S : Int → Prop} (r : MonoidRules S) {m : Int} (hm : 0≤m) :
    MonoidRules (adjoin S m) where
  zero := old_mem m r.zero
  nonneg := by
    rintro _ ⟨k,z,hz,rfl⟩
    have := r.nonneg hz
    have := Int.mul_nonneg (Int.natCast_nonneg k) hm
    omega
  add := by
    rintro _ _ ⟨i,z,hz,rfl⟩ ⟨j,w,hw,rfl⟩
    exact ⟨i+j,z+w,r.add hz hw,by simp [Int.add_mul]; omega⟩

theorem absorbed {S : Int → Prop} (r : MonoidRules S) {m : Int} (hm : S m) :
    adjoin S m = S := by
  funext n; apply propext
  constructor
  · rintro ⟨k,z,hz,rfl⟩
    apply r.add hz
    induction k with
    | zero => simpa using r.zero
    | succ k ih => simpa [Int.add_mul] using r.add ih hm
  · exact old_mem m

theorem no_P_at_ender {S : Int → Prop} {F : Int} (r : MonoidRules S)
    (g : greatestGap S F) (big : 2≤F) (e : ender S F) : ¬ PPos S := by
  rintro ⟨options⟩
  obtain ⟨m,hm,p⟩ := options F ⟨big,g.1⟩
  have old : legal S m := ⟨hm.1,fun h => hm.2 (old_mem F h)⟩
  have ne : m≠F := by
    rintro rfl
    exact hm.2 ⟨1,0,r.zero,by simp⟩
  have lt : m<F := by
    apply Classical.byContradiction; intro h
    exact old.2 (g.2 _ (by omega))
  rw [shift_comm,absorbed (adjoin_rules r (by have := old.1; omega)) (e m old lt)] at p
  exact incompatibleP p (options m old)

theorem comparable_not_both {S : Int → Prop} (r : MonoidRules S) {x y : Int}
    (xlegal : legal S x) (xy : x<y) (absorbs : adjoin S x y) :
    PPos (adjoin S x) → ¬ PPos (adjoin S y) := by
  intro px py
  have lx : legal (adjoin S y) x := by
    refine ⟨xlegal.1,?_⟩
    rintro ⟨k,z,hz,h⟩
    cases k with
    | zero => simp at h; exact xlegal.2 (h ▸ hz)
    | succ k =>
      have := r.nonneg hz
      have := Int.mul_nonneg (Int.natCast_nonneg k) (show 0≤y by have := xlegal.1; omega)
      simp [Int.add_mul] at h
      omega
  obtain ⟨opts⟩ := py
  have ny := opts x lx
  rw [shift_comm,absorbed (adjoin_rules r (by have := xlegal.1; omega)) absorbs] at ny
  exact incompatibleP px ny
end Sylver
