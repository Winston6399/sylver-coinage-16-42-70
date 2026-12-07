import SymmetricHalf

namespace Sylver.Reply38
abbrev half : List Int := [8,19,36]
abbrev board := Rep [16,38,72]
private abbrev mask : Nat := 38837408642859286299868926
def published : List Int := [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 17, 18, 20, 21, 22, 23, 24, 25, 26, 28, 29, 30, 31, 33, 34, 36, 37, 39, 40, 41, 42, 44, 45, 46, 47, 49, 50, 52, 53, 56, 58, 60, 61, 62, 66, 69, 74, 77, 82, 85, 90, 94, 98, 122, 132, 138, 170]
def targets : List (Int × Int) := [(84, 139), (154, 119), (106, 137), (116, 229), (100, 245), (68, 257), (78, 367)]
def moves : List Int := published ++ targets.map Prod.fst

theorem sizes : published.length=61 ∧ targets.length=7 ∧ moves.length=68 ∧ moves.Nodup := by decide +kernel

private theorem pos : ∀ x∈half, 0≤x := by intro x hx; simp [half] at hx; omega
private theorem model : Rep half = fun n => Model.member mask 85 n=true := by
  apply Model.exact_model (d:=8)
  · intro x hx; simp [half] at hx; omega
  · decide
  · decide +kernel

private theorem covers_even (d : Int) (lo : 1≤d) (hi : d≤85) (missing : ¬Rep half d) :
    2*d∈moves := by
  have fact : ∀ i : Fin 86, 1≤(i.val:Int) → Model.member mask 85 i.val=false → 2*(i.val:Int)∈moves :=
    by decide +kernel
  rw [model] at missing
  have k : (d.toNat:Int)=d := by omega
  have f:=fact ⟨d.toNat,by omega⟩
  simp only [k] at f
  exact f lo (by simpa using missing)

private theorem covers_odd (d : Int) (lo : 3≤d) (hi : d≤85) (odd : d%2=1) (missing : ¬Rep half d) :
    d∈moves := by
  have fact : ∀ i : Fin 86, 3≤(i.val:Int) → (i.val:Int)%2=1 → Model.member mask 85 i.val=false → (i.val:Int)∈moves :=
    by decide +kernel
  rw [model] at missing
  have k : (d.toNat:Int)=d := by omega
  have f:=fact ⟨d.toNat,by omega⟩
  simp only [k] at f
  exact f lo odd (by simpa using missing)

theorem from_moves (out : ∀ m∈moves, NPos (adjoin board m)) : PPos board := by
  have g : greatestGap (Rep half) 85 := by rw [model]; exact Model.gap_sound (by decide +kernel)
  have sy : symmetric (Rep half) 85 := by
    rw [model]; exact (Model.sym_sound (g:=mask) (L:=85) (F:=85) (by decide +kernel)).2 (by decide +kernel)
  exact SymmetricHalf.certify pos g sy (by decide)
    (fun d lo hi missing => out _ (covers_even d lo hi missing))
    (fun d lo hi odd missing => out _ (covers_odd d lo hi odd missing))

private theorem legal_target {p : Int × Int} (hp : p∈targets) : legal (adjoin board p.1) p.2 := by
  have par : p.1%2=0 ∧ 2≤p.2 ∧ p.2%2=1 := by
    simp only [targets,List.mem_cons,List.not_mem_nil,or_false] at hp
    rcases hp with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide
  refine ⟨par.2.1,?_⟩
  rw [←append_coin]
  intro h
  have even {n : Int} (hn : Rep ([16,38,72]++[p.1]) n) : n%2=0 := by
    induction hn with
    | zero => decide
    | @step z c _ hc ih => simp at hc; omega
  have := even h
  omega

theorem from_seven (prior : ∀ m∈published, NPos (adjoin board m))
    (checked : ∀ p∈targets, PPos (adjoin (adjoin board p.1) p.2)) : PPos board := by
  apply from_moves
  intro m hm
  rcases List.mem_append.mp hm with old|remaining
  · exact prior m old
  · obtain ⟨p,hp,rfl⟩:=List.mem_map.mp remaining
    exact .mk p.2 (legal_target hp) (checked p hp)

theorem answer38 (p : PPos board) : NPos (Rep [16,38]) := by
  apply NPos.mk 72 _ ((append_coin [16,38] 72) ▸ p)
  refine ⟨by decide,?_⟩
  change ¬Rep ([16]++[38]) 72
  rw [append_coin]
  rintro ⟨k,z,hz,e⟩
  have nz:=(rep_rules (C:=[16]) (by intro c hc; simp at hc; omega)).nonneg hz
  have mod16 {v : Int} (hv : Rep [16] v) : v%16=0 := by
    induction hv with
    | zero => decide
    | @step t c _ hc ih => simp at hc; omega
  have:=mod16 hz
  omega

theorem reverse_pair {S : Int → Prop} (r : MonoidRules S) (p : PPos S)
    {q m : Int} (lq : legal S q) (lm : legal (adjoin S q) m)
    (win : PPos (adjoin (adjoin S q) m)) :
    legal S m ∧ legal (adjoin S m) q ∧ PPos (adjoin (adjoin S m) q) := by
  have baseM : legal S m := ⟨lm.1, fun h => lm.2 (old_mem q h)⟩
  rw [shift_comm] at win
  refine ⟨baseM, ⟨lq.1, ?_⟩, win⟩
  intro h
  rw [absorbed (adjoin_rules r (by have := lm.1; omega)) h] at win
  obtain ⟨opts⟩ := p
  exact incompatibleP win (opts m baseM)

/-- Given the numerical upper bound on the finite atlas, all winning
    replies to every larger odd move lie among the signed doubled gaps. -/
theorem large_odd_window (p : PPos board)
    (atlas : ∀ m ∈ moves, ∀ q, legal (adjoin board m) q →
      PPos (adjoin (adjoin board m) q) → q ≤ 367)
    {q m : Int} (large : 367 < q) (odd : q%2=1) (lq : legal board q)
    (lm : legal (adjoin board q) m) (win : PPos (adjoin (adjoin board q) m)) :
    ∃ d : Int, 1 ≤ d ∧ d ≤ 85 ∧ ¬Rep half d ∧ (m=q+2*d ∨ q=m+2*d) := by
  have r : MonoidRules board := rep_rules (by intro c hc; simp at hc; omega)
  obtain ⟨mb, rev, wp⟩ := reverse_pair r p lq lm win
  have absent : m ∉ moves := fun hm => (by have := atlas m hm q rev wp; omega)
  have g : greatestGap (Rep half) 85 := by rw [model]; exact Model.gap_sound (by decide +kernel)
  have lift {d : Int} (h : Rep half d) : board (2*d) :=
    (SymmetricHalf.doubled half (2*d)).2 ⟨d,h,rfl⟩
  have bound {d : Int} (h : ¬Rep half d) : d≤85 := by
    apply Classical.byContradiction; intro no; exact h (g.2 d (by omega))
  have mo : m%2=1 := by
    apply Classical.byContradiction
    intro no
    have eq : m=2*(m/2) := by omega
    have missing : ¬Rep half (m/2) := fun h => mb.2 (by simpa only [←eq] using lift h)
    apply absent
    simpa only [←eq] using covers_even (m/2) (by have := mb.1; omega) (bound missing) missing
  by_cases order : q≤m
  · let d := (m-q)/2
    have eq : m=q+2*d := by dsimp [d]; omega
    have missing : ¬Rep half d := fun h => lm.2 ⟨1,2*d,lift h,by omega⟩
    have nz : d≠0 := fun h => missing (by rw [h]; exact Rep.zero)
    exact ⟨d,by dsimp [d] at *; omega,bound missing,missing,Or.inl eq⟩
  · let d := (q-m)/2
    have eq : q=m+2*d := by dsimp [d]; omega
    have missing : ¬Rep half d := fun h => rev.2 ⟨1,2*d,lift h,by omega⟩
    exact ⟨d,by dsimp [d]; omega,bound missing,missing,Or.inr eq⟩

end Sylver.Reply38
#print axioms Sylver.Reply38.from_seven
#print axioms Sylver.Reply38.answer38
#print axioms Sylver.Reply38.large_odd_window
