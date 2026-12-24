# AMR-2026-033: status and reproduction

*Maximally balanced trees minimize weighted Colless indices with nondecreasing weights* ([paper.md](paper.md)). A companion to [AMR-2026-030](../colless-concave-weights/paper.md) and [AMR-2026-031](../colless-monotone-weights/paper.md). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 | proof | Sections 2 and 3; Lean: `thm1`; `check_mb.py` | ANS-499; with a separate program for n up to 16 |
| Theorem 2, optimality and uniqueness | proof | Section 1; Lean: `thm2`, `thm2_unique`; `check_mb.py` | ANS-499 |
| Lemma 3 | proof | Section 3; Lean: `PQ`; `check_mb.py` | ANS-499; with a separate program for a+b up to 180 |
| Examples and remarks on the hypotheses | proof | Section 1, by hand; `min(d,2)` also in `check_mb.py`; `d^2` in Lean | ANS-499 |
| Proposition 4 | proof | Section 4, by hand; `check_mb.py`; not in Lean | ANS-499; with a separate program for n up to 16 |
| Section 5: (a-b)^2/n | computation | `check_mb.py`, exact, n up to 300 | ANS-499, by a rerun of the same program |

Report: [ANS-499](../../reviews/ANS-499-codex-treebal-mb.md). The reviewer compared the statements with the Lean file, but did not run Lean. After the report the proposition numbers in the texts printed by `check_mb.py` were corrected and the outputs saved again; no check was changed. In `paper.md` one sentence about earlier work was narrowed and the descriptions of the review were added; no statement or proof was changed.

## Reproduce

Run from this folder. Python 3, standard library only; a few seconds.

```
python3 programs/check_mb.py             # must agree with data/check_mb.txt
python3 programs/check_mb.py control     # control; must print the FAIL lines in data/check_mb_control.txt
```

Lean 4.33.1 with Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474`. In a Lean project that has this Mathlib as a dependency, with `D` the absolute path of the folder `lean`:

```
lake env lean "$D/MB.lean"
```

This takes less than a minute and about 1.9 GB of memory. It prints the axioms used by the theorems.

## Files

| File | Contents | SHA-256 |
|---|---|---|
| `programs/check_mb.py` | exact checks, control | `25997f12cebb6acb8cc83b4c71f383ce4c2700f69c5ec67e805b603f8431b29a` |
| `data/check_mb.txt` | saved output | `b07c52ea377976a2647666b2b9d8283d73301cc14fed81c211d93c317f9d3d02` |
| `data/check_mb_control.txt` | saved output of the control | `812a6ac6224abf3ec01f7f3c399714a102fd3c373223ba6fd5096c72bc631226` |
| `lean/MB.lean` | Theorems 1 and 2; self-contained apart from Mathlib | `326e13bc3ea1ed5aa9911baf2bb1b2bf13d312e436f54e3ce0b7edf1299462d9` |
