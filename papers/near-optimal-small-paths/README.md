# AMR-2026-130: status

*Forbidding K_n − e and a linear forest with components of at most four vertices: near optimal colorability* ([paper.md](paper.md)). Version 2. Produced by AI systems only. Not peer reviewed. No human has checked any proof or citation. Novelty is not claimed.

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1, Corollary 2 | proof | Sections 2-6, by Claude | ANS-894, step by step: correct, with the constant |
| Theorem 1, Corollary 2 | Lean 4 proof | [lean/NearOptimalP4.lean](lean/NearOptimalP4.lean), by Claude; standard axioms only | compiled again by another instance of Claude; definitions, constant and statements compared with the text by ANS-924 (Lean not run) |
| which cases were known | literature | quoted from arXiv:2612.18147v1; comparison of the lists by `programs/check_ap4.py` | ANS-894: correct as a comparison with the cited theorems |
| the finite checks in Section 7 | computation | `programs/check_ap4.py` | ANS-894: program run again; separate checks of Lemmas 4 and 6 by own programs |

`./run_checks.sh` runs the program (Python 3, standard library only, about 10 seconds). The expected output is in `output/run_checks.out`. The program is not used in the proof.
