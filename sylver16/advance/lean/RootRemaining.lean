import RootSmall
import RootFour

namespace Sylver.RootRemaining
open LastEven

def solved : List (Int × Int) := [(2,3),(3,2),(6,7),(7,6),(5,18),(18,5),(9,10),(10,9),(14,9),(4,6)]
def required : List (Int × Int) := [(8,14),(12,14),(20,34),(22,15),(24,10),(26,11),(28,38),(30,17),(34,79),(36,50),(38,79),(42,41),(44,33),(46,19),(50,61),(52,21),(54,52),(58,87),(60,127),(62,85),(66,515),(70,21),(74,91),(76,83),(78,83),(82,53),(90,89),(92,645),(94,189),(98,261),(106,199),(110,277),(114,67),(122,109),(130,59),(138,271),(146,317),(162,137),(178,139),(13,18),(17,27),(19,26),(23,145),(25,46),(29,71),(31,30),(35,39),(37,41),(41,11),(45,11),(47,51),(49,22),(55,42),(57,155),(65,141),(69,111),(73,50),(81,114)]

theorem count : required.length=58 := by decide

private theorem solvedP : NamedP solved := by
  intro r hr
  simp only [solved,List.mem_cons,List.not_mem_nil,or_false] at hr
  rcases hr with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact RootSmall.win_2_3
  · exact RootSmall.win_3_2
  · exact RootSmall.win_6_7
  · exact RootSmall.win_7_6
  · exact RootSmall.win_5_18
  · exact RootSmall.win_18_5
  · exact RootSmall.win_9_10
  · exact RootSmall.win_10_9
  · exact RootSmall.win_14_9
  · exact RootFour.win_4_6

private theorem cover : (evenWitnesses++oddWitnesses).all (fun r =>
    decide (r∈solved ∨ r∈required ∨ r.swap∈required))=true := by decide +kernel

theorem from_58_targets (assumed : NamedP required) : PPos root := by
  have all : NamedP (evenWitnesses++oddWitnesses) := by
    intro r hr
    have c:=of_decide_eq_true (List.all_eq_true.mp cover r hr)
    rcases c with h|h|h
    · exact solvedP r h
    · exact assumed r h
    · rw [shift_comm]; exact assumed r.swap h
  exact from_77_targets (fun r h => all r (List.mem_append_left _ h))
                         (fun r h => all r (List.mem_append_right _ h))

end Sylver.RootRemaining
#print axioms Sylver.RootRemaining.from_58_targets
