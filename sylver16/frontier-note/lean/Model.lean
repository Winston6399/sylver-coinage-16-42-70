import Threshold
import Replay

namespace Sylver.Model

/-- The mask records the proposed gaps through L. All larger integers are members. -/
def member (g L : Nat) (n : Int) : Bool :=
  decide (0≤n) && (decide ((L:Int)<n) || !g.testBit n.toNat)

def valid (C : List Int) (g L d : Nat) : Bool :=
  member g L 0 && (List.range (L+d+1)).all (fun i => i==0 ||
    (member g L i == C.any (fun c => member g L ((i:Int)-c))))

/-- Checking one generator's length beyond the cutoff proves the recurrence everywhere. -/
theorem exact_model {C : List Int} {g L d : Nat}
    (pos : ∀ c ∈ C, 0<c) (gen : (d:Int) ∈ C) (ok : valid C g L d = true) :
    Rep C = fun n => member g L n = true := by
  simp only [valid, Bool.and_eq_true, List.all_eq_true] at ok
  have recurrence (n : Int) (np : 0<n) :
      member g L n = true ↔ ∃ c ∈ C, member g L (n-c)=true := by
    by_cases h : n ≤ (L:Int)+d
    · have H := ok.2 n.toNat (List.mem_range.mpr (by omega))
      have nz : (n.toNat==0)=false := by simp; omega
      have cast : (n.toNat:Int)=n := by omega
      simp only [nz,Bool.false_or,beq_iff_eq,cast] at H
      rw [H,List.any_eq_true]
    · constructor
      · intro _; exact ⟨d,gen,by simp [member]; omega⟩
      · intro _; simp [member]; omega
  funext n; apply propext
  constructor
  · intro h
    induction h with
    | zero => exact ok.1
    | @step z c hz hc ih =>
      have z0 := (rep_rules (C:=C) (fun x hx => Int.le_of_lt (pos x hx))).nonneg hz
      apply (recurrence (z+c) (by have := pos c hc; omega)).2
      exact ⟨c,hc,by simpa using ih⟩
  · intro mn
    have nonneg {z : Int} (mz : member g L z=true) : 0≤z := by
      simp only [member,Bool.and_eq_true,decide_eq_true_eq] at mz; exact mz.1
    have nn := nonneg mn
    suffices all : ∀ i : Nat, member g L i=true → Rep C i by
      have hh := all n.toNat
      rw [show (n.toNat:Int)=n by omega] at hh
      exact hh mn
    intro i
    induction i using Nat.strongRecOn with
    | ind i ih =>
      intro mem
      by_cases zero : i=0
      · subst i; exact .zero
      obtain ⟨c,hc,mc⟩ := (recurrence i (by omega)).1 mem
      have cn := pos c hc
      have available := nonneg mc
      have cast : (((i:Int)-c).toNat:Int)=(i:Int)-c := by omega
      have sub := ih ((i:Int)-c).toNat (by omega) (by simpa [cast] using mc)
      rw [cast] at sub
      simpa using Rep.step sub hc

def gapCheck (g L : Nat) (F : Int) : Bool :=
  decide (0≤F ∧ F≤(L:Int)) && !member g L F &&
    (List.range (L+1)).all (fun i => decide ((i:Int)≤F) || member g L i)

theorem gap_sound {g L : Nat} {F : Int} (h : gapCheck g L F=true) :
    greatestGap (fun n => member g L n=true) F := by
  simp only [gapCheck,Bool.and_eq_true,Bool.not_eq_true',List.all_eq_true,decide_eq_true_eq] at h
  refine ⟨by simp [h.1.2],?_⟩
  intro n hn
  by_cases hi : n≤(L:Int)
  · have row := h.2 n.toNat (List.mem_range.mpr (by omega))
    have cast : (n.toNat:Int)=n := by omega
    simpa [cast,show ¬n≤F by omega] using row
  · simp [member]; omega

def symCheck (g L : Nat) (F : Int) :=
  (List.range (F.toNat+1)).all (fun i => member g L i != member g L (F-i))

theorem sym_sound {g L : Nat} {F : Int} (hf : gapCheck g L F=true) :
    symmetric (fun n => member g L n=true) F ↔ symCheck g L F=true := by
  have gg := gap_sound hf
  constructor
  · intro H; apply List.all_eq_true.mpr
    intro i _
    have h := H i
    cases a : member g L i <;> cases b : member g L (F-i) <;> simp_all
  · intro H n
    by_cases hn : n<0
    · have h := gg.2 (F-n) (by omega)
      have no : member g L n = false := by simp [member,show ¬0≤n by omega]
      change member g L n=true ↔ ¬member g L (F-n)=true
      simp [h,no]
    by_cases ht : F<n
    · have h := gg.2 n ht
      have no : member g L (F-n) = false := by unfold member; rw [decide_eq_false (by omega : ¬0≤F-n)]; rfl
      change member g L n=true ↔ ¬member g L (F-n)=true
      simp [h,no]
    have hh := List.all_eq_true.mp H n.toNat (List.mem_range.mpr (by omega))
    have cast : (n.toNat:Int)=n := by omega
    simp only [cast] at hh
    cases a : member g L n <;> cases b : member g L (F-n) <;> simp_all
end Sylver.Model
