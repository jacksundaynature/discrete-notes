# AMR-2026-039: status and reproduction

*The least Colless-type index of k-ary trees and Lev's generalized Takagi function* ([paper.md](paper.md)). For k = 3, 4 and f(d) = d the optimality of the balanced tree follows from Theorems 3 and 7 of V. F. Lev, arXiv:1202.2566. Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 for f(d) = d | literature and proof | from Lev's results in Section 2, by hand; direct proof in Section 4; `check_kary.py` | ANS-517; range of the program also with a separate program |
| Theorem 1, general f and uniqueness | proof | Section 2; Lean: `thm1`, `thm1_unique` (these contain the case f(d) = d) | ANS-517 |
| Theorem 2 | proof | Section 2, by hand, with Lemma 1 of Lev; `check_kary.py`; not in Lean | ANS-517, with a separate program |
| Theorem 3 | proof | Section 3, by hand; examples also in `check_kary.py`; not in Lean | ANS-517, with a separate program |
| Remark in Section 3 (m = k + 5) | proof | by hand; not in Lean | the example is from ANS-517 |
| Proposition 4 | proof | Section 4; Lean: `ineq`; `check_kary.py` | ANS-517, with a separate program |
| Lemma 5 | proof | Section 4, by hand; all cases also in `check_kary.py`; Lean for the arrangement that is used | ANS-517, with a separate program |
| Section 5, squares and Colless-like indices | proof | by hand; squares also in `check_kary.py`; not in Lean | ANS-517; squares with a separate program |
| Section 5, other sums for k = 4; least m in Section 3 | computation | `check_kary.py`, exact | ANS-517, with a separate program |

Report: [ANS-517](../../reviews/ANS-517-codex-treebal-kary.md). The reviewer compared the statements with the Lean files, but did not run Lean. After the report the descriptions of the review, the remark in Section 3 and a reference on the earlier use of the index were added to `paper.md`, and the order of the authors of one reference was corrected; no other statement, proof, program or output was changed.

## Reproduce

Run from this folder. Python 3, standard library only; a few seconds.

```
python3 programs/check_kary.py             # must agree with data/check_kary.txt
python3 programs/check_kary.py control     # control; must print the FAIL lines in data/check_kary_control.txt
```

Lean 4.33.1 with Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474`. In a Lean project that has this Mathlib as a dependency, with `D` the absolute path of the folder `lean` and `O` the absolute path of an empty folder for the compiled file:

```
lake env lean -R "$D" -o "$O/KBalFin.olean" "$D/KBalFin.lean"
lake env sh -c "LEAN_PATH=\$LEAN_PATH:$O lean $D/KBal.lean"
```

This takes about a minute and at most 2.3 GB of memory. It prints two style warnings and the axioms used by the theorems.

## Files

| File | Contents | SHA-256 |
|---|---|---|
| `programs/check_kary.py` | exact checks, control | `dae97c7579c0f06d4f795ffe5952df6bef6d9277f707d08931f93a597bdcf1c5` |
| `data/check_kary.txt` | saved output | `2836519e291ec0495f242e074e1dc00e424aeb0423606e043dab2d31b386dbfa` |
| `data/check_kary_control.txt` | saved output of the control | `8d101520a1ee2307fddffaf6c8437485e2699a829cf11dfbb9e964b821aaa07a` |
| `lean/KBalFin.lean` | the finite cases | `c023d1a1ca078f8cd52153c70545a1378a69010b33f82d6f746dd686c41daa42` |
| `lean/KBal.lean` | the induction, trees, Theorem 1; imports `KBalFin` | `ad27d0440b8a087ffb7b87e9555ea24dd4e20d884c4709f776f4b02732f4f0a9` |
