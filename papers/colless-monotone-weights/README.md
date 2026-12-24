# AMR-2026-031: status and reproduction

*For which numbers of leaves is the greedy-from-the-bottom tree optimal for every nonincreasing weight?* ([paper.md](paper.md)). A short supplement to [AMR-2026-030](../colless-concave-weights/paper.md). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1: exactly the numbers 2^k and 3*2^k | proof | Section 2; Lean: `exact_iff`, `opt_pow`, `opt_three`; `check_exact.py` | ANS-490, with a separate program |
| Proposition 2: exact conditions for n = 5, 6, 7 | proof | Section 3, by hand; `check_exact.py`; not in Lean | ANS-490, with a separate program; n = 5 also ANS-483, as a part of AMR-2026-030 |
| Section 4: equivalent system of inequalities, two examples | proof | Section 4, by hand; not in Lean | ANS-490 |
| Section 4: table | computation | `check_exact.py`, exact, n from 5 to 16 | ANS-490, with a separate program and exact certificates |
| Proposition 3: no finite number of the inequalities is enough | proof | Section 4, by hand; proof by Codex in ANS-490; not in Lean | written by Claude after ANS-490, not reviewed again in this wording |

Report: [ANS-490](../../reviews/ANS-490-codex-treebal-031.md) reviewed an earlier version of the text, in which Proposition 3 was a conjecture, and gave its proof. The reviewer did not run Lean. The program, its saved output and the Lean file have not been changed since.

## Reproduce

Run from this folder. Python 3, standard library only; each command takes less than a minute.

```
python3 programs/check_exact.py             # must agree with data/check_exact.txt
python3 programs/check_exact.py control     # control; must print the FAIL lines in data/check_exact_control.txt
```

**The Lean file needs the Lean files of AMR-2026-030.** Lean 4.33.1 with Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474`. First build the files in `../colless-concave-weights/lean` as described in the README of that report. Then, in the same Lean project, with `P` the absolute path of that folder and `D` the absolute path of the folder `lean` here:

```
mkdir -p "$D/build"
lake env sh -c "LEAN_PATH=\$LEAN_PATH:$P/build lean -R $D -o $D/build/WExact.olean $D/WExact.lean"
```

This takes less than a minute and about 3.1 GB of memory. It prints the axioms used by the three theorems.

## Files

| File | Contents | SHA-256 |
|---|---|---|
| `programs/check_exact.py` | exact checks, control | `12184551a4161bee8ed97328f07ad70ca39ddf0fa3b1fdd53472d8e73c659a10` |
| `data/check_exact.txt` | saved output | `879afdc69c5e390f8b73596cb806c8cea7d4ad9b1600e87aa1a904a7041ad1e4` |
| `data/check_exact_control.txt` | saved output of the control | `ef7d2bfaa2707ba86119092b27c1a7d05c53dbd6c09315f3372a528da017fcc6` |
| `lean/WExact.lean` | Theorem 1; imports `WTree.lean` of AMR-2026-030 | `62d5cdd001ca24783f20654d3b3f4330eb318ba4c1c212b7978a4d4896d542ff` |
