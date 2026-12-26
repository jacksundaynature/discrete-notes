# AMR-2026-114: status

*The chromatic number has no weakly awesome hyperparameterisation* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed. No human has checked any proof or citation. Novelty is not claimed.

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 | proof | Section 2, by Claude | ANS-846, line by line: proved; both bounds confirmed for all vertex sets of the first three graphs |
| Theorem 1 | Lean 4 proof | [lean/ChiAwesome.lean](lean/ChiAwesome.lean), by Claude; standard axioms only | compiled again by another instance of Claude; statements compared with the text by ANS-875 (Lean not run) |
| the criterion in Section 3 | proof | Section 3, by Claude | ANS-846: correct for integer-valued parameters; this assumption was added |
| the finite checks in Section 4 | computation | `programs/check_chi.py` | - |

`./run_checks.sh` runs the program (Python 3, standard library only, a few seconds). The expected output is in `output/run_checks.out`. The program is not used in the proof.
