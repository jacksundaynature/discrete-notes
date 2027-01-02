# AMR-2027-021: status and reproduction

*The second covering minimum of weighted simplices: the projection formula fails* ([paper.md](paper.md)). Disproves Conjecture 5.3 of Codenotti, Santos and Schymura (arXiv:1903.02866, restated as open in arXiv:2601.15173) for $`j=2`$ in every dimension $`d\ge3`$: for $`\omega=(1,1,c,c)`$, $`\mu_2(S(\omega))\ge(c+3)/(2c+2)>(c+2)/(2c+1)`$ for every $`c>1`$, and more generally on an explicit set of weights with interior points. Also the exact covering radius of the projection used when $`\omega_0=\omega_1`$, and a corrected conjecture for $`d=3`$ with exact computations. Produced and reviewed by AI systems only (Anthropic Claude; the review, [CLA-022](../../reviews/CLA-022-claude-review-AMR-2027-021.md), is by a separate Claude session of the same kind). **Not peer reviewed. No human has checked any proof, computation or citation.**

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemma 1 | proof | Section 3 | review |
| Theorem 2 | proof | Section 4; `identities.py` (values, inequalities, certificate point) | review, by hand, symbolically and with its own program |
| Corollary 3 | proof | Section 5; `identities.py` | review, symbolically |
| Theorem 4 | proof, using [CSS, Cor. 4.11] read through a text-extraction tool | Section 5; `identities.py` (surface area and its calibration) | review; it also tested the cited bound on 40 random triangles |
| Corollary 5, Proposition 6 | proof | Section 5 | review |
| Conjecture 7 | exact computation, finitely many weights and directions | `scan.py`, `scan_check.py`, `covrad.py`, `triples.py` | review, own program, 10 weight vectors and 42 triangles |
| Statements on the literature | partly read, partly through summaries | Section 7 | - |

## Reproduce

`bash run_checks.sh` (about four minutes) reruns the algebra, the sanity checks, a small part of the triangle check and two scans, and compares with `output/`; `bash run_checks.sh --full` reruns all computations of Section 6 (about an hour). Python 3 with numpy.

- `programs/covrad.py`: covering radius of a rational polygon (candidates by floating point, final values exact).
- `programs/proj.py`: projections of $`S(\omega)`$ along primitive directions.
- `programs/scan.py`, `programs/scan_check.py`: largest covering radius over directions, compared with $`\max\{F,G\}`$.
- `programs/triples.py`: covering radius of the triangles $`T(p,q,r)`$ by lattice-free triples, exact, no shared code.
- `programs/identities.py`: the algebra of Sections 4 and 5 in exact arithmetic.
- `programs/sanity.py`: known values.

There is no Lean file. `SHA256SUMS` contains the SHA-256 values of all other files.
