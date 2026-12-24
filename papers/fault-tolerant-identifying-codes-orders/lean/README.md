# Lean proof of Theorem 1 (a), Lemma 5 and Theorem 2

`FaultTolerantCodes.lean` is a Lean 4 proof of three results of the report (`../paper.md`). Theorem 1 (a): in a graph with n vertices and maximum degree at most d, every redundant, error-detecting or error-correcting identifying code has at least F(d,n) vertices. Lemma 5: the gluing. Theorem 2: the minimum size of a code over all cubic graphs with n vertices, in its main rows. The file also contains the bounds s ≥ pn/q of [B, Theorem 1] that Theorem 1 (a) refines. It has no `sorry`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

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

Theorem 2 is described in its own section below. Theorem 1 (b), Theorem 3 (d = 4, 5) and the column "Small n" of Theorem 2 are not formalized, except that no cubic graph with 4 vertices has a code.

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

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that only imports `Mathlib`. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean FaultTolerantCodes.lean
```

It should print no errors, only two warnings about unused variable names, and the output of `#print axioms`. On an Apple M4 Max this took about 78 seconds and 7 GB of memory. Most of the time goes into the checks of the 39 graphs, and most of the memory into loading Mathlib. The option `Elab.async false` at the start of the file keeps the memory at this level.

`SHA256SUMS` lists the checksums of the files in this folder.
