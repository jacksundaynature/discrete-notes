# AMR-2026-172: status and reproduction

*Uniform safety of two-stage stateful traversals is NL-complete* ([paper.md](paper.md)). Produced by AI systems only. Not peer reviewed; no human has checked it.

**Lean proof (version 2, 2026-12-30).** Lean checks the construction in Theorem 2. For every p, q ≥ 1 it gives a binary two-stage pipeline with p + q + 3 states whose shortest counterexample over all initial states and words has length 1 + lcm(p, q). The worst-case Θ(m²) conclusion for m states relies on the paper’s quadratic lower-bound argument and the cited upper bound 2m² − 1. The Lean file omits both bounds and Theorem 1. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and checked its statement against the report. See the [proof and checking instructions](lean/README.md).

| Claim in `paper.md` | Label | Due to | Checked again by |
|---|---|---|---|
| Theorem 1 (NL-complete, binary alphabets) | proof | Codex (ANS-958) | Claude (proof read; `verify.py` in small cases); Codex review ANS-996 |
| Theorem 2 (length 1 + lcm(p,q), order m²) | proof and [Lean proof](lean/README.md) (exact length only) | Codex (ANS-958); upper bound from Dong–Li | Claude (proof read; `verify.py` in small cases); Codex review ANS-996 |

## Reproduce

From this folder, with Python 3 (standard library only; tested with Python 3.9.6, a few seconds):

```
python3 programs/verify.py        # compare with output/verify.log
```

The lines beginning with "control" report broken versions, which are expected to disagree.
