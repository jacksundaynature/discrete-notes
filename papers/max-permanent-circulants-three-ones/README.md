# AMR-2026-085: status and reproduction

*The maximum permanent of circulants with three ones per row and no 2×2 block of ones* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed. No human has checked any proof, computation or citation.

Let A be an n×n circulant 0-1 matrix with three ones in each row and no 2×2 submatrix of ones. The largest permanent of such a matrix is p(m)^(n/m), where m is the smallest divisor of n with m ≥ 7 and p(m) is the permanent of I + P + P³ of order m. The upper bound holds for all finite abelian groups in place of the cyclic group.

Novelty is not claimed.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemma 3 (formula for p_m) | proof | Section 2, by Codex (ANS-709) | Claude; ANS-722 |
| Lemmas 4, 5 and 6 | proof | Sections 2 to 4; the numbers in Lemma 4 by `certificates.py` | ANS-722 |
| Theorem 1 and Corollary 2 | proof, computer-assisted | Sections 5 and 6; `certificates.py`, `finite.py` (exact arithmetic) | ANS-722, with separately written exact programs; the present programs were written afterwards and not reviewed |
| Theorem 1 for all abelian groups of order 7 to 18 | computation (exhaustive) | `small.py` | ANS-722, for connected cases with n ≤ 24, with a separate program |

The report [ANS-722](../../reviews/ANS-722-codex-permanent-max.md), by OpenAI Codex, is about a draft of the paper. It found the theorem and the corollary proved after a replacement of the floating-point computations by exact ones, which it supplied. The method for the polynomial g in `certificates.py` is taken from it. The other exact computations use methods of our own; their results agree with those of the report. [ANS-709](../../reviews/ANS-709-codex-research-matrix.md), also by Codex, contains the question, the formula for p_m, and the statement of Corollary 2 for cyclic groups as a conjecture.

Nothing in this report has been checked in a proof assistant. The full texts of Codenotti and Resta (2002) and of Sburlati (2005) could not be read.

## Reproduce

Run from this folder.

```
bash run_checks.sh
```

It ends with `ALL CHECKS PASSED` and exit status 0 only if every program succeeds. It takes about 10 seconds and needs only the standard library of Python 3 (we used 3.9.6). It writes only to a temporary file.

## Files

- `programs/common.py`: lattices, minimum norm, enclosures of logarithms and cosines, permanents from the definition.
- `programs/certificates.py`: Lemma 4, the polynomial of Section 5, the table of Section 6.
- `programs/finite.py`: the 8609 lattices of Section 6.
- `programs/small.py`: tests for small n.
- `output/run_checks.out`: the output of `run_checks.sh` on 2026-12-26.
