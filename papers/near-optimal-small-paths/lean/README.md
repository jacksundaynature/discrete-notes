# Lean proof: forbidding K_n − e and a linear forest with components of at most four vertices

`NearOptimalP4.lean` is a Lean 4 proof of Theorem 1 of [the report](../paper.md), with the same constant c(a, n), and of Corollary 2.

The file has no `sorry` and no `native_decide`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

**Who wrote it.** Anthropic Claude wrote the file. It follows the proof of the report; some parts are taken from the Lean file of the report AMR-2026-117. **Review status.** The file was compiled by the instance of Claude that wrote it and again by another instance of Claude, without errors or warnings and with the three axioms above. OpenAI Codex compared the definitions, the constant and the statements with the report and found them adequate, without a harmful difference ([ANS-924](../../../reviews/ANS-924-codex-lean-fidelity-130.md)); it did not run Lean. This README was changed afterwards at the places that the review names, and not reviewed again; `NearOptimalP4.lean` is the reviewed file, unchanged. No human has checked anything here. Novelty is not claimed.

## Definitions

| Report | Lean |
|---|---|
| finite simple graph | a `SimpleGraph V` of Mathlib with `[Fintype V]`; the null graph is allowed |
| linear forest | `linForest t` for `t : Fin m → ℕ`: each positive `t i` gives one component, a path with `t i` vertices, and a zero entry gives no vertices; two vertices are adjacent if they are in the same component and their positions differ by 1 |
| aP_4 | `aP4 a`, the linear forest with a components of four vertices |
| K_n − e | `KnE n` on `Fin n`: all pairs of different vertices are adjacent, except the first two vertices |
| H is an induced subgraph of G | `H ⊴ G` of Mathlib (`IsIndContained`): there is an embedding that preserves adjacency and non-adjacency |
| χ(G), ω(G) | `G.chromaticNumber` (with values in `ℕ∞`) and `G.cliqueNum` of Mathlib |
| h_a(w) | `h a w`; `h_rec` proves the recursion of the report. The values for a = 0 and w = 0 are 0 |
| z, s, t_0, r, T, e, B | `bz`, `bs`, `bt`, `br`, `bT`, `be`, `bB`, as functions of a and d = n − 3 |
| c(a, n) | `bound a n`; `bound_examples` checks the values z = 16, s = 37, e_0 = 120, t_0 = 33 and T = 17 for a = 2, n = 4 |

## What is proved

| Report | Lean | Statement |
|---|---|---|
| Theorem 1 | `near_optimal` | if `1 ≤ a`, `4 ≤ n`, `¬ aP4 a ⊴ G` and `¬ KnE n ⊴ G`, then χ(G) ≤ max(`bound a n`, ω(G)) |
| Corollary 2 | `near_optimal_linear_forest` | for every `t` with all `t i ≤ 4` and every n ≥ 4 there is c such that χ(G) ≤ max(c, ω(G)) for all finite G without an induced `linForest t` and without an induced K_n − e |
| P_4-free graphs are perfect [4] | `col_of_no_P4` | only what is used: such a graph can be coloured with ω colours |
| Lemma 3 | `nbr_le`, `inter_le` | with n = d + 3 |
| Lemma 4 | `col_h` | for the subgraph induced by a set of vertices |
| Lemma 5 | `no_edge`, `chain` | parts (i) and (ii) |
| statement (2) | `card_core` | the bound t_0; the other parts are in the proof of `near_optimal` |
| Lemma 7 | `not_all_bad` | |
| statement (4) | `extend` | together with the extension of the colouring |
| Steps 1, 2, 3 | `col_X`, `col_rest`, `col_cores` | |

Lemma 6 is a step in the proof of `near_optimal`.

**Not formalized:** the comparison with known cases in Section 1, the remarks on components with five or more vertices, and the computations and the search of Section 7.

## Where the proof differs from the report

- *Perfect graphs.* The report quotes the theorem that P_4-free graphs are perfect. It is not in Mathlib, so the file proves the part that is needed. In a greedy colouring every vertex has a neighbour of each smaller colour. Starting from a vertex of the largest colour, one builds a clique with one vertex of each colour: among the vertices of the next smaller colour, one with the most neighbours in the clique is adjacent to all of it, since otherwise there is an induced P_4.
- *Lemma 7.* The random choice is replaced by a choice of one vertex after another (`transversal`). In each step the remaining sets are first cut down to equal size. Then a vertex x is taken for which at most ad of the remaining vertices y have f(y) adjacent to x, and all vertices in conflict with x are removed. In each set this costs at most 2a(ad + d) ≤ 4a²d vertices in all, so the threshold T is the same.
- *a = 1.* This case is not treated separately in the theorem.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that imports some modules of Mathlib. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean NearOptimalP4.lean
```

It should print no errors and no warnings, only the output of `#print axioms` for two theorems. On an Apple M4 Max this took about 23 seconds and 3.3 GB of memory.

`SHA256SUMS` lists the checksums of the files in this folder.
