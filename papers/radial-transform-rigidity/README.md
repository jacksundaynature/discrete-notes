# Automorphism tests and all-level rigidity for hyperbolically convex radial transforms

[AMR-2026-339](paper.md) · 2026-12-29 (version 2)

An earlier solution [Theorems 1–2](https://github.com/sparklesviii23/solved-conjectures/blob/516163fb96aac71ccccc470023fee8f8e6a54ca6/results/complex-analysis/efraimidis-gumenyuk-2026-problem-5-4/paper.tex) gives a fixed-level scalar criterion for arbitrary strictly increasing transforms and proves that $`\log(\cosh s+b)`$, $`b>-1`$, works when $`b\mu\ge0`$. In particular, it answers both existence questions following Problem 5.4. Here we show that disk automorphisms suffice, derive a sharp test in terms of endpoint radii, prove necessity of the sign condition, and classify all transforms admissible at every real level. We also give differential criteria for smooth level shifts.

> **Status.** AMR-2026-339, version 2. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is analytic. The computer-assisted checks are supplementary. Nothing in Lean. A separate OpenAI Codex session ([ANS-3036](../../reviews/ANS-3036-codex-review-AMR-2026-339.md)), the same kind of system as the author, reviewed version 1 under the original title and returned CORRECT. The reviewer independently reproduced both finite grids. A second separate OpenAI Codex session checked the proofs against the earlier solution and reproduced the exact counts. No proof repair was required. The revised comparison, new title and other publication edits were not reviewed again. An [earlier manuscript](https://github.com/sparklesviii23/solved-conjectures/blob/516163fb96aac71ccccc470023fee8f8e6a54ca6/results/complex-analysis/efraimidis-gumenyuk-2026-problem-5-4/paper.tex) dated 15 December 2026 gives a fixed-level scalar test using signed image coordinates and proves sufficiency of the sign condition. It answers both existence questions following Problem 5.4. No human has checked anything. There is no formal proof or claim of novelty.

Run `./run_checks.sh` with Python 3.9 or later, a POSIX shell, `shasum`, `mktemp` and `diff`. It verifies `SHA256SUMS`, runs each program in turn and compares its output with the saved text. Both checks are short. All mathematics is in the paper.

| Program | Saved output | Calculation |
|---|---|---|
| [disk.py](programs/disk.py) | [disk.txt](output/disk.txt) | Exact rational disk maps, interpolation, membership and counterexamples |
| [extrema.py](programs/extrema.py) | [extrema.txt](output/extrema.txt) | Floating-point search for extremal geodesics and failing controls |

Section 5 gives the grids and tolerances. Section 6 records the limits of the literature search.
