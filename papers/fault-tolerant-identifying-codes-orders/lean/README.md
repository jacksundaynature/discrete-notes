# Lean proof of Theorem 1 (a), Lemma 5 and Theorems 2 and 3

`FaultTolerantCodes.lean` is a Lean 4 proof of three results of the report (`../paper.md`). Theorem 1 (a): in a graph with n vertices and maximum degree at most d, every redundant, error-detecting or error-correcting identifying code has at least F(d,n) vertices. Lemma 5: the gluing. Theorem 2: the minimum size of a code over all cubic graphs with n vertices, in its main rows. Theorem 3: the same for d = 4 and d = 5. The file also contains the bounds s ≥ pn/q of [B, Theorem 1] that Theorem 1 (a) refines. It has no `sorry`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

## What is proved

The slack δ = qs − pn is an integer difference (`ℤ`). n is *exceptional* if δ₀ = qs₀ − pn takes one of the values in the table of Section 1, where s₀ = ⌈pn/q⌉.

| Theorem | Statement |
|---|---|
| `FTCodes.red_bound`, `det_bound`, `err_bound` | [B, Theorem 1]: `4n ≤ (2d+1)s`, `18n ≤ (6d+7)s`, `15n ≤ (5d+3)s`. |
| `FTCodes.red_slack_ne_one` | RED:IC, d odd: the slack `(2d+1)s − 4n` is not 1. |
| `FTCodes.red_slack_ne_three` | RED:IC, d = 3: the slack `7s − 4n` is not 3. |
| `FTCodes.det_slack_ne_one` | DET:IC: the slack `(6d+7)s − 18n` is not 1. |
| `FTCodes.err_slack_ne` | ERR:IC: the slack `(5d+3)s − 15n` is neither 1 nor 3. |
| `FTCodes.red_F_odd`, `red_F_three`, `det_F`, `err_F` | Theorem 1 (a): if s₀ is a natural number such that `q s₀ − p n` is one of the exceptional values above, then every code has at least s₀ + 1 vertices. |

A natural number s₀ with `q s₀ − p n` exceptional satisfies 0 ≤ q s₀ − p n < q, so s₀ = ⌈pn/q⌉. Together with the bounds of [B], this is the statement s ≥ F(d,n). The hypothesis d ≥ 3 of Theorem 1 is not needed, except that `err_F` assumes d ≥ 1. (For d = 0, n = 0 and s₀ = 1, the empty code would contradict it.)

Theorems 2 and 3 are described in their own sections below. Theorem 1 (b) is not formalized. Of the column "Small n" of Theorem 2, the file proves the statements for n = 4 and n = 6 (see below), but not the value 7 for DET:IC and n = 8.

## Definitions

| Report (Section 1) | Lean |
|---|---|
| finite simple graph, n = \|V\| | `G : SimpleGraph V`, `Fintype.card V` |
| maximum degree at most d | `∀ v, G.degree v ≤ d` |
| N[v] | `N G v := insert v (G.neighborFinset v)` |
| detectors S, s = \|S\| | `S : Finset V`, `S.card` |
| N_S[v] = N[v] ∩ S, x_v = \|N_S[v]\| | `I G S v`, `X G S v` |
| RED:IC, DET:IC, ERR:IC | `IsRED`, `IsDET`, `IsERR` (the characterizations of Section 1) |
| subgraph H induced by S | `Hs G S`; the neighbours of u in H are `nb G S u` |

## The proofs

Lemma 4 of the report writes the slack as a sum of nonnegative terms. The file proves only the parts that Section 3 uses, and none of them uses the components of H.

- DET:IC (`det_slack`): δ ≥ 3(s − 2n₂) and 2n₂ ≤ s. Since δ ≡ s (mod 2), δ = 1 would make s odd, so s − 2n₂ ≥ 1 and δ ≥ 3. This is the argument of Section 3.
- ERR:IC (`err_slack`): δ = 5Y + Z with Y, Z ≥ 0 and Z = 10\|E(H)\| − 12s even (by the handshake lemma in H). So δ is not 1 or 3.
- RED:IC (`red_slack`): F = 4\|E(H)\| − 3s satisfies 0 ≤ F ≤ δ and δ ≡ F (mod 2). Then δ ≡ (2d+1)s and F ≡ s (mod 4). For odd d and δ = 1 this gives a contradiction, and for d = 3 and δ = 3 it leaves only F = 1.
- **The case F = 1 for maximum degree at most 3 is proved differently** (`red_F_ne_one`). Section 3 identifies a component that is a tree with 5 vertices and examines the possible trees. The file uses a local discharging instead. Each detector u starts with the charge 2x_u − 5, so the sum of the charges is F. Each detector with x = 2 receives 1 from its only neighbour in H. All final charges are nonnegative. If F = 1, one detector has final charge 1 and all others have final charge 0. A detector with final charge 1 and x_u ≤ 4 has a neighbour w with x_w ≠ 2, and w would need final charge 0. This is impossible, because w has the neighbour u with x_u ≠ 2.

## Theorem 2 and Lemma 5

| Theorem | Statement |
|---|---|
| `FTCodes.amr058_theorem2` | For even n, the minimum size of a code over all cubic graphs with n vertices is `vRED n` for n ≥ 8, `vDET n` for n ≥ 10 and `vERR n` for n ≥ 8, and a connected graph attains it (`MinIs`). In addition, no cubic graph with 4 vertices has a code of any of the three kinds. |
| `FTCodes.glue_code`, `glue_degree`, `glue_connected` | Lemma 5. |
| `FTCodes.Good.add` | The gluing step used in Section 4. |

Here `vRED n = ⌈4n/7⌉`, plus 1 if n ≡ 8 or 12 (mod 14); `vDET n = ⌈18n/25⌉`, plus 1 if n ≡ 18 (mod 50); and `vERR n = ⌈5n/6⌉`. These are the values in the table of Theorem 2. `MinIs κ n v` says two things: some connected cubic graph with n vertices has a code of kind κ with v vertices, and every code of kind κ in a cubic graph with n vertices has at least v vertices.

- The lower bounds are Theorem 1 (a) with d = 3.
- `Kind` describes the three kinds of codes by one condition on |A|, |B| and |A ∩ B| for the sets A, B of two vertices. `isRED_iff`, `isDET_iff` and `isERR_iff` prove that this agrees with `IsRED`, `IsDET` and `IsERR`. Lemma 5 is proved once for all three kinds.
- **One hypothesis differs from Section 4.** For the induction, `Good` also requires that the edge x₁y₁ of the first graph is not a bridge. Then the new edge x₁y₂ is again not a bridge, and the step can be repeated. All graphs used here have such an edge.
- The constructions use 39 graphs of `data/graphs.json` with d = 3, with detectors 0, …, s − 1 as in the data. For RED:IC they have n = 8, …, 20; for DET:IC n = 10, …, 60; for ERR:IC n = 8, …, 18. The graphs with slack 0 that are glued on are those with 14 (RED:IC), 50 (DET:IC) and 12 (ERR:IC) vertices. As in Section 4, the graph for DET:IC with n = 10 is used only for n = 10.
- For each graph, the file checks the following with `decide +kernel` (no `native_decide`): the adjacency lists are symmetric and loopless, the graph is cubic, the set is a code of the given size, the chosen edge xy has x ∉ S and y ∈ S (and |N_S[x]| ≥ 3 for DET:IC), and a spanning tree of G − xy given by parents and depths is valid. The adjacency lists and the spanning trees were computed from the data. The file does not compare the adjacency lists with the edge lists of `data/graphs.json`, but the theorem does not depend on which graphs are used.

## Theorem 3

`FTCodes.amr058_theorem3` states `MinIs κ d n F(d,n)` for every case in the table of Theorem 3. For d = 5 only even n are covered.

| d | RED:IC | DET:IC | ERR:IC |
|---|---|---|---|
| 4 | n ≥ 11, `vR4` | n ≥ 11, `vD4` | n ≥ 13 and n = 10, 11, `vE4` |
| 5 | n ≥ 14, `vR5` | n ≥ 20, `vD5` | n ≥ 16 and n = 12, `vE5` |

The functions `vR4`, …, `vE5` are F(d,n): s₀ = ⌈pn/q⌉, plus 1 if q s₀ − p n is one of the exceptional values of Section 1. The lower bounds come from Theorem 1 (a). The constructions use the same gluing induction as for Theorem 2, with the graphs of slack 0 from the table of Section 4 (18, 31, 23 vertices for d = 4; 22, 74, 28 for d = 5). The base graphs are the first N values of n, together with the additional values n = 10, 11 (d = 4) and n = 12 (d = 5) for ERR:IC; 137 graphs of `data/graphs.json` in all. Each of them has an edge as in Lemma 5 that is not a bridge.

For these larger graphs the code is checked differently. `Jl` computes the sets N_S[u] as finite sets of natural numbers directly from the adjacency lists. `code_of_lists` proves that it suffices to check the condition on these sets. The check is split into chunks of vertices (`forall_lt_of_chunks`), one declaration per chunk, so that no single kernel check needs much memory. Regularity, the edge for Lemma 5 and the spanning tree are checked with `decide +kernel` as for Theorem 2.

## The column "Small n" of Theorem 2

`FTCodes.amr058_theorem2_small` proves three statements about cubic graphs:

- for RED:IC and n = 6, the minimum is 6 (`MinIs kRED 3 6 6`);
- no cubic graph with 4 or 6 vertices has a DET:IC or an ERR:IC;
- no cubic graph with 4 vertices has a RED:IC.

A graph with 4 vertices that is cubic is K₄, so all sets N_S[v] coincide (`no_code_four`). For 6 vertices, `small_six` checks all graphs on `Fin 6`, which it encodes by the 15 bits of their edges (`ofMask`). It checks the property `Q6 m` for all m < 2¹⁵ with `decide +kernel`, in 128 chunks: if `ofMask m` is cubic, it has no DET:IC and no ERR:IC, and every RED:IC has 6 elements. `adj_maskR` shows that every graph on `Fin 6` is of the form `ofMask m`, and `code_equiv` shows that codes are preserved by isomorphisms. A graph with 6 vertices on any type is then transported to `Fin 6`. The example for RED:IC is K₃,₃ with the whole vertex set (`K33`). The statement "no code for n ≤ 6" is read as n = 4, 6: no graph with 1, 2, 3 or 5 vertices is cubic, and on the empty vertex set the empty set satisfies all conditions vacuously.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that only imports `Mathlib`. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean FaultTolerantCodes.lean
```

It should print no errors, only two warnings about unused variable names, and the output of `#print axioms`. On an Apple M4 Max this took about 6 minutes and 7.2 GB of memory. Most of the time goes into the checks of the 176 graphs and of the graphs with 6 vertices, and most of the memory into loading Mathlib. The option `Elab.async false` at the start of the file keeps the memory at this level.

`SHA256SUMS` lists the checksums of the files in this folder.
