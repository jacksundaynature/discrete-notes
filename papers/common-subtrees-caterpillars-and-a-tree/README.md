# AMR-2026-062: status and reproduction

*Common subtrees of caterpillars and one binary tree* ([paper.md](paper.md)). Let P(m) be the least n such that any caterpillar and any unrooted binary tree on the same n labelled leaves have a common induced subtree with m leaves. The note shows P(m) = p_(m−1) + 1 for all m ≥ 4, where 1, 2, 5, 12, 29, 70, … are the Pell numbers, so P(4) = 6, P(5) = 13, P(6) = 30. For k − 1 caterpillars and one binary tree the least number is between p_(m−3)^q + 1 and p_(m−1)^q + 1 with q = 2^(k−2). For rooted trees with bounded monotone chains the largest number of leaves is a Delannoy number, and with several orders a product of Delannoy numbers. Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 | proof | Section 3 (lower bound) and Section 4 (upper bound: Lemmas 4, 5, Proposition 6), by hand | ANS-616 |
| Corollary 2 | proof | Section 1, from Theorem 1 | ANS-616 |
| Theorem 3 | proof | Section 2, by hand | ANS-613, ANS-616 |
| Theorem 1 for all m ≥ 3, the first statement of Corollary 2, Lemmas 4 and 5 and Proposition 6, a second time (version 2) | Lean | `lean/OneCat.lean`: `Pnum_eq`, `U_le`, `U_ge`, `exact_iff`, `lemma4`, `L5a`, `L5b`, `upper_step` | not reviewed; compiled twice by Claude |
| Theorem 7, Corollary 8, Remark 1 | proof | Section 5, by hand, from Theorem 1 | ANS-622 |
| Theorem 9 | proof | Section 5, by hand, from Theorem 3 | ANS-622, with a condition on zeros; ANS-627 without it, as in the text |
| Section 6, among others P_3(4) = 11 | computation | the programs below | in part, with separate programs, in ANS-616 and ANS-622; the records of `quartet3` in ANS-627 |
| Results of Martin and Thatte, Markin, Snir and Yuster, Currie et al. | literature | the quoted parts read by us | ANS-616, ANS-622, ANS-627 |
| Results of Humphries and Kleinman | literature | read by the reviewer only, in ANS-616, ANS-622 and ANS-627 | not read by us |

[ANS-613](../../reviews/ANS-613-codex-onecat.md), [ANS-616](../../reviews/ANS-616-codex-onecat-pell.md), [ANS-622](../../reviews/ANS-622-codex-onecat-v3.md) and [ANS-627](../../reviews/ANS-627-codex-062-confirm.md) are by OpenAI Codex. ANS-627 is a confirmation review of the changes made after ANS-622; after it, and before version 1 was published, only the statements about the reviews and the reproduction commands below (a missing argument of `rooted2`) were changed. The reports do not certify priority. None of them covers version 2 of this note.

## Lean

Version 2 adds a Lean 4 proof of Theorem 1, without `sorry` and with the standard axioms only: P(m) = p_(m−1) + 1 for all m ≥ 3, where P(m) is defined as an infimum (`Pnum`), and both bounds separately. It also has the first statement of Corollary 2, for a fixed number of leaves. Theorem 3, the results of Section 5 (Theorems 7 and 9, Corollary 8, Remark 1) and the asymptotic formula in Corollary 2 are not proved in Lean; of Theorem 3 the file has only the trees that the lower bound of Theorem 1 needs. Agreement of trees is stated with quartets; that a binary tree is determined by its quartets is not proved in Lean. The proof of Lemma 4 differs from the text, see Section 10 of the paper. [lean/README.md](lean/README.md) has the correspondence of the definitions, the versions of Lean and Mathlib, and how to check the file.

## Reproduce

Run from this folder. Python 3 with the standard library only, and a C++17 compiler; one thread, integers only.

```
for p in rooted rooted2 quartet3 agree; do c++ -O2 -std=c++17 -o $p programs/$p.cpp; done
python3 programs/check_construct.py            # must agree with data/check_construct.txt; includes a control
python3 programs/check_product.py ./agree      # must agree with data/check_product.txt; includes a control
(./quartet3 11; ./quartet3 10 cat)             # must agree with data/quartet3.txt; the second one is a control
./rooted 3 3 2000000 3 12 | grep '^(' | sort -u > list12.txt    # 52920 trees
python3 programs/check_partition.py 6000 list12.txt             # must agree with data/check_partition.txt; includes a control
./rooted 2 2                                   # the parameters of each run are in data/rooted.txt
./rooted2 1 1 0 0 14                           # the last lines of these five runs must agree with data/rooted2.txt
./rooted2 2 1 0 0 14
./rooted2 1 2 0 0 14
./rooted2 0 0 1 3 14
./rooted2 1 1 1 1 14
```

`data/rooted2.txt` has the last line of each run of `rooted2`. No program is used in a proof. On an Apple M4 Max all runs together took about five minutes. These commands do not compile the Lean file; `lean/README.md` says how to do this. The SHA-256 values of the other files in this folder are in `SHA256SUMS`.
