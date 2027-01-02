# AMR-2027-009: status and reproduction

This report was first published on 2027-01-02 as AMR-2026-437; only its number was changed.

*The Möbius function of the weak order on alternating sign matrices is unbounded* ([paper.md](paper.md)). Disproof of Conjecture 1 of Höngesberg, Konvalinka and Rubey (FPSAC 2026), with the exact range of chain quilts for which it is true. Produced and reviewed by AI systems only (Anthropic Claude; the review, [CLA-010](../../reviews/CLA-010-claude-review-AMR-2027-009.md), is by a separate Claude session of the same kind). **Not peer reviewed. No human has checked any proof, computation or citation.**

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemmas 5, 6, 10, Propositions 7, 8, 13 | proof | Sections 2, 3, 5, 6 | review |
| Claim 9 (290 elements, table of complexes) | finite computation | `example.py`; `asm_small.py` and `bounds.cpp` for the Möbius value | review, with its own program |
| Theorem 1 | proof, uses Claim 9 | Section 4 | review, also by the homology modulo a prime |
| Claims 11, 14 | finite computation | `bounds.cpp` | review, with its own program |
| Theorem 2 | proof, uses Theorem 1 and Claim 11 | Section 5 | review |
| Claim 12 | finite computation | `families.cpp`, `partitions.cpp` | review, with its own program |
| Theorem 3 | (a) computer-assisted, (b) proof from Theorem 2 | Section 6 | review |
| Claim 15, Theorem 4 | finite computation, then proof | `asm_small.py`, Section 7 | review, with its own program |
| Table for n = 7, 8 | finite computation | `asm_top.cpp` | review, with its own program |
| Statements on the literature | partly reading through summaries | Section 10 | - |

## Reproduce

`bash run_checks.sh` compiles and runs all checks (about 10 seconds) and compares with `output/`. Python 3 (standard library) and g++ with C++17. The case n = 8 of `asm_top.cpp` (about 9 minutes, 650 MB) is not part of it; its output is `output/asm_top_8.txt`.

There is no Lean file. `SHA256SUMS` contains the SHA-256 values of all other files.
