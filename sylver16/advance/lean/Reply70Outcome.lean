import Reply70Small
import Reply70Offsets

namespace Sylver.Reply70Outcome
open SymmetricMax Reply70Pairs

def evens : List Int := Reply70Offsets.offsets.map (2*·)
theorem forty_nine : evens.length=49 := by decide +kernel

private theorem even_cover {m : Int} (hm : legal board m) (even : m%2=0) : m∈evens := by
  let d:=m/2
  have eq : m=2*d := by dsimp [d]; omega
  have gap : ¬Rep [8,21,35] d := fun h => hm.2
    ((SymmetricHalf.doubled [8,21,35] m).2 ⟨d,h,eq⟩)
  have exactM : Rep [8,21,35] = fun n => Model.member 159077798240416743839795969790 97 n=true := by
    apply Model.exact_model (d:=8)
    · intro c hc; simp at hc; omega
    · decide
    · decide +kernel
  have top : greatestGap (Rep [8,21,35]) 97 := by
    rw [exactM]; exact Model.gap_sound (by decide +kernel)
  have lo : 0≤d := by have := hm.1; omega
  have hi : d≤97 := by apply Classical.byContradiction; intro h; exact gap (top.2 _ (by omega))
  have mem : d∈Reply70Offsets.offsets := by
    apply List.mem_filter.mpr
    refine ⟨List.mem_map.mpr ⟨d.toNat,List.mem_range.mpr (by omega),by change (d.toNat:Int)=d; omega⟩,?_⟩
    rw [exactM] at gap
    simpa using gap
  exact List.mem_map.mpr ⟨d,mem,eq.symm⟩

theorem root_of_rows (evenRows : ∀ m∈evens, NPos (adjoin board m))
    (oddRows : ∀ m∈Reply70Small.remaining, ∃ z, wins (adjoin board m) z) : PPos board := by
  constructor
  intro m hm
  by_cases e : m%2=0
  · exact evenRows m (even_cover hm e)
  · have := hm.1
    exact Reply70Small.from_21 oddRows (by omega) (by omega)

private theorem add70 : legal (Rep [16,42]) 70 := by
  refine ⟨by decide,?_⟩
  intro h
  obtain ⟨i,mem,eq⟩ := (SymmetricHalf.doubled [8,21] _).1 h
  have v : i=35 := by omega
  subst i
  rw [Model.exact_model (g:=699631555525008941982163677266263318396670) (L:=139) (d:=8)
    (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel)] at mem
  revert mem
  decide +kernel

private theorem add42 : legal (Rep [16,70]) 42 := by
  refine ⟨by decide,?_⟩
  intro h
  have low {n : Int} (p : Rep [16,70] n) : n%16=0 ∨ 70≤n := by
    induction p with
    | zero => decide
    | @step z c hz hc ih =>
      have nn := (rep_rules (C:=[16,70]) (by intro x hx; simp at hx; omega)).nonneg hz
      simp at hc
      omega
  have := low h
  omega

theorem rejects_both (p : PPos board) :
    wins (Rep [16,42]) 70 ∧ wins (Rep [16,70]) 42 := by
  constructor
  · exact ⟨add70,by rwa [←append_coin]⟩
  · refine ⟨add42,?_⟩
    rw [←append_coin]
    change PPos (Rep [16,70,42])
    have eq : Rep [16,70,42]=Reply70Pairs.board := by
      apply rep_congr
      intro n
      simp [or_comm]
    rwa [eq]

def removed : List Int := [86,102,118,134,150,166,172,182,188,198,204,214,220,230,236,246,262,278]

theorem restored_eighteen (p : PPos board) {y : Int} (hy : y∈removed) :
    ¬wins (Rep [16,42]) y := by
  have table : ∀ n∈removed, 70<n ∧ n%2=0 ∧ Model.member 159077798240416743839795969790 97 (n/2)=true := by decide +kernel
  obtain ⟨gt,ev,mem⟩:=table y hy
  have halfModel : Rep [8,21,35] = fun n => Model.member 159077798240416743839795969790 97 n=true := by
    apply Model.exact_model (d:=8)
    · intro c hc; simp at hc; omega
    · decide
    · decide +kernel
  have half : Rep [8,21,35] (y/2) := by rw [halfModel]; exact mem
  have gen : adjoin (Rep [16,42]) 70 y := by
    rw [←append_coin]
    exact (SymmetricHalf.doubled [8,21,35] y).2 ⟨_,half,by omega⟩
  intro wy
  exact comparable_not_both (rep_rules (by intro c hc; simp at hc; omega))
    add70 gt gen ((rejects_both p).1.2) wy.2

private theorem only_even {x : Int} (rep : Reply70Pairs.board x) : x%2=0 := by
  induction rep with
  | zero => decide
  | step _ hc ih => simp at hc; omega

/-- Transpose an even counter at an odd fourth move to an odd counter
at the corresponding even fourth move. -/
theorem even_transpose {t e : Int} (ot : t%2=1) (tl : 3≤t) (ev : e%2=0)
    (win : wins (adjoin Reply70Pairs.board t) e) :
    e∈evens ∧ wins (adjoin Reply70Pairs.board e) t := by
  have orig : legal Reply70Pairs.board e := ⟨win.1.1,fun h => win.1.2 (old_mem t h)⟩
  refine ⟨even_cover orig ev,⟨⟨by omega,?_⟩,by rw [shift_comm]; exact win.2⟩⟩
  rintro ⟨k,z,hz,eq⟩
  have oz := only_even hz
  have pair : ((k:Int)*e)%2=0 := by rw [Int.mul_emod,ev]; simp
  omega

theorem high_counters {T t q : Int} (p : PPos Reply70Pairs.board)
    (cap : ∀ e∈evens, ∀ n : Int, T<n → n%2=1 → ¬wins (adjoin Reply70Pairs.board e) n)
    (ht : T<t) (tl : 3≤t) (ot : t%2=1) (w : wins (adjoin Reply70Pairs.board t) q) :
    q%2=1 ∧ ((max t q-min t q)/2)∈Reply70Offsets.offsets ∧ t-194≤q ∧ q≤t+194 := by
  have oq : q%2=1 := by
    apply Classical.byContradiction
    intro no
    obtain ⟨he,z⟩ := even_transpose ot tl (by omega : q%2=0) w
    exact cap q he t ht ot z
  have orig : legal Reply70Pairs.board q := ⟨w.1.1,fun h => w.1.2 (old_mem t h)⟩
  obtain ⟨opts⟩:=p
  have dist := Reply70Offsets.distance ot oq (opts q orig) w
  have bounds : ∀ x ∈ Reply70Offsets.offsets, 0<x ∧ x≤97 := by decide +kernel
  have lim := bounds _ dist
  refine ⟨oq,dist,?_,?_⟩ <;>
    rcases (show t≤q ∨ q≤t by omega) with e|e <;>
    first | rw [Int.max_eq_right e,Int.min_eq_left e] at lim; omega
          | rw [Int.max_eq_left e,Int.min_eq_right e] at lim; omega

end Sylver.Reply70Outcome
#print axioms Sylver.Reply70Outcome.root_of_rows
#print axioms Sylver.Reply70Outcome.rejects_both
#print axioms Sylver.Reply70Outcome.restored_eighteen
#print axioms Sylver.Reply70Outcome.high_counters
