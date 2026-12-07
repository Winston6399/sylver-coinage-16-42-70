import Std.Tactic

namespace Sylver.G4Counting

abbrev SetN := Nat → Prop
def rows (E B : SetN) (k n : Nat) :=
  (∃ x, E x ∧ n=2*x) ∨ (∃ x, B x ∧ n=2*k+1+2*x)
def shift (s : Nat) (X Y Z : SetN) := ∀ x y, X x → Y y → Z (s+x+y)
abbrev closed (X Y Z : SetN) := shift 0 X Y Z

private theorem even (E B : SetN) (k x : Nat) : rows E B k (2*x) ↔ E x := by
  constructor
  · rintro (⟨z,h,e⟩|⟨z,h,e⟩)
    · rwa [show x=z by omega]
    · omega
  · intro h; exact Or.inl ⟨x,h,rfl⟩

private theorem odd (E B : SetN) (k x : Nat) : rows E B k (2*k+1+2*x) ↔ B x := by
  constructor
  · rintro (⟨z,h,e⟩|⟨z,h,e⟩)
    · omega
    · rwa [show x=z by omega]
  · intro h; exact Or.inr ⟨x,h,rfl⟩

theorem row_sums (E B A C : SetN) (b d : Nat) :
    closed (rows A C d) (rows E B (b+d)) (rows A C d) ↔
    closed A E A ∧ closed C E C ∧ shift b A B C ∧ shift (b+2*d+1) C B A := by
  constructor
  · intro h
    refine ⟨?_,?_,?_,?_⟩ <;> intro x y hx hy
    · apply (even A C d _).1
      have z:=h _ _ ((even A C d x).2 hx) ((even E B (b+d) y).2 hy)
      exact (show 0+2*x+2*y=2*(0+x+y) by omega) ▸ z
    · apply (odd A C d _).1
      have z:=h _ _ ((odd A C d x).2 hx) ((even E B (b+d) y).2 hy)
      exact (show 0+(2*d+1+2*x)+2*y=2*d+1+2*(0+x+y) by omega) ▸ z
    · apply (odd A C d _).1
      have z:=h _ _ ((even A C d x).2 hx) ((odd E B (b+d) y).2 hy)
      exact (show 0+2*x+(2*(b+d)+1+2*y)=2*d+1+2*(b+x+y) by omega) ▸ z
    · apply (even A C d _).1
      have z:=h _ _ ((odd A C d x).2 hx) ((odd E B (b+d) y).2 hy)
      exact (show 0+(2*d+1+2*x)+(2*(b+d)+1+2*y)=2*(b+2*d+1+x+y) by omega) ▸ z
  · rintro ⟨ae,ce,ab,cb⟩ _ _ (⟨x,hx,rfl⟩|⟨x,hx,rfl⟩) (⟨y,hy,rfl⟩|⟨y,hy,rfl⟩)
    · exact Or.inl ⟨_,ae x y hx hy,by omega⟩
    · exact Or.inr ⟨_,ab x y hx hy,by omega⟩
    · exact Or.inr ⟨_,ce x y hx hy,by omega⟩
    · exact Or.inl ⟨_,cb x y hx hy,by omega⟩

theorem four_tests (E B A C : SetN) (a b d : Nat)
    (ee : closed E E E) (be : closed B E B) (ae : closed A E A) (ce : closed C E C) :
    let H := rows E B (b+d)
    let J := rows A C d
    H (2*(a+b+d)+1) ∧ closed H H H ∧ closed J H J ↔
    B a ∧ shift (2*b+2*d+1) B B E ∧ shift b A B C ∧ shift (b+2*d+1) C B A := by
  dsimp only
  have eb : closed E B B := by intro x y hx hy; simpa [Nat.add_comm] using be y x hy hx
  have mem := odd E B (b+d) a
  rw [show 2*(a+b+d)+1=2*(b+d)+1+2*a by omega,mem,row_sums E B A C b d]
  have h := row_sums E B E B 0 (b+d)
  simp only [Nat.zero_add] at h
  rw [h,show 2*(b+d)+1=2*b+2*d+1 by omega]
  simp [ee,be,eb,ae,ce]

private theorem shift_clip (X Y Z : SetN) {c s t : Nat}
    (tail : ∀ i, c≤i → Z i) (eq : min c s=min c t) :
    shift s X Y Z ↔ shift t X Y Z := by
  by_cases h : s=t
  · rw [h]
  · have both : c≤s ∧ c≤t := by omega
    constructor <;> intro _ x y _ _ <;> apply tail <;> omega

def tests (E B A C : SetN) (a b d : Nat) :=
  B a ∧ shift (2*b+2*d+1) B B E ∧ shift b A B C ∧ shift (b+2*d+1) C B A

/-- The finite box partition is uniform in the size of the odd generator. -/
theorem tests_clip (E B A C : SetN) (k a b d : Nat)
    (et : ∀ i, k≤i → E i) (bt : ∀ i, k≤i → B i)
    (at' : ∀ i, k≤i → A i) (ct : ∀ i, k≤i → C i) :
    tests E B A C a b d ↔ tests E B A C (min k a) (min k b) (min k d) := by
  have ma : B a ↔ B (min k a) := by
    by_cases h : a≤k
    · rw [Nat.min_eq_right h]
    · rw [Nat.min_eq_left (by omega : k≤a)]
      exact ⟨fun _ => bt _ (by omega),fun _ => bt _ (by omega)⟩
  unfold tests
  rw [ma,shift_clip B B E et (show min k (2*b+2*d+1)=min k (2*(min k b)+2*(min k d)+1) by omega),
      shift_clip A B C ct (show min k b=min k (min k b) by omega),
      shift_clip C B A at' (show min k (b+2*d+1)=min k (min k b+2*(min k d)+1) by omega)]

end Sylver.G4Counting
