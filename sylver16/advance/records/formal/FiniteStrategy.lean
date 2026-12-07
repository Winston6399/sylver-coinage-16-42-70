import Model
import Terminal

namespace Sylver.FiniteStrategy

/-- Bit n is one exactly when n is a gap. Negative integers are never members. -/
def state (g : Nat) (n : Int) := 0≤n ∧ g.testBit n.toNat=false

private theorem step_equiv (S : Int → Prop) (m n : Int) :
    adjoin S m n ↔ S n ∨ adjoin S m (n-m) := by
  constructor
  · rintro ⟨k,z,hz,h⟩
    cases k with
    | zero => simp at h; exact Or.inl (h ▸ hz)
    | succ k =>
      simp only [Int.natCast_succ,Int.add_mul,Int.one_mul] at h
      exact Or.inr ⟨k,z,hz,by omega⟩
  · rintro (h|⟨k,z,hz,eq⟩)
    · exact old_mem m h
    · refine ⟨k+1,z,hz,?_⟩
      simp only [Int.natCast_succ,Int.add_mul,Int.one_mul]; omega

private theorem adj_nonneg {g m : Nat} {n : Int} (h : adjoin (state g) m n) : 0≤n := by
  obtain ⟨k,z,hz,eq⟩ := h
  have hn := hz.1
  have p := Int.mul_nonneg (Int.natCast_nonneg k) (Int.natCast_nonneg m)
  omega

/-- A candidate next mask is checked by the one-coin membership recurrence. -/
def edge (g m h : Nat) := h == (g &&& ((h <<< m) ||| (2^m-1)))

theorem edge_sound {g m h : Nat} (pos : 0<m) (ok : edge g m h=true) :
    adjoin (state g) m = state h := by
  have eq : h=g &&& ((h <<< m) ||| (2^m-1)) := (beq_iff_eq.mp ok)
  have bits (n : Nat) := congrArg (fun b : Nat => b.testBit n) eq
  simp only [Nat.testBit_and,Nat.testBit_or,Nat.testBit_shiftLeft,Nat.testBit_two_pow_sub_one] at bits
  have onNat (n : Nat) : adjoin (state g) m n ↔ state h n := by
    induction n using Nat.strongRecOn with
    | ind n ih =>
      rw [step_equiv]
      have row := bits n
      by_cases le : m≤n
      · have lt : n-m<n := by omega
        rw [show (n:Int)-m=(n-m:Nat) by omega,ih _ lt]
        simp [state] at ⊢
        simp [le,show ¬n<m by omega] at row
        rw [row]
        cases g.testBit n <;> cases h.testBit (n-m) <;> decide
      · have no : ¬adjoin (state g) m ((n:Int)-m) := by intro hb; have := adj_nonneg hb; omega
        simp [state,no] at ⊢
        simp [le,show n<m by omega] at row
        rw [row]
  funext n; apply propext
  by_cases neg : n<0
  · exact ⟨fun z => False.elim (by have := adj_nonneg z; omega),
           fun z => False.elim (by have := z.1; omega)⟩
  · have c : (n.toNat:Int)=n := by omega
    simpa only [c] using onNat n.toNat

/-- Connect a kernel-checked coin-sum model with unbounded mask semantics. -/
theorem root_model {C : List Int} {g L d : Nat}
    (pos : ∀ c ∈ C, 0<c) (gen : (d:Int)∈C)
    (ok : Model.valid C g L d=true) (fits : g<2^(L+1)) : Rep C = state g := by
  rw [Model.exact_model pos gen ok]
  funext n; apply propext
  by_cases large : (L:Int)<n
  · have hi : L+1≤n.toNat := by omega
    have pow := Nat.pow_le_pow_right (by decide : 0<2) hi
    have bit := Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le fits pow)
    simp [Model.member,state,large,bit]
  · simp [Model.member,state,large]

abbrev Label := Nat × Bool
abbrev Move := Nat × Nat

structure Row where
  gaps : Nat
  isP : Bool
  moves : List Move
  deriving Inhabited

/-- Optional compact transport. Every decoded claim and edge is independently
checked by the same semantic replay, including malformed packed inputs. -/
def unpackRow (gapBits indexBits code : Nat) : Row :=
  let count := (code >>> (gapBits+1))%256
  let data := code >>> (gapBits+9)
  let moves := (List.range count).map (fun i =>
    let z := data >>> ((8+indexBits)*i)
    (z%256,(z >>> 8)%(2^indexBits)))
  ⟨code%(2^gapBits), code.testBit gapBits, moves⟩

def label (r : Row) : Label := (r.gaps,r.isP)
def meaning (k : Label) := if k.2 then PPos (state k.1) else NPos (state k.1)
def sound (known : Array Label) := ∀ k ∈ known, meaning k

theorem emptySound : sound #[] := by intro k hk; simp at hk

theorem pushSound {a : Array Label} {k : Label} (h : sound a)
    (v : meaning k) : sound (a.push k) := by
  intro j hj
  rcases Array.mem_push.mp hj with prev|rfl
  · exact h j prev
  · exact v

private def cover : List Move → Nat
  | [] => 2
  | (m,_)::rest => 2^m ||| cover rest

private theorem has_move {moves : List Move} {n : Nat} (safe : 2≤n)
    (hit : (cover moves).testBit n=true) : ∃ e ∈ moves, e.1=n := by
  induction moves with
  | nil =>
    change (2^1:Nat).testBit n=true at hit
    rw [Nat.testBit_two_pow] at hit
    have := of_decide_eq_true hit
    omega
  | cons e tail ih =>
    rcases e with ⟨m,i⟩
    simp [cover,Nat.testBit_two_pow] at hit
    rcases hit with h|h
    · exact ⟨(m,i),by simp,h⟩
    · obtain ⟨v,hv,eq⟩ := ih h
      exact ⟨v,List.mem_cons_of_mem _ hv,eq⟩

private def edgeOK (known : Array Label) (r : Row) (v : Move) :=
  match known[v.2]? with
  | none => false
  | some k => decide (2≤v.1) && r.gaps.testBit v.1 && (k.2 == !r.isP) &&
      edge r.gaps v.1 k.1

def rowOK (known : Array Label) (r : Row) :=
  r.moves.all (edgeOK known r) &&
    (if r.isP then cover r.moves == r.gaps else !r.moves.isEmpty)

private theorem edge_label {known : Array Label} {r : Row} {v : Move}
    (old : sound known) (h : edgeOK known r v=true) :
    legal (state r.gaps) v.1 ∧
    (if r.isP then NPos (adjoin (state r.gaps) v.1) else PPos (adjoin (state r.gaps) v.1)) := by
  unfold edgeOK at h
  split at h
  · contradiction
  next k hk =>
    simp only [Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at h
    have kv := old k (Array.mem_of_getElem? hk)
    have leg : legal (state r.gaps) v.1 := by
      refine ⟨by have := h.1.1.1; omega,?_⟩
      simp [state,h.1.1.2]
    refine ⟨leg,?_⟩
    rw [edge_sound (by have := h.1.1.1; omega) h.2]
    unfold meaning at kv
    rw [h.1.2] at kv
    cases t : r.isP <;> simpa [t] using kv

theorem row_sound {known : Array Label} {r : Row} (old : sound known)
    (accepted : rowOK known r=true) : meaning (label r) := by
  unfold rowOK at accepted
  simp only [Bool.and_eq_true] at accepted
  obtain ⟨edges,coverOK⟩ := accepted
  unfold meaning label
  cases rp : r.isP
  · simp [rp] at coverOK ⊢
    obtain ⟨v,hv⟩ := List.exists_mem_of_ne_nil _ coverOK
    obtain ⟨leg,good⟩ := edge_label old (List.all_eq_true.mp edges v hv)
    exact .mk v.1 leg (by simpa [rp] using good)
  · simp [rp] at coverOK ⊢
    constructor
    intro n leg
    have h := leg.1
    have nn : (n.toNat:Int)=n := by omega
    have hit : r.gaps.testBit n.toNat=true := by
      by_cases b : r.gaps.testBit n.toNat=true
      · exact b
      · exact False.elim (leg.2 ⟨by omega,by simpa using b⟩)
    obtain ⟨v,hv,eq⟩ := has_move (moves:=r.moves) (by omega) (coverOK.symm ▸ hit)
    have ans := (edge_label old (List.all_eq_true.mp edges v hv)).2
    simpa [rp,eq,nn] using ans

def replay (known : Array Label) (target : Label) : List Row → Bool
  | [] => known.contains target
  | r::rs => rowOK known r && replay (known.push (label r)) target rs

theorem replay_sound {known : Array Label} {rows : List Row} {target : Label}
    (old : sound known) (accepted : replay known target rows=true) : meaning target := by
  induction rows generalizing known with
  | nil =>
    exact old target (Array.contains_iff_mem.mp accepted)
  | cons r rs ih =>
    simp only [replay,Bool.and_eq_true] at accepted
    obtain ⟨ok,rest⟩ := accepted
    apply ih (known:=known.push (label r)) _ rest
    intro k hk
    rcases Array.mem_push.mp hk with h|rfl
    · exact old k h
    · exact row_sound old ok

theorem cold_P {rows : List Row} {g : Nat} (accepted : replay #[] (g,true) rows=true) :
    PPos (state g) := replay_sound (by intro k hk; simp at hk) accepted

end Sylver.FiniteStrategy
