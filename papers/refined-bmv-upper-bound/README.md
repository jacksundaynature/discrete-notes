# Which words in two positive semidefinite matrices are bounded by tr(AⁿBᵐ), and the exact range of the refined BMV upper bound

2027-01-02 (version 1). [Read the report](paper.md).

> **Status.** AMR-2027-001, version 1. This report was first published on 2027-01-02 as AMR-2026-429; only its number was changed. Written proofs; the computations are supplementary. Results, proofs, programs and text by Anthropic Claude. Reviewed by three separate Anthropic Claude sessions, the same kind of system as the author ([CLA-002](../../reviews/CLA-002-claude-reviews-AMR-2027-001.md)). No human has checked the report. There is no formal proof. No novelty is claimed.

## Result in one line

The average of tr W over all words with n letters A and m letters B is at most tr(AⁿBᵐ) for all positive semidefinite A, B if and only if 1/n + 1/m ≥ 1/2; otherwise the ratio is unbounded already for 3 × 3 matrices. A criterion for single words with any real exponents is included.

## Reproduction

Run `./run_checks.sh` with a POSIX shell, Python 3.9 or later, shasum, mktemp and diff. It verifies the hashes, runs the four programs and compares their results byte for byte. No external packages are needed. No proof depends on a computation.

| Program | Saved output | Scope |
|---|---|---|
| [words.py](programs/words.py) | [words.txt](output/words.txt) | Admissible words for 1 ≤ n ≤ m ≤ 9; Lemma 1 and the weight zero |
| [average.py](programs/average.py) | [average.txt](output/average.txt) | Exact 3 × 3 counterexamples for 40 pairs |
| [necessity.py](programs/necessity.py) | [necessity.txt](output/necessity.txt) | Exact counterexamples for 610 single words |
| [positive.py](programs/positive.py) | [positive.txt](output/positive.txt) | Control with random matrices, not used in a proof |

[common.py](programs/common.py) contains the shared routines.

## Literature check

See Section 8 of the report, which lists what was read on 2027-01-02.

## Changes

Version 1, 2027-01-02. Initial release.
