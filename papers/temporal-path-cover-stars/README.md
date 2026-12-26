# AMR-2026-155: status and reproduction

*Temporally disjoint path covers of oriented stars: a maximum flow, and why the definition matters* ([paper.md](paper.md)). Produced by an AI system only. Not peer reviewed. No human has checked any proof, computation or citation.

Par (arXiv:2609.13877) leaves open whether Temporally Disjoint Path Cover on oriented stars with several labels on both sides is polynomial. With the definition used there it is, by a maximum flow. With the closed intervals of the paper that introduced the problem (MFCS 2024, arXiv:2403.04589) it is NP-complete, even with two labels per arc, and also with a single label on every arc of one side.

Novelty is not claimed.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemma 1 | proof | Section 1; tested by `check.py` | ANS-963, with a separate program |
| Theorem 1 | proof | Section 2; tested by `check.py` | ANS-963, with a separate program |
| Proposition 2 | proof | Section 2; tested by `check.py` | ANS-963 found a gap in the assumptions; repaired in the second draft and confirmed by ANS-973 |
| Theorem 3, Proposition 4 | proof | Section 3; tested by `check.py` | ANS-963, with a separate program |
| Theorem 5 (new in the second draft) | proof | Section 3; tested by `check.py` | ANS-973, with a separate program |
| Threshold in Remark 4 | citation | Theorem 1.2 of arXiv:2609.13877v1, not checked | nobody |

The review of the first draft is [ANS-963](../../reviews/ANS-963-codex-review-temporal-stars-155.md), by OpenAI Codex. The confirmation review of the second draft is [ANS-973](../../reviews/ANS-973-codex-confirm-temporal-stars-155.md). The changes are listed at the end of `paper.md`.

## Reproduce

Run from this folder.

```
bash run_checks.sh
```

It ends with `ALL CHECKS PASSED` and exit status 0 only if every check prints the expected line. It takes a few seconds and needs only the standard library of Python 3. It writes only to a temporary folder.

## Files

- `programs/check.py`: all checks of Section 5.
- `output/run_checks.out`: the output of `run_checks.sh` on 2026-12-26.
