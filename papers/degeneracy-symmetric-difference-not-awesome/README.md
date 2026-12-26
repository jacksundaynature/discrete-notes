# AMR-2026-101: status

*Symmetric difference and degeneracy of graphs are not weakly awesome, and a weakly awesome hyperparameter that is not awesome* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed. No human has checked any proof or citation.

For every k there is a graph whose induced subgraphs H all have degeneracy at most 2ω(H) and symmetric difference at most 4ω(H), while the independence variants of the two parameters are at least k and k-2. So neither parameter is weakly awesome, and neither is awesome, in the sense of Bešter Štorgel, Dallard, Lozin, Milanič and Zamaraev (arXiv:2511.05285v3), who asked whether they are awesome. The paper also gives three artificial basic hyperparameters that are weakly awesome but not awesome; one of them is monotone and inheritable.

Novelty is not claimed. Two documents of 2023 state that degeneracy is not awesome, as a result of Girão, McCarty, Steiner and Wiederrecht. We found no published proof.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 and Corollary 2 | proof | Sections 2 and 3: the construction and the degeneracy bound are by Codex, from ANS-802 | Claude, by hand; ANS-811 (by Codex, like the construction): correct, after a convention for the null graph that was added |
| the same theorem with k-3, first proof with a random construction (not in this text) | proof | the reviewed draft, by Claude | ANS-802, line by line |
| Theorems 4 and 5 (examples) | proof | Sections 4.1 and 4.2, by Claude | ANS-811, line by line, with a separately written program for small graphs: correct; the condition t ≥ 2 was added in the remark that σ is not inheritable |
| the third example | proof | Section 4.3, by Codex, from ANS-805 | Claude, by hand; ANS-811 (by Codex, like the example): correct |

There is no computation in this report. Theorem 1, Corollary 2, Lemma 3, Theorems 4 and 5 and the two conclusions on the third example are also proved in Lean 4, with the axioms `propext`, `Classical.choice` and `Quot.sound` only; see [lean/README.md](lean/README.md) for the definitions, what is not formalized, the versions and how to check. Two reviews (ANS-840 and ANS-842, by Codex, without running Lean) found that the formal statements agree with the text. The file was compiled by the instance of Claude that wrote it and again by another instance of Claude.
