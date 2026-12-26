# Lean proof: C₂(G) increases α-treewidth, α-pathwidth and α-treedepth by exactly one

`AlphaWidths.lean` is a Lean 4 proof of Lemma 3 and of Theorem 1 of [the report](../paper.md).

The file has no `sorry` and no `native_decide`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

**Who wrote it.** OpenAI Codex wrote a draft of the α-treewidth part without running Lean. Anthropic Claude corrected it, added the α-pathwidth and the α-treedepth, and compiled the file. **Review status.** The file was compiled by the instance of Claude that finished it and again by another instance of Claude (exit code 0, no warnings, the three axioms above). OpenAI Codex compared the definitions and the four theorems with the report and with the source of the question ([ANS-810](../../../reviews/ANS-810-codex-alpha-widths-lean.md)) and found them adequate; it did not run Lean. This review is not fully independent, because the α-treewidth part started from a draft by Codex. The review asked for changes to explanations only; they were made in this file and in the report and not reviewed again. `AlphaWidths.lean` is the reviewed file, unchanged. No human has checked anything here. Novelty is not claimed.

## Definitions

| Report | Lean |
|---|---|
| graph G on V | `G : SimpleGraph V` with `V : Type`; in the three width equalities V is finite and non-empty; `lemma3` assumes neither |
| independent set | `Independent G I` for a finite set `I`; `independent_iff` shows that this is `IsIndepSet` of Mathlib |
| C₂(G) | `C2 G` on `V ⊕ (Unit ⊕ (V × Bool))`: the vertices `old v`, `apex` (the vertex w) and `aux v i` (the vertices x_v^1, x_v^2) |
| tree decomposition | `TreeDecomposition G N`: a graph on the nodes `N` that is a tree (`IsTree` of Mathlib) and a bag for each node; every vertex and every edge lies in a bag; two nodes whose bags contain v are joined by a walk through such nodes |
| α-tw(G) | `alphaTw G`: the least k for which some tree decomposition with finitely many nodes has at most k elements in each independent subset of a bag |
| path decomposition, α-pathwidth | `PathDecomposition G (Fin n)`: bags in a linear order, those that contain v are consecutive; `alphaPw G`. `PathDecomposition.toTree` shows that for 0 < n this is a tree decomposition whose tree is a path; n > 0 holds whenever the graph has a vertex |
| treedepth decomposition, α-treedepth | `TreedepthDecomposition G`: the order "is equal to or an ancestor of" of a rooted forest on V, that is, a partial order in which the elements below each element form a chain; the ends of every edge are comparable. `alphaTd G` is the least k for which, for some decomposition and all y, each independent set of ancestors of y (with y) has at most k elements |

- Mathlib has no tree decompositions at the commit below, so they are defined here.
- For the treedepth the report uses the root-to-leaf paths. The path from a root to a vertex y is part of a root-to-leaf path, so the condition for all y is the same.
- `Type` instead of a general universe is no restriction for finite graphs, up to isomorphism.

## What is proved

| Report | Lean | Statement |
|---|---|---|
| Lemma 3 | `lemma3` | if a bag contains k independent vertices of G, some bag contains k + 1 independent vertices of C₂(G); the case k = 0 is included, and the tree may be infinite |
| Theorem 1 | `alphaTw_C2` | `alphaTw (C2 G) = alphaTw G + 1` |
| Theorem 1 | `alphaPw_C2` | `alphaPw (C2 G) = alphaPw G + 1` |
| Theorem 1 | `alphaTd_C2` | `alphaTd (C2 G) = alphaTd G + 1` |
| 3n + 1 vertices | `card_CVertex` | `Fintype.card (CVertex V) = 3 * Fintype.card V + 1` |

**Not formalized:** Theorem 2 (one path instead of two), the number of edges, the running time, and the remarks in Section 5.

## Where the proof differs from the report

- *Pathwidth, upper bound.* The report inserts one new bag for each x_v^i. The Lean proof repeats every bag of the decomposition 2n times and puts x_v^i into one copy of one bag that contains v.
- *Treedepth, lower bound.* The report uses the proof of this file. The draft of the report that was reviewed used Lemma 3 for the tree decomposition of a rooted forest instead. The proof: let I be a set of k independent vertices of G on a root-to-leaf path, and let v be the one farthest from the root. If w is comparable to v, then I and w lie on a root-to-leaf path. Otherwise x_v^1 and x_v^2, which are comparable to v and to w, must both be ancestors of v, and they replace v.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that imports some modules of Mathlib. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean AlphaWidths.lean
```

It should print no errors and no warnings, only the output of `#print axioms` for four theorems. On an Apple M4 Max this took about 5 seconds and 3.1 GB of memory.

`SHA256SUMS` lists the checksums of the files in this folder.
