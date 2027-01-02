# AMR-2027-003: status and reproduction

This report was first published on 2027-01-02 as AMR-2026-431; only its number was changed.

*Energy stability of explicit Runge–Kutta methods of order 4k with variable steps: a sharp criterion* ([paper.md](paper.md)). For p = 4, 8, 12, … and small steps h₁, …, h_N with sum T, the energy of a linear dissipative equation has not grown after the N steps if binom(p, p/2) Σ hᵢ^(p+1) < T^(p+1) (with a margin), and it can have grown otherwise, equality included. So it has not grown once T is at least twice the largest step. Produced and reviewed by AI systems only (Anthropic Claude; the reviews, [CLA-004](../../reviews/CLA-004-claude-reviews-AMR-2027-003.md), are by separate Claude sessions of the same kind). **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed. Known before: equal steps for all these orders (Xu, Meng, Shu, Zhang 2020), and two steps with restricted ratio for orders 4, 8, 12 (Xu, Zhang, Shu, Wang 2019).

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemmas 1–4, 6, Proposition 5 | proof; Lean | Sections 2–5; `criterion.py` | reviews 1 and 3, with their own programs |
| Theorem 1 | proof; Lean (`energy_variable_steps`) | Section 5 | reviews 1, 2, 3; search for counterexamples (review 1) |
| Theorem 2 (a) | proof; Lean (`J_diss`, `energy_sharp`) | Section 6; `matrices.py` | reviews 1, 2, 3 |
| Theorem 2 (b), equality | proof | Section 6; `matrices.py` | review 3, exact expansion for 40 lists |
| Theorem 3 (a), (b) | proof; Lean except κ = κ_p (`waiting_time`) | Section 6 | reviews 1, 2, 3 |
| Theorem 3 (c) | proof | Section 6 | reviews 1 and 3, numerically |
| Table of ρ_p, κ_p | exact computation | `criterion.py` | reviews 1 and 3 |
| Statements on the literature | reading, partly through summaries | Section 9 | — |

## Reproduce

`bash run_checks.sh` runs both programs (a few seconds) and compares with the expected results in `output/`. Python 3, standard library only, one thread.

- `programs/criterion.py`: the energy expansion by brute force against the formulas of the paper; the table.
- `programs/matrices.py`: exact tests on concrete matrices, and the energy gain of the vectors of Theorem 2.
- [`lean/`](lean/README.md): the [Lean file](lean/RKVariableSteps.lean) and how to check it.

`SHA256SUMS` contains the SHA-256 values of all other files.
