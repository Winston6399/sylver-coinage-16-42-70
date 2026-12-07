import SymmetricMax

namespace Sylver.Reply70Pairs
open SymmetricMax

theorem transpose {S : Int → Prop} {q t : Int} (rules : MonoidRules S)
    (safeQ : legal S q) (safeT : legal S t) (nq : NPos (adjoin S q))
    (canQ : legal (adjoin S t) q) :
    wins (adjoin S t) q ↔ wins (adjoin S q) t := by
  constructor
  · rintro ⟨_,p⟩
    rw [shift_comm] at p
    refine ⟨⟨safeT.1,?_⟩,p⟩
    intro absorbedT
    rw [absorbed (adjoin_rules rules (m:=q) (by have := safeQ.1; omega)) absorbedT] at p
    exact incompatibleP p nq
  · rintro ⟨_,p⟩
    exact ⟨canQ,by rwa [shift_comm]⟩

abbrev board := Rep [16,42,70]
def gaps : List Int := [3, 5, 7, 9, 11, 13, 15, 17, 19, 23, 25, 27, 31, 33, 39, 41, 47, 49, 55, 57, 65, 73, 81, 89, 97]
def atlas : List (Int × Int) := [(3, 2), (5, 18), (7, 6), (7, 15), (9, 10), (9, 31), (11, 34), (11, 41), (11, 47), (13, 53), (13, 89), (15, 7), (17, 31), (17, 54), (19, 101), (23, 51), (25, 20), (25, 28), (27, 56), (31, 9), (31, 17), (33, 55), (39, 104), (39, 121), (41, 11), (47, 11), (49, 169), (55, 33), (55, 111), (57, 135), (57, 145), (65, 127), (65, 153), (73, 77), (73, 81), (81, 59), (81, 73), (81, 79), (81, 85), (81, 152), (89, 13), (89, 85), (97, 44), (97, 52)]
def high : List (Int × Int) := [(101, 19), (111, 55), (121, 39), (127, 65), (135, 57), (145, 57), (153, 65), (169, 49)]

private theorem even {n : Int} (h : board n) : n%2=0 := by
  induction h with
  | zero => decide
  | @step z c hz hc ih => simp at hc; omega

private theorem bounds : ∀ q∈gaps, 3≤q ∧ q≤97 ∧ q%2=1 := by decide +kernel
private theorem witness : ∀ q∈gaps, atlas.any (fun p => p.1==q)=true := by decide +kernel
private theorem table_high : ∀ p∈atlas, 97<p.2 → p.2%2=1 → (p.2,p.1)∈high := by decide +kernel
private theorem high_table : ∀ p∈high, (p.2,p.1)∈atlas := by decide +kernel
private theorem high_bound : ∀ p∈high, p.1≤169 := by decide +kernel

private abbrev half : List Int := [8,21,35]
private abbrev mask : Nat := 159077798240416743839795969790
private theorem model : Rep half = fun n => Model.member mask 97 n=true := by
  apply Model.exact_model (d:=8)
  · intro x hx; simp [half] at hx; omega
  · decide
  · decide +kernel

private theorem top : greatestGap (Rep half) 97 := by
  rw [model]; exact Model.gap_sound (by decide +kernel)
private theorem sym : symmetric (Rep half) 97 := by
  rw [model]
  exact (Model.sym_sound (g:=mask) (L:=97) (F:=97) (by decide +kernel)).2 (by decide +kernel)

theorem odd_exclusion (w : ∀ q∈gaps, ∃ z, wins (adjoin board q) z)
    {q : Int} (lo : 3≤q) (odd : q%2=1) : NPos (adjoin board q) := by
  by_cases mem : Rep half q
  · exact SymmetricHalf.member_N (C:=half) (by intro c hc; simp [half] at hc; omega)
      top sym (by decide) odd (by omega) mem
  · have hi : q≤97 := by apply Classical.byContradiction; intro h; exact mem (top.2 _ (by omega))
    have cover : ∀ i : Fin 98, 3≤(i.val:Int) → (i.val:Int)%2=1 →
        Model.member mask 97 i.val=false → (i.val:Int)∈gaps := by decide +kernel
    have eq : (q.toNat:Int)=q := by omega
    rw [model] at mem
    have bit : Model.member mask 97 q=false := by simpa using mem
    have included := cover ⟨q.toNat,by omega⟩ (by simpa [eq] using lo)
      (by simpa [eq] using odd) (by simpa [eq] using bit)
    rw [eq] at included
    obtain ⟨z,hz,p⟩ := w q included
    exact .mk z hz p

def ExactAtlas := ∀ q∈gaps, ∀ t, wins (adjoin board q) t ↔ (q,t)∈atlas

theorem high_pairs (a : ExactAtlas) {q t : Int} (hq : q∈gaps) (big : 97<t)
    (odd : t%2=1) : wins (adjoin board t) q ↔ (t,q)∈high := by
  have ⟨ql,qh,qo⟩ := bounds q hq
  have rq : legal board q := ⟨by omega,fun h => by have := even h; omega⟩
  have rt : legal board t := ⟨by omega,fun h => by have := even h; omega⟩
  have rules : MonoidRules board := rep_rules (by intro c hc; simp at hc; omega)
  obtain ⟨⟨u,v⟩,mem,eq⟩ := List.any_eq_true.mp (witness q hq)
  have same : u=q := by simpa using eq
  subst u
  have ⟨legalV,p⟩ := (a q hq v).2 mem
  have nq : NPos (adjoin board q) := .mk v legalV p
  have canQ : legal (adjoin board t) q := by
    refine ⟨rq.1,?_⟩
    rintro ⟨k,z,hz,e⟩
    have nonneg := rules.nonneg hz
    cases k with
    | zero => simp at e; exact rq.2 (e ▸ hz)
    | succ k =>
      have := Int.mul_nonneg (Int.natCast_nonneg k) (show 0≤t by omega)
      simp only [Int.natCast_succ,Int.add_mul,Int.one_mul] at e; omega
  rw [transpose rules rq rt nq canQ,a q hq]
  exact ⟨fun h => table_high (q,t) h big odd,fun h => high_table (t,q) h⟩

theorem above_169 (a : ExactAtlas) {q t : Int} (hq : q∈gaps) (big : 169<t)
    (odd : t%2=1) : ¬wins (adjoin board t) q := by
  intro win
  have h := high_bound (t,q) ((high_pairs a hq (by omega) odd).1 win)
  change t≤169 at h
  omega

end Sylver.Reply70Pairs
#print axioms Sylver.Reply70Pairs.high_pairs
#print axioms Sylver.Reply70Pairs.above_169
#print axioms Sylver.Reply70Pairs.odd_exclusion
