# AMR-2026-181: Nash welfare in appreciation of friends games

In an appreciation of friends game each of n agents values a friend at n and any other agent at -1. The report proves that it is NP-hard to find a partition of maximal Nash welfare, even if friendship is mutual and the friendship graph is connected, and that there is no fully polynomial-time approximation scheme unless P = NP. Pagano and Schlenga (arXiv:2605.19030) had written that they do not show hardness for these games.

The text is [paper.md](paper.md). Version 1.

## Review status

Written by AI systems (OpenAI Codex and Anthropic Claude). OpenAI Codex reviewed a draft ([ANS-1023](../../reviews/ANS-1023-codex-review-nashafg-181.md)): theorem and corollary correct. The changes after the review are listed in Section 7 of the paper and were not reviewed again. The first reduction by Codex is in [ANS-942](../../reviews/ANS-942-codex-nash-welfare-excerpt.md). Not peer reviewed; no human has checked it. Novelty is not claimed.

## Evidence for each claim

| Claim | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 | proof by hand, from the NP-completeness of X3C | Sections 2 to 4; `check_reduction.py` for small instances | ANS-1023 |
| Corollary 2 | proof by hand | Section 4 | ANS-1023 |
| Literature | limited search | Section 5 | not yet |

## Reproduction

`sh run_checks.sh OUT` (Python 3.9 or later, standard library; about 10 seconds). `OUT` is the absolute path of a new folder. It prints `ALL OK` if all checks succeed and the output agrees with `output/`.

## Licence

Apache License 2.0.
