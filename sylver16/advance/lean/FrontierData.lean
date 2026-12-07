import Model
import Tail

namespace Sylver.FrontierData

structure Entry where
  fifth : Int
  reply : Int
  frobenius : Nat
  genus : Nat
  mask : Nat
  deriving DecidableEq

def table : List Entry := [
  ⟨58,87,197,109,0x200028022822282a2a2a2aea2afa2efaeefafefefefffefffe⟩,
  ⟨60,127,265,141,0x2020202220222022222222a2a2a2aaa2eae2eaeeeaeeeaeeeeeeefefefefffefffe⟩,
  ⟨62,85,223,116,0x800080808082808288828e8a8e8eae8ebe8ebeeebefefefefffefffe⟩,
  ⟨66,515,625,325,0x20002a002a202a2a2a2a2aaa2aaa2aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaeaaafeaafeeafefefefefffefffe⟩,
  ⟨74,91,201,115,0x2002280228222a2a2a2a2aae2aef2aefaeefefefefefffefffe⟩,
  ⟨76,83,229,123,0x2020202022202220222226a6a6a6a6eea6eea6eeeefefefefefffefffe⟩,
  ⟨78,83,221,119,0x202020202020a020a222a6a6a6a6aea6bea6beeefefefefefffefffe⟩,
  ⟨82,53,163,96,0x8000a800a888aca8ade8afecefedefefefffefffe⟩,
  ⟨90,89,203,118,0x88008a008a888a8a8a8a8aee8aef8aefeeefefefefefffefffe⟩,
  ⟨92,645,807,408,0x800080808080888088808a888a8a8a8a8aaa8aaa8aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaeaaaeaeaeaeaeeeaeeeaefeeefefefefefffefffe⟩,
  ⟨94,189,335,176,0x80808080808082808a888a8a8a8a8aaa8aaa8aaaaaaaaaaeaeaeaeaeaeaebeaefeeefefefefefffefffe⟩,
  ⟨98,261,383,206,0x8008800a808a888a8a8a8a8aaa8aaa8aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaeaaeeaafeaefeeefefefefefffefffe⟩,
  ⟨106,199,329,177,0x2000220022a022a222a2a2a2a2aaa2aaa2aaaaaaaaaaaaaaaaeaaaeeaaefeaefeeefefefefefffefffe⟩,
  ⟨110,277,439,224,0x80008080808080808a808a888a8a8a8a8aaa8aaa8aaaaaaaaaaaaaaaaaaaaaaaaaaaaeaaaeaeaeaeaeaeaefeaefeeefefefefefffefffe⟩,
  ⟨114,67,205,113,0x200020022022a022a622a6a2e6a6fea6fee6fefefefefffefffe⟩,
  ⟨122,109,255,136,0x8000800088808a808a888a8a8a8e8aae8aaeceaefeaefeeefefefefefffefffe⟩,
  ⟨130,59,197,111,0x200020222022a026a226a6e6a6f6aef6eef6fefefefffefffe⟩,
  ⟨138,271,433,221,0x200020002020222022a022a222a2a2a2a2aaa2aaa2aaaaaaaaaaaaaaaaaaaaaaaaaaeaaaeaaaeaeaeeeaefeaefeeefefefefefffefffe⟩,
  ⟨146,317,455,242,0x80808088808a808a888a8a8a8a8aaa8aaa8aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaeaeaeaeeeaefeaefeeefefefefefffefffe⟩,
  ⟨162,137,283,154,0x8080808088808a808a888a8a8a8a8aaa8aeacaeaeaeeeaefeaefeeefefefefefffefffe⟩,
  ⟨178,139,301,157,0x200020202020222022a022a222a2a2a2a2aea2aea6aeaeaeeeaefeaefeeefefefefefffefffe⟩]

def coins (r : Entry) : List Int := [16,40,68,86,r.fifth,r.reply]
def mem (r : Entry) (x : Int) := Model.member r.mask r.frobenius x
def gaps (r : Entry) := (List.range (r.frobenius+1)).filter (fun n : Nat => !mem r n)
def atomic (r : Entry) (c : Int) := (List.range c.toNat).all (fun a =>
  a==0 || !mem r a || !mem r (c-a))
def ok (r : Entry) :=
  (coins r).all (fun c => decide (0<c)) &&
  Model.valid (coins r) r.mask r.frobenius 16 &&
  Model.gapCheck r.mask r.frobenius r.frobenius &&
  decide ((gaps r).length=r.genus) && (coins r).all (atomic r)

set_option maxRecDepth 10000 in
private theorem checked : table.all ok=true := by decide +kernel

theorem invariants {r : Entry} (hr : r∈table) :
    greatestGap (Rep (coins r)) r.frobenius ∧
    ((gaps r).Nodup ∧ (gaps r).length=r.genus ∧
      ∀ n : Nat, n∈gaps r ↔ ¬Rep (coins r) n) ∧
    (∀ c∈coins r, ∀ a b : Int, Rep (coins r) a → Rep (coins r) b →
      a+b=c → a=0 ∨ b=0) := by
  have cert := List.all_eq_true.mp checked r hr
  simp only [ok,Bool.and_eq_true,decide_eq_true_eq] at cert
  obtain ⟨⟨⟨⟨pos,valid⟩,gc⟩,length⟩,atoms⟩ := cert
  have positive (c) (hc : c∈coins r) : 0<c := of_decide_eq_true (List.all_eq_true.mp pos c hc)
  have eq : Rep (coins r) = fun n => mem r n=true :=
    Model.exact_model positive (by simp [coins]) valid
  have greatest : greatestGap (Rep (coins r)) r.frobenius := by
    rw [eq]; exact Model.gap_sound gc
  refine ⟨greatest,⟨List.Pairwise.filter _ List.nodup_range,length,?_⟩,?_⟩
  · intro n; simp only [gaps,List.mem_filter,List.mem_range,Bool.not_eq_true']
    rw [eq]
    constructor
    · rintro ⟨_,h⟩; simp [h]
    · intro h
      have bound : n≤r.frobenius := by
        apply Classical.byContradiction; intro bad
        have hit:=greatest.2 n (by omega)
        rw [eq] at hit
        exact h hit
      exact ⟨by omega,by simpa using h⟩
  · intro c hc a b ha hb sum
    have rules := rep_rules (C:=coins r) (fun v hv => Int.le_of_lt (positive v hv))
    have a0:=rules.nonneg ha
    have b0:=rules.nonneg hb
    by_cases az : a=0
    · exact Or.inl az
    by_cases bz : b=0
    · exact Or.inr bz
    have atom := List.all_eq_true.mp atoms c hc
    have hit := List.all_eq_true.mp atom a.toNat (List.mem_range.mpr (by omega))
    rw [eq] at ha hb
    have cast : (a.toNat:Int)=a := by omega
    have sub : c-a=b := by omega
    simp [show a.toNat≠0 by omega,cast,sub,ha,hb] at hit

def earlierCoins (r : Entry) : List Int := [16,40,68,86,r.fifth]

/-- For each row, a P proof for the displayed root supplies
the same winning reply against every larger odd trial above its Frobenius number. -/
theorem tail {r : Entry} (hr : r∈table) {t : Int}
    (hi : (r.frobenius:Int)<t) (p : PPos (Rep (coins r))) :
    NPos (adjoin (Rep (earlierCoins r)) t) := by
  have all : table.all (fun v => decide (0<v.fifth ∧ v.fifth%2=0 ∧
      2≤v.reply ∧ v.reply%2=1 ∧ v.reply≤(v.frobenius:Int)))=true := by decide +kernel
  obtain ⟨pos,fe,lo,odd,le⟩ := of_decide_eq_true (List.all_eq_true.mp all r hr)
  have even {n} (h : Rep (earlierCoins r) n) : n%2=0 := by
    induction h with
    | zero => decide
    | step _ hc ih => simp [earlierCoins] at hc; omega
  have leg : legal (Rep (earlierCoins r)) r.reply :=
    ⟨lo,fun h => by have := even h; omega⟩
  have rules : MonoidRules (Rep (earlierCoins r)) := by
    apply rep_rules; intro c hc; simp [earlierCoins] at hc; omega
  have eq : Rep (coins r)=adjoin (Rep (earlierCoins r)) r.reply :=
    append_coin (earlierCoins r) r.reply
  apply Period.restore rules leg (by omega)
  · rw [←eq]; exact (invariants hr).1.2 _ hi
  · rwa [←eq]

end Sylver.FrontierData
