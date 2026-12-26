# Lean proof: the transpose of a non-trivial quad array is not a quad array

`QuadTranspose.lean` is a Lean 4 file for [the report](../paper.md) (AMR-2026-175). It proves Theorem 1, Corollary 2, Remark 3 and Remark 4 of the report. Corollary 2 is proved for parameter sets, for quad arrays and for unordered quad arrays.

The file has no `sorry` and no `native_decide`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file). No result from the literature is assumed.

**Who wrote it.** Anthropic Claude wrote the file and found the proof (see the report). **Review status.** Another instance of Claude compiled the file again on its own, without warnings and with the same axioms. A second AI system (OpenAI Codex, [ANS-1020](../../../reviews/ANS-1020-codex-lean-fidelity-175.md)) reviewed whether the definitions and the statements are faithful to the report and to [GÖ] and found all of them adequate. It did not run Lean. It asked for one correction in this README, on non-trivial parameters under "Definitions", which was made and not reviewed again. No human has checked anything here. Novelty is not claimed.

[GÖ] A. Gordeev, L.-D. Öhman, *Resolvable triple arrays*, arXiv:2512.08681v2.

## Definitions

The definitions were compared with the TeX source of [GÖ] (version 2): Definitions 2.5, 3.1 and 5.8 and the divisibility conditions after equation (2).

| Report and [GÖ] | Lean |
|---|---|
| (r × c, v) is admissible for triple arrays: v divides rc, r − 1 divides c(e − 1), c − 1 divides r(e − 1), where e = rc/v | `AdmissibleTriple r c v`, for natural numbers; e is `r * c / v` |
| admissible for quad arrays: moreover e(e − 1)/(r − 1) is an integer | `AdmissibleQuad r c v`; the last condition is that r − 1 divides e(e − 1) |
| non-trivial: max(r, c) < v < rc | `Nontrivial r c v` |
| an r × c array on v symbols | `T : Matrix (Fin r) (Fin c) V` for a finite type `V`; v is `Fintype.card V` |
| the symbols in a row, in a column | `rowSet T i`, `colSet T j` |
| triple array: binary, equireplicate, (RC), (RR), (CC) | `IsTripleArray T` |
| quad array: a triple array with (RRC) | `IsQuadArray T` |
| unordered triple array and unordered quad array, given by row-sets and column-sets | `IsUnorderedTripleArray R C`, `IsUnorderedQuadArray R C` |
| the transpose | `T.transpose`; for unordered arrays, `R` and `C` are exchanged |

Subtraction of natural numbers gives 0 instead of a negative number, and 0 divides only 0. For non-trivial parameters with v ∣ rc this plays no role: then r, c and e are at least 2.

## What is proved

| Report | Lean | Statement |
|---|---|---|
| Theorem 1 | `theorem_1` | there are no r, c, e with 1 < e < min(r, c), e ∣ rc, (r − 1) ∣ e(e − 1) and (c − 1) ∣ e(e − 1) |
| Corollary 2, first sentence | `corollary_2` | for non-trivial (r, c, v), the parameters (r, c, v) and (c, r, v) are not both admissible for quad arrays |
| Corollary 2, second sentence | `corollary_2_array` | the transpose of a non-trivial quad array is not a quad array |
| Section 2, unordered arrays | `corollary_2_unordered` | the same for unordered quad arrays |
| Remark 3 | `remark_3` | a triple array with at least one row and one column is a quad array in both orientations if and only if it is trivial |
| Remark 3, unordered arrays | `remark_3_unordered` | a trivial unordered triple array with at least one row and one column is an unordered quad array |
| Remark 4 | `remark_4` | the conditions of Theorem 1 without e ∣ rc can be satisfied: (r, c, e) = (7, 4, 3) |
| Section 1, conditions on the parameters | `IsUnorderedTripleArray.admissible`, `IsUnorderedQuadArray.admissible` | the parameters of an unordered triple array (quad array) with at least one row and one column are admissible for triple arrays (quad arrays) |
| Section 4, Figure 1 of [GÖ] | `figure1_quad` | the (4 × 9, 12)-triple array of Figure 1 is a non-trivial quad array, so Corollary 2 is not empty |

| Step of the proof | Lean |
|---|---|
| Step 1 | in `theorem_1` |
| Steps 2 and 3, and by exchange of r and c also Step 4 | `factor_lt` |
| Double counting | `sum_card_inter`, `card_pairs`, `IsUnorderedTripleArray.params` |
| From arrays to unordered arrays | `card_cells`, `card_cells_transpose`, `IsTripleArray.unordered`, `IsTripleArray.transpose` |

**Not formalized in this file.** The computations of Section 4, except the array of Figure 1.

## Where the proof differs from the report

- *Steps 3 and 4* are one lemma, applied once with (e₁, e₂, r) and once with (e₂, e₁, c).
- *Double counting.* The report fixes a column and counts pairs of rows. The Lean proof fixes a row and a column and counts the pairs (s, x) of another row s and a symbol x in both rows and in the column. This uses that a row and a column have e common symbols, which is also proved.
- *Arrays.* The statements on arrays are proved from those on unordered arrays.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that imports Mathlib. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean QuadTranspose.lean
```

It should print no errors and no warnings, only the output of `#print axioms` for 10 theorems. On an Apple M4 Max this took 45 seconds and 6.0 GB of memory.

The output of our run is in `output/QuadTranspose.out`. `SHA256SUMS` lists the checksums of the files in this folder.
