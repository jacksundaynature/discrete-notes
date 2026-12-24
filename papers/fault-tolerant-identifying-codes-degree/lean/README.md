# Lean proof of Theorem 1

`FTCodes.lean` is a Lean 4 proof of Theorem 1 of the report (`../paper.md`): lower bounds for the size of redundant, error-detecting and error-correcting identifying codes in finite graphs of maximum degree at most Δ. It has no `sorry`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

**Review status.** These files were not reviewed by another AI system, and ANS-588 does not cover them. Claude compiled `FTCodes.lean` on 2026-12-24, and the coordinating instance of Claude compiled it once more, separately from the formalizing agent, with the same result. No human has checked anything here. Novelty is not claimed.

## What is proved

With denominators cleared, for a finite simple graph `G` on `V` with `G.degree v ≤ Δ` for all `v`, and `S : Finset V`:

| Theorem | Hypothesis | Conclusion | Bound in the report |
|---|---|---|---|
| `FTCodes.red_bound` | `IsRED G S` | `4 * Fintype.card V ≤ (2 * Δ + 1) * #S` | s ≥ 4n/(2Δ+1) |
| `FTCodes.det_bound` | `IsDET G S` | `18 * Fintype.card V ≤ (6 * Δ + 7) * #S` | s ≥ 18n/(6Δ+7) |
| `FTCodes.err_bound` | `IsERR G S` | `15 * Fintype.card V ≤ (5 * Δ + 3) * #S` | s ≥ 15n/(5Δ+3) |

The graph need not be connected or regular. Theorems 2 and 3 and Corollary 4 of the report are not formalized.

## Definitions

| Report (Section 1) | Lean |
|---|---|
| N[v] | `N G v := insert v (G.neighborFinset v)` |
| N_S[v] = N[v] ∩ S | `I G S v := N G v ∩ S` |
| x_v = \|N_S[v]\| | `(I G S v).card` |
| A △ B | `symmDiff A B` (for `Finset` this is `A \ B ∪ B \ A`) |
| RED:IC | `IsRED`: `x_v ≥ 2` for all `v`, and `\|N_S[u] △ N_S[v]\| ≥ 2` for `u ≠ v` |
| DET:IC | `IsDET`: `x_v ≥ 2` for all `v`, and for `u ≠ v` one of `N_S[u] \ N_S[v]`, `N_S[v] \ N_S[u]` has at least 2 elements |
| ERR:IC | `IsERR`: `x_v ≥ 3` for all `v`, and `\|N_S[u] △ N_S[v]\| ≥ 3` for `u ≠ v` |

As in the report, the three kinds of codes are *defined* by the characterizations of Jean and Seo. The equivalence with the original definitions of these codes (in terms of detectors that fail or report wrongly) is **not** proved in Lean.

The file also contains one small example of each kind (`FTCodes.Examples.red_example`, `det_example`, `err_example`), on 5, 8 and 9 vertices, with a code that is a proper subset of the vertices. They are checked by `decide` and show that the definitions are not vacuous.

## The proof

The double count (1) of the report is `sum_card_I` and `sum_X_le`. The lower bounds for the sum of x_u over the detectors are proved by a local discharging on the subgraph induced by `S`, summed with a double count over its edges (`sum_nb`).

- For error-detecting and error-correcting codes this is the count of Sections 2.2 and 2.3, written vertex by vertex.
- **For redundant codes the route differs from the report.** The report shows that every component of the induced subgraph has at least 4 vertices. The Lean proof does not use components. It uses that a detector with x = 2 has no neighbouring detector with x ≤ 3, and lets every detector with x = 2 receive 1 from its neighbour. This gives the same inequality, that the sum of x_u − 2 over the detectors is at least s/2.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that only imports `Mathlib`. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout), set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean FTCodes.lean
```

It should print no errors, only the output of `#print axioms` and `#check`. On an Apple M4 Max this took about 16 seconds and 6 GB of memory, most of it for loading Mathlib.

`SHA256SUMS` lists the checksums of the files in this folder.
