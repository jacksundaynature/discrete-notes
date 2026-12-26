# Lean proofs: adding an edge can leave the cover time unchanged

Two Lean 4 files belong to [the report](../paper.md). Each of them is complete in itself.

- `CoverTime.lean` proves Theorem 2, both rows of the table in Section 3, and the negations of Conjectures 6.2 and 6.3 of Si (arXiv:2608.27474).
- `CoverTimeFamily.lean` proves Theorem 1 and that Conjecture 6.2 fails for arbitrarily large graphs.

The files have no `sorry` and no `native_decide`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of each file).

**Who wrote it.** Anthropic Claude wrote the files. **Review status.** OpenAI Codex read both files and compared the definitions and statements with the report and the conjectures, without running Lean: `CoverTime.lean` in [ANS-920](../../../reviews/ANS-920-codex-lean-fidelity-131.md), adequate, and `CoverTimeFamily.lean` in [ANS-949](../../../reviews/ANS-949-codex-lean-fidelity-131-family.md), also adequate. A second instance of Claude compiled both files again without errors. No human has checked anything here. Novelty is not claimed.

## Definitions

The cover time is defined as an expected value for the random walk itself, not as the solution of a system of equations.

| Report | Lean |
|---|---|
| one step of simple random walk | `stepP G x`, the uniform distribution (`PMF.uniformOfFinset`) on the neighbours of `x`; at an isolated vertex the walk stays, which does not occur in a connected graph with at least 2 vertices |
| simple random walk from s | `srw G s`, a probability measure on the sequences `ℕ → V`, constructed with the Ionescu-Tulcea theorem of Mathlib (`Kernel.traj`) |
| the time at which every vertex has been visited | `coverTime x`, the infimum in `ℝ≥0∞` of the `n` such that every vertex is one of `x 0, …, x n`; it is `∞` if there is no such `n` |
| t_cov(G, s) | `tcov G s`, the integral of `coverTime` over `srw G s`, with values in `ℝ≥0∞` |
| t_cov(G) | `⨆ s, tcov G s` |
| G + uv | `G ⊔ SimpleGraph.edge u v` |
| the path with 15 vertices, and with the edge {6, 8} | `path15` (`SimpleGraph.pathGraph 15` on `Fin 15`) and `edge15` |
| Conjectures 6.2 and 6.3 | `Conjecture62` and `Conjecture63`, for all connected graphs on `Fin n`, all n, and all pairs of different nonadjacent vertices |
| T_{R,ℓ} | `spider R ℓ` on `Fin (2 * R + ℓ + 1)`: the centre is the number R, the vertices a_1, …, a_R are R − 1, …, 0, the vertices b_1, …, b_R are R + 1, …, 2R, and c_1, …, c_ℓ are 2R + 1, …, 2R + ℓ |
| a_1, b_1, and the start s | `vA R ℓ`, `vB R ℓ`, `start R ℓ` |

The statements of the two conjectures were compared with the TeX source of arXiv:2608.27474v1. The quantifiers agree, and the cover time there is also the first time at which every vertex has been visited, without a return to the start.

Theorems that support the definition:

- `isSRW_srw`: under `srw G s` the walk starts at s, and for each history the probability of the history followed by y is the probability of the history times `stepP` (the structure `IsSRW`).
- `expected_eq_tcov` (in `CoverTime.lean`): for the two graphs with 15 vertices, every process on any probability space that satisfies `IsSRW` has the same expected cover time `tcov`.

## What is proved in `CoverTime.lean`

| Report | Lean | Statement |
|---|---|---|
| table, first row | `path_tcov` | the value for the path from s is 14² + s(14 − s) |
| table, second row | `edge_tcov` | the values with the added edge, as the list `edgeValues` divided by 28 |
| Theorem 2 | `iSup_tcov_path`, `iSup_tcov_edge` | the maximum over the starts is 245 for both graphs |
| Theorem 2, middle vertex | `path_tcov_seven`, `edge_tcov_seven` | the value from vertex 7 is 245 for both graphs |
| Conjecture 6.2 is false | `not_conjecture_6_2` | with the start 7 |
| Conjecture 6.3 is false | `not_conjecture_6_3` | |

## What is proved in `CoverTimeFamily.lean`

Here R ≥ 2 and ℓ ≥ 0 are arbitrary.

| Report | Lean | Statement |
|---|---|---|
| Theorem 1, the tree | `tcov_spider` | the value for T_{R,ℓ} from s is ℓ² + 3ℓR + 5R² |
| Theorem 1, with the edge | `tcov_spider_edge`, `tcov_diff` | the value with the edge a_1 b_1, and the difference (R − 7 − 4ℓ)/3 |
| equality | `tcov_eq_iff` | the two values are equal if and only if R = 4ℓ + 7 |
| infinitely many counterexamples | `counterexample`, `infinitely_many_counterexamples` | for every ℓ there is a counterexample to Conjecture 6.2 with 9ℓ + 15 vertices; so for every N there is one with more than N vertices |
| Conjecture 6.2 is false | `not_conjecture_6_2` | the case ℓ = 0 |

**Not formalized:** the formula of Section 3 of the report for general R, the tree with 12 vertices, and the searches.

## How the proofs go

- *Equations.* `IsSRW.expected_eq` holds for every finite graph: if a bounded function h ≥ 0 of the pair (visited set, position) is 0 when all vertices are visited, and satisfies the one-step equations on a set of pairs that the walk does not leave before that time, then the expected cover time is the value of h at the start. The finiteness of the expected cover time is part of the conclusion and is not assumed.
- *Small table (`CoverTime.lean`).* In the two graphs the visited set is always an interval, possibly without the vertex 7. So h depends only on the position and on which of the vertices 0, 14 and 7 have been visited, and the solution is a table with 8 × 15 entries (`table0`, `table1`, multiplied by 28). The tables were computed by a Python program; the proof does not depend on it. Lean checks the equations for all entries with `decide +kernel` (`good0`, `good1`).
- *The family (`CoverTimeFamily.lean`).* The walk starts at the end of the third leg, or at the centre. So all vertices have been visited as soon as a_R and b_R have been visited (`Inv.eq_univ`). The solution depends only on the position and on which of these two ends have been visited. As long as at least one of the two ends has not been visited, it is quadratic in the distance from the centre along each leg; the centre is handled separately. Lean checks the equations at each kind of vertex. The report uses symmetry and effective resistance instead.

The report proves the first row by a formula and computes the second row; `CoverTime.lean` treats both graphs in the same way.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

Each file is a single module that imports only modules of Mathlib; `CoverTimeFamily.lean` contains a copy of the general part of `CoverTime.lean` and does not import it. No Lake project is included. To check the files, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean CoverTime.lean
lean CoverTimeFamily.lean
```

They should print no errors and no warnings, only the output of `#print axioms` for eight and for seven theorems. On an Apple M4 Max this took 9 to 25 seconds and about 3.5 GB of memory for the first file, and 33 seconds and 5 GB for the second.

`SHA256SUMS` lists the checksums of the files in this folder.
