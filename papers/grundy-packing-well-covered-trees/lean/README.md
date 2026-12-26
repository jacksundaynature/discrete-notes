# Lean proof: the Grundy packing chromatic number of coronas of trees

`GrundyPacking.lean` is a Lean 4 file for [the report](../paper.md) (AMR-2026-096). It proves Theorem 1 (b), Theorem 2, the part of Corollary 3 on trees, Proposition 4 and Theorem 8, and the negative answer to the question of Gözüpek and Peterin [GP] whether Γ_ρ = χ_ρ holds for all well-covered graphs.

The file has no `sorry` and no `native_decide`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file). No result from the literature is assumed.

**Who wrote it.** Anthropic Claude wrote the file. The counterexample P₃ ∘ K₁ is due to OpenAI Codex, the other results proved here to Anthropic Claude (see the report). **Review status.** Another instance of Claude compiled the file again on its own, without warnings and with the same axioms. A second AI system (OpenAI Codex, reports [ANS-997](../../../reviews/ANS-997-codex-lean-fidelity-096.md), [ANS-1005](../../../reviews/ANS-1005-codex-lean-fidelity-096b.md) and [ANS-1010](../../../reviews/ANS-1010-codex-lean-fidelity-096c.md)) reviewed whether the definitions and the statements are faithful to the report and to [GP]: it found all of them adequate. It did not run Lean. No human has checked anything here. Novelty is not claimed.

[GP] D. Gözüpek, I. Peterin, *Grundy packing coloring of graphs*, arXiv:2409.00697.

## Definitions

The definitions of the colorings and of the two numbers were compared with the TeX source of [GP] (version 2).

| Report and [GP] | Lean |
|---|---|
| finite simple graph | `G : SimpleGraph V` with `V` finite; distances are `G.edist`, which is infinite between different components |
| packing coloring: colors 1, 2, …; different vertices of the same color i have distance larger than i | `IsPackingColoring G c` |
| χ_ρ(G), the least possible largest color | `chiRho G`; it is attained by `chiRho_spec` |
| one step of the greedy algorithm: the least color i ≥ 1 such that no earlier vertex of color i is at distance at most i | `nextColor G c v`; vertices without a color have the value 0 |
| the greedy algorithm for an order of the vertices | `greedy G l` for a list `l` |
| Γ_ρ(G), the largest color that the greedy algorithm uses, over all orders | `gammaRho G`; the orders are the lists that contain each vertex exactly once; it is attained by `gammaRho_spec` if G has a vertex |
| well-covered: all maximal independent sets have the same size | `IsWellCovered G` |
| the corona H ∘ K₁ | `corona H` on `V ⊕ V`: `inl v` is the vertex v of H and `inr v` the leaf attached to it |
| tree | `H.IsTree` of Mathlib: connected and without cycles |

## What is proved

| Report | Lean | Statement |
|---|---|---|
| Theorem 1 (b) | `theorem_1` | for the star with m ≥ 2 leaves, χ_ρ(K_{1,m} ∘ K₁) = 3 and Γ_ρ(K_{1,m} ∘ K₁) = m + 2; the star is `SimpleGraph.starGraph 0` of Mathlib on m + 1 vertices |
| Theorem 1 (b), last sentence | `unbounded` | for every N there is a well-covered tree with χ_ρ = 3 and Γ_ρ ≥ χ_ρ + N |
| Theorem 2 | `theorem_2` | if H is a tree with at least three vertices, then χ_ρ(H ∘ K₁) < Γ_ρ(H ∘ K₁) |
| Corollary 3, trees | `corollary_3` | a well-covered finite tree G has Γ_ρ(G) = χ_ρ(G) if and only if G is isomorphic to the path with 1, 2 or 4 vertices (`SimpleGraph.pathGraph n` of Mathlib) |
| Proposition 4, complete graphs | `proposition_4_complete` | if H is complete with n ≥ 2 vertices, then χ_ρ(H ∘ K₁) = Γ_ρ(H ∘ K₁) = n + 1 |
| Proposition 4, diameter 2 | `proposition_4_diameter_two` | if H is connected with n vertices, all distances in H are at most 2 and H has two different vertices that are not adjacent, then χ_ρ(H ∘ K₁) ≤ n and Γ_ρ(H ∘ K₁) = n + 1 |
| Theorem 8 | `theorem_8` | if H is connected and not complete, and some vertex has distance at most 6 to all vertices, then χ_ρ(H ∘ K₁) < Γ_ρ(H ∘ K₁) |
| Theorem 8, last sentence | `theorem_8_small` | the same if H is connected, not complete and has at most 13 vertices |
| Lemma 7, from well-covered trees to coronas | `exists_corona` | a well-covered tree with at least two vertices is isomorphic to H ∘ K₁ for a tree H |
| Section 1: χ_ρ ≤ Γ_ρ | `chiRho_le_gammaRho` | for every finite graph |
| Section 1: every corona is well-covered | `isWellCovered_corona` | for every finite graph H |
| Section 1, the second question of Problem 6.3 of [GP] | `not_forall_wellCovered` | Γ_ρ = χ_ρ does not hold for all connected well-covered graphs (the example is P₃ ∘ K₁) |

| Step of the proof | Lean |
|---|---|
| Section 2: the beginning of an order suffices; all leaves first | `exists_order`, `le_gammaRho`, `le_gammaRho_corona` |
| Section 2: distances in the corona | `edist_ll`, `edist_rl`, `edist_rr`, `edist_ll_le`, `edist_leaf` |
| Distances in a tree | `branch`, `dist_through`, `dist_parity` |
| Lemma 5 | `chiRho_le` |
| The case q = 2 and stars | `four_le_gammaRho`, last part of `theorem_2` |
| Section 3: critical set, greedy coloring, (1) | `Good`, `exists_good`, `Good.greedy`, `Good.blocked` |
| Lemma 6 and the last vertex | `finish` |
| Cases 1 and 2b | `case_one` |
| Cases 2a and 2c, choice of the vertices | `main_step`, `Good.swap` |
| Properties of the colorings that the greedy algorithm produces | `greedy_spec`, `image_greedy` |
| Isomorphic nonempty finite graphs have the same two numbers | `chiRho_congr`, `gammaRho_congr` |
| Section 2: Γ_ρ(H ∘ K₁) ≤ \|V(H)\| + 1 | `gammaRho_corona_le` |
| Proof of Theorem 8: the classes X₂, X₃, … | `Stage`, `Stage.next`, `Stage.exists_near`, `Stage.run` |
| Lemma 9, for the coloring at the end of this construction | `Stage.finish` |
| At most 13 vertices give radius at most 6 | `radius_le` |
| Equality for the paths with 1, 2 and 4 vertices | `equality_path_one`, `equality_path_two`, `equality_path_four`, `gammaRho_lt_card` |

**Not formalized in this file.** Theorem 1 (a) as a separate statement (it is the case m = 2 of (b)), the diameter 4 of the examples in the abstract, the part of Corollary 3 on forests, Lemma 9 as a separate statement, Propositions 10 and 11, and the computations of Section 6.

## Where the proof differs from the report

- *Orders.* If each vertex of color i in a partial packing coloring has, for each smaller color l, a vertex of color l at distance at most l, then the greedy algorithm finds this coloring when it takes the vertices in the order of their colors. This is proved once (`exists_order`), and afterwards only colorings are used, not orders.
- *Greedy colorings in Section 3.* The report makes the coloring c greedy by recoloring. The Lean proof takes a coloring with the least sum of the colors, which is greedy. The exchange of colors in Case 2c does not change the sum, so the new coloring is again greedy.
- *The case that c₀ does not exist.* The report chooses a and c such that x is not a leaf. The Lean proof exchanges the colors of x and of a neighbor of b that is not a leaf.
- *The subtree T* is not used. The vertex a is an end of a pair of vertices of R with the largest distance, and c₀ is the neighbor of b towards the other end.
- *The set S₃.* The sets of colors S_k are used for all k ≥ 3, where S₃ = {2}.
- *Stars.* For a star the set A consists of its center only. So Lemma 5 gives χ_ρ ≤ 3, and three mutually close vertices give Γ_ρ ≥ 4. Theorem 1 is not used.
- *Lemma 7.* The report takes the perfect matching from König's theorem. The Lean proof takes it from Hall's theorem, whose condition holds because no independent set is larger than a color class of the tree.
- *The path with 4 vertices.* The report uses Proposition 4 for K₂ ∘ K₁. The Lean proof uses that Γ_ρ(G) = |V(G)| only if some vertex is adjacent to all others, so Γ_ρ ≤ 3, and shows directly that two colors do not suffice.
- *Theorem 8.* That one of the vertices g₁, …, g_i has no color yet is checked over all colorings of 4 vertices with 2 colors and of 5 vertices with 3 colors (`decide +kernel`).
- *At most 13 vertices.* The report uses the fact that a spanning tree has radius at least that of the graph. The Lean proof chooses an endpoint of a longest path if the tree has diameter at most 6, and a middle vertex of that path otherwise.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that imports Mathlib. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean GrundyPacking.lean
```

It should print no errors and no warnings, only the output of `#print axioms` for 14 theorems. On an Apple M4 Max this took 72 seconds and 6.3 GB of memory.

The output of our run is in `output/GrundyPacking.out`. `SHA256SUMS` lists the checksums of the files in this folder.
