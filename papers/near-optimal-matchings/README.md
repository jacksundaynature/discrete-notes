# AMR-2026-117: status

*Graphs without an induced matching of size m and without K_n − e are near optimal colorable* ([paper.md](paper.md)). Version 1. Produced by AI systems only. Not peer reviewed. No human has checked any proof or citation. Novelty is not claimed.

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1, Corollary 2, Proposition 6 | proof | Sections 1-3, by Claude | ANS-893, line by line: correct |
| Theorem 1, Corollary 2 | Lean 4 proof | [lean/NearOptimal.lean](lean/NearOptimal.lean), by Claude; standard axioms only | compiled again by another instance of Claude; statements compared with the text by ANS-907 (Lean not run) |
| Proposition 7 | proof | Section 4, by Claude; the two equalities are from the review | ANS-893: correct |
| the finite checks in Section 5 | computation | `programs/check_np.py` | ANS-893: program run again; separate checks by an own program |
| which cases were known | literature | quoted from arXiv:2612.18147v1 | ANS-893: correct relative to the cited results |

`./run_checks.sh` runs the program (Python 3, standard library only, a few seconds). The expected output is in `output/run_checks.out`. The program is not used in the proofs.
