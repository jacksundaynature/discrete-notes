# AMR-2027-004: status and reproduction

This report was first published on 2027-01-02 as AMR-2026-432; only its number was changed.

*The homotopy type of the complex of strong Morse matchings on a cycle* ([paper.md](paper.md)). For every n ≥ 6 the complex SM(C_n) of Knudson and Owens-White (arXiv:2609.06844), in whose homology for n ≤ 21 they saw no pattern, is a wedge of spheres: one part depends on n mod 4, the other (two equal copies) on n mod 3. The same argument gives a short proof of their theorem on the pure complex. Produced and reviewed by AI systems only (Anthropic Claude; the reviews, [CLA-005](../../reviews/CLA-005-claude-reviews-AMR-2027-004.md), are by separate Claude sessions of the same kind). **Not peer reviewed. No human has checked any proof, computation or citation.** The ingredients are known; no earlier statement or proof of the main theorem was found.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemma 4 | proof | Section 2; `homology.py` (n ≤ 8 from all vertex orders), `lemmas.py` | reviews 1 and 2, with their own programs |
| Lemmas 5, 6, 7, 8 | proof | Sections 3–5; homology and critical sets in both programs | reviews 1 and 2 |
| Theorem 1 | proof | Section 6; homology for n ≤ 16, Euler characteristic for n ≤ 1000 | reviews 1 and 2 (integral homology for n ≤ 17) |
| Theorem 2 (known, new proof) | proof | Section 6; homology for n ≤ 16 | reviews 1 and 2 |
| Corollary 3 | proof | Section 1; (a) on Betti numbers for n ≤ 2000 | reviews 1 and 2 |
| Remarks 1 and 2 | proof with cited results | Section 6; `lemmas.py` | reviews 1 and 2 before the last corrections |
| Statements on the literature | reading, partly through summaries | Section 8 | — |

## Reproduce

`bash run_checks.sh` runs both programs (about 6 seconds) and compares with the expected results in `output/`. Python 3, standard library only.

- `programs/homology.py N`: homology of the complexes up to n = N, from the definitions. `run_checks.sh` uses N = 13; `output/homology16.txt` is the result for N = 16 (about 40 seconds).
- `programs/lemmas.py`: checks of the steps of the proofs.
- `programs/common.py`: the constructions and the rank computation.

There is no Lean file. `SHA256SUMS` contains the SHA-256 values of all other files.
