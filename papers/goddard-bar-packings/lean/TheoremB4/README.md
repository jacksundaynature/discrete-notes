# Lean proof of Theorem B for m = 4: lower density at least 8/17

`TheoremB4.lean` is a Lean 4 proof of Theorem B of the report (`../../paper.md`) for m = 4: in every maximal packing of the square grid by bars of four cells, every square of N × N cells contains at least (8/17)N² − 235N covered cells. Hence every such packing has lower density at least 8/17, which is Theorem A (b) for m = 4. The file contains Proposition 8 for m = 4, the exhaustive check of the certificate `../../data/certificate_8_17.txt`, as a computation in the Lean kernel.

The file has no `sorry` and no `native_decide`. All finite checks use `decide +kernel`, which leaves the computation to the kernel; no compiled code is trusted. The main theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

Not formalized: Theorem B for m = 5 and the certificate `certificate_5_13.txt`, the proof of Section 5 for m ≥ 5, and everything else in Sections 4 to 8. Theorem A (a), the packing with density 2m/(m² + 1), is in the Lean files of the report (`../Bars037/Example.lean`, `theoremA_a`). For m = 4 its density is 8/17, so that theorem and `lowerDensity_ge` below together give the minimum density 8/17 for m = 4. The two are in different files and are not combined into one Lean statement.

## Building

Lean v4.33.1 with Mathlib v4.33.1. The file is a single file without a Lake project of its own. In a Lake project in which Mathlib v4.33.1 is built:

```
lake env lean TheoremB4.lean
```

One build took 363 s and at most 5.7 GB of memory on one core. The kernel checks are split into blocks: 16 blocks for the table `tF` and 37 blocks of at most 4,500 windows each. The expected output is the list of axioms below and nothing else.

```
'Bars037m4.check_sound' depends on axioms: [propext, Classical.choice, Quot.sound]
'Bars037m4.windows_count' depends on axioms: [propext]
'Bars037m4.sw_eq' depends on axioms: [propext, Quot.sound]
'Bars037m4.AA_tr' depends on axioms: [propext, Quot.sound]
'Bars037m4.bound_8_17' depends on axioms: [propext, Classical.choice, Quot.sound]
'Bars037m4.theoremB_four' depends on axioms: [propext, Classical.choice, Quot.sound]
'Bars037m4.lowerDensity_ge' depends on axioms: [propext, Classical.choice, Quot.sound]
'Bars037m4.density_ge' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Definitions

The definitions of bars, packings, maximality, covered cells, squares, `count`, `HasDensity`, `ratio` and `lowerDensity` are copied without change from `../Bars037/Defs.lean` and `../Bars037/LowerDensity.lean`. A cell is a pair (row, column) of integers, and rows are counted downwards.

| Report | Lean |
|---|---|
| bar, packing, maximal | `IsBar`, `IsPacking`, `IsMaximal` (each bar that is not in the packing meets one of its bars) |
| covered cells in the square of N × N cells with the upper left cell (r, c) | `count P r c N` |
| density | `HasDensity P d`: for every fixed corner, the proportion of covered cells in the squares of N × N cells tends to d |
| lower density | `lowerDensity P r c`: the lower limit of this proportion for the squares with the corner (r, c) |

## What is proved

| Theorem | Statement |
|---|---|
| `Bars037m4.check_sound` | Proposition 8 for m = 4: `0 ≤ sw r s t` for every legal window of 3 × 4 cells with the rows r, s, t |
| `Bars037m4.sw_eq` | `sw` is s(w) of Section 7 of the report, in the form of the sum over K = {id, LR, UD, LR UD} (`sPaper`) |
| `Bars037m4.windows_count` | the enumeration used by the check runs through 154,039 windows (the length of the enumeration, not a theorem about the cardinality of the set of legal windows) |
| `Bars037m4.AA_tr` | equation (3): A(TR u) = −A(u) |
| `Bars037m4.bound_8_17` | for every maximal packing P by bars of four cells, every corner (r0, c0) and every N: `38400 * N ^ 2 - 19167760 * N ≤ 81600 * count P r0 c0 N` |
| `Bars037m4.theoremB_four` | Theorem B for m = 4: `(8 / 17) * N ^ 2 - 235 * N ≤ count P r0 c0 N` |
| `Bars037m4.lowerDensity_ge` | for every maximal packing P by bars of four cells and every corner (r, c): `8 / 17 ≤ lowerDensity P r c` |
| `Bars037m4.density_ge` | the same for packings with `HasDensity P d`: `8 / 17 ≤ d` |

The packing need not be periodic, and need not have a density.

## How the proof follows the report

**Labels.** `lab P r c` is the label of the cell (r, c) as in Section 7: 0 for an empty cell, 1 to 4 for the cells `a` to `d` of a horizontal bar from left to right, and 5 to 8 for the cells `A` to `D` of a vertical bar from top to bottom. `good_lab` proves that the labels of a maximal packing obey the rules of Section 7: two adjacent cells agree on whether a bar continues from one to the other (`hstep`, `vstep`), and no four consecutive cells in a row or in a column are empty. The structure `Good L` collects these rules for any labelling L of the grid.

**The certificate.** The tables H and W of the certificate are written as the search trees `tH` and `tT` (W is called `T` in the certificate file). A pattern of 3 × 3 labels has the key `key9`, its labels row by row as a number in base 9. Patterns that are not listed have the value 0, as in the report. The program `check_tables.py` reads the two trees from the Lean file and checks that they are exactly the lines `H` and `T` of `../../data/certificate_8_17.txt` (SHA-256 `d0a9a47aedf2d465551706c68228eca7292fa61288dc35c88ebbaa71c7cdbc6b`). The table V is empty for m = 4.

**s(w).** `sw r s t` is s(w) for the window w with the rows r, s, t. It is written as `200 * (17 * cov(w) − 96) − fl9(first three columns) − fr9(last three columns)`, where `fl9` and `fr9` collect the terms of H and W of the four images gw. `sw_eq` proves by `ring` that this is the sum over K exactly as in the report, with D = 200, p/q = 8/17 and 3mp = 96.

**Proposition 8.** The kernel checks the 154,039 legal windows of 3 × 4 cells:

- `rows_eq`: the list `rows` of 973 rows is the list of all legal rows of four labels, filtered from the 6,561 rows of labels below 9.
- `succ_ok`: each legal row is listed in the table `succ` under the class of the row above it. The class records which cells of the row above are `A`, `B` or `C`, so that the cell below must continue the bar. `succ_legal` checks conversely that the table lists only legal rows of the right class; the proof does not use this.
- The value of a window needs `fl9` and `fr9` for its two patterns of 3 × 3 cells. They are computed once, for the 14,842 patterns that occur, and stored in the table `tF`. The theorems `fchk0` to `fchk15` and `tF_ok` check every entry against the definitions through `tH` and `tT`.
- `chunk0` to `chunk36` check `s(w) ≥ 0` for all windows, in blocks of at most 4,500 windows; `all_chk` puts them together.
- `check_sound` concludes that `s(w) ≥ 0` for every window whose rows are legal and whose columns obey the rule for vertical bars, with labels below 9.

**Theorem B.** The proof is that of the report.

- `sL_eq` splits s of the window at (r, c) into the covered cells, A of the pattern at (r, c), and two differences of bounded functions at the horizontally adjacent positions (r, c) and (r, c + 1): `hhP`, the terms with H, and `a2P`, the terms with W of the two elements of K that contain LR.
- `Good.core` sums s ≥ 0 over the windows with upper left cell in the square of N × N cells. The terms with H are at most 2N · 4M_H by inequality (1) (`S_right1`), and the shift of the terms with W at most 2N · 4M_W. The covered cells of the windows give at most 12X + 60N, where 60N is 3m(m+1)N of the report. The bounds M_H = 516,292 and M_W = 656,193 are checked by the kernel (`tH_bound`, `tT_bound`).
- The transposed packing P′ of the report is the transposed labelling `tp L`, with labels exchanged by TR. `Good.tp` proves that it obeys the rules again. By `AA_tr` its sum of A over the reflected square is the negative of the sum for P (`AP_tp`, `S_swap`), and its number of covered cells is the same (`gP_tp`).
- Adding the two sums gives 38400N² ≤ 81600X + 19167760N (`bound_8_17`). Here 81600 = 6Dqm and 19167760 = 6Dqm(m+1) + 16(M_H + M_W), as in the report. Since 19167760/81600 < 235, this gives the bound (8/17)N² − 235N of Theorem B (`theoremB_four`).

## Differences from the report

- The check uses the precomputed table `tF` of the values for the patterns of 3 × 3 cells instead of looking up H and W for each window; the table itself is checked against H and W by the kernel.
- The report counts the legal windows with its program. Here `windows_count` counts the windows of the enumeration that the check runs through. That every legal window is among them is part of `check_sound`. That the enumeration has no other windows follows from `succ_legal` and `rows_eq`. The equality of 154,039 with the number of legal windows is not stated as one Lean theorem.
- The proof of Theorem B is not stated for packings directly but for labellings. `Good L` says that a labelling `L` of the grid obeys the local rules of Section 7, and the sum argument (`Good.core`) is proved for every such `L`. A maximal packing enters only through its labels (`good_lab`).
- The transposed packing P′ is not constructed as a packing. The proof uses only its labels, the transposed labelling `tp L`, and `Good.tp` shows that it obeys the rules again.

## Work log

A first version looked up H and W for each window directly, 16 lookups per window. In a test it needed about 9 ms and 2.3 MB per window in the kernel; a block of 1,584 windows took 7.0 GB, and a block of 3,580 windows was stopped at the memory limit of 8 GB. The present version, with the precomputed table `tF`, needs about 1.3 ms and 0.34 MB per window. Its largest block peaks at 5.7 GB, and the memory does not add up from block to block. If a build exceeded 7 GB, the blocks would have to be split further or into several files.

## Review status

Not yet reviewed. The formalizing agent built the file twice with the result above (363 s and 369 s, at most 5.7 GB each). No human has checked anything here.
