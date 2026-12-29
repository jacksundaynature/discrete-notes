# AMR-2026-349

[Minimum degree for Fourier decay of powers of a finite Blaschke product](paper.md), version 1, 2026-12-27.

> **Status.** AMR-2026-349, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is analytic. The computer-assisted checks are supplementary. Nothing in Lean. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) ([ANS-3023](../../reviews/ANS-3023-codex-review-AMR-2026-349.md)) reviewed a draft of version 1 and returned CORRECT. A separate OpenAI Codex session, the same kind of system as the author, checked the sources and overlap with earlier work. The reviewer checked the construction and decay argument. The overlap reviewer expanded all 48 examples independently. No proof repair was required. The publication edits were not reviewed again. No human has checked anything. There is no formal proof or claim of novelty.

Run `./run_checks.sh` with a POSIX shell, Python 3.9 or later, `shasum`, `mktemp` and `diff`. The script verifies `SHA256SUMS`, runs `programs/check.py` and compares its output with [output/check.txt](output/check.txt). It uses a temporary directory here and runs the checks sequentially. There are no external Python dependencies or separate heavy runs.

The proof is analytic. The program independently tests both parities for degrees 2 through 24 and two additional cubics by exact polynomial arithmetic. It also tests incorrect orders, reversed coefficients, perturbed slopes, a zero constant term and a repeated factor. See the paper for the limits of the literature search and computations.
