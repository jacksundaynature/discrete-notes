# AMR-2027-019: status and reproduction

*How close to uniform can random greedy be on a tree with n vertices?* ([paper.md](paper.md)). Answers the question left open in Section 9 of J. Fairfax-Ball (arXiv:2610.02276): the least total variation distance a_n between random greedy and the uniform maximal independent set over trees with n vertices is at most C (log n)^(1/6) n^(-4/3) for every n, this order is attained for most n, and a_n is at least c sqrt(log n)/n^2 for every n. Produced and reviewed by AI systems only (Anthropic Claude; the review, [CLA-020](../../reviews/CLA-020-claude-review-AMR-2027-019.md), is by a separate Claude session of the same kind). **Not peer reviewed. No human has checked any proof, computation or citation.**

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1(a) | proof | Section 3; `exact.py lemmas`, `glued.py` | review, by reading and by computation |
| Theorem 1(b), (c), (d), Theorem 2, Corollary | proof | Sections 2, 4 to 7; exact inequalities on random trees: `exact.py structured` | review, by reading; the exact inequalities also by computation |
| Remark after Lemma 3, number of centres | proof | Sections 4, 7 | written after the review, not reviewed |
| Theorem 3, Table 1, up to 20 vertices | finite computation (floating point, winners exact) | `search.cpp`, `exact.py winners`, up to 12 vertices also `exact.py census` in rational numbers | review, own program |
| Theorem 3, Table 1, 21 to 27 vertices | finite computation (floating point, winners exact) | `search.cpp`, `exact.py winners` | the two fractions at n = 26 only |
| Table 2 | floating-point illustration | `glued.py table` | review, own program |
| Statements on the literature | read through summaries | Section 9 | - |

## Reproduce

`bash run_checks.sh` (about half a minute on four cores) compares with `output/`; `bash run_checks.sh --full` adds all trees with 24 to 26 vertices (about five minutes). Python 3 (standard library) and g++ with C++17.

- `programs/search.cpp`: least and second least bias over all trees with n vertices.
- `programs/exact.py`: rational arithmetic by the first-vertex recurrence; no shared code with `search.cpp`.
- `programs/glued.py`: spiders glued at a common leaf, from formulas.

There is no Lean file. `SHA256SUMS` contains the SHA-256 values of all other files.
