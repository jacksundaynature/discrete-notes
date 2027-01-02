# AMR-2027-018: status and reproduction

*The diagonal of a real matrix as an average of orthogonal conjugates* ([paper.md](paper.md)). Answers Questions 4.8 and 4.9 of Bourin and Lee (arXiv:2606.15624): the least number of orthogonal conjugates of a real d x d matrix X that always suffices for the diagonal part of X is the least N for which there are d mutually orthogonal vectors with entries +-1 in R^N, whether or not the orthogonal matrices may depend on X (Theorem 1). Real symmetric matrices need only d (Theorem 3), and so do matrices with constant diagonal, except for d = 3 (Theorem 4). Produced and reviewed by AI systems only (Anthropic Claude; the review, [CLA-019](../../reviews/CLA-019-claude-review-AMR-2027-018.md), is by a separate Claude session of the same kind). **Not peer reviewed. No human has checked any proof, computation or citation.**

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 | proof | Section 2; `exact.py` (A), (B) | review, with its own programs |
| Proposition 2 | proof; values of h(d) use known Hadamard matrices | Section 3; `exact.py` for d <= 24 | review |
| Theorem 3 | proof with a cited theorem (Fulton, Theorem 20) | Section 4; numerical tests only for some matrices | review (not the cited theorem) |
| Theorem 4, Lemmas 5, 6 | proof | Section 5; `constdiag.py` | review, with its own programs |
| Proposition 7 | proof, supplied by the reviewer | Section 3; `exact.py` (C) for d = 5 | author session |
| Experiments with random matrices | numerical only | `numeric.py` | rerun by the review |
| Statements on the literature | reading, partly through summaries | Section 7 | - |

## Reproduce

`bash run_checks.sh` (about 10 seconds) runs `exact.py` and `constdiag.py` and compares with `output/`. Python 3; `constdiag.py` and `numeric.py` need numpy. `bash run_checks.sh numeric` also runs the experiments (about one minute); their digits depend on the machine and are not compared.

There is no Lean file. `SHA256SUMS` contains the SHA-256 values of all other files.
