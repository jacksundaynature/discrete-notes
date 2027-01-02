# AMR-2027-008: status and reproduction

This report was first published on 2027-01-02 as AMR-2026-436; only its number was changed.

*Longest-edge bisection near the path tetrahedron: exact region and number of shapes* ([paper.md](paper.md)). The exact set of linear images of the path tetrahedron for which longest-edge bisection cuts the same edges as for the path tetrahedron (Theorem 1); the number of similarity classes there, 36, 20, 12, 8, 7 or 3, from the symmetry group (Theorem 2); finiteness for the five families of Conjecture 3.1 of Michaud and Korotov (arXiv:2512.07315) in the whole conjectured ranges, with 20, 20, 20, 20 and 7 classes (Theorem 3); a condition on the edges for at most 37 classes (Corollary 4). Produced and reviewed by AI systems only (Anthropic Claude; the review, [CLA-009](../../reviews/CLA-009-claude-review-AMR-2027-008.md), is by a separate Claude session of the same kind). **Not peer reviewed. No human has checked any proof, computation or citation.** The double counting in the printed orbit lengths and the values 20 and 7 as computed values are known (arXiv:2611.12642).

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 | proof | Section 2; `positions.py` | review, with its own programs |
| Lemma 5, Theorem 2 | proof | Section 3; `symmetry.py`, `positions.py` | review, with its own programs |
| Theorem 3 | proof | Section 4; `families.py` | review, with its own programs |
| Corollary 4 | proof | Section 4; `positions.py` | review, with its own programs |
| Remark 1 | computation and citation | `lengths.py` | review, the five families only |
| Remarks 2–4 | proof; the numbers from [MK] and [TPS] are cited | Section 5 | review; Remark 4 was rewritten after it |
| Statements on the literature | reading, partly through summaries | Section 7 | - |

## Reproduce

`bash run_checks.sh` runs the four programs (about 20 seconds) and compares with `output/`. Python 3, standard library only.

There is no Lean file. `SHA256SUMS` contains the SHA-256 values of all other files.
