import RootLocalSteps
import LastEven

namespace Sylver.RootSmall
open LastEven FiniteStrategy
set_option maxRecDepth 30000
set_option maxHeartbeats 10000000

theorem win_2_3 : PPos (adjoin (adjoin root 2) 3) := by
  rw [←append_coin,←append_coin]
  change PPos (Rep [16,40,68,86,2,3])
  rw [root_model (g:=2) (L:=1) (d:=16)
    (by intro c h; simp at h; omega) (by decide) (by decide +kernel) (by decide +kernel)]
  exact RootLocalSteps.step0

theorem win_3_2 : PPos (adjoin (adjoin root 3) 2) := by
  rw [shift_comm]; exact win_2_3

theorem win_6_7 : PPos (adjoin (adjoin root 6) 7) := by
  rw [←append_coin,←append_coin]
  change PPos (Rep [16,40,68,86,6,7])
  rw [root_model (g:=167742) (L:=17) (d:=16)
    (by intro c h; simp at h; omega) (by decide) (by decide +kernel) (by decide +kernel)]
  exact RootLocalSteps.step30

theorem win_7_6 : PPos (adjoin (adjoin root 7) 6) := by
  rw [shift_comm]; exact win_6_7

theorem win_5_18 : PPos (adjoin (adjoin root 5) 18) := by
  rw [←append_coin,←append_coin]
  change PPos (Rep [16,40,68,86,5,18])
  rw [root_model (g:=692747230) (L:=29) (d:=16)
    (by intro c h; simp at h; omega) (by decide) (by decide +kernel) (by decide +kernel)]
  exact RootLocalSteps.step110

theorem win_18_5 : PPos (adjoin (adjoin root 18) 5) := by
  rw [shift_comm]; exact win_5_18

theorem win_9_10 : PPos (adjoin (adjoin root 9) 10) := by
  rw [←append_coin,←append_coin]
  change PPos (Rep [16,40,68,86,9,10])
  rw [root_model (g:=10769070590) (L:=33) (d:=16)
    (by intro c h; simp at h; omega) (by decide) (by decide +kernel) (by decide +kernel)]
  exact RootLocalSteps.step298

theorem win_10_9 : PPos (adjoin (adjoin root 10) 9) := by
  rw [shift_comm]; exact win_9_10

theorem win_14_9 : PPos (adjoin (adjoin root 14) 9) := by
  rw [←append_coin,←append_coin]
  change PPos (Rep [16,40,68,86,14,9])
  rw [root_model (g:=141058092219902) (L:=47) (d:=16)
    (by intro c h; simp at h; omega) (by decide) (by decide +kernel) (by decide +kernel)]
  exact RootLocalSteps.step573

end Sylver.RootSmall
#print axioms Sylver.RootSmall.win_14_9
