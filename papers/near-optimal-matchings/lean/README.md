# Lean proof: (mP_2, K_n − e)-free graphs are near optimal colorable

`NearOptimal.lean` is a Lean 4 proof of Theorem 1 of [the report](../paper.md), with the same constant c(m, n), and of Corollary 2.

The file has no `sorry` and no `native_decide`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

**Who wrote it.** Anthropic Claude wrote the file. It follows the proof of the report. **Review status.** The file was compiled by the instance of Claude that wrote it and again by another instance of Claude, without errors and with the three axioms above. OpenAI Codex compared the definitions and statements with the report and found them adequate, without a harmful difference ([ANS-907](../../../reviews/ANS-907-codex-lean-fidelity-117.md)); it did not run Lean. This README was changed afterwards at the two places that the review names, and not reviewed again; `NearOptimal.lean` is the reviewed file, unchanged. No human has checked anything here. Novelty is not claimed.

## Definitions

| Report | Lean |
|---|---|
| finite simple graph | a `SimpleGraph V` of Mathlib with `[Fintype V]`; the null graph is allowed |
| mP_2 | `mP2 m` on `Fin m × Fin 2`: two vertices are adjacent if they have the same first and different second components |
| K_n − e | `KnE n` on `Fin n`: all pairs of different vertices are adjacent, except the first two vertices |
| aP_1 + bP_2 | `(⊥ : SimpleGraph (Fin a)) ⊕g mP2 b`, a disjoint union |
| H is an induced subgraph of G | `H ⊴ G` of Mathlib (`IsIndContained`): there is an embedding that preserves adjacency and non-adjacency |
| χ(G), ω(G) | `G.chromaticNumber` (with values in `ℕ∞`) and `G.cliqueNum` of Mathlib |
| g_m(w) | `g m w`; the value for m = 0, which the report does not define, is 1. It occurs only in the auxiliary lemma `g_pos`; the recursion for m ≥ 1 and the constants in Theorem 1 and Corollary 2 do not depend on it |
| c(m, n) | `bound m n`; `bound_examples` checks c(2, 4) = 20 and c(3, 4) = 1785 |

## What is proved

| Report | Lean | Statement |
|---|---|---|
| Theorem 1 | `near_optimal` | if `2 ≤ m`, `4 ≤ n`, `¬ mP2 m ⊴ G` and `¬ KnE n ⊴ G`, then χ(G) ≤ max(`bound m n`, ω(G)) |
| Corollary 2 | `near_optimal_linear_forest` | for all a, b and all n ≥ 4 there is c such that χ(G) ≤ max(c, ω(G)) for all finite G without an induced aP_1 + bP_2 and without an induced K_n − e |
| Lemma 3 | `nbr_le`, `inter_le` | with n = d + 3 |
| Lemma 4 | `mat_of_cliques` | in a form for induction; the case R = V(G) is used |
| Lemma 5 | `wagon` | for the subgraph induced by a set R of vertices |

**Not formalized:** Proposition 6 as it is stated (its parts are `extend`, `col_cliques` and `col_rest`, with stronger assumptions on k that hold in Theorem 1), Proposition 7 and the lower bound for the constant, the remark at the end of Section 4, which cases of Corollary 2 were known, and the computations.

## Where the proof differs from the report

- *Sets instead of subgraphs.* Colourings (`Col G R k`) and induced matchings (`Mat G m R`) are defined for a set R of vertices of one fixed graph. `Mat` chooses the edges one after another and deletes the neighbours of both ends each time; `Mat.isIndContained` shows that this gives an induced mP_2.
- *Lemma 4.* The proof is an induction on the number of cliques. After an edge is chosen in one clique, each other clique loses at most 2d vertices.
- *Shared vertices.* They are counted over ordered pairs of cliques, which gives at most ℓ(ℓ − 1)d and not half of it. The constant is large enough for this.
- *Hall's condition.* The number (m − 1)d is used in place of (ℓ − 1)d. Hall's theorem is taken from Mathlib.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that imports some modules of Mathlib. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean NearOptimal.lean
```

It should print no errors and no warnings, only the output of `#print axioms` for two theorems. On an Apple M4 Max this took about 6 seconds and 3.2 GB of memory.

`SHA256SUMS` lists the checksums of the files in this folder.
