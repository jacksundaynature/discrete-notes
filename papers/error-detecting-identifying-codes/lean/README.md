# Lean proof of Theorem 1

`ErrorDetectingCodes.lean` is a Lean 4 proof of Theorem 1 of the report (`../paper.md`) on error-detecting identifying codes (DET:IC) in cubic graphs. It covers all four parts of the theorem. It has no `sorry`. The theorem uses only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

## What is proved

`FTCodes.amr051_theorem1` is the conjunction of the following four statements.

| Part of Theorem 1 | Lean | Statement |
|---|---|---|
| lower bound | `bound_cubic` | Every DET:IC S of a finite cubic graph with n vertices has `18 n ≤ 25 \|S\|`. |
| graphs with 50m vertices | `H50`, `H50_connected`, `det_cover` | For every m ≥ 1 there is a connected cubic graph with 50m vertices and a DET:IC with 36m vertices. |
| graph with 22 vertices | `G22`, `S22` | `G22` is connected and cubic, has 22 vertices, and `S22` is a DET:IC with 16 vertices. |
| n ≤ 20 | `small_cubic` | If n ≤ 20, every DET:IC of a cubic graph has `3 n ≤ 4 \|S\|`. |

Theorem 2 (the grids, computer-assisted) and Proposition 3 are not formalized.

## Definitions

| Report (Section 1) | Lean |
|---|---|
| finite simple graph, n = \|V\| | `G : SimpleGraph V`, `Fintype.card V` |
| cubic | `∀ v, G.degree v = 3` |
| N[v] | `N G v := insert v (G.neighborFinset v)` |
| N[v] ∩ S | `I G S v` |
| DET:IC, conditions (D) and (I) | `IsDET G S` |

In (I), (N[u] \ N[v]) ∩ S = (N[u] ∩ S) \ (N[v] ∩ S), and the file states (I) in the second form.

The graphs with 22 and 50 vertices and their codes are those of `data/cubic_graphs.json`. For computation, the adjacency is given by adjacency lists. `G22_adj_iff` and `G50_adj_iff` prove that it agrees with the edge lists of the report, which are copied verbatim into the file (`E22`, `E50`). The codes are the complements of the listed non-detectors. Cubicity, the sizes of the codes, the DET:IC property and two spanning trees (used for connectivity) are checked by `decide +kernel`. These are checks in the kernel, not `native_decide`.

## The proofs

- **The lower bound is proved differently.** Section 2 counts the classes S₀, S₁, S₂, U₁, U₂. The file instead uses the case d = 3 of the bound `18 n ≤ (6d+7) s` of the companion report on maximum degree (AMR-2026-054), whose proof is a vertex-by-vertex discharging over the subgraph induced by S.
- Graphs with 50m vertices: this part follows Section 3. `det_cover` proves that the preimage of a DET:IC under a covering map is a DET:IC. It is stated for the derived graph of any voltage assignment in a finite abelian group, where `(i, a) ~ (j, b)` iff `a ~ b` and `j = i + c(a, b)`. The family `H50 m` takes voltages in ℤ/m. The voltage is 1 on the edge 32 → 33 of the graph with 50 vertices and 0 on all other edges. So the copies of the edge 32-33 are replaced by edges from 32 in copy i to 33 in copy i + 1, as in Section 3; the report leaves the choice of the edge free. The graph is connected because a spanning tree of the base graph avoids the edge 32-33.
- **The case n ≤ 20 is proved differently.** A cubic graph has an even number of vertices. For even n ≤ 20 the bound already gives `3n ≤ 4|S|`, except for n = 18 and |S| = 13, where the slack `25|S| − 18n` would be 1. The file excludes this case with the result that the slack of a DET:IC is never 1 (Theorem 1 (a) of the report on the orders, AMR-2026-058, proved in the same file as `det_slack_ne_one`). Section 3 uses a case analysis on u₂ instead.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that only imports `Mathlib`. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean ErrorDetectingCodes.lean
```

It should print no errors and no warnings, only the output of `#print axioms`. On an Apple M4 Max this took about 20 seconds and 7 GB of memory, most of it for loading Mathlib.

`SHA256SUMS` lists the checksums of the files in this folder.
