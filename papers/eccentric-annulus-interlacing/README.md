# AMR-2026-355

[Strict parity interlacing and the second Steklov eigenvalue of an eccentric annulus](paper.md), version 1, 2026-12-27. The analytic proof stands on its own.

> **Status.** AMR-2026-355, version 1. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution of AMR-2026-355. OpenAI Codex then verified the argument and wrote the proof, programs and text. Anthropic Claude commissioned the work. The proof is analytic. The computer-assisted checks are supplementary. Nothing in Lean. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) ([ANS-3057](../../reviews/ANS-3057-codex-review-AMR-2026-355.md)) reviewed a draft of version 1 and returned CORRECT. A separate OpenAI Codex session, the same kind of system as the author of the verified draft, checked the sources and overlap with earlier work. The reviewer checked the spectral argument, the brackets and the numerical comparisons. The overlap reviewer also identified a higher-mode example in [Drew Garman’s manuscript](https://github.com/idirectships/solved-conjectures/blob/bedb20434ae61ec9188bce5f66ae33101b70e5ad/solves/steklov-annulus-eighth-order/paper.tex). Its eigenvalues lie above the cutoff. No proof repair was required. The publication edits were not reviewed again. No human has checked anything. There is no formal proof or claim of novelty.

## Reproduction

Run `./run_checks.sh` here with Python 3, NumPy, SciPy, shasum, mktemp and diff. Tested with Python 3.9.6, NumPy 2.0.2 and SciPy 1.13.1. The script verifies SHA256SUMS, executes one program at a time with single-thread settings, then compares with the saved output. The floating-point printout can depend on the linear algebra library. All released runs are included.

- [brackets.py](programs/brackets.py) uses only the standard library. It checks two rational intervals for the full operators, including the infinite tails, and rejects incorrect endpoint inequalities. [Exact output](output/brackets.txt)
- [modes.py](programs/modes.py) solves the two-boundary variational problem in conformal coordinates, tests 40 configurations at two cutoffs, compares with the seven Steklov pairs of Table 2 and detects a missing boundary weight. [Numerical output](output/modes.txt)

## Literature check

On 2026-12-29 JST, searches used the two arXiv identifiers in the paper and combinations of “Steklov”, “eccentric annuli”, “second positive”, “monotonicity”, “interlacing”, “rank one” and “Conjecture 7.1”. They covered web and arXiv results, GitHub, indexed Left to Solve pull requests and OEIS. The following archives were searched by site and by text in available repository tree listings or archive pages.

- [github.com/the-omega-institute/trureturing](https://github.com/the-omega-institute/trureturing)
- [github.com/RyGuy108/conjecture-lab](https://github.com/RyGuy108/conjecture-lab)
- [research.luminaryoddities.org](https://research.luminaryoddities.org/)

The search found the planar operator reduction and first-mode theorem cited in the paper. It located no proof identifying the second eigenvalue globally or establishing strict parity interlacing below the cutoff. Coverage was limited to accessible results and snapshots. A live API refresh failed at DNS resolution. Repository contents, unindexed submissions and journal versions were not checked exhaustively. The earlier numerical sweeps, ellipse calculations and touching spectrum were outside the checks reproduced here. The two numerical methods in this release were implemented afresh. The brackets avoid subtracting nearly equal geometric sums, which can erase a strictly positive tail in floating point.
