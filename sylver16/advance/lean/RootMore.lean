import RootExtension52
import LastEven
namespace Sylver.RootExtensions
open FiniteStrategy LastEven

theorem win_26_11 : PPos (adjoin (adjoin root 26) 11) := by
  rw [←append_coin,←append_coin]
  change PPos (Rep [16,40,68,86,26,11])
  rw [root_model (g:=2451333260928546814) (L:=61) (d:=16)
    (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) (by decide +kernel)]
  exact step3590

theorem win_22_15 : PPos (adjoin (adjoin root 22) 15) := by
  rw [←append_coin,←append_coin]
  change PPos (Rep [16,40,68,86,22,15])
  rw [root_model (g:=9482062756173448118270) (L:=73) (d:=16)
    (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) (by decide +kernel)]
  exact step10290

theorem win_41_11 : PPos (adjoin (adjoin root 41) 11) := by
  rw [←append_coin,←append_coin]
  change PPos (Rep [16,40,68,86,41,11])
  rw [root_model (g:=592900268343494113278) (L:=69) (d:=16)
    (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) (by decide +kernel)]
  exact step13361

theorem win_13_18 : PPos (adjoin (adjoin root 13) 18) := by
  rw [←append_coin,←append_coin]
  change PPos (Rep [16,40,68,86,13,18])
  rw [root_model (g:=578794372787265534) (L:=59) (d:=16)
    (by intro c hc; simp at hc; omega) (by decide) (by decide +kernel) (by decide +kernel)]
  exact FiniteStrategy.ThirteenCert.step3546

end Sylver.RootExtensions
#print axioms Sylver.RootExtensions.win_41_11
