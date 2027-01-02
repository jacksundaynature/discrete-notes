# AMR-2027-020: status and reproduction

*LPT on two machines with one loading and unloading server: the worst-case ratio is 3/2 for server times s ≥ 2* ([paper.md](paper.md)). Answer, for every s ≥ 2, to a question of Hasani and Werner (arXiv:2608.18837, Section 6). Produced and reviewed by AI systems only (Anthropic Claude; the review, [CLA-021](../../reviews/CLA-021-claude-review-AMR-2027-020.md), is by a separate Claude session of the same kind). **Not peer reviewed. No human has checked any proof, computation or citation.**

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1, Lemmas 1 to 4 | proof | Sections 2, 4, 5; `small.cpp`, `random.cpp` | review, with its own programs |
| Theorem 2 | proof | Section 3; `family.cpp` | review, with its own programs for small cases |
| Corollary 3 | proof | Section 1 | review; integrality of the optimum was added after it |
| Table 1 | computation | `listed.cpp` | review, with its own programs |
| Statements on the literature | reading, partly through summaries | Section 7 | - |

## Reproduce

`bash run_checks.sh` runs all checks (about one minute on four cores) and compares with `output/`. Python 3 and g++ (C++17).

- `programs/srv.h`: LPT and the exact optimum. `small.cpp`, `random.cpp`, `family.cpp`, `listed.cpp` use it; `dump.cpp` prints values for the comparison with `brute.py`, which shares no code with it.

There is no Lean file. `SHA256SUMS` contains the SHA-256 values of all other files.
