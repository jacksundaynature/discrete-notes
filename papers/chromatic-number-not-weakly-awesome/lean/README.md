# Lean proof: the chromatic number has no weakly awesome hyperparameterisation

`ChiAwesome.lean` is a Lean 4 proof of Theorem 1 of [the report](../paper.md).

The file has no `sorry` and no `native_decide`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

**Who wrote it.** Anthropic Claude wrote the file. It follows the proof of the report. **Review status.** OpenAI Codex compared the definitions and the main theorems with the report and with [1] and found them adequate, without a harmful difference ([ANS-875](../../../reviews/ANS-875-codex-lean-fidelity-114.md)); it did not compile the file. This README was changed afterwards and not reviewed again. Another instance of Claude compiled the file again, without errors and with the same three axioms. No human has checked anything here. Novelty is not claimed.

## Definitions

[1] is the paper of Bešter Štorgel, Dallard, Lozin, Milanič and Zamaraev, as in the report.

| Report | Lean |
|---|---|
| finite simple graph, possibly null | `FinGraph`: a finite type of vertices (in `Type`) and a `SimpleGraph` of Mathlib on it |
| G[S], ω, α(G[X]) | `G.ind S`, `G.omega` and `G.alphaOn X`, with `cliqueNum` and `indepNum` of Mathlib |
| χ(G) | `G.graph.chromaticNumber` of Mathlib, with values in `ℕ∞` |
| basic hyperparameter (card, opt, F) | `Hyper`: `opt` is `minmax` or `maxmin`; `F G` is a non-empty family of non-empty sets of vertex sets; isomorphisms preserve it |
| ρ(G), α-ρ(G) | `ρ.value G`, `ρ.alpha G` |
| ρ is a hyperparameterisation of χ | `IsChi ρ`: ρ(G) = χ(G) for all G |
| weakly awesome | `IsWeaklyAwesome ρ` |
| W_k | `W k`: `W 0` has one vertex, and `W (k + 1)` is `sub (W k)`, the substitution of `W k` for every vertex of the cycle `C5` |

- `FinGraph`, `Hyper`, `value`, `alpha` and `IsWeaklyAwesome` are the definitions of the Lean file of AMR-2026-101, copied.
- The family `F G` is finite because G is finite, so this is not a separate condition. The maxima and minima are written as `sSup` and `sInf` of non-empty finite sets of natural numbers, where they are attained.
- The field `iso` asks that an isomorphism from G to G' maps `F G` into `F G'`. With the inverse isomorphism this gives equality.
- `IsWeaklyAwesome ρ` says: for every set of graphs, if there is a polynomial q with ρ(H) ≤ q(ω(H)) for all induced subgraphs H of the members, then α-ρ is bounded on the members. [1] considers classes closed under isomorphism, and asks for an equivalence and for a bound on all induced subgraphs. For a set of graphs in Lean, take the class of all graphs isomorphic to its members; the same polynomial works for it, since isomorphisms preserve ρ, α-ρ and ω. Every ρ that is weakly awesome in the sense of [1] has the property in Lean, so the negation in Lean gives the negation in [1].
- The polynomials have natural coefficients. This is no restriction: on the natural numbers every real polynomial is at most one with natural coefficients.

## What is proved

| Report | Lean | Statement |
|---|---|---|
| step 4: χ(H) ≤ ω(H)² | `chi_le` | for all k and all induced subgraphs H of `W k` |
| α-ρ(W_k) ≥ (5/4)^(k/2) | `alpha_ge` | `√((5 / 4) ^ k) ≤ ρ.alpha (W k)` for all k and all ρ with `IsChi ρ`; `alpha_ge_nat` is the same in natural numbers |
| Theorem 1, first sentence | `not_weaklyAwesome` | `IsChi ρ` implies `¬ IsWeaklyAwesome ρ` |
| not in the report | `exists_isChi` | there is a ρ with `IsChi ρ`, so the theorem is not empty |

**Not formalized:** the remarks of Section 3, the values ω(W_k) = α(W_k) = 2^k (only α(W_k) ≤ 2^k is proved, as `indep_card`), and the computations. That the definitions agree with those of [1] is a matter of reading, not of proof.

## Where the proof differs from the report

- *Step 1.* `exists_set` gives directly a set X with at least ρ(G) elements and α(G[X]) ≤ α-ρ(G). The number ψ is not defined.
- *Step 3.* `weighted` gives sets of colours for the five vertices, by induction on the number M of colours. The case with a weight 0 is done by cases (`step_zero`) and not with perfect graphs.
- *Step 4.* The induction (`Quad`) is on the statement that every set X of vertices contains a clique K such that X has a colouring with |K|² colours.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that imports some modules of Mathlib. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean ChiAwesome.lean
```

It should print no errors and no warnings, only the output of `#print axioms` for four theorems. On an Apple M4 Max this took about 8 seconds and 3.3 GB of memory.

`SHA256SUMS` lists the checksums of the files in this folder.
