import Enders

namespace Sylver.Parity

/-- Split the coefficient of a move into even and odd cases. -/
theorem paired_adjoin (S : Int → Prop) (z n : Int) :
    adjoin S z n ↔ adjoin S (z+z) n ∨ adjoin S (z+z) (n-z) := by
  constructor
  · rintro ⟨k,a,ha,h⟩
    let q := k/2
    have casesK : k=q+q ∨ k=q+q+1 := by dsimp [q]; omega
    rcases casesK with e|e
    · left; refine ⟨q,a,ha,?_⟩
      rw [e] at h
      simpa only [Int.natCast_add,Int.add_mul,Int.mul_add] using h
    · right; refine ⟨q,a,ha,?_⟩
      rw [e] at h
      simp only [Int.natCast_add,Int.natCast_one,Int.add_mul,Int.one_mul,Int.mul_add] at h ⊢
      omega
  · rintro (⟨q,a,ha,h⟩|⟨q,a,ha,h⟩)
    · refine ⟨q+q,a,ha,?_⟩
      simpa only [Int.natCast_add,Int.add_mul,Int.mul_add] using h
    · refine ⟨q+q+1,a,ha,?_⟩
      simp only [Int.natCast_add,Int.natCast_one,Int.add_mul,Int.one_mul,Int.mul_add] at h ⊢
      omega

def rows (H I : Int → Prop) (t n : Int) : Prop :=
  (∃ a, H a ∧ n=a+a) ∨ (∃ a, I a ∧ n=t+a+a)

theorem even_shift (H I : Int → Prop) (t z n : Int) :
    adjoin (rows H I t) (z+z) n ↔ rows (adjoin H z) (adjoin I z) t n := by
  constructor
  · rintro ⟨k,_,(⟨a,ha,rfl⟩|⟨a,ha,rfl⟩),rfl⟩
    · left; exact ⟨_,⟨k,a,ha,rfl⟩,by simp only [Int.mul_add]; omega⟩
    · right; exact ⟨_,⟨k,a,ha,rfl⟩,by simp only [Int.mul_add]; omega⟩
  · rintro (⟨_,⟨k,a,ha,rfl⟩,rfl⟩|⟨_,⟨k,a,ha,rfl⟩,rfl⟩)
    · exact ⟨k,_,Or.inl ⟨a,ha,rfl⟩,by simp only [Int.mul_add]; omega⟩
    · exact ⟨k,_,Or.inr ⟨a,ha,rfl⟩,by simp only [Int.mul_add]; omega⟩

/-- The two unions used by the independent parity verifier, in the
original unbounded move semantics, before normalizing the new anchor. -/
theorem odd_shift (H I : Int → Prop) (t z n : Int) :
    adjoin (rows H I t) z n ↔ rows (adjoin H z) (adjoin I z) t n ∨
      rows (adjoin H z) (adjoin I z) t (n-z) := by
  rw [paired_adjoin,even_shift,even_shift]

private theorem read_even (H I : Int → Prop) (u x : Int) :
    rows H I (2*u+1) (2*x) ↔ H x := by
  constructor
  · rintro (⟨a,ha,e⟩|⟨a,ha,e⟩)
    · have : a=x := by omega
      simpa [this] using ha
    · omega
  · intro h; exact Or.inl ⟨x,h,by omega⟩

private theorem read_odd (H I : Int → Prop) (u x : Int) :
    rows H I (2*u+1) (2*u+1+2*x) ↔ I x := by
  constructor
  · rintro (⟨a,ha,e⟩|⟨a,ha,e⟩)
    · omega
    · have : a=x := by omega
      simpa [this] using ha
  · intro h; exact Or.inr ⟨x,h,by omega⟩

/-- The new even half, exactly as a union of the two translated components. -/
theorem even_after_odd (H I : Int → Prop) (u v x : Int) :
    adjoin (rows H I (2*u+1)) (2*v+1) (2*x) ↔
    adjoin H (2*v+1) x ∨ adjoin I (2*v+1) (x-u-v-1) := by
  rw [odd_shift,read_even,show 2*x-(2*v+1)=2*u+1+2*(x-u-v-1) by omega,read_odd]

/-- Taking b = min u v gives the normalized odd ideal after the move. -/
theorem odd_after_odd (H I : Int → Prop) (u v b x : Int) :
    adjoin (rows H I (2*u+1)) (2*v+1) (2*b+1+2*x) ↔
    adjoin I (2*v+1) (b+x-u) ∨ adjoin H (2*v+1) (b+x-v) := by
  rw [odd_shift,show 2*b+1+2*x-(2*v+1)=2*(b+x-v) by omega,read_even,
    show 2*b+1+2*x=2*u+1+2*(b+x-u) by omega,read_odd]

end Sylver.Parity
