import Bound

namespace Sylver

def twoRows (H : Int → Prop) (t n : Int) :=
  ∃ v, H v ∧ (n=2*v ∨ n=t+2*v)

theorem double_repr (C : List Int) (t : Int) :
    Rep ((C.map (2*·)) ++ [t]) = twoRows (Rep (C ++ [t])) t := by
  funext n; apply propext
  constructor
  · intro h
    induction h with
    | zero => exact ⟨0,.zero,by omega⟩
    | @step m c _ hc ih =>
      obtain ⟨v,hv,hm⟩ := ih
      simp at hc
      rcases hc with ⟨z,hz,rfl⟩|rfl
      · exact ⟨v+z,.step hv (by simp [hz]),by omega⟩
      · rcases hm with h|h
        · exact ⟨v,hv,by omega⟩
        · exact ⟨v+c,.step hv (by simp),by omega⟩
  · rintro ⟨v,hv,hn⟩
    have ct : Rep (C.map (2*·) ++ [t]) t := coin (by simp)
    have base : Rep (C.map (2*·) ++ [t]) (2*v) := by
      clear hn
      induction hv with
      | zero => simpa using (Rep.zero (coins := C.map (2*·) ++ [t]))
      | @step z c _ hc ih =>
        rw [Int.mul_add]
        apply addRep ih
        simp at hc
        rcases hc with h|rfl
        · apply coin; simp [List.mem_map]; exact Or.inl ⟨_,h,rfl⟩
        · exact mulRep ct 2
    rcases hn with h|h <;> rw [h]
    · exact base
    · exact addRep ct base

private theorem two_at {H : Int → Prop} {t n v : Int} (odd : t%2=1)
    (hn : n=2*v ∨ n=t+2*v) : twoRows H t n ↔ H v := by
  constructor
  · rintro ⟨w,hw,hh⟩
    exact (show w=v by omega) ▸ hw
  · exact fun hv => ⟨v,hv,hn⟩

theorem two_gap {H : Int → Prop} {t F : Int} (odd : t%2=1)
    (p : 0<t) (g : greatestGap H F) : greatestGap (twoRows H t) (t+2*F) := by
  constructor
  · rw [two_at (v:=F) odd (by omega)]; exact g.1
  · intro n h
    by_cases hh : n%2=0
    · exact ⟨n/2,g.2 _ (by omega),by omega⟩
    · exact ⟨(n-t)/2,g.2 _ (by omega),by omega⟩

theorem two_sym {H : Int → Prop} {t F : Int} (odd : t%2=1) :
    symmetric (twoRows H t) (t+2*F) ↔ symmetric H F := by
  constructor
  · intro sym n
    have h := sym (2*n)
    rwa [two_at (v:=n) odd (by omega),two_at (v:=F-n) odd (by omega)] at h
  · intro sym n
    have coords : ∃ v, n=2*v ∨ n=t+2*v := by
      by_cases h : n%2=0
      · exact ⟨n/2,by omega⟩
      · exact ⟨(n-t)/2,by omega⟩
    obtain ⟨v,hv⟩ := coords
    rw [two_at odd hv,two_at (v:=F-v) odd (by omega)]
    exact sym v

theorem odd_tail {C : List Int} {F t : Int} (pos : ∀ c ∈ C, 0≤c)
    (g : greatestGap (Rep C) F) (ns : ¬symmetric (Rep C) F)
    (odd : t%2=1) (p : 0<t) (large : F<t) (big : 2≤t+2*F) :
    greatestGap (Rep (C.map (2*·) ++ [t])) (t+2*F) ∧
    ¬ender (Rep (C.map (2*·) ++ [t])) (t+2*F) := by
  have h : Rep (C.map (2*·) ++ [t]) = twoRows (Rep C) t := by
    rw [double_repr,append_coin,absorbed (rep_rules pos) (g.2 _ large)]
  have gg : greatestGap (Rep (C.map (2*·) ++ [t])) (t+2*F) := h ▸ two_gap odd p g
  refine ⟨gg,?_⟩
  have r : MonoidRules (Rep (C.map (2*·) ++ [t])) := by
    apply rep_rules
    intro d hd
    simp at hd
    rcases hd with ⟨c,hc,rfl⟩|rfl
    · have := pos c hc; omega
    · omega
  rw [ender_iff_sym r gg (by omega) big,h,two_sym odd]
  exact ns
end Sylver
