# Lean proofs of Proposition 6 and of δ₃(2) = 2/3

`CubicLatticeBarPackings.lean` is a Lean 4 proof of Proposition 6 of the report (`../paper.md`): for m = 3, 4, 5, 6 there are periodic maximal packings of ℤ³ by bars of m cells with the densities 21/40, 4/9, 25/67 and 10/31. The file has no `sorry` and no `native_decide`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

The file also proves the statement of Section 5 on dominoes (m = 2) for d = 3: δ₃(2) = 2/3. It gives the periodic maximal packing of Section 5 with density 2/3, and proves that every maximal packing of ℤ³ by dominoes has lower density at least 2/3 along cubes with any fixed corner. The report states δ_d(2) = 2/3 for all d ≥ 2; only d = 3 is formalized.

Nothing else of the report is formalized: not Propositions 1 and 2, not Theorem 3, and not the computations of Sections 6 to 8. So the file proves the upper bounds δ₃(3) ≤ 21/40, δ₃(4) ≤ 4/9, δ₃(5) ≤ 25/67 and δ₃(6) ≤ 10/31 in the form "a packing with this density exists", and δ₃(2) = 2/3 in the form of `delta3_two` below; it does not define δ₃(m) itself.

## Definitions

The definitions follow those of the Lean files of AMR-2026-037 (`../../goddard-bar-packings/lean/Bars037/Defs.lean`) for the square grid, with squares replaced by cubes and two directions by three.

| Report (Section 1) | Lean |
|---|---|
| cell of ℤ³ | `Cell := ℤ × ℤ × ℤ` |
| bar of m cells in direction i with first cell x | `bar m i x`: the cells `x + t • e i` with `t < m`, where `e 0`, `e 1`, `e 2` are the unit vectors |
| bar, packing, maximal | `IsBar`, `IsPacking`, `IsMaximal` (each bar that is not in the packing meets one of its bars) |
| periodic | `IsPeriodic`: invariant under three translations with nonzero determinant |
| density | `HasDensity P d`: for every fixed corner, the proportion of covered cells in the cubes of N × N × N cells tends to d |
| lower density | `lowerDensity P x`: the lower limit of the proportion of covered cells in the cubes of N × N × N cells with the corner x |

How the Lean definitions match Section 1 of the report:

- *Bar.* The report says "a set of m ≥ 2 consecutive cells of ℤ^d in one of the d axis directions". `bar m i x` is exactly this set for d = 3, with first cell x and direction i. The theorems use m = 2, …, 6. For m = 2 the bars are the dominoes.
- *Packing.* The report says "a set of pairwise disjoint bars", and `IsPacking` says the same.
- *Maximal.* The report says "no bar can be added, that is, no m consecutive cells in an axis direction are all empty". `IsMaximal` is the first form: every bar that is not in the packing meets a bar of it. The proof establishes the second form (`res_meets`: every bar contains a covered cell) and derives the first from it (`maximal_of_meets`).
- *Density.* The report defines δ_d(m) with the lower density along cubes whose side tends to infinity. Proposition 6 gives periodic packings whose proportion converges. `HasDensity P d` states this convergence for cubes with any fixed corner, so the lower density along these cubes is d as well. For the lower bound on dominoes, `lowerDensity P x` is this lower density for the cubes with the corner x, and the bound holds for every x. δ₃(m) itself is not defined in the file.
- *Periodic.* The report uses periodic packings, that is, packings invariant under a lattice of translations of full rank. `IsPeriodic` asks for three translations with nonzero determinant. The packings here are invariant under the translations by n in each axis direction.

## What is proved

| Theorem | Statement |
|---|---|
| `Bars044.prop6_three` | `∃ P, IsPacking 3 P ∧ IsMaximal 3 P ∧ IsPeriodic P ∧ HasDensity P (21 / 40)` |
| `Bars044.prop6_four` | the same with m = 4 and density `4 / 9` |
| `Bars044.prop6_five` | the same with m = 5 and density `25 / 67` |
| `Bars044.prop6_six` | the same with m = 6 and density `10 / 31` |
| `Bars044.domino_upper` | `∃ P, IsPacking 2 P ∧ IsMaximal 2 P ∧ IsPeriodic P ∧ HasDensity P (2 / 3)` |
| `Bars044.domino_lower` | for every maximal packing P by dominoes, every corner x and every N: `2 * N ^ 3 - 8 * N ^ 2 ≤ 3 * count P x N` |
| `Bars044.lowerDensity_ge` | for every maximal packing P by dominoes and every corner x: `2 / 3 ≤ lowerDensity P x` |
| `Bars044.density_ge` | for every maximal packing P by dominoes with `HasDensity P d`: `2 / 3 ≤ d` |
| `Bars044.delta3_two` | `domino_upper` and `lowerDensity_ge` together: δ₃(2) = 2/3 |

The packings are those of the table of Proposition 6: for a residue s listed under direction i, a bar in direction i starts at every cell x with a · x ≡ s (mod n). The data are entered as `S3`, …, `S6` together with n and a. The packing of `domino_upper` is the one of Section 5: n = 3, a = (1, 1, 1), and dominoes in direction 1 start at the cells with x₁ + x₂ + x₃ ≡ 1 (mod 3), so the cells with x₁ + x₂ + x₃ ≡ 0 are empty. Its data are `S2`.

## The proofs

**Packings given by residues.** `resP m n a S` is the packing in which bars in direction i start at the cells whose residue a · x mod n lies in `S i`. The structure `Cond` collects the finite conditions of Section 5:

- the covered residues (`cov`) are all different;
- for every residue x and every direction i, one of x, x + aᵢ, …, x + (m−1)aᵢ is covered.

`res_main` proves once that under these conditions `resP` is a periodic maximal packing with density |cov| / n. Disjointness follows from the first condition, and maximality from the second. Periodicity uses the translations by n in each axis direction.

**The density.** `cube_mean` shows the following for a function F on ℤ³ with values in {0, 1} that is periodic with period n in each coordinate: n³ times its sum over a cube of side N differs from N³ times its sum over a period box by at most 3n⁴N². The proof applies the one-dimensional lemma `mean` of `Bars037/Density.lean` three times.

`box_sum` shows that every residue occurs n² times in the period box. It uses a vector u with a · u ≡ 1 (mod n), the field `unit` of `Cond`. Moving the box by multiples of u does not change the sum, and averaging over these moves gives n² |cov|. This argument is needed because for m = 3 no coordinate of a is prime to n, so the residues along a line in an axis direction do not run through all residues. The report takes the density |cov| / n for granted.

The conditions are checked with `decide +kernel`. They are `cond3`, …, `cond6`, with u = (4, 0, 7), (0, 0, 23), (0, 0, 28) and (1, 0, 0). `card3`, …, `card6` give |cov| = 21, 20, 25 and 30. For the dominoes, `cond2` uses u = (1, 0, 0) and `card2` gives |cov| = 2.

**The lower bound on dominoes.** The report counts the pairs (empty cell, covered neighbour) in two ways: every empty cell has 2d covered neighbours, and every domino has at most 2d empty neighbours. The Lean proof uses the same two facts for d = 3, in the form of a discharging that works in a finite cube:

- `adjX`, `adjY`, `adjZ`: two adjacent cells are not both empty (otherwise the domino on them could be added). So every neighbour of an empty cell is covered.
- `at_most`, `at_least`: every covered cell lies in exactly one domino of the packing.
- `domino_six`: a domino has at most six empty neighbours. Each end has at most one, and of each of the four pairs of cells beside the domino at most one is empty, by `adjX`, `adjY`, `adjZ`.

Give every covered cell the charge 3 and every empty cell the charge −6. Every covered cell sends 1 to each empty neighbour, and the first cell of each domino then sends what it has left to the second cell. `discharge` shows that afterwards every cell has a nonnegative charge: an empty cell receives 6, and the two cells of a domino keep 6 minus the number of their empty neighbours, which is nonnegative by `domino_six`. The moved charges are the functions `G0`, `G1`, `G2` (one for each axis direction), bounded by 4. Summed over a cube, the moves cancel except across the boundary (`Q3_tele1`, `Q3_tele2`, `Q3_tele3`), so 9 · count − 6N³ ≥ −24N². This is `domino_lower`. The report gives the counting without the boundary terms; the constant 8 in `domino_lower` is not in the report.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that imports some modules of Mathlib. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean CubicLatticeBarPackings.lean
```

It should print no errors and no warnings, only the output of `#print axioms`. On an Apple M4 Max this took about 8 seconds and 3.9 GB of memory.

`SHA256SUMS` lists the checksums of the files in this folder.
