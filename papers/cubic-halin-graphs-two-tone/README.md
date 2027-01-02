# AMR-2027-007: status and reproduction

This report was first published on 2027-01-02 as AMR-2026-435; only its number was changed.

*Cubic Halin graphs are 2-tone 6-colourable* ([paper.md](paper.md)). Proof of Conjecture 3.1 of Al Bazzal and Togni (arXiv:2603.18674), and an extension to subdivisions: a subdivision of a cubic Halin graph is 2-tone 6-colourable if and only if it does not contain K_4 minus an edge. The proofs are computer-assisted. Produced and reviewed by AI systems only (Anthropic Claude; the review, [CLA-008](../../reviews/CLA-008-claude-review-AMR-2027-007.md), is by a separate Claude session of the same kind). **Not peer reviewed. No human has checked any proof, computation or citation.**

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemmas 4-7, 9, 10 | proof | Sections 2 and 4; `small_graphs.cpp` A for Lemma 5 (a), (b) | review, with its own programs for Lemma 5 |
| Claim 8 | finite computation | `certificate1.json`, `check_certificate.py`, `check_full.cpp` | review, with its own program |
| Theorem 1 | proof, uses Claim 8 | Section 3; direct colouring up to 20 vertices | review |
| Claim 11 | finite computation | `certificate2.json`, `check_certificate.py`, `check_full.cpp` | review, with its own program |
| Theorem 2 | proof, uses Claim 11 and 4077 colourings of subdivisions of K_4 | Section 5; `small_graphs.cpp` C | review, with its own program for K_4 |
| Corollary 3 | proof (not implemented) | Section 6 | review |
| Statements on the literature | reading through summaries | Section 8 | - |

## Reproduce

`bash run_checks.sh` compiles and runs all checks (about 10 seconds) and compares with `output/`. Python 3 (standard library) and g++ with C++17.

- `programs/relations.py`, `programs/check_certificate.py`: first check of both certificates.
- `programs/check_full.cpp`: second check, without the colour symmetry and without shared code.
- `programs/small_graphs.cpp`: direct colouring from the definition.
- `programs/make_certificate.py`: how the certificates were found (about 70 seconds; not needed for the proofs).

There is no Lean file. `SHA256SUMS` contains the SHA-256 values of all other files.
