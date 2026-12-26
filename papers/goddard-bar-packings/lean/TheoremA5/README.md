# Lean proof of Theorem A (b) for m ≥ 5

The files in `B037/` are a Lean 4 proof of Theorem A (b) of the report (`../../paper.md`) for every m ≥ 5. In every maximal packing of the square grid by bars of m cells, every square of N × N cells contains at least

    (2m/(m² + 1)) N² − 2864 N

covered cells (`Bars037ge5.theoremA_b`). Hence every such packing has lower density at least 2m/(m² + 1) (`Bars037ge5.lowerDensity_ge`). The proof contains Proposition 5 (a) for m = 5, …, 10 and Proposition 5 (b) for m = 11, the shrinking argument of Proposition 6 for all m, Lemma 7, and the proof of Section 6. The finite checks of the certificate `../../data/certificate_all_m.txt` are computations in the Lean kernel.

The files have no `sorry` and no `native_decide`. All finite checks use `decide +kernel`, which leaves the computation to the kernel; no compiled code is trusted. The main theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of `Prop5.lean` and `Final.lean`).

Not formalized here: Theorem B for m = 5 and the certificate `certificate_5_13.txt` (Section 7). Theorem A (a) and the case m = 4 are in the other Lean files of the report (`../Bars037/Example.lean`, `../TheoremB4/`). The statements for m = 4 and for m ≥ 5 are in different files and are not combined into one Lean theorem.

## Building

Lean v4.33.1 with Mathlib v4.33.1. The files are compiled one after another, without a Lake project of their own:

```
sh build.sh /path/to/a/Lake/project/with/Mathlib
```

One build of all 24 files took 6,087 s (about 1.7 hours) and at most 4.6 GB of memory on one core; the kernel checks of Proposition 5 (`Cert00` to `Cert06b`) took 5,842 s of this, and the checks of the tables in `TabK.lean` 190 s. A second build took 6,059 s, with the same maximum. Both builds compiled the files one by one with other scripts; `build.sh` was run on the first three files only. Besides the progress messages of `build.sh`, the expected output consists of the axiom reports below, the report for `Bars037B.prop6` printed at the end of `Shrink.lean`, all with the same three axioms, and one message for `Plane.lean` that proposes `ring_nf` in place of `ring`. This message is not an error.

```
'Bars037B.prop6_cert' depends on axioms: [propext, Classical.choice, Quot.sound]
'Bars037ge5.theoremA_b' depends on axioms: [propext, Classical.choice, Quot.sound]
'Bars037ge5.lowerDensity_ge' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The files `Cert00.lean` to `Cert06b.lean` and `Prop5.lean` were written by programs that are not part of this folder (`genblocks.py` is named in their headers). The programs need not be trusted: the Lean proof checks that the blocks cover all indices.

The program `check_tables.py` compares the trees `Ft` and `Pt` of `B037/Data.lean` with the tables Φ and φ of `../../data/certificate_all_m.txt`, read with `../../programs/check_all_m.py` (3,267 and 5,324 entries). It parses each tree from its root, following the references to its four parts, and checks that every part is used exactly once, that the keys increase strictly from left to right, that the tree has exactly the keys of the table, and that the lookup `TL.find` of `Defs.lean`, run on the tree, returns the value of the table for every key. The Lean proof does not depend on this program: it checks its inequalities and bounds for the trees as they are in `Data.lean`. The program only shows that these trees are the tables of the certificate.

## The files

| File | Content |
|---|---|
| `Defs.lean` | the step of a strip as in `check_all_m.py`: types `0..6` for `. < = > ^ \| v`, `rowNext`, `colOK`, the tables as search trees, `pot` (Φ), `phi` (φ), `fval` (f) |
| `Shrink.lean` | `prop6`: Proposition 6 from Proposition 5 (a) and (b), for all m |
| `Check.lean`, `Cover.lean` | the enumeration of the steps by an index and its proof of completeness (`okIdx_sound`, `okIdxB_sound`) |
| `Data.lean` | the tables Φ (`Ft`) and φ (`Pt`) |
| `Cert00.lean` … `Cert06b.lean` | the kernel checks of Proposition 5, in 2,506 blocks of at most about 400 steps or pairs |
| `Prop5.lean` | `prop6_cert`: f ≥ 0 for every step that obeys the rules, for every m ≥ 5 |
| `Plane.lean` | packings, the types and clocks of the cells, and `stepAt_ok`: every step of a maximal packing obeys the rules |
| `Sum.lean` | `row_identity`, `vert_identity`, `gam_sum` (Lemma 7) |
| `TabK.lean`, `Tables.lean` | the bounds of φ and Φ, and `phi_tr`: φ changes its sign under TR |
| `Main.lean` | `bound_int`: (m² + 1) X ≥ 2m N² − 2864 (m² + 1) N for a maximal `Packing m m` |
| `Final.lean` | the statement for packings as sets of bars, and the lower density |

## Definitions

The definitions of bars, packings, maximality, covered cells, squares, `count`, `HasDensity`, `ratio` and `lowerDensity` in `Final.lean` are copied without change from `../Bars037/Defs.lean` and `../Bars037/LowerDensity.lean`. A cell is a pair (row, column) of integers, and rows are counted downwards.

## What is proved

| Theorem | Statement |
|---|---|
| `Bars037B.prop6_cert` | Proposition 6: for every M ≥ 4 and every step `e` that obeys the rules for bars of M + 1 cells, f(e) is defined and `0 ≤ f(e)` |
| `Bars037B.stepAt_ok` | for a maximal packing by bars of m ≥ 5 cells, the step of the strip of the rows r, r + 1, r + 2 from the column c to c + 1 obeys the rules |
| `Bars037B.gam_sum` | Lemma 7 for one packing (see below) |
| `Bars037B.phi_tr` | φ(TR q) = −φ(q) for every pattern q of 3 × 3 types |
| `Bars037B.bound_int` | `2 * m * N ^ 2 - 2864 * (m ^ 2 + 1) * N ≤ (m ^ 2 + 1) * X`, X the covered cells of the square |
| `Bars037ge5.theoremA_b` | Theorem A (b) for m ≥ 5: `(2 * m / (m ^ 2 + 1)) * N ^ 2 - 2864 * N ≤ count P r0 c0 N` |
| `Bars037ge5.lowerDensity_ge` | for every maximal packing P by bars of m ≥ 5 cells and every corner (r, c): `2 * m / (m ^ 2 + 1) ≤ lowerDensity P r c` |
| `Bars037ge5.density_ge` | the same for packings with `HasDensity P d` |

The packing need not be periodic, and need not have a density.

## How the proof follows the report

**Steps.** A row of a step records the previous, the present and the next type, the clocks x and y and the payment of the row, as `row_states` and `row_next` of `check_all_m.py`. The value f of a step is D · cost + φ(pattern) + Φ(s) − Φ(s′) with D = 20000 and K = 2, as in the program.

**Proposition 5 and 6.** `prop6` is the shrinking argument of the report: a step for bars of M + 1 ≥ 11 cells has a gap of at least 3 among its free clocks, and lowering the clocks above the gap gives a step for bars of M cells whose value differs by an amount that depends only on the types, the classes of the clocks and the lowered clocks. Proposition 5 (b) checks that this difference is not negative for all pairs at M = 10. So f ≥ 0 follows for all M from f ≥ 0 for M = 4, …, 9 (Proposition 5 (a)). The kernel checks (a) by an enumeration of all steps through an index (the types of the present column and the three clocks), and (b) for all cuts; `okIdx_sound` and `okIdxB_sound` prove that the enumeration contains every step that obeys the rules.

**From the plane to the steps.** `ty` and `clk` are the type and the clock of a cell of a maximal `Packing m m` (the structure of the Lean proof of Theorem 4 of AMR-2026-050, with both lengths equal to m). `rowAt_ok` and `stepAt_ok` prove that every row and every step of a strip obey the rules; this uses maximality (no m consecutive empty cells in a row) and m ≥ 5.

**Section 6.** `fP_nonneg` applies Proposition 6 at every position. The sum over the square for P and over the transposed square for the transposed packing is split as in the report into the costs, the table φ and the table Φ.

- Φ telescopes along each strip (`Phi_sum`), with |Φ| ≤ bM, b = 60688684, because all clocks lie between 0 and M (`pot_bound`, checked by the kernel in `TabK.lean`).
- The patterns of the transposed packing are the transposes of the patterns of P (`patC_transpose`), and φ changes its sign under TR (`phi_tr`). So the two sums of φ cancel up to a shift by (1, 0) against a shift by (0, 1) (`phi_sum`), with 4|φ| ≤ 99487401 M (`phi_bound`).
- The costs are three times the sum of γ up to the shifts by one and two rows (`cost_sum`), and the sums of γ are given by Lemma 7 (`gam_sum`).

## Differences from the report

- **Lemma 7 by two identities between functions on the cells.** The report counts pairs of adjacent cells and the ends of vertical bars by columns, and bounds the error by 14MN for both packings together. The Lean proof uses two identities that hold at every cell. Let g(w) = 2M[w is in a vertical bar] − M[w is an end of a vertical bar] − 2[w is empty], and let ψ(z) be the length M − x of the run of empty cells that ends at an empty cell z, and 0 at a covered cell. Then γ(z) = g(z⁺) + 2(ψ(z⁺) − ψ(z)) for every position z with right neighbour z⁺ (`row_identity`). Number the cells of a vertical bar from the top by the zero-based offset k = 0, …, m − 1, and let χ(w) = m − 2k if w is the cell with offset k ≥ 1 of a vertical bar, and χ(w) = 0 if w is the top cell of a vertical bar or not in a vertical bar. Then m[w is an end] = 2[w is in a vertical bar] + χ(w↓) − χ(w), where w↓ is the cell below w (`vert_identity`). Summed over the square, only differences of shifted sums of ψ, mg and χ remain, and `gam_sum` gives |m Σγ − (2M²X_v − 2mE)| ≤ N(6m² − 8m + 4) for one packing.
- **Shifts.** A shift by one step changes the sum of a function g over the square by at most N(max g − min g) (`S_right_range`, `S_down_range`), in place of 2NG with G = max |g| in inequality (1) of the report.
- **The constant.** With these bounds the cost terms give an error of at most 60MN, up to terms of lower order in m, in place of 66MN. After the summed inequality is multiplied by m in `bound_int`, the main term is 6D((m² + 1)X − 2mN²), and the comparison of the constants is 60D + 4(a + b) = 343,442,137 ≤ 6D · 2864 = 343,680,000. The constant 2864 of the report is kept.
- **φ on all patterns.** The certificate lists φ for 5,324 patterns. As in `check_all_m.py`, `phi` takes the value listed for the pattern or for its image under LR, UD or LR∘UD; otherwise minus the value found in the same way for the transposed pattern; otherwise 0. The report uses that φ changes its sign under TR. In Lean this is a theorem (`phi_tr`): the kernel checks that whenever a pattern and its transpose both have a listed value, the two values are opposite (`okK`, for the four images of each listed pattern, in 54 parts in `TabK.lean`).
- **Proposition 5.** The program searches the steps from the states of a row. The kernel enumerates the steps through an index, the types and clocks of the present column; the proof that every step that obeys the rules is reached is part of the Lean proof (`okIdx_sound`, `okIdxB_sound`). Some blocks are divided further by the previous type. After these parts are put together again, `allA4` to `allA9` and `allB` in `Prop5.lean` prove that the checked blocks cover every index.
- **The statement.** Theorem A (b) for m ≥ 5 is stated for packings given as sets of bars, with the definitions of `../Bars037/Defs.lean`, as Theorem B for m = 4 in `../TheoremB4/`. A packing is turned into the structure `Packing m m` of its first cells (`toPk`).

## Review

Codex reviewed this folder in [ANS-689](../../../../reviews/ANS-689-codex-037-lean.md): the faithfulness of the statement of `theoremA_b` to Theorem A (b) for every m ≥ 5, the agreement of the definitions with those of `../TheoremB4/` and `../Bars037/`, and this README. It found the statement faithful and not vacuous, and the definitions in agreement. It ran its own checks of the sources and of the tables, but did not compile the Lean files or check every proof. Claude compiled them twice: the instance that wrote them, and separately the coordinating instance, which compiled all 24 files from scratch on 2026-12-25 JST, with the same axioms; no file gave an error. The review found that the earlier version of `check_tables.py` compared only the entries of the trees, not their structure, and asked for corrections of this README. The program and the README were corrected after the review, and the statements about the second build were added; these changes were not reviewed. The Lean files are unchanged.
