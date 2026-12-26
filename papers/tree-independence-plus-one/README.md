# AMR-2026-100: status and reproduction

*A linear-time graph transformation that increases the tree-independence number by exactly one* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed. No human has checked any proof, computation or citation.

Add a new vertex w to a graph G and join w to every vertex of G by two paths of length two. This increases the α-treewidth (tree-independence number), the α-pathwidth and the α-treedepth by exactly one. It answers Question 6.4 of Bešter Štorgel, Dallard, Lozin, Milanič and Zamaraev, *Awesome graph parameters* (arXiv:2511.05285v3). Novelty is not claimed; Section 5 of the paper says what was searched.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 (two paths, three parameters) | proof, also in Lean 4 | Sections 2 and 3; `lean/AlphaWidths.lean` | ANS-764, line by line, except the present proof of the lower bound for the α-treedepth, which was taken from the Lean file later; a separately written program for at most six vertices; ANS-810, whether the Lean statements say the same: adequate (by Codex, which had drafted a part of the file and did not run Lean) |
| Theorem 2 (one path, α-treewidth) | proof, not in Lean | Sections 2 and 4 | ANS-764, line by line, and with a separately written program for at most seven vertices |
| tests on all graphs with at most six vertices | computation; not used in the proofs | `widths.c` | ANS-764, with a separately written program |

The report [ANS-764](../../reviews/ANS-764-codex-alpha-treewidth.md), by OpenAI Codex, found both theorems correct. The explanations it recommended, the remark on Theorem 3.8 of Dallard, Milanič and Štorgel, the remark on hardness and the present proof of the lower bound for the α-treedepth were added afterwards and not reviewed again. The reviewer had opened the draft before deriving the proofs independently.

Lemma 3 and Theorem 1 are proved in Lean 4, with the axioms `propext`, `Classical.choice` and `Quot.sound` only; see [lean/README.md](lean/README.md) for the definitions, the versions and how to check. `run_checks.sh` does not run Lean.

## Reproduce

Run from this folder.

```
bash run_checks.sh
```

It ends with `run_checks: ALL CHECKS PASSED` and exit status 0 only if every check succeeds. It takes about 15 seconds and needs a C compiler (clang or gcc). It writes only to a temporary folder.

## Files

- `programs/widths.c`: the computation of Section 5 of the paper.
- `lean/`: the formal proof of Lemma 3 and Theorem 1.
- `output/run_checks.out`: the output of `run_checks.sh` on 2026-12-26.
