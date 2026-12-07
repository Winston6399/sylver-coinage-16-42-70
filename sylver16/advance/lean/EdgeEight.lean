import EdgeTen
namespace Sylver.EdgeTen

def eight (q : Int) := [q-6,q+2,q+4,q+12,2*(q-6),2*(q+2),2*(q+4),2*(q+12)]

def known (m t : Int) := legal (adjoin G m) t ∧ PPos (adjoin (adjoin G m) t)

private theorem keep {S : Int → Prop} (rules : MonoidRules S) {t x : Int}
    (ht : legal S t) (lt : t<x) : legal (adjoin S x) t := by
  refine ⟨ht.1,?_⟩
  rintro ⟨k,z,hz,e⟩
  have nz:=rules.nonneg hz
  cases k with
  | zero => simp at e; exact ht.2 (e ▸ hz)
  | succ k =>
    have non:=Int.mul_nonneg (Int.natCast_nonneg k) (show 0≤x by have:=ht.1; omega)
    simp [Int.natCast_succ,Int.add_mul] at e
    omega

private theorem use_prior {q m t : Int} (qm : 17≤q) (mpos : 0≤m)
    (kt : known m t) (lt : t<2*q)
    (a : adjoin (adjoin G m) t (2*q)) (b : adjoin (adjoin G m) t (2*q+12)) :
    NPos (adjoin (E q) m) := by
  let U := adjoin G m
  have ru : MonoidRules U := adjoin_rules (rep_rules (by intro c hc; simp at hc; omega)) mpos
  have rt := adjoin_rules ru (m:=t) (by have:=kt.1.1; omega)
  have perm : adjoin (E q) m = adjoin (adjoin U (2*q)) (2*q+12) := by
    unfold E T U
    rw [shift_comm (adjoin G (2*q)) (2*q+12) m,shift_comm G (2*q) m]
  rw [perm]
  refine .mk t (keep (adjoin_rules ru (by omega)) (keep ru kt.1 lt) (by omega)) ?_
  rw [shift_comm (adjoin U (2*q)) (2*q+12) t,shift_comm U (2*q) t,
      absorbed rt a,absorbed rt b]
  exact kt.2

private theorem h26 (s : Int) (ok : s=17 ∨ 20≤s) :
    adjoin (adjoin G 8) 26 (2*s) := by
  rw [←append_coin,←append_coin]
  change Rep ([8,10,14,4,13].map (2*·)) (2*s)
  apply (SymmetricHalf.doubled _ _).2
  refine ⟨s,?_,rfl⟩
  rw [Model.exact_model (g:=559854) (L:=19) (d:=4)
    (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel)]
  rcases ok with rfl|hi
  · decide +kernel
  · simp [Model.member,show 19<s by omega,show 0≤s by omega]

private theorem h30 (s : Int) (ok : s=19 ∨ s=25) :
    adjoin (adjoin G 8) 30 (2*s) := by
  rw [←append_coin,←append_coin]
  change Rep ([8,10,14,4,15].map (2*·)) (2*s)
  apply (SymmetricHalf.doubled _ _).2
  refine ⟨s,?_,rfl⟩
  rw [Model.exact_model (g:=2239214) (L:=21) (d:=4)
    (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel)]
  rcases ok with rfl|rfl <;> decide +kernel

private theorem h5 {s : Int} (hi : 28≤s) : adjoin (adjoin G 24) 5 s := by
  rw [←append_coin,←append_coin]
  rw [Model.exact_model (g:=147749854) (L:=27) (d:=5)
    (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel)]
  simp [Model.member,show 27<s by omega,show 0≤s by omega]

private theorem fixed_negative {q m : Int} (hi : 17≤q) (qo : q%2=1)
    (p26 : known 8 26) (p30 : known 8 30) (p5 : known 24 5)
    (fixed : m=8 ∨ m=24) : NPos (adjoin (E q) m) := by
  rcases fixed with rfl|rfl
  · by_cases special : q=19
    · subst q
      exact use_prior hi (by decide) p30 (by decide) (h30 19 (by omega)) (h30 25 (by omega))
    · apply use_prior hi (by decide) p26 (by omega) (h26 q (by omega))
      rw [show 2*q+12=2*(q+6) by omega]
      exact h26 _ (by omega)
  · exact use_prior hi (by decide) p5 (by omega) (h5 (by omega)) (h5 (by omega))

theorem from_eight {q : Int} (hi : 17≤q) (qo : q%2=1)
    (p26 : known 8 26) (p30 : known 8 30) (p5 : known 24 5)
    (tests : ∀ m∈eight q, legal (E q) m → NPos (adjoin (E q) m)) : NPos (T q) := by
  apply exclude (by omega) qo
  intro m hm safe
  change m∈8::24::eight q at hm
  simp only [List.mem_cons] at hm
  rcases hm with h|h|inside
  · exact fixed_negative hi qo p26 p30 p5 (Or.inl h)
  · exact fixed_negative hi qo p26 p30 p5 (Or.inr h)
  · exact tests m inside safe

theorem eight_witness {q : Int} (hi : 17≤q) (qo : q%2=1)
    (p26 : known 8 26) (p30 : known 8 30) (p5 : known 24 5) (root : PPos (T q)) :
    ∃ m∈eight q, legal (E q) m ∧ PPos (adjoin (E q) m) := by
  obtain ⟨m,h,hm,p⟩:=ten_witness (by omega) qo root
  change m∈8::24::eight q at h
  simp only [List.mem_cons] at h
  rcases h with h|h|inside
  · exact False.elim (incompatibleP p (fixed_negative hi qo p26 p30 p5 (Or.inl h)))
  · exact False.elim (incompatibleP p (fixed_negative hi qo p26 p30 p5 (Or.inr h)))
  · exact ⟨m,inside,hm,p⟩

end Sylver.EdgeTen
#print axioms Sylver.EdgeTen.from_eight
#print axioms Sylver.EdgeTen.eight_witness
