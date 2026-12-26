# Lean proof: degeneracy and symmetric difference are not weakly awesome, and a weakly awesome hyperparameter that is not awesome

`Awesome.lean` is a Lean 4 proof of Theorem 1, Corollary 2, Lemma 3, Theorems 4 and 5 and the conclusions of Section 4.3 (κ is weakly awesome and not awesome) of [the report](../paper.md).

The file has no `sorry` and no `native_decide`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

**Who wrote it.** Anthropic Claude wrote the file. It follows the proofs of the report; the construction of the graph in Theorem 1 and the example of Section 4.3 are due to OpenAI Codex. **Review status.** The file was compiled by the instance of Claude that wrote it and again by another instance of Claude (exit code 0, no warnings, the three axioms above). OpenAI Codex compared the definitions and theorems with the report and with [1], in two parts ([ANS-840](../../../reviews/ANS-840-codex-lean-fidelity-awesome.md) for an earlier version without Theorem 5 and Section 4.3, [ANS-842](../../../reviews/ANS-842-codex-lean-fidelity-awesome2.md) for these additions; no line was deleted in between). It found them adequate and did not run Lean. Some explanations in this README were corrected afterwards and not reviewed again; `Awesome.lean` is the reviewed file, unchanged. No human has checked anything here. Novelty is not claimed.

## Definitions

[1] is the paper of Bešter Štorgel, Dallard, Lozin, Milanič and Zamaraev, as in the report.

| Report | Lean |
|---|---|
| finite simple graph, possibly null | `FinGraph`: a finite type of vertices (in `Type`) and a `SimpleGraph` of Mathlib on it |
| G[S], ω, α(G[X]) | `G.ind S`, `G.omega` and `G.alphaOn X`, with `cliqueNum` and `indepNum` of Mathlib |
| hypergraph over G | an element of `Set (Finset G.V)` that is non-empty |
| basic hyperparameter (card, opt, F) | `Hyper`: `opt` is `minmax` or `maxmin`; `F G` is a non-empty family of non-empty sets of vertex sets; isomorphisms preserve it |
| ρ(G), α-ρ(G) | `ρ.value G`, `ρ.alpha G` |
| clique-bounded ρ with the function f | `CliqueBounded ρ 𝒢 f`: ρ(H) ≤ f(ω(H)) for all induced subgraphs H of the members of 𝒢 |
| awesome, weakly awesome | `IsAwesome ρ`, `IsWeaklyAwesome ρ` |
| degeneracy, symmetric difference | `dgn`, `sd`: the hyperparameterisations of Section 1 of the report, with the family {{∅}} for the null graph (`dgn`) and for graphs with at most one vertex (`sd`) |
| the parameter σ of Section 4.1 | `sigma`, with `small G` for the set 𝒮_G |
| bad graph, 𝓜_J and τ of Section 4.2 | `Bad`, `hit G J`, `tau` |
| inheritable, strongly inheritable (for opt = maxmin) | `IsInheritable`, `IsStronglyInheritable`; G − S is `G.ind (univ \ S)` |
| the graph F_t and κ of Section 4.3 | `copies (2 ^ (t - 1)) t`, `kappa`, with `full G` for the hypergraph |

- The family `F G` is finite because G is finite, so this is not a separate condition. The maxima and minima are written as `sSup` and `sInf` of non-empty finite sets of natural numbers, where they are attained.
- The field `iso` asks that an isomorphism from G to G' maps `F G` into `F G'`. With the inverse isomorphism this gives equality.
- In `IsWeaklyAwesome` the polynomials have natural coefficients. This is no restriction: on the natural numbers every real polynomial is at most one with natural coefficients.
- In [1] a class has bounded α-ρ if the values on all induced subgraphs of its members are bounded, and classes are closed under isomorphism. `IsAwesome` and `IsWeaklyAwesome` bound only the members, for arbitrary sets of graphs. The notions are the same: apply them to the set of all graphs isomorphic to induced subgraphs of members.
- [1] defines awesome and weakly awesome by an equivalence. The other direction always holds [1, Proposition 3.4], so one implication is used here.
- As in the report, the statements on the symmetric difference are about this hyperparameterisation. It is our choice; [1] does not write one down.

## What is proved

| Report | Lean | Statement |
|---|---|---|
| Theorem 1 | `exists_graph` | for every k there is G with α-dgn(G) ≥ k and α-sd(G) ≥ k − 2, such that dgn(H) ≤ 2ω(H) and sd(H) ≤ 4ω(H) for all induced subgraphs H (k − 2 is 0 for k ≤ 2) |
| Corollary 2 | `dgn_not_weaklyAwesome`, `sd_not_weaklyAwesome`, `dgn_not_awesome`, `sd_not_awesome` | neither parameter is weakly awesome or awesome |
| Lemma 3 | `sigma_value` | σ(G) = min(\|V(G)\|, 2^ω(G)) |
| Theorem 4 | `sigma_weaklyAwesome`, `sigma_not_awesome`, `exists_weaklyAwesome_not_awesome` | σ is a basic hyperparameter that is weakly awesome and not awesome |
| Theorem 5 | `tau_mono`, `tau_stronglyInheritable`, `tau_inheritable`, `tau_weaklyAwesome`, `tau_not_awesome` | τ is monotone (τ(G[S]) ≤ τ(G[T]) for S ⊆ T), strongly inheritable, inheritable, weakly awesome, and not awesome |
| Section 4.3 | `kappa_weaklyAwesome`, `kappa_not_awesome` | κ is weakly awesome and not awesome |

**Not formalized:** the remark that σ is not inheritable, the monotonicity of σ as a separate statement (it follows from `sigma_value`), the formulas for κ and α-κ in terms of T and their monotonicity, the lemma [1, Lemma 5.14] that strongly inheritable implies inheritable (`tau_inheritable` is proved directly), the converse implications [1, Proposition 3.4], and the first, random construction. That the definitions agree with those of [1] is a matter of reading, not of proof.

## Where the proof differs from the report

- *The graph Q.* The report uses the group generated by the involutions s_i. The Lean proof uses the group of all permutations of the set W of words, so Q may have more components.
- *A vertex of degree at most one.* The report uses that Q[S] has no cycle. The Lean proof does not define cycles. If every vertex of S had two neighbours in S, there would be an endless walk in S that never turns back, and two of its first |S| + 1 vertices would be equal. This gives a non-empty word of length at most L whose product is the identity.
- *Theorem 4, weakly awesome.* The bound a ≤ q(t + 1) is compared with 2^(t−1) < a, and not solved for a.
- *Theorem 5, weakly awesome.* The report deletes all but k − 1 vertices from each large component of H. The Lean proof takes a largest subset K of V(H) without a clique of k vertices instead. Then every vertex of V(H) \ K lies in a clique of H with k vertices. The number k is fixed in advance, large enough for the polynomial, so the bound is not solved for a.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that imports some modules of Mathlib. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean Awesome.lean
```

It should print no errors and no warnings, only the output of `#print axioms` for eleven theorems. On an Apple M4 Max this took about 5 seconds and 3.2 GB of memory.

`SHA256SUMS` lists the checksums of the files in this folder.
