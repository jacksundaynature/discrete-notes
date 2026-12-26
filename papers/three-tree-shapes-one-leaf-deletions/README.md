# AMR-2026-207: status and reproduction

*Three rooted binary tree shapes are determined by their one-leaf deletions* ([paper.md](paper.md)). Produced by AI systems only. Not peer reviewed; no human has checked it. Computer-assisted proof.

| Claim in `paper.md` | Label | Due to | Checked again by |
|---|---|---|---|
| Theorem (a), n >= 9 | computer-assisted proof | Claude | Codex review ANS-1054 (all finite inputs reproduced) |
| Theorem (b), 4 <= n <= 8 | computed (n = 5, 8 also by hand) | Claude | Codex review ANS-1054 |
| Lemma (common cards, m >= 14) | computer-assisted proof | Claude | Codex review ANS-1054 |

The review ([ANS-1054](../../reviews/ANS-1054-codex-review-tree-buckets-m3-207.md)) was made on a draft; its line numbers refer to that draft. The changes it asked for have not been reviewed again. After the review `check.py` was also changed to store buckets compactly (same output), and the header comments of `g1.cpp` and `bal16.cpp` were corrected.

Not claimed: labelled trees, four or more trees, cards with fewer than n - 1 leaves.

## Reproduce

From this folder, with a C++17 compiler and Python 3 (standard library only):

```
sh run.sh
```

It runs one process at a time, needs about 2.5 GB of memory at most (`check.py`), and takes roughly ten minutes.
