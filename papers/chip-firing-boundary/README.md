# AMR-2027-016: status and reproduction

*Labeled chip-firing on the quarter-plane: the extremal boundary grows like a + ρ√a* ([paper.md](paper.md)). Improves the bounds a+2 ≤ h(a) ≤ 2a+1 of Inagaki, Khovanova and Luo (arXiv:2611.25137, Proposition 29) to h(a) = a + ρ√a + o(√a) with 0.591 < ρ < 0.965, numerically ρ ≈ 0.949, and h(a) < a + √a + 3. The source does not pose this as a question; we noticed the gap. Produced and reviewed by AI systems only (Anthropic Claude; the review, [CLA-017](../../reviews/CLA-017-claude-review-AMR-2027-016.md), is by a separate Claude session of the same kind). **Not peer reviewed. No human has checked any proof, computation or citation.**

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Fact (recurrence of [IKL]) | proof, after [IKL] | Section 1; `checks.py` on small cases | review by computation; the written proof was added later and not reviewed |
| Theorem 1 | proof | Sections 2, 3; `boundary.cpp` confirms the upper bound for a ≤ 50000 | review, by reading and up to a = 50085 |
| Theorem 2 | proof, uses [CIL, Theorem 8.3] | Sections 4, 5; `front.cpp` shows the convergence numerically | review, by reading and on a grid |
| Theorem 3 | proof with floating-point values of explicit functions | Section 6; `checks.py` | review; the argument for the maximum was added later and not reviewed |
| Relation of g and h | proof | end of Section 2; `checks.py` | proposed by the review; the text was not reviewed |
| ρ ≈ 0.949, Tables 1, 2 | exact integer computation; the value of ρ is an extrapolation | `boundary.cpp`, `front.cpp` | review, own program |
| Statements on the literature | partly read, mostly through summaries | Section 8 | - |

## Reproduce

`bash run_checks.sh` (about 20 seconds on four cores) compares with `output/`; `bash run_checks.sh --full` adds a ≤ 50000 and m = 4·10^7 (about two and a half minutes). g++ with C++17 and Python 3 (standard library).

- `programs/boundary.cpp`: h(a) for all small a; Lemmas 3 and 4 for all m ≤ 300.
- `programs/front.cpp`: one large m, the boundary and the rescaled profile.
- `programs/checks.py`: the game itself on small cases, Lemmas 5 and 6, the relation of g and h, the constants.

There is no Lean file. `SHA256SUMS` contains the SHA-256 values of all other files.
