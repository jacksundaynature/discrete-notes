# An ellipse with a moving insulated hole: a counterexample to vertical increase

[AMR-2026-325](paper.md) · 2026-12-27 (version 1)

> **Status.** AMR-2026-325, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is analytic. The exact rational checks are supplementary. Nothing in Lean. A separate OpenAI Codex session ([ANS-1788](../../reviews/ANS-1788-codex-review-AMR-2026-325.md)), the same kind of system as the author, reviewed a draft of version 1. The reviewer checked the two-index bound, reproduced both programs’ outputs and independently verified the circular integrals by residues at 156 radius–offset pairs. The overlap reviewer checked both examples and all 36 width tests. No proof repair was required. The publication edits were not reviewed again. [Basak, Paoli, Sannipoli and Verma](https://arxiv.org/abs/2603.25448) proved strict concentric maximality for a circular outer boundary. Continuity then gives a qualitative obstruction near the circle. The report supplies explicit ranges and compares two eigenvalue indices. No human has checked anything. There is no formal proof or claim of novelty.

Run `./run_checks.sh` with Python 3.8 or later, a POSIX shell, `shasum` and `diff`. It verifies `SHA256SUMS`, runs the two standard-library programs sequentially and compares their output with the saved text. All bounds in the proof can be checked by hand.

| File | Contents |
|---|---|
| `paper.md` | Proof, explicit parameter ranges and limitations |
| `programs/compare.py` | Exact comparisons and failed threshold controls |
| `programs/modes.py` | Radial energies, Fourier tails, polar area integrals and error controls |
| `output/compare.txt`, `output/modes.txt` | Saved standard output |

## Prior-work check

On 29 December 2026 JST, searches by arXiv number, title, authors, “Conjecture 7.2”, “Steklov Neumann”, “eccentric annuli”, “ellipse”, “moving insulated hole” and related phrases covered arXiv, indexed web and GitHub results, including issues and pull requests. The [source history](https://arxiv.org/abs/2412.17124) showed v1. The [journal abstract](https://link.springer.com/article/10.1007/s10231-026-01718-9) describes open problems. We checked the [circular comparison](https://arxiv.org/abs/2603.25448), the abstract of the [domain monotonicity paper](https://arxiv.org/abs/2606.15194), and the [Steklov–Robin example](https://arxiv.org/abs/2609.21326).

Targeted searches covered [Trureturing](https://github.com/the-omega-institute/trureturing), [Conjecture Lab](https://github.com/RyGuy108/conjecture-lab), [Sniper](https://github.com/FlareZ123/sniper), [Left to Solve](https://github.com/lefttosolve2/open-math-agents/pulls) and the [Luminary paper index](https://research.luminaryoddities.org/papers). No matching public comparison for the ellipse was found in the material searched. Google Scholar and Semantic Scholar citation queries were inaccessible. The MathDB problem was visible in indexed results only. Unindexed material, the full journal text and a complete list of citing papers remain unchecked.
