# AMR-2026-034: status and reproduction

*Maximally balanced trees minimize weighted quadratic Colless indices when n w(n) is nondecreasing* ([paper.md](paper.md)). A sequel to [AMR-2026-033](../colless-balanced-trees/paper.md). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1, optimality and uniqueness | proof | Sections 2 and 3; Lean: `thm1`, `thm1_unique`; `check_sq.py` | ANS-504; with a separate program for n up to 14 |
| Theorem 2, optimality and uniqueness | proof | Section 1; Lean: `thm2`, `thm2_unique`; `check_sq.py` | ANS-504 |
| Lemma 4 | proof | Section 3; Lean: `PQ`; `check_sq.py` | ANS-504; with a separate program for a+b up to 160 |
| Proposition 3, Lemma 5 and the corollary | proof | Sections 1 and 4, by hand; `check_sq.py` for Lemma 5 and for q = 2; not in Lean | ANS-504; Lemma 5 and the examples also with a separate program |
| Bound (2) on the size of n | proof | Section 4, by hand; the number 435 also in `check_sq.py` | ANS-504 |
| Remarks in Section 1 | proof | by hand; n = 5 and n = 6 also in `check_sq.py` | ANS-504 |
| Tables in Section 4 | computation | `check_sq.py`, exact | ANS-504, with a separate program |

Report: [ANS-504](../../reviews/ANS-504-codex-treebal-sq.md). The reviewer compared the statements with the Lean file, but did not run Lean. After the report one label in the output of `check_sq.py` was corrected and the output saved again; no check was changed. In `paper.md` the descriptions of the review were added and the last sentence of the remarks in Section 1 was changed; no statement or proof was changed.

## Reproduce

Run from this folder. Python 3, standard library only; less than a minute.

```
python3 programs/check_sq.py             # must agree with data/check_sq.txt
python3 programs/check_sq.py control     # control; must print the FAIL lines in data/check_sq_control.txt
```

Lean 4.33.1 with Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474`. In a Lean project that has this Mathlib as a dependency, with `D` the absolute path of the folder `lean`:

```
lake env lean "$D/SQ.lean"
```

This takes less than a minute and about 1.9 GB of memory. It prints one style warning and the axioms used by the theorems.

## Files

| File | Contents | SHA-256 |
|---|---|---|
| `programs/check_sq.py` | exact checks, control | `d78255d32025a10b417f810d4020b0971ff8f35c18bc1512675616c92dbdb0f1` |
| `data/check_sq.txt` | saved output | `55b68fbcbbeb79c510278d00faa2179bfe33217681cee596406779417c09f05d` |
| `data/check_sq_control.txt` | saved output of the control | `200286fb6642c993967ccbf6acd694427f3e3b04d0e4dd4c2d796e6a5da96ed1` |
| `lean/SQ.lean` | Theorems 1 and 2; self-contained apart from Mathlib | `3e44bf96e4f80c910661c56e5a8f3d8f6de0a1b15004980f15caff68fc8caede` |
