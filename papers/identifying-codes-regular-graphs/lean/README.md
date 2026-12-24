# Lean proof of the lower bounds for identifying codes and locating-dominating sets in regular graphs

`IdCodes.lean` is a Lean 4 proof of the lower bounds in the report on identifying codes and locating-dominating sets in regular graphs (Section 2 of the report and the lower bounds of Corollary 2). For every d-regular graph with n vertices and every code S of size s, it proves the inequalities of Theorem 1, including the exclusion of the values of s for locating-dominating sets. So ID(d, n) and LD(d, n) are at least the values given in Theorem 1.

The upper bounds (the constructions of Sections 3 to 5 and the computations of Section 6) are not formalized.

The file has no `sorry`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

## Definitions and their counterparts in the report

Graphs are Mathlib's `SimpleGraph V` on a finite type `V`, with decidable adjacency. They are finite and simple and need not be connected, as in the report. n is `Fintype.card V`.

| Report (Section 1) | Lean |
|---|---|
| closed neighbourhood N[v] | `cnbhd G v = insert v (G.neighborFinset v)` |
| open neighbourhood N(v) | `G.neighborFinset v` (Mathlib) |
| d-regular | `G.IsRegularOfDegree d` (Mathlib: every vertex has degree d) |
| identifying code (ID): the sets N[v] ∩ S are nonempty and distinct for all v | `IsID G S`: `(∀ v, (cnbhd G v ∩ S).Nonempty) ∧ ∀ u v, cnbhd G u ∩ S = cnbhd G v ∩ S → u = v` |
| locating-dominating set (LD): the sets N(v) ∩ S are nonempty and distinct for all v ∉ S | `IsLD G S`: the same for `G.neighborFinset v ∩ S` and `v ∉ S` |
| ID(d, n), LD(d, n): the minimum size over all d-regular graphs with n vertices | `IDmin d n`, `LDmin d n`: `sInf` of `IDsizes d n`, `LDsizes d n`, the sets of sizes of codes of d-regular graphs on `Fin n` |
| w(s, m): the minimum of \|A_1\| + … + \|A_m\| over m distinct nonempty subsets of a set with s elements; ∞ if m > 2^s − 1, and w(s, 0) = 0 | `w s m : ℕ∞`: the `sInf` of the total sizes of families of m distinct nonempty subsets of `Fin s` (a `Finset` of `Finset`s, so the sets are distinct). The `sInf` of the empty set is `⊤` = ∞, and the empty family gives w(s, 0) = 0 |
| D = n − 1 − d, the degree of the complement Γ | `Fintype.card V - 1 - d` (Mathlib's `IsRegularOfDegree.compl`) |
| the trace N_Γ(v) ∩ S | `Gᶜ.neighborFinset v ∩ S` |

## What is proved

| Lean | Statement |
|---|---|
| `IdCodes.ID_sparse` | For an identifying code S of a d-regular graph: w(s, n) ≤ (d + 1) s. |
| `IdCodes.ID_dense` | For an identifying code: w(s, n − 1) ≤ D s. |
| `IdCodes.ID_none` | For D = 0 and n ≥ 2 there is no identifying code. |
| `IdCodes.LD_sparse` | For a locating-dominating set: w(s, n − s) ≤ d s. |
| `IdCodes.LD_dense` | For a locating-dominating set: n − s ≤ 2^s − 1 and w(s, n − s − 1) ≤ D s. |
| `IdCodes.LD_excl_sparse` | If n − s = 2^s − 1 and s ≥ 2, then d s is even. |
| `IdCodes.LD_excl_dense` | If n − s = 2^s − 1 and s ≥ 2, then (D + 1) s is even. |
| `IdCodes.IDmin_sparse`, `IdCodes.IDmin_dense` | Theorem 1, lower bounds for ID: if d-regular graphs with n vertices have identifying codes, then ID(d, n) ≥ the least s with w(s, n) ≤ (d + 1) s, and ID(d, n) ≥ the least s with w(s, n − 1) ≤ D s. |
| `IdCodes.IDsizes_D0` | Theorem 1: no identifying code exists if D = 0 (for n ≥ 2). |
| `IdCodes.LDmin_sparse` | Theorem 1, lower bound for LD in the sparse form: LD(d, n) ≥ the least s with w(s, n − s) ≤ d s that is admitted; not admitted are the s with n − s = 2^s − 1, s ≥ 3 odd and d odd. |
| `IdCodes.LDmin_dense` | Theorem 1, lower bound for LD in the dense form: LD(d, n) ≥ the least admitted s with n − s ≤ 2^s − 1 and w(s, n − s − 1) ≤ D s; not admitted are the s with n − s = 2^s − 1, s ≥ 3 odd and D even. |
| `IdCodes.cor2_ID` | Corollary 2, lower bound: ID(d, n) ≥ ⌈2n/(d + 2)⌉, written `(2 * n + d + 1) / (d + 2) ≤ IDmin d n`. |
| `IdCodes.cor2_LD` | Corollary 2, lower bound: LD(d, n) ≥ ⌈2n/(d + 3)⌉, written `(2 * n + d + 2) / (d + 3) ≤ LDmin d n`. |
| `IdCodes.w_lower` | w(s, m) ≥ 2m − s, in the form: w(s, m) ≤ B implies 2m ≤ B + s. |

## Remarks on the statements

**Both forms for every d.** The report uses the first inequality in the sparse case 2d ≤ n − 1 and the second in the dense case 2d ≥ n. Both are valid for every d, and the Lean theorems are stated without the case distinction. The restriction to 3 ≤ d ≤ n − 1 with nd even is not needed for the lower bounds.

**Minima.** `IDmin_*` and `LDmin_*` assume that some d-regular graph with n vertices has a code of the kind, so that the minimum exists. In the report the minimum is over all graphs and all sets, as here. The proofs show that the size of every code satisfies the conditions; the bound on the minimum follows. The `sInf` of a set of natural numbers is its least element.

**Excluded values.** The report excludes n = 2^s + s − 1 with s ≥ 3 odd. For s ≤ n this is the same as n − s = 2^s − 1, which is the form in Lean. The parity statements `LD_excl_sparse` and `LD_excl_dense` hold for all s ≥ 2. For odd s they give the exclusion, since (D + 1) s is odd when D is even and d s is odd when d is odd.

**Natural numbers.** All statements are about natural numbers. n − s is not truncated, since S is a set of vertices (s ≤ n). D = n − 1 − d is not truncated for n ≥ 1, since every degree of a graph with n vertices is at most n − 1. 2^s − 1 is not truncated. The only possible truncation is n − s − 1 when s = n (all vertices in S). There the expression in the report is not defined, and the Lean statement reads w(s, 0) ≤ D s, which is true and says nothing. The exclusions concern n − s = 2^s − 1 ≥ 1, so s < n.

## The proofs

As in Section 2 of the report. The sets N[v] ∩ S (or N(v) ∩ S for v ∉ S) form a family of distinct nonempty subsets of S, and the total size is computed by double counting (`sum_nbhd`, `sum_cnbhd`). Any such family gives an upper bound for w (`w_le_family`); the subsets of S are carried to subsets of `Fin s` by a bijection. In the dense case the traces are used, by N[v] ∩ S = S \ (N_Γ(v) ∩ S) (`cnbhd_eq_sdiff`). One of the traces may be empty, and it is dropped (`w_le_family'`). For the excluded values all nonempty subsets of S (or all subsets other than S) occur, and their total size is s 2^(s−1) (`two_sum_powerset`). The number of incidences inside S is even, by the handshake lemma for the graph induced on S (`even_sum_inner`). For Corollary 2 at most s of the sets are singletons (`two_card_le`).

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that imports Mathlib. To check it, build Mathlib at the commit above (for example with `lake exe cache get` in a Mathlib checkout), set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies, and run `lean IdCodes.lean`. It should print no errors, only linter warnings and the output of `#print axioms`. On an Apple M4 Max this took about 13 seconds and 5.8 GB of memory, most of it for loading Mathlib.
