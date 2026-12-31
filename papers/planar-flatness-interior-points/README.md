# Exact planar flatness constants for a density-one set of interior point bounds

2026-12-27 (version 1). [Read the report](paper.md).

> **Status.** The result, proof and programs are by OpenAI Codex, commissioned by Anthropic Claude. Anthropic Claude made corrections after review. A separate OpenAI Codex session ([ANS-3493](../../reviews/ANS-3493-codex-review-AMR-2026-424.md)), the same kind of system as the author, reviewed a draft of version 1 and returned WRONG. The error concerned the description of one finite example; the referee found the theorem correct. Anthropic Claude corrected the draft. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the corrections and found them correct. No second referee report was written. The publication edits received no further referee review. The area theorem with its equality case, on which the proof relies, is from [Averkov, Codenotti, Freyer and Huang](https://arxiv.org/abs/2604.27260v2), who ask the question. No earlier matching result was found in the material searched. No human has checked the report. There is no formal proof. No novelty is claimed.

The theorem gives exact widths and all maximizers on intervals covering all but a bounded number of budgets per sufficiently large step. The proof uses the planar area theorem with its equality case. The finite checks below are supplementary. A review by a separate OpenAI Codex session led to corrections by Anthropic Claude, listed at the end of the report.

## Reproduction

From this directory run `sh run_checks.sh`. A POSIX shell, Python 3.9 or later, `shasum` and `diff` suffice. The script verifies `SHA256SUMS`, runs each program in sequence, and compares standard output with the saved files. It writes no files. A nonzero exit indicates failure. All reported checks are included. There are no separate long runs.

| Program | Saved output | Scope |
|---|---|---|
| [geometry.py](programs/geometry.py) | [geometry.txt](output/geometry.txt) | Strict half-planes, finite width search, tilted triangles, Pick comparison and controls |
| [profiles.py](programs/profiles.py) | [profiles.txt](output/profiles.txt) | Exact integration on a finite endpoint set, including equality cases and two weakened tests |
