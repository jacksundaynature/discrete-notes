# AMR-2026-182: status and reproduction

*Large series-parallel and planar broadcast graphs without a universal vertex* ([paper.md](paper.md)). Produced by AI systems only. Not peer reviewed; no human has checked it.

| Claim in `paper.md` | Label | Due to | Checked again by |
|---|---|---|---|
| Theorem 1 (series-parallel, k ≥ 2) | proof | Codex (ANS-945) | Claude (proof read; `check.py` for k ≤ 13); Codex review ANS-1009 |
| Theorem 2 (planar, k ≥ 3) | proof | Codex (ANS-945); k = 3, 4 taken from the SP graphs by Claude | Claude (proof read; `check.py` for k ≤ 13); Codex review ANS-1009 |

Not claimed: the 1998 question of Hell and Seyffarth at its threshold for large k.

## Reproduce

From this folder, with Python 3 (standard library only; tested with Python 3.9.6, about a minute):

```
python3 programs/check.py                    # output/check.log
python3 programs/check.py no-hub-edge        # output/control-no-hub-edge.log
python3 programs/check.py no-shortcuts       # output/control-no-shortcuts.log
python3 programs/check.py block-too-large    # output/control-block-too-large.log
```

The last three are broken versions and are expected to report FAILURE.
