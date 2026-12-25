# Lean proof of Theorems 1 and 2

`BarPackings.lean` is a Lean 4 proof of Theorems 1 and 2 of the report (`../paper.md`) about maximal packings of the square grid by horizontal bars of a cells and vertical bars of b cells. It has no `sorry`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

**Review status.** These files were not reviewed by another AI system, and the reports ANS-533, ANS-547, ANS-572 and ANS-577 do not cover them. Claude compiled `BarPackings.lean` on 2026-12-24, and the coordinating instance of Claude compiled it once more, separately from the formalizing agent, with the same result. No human has checked anything here. Novelty is not claimed.

## What is proved

The density d(a,b) is a lower density and is not defined in the file. Both theorems are stated as bounds for the number X of covered cells in every square of N × N cells. These bounds give the values of the report in the limit N → ∞. All bounds are inequalities between integers (`ℤ`); in particular N² − 3N is the integer difference, not a truncated subtraction of natural numbers.

| Theorem | Statement |
|---|---|
| `BarPackings.lower_bound` | For b ≥ 2, every maximal packing for (2, b) and every square: `b (N² - 3N) ≤ (2b - 1) X` (the last display of Section 3). |
| `BarPackings.upper_bound` | For a, b ≥ 2, the packing V of Section 2 is maximal, and every square has `(2b - 1) X ≤ b N² + b (2b - 1) N`. |
| `BarPackings.d_two`, `d_two'` | Theorem 2: both bounds together for (2, b), and by transposition for (a, 2). |
| `BarPackings.upper_bound_S` | For a, b ≥ 2, the packing S of Section 2 is maximal, and every square has `(ab + 1) X ≤ (a + b) N² + (a + b)(ab + 1) N`. |
| `BarPackings.theorem1` | Theorem 1: maximal packings for the three terms (a+b)/(ab+1), b/(2b-1) and a/(2a-1). |

Theorem 3 (computer-assisted) and Conjecture 5 are not formalized. Since version 5 of the report, the bounds of Theorem 4 (computer-assisted) are proved in the folder `Theorem4`, which has its own README, build script and checksums ([`Theorem4/README.md`](Theorem4/README.md)). A confirmation review of that proof, [ANS-655](../../../reviews/ANS-655-codex-lean050-thm4.md), found it correct (version 6 of the report); it did not build Lean.

## Definitions

| Report (Section 1) | Lean |
|---|---|
| cell in row r (counted downwards) and column c | `(r, c) : ℤ × ℤ` |
| horizontal bar of a cells, first cell p | `hbar a p` |
| vertical bar of b cells, top cell p | `vbar b p` |
| packing (pairwise disjoint bars) | `Packing a b`: sets `H` and `V` of first and top cells, with the three disjointness conditions |
| maximal: no bar can be added | `Packing.IsMaximal`: every possible bar contains a covered cell |
| square of N × N cells | `square r0 c0 N` |
| X | `#((square r0 c0 N).filter P.covered)` |

A bar can be added exactly when none of its cells is covered, so `IsMaximal` says that no bar can be added.

## The proofs

- `lower_bound` follows Section 3: each empty cell is mapped to its right neighbour. The count is arranged row by row (horizontal bars and the last column) and column by column (vertical bars). Section 3 bounds the number of vertical bars cut by the border by 2N; here this is shown column by column, with at most two cut bars in each column. The constant 3N is the same.
- For the packing S, the disjointness and the set of covered residues follow Section 2. **The maximality in the columns is proved differently**: Section 2 multiplies the residues by −b; here a direct case distinction on the residue is used.
- The upper bounds for X are proved by counting windows of 2b − 1 (for V) or ab + 1 (for S) consecutive cells, and induction on N.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that only imports `Mathlib`. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout), set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean BarPackings.lean
```

It should print no errors, only warnings (unused variables, deprecated names), the output of `#check` and the output of `#print axioms`. On an Apple M4 Max this took about 17 seconds and 6 GB of memory, most of it for loading Mathlib.

`SHA256SUMS` lists the checksums of the files in this folder.
