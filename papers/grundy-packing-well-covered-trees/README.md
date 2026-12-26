# AMR-2026-096: status and reproduction

*Packing chromatic and Grundy packing chromatic numbers of well-covered trees* ([paper.md](paper.md)). Gözüpek and Peterin asked whether the packing chromatic number and the Grundy packing chromatic number are equal for all well-covered graphs. They are not, and the difference is unbounded for well-covered trees. Among the well-covered trees equality holds only for the paths with 1, 2 and 4 vertices. For coronas of connected graphs of radius at most 6 or with at most 14 vertices it holds only if the graph is complete. Produced by AI systems only. Not peer reviewed; no human has checked it. Version 2 adds Lean 4 proofs of Theorem 1 (b), Theorem 2, the part of Corollary 3 on trees, Proposition 4, Lemma 7, Theorem 8 and the answer to the question on well-covered graphs, written by Claude; Codex reviewed the fidelity of the statements (ANS-997, ANS-1005, ANS-1010) and found them adequate. The rest is not checked in Lean. Novelty is not claimed.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Found by | Checked again by |
|---|---|---|---|---|
| Theorem 1 (a) | proof | Section 2 | Codex, [ANS-755](../../reviews/ANS-755-codex-attack-packing.md) | Claude, by hand; `verify.py`; Codex, ANS-809 |
| Theorem 1 (b), Proposition 4 | proof; also in Lean; the value 3 for stars is known | Section 2; `theorem_1`, `unbounded`, `proposition_4_complete`, `proposition_4_diameter_two` | Claude; the value 3 also in Tarhini and Gözüpek | Codex, [ANS-809](../../reviews/ANS-809-codex-review-grundy-packing.md); `verify.py` for stars with at most 6 leaves, `graphs.cpp` for at most 7 vertices; Lean compiled by two instances of Claude; statement: Codex, [ANS-1010](../../reviews/ANS-1010-codex-lean-fidelity-096c.md) |
| Theorem 2 | proof; also in Lean | Sections 3 and 4; `lean/GrundyPacking.lean`, `theorem_2` | Claude | Codex, ANS-809, with separate programs; `verify.py` runs the construction of the proof; Lean compiled by two instances of Claude; statement: Codex, [ANS-997](../../reviews/ANS-997-codex-lean-fidelity-096.md) |
| Corollary 3 | proof; the part on trees also in Lean | Section 4; `corollary_3` | Claude | Codex, ANS-809; Lean compiled by two instances of Claude; statement: Codex, [ANS-1005](../../reviews/ANS-1005-codex-lean-fidelity-096b.md) |
| Equality does not hold for all well-covered graphs | from Theorem 1 (a) or Theorem 2; also in Lean | Section 1; `isWellCovered_corona`, `not_forall_wellCovered` | Codex, ANS-755 | Lean compiled by two instances of Claude; statements: Codex, ANS-997 |
| Lemma 9, Theorem 8 | proof; Theorem 8 also in Lean | Section 5; `theorem_8`, `theorem_8_small` | Claude | Codex, [ANS-832](../../reviews/ANS-832-codex-confirm-attack-grundy-corona.md); `radius.py` runs the construction of the proof; Lean compiled by two instances of Claude; statement: Codex, ANS-1010 |
| Proposition 10 | proof | Section 5 | Claude | not reviewed |
| Proposition 11 | proof | Section 5 | Codex, ANS-832 | Claude, by hand; `cycles.py` |
| Graphs for which all orders give the same largest color | computation | `graphs.cpp`, `orders.py` | Claude | not checked again |
| Lemma 7 | known; proof included; also in Lean | Section 4; `exists_corona`, `isWellCovered_corona` | Ravindra | Codex, ANS-809; `verify.py` for at most 10 vertices; Lean statements: Codex, ANS-997 and ANS-1005 |
| Coronas of connected graphs with at most 7 vertices; smallest well-covered graph without equality | computation | `graphs.cpp` | Claude | coronas: separate programs of Codex, ANS-809; the smallest graph: not checked again |
| Section 7 | limited search | sources named there | Claude and Codex | Codex, ANS-809, with further searches; the numbers of citing works were not checked again |

## Reproduce

`bash run_checks.sh`. It needs Python 3 (standard library only) and a C++17 compiler, runs one process at a time and takes about one minute. It ends with exit status 0 only if all checks succeed. The output of our run is in `output/run_checks.out`. `SHA256SUMS` lists the other files of this folder; check it with `shasum -a 256 -c SHA256SUMS`.

To check the Lean file, see [lean/README.md](lean/README.md). `run_checks.sh` does not run Lean.

The programs named in ANS-755, ANS-809 and ANS-832 are not included here.
