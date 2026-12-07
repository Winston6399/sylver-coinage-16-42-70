import ThirteenBlock27

namespace Sylver.FiniteStrategy

set_option maxRecDepth 40000
set_option maxHeartbeats 10000000


theorem winsThirteen : PPos (Rep [16,40,18,13]) := by
  rw [root_model (g:=578794372787265534) (L:=59) (d:=13)
    (by intro c h; simp at h; omega) (by decide)
    (by decide +kernel) (by decide +kernel)]
  exact ThirteenCert.step3546

end Sylver.FiniteStrategy
