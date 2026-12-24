# AMR-2026-060: status and reproduction

*The number of leaves that force a common subtree of caterpillars* ([paper.md](paper.md)). Let κ_k(m) be the least n such that any k caterpillars on the same n labelled leaves have a common induced subtree with m leaves. The note shows κ_k(m) = (m−3)^(2^(k−1)−1) · (m−3+2^k) + 1 for all k ≥ 2 and m ≥ 4, for example κ_3(5) = 81. The case m = 4 was known (Snir and Yuster, 2026), and so was the upper bound (m−1)^(2^(k−1)) + 1 (Humphries, 2008). It answers the first two questions in Section 6 of AMR-2026-055. Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 for m ≥ 5 | proof | from Lemma 2 and Proposition 3, Section 1 | ANS-599 |
| Theorem 1 for m = 4 | literature; proof | Snir and Yuster, Section 5; upper bound also in Section 2, lower bound in AMR-2026-055, Theorem 3 | ANS-599 |
| Lemma 2 | proof | Section 2, by hand | ANS-599 |
| Proposition 3 | proof | Section 3, by hand; uses Lemma 5 of AMR-2026-055 | ANS-599 |
| Theorem 1 for all k ≥ 2, m ≥ 4 and Lemma 2 (version 2), and Proposition 3 (version 3), a second time | Lean | `lean/Kappa060.lean`: `kappa_eq`, `kappa060`, `lemma2_upper`, `lemma2_lower`, `sval_eq`, `prop3` | not reviewed; compiled twice by Claude |
| The consequences of the formula for m → ∞ and for k → ∞, stated after Theorem 1 | proof | Section 1, from Theorem 1 | ANS-599 |
| The same consequences, the first one with an explicit constant, a second time (version 4) | Lean | `lean/Kappa060.lean`: `kappa_expansion`, `ratio_eq`, `ratio_unbounded` | not reviewed; compiled twice by Claude |
| An unrooted binary tree is determined by its quartets; agreement by quartets, which the Lean statements use, is agreement as defined in the paper (version 5) | Lean | `lean/Kappa060.lean`: `Trees.qt_determ`, `Trees.ueq_iff_qt`, `Caterpillars.agree_iff_ueq` | not reviewed; compiled twice by Claude |
| Theorem 1 with κ_k(m) defined by agreement as defined in the paper, the equality of the restricted trees (version 6) | Lean | `lean/Kappa060.lean`: `Caterpillars.kappaT_eq`, `Caterpillars.kappaT_eq_kappa`, `Caterpillars.agreeT_iff` | not reviewed; compiled twice by Claude |
| Section 4 | computation | the programs below | in part, with separate programs, in ANS-599 |
| Results of Snir and Yuster | literature | Section 5 of arXiv:2602.23096v1, read by us | ANS-599 |
| Results of Humphries | literature | read by the reviewer only, in ANS-581, ANS-587 and ANS-599 | not read by us |
| Bounds of Kleinman (2012) for two caterpillars (version 2) | literature | Theorem 4.1.8 and the definition of f_C, quoted in review reports on a later note ([ANS-616](../../reviews/ANS-616-codex-onecat-pell.md), [ANS-622](../../reviews/ANS-622-codex-onecat-v3.md), on [AMR-2026-062](../common-subtrees-caterpillars-and-a-tree/paper.md)) | not read by us |

[ANS-599](../../reviews/ANS-599-codex-kappa-k.md), [ANS-587](../../reviews/ANS-587-codex-kappa.md) and [ANS-581](../../reviews/ANS-581-codex-multik.md) are by OpenAI Codex. They do not certify priority. None of them covers versions 2 to 6 of this note.

## Lean

Version 2 added a Lean 4 proof of Theorem 1 for all k ≥ 2 and m ≥ 4, without `sorry` and with the standard axioms only. Version 3 adds Proposition 3 as stated in the paper and Lemma 2 as an equation, so all statements of the paper with the label "proof" are now in the file. It also adds Theorems 1 to 3 and Corollary 4 of AMR-2026-055, derived from Theorem 1. Version 4 adds the two consequences stated after Theorem 1, κ_k(m) = m^N − N m^(N−1) + O_k(m^(N−2)) with N = 2^(k−1), where the error is at most 11 N² m^(N−2), and the formula for κ_k(m)/(m−3)^N, which is unbounded for fixed m and k → ∞; and the limit of log log κ_k(m) − k that is stated in AMR-2026-055 after Corollary 4. κ_k(m) is defined there as an infimum (`kappa`), and both bounds are proved, also for m = 4. The file also contains proofs of Lemma 2 and of the two results of AMR-2026-055 that are used (Lemma 5 and Theorem 3). Agreement of caterpillars is stated with quartets. Version 5 proves that an unrooted binary tree is determined by its quartets (`Trees.qt_determ`), so that this is agreement as defined in the paper, the equality of the restricted trees (`Caterpillars.agree_iff_ueq`), with the same unrooted tree written `UEq` (exchanging children, and moving the root of the whole tree to a neighbouring edge). Version 6 also defines κ_k(m) with agreement as defined in the paper (`kappaT`, with `AgreeT`), proves that it is the same number (`kappaT_eq_kappa`) and states Theorem 1 for it (`kappaT_eq`). The Lean proof differs from the text in several places, among others in the order of Theorem 1 and Proposition 3, see Section 8 of the paper. [lean/README.md](lean/README.md) has the correspondence of the definitions, the versions of Lean and Mathlib, and how to check the file.

## Reproduce

Run from this folder. Python 3 with the standard library only, and a C compiler; one thread, integers only.

```
python3 programs/check_blocks.py      # must agree with data/check_blocks.txt; includes a control
python3 programs/check_descent.py     # must agree with data/check_descent.txt; includes a control
cc -O2 -o check_classes programs/check_classes.c
./check_classes                       # must agree with data/check_classes.txt
```

On an Apple M4 Max they took about 10 seconds, 1 second and less than 1 second. `check_blocks.py` uses `check_kappa.py` and `check_kappa_k.py`, which are the programs of AMR-2026-055. No program is used in a proof. These commands do not compile the Lean file; `lean/README.md` says how to do this. The SHA-256 values of the other files in this folder are in `SHA256SUMS`.
