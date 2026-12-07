# Reproducing the results after the opening 16

## The replies 42 and 70

From the directory containing `sylver16`, replay the packaged vectors with Python 3. In the arXiv archive this directory is `anc`.

```sh
cd sylver16/advance
python -B records/opening70_close.py records/42-70-layer513.json --out replay.json
python -B records/opening70_predecessors.py
python -B records/opening70_alternate.py
python -B records/opening70_bounds.py
python -B records/opening70_reverse.py
python -B lean/verify_release.py
```

The first command reconstructs P separately with each implementation's data. Compare `replay.json` with `records/42-70-complete-check.json`. Each proof contains 11 losing and 213 winning all-even positions. The check covers 8,171 entries through 513 and a further 403 entries through 557 for the branch 68 then 22. The remaining commands replay the alternative 919 proof (6 losing and 87 winning all-even positions), the sharp bounds 417 and 1835, and the reverse even minimum 42, then compile the 51 selected Lean modules. Supply Lean 4.24.0 on PATH or use the --lean option. The second command independently enumerates the 11,428 predecessors that win by 42 and the 75 that win by 70.

To recompute both pairs of vectors from scratch on x86-64 Linux with BMI2, run the following commands from `sylver16/advance`. The layer file for the main run occupies several GiB of working storage. Use distinct output files for the two domains.

```sh
clang -O3 -DWIDE -mpopcnt -mbmi2 -fPIC -shared arena/parity.c -o half.so
clang -O3 -DSPARSE -mpopcnt -mbmi2 -fPIC -shared arena/arena.c arena/ideal_walk.c -o layer.so
python -B arena/parity.py ./half.so 8 21 35 --through 513 --database main.sqlite
python -B arena/search.py ./layer.so 8 21 35 --through 513 --all-odd --save-every 1000 --checkpoint main.gz
python -B arena/parity.py ./half.so 8 11 21 34 36 --through 557 --database small.sqlite
python -B arena/search.py ./layer.so 8 11 21 34 36 --through 557 --save-every 1000 --checkpoint small.gz
python -B records/opening70_close.py main.gz --db main.sqlite --extra-db small.sqlite --extra-layer small.gz --out fresh.json
```

To reconstruct the long rows for fourth moves 68 and 110, use `arena/extend_subtree.py ./half.so main.sqlite --half 8 21 35 34 --through 1997 --all-hits --out tail68.json` and replace 34 by 55 and 1997 by 1097 for 110. For the independent scan use `arena/search.py ./layer.so 8 21 35 34 --through 1997 --all-odd --result independent68.json`, and likewise 55 and 1097 for 110. These scans return the singleton odd lists 1835 and 919.

The last command writes regenerated first-hit vectors to the records directory. To reproduce the 25 ordinary rows and all their children, follow the earlier 97-layer atlas instructions below. The modules `Reply70Small`, `Reply70Offsets`, `Reply70Outcome` and `Reply70Diagonal` supply the kernel-checked reductions, four ordinary rows, the interval theorem and the two-parameter semigroup formula. Numerical P labels for the full root proof use the computer certificates.


## Complete outcome at 16,40,68,86

From the directory containing sylver16, build half.so as below. The following commands compute the full domain, read the root outcome, and reconstruct witnesses for all 77 finite obligations. The domain contains 114,659,038 normalized pairs. The resulting root has no winning or unknown options. The extracted table is supplied in advance/frontier/R-witnesses.json.

    python -B sylver16/advance/arena/parity.py ./half.so 8 20 34 43 --through 1025 --database root.sqlite
    python -B sylver16/advance/arena/winning_set.py root.sqlite --coins 16 40 68 86
    python -B sylver16/advance/frontier/prove_root.py root.sqlite --out witnesses.json

The independent layer replay for the final nine cases uses the following command. It reproduces all nine first hits, ending with 92 at 645. The raw hit records and the final domain summary are in advance/frontier/R-layer-run.json. Together with the archived earlier checks this gives independent outcomes for all 21 previously unresolved even options.

    python -B sylver16/advance/arena/search.py ./layer.so 8 20 34 43 --through 645 --watch 92 94 98 106 110 138 146 162 178 --hits witnesses.jsonl

The layer scan also proves the entire four-move result independently of the half-first database. In the preceding command, add `--checkpoint layer.gz` to retain the final layer engine state. Run either command below. The first extracts the first-hit vector directly from the snapshot and the second reads the archived vector. Both reconstruct the four small periods from ordinary finite game trees and conclude P using 15 P and 182 N all-even boards.

    python -B sylver16/advance/frontier/layer_root.py layer.gz --out independent.json
    python -B sylver16/advance/frontier/layer_root.py sylver16/advance/frontier/R-layer-first.json --out independent.json

## Other frontier computations

Compile half.so and layer.so using the commands below. These commands recover the exact outcome at 90, the eleven least odd responses and the domain counts.

    python -B sylver16/advance/arena/parity.py ./half.so 8 10 14 45 --through 4097 --database g4-90.sqlite
    python -B sylver16/advance/arena/winning_set.py g4-90.sqlite --coins 16 20 28 90
    python -B sylver16/advance/arena/search.py ./layer.so 8 10 14 45 --through 625 --all-odd
    python -B sylver16/advance/arena/parity.py ./half.so 8 10 14 79 --through 16385 --prioritize 90 94 98 102 106 110 114 118 122 126 130
    python -B sylver16/advance/arena/search.py ./layer.so 8 10 14 79 --through 2963 --watch 90 94 98 102 106 110 114 118 122 126 130 --hits watched.jsonl
    python -B sylver16/advance/theory/g4_counts.py --verify 7 9 11 13 41 43 45 79 109 157

For the two additional frontier rows run parity.py and search.py on half-generators 8 20 30 34 43 through 127, or 8 20 34 43 61 through 109. Both commands find the least winning odd reply. Lean checks the gap invariants and structural lemmas. The large game outcomes use native computational proofs.

The common prefix is (16,40,68,86). Winning refers to the player naming the last move. Each separate enumeration builds its game table from scratch.

Run these commands in the directory containing the `sylver16` folder (in the arXiv source archive, change to `anc` first). Use a little-endian x86-64 machine with SSSE3, SSE4.1, POPCNT and BMI2, Clang, and 64-bit Python 3.10 or newer. Use regular Python mode so that the checkers' assertions are active. These are CPU computations.

```sh
clang -O3 -std=c11 -mssse3 -msse4.1 -mpopcnt -mbmi2 -fPIC -shared sylver16/advance/frontier/enumerate.c -o enumerate.so
clang -O3 -std=c11 -mssse3 -fPIC -shared sylver16/verify_cold.c -o verify_cold.so
clang -O3 -std=c11 -mpopcnt -fPIC -shared sylver16/advance/arena/parity.c -o parity.so
python -B sylver16/advance/frontier/replay_82.py --enumerate ./enumerate.so --moves 16 40 68 86 58 87
python -B sylver16/advance/frontier/replay_82.py --enumerate ./enumerate.so --moves 16 40 68 86 62 85
python -B sylver16/advance/frontier/replay_82.py --enumerate ./enumerate.so --moves 16 40 68 86 74 91
python -B sylver16/advance/frontier/replay_82.py --enumerate ./enumerate.so --moves 16 40 68 86 76 83
python -B sylver16/advance/frontier/replay_82.py --enumerate ./enumerate.so --moves 16 40 68 86 78 83
python -B sylver16/advance/frontier/replay_82.py --enumerate ./enumerate.so --moves 16 40 68 86 82 53
python -B sylver16/advance/frontier/replay_82.py --enumerate ./enumerate.so --moves 16 40 68 86 90 89
python -B sylver16/advance/frontier/replay_82.py --enumerate ./enumerate.so --moves 16 40 68 86 114 67
python -B sylver16/advance/frontier/replay_82.py --enumerate ./enumerate.so --moves 16 40 68 86 130 59
python -B sylver16/advance/frontier/cone.py ./enumerate.so 69
python -B sylver16/advance/frontier/cone.py ./enumerate.so 71 --all-subcolumns
python -B sylver16/advance/frontier/cone.py ./enumerate.so 73 --all-subcolumns
python -B sylver16/advance/frontier/verify_bound.py ./enumerate.so --least-87
python -B sylver16/advance/arena/parity.py ./parity.so 8 20 33 34 43 --through 515
python -B sylver16/advance/arena/parity.py ./parity.so 8 20 34 37 43 --through 91
clang -O3 -mpopcnt -mbmi2 -DWIDE -fPIC -shared sylver16/advance/arena/parity.c -o wide.so
python -B sylver16/advance/arena/parity.py ./wide.so 8 20 31 34 43 --through 85
python -B sylver16/advance/arena/parity.py ./parity.so 8 20 34 43 45 --through 89
for t in $(seq 3 2 53); do python -B sylver16/advance/frontier/verify_bound.py ./enumerate.so --column "$t" || exit 1; done
python -B sylver16/advance/theory/period/long_p.py ./verify_cold.so sylver16/advance/theory/period/all-moves.gz --precursor
python -B sylver16/advance/theory/period/predecessors.py
```

The seven individual enumerations should report P, with 330956343, 419396756, 672285329, 162224853, 909214827, 521688887 and 362541620 enumerated boards respectively. Run each in its own process. For 62, 66, 74 and 90 the parity programs take the generators of the even half and should report 85, 515, 91 and 89 as their first winning odd anchors. The column loop rechecks the minimum 53 across all 21 old rows. Only the 53 column should report a winning pair, (82,53). The all-even verifier proves the five-generator P position and the complete winning set 38,55 at its predecessor. The 27 distinct one-move predecessors split into groups of 17, 5, 3 and 2.

To verify the odd-move threshold at 116, run the small earlier cases, the two larger earlier cases, the new rows 92, 100 and 108, and the positive witness at 116. The third command group also checks the complete odd exclusions at the second move 44.

```sh
python -B sylver16/verify.py --odd-only
python -B sylver16/advance/records/verify_opening_rows.py ./verify_cold.so
python -B sylver16/verify_cold.py ./verify_cold.so sylver16/certificates/116-35-verified.gz sylver16/responses-116.csv
```

For the arithmetic theorems, use Lean 4.24.0. The build starts in an empty temporary directory and prints the logical dependencies.

```sh
python -B sylver16/advance/lean/verify.py
```

Lean proves that the specified 29 finite P destinations together with two classical P positions imply that the five-generator all-even position is P. It proves the game-theoretic tail used at the predecessor. The finite strategy archives are checked by the Python/C replay. The replay outcomes currently enter this Lean statement as hypotheses. The public-record audit and the identification of research contributions are documentary claims.

Lean also proves that a losing four-move position (16,40,68,86) forces a winning odd move after 178. It verifies determinacy for a board containing every sufficiently large even integer. In the small position (16,40,18), both winning moves 5 and 13 have complete kernel proofs. The 13 proof uses 3,547 local labels and 12,291 checked edges.

The forced odd reply after 178 must belong to the half-semigroup generated by 8,20,34,43. For each of the displayed finite roots, Lean checks its exact Frobenius number, genus, the indecomposability of each named generator, and the restoration of the winning move above the Frobenius number conditional on the finite P result. The 69 enumeration should report 585376468 boards and no winning row among the 45 even fifth moves. The 73 column should return only row 50 after 706882355 boards.

In the full research archive the following command checks the common lower bound, including the attaining root, using the compressed strategies. In the compact arXiv upload the column loop regenerates the outcomes from the game rules.

    python -B sylver16/advance/frontier/verify_high.py ./verify_cold.so --full

The full research archive includes the discovery programs and dated comparison notes. For the independent half-first algorithm use `arena/parity.py`. For the layer-first algorithm use `arena/search.py`. The arXiv source includes the half-first algorithm and Lean proofs of its move identities.

## Fourth moves after an even second and an odd third

From the same directory, the following builds verify the 28 finite four-generator destinations and regenerate the complete small-fourth-move tables. The 28-root replay verifies 1,727,613 losing nodes. The table JSON uses zero for a generator already contained in the monoid generated by 16 and the proposed fourth move. Check original move legality before looking up the reduced pair.

~~~sh
clang -O3 -mssse3 -msse4.1 -mpopcnt -mbmi2 -shared -fPIC sylver16/advance/records/third_hints.c -o thirds.so
clang -O3 -mssse3 -msse4.1 -mpopcnt -shared -fPIC sylver16/advance/records/absolute_labels.c -o labels.so
python -B sylver16/advance/records/verify_thirds.py ./thirds.so ./labels.so sylver16/advance/records/opening-fourths.csv
for m in 3 5 7 9 11 13 15 17; do
  python -B sylver16/advance/records/fourth_atlas.py ./thirds.so ./labels.so "$m" "atlas-$m.json"
done
clang -O3 -DSPARSE -mpopcnt -mbmi2 -fPIC -shared sylver16/advance/arena/arena.c sylver16/advance/arena/ideal_walk.c -o layer.so
clang -O3 -DWIDE -mpopcnt -mbmi2 -fPIC -shared sylver16/advance/arena/parity.c -o half.so
python -B sylver16/advance/arena/verify_four_move_sets.py ./half.so ./layer.so
~~~

Lean proves the equality of the original and reduced fourth-move boards and the equivalence for a legal winning fourth move. The numerical labels in these eight tables are independently replayed in C. The strengthened reduction for the five-generator position in Theorem 1 uses 29 finite destinations and one classical position, the monoid generated by 8 and 14.



For the 16,29 row, compile the enumerator from third_hints.c and the separate verifier from wide_replay.c as specified in the source tree (enable THREAD_REPLAY for multithreading), then run `python -B sylver16/advance/records/pair_probe.py ./thirds.so ./wide.so 29 --slots 25 --out pair-29.json`. The exact child count is 209 and the only winner is 278.

For the bound 222, use the ordinary anchors 301 and 303 and run `g4_bound.py` on the half-first domain (8,10,14,157) through 257 with supplements (8,10,14,109) through 16385 and (8,10,14,75,81) through 65537. The two ordinary outputs and the combined result are in the ancillary records directory.

RootModels verifies exact arithmetic membership for all 77 root destinations. RootLocalSteps and RootSmall verify nine listed P targets using a 574-node proof, and RootFour verifies the tenth, 4 followed by 6. RootExtension00 through RootExtension52 contribute 12,238 further local labels. RootMore and Root54Targets certify six additional table rows, including two commutations. The additional 1,090 ordinary labels in Root45Certificate verify the 45,11 row. Seventeen of the 77 rows now have unconditional Lean proofs. The remaining 60 rows reduce to 53 distinct P premises. Run records/formal/build_root45.py to regenerate this module, then check Root45Certificate.from_53_targets with the same Lean toolchain. RootConsequences verifies the three shallow implications and the infinite family from the root P condition.

For the second reply-40 branch, use `layer_root.py` with the archived `54-layer-first.json`, `--domain 8 20 27 38` and `--out result.json`. Set `--target 8 20 27 30 --expect P` for the 60 board, or `--expect N` for the 76 board. The latter has `winning_even=[60]`, no unclassified even move and no winning odd move.

Add `--layer sylver16/advance/records/g4-first109.json` to the g4_bound.py command to verify every even exclusion from 90 to 218 against the independent layer vector.

For the full 16,40,54 row run layer_root.py on records/parent54-first.json with --domain 8 20 27 --expect N --out parent.json. Compare with parent54-layer.json. To reproduce the half-first result use half-generators 8 20 27 through 1025. For the higher bound 230 include the additional half-first supplement 8 10 14 105 111 through 16385 and use the 291 domain through 277 for g4_bound.py. The 109 layer file checks the earlier 222 bound.

From the records directory, run `python -B g4_222_replay.py g4-first109.json g4-222-first.json g4-226-replay.json` to verify the two final even exclusions independently. Expected replies are 210 against 222 and 115 against 226.

For the 190 and 194 rows run layer_root.py on records/g4-222-standalone-first.json with --domain 8 10 14 105 111 and --expect N. Use --target 8 10 14 95 and --target 8 10 14 97 respectively. Compare winning_even and unclassified_even with records/g4-190-194.json. Run the same command without --target and with --expect P to verify the 210,222 destination without any period dependency. The nine canonical old P labels used for the 76 bound are in records/audit-76-194.json. Fourth76Count.at_most_five reduces the counting claim to the earlier odd exclusions and six named even exclusions.

QuarterWindow.from_tests and QuarterWindow.count give the general 5g reduction without numerical game labels. Window76Transfers.from_56_at_43 specializes the reduction using 14 explicit winning replies. Run window76.py --max-q 511 --out audit.json for the independent shortest-path audit of all 235 odd parameters from 43 to 511. Each row from q=77 has exactly the predicted 56 residual tests. The two full layer-first odd scans at 190 and 194 use search.py with half-generators 8 10 14 95 and 8 10 14 97 respectively, --all-odd and --through 10795 or 12351.

Window76Transfers.four_and_windows proves the equivalence given the archived short and odd exclusions. Window76Packing.five_rows proves the joint test for five distinct parameters in one residue class modulo eight. Compare the results in 60-74-76.json and 76-62-78-full.json with 60-62-layer-proof.json. To recreate that independent certificate use layer_root.py with 60-62-first.json, --domain 8 20 30 31 --expect P. The ordinary 68 to 29 witness also appears in 60-68-29.json. The upper search limits 3087 and 5475 in g4-230-options.json and g4-234-options.json close the odd tails only. At each board its indicated odd reply suffices to exclude the fourth move. At 238 the odd reply 1255 is unique through its restoration bound 1517. See g4-238-options.json and g4-bound242.json.

To run the independent symmetric-semigroup audit, execute python -B quarter_audit.py --genus 9 --max-q 65 --out audit.json and compare with quarter-audit.json. For the wide layer implementation replace -DSPARSE by -DLAYER_COLUMNS in the layer compilation command.

From the records directory run `python -B type_two_audit.py --genus 9 --max-q 65 --out type2.json` and `python -B g4_eight_audit.py --last 511 --out eight.json`. Compare with type-two-audit.json and g4-eight-audit.json. Expected figures are 61 semigroups, 1,628 rows and 167,981 moves for the former and 248 rows and 104,532 moves for the latter. The Lean entry points are TypeTwo.exclude, TypeTwoCount.exact_count, TypeTwoCount.offset_spec and Sylver.EdgeTen.paired_eight. For the independent 74 certificate use layer_root.py on 60-74-first.json with --domain 8 20 30 37 --expect P --out replay.json.

The contiguous bound and all stored replies appear in g4-bound270.json. After 266 the response is 2405. Compare the full list at 262 and the open row at 270 with g4-262-270-options.json. For 16,44,46 regenerate the half-first domain 8 22 23 through 513 and supplement 8 22 23 26 through 4097. For each odd fourth move 3 through 37 at reply 44, run reply44_slices.py with the enumerator and wide verifier used for pair_probe.py, then compare the refuted_even_thirds field to 44-odd-slices.json.

For the closed formulas in the opening family run `python -B family_audit.py --last 128 --out family.json` and compare with family-audit.json. Recheck the four residual labels at G+222 using g4_twelve_replay.py DATABASE --out four.json and compare with g4-222-four-tests.json. A sufficient half-first database has generators 6 8 10 111 113 with odd bound 5821. The two even test moves are evaluated by querying their indicated odd winning responses.

To reproduce the bound 282, run g4_paired270.py with the ordinary enumerator built from third_hints.c and --out bound.json. Compare with g4-bound282.json. The independent odd-layer vector g4-270-layer-first.json can be regenerated with search.py on 8 10 14 135 through the odd limit in that file. Include --all-odd and --checkpoint, then read the checkpoint with layer_root.read_first_hits. The q=135 game implication uses EdgeTen.paired_eight (file EdgeSources.lean); the parametric opening family uses OpeningFamily.exclude.

Recompute the supplementary odd fourth moves with search.py using half-generators 8 10 14 35 through 277 and 8 10 14 21 through 279, both with --all-odd and --result. Compare odd_wins with g4-odd-277.json and g4-odd-279.json, respectively.

For 16,33 use the same pair_probe.py workflow as for 16,29 with positional argument 33, --slots 27, and --out pair-33.json. A completed replay reports 239 safe moves, a unique winning move 86 and 56,222,729 verified P nodes in the recorded run. Parallelize with --workers when wide_replay.c has been built with THREAD_REPLAY.

OpeningFamilyCount.test_count checks the exact length of the executable list, and OpeningFamilyCount.finite_test checks its sufficient outcome test. The parameter assumptions are m at least one and q odd above 8m-2.

For the exact exceptional replies in the odd fourth-move family, run python -B odd_gluing.py from the records directory and compare the JSON output with odd-gluing.json. Expect 2,536 gluings and 163,996 safe moves. Run python -B gluing_threshold.py and compare with gluing-threshold.json for 5,113 general cases. OddFourth.two_tests and OddFourth.unique_winner check the opening family. Gluing.restored, Gluing.stable, Gluing.menu_exact and Gluing.all_tests cover arbitrary moduli using a Bézout witness for coprimality.

For the manuscript bound 286, run python -B g4_verified282.py LIBRARY using the compiled third_hints.c library. Match each returned record against g4-282-ordinary-complete.json. The eight ordinary P destinations are independent of the half-first calculation. Use g4_odd_cone.py with anchor 325 for the fifth move 651 after 285. The 283 to 149 ordinary replay also appears in g4-282-ordinary-complete.json.

## Reply 38

From the frontier directory run

    python -B layer_root.py ../records/38-72-half-first.json --domain 8 19 36 --expect P --out replay38.json

Compare with 38-72-half-proof.json. The independent projection uses 10 P and 139 N all-even nodes. To rebuild the first-hit vector, run arena/parity.py with half generators 8 19 36, --through 369 and --database c72.sqlite using the wide parity library. Run records/reply38_half_proof.py c72.sqlite --hits first.json --proof proof.json and records/reply38_c72.py c72.sqlite --out seven.json. The 78 extension uses the same parity command with half generators 8 19 36 39, --through 505, --from-database c72.sqlite and a fresh database c78.sqlite. Run records/reply38_atlas.py c72.sqlite --supplement78 c78.sqlite --out atlas.json. The initial atlas has 68 rows with a witness, including 59 complete sets of winning fifth moves. Only the sets in rows marked complete can be interpreted as exhaustive. Reply38.from_moves checks the sufficiency of the 68 finite obligations in Lean.

The final atlas has 68 complete rows and 130 ordered winning fifth moves. From the directory containing sylver16, use the following commands after building wide.so and the c72.sqlite prefix through 369. A fresh database at each indicated bound gives the same result.

    python -B sylver16/advance/arena/parity.py ./wide.so 8 19 36 --through 2049 --from-database c72.sqlite --database high.sqlite
    python -B sylver16/advance/arena/parity.py ./wide.so 4 8 19 36 --through 8193 --database m8.sqlite
    python -B sylver16/advance/arena/parity.py ./wide.so 8 19 36 17 22 --through 8193 --database m34-44.sqlite
    python -B sylver16/advance/records/reply38_atlas.py high.sqlite --extra m8.sqlite m34-44.sqlite --out atlas.json
    python -B sylver16/advance/records/reply38_window.py high.sqlite atlas.json --last 2049 --out window.json
    python -B sylver16/advance/frontier/layer_root.py sylver16/advance/records/38-72-high-first.json --domain 8 19 36 --target 8 19 36 47 49 --expect P --out reciprocal.json

Compare the outputs to 38-72-atlas-2049.json, 38-72-odd-window.json and 38-72-94-98-proof.json. The odd window has 841 rows and 1,304 ordered winning replies. It includes direct legal-move enumeration at its endpoints. For public provenance compare each row with the reply field of the October audit linked in the paper. Count each direction separately when both directions occur in the finite atlas.

The early_odd field gives direct enumeration through 367. Combining both odd ranges with the even rows gives 1,067 fourth moves and 1,717 winning responses. Reply38.reverse_pair and Reply38.large_odd_window formalize the order reversal and the displacement bound conditional on the finite table.

An independent ordinary minimax, with no databases, recomputes every legal fifth move at the six small odd roots of genus at most 60. Run records/reply38_cold_rows.py and compare with 38-72-cold-rows.json. The calculation visits 50,072 different positions.

For the 16,40,76 branch, 76-even-prefix90.json lists the fourth moves congruent to two modulo four and their witnesses through 90. Replay an ordinary destination by importing verify_board from records/reply38_ordinary.py and passing the ordinary enumerator path, wide verifier path, the tuple (16,40,76,e,w), 25 slots, and a 2,000,000,000-node budget. The independently replayed P-node counts at (90,39), (114,23), and (114,31) are 3,099,885, 174,845, and 1,039,158. The file 76-90-114-provenance.json gives the parity reconstruction parameters. The files 76-90-114-prior.json and 76-even-through398-cross-domain.json record the comparison with public datasets and the scope of the parity scan.

Independently reproduce the reply-38 root using a fresh layer-first checkpoint and the sparse layer engine compiled with -DSPARSE. Compare the root, bound, state count, and all entries of the hits array with 38-72-half-first.json. The two archived proof JSON objects agree in every field.

    python -B sylver16/advance/arena/search.py ./layer.so 8 19 36 --through 369 --all-odd --checkpoint layers.gz
    python -B sylver16/advance/frontier/layer_root.py layers.gz --domain 8 19 36 --expect P --write-hits layer-first.json --out layer-proof.json

For the fifth-move containment order, compile Window76Chains then Window76Antichain. The theorem Window76.Chains.exact_width checks the ten-element antichain and the universal upper bound. Run records/window76_width.py and records/window76_order.py --out order.json. The latter must agree with 76-stable-order.json including the additional comparison at 81. For the complete ordinary columns run records/column76.py with the ordinary enumerator, wide verifier, output folder and odd parameters 3 through 43; use --pair40 for the shorter 16,40 sequence through 33.

## Even second moves and high odd gaps

Compile Opening42 after Model and Terminal to check the exact exception lists and the conditional game implications for 123, 131 and 139. The general count has a proof in the manuscript. Independently recalculate the examples and 132 parameter checks with `python -B records/opening16_high_gaps.py --out high.json` from the advance directory. Compare the output to 16-high-gap-tests.json.

Run `python -B records/opening_fourth_families.py ./layer.so six.json` using the sparse layer build above. Compare the six winning sets and cutoffs to opening-six-crosscheck.json. For a half-first reconstruction of a row with second move e, fourth move w and cutoff c, run `python -B arena/parity.py ./wide.so 8 E W --through C --database row.sqlite`, substituting e/2, w/2 and c for E, W and C. Give each row its own output database. Pass the six database paths after `--compare` to the first command to compare every odd anchor through its proven cutoff. Runtime and memory accounting may depend on the host and selected engine.

The four-generator position 16,38,42,50 has 41 finite obligations. Compile Reply42Root after SymmetricHalf for its formal reduction. From the advance directory run the following for its numerical proof.

    python -B arena/search.py ./layer.so 8 19 21 25 --through 513 --all-odd --checkpoint reply42.gz
    python -B frontier/layer_root.py reply42.gz --domain 8 19 21 25 --expect P --write-hits hits.json --out proof.json
    python -B records/opening42_prefix.py ./layer.so ./enum.so ./wide-replay.so prefix

Compare the first two outputs with 42-50-38-first.json and 42-50-38-proof.json, including every first hit. The third command rebuilds 22 distinct losing destinations for 25 legal even moves through 60. Compare prefix/prefix-proof.json with 42-even-prefix60-proof.json. The remaining even move below 66 is 62. Run the function column in records/column76.py with the ordinary enumerator, the wide replay library, 35, 25 slots and base=(16,42). Its complete winning set is [62], recorded in 42-column-35.json. For this finite check the order of the last two moves can be exchanged.

To check every immediate predecessor of the losing position generated by 16, 38, 42 and 50, run `python -B records/reply42_predecessors.py`. Compare the full three lists with 42-50-38-predecessors.json. Subset testing and closure by generator insertion enumerate the same 45, 11 and 14 positions.

For the fourth move 94 after 16,40,76, run the half-first engine on 8 20 38 47 through 513 and project with winning_set.py. Independently run arena/search.py on 8 20 38 47 53 with --all-odd --through 53. Its root first wins at 53. For the exceptional response 225 after 16,42,131,377, call records/reply38_ordinary.py's verify_board with coins (16,42,131,377,225,8), 23 slots in the logarithmic table size and a search budget of 500000000. Compare the replayed P count to 42-131-377-225-8-ordinary.json.

Compile Reply42Finite after Reply42Root, FiniteStrategy, RootLocalSteps and ThirteenBlock00. The kernel theorem from_33 removes eight numerical hypotheses from the original 41.

Run records/reply42_neighbours.py to reproject the two losing targets separately, check the least winning fourth move 38 after 16,42,50, and enumerate their five common predecessors. The half-first tables on 8 19 21 and 8 19 25 through 513 give 38-42-winning-set.json and 38-50-winning-set.json using arena/winning_set.py. To reproduce the exceptional moves after 123, use records/opening42_cone_targets.py with the ordinary enumeration and replay libraries and odd anchors 19 and 29.

For the three complete rows run records/three_42_rows.py. It checks the entire even classification, every first hit in the overlap and every winning odd anchor through the proved cutoff. The three generator sets are (8,19,21), (8,19,25) and (8,21,25). Run arena/parity.py through 513 on each half. Run arena/search.py --all-odd through 513, 513 and 449 respectively to reproduce the second-engine records. The third run may reuse its saved layer checkpoint through 139. The theorem Reply42Parents.all_common_sources forces the two added atoms and classifies the common predecessors after division by two. Reply42Parents.realizability proves that every listed suffix occurs.

Run `python -B records/reply82_proof.py` for the move 62 after 16,42,82. The two independent first-hit vectors agree through 513 and the second vector must also contain 557 and 753 at the indicated proper halves. To regenerate the first vector, run arena/parity.py on 8 21 31 41 through 513, on 8 21 23 41 through 675 or higher, and on 8 21 31 33 through 887. Supply the three databases to the verification script with --import-half-first. For the independent replay run arena/search.py on 8 21 31 41 through 753, watching the even moves 46 66 68 88 102 150. Import its final checkpoint with --import-layer. Compile Reply82.lean after SymmetricHalf.lean for the formal reduction from the 57 safe tests and the implication for the third move 82.

For the 57 local rows after 16,42,62,82 run `python -B records/reply82_atlas_check.py`. It compares all 116 winning entries, including independent finite-board labels and the pure-odd streams of all 38 even children to anchor 887. The two longest auxiliary checks use half-generators 8 11 14 21 31 through 4111 and 8 20 21 31 35 through 1703. The small all-even exception uses two independently detected periods, 360 and 2160.

For the complete fourth-move sets use `python -B records/reply62_66.py 62` and `python -B records/reply62_66.py 66`. The half-first bases are 8 21 31 and 8 21 33 through 513. For the late witness 743 compute the half 8 21 26 31 54. The complete independent layers go through 753 and 419 respectively. The scripts compare all common first hits, both parity classes of moves, and the two analytic restoration cutoffs. Compile Reply62Parents after Reply42Parents, and Opening42Width after Fourth76Count. To check the antichain counts run `python -B records/opening42_antichains.py` and compare with 42-candidate-antichains.json.

Compile SymmetricMax after SymmetricHalf for the largest even gap transfer and the specializations at 278 and 194. Compile Reply42Tails after Model and Tail to check the six Frobenius cutoffs 165, 419, 675, 887, 877 and 503. Its tail conclusion assumes the stated finite position is P.

## Third move 70 after 16 and 42

Run `python -B records/opening70_projection.py` for the 14 remaining even moves in the initial projection. To regenerate the two independent odd calculations use the half generators 8 21 35 and bound 97 with both arena programs. For the layer program select `--all-odd --checkpoint layer97.gz --result layer97.json`. For the half-first program select `--database half97.sqlite`. Run `python -B records/opening70_atlas_check.py --database half97.sqlite --out ordinary.json` and compare with `records/42-70-odd-atlas.json`. Run the same checker with positional argument `layer97.gz` to compare the complete first-hit vector and all ordinary outcomes. Its compact output must agree with `records/42-70-odd-atlas-check.json`. Compile Reply70Pairs after SymmetricMax. The formal exclusion of odd moves assumes the 25 numerical winning witnesses. The transposition theorem assumes the complete rows.

For the common losing destination after fourth/fifth moves 78 and 92, run records/opening70_obligations.py with no arguments. The compact proof should certify P. Run records/reply42_predecessors.py --atoms 8 21 35 39 46 and compare with 42-70-78-92-predecessors.json. To regenerate the 133-layer vector use arena/search.py on 8 21 35 39 46, with an output checkpoint. The smaller independent witness at 155 uses 8 13 35 46. The utility arena/restrict_layer.py restricts a broader layer checkpoint to a closed subdomain before continuation.
