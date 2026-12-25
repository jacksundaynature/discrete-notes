# Theorem 4 in Lean

This folder checks the lower bounds of Theorem 4 of AMR-2026-050 ([`../../paper.md`](../../paper.md), Section 6) for the pairs `(4,5)` and `(3,4)` in Lean 4 with Mathlib. It uses the certificates [`../../data/certificate_4_5.txt`](../../data/certificate_4_5.txt) and [`../../data/certificate_3_4.txt`](../../data/certificate_3_4.txt) of the paper.

**Review status.** A confirmation review, [ANS-655](../../../../reviews/ANS-655-codex-lean050-thm4.md), compared the definitions and the statements with the paper and checked that all states are checked, that the columns of a maximal packing are legal and that the labels of empty runs are right; it found these correct. It did not build Lean; it ran `check_tables.py` and `check_tables34.py` and counted the states and steps with its own program. It found one wrong number, the size of the largest blocks of kind 1 for `(3,4)`, which is corrected below (3,025, not 3,000). Nothing else was changed after the review. The formalizing agent built all files with the commands below. No human has checked anything here. Novelty is not claimed.

## What is proved

```lean
theorem Bars050.bound45 (P : Packing 4 5) (hP : P.IsMaximal) (r0 c0 : ℤ) (N : ℕ) :
    9000 * (N : ℤ) * N - N * 785016 ≤ 21000 * (#((square r0 c0 N).filter P.covered) : ℤ)

theorem Bars050.theorem4_45 (P : Packing 4 5) (hP : P.IsMaximal) (r0 c0 : ℤ) (N : ℕ) :
    (3 / 7 : ℝ) * N ^ 2 - 32709 / 875 * N ≤ #((square r0 c0 N).filter P.covered)

theorem Bars050.bound34 (P : Packing 3 4) (hP : P.IsMaximal) (r0 c0 : ℤ) (N : ℕ) :
    3360000 * (N : ℤ) * N - N * 137294400 ≤ 6240000 * (#((square r0 c0 N).filter P.covered) : ℤ)

theorem Bars050.theorem4_34 (P : Packing 3 4) (hP : P.IsMaximal) (r0 c0 : ℤ) (N : ℕ) :
    (7 / 13 : ℝ) * N ^ 2 - 28603 / 1300 * N ≤ #((square r0 c0 N).filter P.covered)
```

In words: in every maximal packing of the plane by horizontal bars of 4 cells and vertical bars of 5 cells, every square of `N × N` cells has at least `(3/7) N² − (32709/875) N` covered cells; for bars of 3 and 4 cells, at least `(7/13) N² − (28603/1300) N`. These are the bounds `X ≥ (P/Q) N² − C N` of the proof of Theorem 4 with the constants `C = 32709/875 < 38` and `C = 28603/1300 < 23` of the paper. Together with the upper bound of Theorem 1 (`theorem1` in [`../BarPackings.lean`](../BarPackings.lean), the packing S) they give `d(4,5) = 3/7` and `d(3,4) = 7/13`; the bounds are in different files and are not combined into one theorem here. All four theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound`. No `sorry` and no `native_decide` are used.

`Packing`, `IsMaximal`, `covered`, `square` and the transposed packing are copied without change from `../BarPackings.lean` (the first section of `Basic.lean`). The only addition there is `open Classical in` before the lemma `transpose_count`; in `../BarPackings.lean`, `open Classical` is in force at that place.

## Files

| File | Content |
|---|---|
| `Bars050T4/Cert45.lean` | `(4,5)`: the rules and the encoding, the tables `F1`, `F2`, `φ` as search trees, the states allowed by the rules, and the checks by the kernel (`decide +kernel`) |
| `Bars050T4/Basic.lean` | The labels and types of a maximal packing, the rules they satisfy, the states and steps of strips of 3 rows, and the summation |
| `Bars050T4/Theorem45.lean` | `bound45`, `theorem4_45`, and `#print axioms` |
| `Bars050T4/Cert34Data.lean` | `(3,4)`: the tables `F1`, `F2`, `φ`, `S` as search trees, the states allowed by the rules, the check of a step with the terms of `S`, and the checks of the tables and of the rules |
| `Bars050T4/Cert34A.lean` | `(3,4)`: the states allowed by the rules are exactly the listed states, checked in 4 blocks of columns for each kind |
| `Bars050T4/Cert34K0.lean` … `Cert34K4.lean` | `(3,4)`: the checks of all steps, in blocks of at most 3,025 (kind 1) and 1,000 (kind 2) steps |
| `Bars050T4/Cert34.lean` | `(3,4)`: collects the blocks (Proposition 9) |
| `Bars050T4/Theorem34.lean` | Strips of 4 rows, `bound34`, `theorem4_34`, and `#print axioms` |
| `build.sh` | Compiles all files in order |
| `check_tables.py`, `check_tables34.py` | Compare the tables of `Cert45.lean` and `Cert34Data.lean` with the certificates (standard library only) |
| `SHA256SUMS` | Checksums of the files in this folder |

The files for `(4,5)` were not changed when `(3,4)` was added. The `(3,4)` files import them and use their rules, labels and sums.

## How the proof goes

The proof follows Section 6. A cell has a type: `0` empty, `1 2 3` the first, an inner and the last cell of a horizontal bar, `4 5 6` the top, an inner and the bottom cell of a vertical bar. For the strips of rows a cell has a label: `10 + i` for the cell number `i` of a horizontal bar, `20 21 22` for the top, an inner and the bottom cell of a vertical bar, and `k` for an empty cell that is the `k`-th empty cell of its run in the row. These are the labels of `programs/check_pair.py`, written as numbers (`a b c d` are `10 11 12 13`, `^ | v` are `20 21 22`).

1. The certificate files. The states of strips of `h` rows (types of the previous column, labels of the present column; `h = 3` for `(4,5)`, `h = 4` for `(3,4)`) are encoded as numbers (`skey`). `alist1`, `alist2` (`alist1_34`, `alist2_34`) show that the states allowed by the rules are exactly the listed states. `SG1_all`, `SG2_all` (`SG1_34_all`, `SG2_34_all`) check `f₁ ≥ 0` and `f₂ ≥ 0` (Proposition 9) for all steps from these states. Further checks: the bounds of the tables, and finite facts on the rules (`rulesOK_*`, `colOK*`).
2. `Basic.lean`. `lab` and `ty` give the label and the type of each cell of a packing. For a maximal packing the labels satisfy the rules (`good_lab`): a label follows the label left of it, and the types of the cells one below the other form a legal column. So at every position the state is a listed state and the next column is one of its steps (`Good.mem_alist`, `Good.mem_next`), and the checks give `f₁ ≥ 0` and `f₂ ≥ 0` there (`Good.step1`, `Good.step2`). `ty_transpose` gives the types of the transposed packing. `sum_bound` adds `f₁` over the square and `f₂` over the reflected square for the transposed packing, as in the proof of Theorem 4.
3. `Theorem34.lean` does the same for strips of 4 rows (`Good4`, `good4_lab`, `sum_bound4`). A step has two patterns one below the other, and `f₁` has the terms of `S` for the lower and the upper 3 rows.
4. `Theorem45.lean` and `Theorem34.lean` put these together.

| | `(4,5)` | `(3,4)` |
|---|---:|---:|
| States of kind 1 / kind 2 | 1,861 / 2,758 | 6,981 / 12,839 |
| Steps of kind 1 / kind 2 | 19,576 / 25,770 | 111,010 / 163,505 |
| Legal columns of kind 1 / kind 2 | 113 / 112 | 451 / 442 |
| Bounds of `F1` | −51,511 … 72,730 | −7,377,570 … 7,350,612 |
| Bounds of `F2` | −63,655 … 83,200 | −6,124,524 … 4,519,662 |
| `max |φ|` (patterns with reflections) | 117,980 (16,283) | 6,233,964 (12,316) |
| `max |S|` (entries) | — | 9,197,232 (12,318) |

## Differences from the paper

- **The states that are checked.** `check_pair.py` requires the table only for the states that can be continued to the left without end, and the paper says that every state of a real packing is of this kind. For both pairs no state is removed by this condition. Here the kernel checks every state allowed by the rules, and the labels of a packing are shown to satisfy the rules. So no argument about states continued to the left is needed.
- **Legal columns.** The paper describes the columns in words; `check_pair.py` lists them with `column_ok`. Here this list is a table (`G1`, `G2`, `G1_34`, `G2_34`). That every column of a maximal packing is in it is shown with finer labels (the number of a cell in its vertical bar) and the finite checks `colOK1`, `colOK2` (`colOK1_34`, `colOK2_34`). For columns of 4 cells the checks also use that no vertical bar can be added: a column has no run of `b` empty cells (`b = 4` for kind 1 and `b = 3` for kind 2 of `(3,4)`).
- **Empty runs.** The label of an empty cell is defined by the nearest covered cell to its left; maximality bounds it by `a − 1`.
- **The error terms** are those of the paper: `h(h−1)N` for the covered cells, `(max F_i − min F_i) N` for the ends of the strips, `4(j+1)N max|φ|` for the `j`-th patterns of the two directions, and `2N max|S|`. The constants are exactly `32709/875` and `28603/1300`. In integers: `21000 X ≥ 9000 N² − 785016 N` and `6240000 X ≥ 3360000 N² − 137294400 N`.
- **The table `φ`** in the certificate files contains the images of the patterns of the certificate under the two reflections, as `check_pair.py` does when it reads the file.

## Checking the tables

```
python3 check_tables.py          # default paths: ../../data/certificate_4_5.txt and Bars050T4/Cert45.lean
python3 check_tables34.py        # default paths: ../../data/certificate_3_4.txt and Bars050T4/Cert34Data.lean
```

They decode the search trees of the Lean files and compare them with the certificates (`F1`, `F2`, `φ` with its reflections, and `S` for `(3,4)`), with the legal columns of `column_ok`, with the bounds, and with the constants `D`, `P`, `Q`, `h` used in the files. Both printed `equal`. With one value of `F1` changed in a copy of the Lean file, each printed `DIFFERENT: F1` and returned exit status 1. The tables matter only for the claim that this is the certificate of the paper: the theorems themselves do not depend on the values of the tables, since the kernel checks every step.

## Build

- Lean `v4.33.1` and Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474`, as in `../README.md`.

```
sh build.sh /path/to/a/lake/project/with/Mathlib OUT      # one process at a time
```

On an Apple M4 Max (time, memory):

| File | Time | Peak memory |
|---|---:|---:|
| `Cert45` | 114 s | 3.95 GB |
| `Basic` | 16 s | 5.97 GB |
| `Theorem45` | 12 s | 5.87 GB |
| `Cert34Data` | 47 s | 4.52 GB |
| `Cert34A` | 29 s | 3.11 GB |
| `Cert34K0` | 194 s | 4.59 GB |
| `Cert34K1` | 159 s | 4.07 GB |
| `Cert34K2` | 313 s | 4.56 GB |
| `Cert34K3` | 336 s | 4.29 GB |
| `Cert34K4` | 239 s | 5.86 GB |
| `Cert34` | 1 s | 1.37 GB |
| `Theorem34` | 17 s | 5.94 GB |
| total | 1,477 s (about 25 min) | |

There are no errors. `Basic` prints two warnings, for deprecated names in the copied lemma `transpose_count`; `Theorem45` and `Theorem34` print only the axioms of their two theorems. Most of the memory of `Basic`, `Theorem45` and `Theorem34` is for loading Mathlib.

## Work log

- `(4,5)`. A first trial wrote the comparisons in the search trees as `if x < k`; one block stopped at 8 GB after 33 s. With `Nat.blt` and the states grouped by the present column, blocks of 2,000 to 3,000 steps need up to about 3 GB above the memory for loading. A block of 10,000 steps stopped at 8 GB, so the blocks were made smaller. The corollary in real numbers first used `exact_mod_cast`, and its file stopped at 8 GB. It now goes through `Int.cast_le`.
- `(3,4)`. The first version of `Cert34Data` also contained the check of the states allowed by the rules as one declaration for each kind; it needed 7.5 GB. That check was split into blocks of columns and moved to `Cert34A`.
