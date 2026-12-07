import EdgeEight
import FiniteStrategy
namespace Sylver.EdgeTen
open FiniteStrategy

private def proof5 : List Row := [
  ⟨2,true,[]⟩,
  ⟨10,false,[(3,0)]⟩,
  ⟨150,false,[(2,0)]⟩,
  ⟨6,false,[(2,0)]⟩,
  ⟨14,true,[(2,1),(3,3)]⟩,
  ⟨142,false,[(7,4)]⟩,
  ⟨78,false,[(6,4)]⟩,
  ⟨206,true,[(2,1),(3,3),(6,5),(7,6)]⟩,
  ⟨2254,false,[(11,7)]⟩,
  ⟨798,false,[(4,4)]⟩,
  ⟨30,false,[(4,4)]⟩,
  ⟨158,true,[(2,1),(3,2),(4,5),(7,10)]⟩,
  ⟨670,false,[(9,11)]⟩,
  ⟨8606,false,[(8,11)]⟩,
  ⟨414,false,[(8,11)]⟩,
  ⟨926,true,[(2,1),(3,2),(4,5),(7,9),(8,12),(9,14)]⟩,
  ⟨17310,false,[(14,15)]⟩,
  ⟨9118,false,[(13,15)]⟩,
  ⟨25502,true,[(2,1),(3,2),(4,5),(7,9),(8,12),(9,13),(13,16),(14,17)]⟩,
  ⟨549790,false,[(19,18)]⟩,
  ⟨22,false,[(2,0)]⟩,
  ⟨542,false,[(4,4)]⟩,
  ⟨94,true,[(2,1),(3,20),(4,6),(6,10)]⟩,
  ⟨2142,false,[(11,22)]⟩,
  ⟨606,false,[(9,22)]⟩,
  ⟨2654,true,[(2,1),(3,20),(4,6),(6,21),(9,23),(11,24)]⟩,
  ⟨273246,false,[(8,25)]⟩,
  ⟨139090654,false,[(7,25)]⟩,
  ⟨286,false,[(4,4)]⟩,
  ⟨350,false,[(8,22)]⟩,
  ⟨2398,true,[(2,1),(3,20),(4,6),(6,28),(8,23),(11,29)]⟩,
  ⟨10590,false,[(13,30)]⟩,
  ⟨2270,false,[(6,11)]⟩,
  ⟨8670,false,[(4,7)]⟩,
  ⟨2526,false,[(7,30)]⟩,
  ⟨10718,true,[(2,1),(3,2),(4,8),(6,13),(7,31),(8,32),(11,33),(13,34)]⟩,
  ⟨4340190,false,[(12,35)]⟩,
  ⟨9335774,false,[(4,7)]⟩,
  ⟨9202654,false,[(9,35)]⟩,
  ⟨2910,false,[(8,25)]⟩,
  ⟨547550,false,[(7,25)]⟩,
  ⟨6622,false,[(7,30)]⟩,
  ⟨545758,false,[(4,7)]⟩,
  ⟨19166,false,[(7,25)]⟩,
  ⟨17374,false,[(4,7)]⟩,
  ⟨3038,false,[(6,15)]⟩,
  ⟨19422,true,[(2,1),(3,2),(4,8),(6,16),(7,39),(8,43),(9,34),(11,44),(14,45)]⟩,
  ⟨543710,false,[(19,46)]⟩,
  ⟨7134,false,[(6,15)]⟩,
  ⟨23518,false,[(12,46)]⟩,
  ⟨547806,true,[(2,1),(3,2),(4,8),(6,16),(7,39),(8,40),(9,41),(11,42),(12,47),(14,48),(19,49)]⟩,
  ⟨139090910,false,[(17,50)]⟩,
  ⟨137950,false,[(7,25)]⟩,
  ⟨8795102,false,[(4,7)]⟩,
  ⟨8661982,false,[(9,35)]⟩,
  ⟨4332510,false,[(6,15)]⟩,
  ⟨11102,false,[(8,25)]⟩,
  ⟨6878,false,[(7,25)]⟩,
  ⟨14814,false,[(12,35)]⟩,
  ⟨13278,false,[(4,7)]⟩,
  ⟨11230,false,[(9,35)]⟩,
  ⟨15326,true,[(2,1),(3,2),(4,8),(6,17),(7,56),(8,57),(9,58),(11,59),(12,60),(13,48)]⟩,
  ⟨8666078,false,[(18,61)]⟩,
  ⟨4340702,false,[(17,61)]⟩,
  ⟨145886,false,[(12,35)]⟩,
  ⟨406494,false,[(4,7)]⟩,
  ⟨273374,false,[(9,35)]⟩,
  ⟨138206,false,[(6,15)]⟩,
  ⟨277470,false,[(18,61)]⟩,
  ⟨146398,false,[(17,61)]⟩,
  ⟨408542,true,[(2,1),(3,2),(4,8),(6,17),(7,26),(8,52),(9,64),(11,65),(12,66),(13,67),(17,68),(18,69)]⟩,
  ⟨8797150,false,[(23,70)]⟩,
  ⟨4602846,false,[(22,70)]⟩,
  ⟨12991454,true,[(2,1),(3,2),(4,8),(6,17),(7,26),(8,52),(9,36),(11,53),(12,54),(13,55),(17,62),(18,63),(22,71),(23,72)]⟩,
  ⟨147209182,false,[(27,73)]⟩,
  ⟨9206750,false,[(13,50)]⟩,
  ⟨678622,false,[(7,25)]⟩,
  ⟨685022,false,[(4,7)]⟩,
  ⟨551902,false,[(9,35)]⟩,
  ⟨678878,false,[(17,50)]⟩,
  ⟨555998,false,[(14,61)]⟩,
  ⟨162782,false,[(6,18)]⟩,
  ⟨687070,true,[(2,1),(3,2),(4,8),(6,19),(7,56),(8,76),(9,64),(11,77),(12,78),(13,79),(14,69),(17,80),(19,81)]⟩,
  ⟨139099102,false,[(22,82)]⟩,
  ⟨147225566,false,[(6,18)]⟩,
  ⟨9337822,false,[(18,82)]⟩,
  ⟨4872926,false,[(7,25)]⟩,
  ⟨947166,false,[(4,7)]⟩,
  ⟨814046,false,[(9,35)]⟩,
  ⟨4873182,false,[(17,50)]⟩,
  ⟨818142,false,[(13,50)]⟩,
  ⟨4881374,false,[(22,82)]⟩,
  ⟨4619230,false,[(6,18)]⟩,
  ⟨949214,false,[(14,70)]⟩,
  ⟨5143518,true,[(2,1),(3,2),(4,8),(6,19),(7,26),(8,86),(9,36),(11,87),(12,88),(13,89),(14,72),(17,90),(18,91),(19,92),(22,93)]⟩,
  ⟨139361246,false,[(27,94)]⟩,
  ⟨13532126,false,[(14,73)]⟩,
  ⟨147749854,true,[(2,1),(3,2),(4,8),(6,19),(7,26),(8,27),(9,36),(11,37),(12,38),(13,51),(14,74),(17,75),(18,83),(19,84),(22,85),(23,95),(27,96)]⟩]

private theorem five : PPos (adjoin (adjoin G 24) 5) := by
  rw [←append_coin,←append_coin]
  rw [root_model (g:=147749854) (L:=27) (d:=5)
    (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) (by decide +kernel)]
  exact cold_P (rows:=proof5) (by decide +kernel)

private theorem redundant (t : Int) : adjoin (adjoin G 8) t = Rep [8,20,t] := by
  rw [←append_coin,←append_coin]
  change Rep [16,20,28,8,t] = Rep [8,20,t]
  funext n
  apply propext
  constructor
  · intro p
    induction p with
    | zero => exact .zero
    | @step z c _ hc ih =>
      apply addRep ih
      have h8 : Rep [8,20,t] 8 := coin (by simp)
      have h20 : Rep [8,20,t] 20 := coin (by simp)
      simp only [List.mem_cons,List.not_mem_nil,or_false] at hc
      rcases hc with rfl|rfl|rfl|rfl|rfl
      · exact addRep h8 h8
      · exact h20
      · exact addRep h8 h20
      · exact h8
      · exact coin (by simp)
  · intro p
    induction p with
    | zero => exact .zero
    | @step _ c _ hc ih => exact .step ih (by simp at hc ⊢; omega)

private theorem legal_fixed {m t : Int} (four : m%4=0) (lo : 2≤t) (out : t%4≠0) :
    legal (adjoin G m) t := by
  refine ⟨lo,?_⟩
  rw [←append_coin]
  intro h
  have mod4 {n : Int} (v : Rep [16,20,28,m] n) : n%4=0 := by
    induction v with
    | zero => decide
    | @step _ c _ hc ih => simp at hc; omega
  exact out (mod4 h)

theorem paired_eight {q : Int} (hi : 17≤q) (qo : q%2=1)
    (p26 : PPos (Rep [8,20,26])) (p30 : PPos (Rep [8,20,30]))
    (tests : ∀ m∈eight q, legal (E q) m → NPos (adjoin (E q) m)) : NPos (T q) :=
  from_eight hi qo
    ⟨legal_fixed (by decide) (by decide) (by decide),redundant _ ▸ p26⟩
    ⟨legal_fixed (by decide) (by decide) (by decide),redundant _ ▸ p30⟩
    ⟨legal_fixed (by decide) (by decide) (by decide),five⟩ tests

end Sylver.EdgeTen
#print axioms Sylver.EdgeTen.paired_eight
