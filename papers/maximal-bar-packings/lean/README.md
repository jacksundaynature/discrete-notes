# Lean proofs of Theorem 1, Theorem 4 (b) and the lower bound 27/47

`MaximalBarPackings.lean` is a Lean 4 proof of two results of the report (`../paper.md`). Theorem 1: there are periodic maximal packings of density 24/41 by bars of three cells and of density 8/17 by bars of four cells. Theorem 4 (b): there are uncountably many packings by bars of three cells whose covered set is the set X of Section 2; all of them are maximal and have density 24/41. The file has no `sorry` and no `native_decide`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

`LowerBound2747.lean` is a Lean 4 proof of the lower bound of Section 7: every maximal packing by bars of three cells has lower density at least 27/47. It has no `sorry` and no `native_decide` either, and uses the same three axioms. The two files are independent; each is a single module that imports some modules of Mathlib.

The lower bounds of Theorems 2 and 3, Theorem 4 (a) and Theorem 5 are **not** formalized. So the files prove that 24/41 and 8/17 are attained, and that 27/47 is a lower bound for bars of three cells, but not that 24/41 and 8/17 are the minimum densities.

## Definitions

In both files the definitions are copied without change from the Lean files of AMR-2026-037 (`../../goddard-bar-packings/lean/Bars037/Defs.lean`), so that the statements can be compared with `Bars037.theoremA_a` of that folder. Only the namespace differs (`Bars020`). The helper lemmas `S`, `S_sum`, `sum_Ico_int`, `count_eq`, `mult_card`, `density_of_count` and `IsMaximal.meets` are also taken from those files (each Lean file contains the ones it uses). `LowerBound2747.lean` also copies `ratio` and `lowerDensity` from `Bars037/LowerDensity.lean`: the lower density is the lower limit of the proportion of covered cells in the squares of N × N cells with a fixed corner.

| Report (Section 1) | Lean |
|---|---|
| cell in row r (counted downwards) and column c | `(r, c) : ℤ × ℤ` |
| bar of m cells, packing, maximal | `IsBar`, `IsPacking`, `IsMaximal` (each bar that is not in the packing meets one of its bars) |
| periodic | `IsPeriodic`: invariant under two linearly independent translations |
| density | `HasDensity P d`: for every fixed corner, the proportion of covered cells in the squares of N × N cells tends to d |
| covered set | `covered P` |

## What is proved

| Theorem | Statement |
|---|---|
| `Bars020.theorem1_three` | `∃ P, IsPacking 3 P ∧ IsMaximal 3 P ∧ IsPeriodic P ∧ HasDensity P (24 / 41)` |
| `Bars020.theorem1_four` | `∃ P, IsPacking 4 P ∧ IsMaximal 4 P ∧ IsPeriodic P ∧ HasDensity P (8 / 17)` |
| `Bars020.covered3_iff` | the covered set of the packing `P3` used for `theorem1_three` is the set X of formula (1): the cell (r, c) is covered exactly if the letter of `w` with index c + 59r mod 82 is not a dot |
| `Bars020.theorem4b` | the three parts of Theorem 4 (b), see below |

**How to read `theorem4b`.** It has three parts, with X = `covered P3`:

1. There is an injective map `F : (ℕ → Bool) → Set (Set (ℤ × ℤ))` such that every `F f` is a packing by bars of three cells with covered set X.
2. Hence the set `{P | IsPacking 3 P ∧ covered P = X}` is not countable (`¬ Set.Countable`). This is the word "uncountably many" of the report.
3. Every packing by bars of three cells with covered set X is maximal and has density 24/41. This is the sentence "All of them are maximal and have density 24/41". It holds because both properties depend only on the covered set.

## The lower bound 27/47 (`LowerBound2747.lean`)

| Theorem | Statement |
|---|---|
| `Bars020.bound_27_47` | for every packing `P` by bars of three cells that is maximal, and every square of N × N cells: `972 N² − 8192 N ≤ 1692 · count` |
| `Bars020.lowerDensity_ge` | `27 / 47 ≤ lowerDensity P r c` for every maximal packing and every corner `(r, c)` |
| `Bars020.density_ge` | if the packing has density `d` (`HasDensity`), then `27 / 47 ≤ d` |

The packing need not be periodic. Note that 972/1692 = 27/47.

**The proof follows Section 7.**

- `lab P z` is the label of Section 3.1 (0 for an empty cell, 1, 2, 3 for `<`, `=`, `>`, and 4, 5, 6 for `^`, `|`, `v`). It is well defined because the bars of a packing are disjoint.
- `row_ok` and `col_ok` show that every 3 × 3 window of a maximal packing is legal in the sense of Section 3.1. For the condition that no three consecutive cells are empty, maximality is used.
- `phi` is the table φ of Section 7. It is stored as a binary search tree of 272 entries: the 72 patterns of `data/certificate_27_47.txt`, extended by LR (same value) and UD (sign changes), with value 0 for all other patterns. The proof does not depend on where the table comes from: any table gives a valid argument once the finite check passes.
- `J` is the function J(v) of Section 7. `check_sound` is the finite check: J(v) ≥ 0 for every legal 3 × 3 window. It is checked with `decide +kernel` over the 110 legal rows (`rows`, complete by `rows_complete`), the pairs of rows that agree on vertical bars, and the third rows, in 11 chunks. These are the 10,101 legal windows of the paper.
- `bound_27_47` sums J over the N × N positions of a square. The terms with φ telescope (`S_down1`, `S_right1`, errors at most 2N·178 each). The number of covered cells in the 3 × 3 windows adds up to 9 times the number of covered cells in the square, up to 36N (`S_shift`). This gives 0 ≤ 1692 X − 972 N² + 8192 N. The constant 8192 = 188 · 36 + 8 · 178 is not optimized.

## The proofs of Theorem 1 and Theorem 4 (b)

**Packings given by residues.** Both packings of Theorem 1 have the same form. The cell (r, c) has the residue (c + s r) mod n. Horizontal bars start at the cells whose residue lies in a set A, and vertical bars at those whose residue lies in a set B (`resP m n s A B`). The structure `Cond` collects finite conditions:

- the covered residues (`cov`) are all different;
- among m consecutive residues in a row (steps 1) one is covered;
- among m consecutive residues in a column (steps s) one is covered.

These are the checks 1, 3 and 4 of Section 2. `res_main` proves that under these conditions `resP` is a periodic maximal packing with density |cov| / n:

- disjointness follows from the first condition, maximality from the other two;
- periodicity uses the translations by n rows and by n columns;
- the density is counted residue class by residue class.

The conditions themselves are checked with `decide +kernel`:

- `cond3`: m = 3, n = 82, s = 59, with A and B the tables of Section 2;
- `cond4`: m = 4, n = 17, s = 4, A = {0}, B = {4}, as in Section 5.

`card3` and `card4` give |cov| = 48 and 8.

**Theorem 4 (b).** The report chooses one of the two ways in each 4 × 4 square whose upper left cell has residue 8. The file uses only the squares with upper left cell (0, 8 + 82k), k ∈ ℕ. These squares lie in rows 0 to 3, and their columns are far apart. For a sequence f, the packing `F f` replaces, in each square k with `f k = true`, the four bars of the second way (`oldB`: these are bars of `P3`, starting at the residues 8, 9, 70 and 21) by the four bars of the first way (`newB`). `same_cells` shows that both ways cover the same twelve cells. So `F f` is a packing with covered set X (`F_packing`, `F_covered`). The bar `hbar 3 0 (8 + 82k)` lies in `F f` exactly if `f k = true`, so `F` is injective (`F_inj`). That `ℕ → Bool` is not countable is proved by the diagonal argument (`not_countable_bool`).

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

Each file is a single module that imports some modules of Mathlib. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean MaximalBarPackings.lean
lean LowerBound2747.lean
```

Each should print no errors and no warnings, only the output of `#print axioms`. On an Apple M4 Max the first took about 6 seconds and 3.3 GB of memory, the second about 31 seconds and 4.0 GB. Most of the time of the second goes into the finite check. The option `Elab.async false` at the start of `LowerBound2747.lean` keeps the memory at this level.

`SHA256SUMS` lists the checksums of the files in this folder.
