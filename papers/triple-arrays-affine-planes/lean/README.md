# Lean proof: triple arrays of size (q + 1) × q² from the affine plane AG(2, q)

`AffineTripleArray.lean` is a Lean 4 file for [the report](../paper.md) (AMR-2026-183). It proves Theorem 1 and Corollary 2 of the report for every prime power q > 2, even and odd: Conjecture 9.1 of Gordeev and Öhman [GÖ].

The file has no `sorry` and no `native_decide`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file). No result from the literature is assumed.

**Who wrote it.** Anthropic Claude wrote the file. The construction for q = 2^m ≥ 8 and its proof are due to OpenAI Codex ([ANS-992](../../../reviews/ANS-992-codex-attack-triplearray-evenq.md)). The table for q = 4 was found by Anthropic Claude with a SAT solver. The result for odd q is due to Bagchi and Bagchi (see the report). **Review status.** Another instance of Claude compiled the file again on its own (exit status 0, no warnings, the same axioms, 49 seconds). A second AI system (OpenAI Codex, [ANS-1024](../../../reviews/ANS-1024-codex-lean-fidelity-183.md)) reviewed whether the definitions and the statements are faithful to the report and to [GÖ] and found all of them adequate. It did not run Lean. Its two remarks on the scope are included below; these changes were not reviewed again. As Codex also found the construction for q ≥ 8, this review is not independent for that part. No human has checked anything here. Novelty is not claimed.

[GÖ] A. Gordeev, L.-D. Öhman, *Resolvable triple arrays*, arXiv:2512.08681v2.

## Definitions

The definitions were compared with the TeX source of [GÖ] (version 2): Definition 2.5, Problems 8.7 and 8.10 and Conjecture 9.1. `F` is a field; in the results it is finite.

| Report and [GÖ] | Lean |
|---|---|
| the points of AG(2, q) | `F × F` |
| the q + 1 parallel classes | `Option F`: `some m` is the class of the lines y = mx + b, and `none` (written ∞ in the report) the class of the lines x = b |
| the line of the class i through the point p | the pair of i and `lineOf i p`, which is the number b in the equation of the line |
| a solution of Problem 8.7 | `IsSolution σ`; `σ p` is a permutation of `Option F` for each point p |
| the vertices v_ip and w_i of Problem 8.10 | `Vertex F` with `Vertex.v i p` and `Vertex.w i` |
| the edges of Problem 8.10 | `edges F`, a set of sets of vertices |
| a partition into q + 1 parts that meet every edge in exactly one vertex | `IsPartition part`; `part z` is the number of the part of the vertex z |
| triple array: binary, equireplicate, (RC), (RR), (CC) | `IsTripleArray T`; the rows, columns and symbols are the elements of finite types |

The definition `IsTripleArray` also allows arrays without rows or columns. In all results below the numbers of rows, columns and symbols are positive.

## What is proved

| Report | Lean | Statement |
|---|---|---|
| Theorem 1 | `theorem_1` | for every finite field F with more than two elements, Problem 8.7 has a solution for the affine plane over F |
| Corollary 2, Problem 8.10 | `corollary_2_hypergraph` | for the same fields, Problem 8.10 has a solution |
| Corollary 2, triple arrays | `corollary_2_array` | for every prime power q > 2 there is a triple array with q + 1 rows, q² columns and q(q + 1) symbols |
| Section 5, the array | `array_isTripleArray` | every solution of Problem 8.7 for a finite field gives a triple array |
| Section 1, the case q = 2 | `no_solution_two` | for the field with two elements, Problem 8.7 has no solution; this is a control of the definition. [GÖ] use this in the proof of Corollary 8.9, that there is no triple array with 3 rows, 4 columns and 6 symbols. The reduction of that corollary to Problem 8.7 is not formalized |

| Step of the proof | Lean |
|---|---|
| Section 2: formula (1) gives permutations without fixed points | `tauFun`, `tauFun_injective`, `tauFun_ne` |
| Section 2: the marks | `mark`, `mark_ne`, `mark_injective`, `mark_zero`, `mark_some` |
| Section 2: the lines y = ix + b with i ≠ 0 | `tauFun_injective_left`, `mark_transfer` |
| Section 2: conclusion | `even_solution` |
| Section 2: the choice of a | `exists_a` |
| Section 3: the first table and its two conditions | `tabA`, `tabB`, `tab_injective`, `tab_ne`, `tab_none`, `tab_some`, `four_solution` |
| Section 4 | `oddFun`, `odd_solution` |
| Section 5: a line of the class i takes every value s ≠ i | `IsSolution.exists_eq` |
| Section 5: the hypergraph | `IsSolution.partition` |
| Section 5: the rows and columns of the array | `array`, `mem_rowSet`, `mem_colSet`, `exists_class` |

**Not formalized in this file.** Remark 3, the second table of Section 3, the identification of the odd case with the array of Bagchi and Bagchi, and the computations of Section 6. In `corollary_2_array` only the existence of the array is stated.

## Where the proof differs from the report

- *Lines y = ix + b with i ≠ 0, even q.* The report shows that the set X of the exchanged points is a union of cycles of f. The Lean proof compares two points of the line: if they have the same value and one of them marks i, then the other one also marks i (`mark_transfer`).
- *Lines, odd q.* The same comparison of two points replaces the argument that the second case exchanges two values.
- *The choice of a.* It is made for every even q > 4.
- *q = 4.* The conditions on the table are checked over all cases (`decide +kernel`), with tables for the addition and multiplication of the field, and then carried over to every field with four elements.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that imports Mathlib. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean AffineTripleArray.lean
```

It should print no errors and no warnings, only the output of `#print axioms` for 5 theorems. On an Apple M4 Max this took 45 seconds and 6.2 GB of memory.

The output of our run is in `output/AffineTripleArray.out`. `SHA256SUMS` lists the checksums of the files in this folder.
