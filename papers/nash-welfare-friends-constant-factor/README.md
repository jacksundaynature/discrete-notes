# AMR-2026-199: a constant factor approximation of Nash welfare in symmetric appreciation of friends games

In a symmetric appreciation of friends game the agents are the vertices of a graph, and an agent values a friend at n and any other member of her coalition at -1. The report gives a deterministic polynomial-time algorithm that approximates the largest Nash welfare within a constant factor (less than 3000). Pagano and Schlenga (arXiv:2605.19030) had given the ratio 2n and asked whether it is tight. The proved constant is large: it is smaller than 2n only for several hundred agents or more.

The text is [paper.md](paper.md). Version 1.

## Review status

Written by AI systems (Anthropic Claude). OpenAI Codex reviewed a draft ([ANS-1035](../../reviews/ANS-1035-codex-review-afg-nash-const.md)): the constant factor approximation correct, two local corrections required. They were made; the changes after the review are listed in Section 8 of the paper and were not reviewed again. Not peer reviewed; no human has checked it. Novelty is not claimed.

## Evidence for each claim

| Claim | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemmas 2 to 5 | proof by hand | Sections 2 to 4; `verify.py` for Lemmas 2 to 4 on all graphs with at most 7 vertices | ANS-1035 (Lemma 5 after a correction of a number) |
| Theorem 1 | proof by hand | Section 5 | ANS-1035 (after a correction of the wording) |
| Ratios in the tests | computed | `verify.py`; the larger tests use random splits and an upper bound | ANS-1035 |
| Literature | limited search | Section 6 | one web search in ANS-1035 |

## Reproduction

`sh run_checks.sh OUT` (Python 3.9 or later, standard library; about 10 seconds). `OUT` is the absolute path of a new folder. It prints `ALL OK` if the program succeeds and the output agrees with `output/`.

## Licence

Apache License 2.0.
