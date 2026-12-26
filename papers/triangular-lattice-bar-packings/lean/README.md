# Lean proofs of Theorem 1(a), Corollary 4, Proposition 9 and the upper bounds in the table of Theorem 1(c)

`TriangularLatticeBarPackings.lean` is a Lean 4 proof of Theorem 1(a) of the report (`../paper.md`): 3k/(2k² + 1) ≤ t(k) ≤ 2k/(k² + 1) for every k ≥ 2, and t(2) = 2/3. It also proves t(3) ≥ 1/2 (Corollary 4), Proposition 9, and the upper bounds t(3) ≤ 5/9, t(4) ≤ 4/9, t(5) ≤ 25/67 and t(6) ≤ 10/31 of the table of Theorem 1(c), with the packings of Section 7. The file has no `sorry` and no `native_decide`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

**Not formalized:** Theorem 1(b) and the certificates of Sections 4 and 6, and so all lower bounds of the table of Theorem 1(c), which are better than those here; Theorem 1(d) and Section 8; the general Proposition 3 and the numbers d_k; Section 5 with Corollary 7; Proposition 15; the comparison with the cubic lattice in Section 1; and the searches.

**Review status.** Another AI system (OpenAI Codex) compared the definitions and seven theorems (`theorem1_a`, `t_two`, `t_three`, `table_bounds`, `lower_bound`, `lower_bound3`, `periodic_density`) with a draft of version 4 of the paper ([ANS-711](../../../reviews/ANS-711-codex-070-lean.md)). It found them adequate, and asked for one correction in this file, which was made. It read the Lean file but did not run Lean. The file was compiled twice by Claude: by the instance that wrote it, and again by another one. No human has checked anything here. Novelty is not claimed.

## Definitions

The definitions follow those of the Lean files of AMR-2026-044 (`../../cubic-lattice-bar-packings/lean/CubicLatticeBarPackings.lean`), with cubes replaced by squares and the three axis directions of ℤ³ by the three directions of the triangular lattice.

| Report | Lean |
|---|---|
| cell, a point of ℤ² | `Cell := ℤ × ℤ` |
| v₁ = (1, 0), v₂ = (0, 1), v₃ = (1, 1) | `e 0`, `e 1`, `e 2` |
| window: k consecutive cells in one of the three directions | `bar k i x`: the cells `x + t • e i` with `t < k`; `IsBar k B`: B is such a set |
| packing, maximal | `IsPacking` (a set of pairwise disjoint windows); `IsMaximal` (every window that is not in the packing meets one of its bars) |
| periodic | `IsPeriodic`: invariant under two linearly independent translations |
| density of covered cells | `HasDensity P d`: for every fixed corner, the proportion of covered cells in the squares of N × N cells tends to d |
| t(k) | `t k`: the infimum of the real numbers d for which there is a periodic maximal packing P with `HasDensity P d` |

- *Maximal.* The report says that every window meets a bar. A window that is itself a bar meets itself, so the two forms agree for k ≥ 1.
- *Density.* The report does not say how the density of a periodic packing is defined; `HasDensity` makes this precise. `periodic_density` proves that every periodic packing has a density in this sense, so the infimum is over all periodic maximal packings.
- *Infimum.* In Lean the infimum of the empty set of real numbers is 0. This does not matter here: for k ≥ 2 the set is not empty (`prop9`) and is bounded below (`densSet_lower`).
- *Lower density.* `lowerDensity P x` is the lower limit of the proportion of covered cells in the squares with the corner x.

## What is proved

| Report | Lean | Statement |
|---|---|---|
| Theorem 1(a), the bounds | `theorem1_a` | for k ≥ 2: `3 * k / (2 * k ^ 2 + 1) ≤ t k ∧ t k ≤ 2 * k / (k ^ 2 + 1)` |
| Theorem 1(a), the value for k = 2 | `t_two` | `t 2 = 2 / 3` |
| Corollary 4, k = 3, with the upper bound of Section 7 | `t_three` | `1 / 2 ≤ t 3 ∧ t 3 ≤ 5 / 9` |
| table of Theorem 1(c), upper bounds for k = 3, …, 6 | `table_bounds` | `t 3 ≤ 5 / 9 ∧ t 4 ≤ 4 / 9 ∧ t 5 ≤ 25 / 67 ∧ t 6 ≤ 10 / 31` |
| table of Section 7 | `table_two`, …, `table_six` | for k = 2, …, 6: there is a periodic maximal packing with the density of the table |
| Proposition 9 | `prop9` | for k ≥ 2: there is a periodic maximal packing with density `2 * k / (k ^ 2 + 1)` |

The lower bounds are proved for every maximal packing, periodic or not. Theorem 1(a) and Corollary 4 of the report are about periodic packings.

| Lean | Statement |
|---|---|
| `lower_count` | for k ≥ 2, every maximal packing P, every corner x and every N: `3 * k * N ^ 2 - 72 * k ^ 4 * N ≤ (2 * k ^ 2 + 1) * count P x N`, where `count P x N` is the number of covered cells in the square |
| `lower_bound` | for k ≥ 2, every maximal packing P and every corner x: `3 * k / (2 * k ^ 2 + 1) ≤ lowerDensity P x` |
| `lower_count3`, `lower_bound3` | for k = 3: `N ^ 2 - 1000 * N ≤ 2 * count P x N`, and `1 / 2 ≤ lowerDensity P x` |
| `density_ge` | the bound of `lower_bound` for packings with `HasDensity P d` |

The constants 72k⁴ and 1000 are not in the report. They are not optimized.

## Differences from the report

**Lemma 2 and Corollary 4.** The report counts the gaps of a periodic packing per cell (Lemma 2), and shows that every side of a bar has at least two contacts, each of deficiency k − 1. The Lean proof does the same counting in a square of N × N cells, with an error of order N, and without Lemma 2 as a separate statement. The steps are:

- `point`: every empty cell is followed in direction vᵢ, within k − 1 steps, by the end of its gap.
- `bar_four`: every bar has at least four contacts on its two sides. This is the argument of Corollary 4: the k + 1 cells next to a side contain two windows (`row_two`).
- Every covered cell lies in exactly one bar (`cover_eq`), so each contact is counted at most twice.

**The bound t(3) ≥ 1/2.** The gaps of length 1 are counted as well. That each side of a bar has deficiency at least 5 (`side_five`) is a case analysis in the report. In Lean it is a check of all values of the nine cells next to the side, by the kernel (`side_bool`). The numbers d_k are not defined.

**Proposition 9.** The report uses the residue x + (k − 1)y modulo n = k² + 1, with the steps 1, k − 1, k in the three directions. The Lean proof uses the residue x + ky, with the steps 1, k, k + 1; bars in direction v₁ start at the residue 0 and bars in direction v₂ at the residue k. The two packings are the same up to a symmetry of the lattice and a translation: the map (x, y) ↦ (k − 1 − y, x − y) takes the bars of the report to those of the Lean file, because the residue x + ky of the image is k − 1 plus k times the residue of the report. This comparison is by hand and is not in the Lean file. For every k ≥ 2, `gen_line` proves that every window contains a covered cell by a general argument, formalized in Lean; it does not go through a bounded range of k.

**The packings of the table.** The data of Section 7 are `S2`, …, `S6`, with n and a. The finite conditions (`Cond`: the covered residues are different, and every window contains one) are checked with `decide +kernel`. `res_main` proves once that under these conditions the packing is maximal and periodic, with density |covered residues|/n.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that imports some modules of Mathlib. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean TriangularLatticeBarPackings.lean
```

It should print no errors and no warnings, only the output of `#print axioms` for nine theorems. On an Apple M4 Max this took between 9 and 22 seconds in several runs, depending on the load of the machine, and at most 4.2 GB of memory.

`SHA256SUMS` lists the checksums of the files in this folder.
