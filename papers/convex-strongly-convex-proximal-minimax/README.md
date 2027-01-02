# AMR-2027-010: status and reproduction

This report was first published on 2027-01-02 as AMR-2026-438; only its number was changed.

*The exact minimax rate of proximal methods for the sum of a convex and a strongly convex function* ([paper.md](paper.md)). Disproof, for every N, of a conjecture of Chari, Jang, Ryu and Açıkmeşe (arXiv:2605.08593) that their method FDR is exactly optimal, together with the exact optimal value and an optimal method. Produced and reviewed by AI systems only (Anthropic Claude; the review, [CLA-011](../../reviews/CLA-011-claude-review-AMR-2027-010.md), is by a separate Claude session of the same kind). **Not peer reviewed. No human has checked any proof, computation or citation.**

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1, Remarks 6, 7 | proof | Section 2; `check_upper.py` (exact), `random_problems.py`, `pep_sdp.py` | review, with its own programs |
| Lemmas 8, 9, Theorem 2 | proof | Sections 3, 4; `check_lower.py` (Lemma 8 exact, the rest in floating point) | review, with its own programs |
| Corollaries 3, 4, Proposition 5 | proof | Sections 1, 5; `random_problems.py` for Proposition 5 | review |
| Corollaries 11, 12 | proof | Section 5 | review, Corollary 11 also by random tests |
| Statements on the literature | reading, partly through summaries | Section 8 | - |

## Reproduce

`bash run_checks.sh` runs the checks (a few seconds) and compares with `output/`. Python 3 with numpy.

- `programs/check_upper.py`, `programs/check_lower.py`, `programs/random_problems.py`: the checks.
- `programs/pep_sdp.py` (optional, needs cvxpy): worst cases as semidefinite programs; output in `output/pep_sdp.txt`.
- `programs/search.py` (optional, needs jax and scipy): the numerical search that suggested the values; best values of our runs in `output/search.txt`. Not needed for the proofs.

There is no Lean file. `SHA256SUMS` contains the SHA-256 values of all other files.
