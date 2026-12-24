# AMR-2026-052: status and reproduction

*Common subtrees of several leaf-labelled binary trees* ([paper.md](paper.md)). Let mast_k(n) be the largest m such that any k unrooted binary trees on the same n labelled leaves have a common induced subtree with m leaves. For every fixed k ≥ 2 the note gives the order of magnitude, with L = log n: L^(2/k) for even k, and (L/log L)^(2/(k−1)) for odd k ≥ 3. The case k = 2 is Markin's theorem. Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemmas 1, 2, 4, Propositions 3, 5 | proof | Sections 2 to 4, by hand | ANS-568 |
| Theorem 1 (one tree is a caterpillar) | proof | Sections 3, 4, 6, by hand | ANS-568 |
| Propositions 6, 7 | proof | Section 5, by hand | ANS-575 |
| Theorems 2, 3 | proof | Sections 5, 6, by hand | a weaker form: ANS-568; the present form: ANS-575 |
| Section 7 (three trees) | proof | Section 7, by hand | ANS-575 |
| Earlier bounds quoted in Section 1 | literature | [1], [2], [6] of the paper | ANS-575 |
| Section 9 | computation | the programs below | **not repeated**; for ANS-568 small cases of the earlier draft were checked with a separate program |

[ANS-568](../../reviews/ANS-568-codex-mast-k.md), by OpenAI Codex, is about an earlier draft. "Lemma 6" and "Proposition 7" in that report are not the Propositions 6 and 7 of this paper. [ANS-575](../../reviews/ANS-575-codex-mast-k-v5.md), also by OpenAI Codex, is about the present Sections 1 to 8. It covers what is new since the first report. Neither report certifies priority.

**Read by a reviewer only:** Chapter 7 of the thesis of P. J. Humphries (2008) treats the same numbers. Version 2 of the paper compares with it (Section 11) on the basis of a later report, [ANS-581](../../reviews/ANS-581-codex-multik.md), Section 7. We have not read the chapter ourselves, and we have not compared our bounds with its bounds for general trees. The changes of version 2 have not been reviewed.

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
