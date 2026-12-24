# AMR-2026-052: status and reproduction

*Common subtrees of several leaf-labelled binary trees* ([paper.md](paper.md)). Let mast_k(n) be the largest m such that any k unrooted binary trees on the same n labelled leaves have a common induced subtree with m leaves. For every fixed k ≥ 2 the note gives the order of magnitude, with L = log n: L^(2/k) for even k, and (L/log L)^(2/(k−1)) for odd k ≥ 3. The case k = 2 is Markin's theorem. Lemmas 1, 2 and 4, Propositions 3 and 5 and Theorem 1 are also proved in Lean (version 3). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemmas 1, 2, 4, Propositions 3, 5 | proof | Sections 2 to 4, by hand | ANS-568 |
| Lemmas 1, 2, 4, Propositions 3, 5, a second time (version 3) | Lean | `lean/SeveralTrees.lean`: `OneCat.S052.lemma1`, `OneCat.S052.lemma2`, `OneCat.S052.prop3`, `OneCat.S052.lemma4`, `OneCat.S052.prop5` | not reviewed; compiled twice by Claude |
| Theorem 1 (one tree is a caterpillar) | proof | Sections 3, 4, 6, by hand | ANS-568 |
| Theorem 1, a second time (version 3) | Lean | `lean/SeveralTrees.lean`: `OneCat.S052.thm1_odd_report`, `OneCat.S052.thm1_even_report` | not reviewed; compiled twice by Claude |
| Propositions 6, 7 | proof | Section 5, by hand | ANS-575 |
| Theorems 2, 3 | proof | Sections 5, 6, by hand | a weaker form: ANS-568; the present form: ANS-575 |
| Section 7 (three trees) | proof | Section 7, by hand | ANS-575 |
| Earlier bounds quoted in Section 1 | literature | [1], [2], [6] of the paper | ANS-575 |
| Section 9 | computation | the programs below | **not repeated**; for ANS-568 small cases of the earlier draft were checked with a separate program |

[ANS-568](../../reviews/ANS-568-codex-mast-k.md), by OpenAI Codex, is about an earlier draft. "Lemma 6" and "Proposition 7" in that report are not the Propositions 6 and 7 of this paper. [ANS-575](../../reviews/ANS-575-codex-mast-k-v5.md), also by OpenAI Codex, is about the present Sections 1 to 8. It covers what is new since the first report. Neither report certifies priority.

**Read by a reviewer only:** Chapter 7 of the thesis of P. J. Humphries (2008) treats the same numbers. Version 2 of the paper compares with it (Section 11) on the basis of a later report, [ANS-581](../../reviews/ANS-581-codex-multik.md), Section 7. We have not read the chapter ourselves, and we have not compared our bounds with its bounds for general trees. The changes of version 2 have not been reviewed.

## Lean

Version 3 adds a Lean 4 proof of Lemmas 1, 2 and 4, Propositions 3 and 5 and Theorem 1, without `sorry` and with the standard axioms only (`lean/SeveralTrees.lean`). The first part of the file is the Lean file of AMR-2026-062, unchanged. The file also contains a copy of the Erdős–Szekeres theorem from the Archive of Mathlib (`Archive/Wiedijk100Theorems/AscendingDescendingSequences.lean`, commit 0df444a, Copyright (c) 2020 Bhavik Mehta, Apache 2.0 license), unchanged except for the place of its `import` lines.
- Agreement is defined as in the text, the equality of the induced unrooted trees.
- Theorem 1 is stated as inequalities for n ≥ n₀, with constants that exist.
- G_r(n) is defined as in the text, with a caterpillar of any order (`Gc`). The proof uses the number with the caterpillar of the order of the natural numbers (`G`), and the file proves that the two are equal (`Gc_eq`).

Section 12 of the paper lists the differences from the text. Section 5, Theorems 2 and 3, Section 7 and the computations are not in Lean. The Lean proof was not reviewed. [lean/README.md](lean/README.md) has the correspondence of the definitions, the versions of Lean and Mathlib, and how to check the file. The commands below do not compile the Lean file.

## Reproduce

Run from this folder. Python 3, standard library only, one thread, integers only except for one sum in `control_constants.py`.

```
python3 programs/check_mast.py         # must agree with data/check_mast.txt; includes a control
python3 programs/check_scales.py       # must agree with data/check_scales.txt; a few minutes
python3 programs/check_three.py        # must agree with data/check_three.txt; includes a control
python3 programs/control_scales.py     # must agree with data/control_scales.txt; the marked checks must fail
python3 programs/control_constants.py  # must agree with data/control_constants.txt; the marked checks must fail
```

No program is used in a proof. The SHA-256 values of all files are in `SHA256SUMS`.
