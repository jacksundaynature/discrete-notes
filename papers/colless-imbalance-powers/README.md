# AMR-2026-036: status and reproduction

*Powers of the imbalance: when maximally balanced trees minimize weighted Colless-type indices* ([paper.md](paper.md)). A sequel to [AMR-2026-033](../colless-balanced-trees/paper.md) and [AMR-2026-034](../colless-quadratic-weights/paper.md). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1, optimality and uniqueness | proof | Sections 2 and 3; Lean: `thm1`, `thm1_unique`; `check_pp.py` for the optimality | ANS-506; with a separate program for p = 1, 3/2, 2 and n up to 14 |
| Theorem 2, optimality and uniqueness | proof | Section 1; Lean: `thm2`, `thm2_unique` | ANS-506 |
| Proposition 3 and Lemma 4 | proof | Section 3; Lean: `K_opt`, `PQ`; `check_pp.py` | ANS-506; with a separate program for a+b up to 125 |
| Corollary and the remark on uniqueness | proof | Section 1, by hand; for p > 2 it uses AMR-2026-034; not in Lean | ANS-506 |
| Remark on general weights | proof | Section 1, by hand; not in Lean | the example is from ANS-506 |
| Section 4 | proof | by hand; not in Lean | ANS-506 |

Report: [ANS-506](../../reviews/ANS-506-codex-treebal-pp.md). The reviewer compared the statements with the Lean files, but did not run Lean. After the report the report number, the descriptions of the review and the second remark in Section 1 were added to `paper.md`; no other statement, proof, program or output was changed.

## Reproduce

Run from this folder. Python 3, standard library only; about one minute.

```
python3 programs/check_pp.py             # must agree with data/check_pp.txt
python3 programs/check_pp.py control     # control; must print the FAIL lines in data/check_pp_control.txt
```

Lean 4.33.1 with Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474`. In a Lean project that has this Mathlib as a dependency, with `D` the absolute path of the folder `lean` and `O` the absolute path of an empty folder for the compiled file:

```
lake env lean -R "$D" -o "$O/PBalCore.olean" "$D/PBalCore.lean"
lake env sh -c "LEAN_PATH=\$LEAN_PATH:$O lean $D/PBal.lean"
```

This takes about a minute and at most 3 GB of memory. It prints one style warning and the axioms used by the theorems.

## Files

| File | Contents | SHA-256 |
|---|---|---|
| `programs/check_pp.py` | exact checks, control | `da0df264f10d860941319582a9615006bff5055cdaa4b35b83c40f96fae15625` |
| `data/check_pp.txt` | saved output | `91e9b5cc287471cd05981fc4e20d3155e04158b969e221ab8ce72abaf4ecf96b` |
| `data/check_pp_control.txt` | saved output of the control | `b0f642069e0a0cb851bda7828f070a4945e8e7b03cd1e831ac9ede6ab77f32ba` |
| `lean/PBalCore.lean` | the induction, Proposition 3, trees | `3b2a64c9e7f6e0d20bd2e15b02f95fcd611de3efb80ef585ba51e5030e62cb6d` |
| `lean/PBal.lean` | the integral, Theorems 1 and 2; imports `PBalCore` | `7db723144a9da0ff28098c88baa79f3bc4ddc2fe5e2293be2d6e9ece9a84ae8c` |
