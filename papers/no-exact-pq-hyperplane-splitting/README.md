# AMR-2026-150: status and reproduction

*No exact (p,q)-theorem for splitting point sets with hyperplanes* ([paper.md](paper.md)). Produced by AI systems only. Not peer reviewed; no human has checked it.

| Claim in `paper.md` | Label | Due to | Checked again by |
|---|---|---|---|
| First negative answer, d = 2, α = 1/2, explicit family (Section 5.1) | proof | Codex (ANS-890) | Claude (proof read; `check.py`); Codex review ANS-950 |
| Theorem 1 (all d, α = 1/2, odd sets, exact number) | proof; Lean | Claude | Codex reviews ANS-950, ANS-972; `check.py` in small cases |
| Negative answer at α = 1/2 (all d ≥ 2, p ≥ q ≥ d+1) | proof; Lean | Codex (plane, d = 2), Claude (all d) | Codex reviews ANS-950, ANS-972 |
| Theorem 2 (all d, α = 1/2, general position, measures) | proof; Lean | Codex (ANS-950); doubling also found by Claude | Claude (proof read; `doubled.py` for point sets in small cases); Codex review ANS-972 |
| Theorem 3 (all d, α < 1/2, general position) | proof | Claude | Codex reviews ANS-956 (earlier draft), ANS-972; not tested by computation |
| Theorem 3, version for measures | proof | Claude | Codex review ANS-972 |
| Theorem 4 (plane, every α, general position) | proof | Claude | Codex reviews ANS-956, ANS-972; `scales.py`, `example.py` in small cases |
| Section 6 (d = 1; dependence on ε at α = 1/2) | proof | Claude | Codex reviews ANS-950, ANS-972 |
| Section 6 (dependence on ε for every α in the plane) | proof | Claude | Codex review ANS-972 |

## Reproduce

From this folder, with Python 3 (standard library only; tested with Python 3.9.6):

```
python3 programs/example.py                      # compare with output/example.log; rewrites figures/colour1.svg
python3 programs/scales.py                       # compare with output/scales.log
python3 programs/scales.py same-scale            # broken; output/control-same-scale.log
python3 programs/scales.py common-transition     # broken; output/control-common-transition.log
python3 programs/check.py                        # compare with output/check.log (several minutes)
python3 programs/check.py same-sign              # broken; output/control-same-sign.log
python3 programs/check.py no-padding             # broken; output/control-no-padding.log
python3 programs/check.py flat                   # broken; output/control-flat.log
python3 programs/doubled.py                      # compare with output/doubled.log (about a minute)
python3 programs/doubled.py same-side            # broken; output/control-same-side.log
python3 programs/doubled.py far                  # broken; output/control-far.log
```

A line ending in `FAIL` is expected in each broken version.
