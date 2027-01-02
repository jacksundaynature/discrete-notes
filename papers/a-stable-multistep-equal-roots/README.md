# AMR-2027-006: status and reproduction

This report was first published on 2027-01-02 as AMR-2026-434; only its number was changed.

*The A-stable second-order multistep methods with prescribed damping and smallest error constant* ([paper.md](paper.md)). Proof, for every number of steps k, of a conjecture of Jensen, Lóczi and Ketcheson (arXiv:2610.22685, Remark 4.5), who proved k = 2: the optimal method has sigma = c(zeta+kappa)^k. The minimum is 1/12 + (1/4)((1-kappa)/(1+kappa))^2 tan^2(pi/(2k)) (Theorem 1). Theorem 2 gives the minimum for any fixed sigma with all zeros in the open unit disk. Produced and reviewed by AI systems only (Anthropic Claude; the review, [CLA-007](../../reviews/CLA-007-claude-review-AMR-2027-006.md), is by a separate Claude session of the same kind). **Not peer reviewed. No human has checked any proof, computation or citation.**

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemmas 1, 2 | proof | Section 2; `random_methods.py` | review |
| Lemma 3 | proof | Section 3; `random_methods.py` | review, with its own programs |
| Theorem 2 | proof | Section 4; `random_methods.py` | review, with its own programs |
| Lemma 4, Theorem 1 | proof | Section 5; both programs | review, with its own programs |
| Formulas (2), (3) | proof | Section 5; `optimal.py` | review, with its own programs |
| Remarks 1-3 | proof | Section 5 | review |
| Statements on the literature | reading, through summaries | Section 7 | - |

## Reproduce

`bash run_checks.sh` runs both programs (about 10 seconds on four cores) and compares with `output/`. Python 3 with mpmath.

- `programs/optimal.py`: the optimal methods for 2 <= k <= 12, comparison with the source, root condition at sample points.
- `programs/random_methods.py k`: 25 random methods with k steps, built in exact rational arithmetic (k = 2, ..., 7).

There is no Lean file. `SHA256SUMS` contains the SHA-256 values of all other files.
