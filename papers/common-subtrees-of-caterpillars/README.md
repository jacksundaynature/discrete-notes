# AMR-2026-055: status and reproduction

*Common subtrees of caterpillars* ([paper.md](paper.md)). Let κ_k(m) be the least n such that any k caterpillars on the same n labelled leaves have a common induced subtree with m leaves. The note shows κ_2(m) = m² − 2m − 2 for all m ≥ 4, and κ_k(m) ≤ 2^k (m−3)^(2^(k−1)) + 1 for k ≥ 2, m ≥ 5. With the lower bound of AMR-2026-053 this gives log κ_k(m) = 2^(k−1) log(m−3) + O(k), uniformly in m ≥ 5. Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemma 5 | proof | Section 2, by hand | ANS-587 |
| Theorem 1, upper bound (Lemma 6, Proposition 7) | proof | Section 3, by hand, with Greene's theorem | ANS-587 |
| Theorem 1, lower bound (Proposition 8) | proof | Section 4, by hand; the bound was known (Humphries, 2008) | ANS-587 |
| Theorems 2, 3, Corollary 4 | proof | Section 5, by hand | ANS-587 |
| Results of Humphries in Sections 1 and 7 | literature | read by the reviewer only, in ANS-581 and ANS-587 | not read by us |
| Section 6 | computation | the programs below | in part, with a separate program, in ANS-587 |
| Numbers of common quartets in Section 7 | computation | `compare_quartets.py` | ANS-587 |

[ANS-587](../../reviews/ANS-587-codex-kappa.md) and [ANS-581](../../reviews/ANS-581-codex-multik.md) are by OpenAI Codex. They do not certify priority.

## Reproduce

Run from this folder. Python 3, standard library only, one thread, integers only.

```
python3 programs/check_kappa.py       # must agree with data/check_kappa.txt; includes a control
python3 programs/check_kappa_k.py     # must agree with data/check_kappa_k.txt; includes a control
python3 programs/compare_quartets.py  # must agree with data/compare_quartets.txt
```

No program is used in a proof. The SHA-256 values of all files are in `SHA256SUMS`.
