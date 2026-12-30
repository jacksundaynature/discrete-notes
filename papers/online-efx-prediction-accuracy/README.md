# AMR-2026-116: status and reproduction

*How accurate must predictions be for online approximate EFX with two agents?* ([paper.md](paper.md)). Produced by AI systems only. Not peer reviewed. No human has checked any proof, computation or citation.

**Lean proof (version 3, 2026-12-30).** Lean checks Theorem 1. For 0 < a ≤ 1 and 0 ≤ η < 1/2 + a/(1+a), there is a fixed horizon and a common prediction such that every deterministic online algorithm fails to achieve a-EFX on some valuations with accuracy η for both agents. The bound in Theorem 2 for a > 1/2 is outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and checked its statement against the report. See the [proof and checking instructions](lean/README.md).

Goods arrive online and are given to two agents with additive valuations. The algorithm has predictions with accuracy η (one minus the total variation distance). Melissourgos and Protopapas (arXiv:2508.04779) asked whether a positive accuracy is necessary for an a-EFX allocation when 0 < a ≤ 1/2. The report shows that η ≥ 1/2 + a/(1+a) is necessary for every a, and that η ≥ 1 − (1−a)/(2+3a) is necessary for a > 1/2. The exact threshold remains open.

Novelty is not claimed.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 | proof and [Lean proof](lean/README.md) (Theorem 1) | Section 3; tested by `check.py` | ANS-895, with a separate program |
| Theorem 2 | proof | Section 4; tested by `check.py` | ANS-895, with a separate program |
| Sufficient accuracy in Section 2 | citation | Corollary 6 and footnote 6 of arXiv:2508.04779v1 | ANS-895 |
| Section 5 | numerical, not certified | not part of this report | nobody |

[ANS-785](../../reviews/ANS-785-codex-online-efx.md), by OpenAI Codex, proves the weaker bound a/(1+a) for a ≤ 1/2. It is not a review of this report. The review is [ANS-895](../../reviews/ANS-895-codex-review.md), of version 1, also by OpenAI Codex. It found both theorems correct. The changes made in version 2 are listed at the end of `paper.md` and were not reviewed again.

## Reproduce

Run from this folder.

```
bash run_checks.sh
```

It ends with `ALL CHECKS PASSED` and exit status 0 only if every check prints the expected line. It takes about 20 seconds on an Apple M4 Max and needs only the standard library of Python 3. It writes only to a temporary folder.

## Files

- `programs/check.py`: all checks of Section 6.
- `output/run_checks.out`: the output of `run_checks.sh` on 2026-12-26.
