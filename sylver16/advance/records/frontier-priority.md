# Public-record comparison for opening-16 frontier replies

The common history is $16,40,68,86$. In the pinned public campaign the position is recorded as having exhausted 32 odd obligations and still needing its even obligations. Both 58 and 82 occur in the list of 45 even moves. The scan README describes the beginning of pass P on 28 October 2026. Its presence on that list records an obligation, not the result of that obligation. The local November ledger likewise left both lines unanswered. [Pinned public status, line 40](https://github.com/rudi-cilibrasi/sylver-coinage/blob/f1a77d40e6d7a70ade36c0df1030dc8b8b5436d8/sylver/campaigns/r40-2026-10-23/scan/even_86.jsonl#L40) · [Description of pass P](https://github.com/rudi-cilibrasi/sylver-coinage/blob/f1a77d40e6d7a70ade36c0df1030dc8b8b5436d8/sylver/campaigns/r40-2026-10-23/scan/README.md#L77) · [November ledger](../../frontier-note/ledger.csv)

| Fifth move | Proposed sixth | Canonical parent | Canonical P destination | Destination greatest gap | Destination genus |
|---|---:|---|---|---:|---:|
| 58 | 87 | $16,40,58,68,86$ | $16,40,58,68,86,87$ | 197 | 109 |
| 62 | 85 | $16,40,62,68,86$ | $16,40,62,68,85,86$ | 223 | 116 |
| 82 | 53 | $16,40,68,82,86$ | $16,40,53,68,82,86$ | 163 | 96 |
| 66 | 515 | $16,40,66,68,86$ | $16,40,66,68,86,515$ | 625 | 325 |
| 74 | 91 | $16,40,68,74,86$ | $16,40,68,74,86,91$ | 201 | 115 |
| 90 | 89 | $16,40,68,86,90$ | $16,40,68,86,89,90$ | 203 | 118 |
| 114 | 67 | $16,40,68,86,114$ | $16,40,67,68,86,114$ | 205 | 113 |
| 130 | 59 | $16,40,68,86,130$ | $16,40,59,68,86,130$ | 197 | 111 |

The expanded audit also finds no direct labels and no one-move transfers to any of the 20,479 checked P records for 66, 114, and 130. There are no previously named finite public P ancestors of the displayed destinations for 66 and 114. One such ancestor passes the containment test for 130, namely $\langle16,40,59,330\rangle$. A containment test cannot determine whether the earlier search visited this particular descendant. Outcome verification is recorded in the [current ledger](../最新结果.md).

The same audit for 74 finds no direct label of its parent or child and no one-move transfer to a checked P key. The only named finite public P root passing the containment test is $\langle16,40,74,107\rangle$.

For 62, the audit finds no direct label of the parent or child and no one-move transfer to a checked P key. The only earlier named finite P root passing the containment test is $\langle16,40,86,101,154\rangle$.

For 90, the same two direct-label tests and the one-move transfer test return no match. The sole earlier named finite P root meeting the necessary containment condition is $\langle16,40,86,105,291\rangle$.

On 3 December 2026 the public repository's default branch still resolved to the revision used for the comparison. Its final merge reports the outstanding even side of the four-move position. [Default-branch commit inspected](https://github.com/rudi-cilibrasi/sylver-coinage/commit/f1a77d40e6d7a70ade36c0df1030dc8b8b5436d8)

All six named numbers are minimal generators at each destination. The two parent keys and the two destination keys have no direct N or P label in the 305,011-key shared cache or the 308,280-key frozen snapshot. They also have no direct outcome in the recovered scan records. The scan extraction recovered 1,616 distinct P keys and 2,734 distinct N keys. The union of checked named public P records, including earlier cited results and the pinned copy of Sicherman's table, has 20,479 distinct entries. [Cilibrasi's public campaign](https://github.com/rudi-cilibrasi/sylver-coinage/tree/f1a77d40e6d7a70ade36c0df1030dc8b8b5436d8/sylver/campaigns/r40-2026-10-23) · [Sicherman's P table](https://sicherman.net/sylver/ppos.html)

**Exact-transfer check.** For each parent, no safe move leads to any of the 20,479 recorded P keys, including moves other than the displayed winning reply. This test has no cutoff on the value of a move. If adding the legal number $w$ changes a monoid into $P$, then $w$ is a minimal generator of $P$. Every other minimal generator of $P$ already occurs in the parent’s minimal generating set. Therefore only keys differing from the parent's generator set by one new generator can qualify. The audit normalizes the union with that generator and compares it to the candidate key. The earlier local archive root names yield no one-move transfer at either parent.

**Scope of the priority statement.** Both are newly documented winning replies relative to these named and reconstructed public records and the earlier local ledger. The previously published gate and its 45 obligations are prior work. A public finite search can visit unlisted intermediate positions. For 58 → 87, none of the checked, named finite public P roots can have the target among its descendants, since each contains an old generator that is still a gap in the new target. For 82 → 53, three earlier finite P roots pass that necessary containment test: $\{16,40,53,214\}$, $\{16,40,82,135,349\}$ and $\{16,40,86,101,154\}$. The audit does not determine whether earlier solvers visited the destination internally. Neither destination can be a descendant of the explicitly rooted finite DAGs of the two pre-existing local manuscripts. This audit does not establish worldwide priority, winning-move uniqueness, or the size of a proof certificate.

## Reproduction

[audit_frontier_priority.py](audit_frontier_priority.py) checks the shared cache's Git blob ID `62f5c160e3052b2fe5cae7f9dcdd47982675d047` and the uncompressed frozen JSON's SHA-256 `a12be34887e78877314dbaed3ee7e23546c50e16365f17b25a9661911ea30092`. The public scan inputs are the reply-40 `scan/` directory at revision `f1a77d40e6d7a70ade36c0df1030dc8b8b5436d8`. The parser reads native `move=` lines with recovered generator lists, structured JSONL rows, structured evidence tables, JSON log records and recognizable pair-search outcomes. It leaves free narrative claims and undocumented solver states outside the extracted dataset. The finite W/L certifiers are separate from this provenance audit.

    python -B audit_frontier_priority.py PATH_TO_CACHE PATH_TO_FROZEN_JSON_GZ PATH_TO_SCAN
