# AMR-2026-055: status and reproduction

*Common subtrees of caterpillars* ([paper.md](paper.md)). Let κ_k(m) be the least n such that any k caterpillars on the same n labelled leaves have a common induced subtree with m leaves. The note shows κ_2(m) = m² − 2m − 2 for all m ≥ 4, and κ_k(m) ≤ 2^k (m−3)^(2^(k−1)) + 1 for k ≥ 2, m ≥ 5. With the lower bound of AMR-2026-053 this gives log κ_k(m) = 2^(k−1) log(m−3) + O(k), uniformly in m ≥ 5. The exact value for all k ≥ 2, m ≥ 4 is in the sequel [AMR-2026-060](../common-subtrees-of-caterpillars-exact/paper.md). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemma 5 | proof | Section 2, by hand | ANS-587 |
| Theorem 1, upper bound (Lemma 6, Proposition 7) | proof | Section 3, by hand, with Greene's theorem | ANS-587 |
| Theorem 1, lower bound (Proposition 8) | proof | Section 4, by hand; the bound was known (Humphries, 2008) | ANS-587 |
| Theorems 2, 3, Corollary 4 | proof | Section 5, by hand | ANS-587 |
| Results of Humphries in Sections 1 and 7 | literature | read by the reviewer only, in ANS-581 and ANS-587 | not read by us |
| Bounds of Kleinman (2012) for two caterpillars, Sections 1 and 7 (version 3) | literature | Theorem 4.1.8 and the definition of f_C, quoted in review reports on a later note ([ANS-616](../../reviews/ANS-616-codex-onecat-pell.md), [ANS-622](../../reviews/ANS-622-codex-onecat-v3.md), on [AMR-2026-062](../common-subtrees-caterpillars-and-a-tree/paper.md)) | not read by us |
| Section 6 | computation | the programs below | in part, with a separate program, in ANS-587 |
| Numbers of common quartets in Section 7 | computation | `compare_quartets.py` | ANS-587 |
| Lemma 5, Theorem 2, Proposition 8 (lower bound of Theorem 1), Theorem 3, a second time | Lean | `lean/Caterpillars.lean`: `lemma5`, `kappa_upper`, `prop8`, `theorem3` | not reviewed; compiled twice by Claude |
| The recursion behind Corollary 4(b), a second time (version 3) | Lean | `lean/Caterpillars.lean`: `erdos_szekeres`, `forces_sq`, `forces_pow` | not reviewed; compiled twice by Claude |
| An unrooted binary tree is determined by its quartets; agreement by quartets, which the Lean statements use, is agreement as defined in the paper (version 6) | Lean | `lean/Caterpillars.lean`: `Trees.qt_determ`, `Trees.ueq_iff_qt`, `Caterpillars.agree_iff_ueq` | not reviewed; compiled twice by Claude |
| Theorems 1, 2, 3 and Corollary 4, derived from the exact value of κ_k(m) (version 4) | Lean | the Lean file of [AMR-2026-060](../common-subtrees-of-caterpillars-exact/lean/README.md): `kappa2_eq`, `kappa_upper_bound`, `kappa_gt_N`, `cor4a`, `cor4b`; not a formalization of Section 3 | not reviewed; compiled twice by Claude |
| The limit of log log κ_k(m) − k for k → ∞, stated at the end of Section 1 (version 5) | Lean | the Lean file of [AMR-2026-060](../common-subtrees-of-caterpillars-exact/lean/README.md): `loglog_limit` | not reviewed; compiled twice by Claude |
| Exact value of κ_k(m), quoted in Sections 1 and 6 (version 2) | literature | AMR-2026-060 | ANS-599, on that note |

[ANS-587](../../reviews/ANS-587-codex-kappa.md), [ANS-581](../../reviews/ANS-581-codex-multik.md) and [ANS-599](../../reviews/ANS-599-codex-kappa-k.md) are by OpenAI Codex. They do not certify priority. None of them covers versions 2 to 6 of this note.

**Change of 2026-12-25, without a new version.** In `paper.md` the URL in reference 6 (the thesis of Kleinman) is now enclosed in angle brackets. Nothing else in `paper.md`, and nothing in `lean/`, the programs or the data, is changed; the version number is unchanged.

## Lean

Version 2 added a Lean 4 proof of Lemma 5, Theorems 2 and 3 and Proposition 8, and version 3 added the recursion behind Corollary 4(b), without `sorry` and with the standard axioms only. The upper bound of Theorem 1 (Lemma 6 and Proposition 7, with Greene's theorem) and Corollary 4(a) are not formalized in this file; Corollary 4(b) is proved only up to its input, the upper bound of Theorem 1. The Lean file of [AMR-2026-060](../common-subtrees-of-caterpillars-exact/lean/README.md) proves the value of κ_k(m) for all k ≥ 2, m ≥ 4 in another way and derives from it Theorems 1, 2 and 3 and Corollary 4, and since its version 4 also the limit of log log κ_k(m) − k that is stated at the end of Section 1. It does not formalize the proof in Section 3 (Lemma 6, Proposition 7, Greene's theorem). The number κ_k(m) is not defined in the Lean file of this note; the theorems are stated as the existence of a set on which the caterpillars agree, or of caterpillars without such a set. Agreement is stated with quartets. Version 6 proves that an unrooted binary tree is determined by its quartets (`Trees.qt_determ`), so that this is agreement as defined in the paper, the equality of the restricted trees (`Caterpillars.agree_iff_ueq`), with the same unrooted tree written `UEq` (exchanging children, and moving the root of the whole tree to a neighbouring edge). In Lemma 5 and Proposition 8 the Lean proof takes another route than the text; see Section 9 of the paper. [lean/README.md](lean/README.md) has the correspondence of the definitions, the versions of Lean and Mathlib, and how to check the file.

## Reproduce

Run from this folder. Python 3, standard library only, one thread, integers only.

```
python3 programs/check_kappa.py       # must agree with data/check_kappa.txt; includes a control
python3 programs/check_kappa_k.py     # must agree with data/check_kappa_k.txt; includes a control
python3 programs/compare_quartets.py  # must agree with data/compare_quartets.txt
```

No program is used in a proof. These commands do not compile the Lean file; `lean/README.md` says how to do this. The SHA-256 values of all files are in `SHA256SUMS`.
