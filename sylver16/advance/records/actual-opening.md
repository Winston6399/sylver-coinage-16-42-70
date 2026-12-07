# An exact first odd win above 16,40 and complete odd replies to 16,44

**The first multiple of four.** After the opening moves $16,40$, the smallest legal third move divisible by four admitting a winning odd fourth move is **116**. At 116 the player making the fourth move wins by choosing 35. This latter winning move was found by Cilibrasi and certified in the earlier manuscript. The new part is the sharp lower bound. The previous proof had reached only 84 on this sequence. [Earlier results and certificate for 116](../../README.md) · [Cilibrasi's pinned campaign record](https://github.com/rudi-cilibrasi/sylver-coinage/blob/f1a77d40e6d7a70ade36c0df1030dc8b8b5436d8/sylver/campaigns/r40-2026-10-23/RESULT.md)

For third moves $4q$ with $q$ odd, the earlier result eliminates all odd fourth moves through $q=21$. For each odd $q\ge11$, only the four moves $q-6,q-2,q+2,q+6$ can fail the ender test. For $q=23,25,27$ these four moves all lose. Each ordered pair in the table gives the attempted move followed by a winning response. The response leads to a P-position.

| Third move | All nonender odd fourth moves and refutations |
|---|---|
| 92 | $17\to27$, $21\to75$, $25\to43$, $29\to86$ |
| 100 | $19\to26$, $23\to27$, $27\to17$, $31\to37$ |
| 108 | $21\to62$, $25\to53$, $29\to42$, $33\to100$ |

The only legal third moves divisible by eight are 8 and 24 because $\langle16,40\rangle=8\langle2,5\rangle$. After either, the normalized base is $\mathbb N_0$ or $\langle2,3\rangle$, respectively. Each contains all odd $t\ge3$ and is symmetric. Therefore the resulting actual position is an ender for every such $t$ with an available move other than 1. This covers all smaller legal multiples of four. The result leaves open whether any of 92, 100 or 108 wins as a third move.

**A second-move exclusion.** After just $16,44$, every proper odd third move loses. The base $\langle4,11\rangle$ is symmetric with Frobenius number 29. For each odd $t>29$ it already represents $t$. Consequently the semigroup after this move is symmetric by the Quiet End Theorem. For $3\le t\le29$ the seven nonender positions and their winning replies are

$$
5\to18,\quad 9\to10,\quad 13\to20,\quad 17\to73,\quad
21\to43,\quad 25\to26,\quad 29\to42.
$$

The remaining odd moves in this interval give enders by direct gap arithmetic. Thus a winning response to the second move 44, if one exists, must be even. The result is about the entire odd class, while the actual outcome of $16,44$ still depends on the even options.

## Comparison with recorded outcomes

The references for this comparison are the pinned 305,011-row cache, the frozen outcome snapshot, the parseable search rows from the same reply-40 campaign, the campaign’s explicitly recorded P destinations, and the published two-number and P tables. These comparisons use the minimal set of generators. [Sicherman's two-number table](https://sicherman.net/sylver/mnlist.html) · [Sicherman's P table](https://sicherman.net/sylver/ppos.html)

- In the 44 row the P destinations after responses 73, 43 and 42 are absent from the checked P records. For the first two, the losing status of the *attempt* 17 or 21 also follows indirectly from Sicherman's lists for $\{16,17\}$ and $\{16,21\}$. The destination after $29\to42$ is $\langle16,29,42,44\rangle$. The other four destinations in the row occur in earlier records.
- For the 92 row the two P destinations $\langle16,21,40,75,92\rangle$ and $\langle16,25,40,43,92\rangle$ were absent from the checked P records. The other two were found there.
- All four destinations in the 100 row were previously present. In each case the number 100 is redundant in the P destination. The respective wins can be recovered from Cilibrasi's odd-third-move sweep by transposition. [Original four search entries](https://github.com/rudi-cilibrasi/sylver-coinage/blob/f1a77d40e6d7a70ade36c0df1030dc8b8b5436d8/sylver/campaigns/r40-2026-10-23/scan/odd_answers.out)
- All four P destinations in the 108 row were absent from the checked P records. Each has five minimal generators. In particular, the winning reply 100 after $16,40,108,33$ produces $\langle16,33,40,100,108\rangle$, with genus 104. The replay checks this root against all its safe options.

## Independent replay

[verify_opening_rows.py](verify_opening_rows.py) uses the project’s [P-only recursive verifier](../../verify_cold.c). For each row it computes the normalized base’s Frobenius number, checks the ender condition on every unlisted move up through that value, checks each displayed reply is legal, and replays the indicated P root. The unbounded tail follows from symmetry of the normalized base, membership above its Frobenius number and the Quiet End Theorem. On 64-bit Linux, run from this directory

    clang -O3 -std=c11 -mssse3 -fPIC -shared ../../verify_cold.c -o verify_cold.so
    python -B verify_opening_rows.py ./verify_cold.so

The compact archives [second44.gz](second44.gz) and [reply40-rows.gz](reply40-rows.gz) contain 444,872 and 968,522 independently checked P labels for the second move 44 and the 92/100 rows respectively. The [108 archive](reply40-108.gz) has 2,078,288 independently checked P labels and covers its four P roots. The reported counts apply to each archive separately and overlap between archives.

[OpeningReductions.lean](formal/OpeningReductions.lean) proves the full unbounded arithmetic reductions for the 44 row and all three new reply-40 rows from the game’s ender definition. Lean 4.24.0’s axiom audit reports only `propext`, `Classical.choice` and `Quot.sound` for both `second_44` and `reply_40_rows`. The finite P targets are independently certified by the C verifier described above.
