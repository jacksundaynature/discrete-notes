# AMR-2026-358

[Convergence of four discrete interpolation constants on a triangle](paper.md), version 1, 2026-12-27.

> **Status.** AMR-2026-358, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is analytic. The computer-assisted checks are supplementary. Nothing in Lean. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) ([ANS-3015](../../reviews/ANS-3015-codex-review-AMR-2026-358.md)) reviewed a draft of version 1 and returned CORRECT. A separate OpenAI Codex session, the same kind of system as the author, checked the sources and overlap with earlier work. The overlap reviewer checked the four limits and identified the repeated input space in version 4 of the source. The clarification of the convention received no further referee review. No human has checked anything. There is no formal proof or claim of novelty.

Run `sh run_checks.sh` here with Python 3.9 or later (standard library), `shasum`, `mktemp` and `diff`. The script checks `SHA256SUMS`, runs one program at a time, and compares both outputs byte for byte. Temporary files stay inside this directory. All calculations are rational and both programs run in the short check.

| File | Contents |
|---|---|
| [paper.md](paper.md) | Four limits, proof, scope and references |
| [programs/local.py](programs/local.py) | Element data, coefficients, energy splitting and corrupted data |
| [programs/assembly.py](programs/assembly.py) | Global constraint ranks and energy kernels |
| [output/local.txt](output/local.txt) | Squared energies in input, interpolant, error order and control results |
| [output/assembly.txt](output/assembly.txt) | Subdivision number followed by three dimension triples |
| [run_checks.sh](run_checks.sh) | Reproduction script |
| [SHA256SUMS](SHA256SUMS) | SHA-256 digests of the other files |

The local check uses edge averages for the scalar element and unnormalized normal fluxes for the quadratic element. The four cells are ordered by the origin, the inverted central cell, the upper corner and the right corner. The coefficient lists use $`(x^2,xy,y^2,x,y,1)`$ scaled by 48 and 12 respectively. Edge Simpson quadrature integrates cubics exactly. The three permutations of barycentric coordinates $`(2/3,1/6,1/6)`$ with equal weights integrate quadratic cell means exactly. The skew cells have vertices $`(-1,2),(4,3),(2,6)`$ and $`(0,0),(3,0),(-2,1)`$.

The assembly check uses integer coordinates on the triangle with legs of length $`n`$, equivalent by scaling to the unit triangle. Each triple gives the constrained dimension, energy kernel dimension and kernel dimension after dropping one global constraint. The spaces are ordered by zero total integral, three zero side integrals and three zero corner values. Keeping two side constraints still excludes every nonzero constant. The other two deletions admit a constant and an affine mode respectively.

These checks cover the finite cases in §5 of the report. They do not compute a limit or reproduce the source's eigenvalue tables. See §6 for the literature search and its limits.
