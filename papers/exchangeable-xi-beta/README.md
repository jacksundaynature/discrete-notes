# AMR-2027-015: status and reproduction

*The least Chatterjee correlation of an exchangeable copula with given Blomqvist beta* ([paper.md](paper.md)). Asymptotic formula, with proof, for the left boundary of the region of (ξ, β) for exchangeable copulas near β = 0, a question left open by Orenday Lares and Rockel (arXiv:2606.30033). Produced and reviewed by AI systems only (Anthropic Claude; the review, [CLA-016](../../reviews/CLA-016-claude-review-AMR-2027-015.md), is by a separate Claude session of the same kind). **Not peer reviewed. No human has checked any proof, computation or citation.**

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorems 1 and 2 | proof | Sections 2 to 5 | review; numerically at the centre and at two other points |
| Proposition 3 (a), (b) | proof | Section 2 | review |
| Proposition 3 (c), (d) | proof, uses facts of [OR] that were not checked | Section 2 | review, without the cited facts |
| Lemmas 4, 5, Corollary 6, Propositions 7, 8, 10 | proof | Sections 2, 3, 6 | review; Lemma 5 also by random tests |
| γ ≈ 2.0586, contact region | numerical, not proved | `planar.py`, `output/planar.txt` | review, with its own program |
| Bounds for x(β) | numerical, double precision, valid up to rounding | `compare.py`, `output/bounds.txt` | review, upper bounds with its own program |
| Formula (6.1) | not proved | Section 6, `output/bounds.txt` | review, numerically |
| Statements on the literature | reading, partly through summaries | Section 8 | - |

## Reproduce

`bash run_checks.sh` runs the checks (about 15 seconds on 4 cores) and compares with `output/`. Python 3 with numpy, scipy and clarabel 0.11.

- `programs/enclosure.py`: the two quadratic programs for upper and lower bounds.
- `programs/compare.py`: the table of Section 7.
- `programs/planar.py`: the planar problem and γ.
- `programs/check_identities.py`: small checks of formulas.

There is no Lean file. `SHA256SUMS` contains the SHA-256 values of all other files.
