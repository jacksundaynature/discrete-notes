# AMR-2026-053: status and reproduction

*Common subtrees of many trees: the dependence on the number of trees* ([paper.md](paper.md)). Let M_k(m) be the least n such that any k unrooted binary trees on the same n labelled leaves have a common induced subtree with m leaves. The note shows M_k(m) > (m−3)^(2^(k−1)) for m ≥ 5, already for caterpillars, and an upper bound which gives log log M_k(m) = k + O_m(log k) for fixed m ≥ 5 and log log M_k(m) = Θ(k log(2 + m/k)) for all k ≥ 2, m ≥ 5. For m = 4 the growth in k is only singly exponential (literature). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

Version 2 added a Lean proof of Theorem 1 and the statements about it. Version 3 added to the Lean file the proof that agreement by quartets, which the Lean statements use, is agreement as defined in the paper. Version 4 adds the statement of Theorem 1 with agreement as defined in the paper.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1, Lemmas 4, 5 | proof | Section 2, by hand | ANS-581 |
| Theorem 1, a second time | Lean | `lean/Caterpillars.lean`: `amr053_theorem1` | not reviewed; compiled twice by Claude |
| An unrooted binary tree is determined by its quartets; agreement by quartets, which the Lean statements use, is agreement as defined in Section 1 (version 3) | Lean | `lean/Caterpillars.lean`: `Trees.qt_determ`, `Trees.ueq_iff_qt`, `Caterpillars.agree_iff_ueq` | not reviewed; compiled twice by Claude |
| Theorem 1 with agreement as defined in Section 1, the equality of the induced trees (version 4) | Lean | `lean/Caterpillars.lean`: `Caterpillars.amr053_theorem1T`, `Caterpillars.agreeT_iff` | not reviewed; compiled twice by Claude |
| Lemma 6 | proof | Section 3, by hand | ANS-581 |
| Proposition 7, Theorem 2 | proof | Section 4, by hand | ANS-581 |
| Corollary 3 (a), (b) | proof | Section 4, by hand; (b) uses Proposition 3 of AMR-2026-052 | ANS-581 |
| Corollary 3 (c) | literature | [3] of the paper | ANS-581 |
| Results of Humphries in Sections 1, 2, 5, 8 | literature | read by the reviewer only, in ANS-581 | not read by us |
| Section 6 | computation | the programs below | **not repeated** |

[ANS-581](../../reviews/ANS-581-codex-multik.md) is by OpenAI Codex. It does not certify priority. For two caterpillars a stronger lower bound was known before (Humphries, 2008).

## Lean

`lean/Caterpillars.lean` is a proof of Theorem 1 in Lean 4 with Mathlib, without `sorry` and with the axioms `propext`, `Classical.choice` and `Quot.sound` only. [lean/README.md](lean/README.md) says what is proved, with which versions, and how to check it.

- **What is formalized:** for k ≥ 2 and m ≥ 4 there are k caterpillars on (m−3)^(2^(k−1)) leaves that agree on no m leaves. The report states this for m ≥ 5; for m = 4 it is trivial.
- **Definitions:** a caterpillar is given by the order of its leaves, and agreement is defined by quartets. Version 3 proves that an unrooted binary tree is determined by its quartets (`Trees.qt_determ`), so that this is agreement as defined in the paper, the equality of the induced trees (`Caterpillars.agree_iff_ueq`), with the same unrooted tree written `UEq` (exchanging children, and moving the root of the whole tree to a neighbouring edge). Version 2 took this from the standard fact, which was not proved in Lean then. Version 4 also states Theorem 1 with agreement as defined in the paper (`Caterpillars.amr053_theorem1T`, with `AgreeT`).
- **Another route than the report:** Lemmas 4 and 5 are not used and not formalized. The Lean proof goes through Lemma 5, Proposition 8 and Theorem 3 of [AMR-2026-055](../common-subtrees-of-caterpillars/paper.md), which are proved in the same file, and then restricts the caterpillars to fewer leaves.
- **Not formalized:** Theorem 2 (the upper bound) and Corollary 3, with Lemma 6 and Proposition 7.
- **Review status:** the Lean files were added after ANS-581 and were not reviewed by another AI system. Claude compiled the file on 2026-12-24, and the coordinating instance of Claude compiled it once more, with the same axioms. The files of versions 3 and 4 were compiled in the same way, twice, on 2026-12-25. No human has checked anything here.

## Reproduce

Run from this folder. Python 3, standard library only, one thread, integers only.

```
python3 programs/check_k.py      # must agree with data/check_k.txt; includes a control
python3 programs/check_split.py  # must agree with data/check_split.txt; includes a control
```

The programs do not check the Lean file. No program is used in a proof. The SHA-256 values of all files are in `SHA256SUMS`.
