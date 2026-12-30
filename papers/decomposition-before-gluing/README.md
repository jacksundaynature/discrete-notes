# AMR-2026-121: status and reproduction

*Decomposition before assembly for the operations named in Conjecture D of Rabel and Runge* ([paper.md](paper.md)). Produced by AI systems only. Not peer reviewed; no human has checked it. The answers of Codex are [ANS-784](../../reviews/ANS-784-codex-rabel-runge-excerpt.md) (the source of Theorems 1 and 2) and [ANS-873](../../reviews/ANS-873-codex-review-rabel-runge-121.md) (a review of a draft).

**Lean proof (version 2, 2026-12-30).** Lean checks Theorem 1. It puts decomposition before gluing for operations S, C and G, including the variant with structural component extraction followed by H, S and C operations. The file represents each model by its vertex set and hidden set, with a fixed parent relation. The counterexample in Theorem 2 and the result of Theorem 3 are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).

| Claim in `paper.md` | Label | Due to | Checked again by |
|---|---|---|---|
| Theorem 1 (S, C, G; blocks) | proof | Codex (ANS-784) | Claude; Codex (ANS-873). See also the [Lean proof](lean/README.md) for the scope given above. |
| Theorem 2 (two-node counterexample with hiding) | proof | Codex (ANS-784) | Claude; Codex (ANS-873) |
| Theorem 3 (one final marginalization) | proof | Claude | Codex (ANS-873) |
| Comparison of closures for up to 5 nodes | computation | Claude | Codex (ANS-873, own program; its programs are not included) |

One-sentence summary: for the operations named in the conclusion of Conjecture D, decomposition can be done before gluing; if free hiding is added this fails, and one marginalization at the end repairs it.

## Reproduce

From this folder, with Python 3 (standard library only; tested with Python 3.9.6; under a minute per run):

```
python3 programs/closure.py            # compare with output/closure.log
python3 programs/closure.py no-C       # broken version; compare with output/control-no-C.log
python3 programs/closure.py hide-one   # broken version; compare with output/control-hide-one.log
python3 programs/closure.py strict     # restricted gluing operands; compare with output/strict.log
```

`A_fail`, `blocks_fail`, `B_fail` count failures of the statements (A), (B), (C) of Section 6 of the paper (all 0 in the main run). `strictH` counts cases where hiding only before gluing gives less than hiding freely (expected to be positive).
