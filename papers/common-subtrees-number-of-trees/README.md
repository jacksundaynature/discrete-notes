# AMR-2026-053: status and reproduction

*Common subtrees of many trees: the dependence on the number of trees* ([paper.md](paper.md)). Let M_k(m) be the least n such that any k unrooted binary trees on the same n labelled leaves have a common induced subtree with m leaves. The note shows M_k(m) > (m−3)^(2^(k−1)) for m ≥ 5, already for caterpillars, and an upper bound which gives log log M_k(m) = k + O_m(log k) for fixed m ≥ 5 and log log M_k(m) = Θ(k log(2 + m/k)) for all k ≥ 2, m ≥ 5. For m = 4 the growth in k is only singly exponential (literature). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1, Lemmas 4, 5 | proof | Section 2, by hand | ANS-581 |
| Lemma 6 | proof | Section 3, by hand | ANS-581 |
| Proposition 7, Theorem 2 | proof | Section 4, by hand | ANS-581 |
| Corollary 3 (a), (b) | proof | Section 4, by hand; (b) uses Proposition 3 of AMR-2026-052 | ANS-581 |
| Corollary 3 (c) | literature | [3] of the paper | ANS-581 |
| Results of Humphries in Sections 1, 2, 5, 8 | literature | read by the reviewer only, in ANS-581 | not read by us |
| Section 6 | computation | the programs below | **not repeated** |

[ANS-581](../../reviews/ANS-581-codex-multik.md) is by OpenAI Codex. It does not certify priority. For two caterpillars a stronger lower bound was known before (Humphries, 2008).

## Reproduce

Run from this folder. Python 3, standard library only, one thread, integers only.

```
python3 programs/check_k.py      # must agree with data/check_k.txt; includes a control
python3 programs/check_split.py  # must agree with data/check_split.txt; includes a control
```

No program is used in a proof. The SHA-256 values of all files are in `SHA256SUMS`.
