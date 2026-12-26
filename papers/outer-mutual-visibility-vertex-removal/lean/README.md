# Lean proof: removing a vertex can raise the outer mutual-visibility number from 5 to any integer k ≥ 6

`OuterVisibility.lean` is a Lean 4 proof of Theorem 1 of [the report](../paper.md) and of the negative answer to Problem 6.1 of [1] that follows from it. [1] is the paper of Dokyeesun and Bujtás, as in the report.

The file has no `sorry` and no `native_decide`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

**Who wrote it.** Anthropic Claude wrote the file. It follows the proof of the report. **Review status.** OpenAI Codex compared the definitions and the five main theorems with the report and with [1] and found them adequate, without a harmful difference ([ANS-852](../../../reviews/ANS-852-codex-lean-fidelity-outer-visibility.md)); it did not compile the file. Its corrections to this README were made afterwards and not reviewed again. Another instance of Claude compiled the file again, without errors and with the same three axioms. No human has checked anything here. Novelty is not claimed.

## Definitions

| Report | Lean |
|---|---|
| outer mutual-visibility set | `IsOuterVisible G S`: for all `s ∈ S` and all vertices `t` there is a walk from `s` to `t` whose length is the distance `G.dist s t` and on which every vertex of `S` is `s` or `t` |
| μ_o(G) | `muO G`: the supremum of the sizes of such sets; `muO_eq` is used to find its value |
| G_{k,L} | `Gr k L` on `Option (Fin k × Fin L)`: `none` is x, and `some (i, p)` is the vertex of leg i at distance p from the spine. The legs are counted from 0 |
| G − x | `G.induce {x}ᶜ`, the subgraph induced by the other vertices; `Comb k L` for G_{k,L} − x |

- A walk whose length is the distance is a shortest path, and its interior vertices are its vertices other than the two ends.
- `muO` is a supremum of natural numbers, which would be 0 for an unbounded set. For the graphs in Theorem 1 the file proves that the value is attained and is an upper bound. In the statements `no_bound` and `problem_6_1` all graphs are finite, so the set is bounded.

## What is proved

| Report | Lean | Statement |
|---|---|---|
| Theorem 1, G_{k,L} | `muO_Gr` | `muO (Gr k L) = 5` if L is even, `4 ≤ L`, `6 ≤ k` and `k ≤ 2 * L + 3` |
| Theorem 1, G_{k,L} − x | `muO_comb` | `muO (Comb k L) = k` for `2 ≤ k` and `2 ≤ L` |
| the graphs are connected | `connected_Gr`, `connected_comb` | for `0 < k` and `0 < L`; for `0 < k` and `2 ≤ L` |
| number of vertices kL + 1 | `card_Gr` | |
| for every k ≥ 6 there is an example | `exists_graph` | a finite connected graph G and a vertex x with G − x connected, `muO G = 5` and `muO (G.induce {x}ᶜ) = k` |
| no function of μ_o(G) is a bound | `no_bound` | there is no `f : ℕ → ℕ` with `muO (G.induce {x}ᶜ) ≤ f (muO G)` for all finite connected G and all x with G − x connected |
| Problem 6.1 of [1], negative answer | `problem_6_1` | the same for `a * muO G + b` with real a, b |

**Not formalized:** that G_{k,L} − x is a tree; the ratio in terms of the number of vertices; Theorems 2 and 3, Lemma 4 and Proposition 5; the computations, among them μ_o(G_{12,4}) = 6.

## The proof

- *Distances.* The file states explicit functions `F` (for `Gr k L`) and `C` (for the comb) of a vertex t, for a fixed first vertex s. `sees` shows that such a function is the distance if it is 0 at s, changes by at most 1 along edges, and every t ≠ s has a neighbour with a value smaller by 1. If this neighbour can always be chosen outside of S \ {s}, then s sees every vertex.
- *Hiding.* The report uses that a shortest path is unique or is one of two routes. The Lean proof uses only the last step (`last_step`): if s sees t and t ≠ s, then some neighbour of t that is closer to s is not in S \ {s}. This gives (a) (`none_notMem`), (b) (`leg_inj`), and (2), (3) and (1) of (c) (`ineq_two`, `ineq_three`, `ineq_one`).
- *At most five.* `card_le_five` is (d) of the report, with the elements on the first, second, fifth and sixth leg.
- *Five.* `exists_five` has the set of the report. For each target t ≠ s, `F_step` supplies a neighbour one step closer to s outside of S \ {s}, and `sees` constructs a shortest path with no interior vertex in S.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that imports some modules of Mathlib. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean OuterVisibility.lean
```

It should print no errors and no warnings, only the output of `#print axioms` for five theorems. On an Apple M4 Max this took about 15 seconds and 4.5 GB of memory.

`SHA256SUMS` lists the checksums of the files in this folder.
