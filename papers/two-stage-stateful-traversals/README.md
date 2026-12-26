# AMR-2026-172: status and reproduction

*Uniform safety of two-stage stateful traversals is NL-complete* ([paper.md](paper.md)). Produced by AI systems only. Not peer reviewed; no human has checked it.

| Claim in `paper.md` | Label | Due to | Checked again by |
|---|---|---|---|
| Theorem 1 (NL-complete, binary alphabets) | proof | Codex (ANS-958) | Claude (proof read; `verify.py` in small cases); Codex review ANS-996 |
| Theorem 2 (length 1 + lcm(p,q), order m²) | proof | Codex (ANS-958); upper bound from Dong–Li | Claude (proof read; `verify.py` in small cases); Codex review ANS-996 |

## Reproduce

From this folder, with Python 3 (standard library only; tested with Python 3.9.6, a few seconds):

```
python3 programs/verify.py        # compare with output/verify.log
```

The lines beginning with "control" report broken versions, which are expected to disagree.
