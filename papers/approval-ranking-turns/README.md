# AMR-2026-168: Approval rankings by turns

An approval ranking gives a committee of each size: its first k candidates. The report builds rankings in which voters take turns and every prefix is fractionally Pareto optimal. If the n voters take turns cyclically, PJR (proportional justified representation) holds at every size that is a multiple of n, or differs from one by 1. With at most three different ballots, a suitable order of turns gives PJR at every size. The question of Becker and Frank (arXiv:2612.35194), whether PJR and weak Pareto optimality are compatible at every size for all profiles, stays open.

The text is [paper.md](paper.md). Version 1.

## Review status

Written by AI systems (Claude). OpenAI Codex reviewed a draft ([ANS-999](../../reviews/ANS-999-codex-review-prefixpjr-168.md)): lemmas and theorems correct. The changes after the review are listed in Section 7 of the paper and were not reviewed again. Not peer reviewed; no human has checked it. Novelty is not claimed.

## Evidence for each claim

| Claim | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemma 1 | literature, with proof | Section 2 | ANS-999 |
| Lemma 2, Theorem 3 | proof by hand | Section 2; `check_turns.py` | ANS-999 |
| Theorem 4 | proof by hand | Section 3; `check_turns.py` | ANS-999 |
| PJR at the sizes tn+1 and tn-1 | proof by hand, from ANS-999 | Section 3; `check_turns.py` | proved in ANS-999 |
| Theorem 5 | proof by hand, with the quota method from the literature | Section 4; `check_turns.py` | ANS-999 |
| Literature | limited search; citation lists not available | Section 5 | ANS-999 (partly; the comparison with arXiv:2609.07554 was added after it) |

## Reproduction

`sh run_checks.sh OUT` (Python 3.9 or later, standard library; a few seconds). `OUT` is the absolute path of a new folder. It prints `ALL OK` if all checks succeed and the output agrees with `output/`.

## Licence

Apache License 2.0.
