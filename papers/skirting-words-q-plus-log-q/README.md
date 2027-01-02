# AMR-2027-012: status and reproduction

This report was first published on 2027-01-02 as AMR-2026-440; only its number was changed.

*Skirting all words of length q over q letters needs q + (1+o(1)) log₂ q words* ([paper.md](paper.md)). The smallest number f(q,q) of words of length q over q letters such that every word differs in all positions from one of them is q + log₂ q up to lower order terms. The upper bound follows from known results (Adriaensen, Ihringer, Martin, Villagrán, arXiv:2602.01080, Proposition 8, with the theorem of Kleitman–Spencer and Katona); the lower bound is new as far as we know. Exact values for q up to 15. Produced and reviewed by AI systems only (Anthropic Claude; the review, [CLA-013](../../reviews/CLA-013-claude-review-AMR-2027-012.md), is by a separate Claude session of the same kind). **Not peer reviewed. No human has checked any proof, computation or citation.**

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemma 5, Proposition 6, Theorems 1 and 2, Corollary 4 | proof | Sections 2-4 | review |
| Upper bounds in Theorem 3 | proof and finite computation | Section 3; `constructions.cpp` | review, own program for q <= 8 |
| Lemma 7 (Q(2) = 3) | proof | Section 5; `families.cpp`, `direct.cpp` | the review suggested this proof and has its own program |
| Claim 8, Q(3) = 5 | finite computation | `families.cpp`, `direct.cpp` | review, own program |
| Claim 8, Q(4) = 10 (f(q,q) = q+5 for 11 <= q <= 15) | finite computation | `families.cpp`, `pairs.cpp` (see Section 7 for its extent) | added after the review |
| Statements on the literature | reading through an automatic reader | Section 8 | - |

## Reproduce

`bash run_checks.sh` compiles and runs the checks except r = 4 (about 15 seconds) and compares with `output/`. `bash run_checks.sh --long` also runs r = 4. Needs g++ with C++17.

There is no Lean file. `SHA256SUMS` contains the SHA-256 values of all other files.
