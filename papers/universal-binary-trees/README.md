# AMR-2026-045: status and reproduction

*The size of a smallest universal binary tree and the number of ordered factorizations* ([paper.md](paper.md)). Let u(n) be the least number of leaves of a rooted binary tree that contains every rooted binary tree with n leaves. The note connects a known inequality for u(n) with the partial sums F(n) of the numbers of ordered factorizations (A173382), shows that u(n) = F(n) exactly for n ≤ 10 and n = 12, and gives the values of u(n) for 12 ≤ n ≤ 20. Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

**Correction of 2026-12-26, without a new version.** The values u(12) = 28, u(13) = 30 and u(14) = 34, a 15-universal tree with 36 leaves and the number 535 of smallest trees for n = 12 were published earlier, in two manuscripts of 2026-12-01 ([V1] and [V2] in the paper). The report now credits them; its own computation of these values is an independent recomputation. The audit [ANS-792](../../reviews/ANS-792-codex-audit-042.md) found the manuscripts.

**Change of 2026-12-25, without a new version.** `lean/README.md` updates its mention of the Lean proof for AMR-2026-062, which now proves that an unrooted binary tree is determined by its quartets. The version number, `paper.md` and `lean/UBT.lean` are unchanged.

**Changes in version 3.** Version 3 adds a proof of Theorem 1 and Lemma 2 in the proof assistant Lean (folder `lean`, Section 10 of the paper). The text of the theorems and proofs is unchanged. The Lean proof has not been reviewed.

**Changes in version 2.** Version 1 missed an earlier record, doi:10.5281/zenodo.24567082 (2026-11-26), which treats a more general form of the construction in Proposition 9. Version 2 cites it and adds Proposition 10: the construction of the record has the same number of leaves for n ≤ 32 and fewer for n = 33 (154 instead of 155). The theorems are unchanged. The changes have not been reviewed.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 | known inequality, with proof | Gawrychowski and Łopuszański, arXiv:1707.06011, Lemma 4; Section 3, by hand | ANS-542 |
| Theorem 1 and Lemma 2, with the recursion (1) and F(n) = ∑_{m≤n} H(m) (version 3) | Lean proof | `lean/UBT.lean`; Section 10 | **not reviewed**; compiled twice |
| Lemma 1 | proof | Section 2, by hand | ANS-542, which asked for the first step of the proof; ANS-551 |
| Lemmas 2 and 3 | proof | Sections 3 and 5, by hand | ANS-542 |
| Theorem 2 | proof with a finite computation | Section 4; `check_univ.py`, and separately `exact_univ.cpp` | ANS-542, which ran `check_univ.py` again |
| Theorem 3, upper bounds | computation | `data/minimal_trees.txt`; `check_univ.py`, `check_trees.py` | ANS-542, with a separate program |
| Theorem 3, lower bounds for n = 12, 13, 15, 16 | proof with a finite computation | Theorem 1; `check_univ.py`, `exact_univ.cpp` | ANS-542, which ran `check_univ.py` again |
| Theorem 3, lower bounds for n = 14, 17 | computation | `exact_univ.cpp` only | ANS-542, which ran the same program again |
| Numbers of smallest trees | computation | `exact_univ.cpp`; for 3 ≤ n ≤ 10 also `check_univ.py` | ANS-542 for n = 14 and 17, with the same program |
| Proposition 8 | computation | `exact_univ.cpp` only | the method, by ANS-542 and ANS-551; only the run for n = 18 was repeated, by ANS-551 |
| Theorem 7, lower bounds for n = 18 and 20 | computation | Proposition 8 | ANS-551, which repeated the run for n = 18 only |
| Theorem 7, lower bound for n = 19 | computation | `exact_univ2.cpp` only | **not reviewed** |
| Theorem 7, upper bounds | computation; also from Proposition 9 | `data/trees_18_20.txt`, `check_trees.py` | ANS-551 for n = 18 and 20, with the same program; n = 19 **not reviewed** |
| Proposition 9, u(n) ≤ v(n) | proof; the construction is known | Section 5, by hand | **not reviewed** |
| Proposition 9, u(n) = v(n) for n ≤ 20 | computation | `recursion.py`, Theorems 3 and 7 | **not reviewed** |
| Proposition 10, u(n) ≤ f(n) (version 2) | proof; the construction is that of doi:10.5281/zenodo.24567082 | Section 5, by hand | **not reviewed** |
| Proposition 10, comparison of f(n) and v(n) for n ≤ 200 (version 2) | computation | `fv.py` | **not reviewed** |
| Section 5, form of the smallest trees | computation | `exact_univ2.cpp`, `shapes.py` | **not reviewed** |
| Proposition 4, Corollary 6 | proof | Section 6, by hand | ANS-542; Corollary 6 also ANS-551 |
| Corollary 5 | proof; the number uses Proposition 8 | Section 6, by hand; `constant.py` | ANS-542 and ANS-551, the number with a separate program |

Reports, both by OpenAI Codex: [ANS-542](../../reviews/ANS-542-codex-univ.md) is about a draft, [ANS-551](../../reviews/ANS-551-codex-045-confirm.md) about the changes made after it and about Theorem 7 for n = 18 and 20. The parts marked "not reviewed" were added after ANS-551, those of version 2 after the first publication. Section 8 of the paper lists what the reviewer computed and what was changed when.

## Lean

The folder `lean` contains `UBT.lean`, a Lean 4 proof with Mathlib of Lemma 2 and Theorem 1 (both parts), of the recursion (1) and F(n) = ∑_{m≤n} H(m), and of the existence of n-universal trees. The definition of induced binary subtrees in Section 1 is written as it stands, and its agreement with the form used in the proof (an injective map of the leaves that keeps the rooted triples) is proved. The file has no `sorry` and uses only the standard axioms. Lemma 1, Theorems 2, 3 and 7, the propositions and corollaries of Sections 5 and 6, and all computations are not in Lean. `lean/README.md` gives the correspondence of the definitions, the differences from the proof in Section 3, and the versions of Lean and Mathlib; `lean/SHA256SUMS` has the SHA-256 values of the two files.

## Reproduce

Run from this folder. These commands do not compile the Lean file; see `lean/README.md` for that. Python 3, standard library only; each command takes less than a minute.

```
python3 programs/check_univ.py            # must agree with data/check_univ.txt
python3 programs/check_univ.py long       # must agree with data/check_univ_long.txt
python3 programs/check_univ.py control    # control; must agree with data/check_univ_control.txt (2 failures)
python3 programs/check_trees.py           # must agree with data/check_trees.txt
python3 programs/check_trees.py control   # control; must agree with data/check_trees_control.txt (4 failures)
python3 programs/constant.py              # must agree with data/constant.txt
python3 programs/recursion.py             # must agree with data/recursion.txt
python3 programs/shapes.py                # must agree with data/shapes.txt
python3 programs/fv.py                    # must agree with data/fv.txt
python3 programs/fv.py control            # control; must agree with data/fv_control.txt (32 of 32 fail)
```

The search needs a C++17 compiler. The arguments are n, a memory limit in GB, at which the program stops without a conclusion, and the values u(1), u(2), … up to at least u(⌊n/2⌋).

```
c++ -O2 -std=c++17 -o exact_univ programs/exact_univ.cpp
./exact_univ 14 3 1 2 3 5 6 9 10
./exact_univ 17 3 1 2 3 5 6 9 10 14
MAXSLACK=1 ./exact_univ 18 3 1 2 3 5 6 9 10 14 16
MAXSLACK=2 ./exact_univ 19 3 1 2 3 5 6 9 10 14 16
SAMPLE=20000 MAXSLACK=2 ./exact_univ 20 3 1 2 3 5 6 9 10 14 16 19
```

The lines without trees must agree with `data/exact.txt`. For 21 ≤ n ≤ 25 the last command was used with `MAXSLACK=3`, the values up to u(12) and a time limit of 45 seconds; the file contains what was finished. The run for n = 18 took less than two minutes, the others less than one. `MAXSLACK` is the largest σ in Section 5 of the paper. With `SAMPLE` only some n-leaf trees are required, so that only the answer "0 trees" is conclusive.

The second search program, for `data/exact2.txt` and, with the lines that contain trees, `data/smallest_trees_8_17.txt`:

```
c++ -O2 -std=c++17 -o exact_univ2 programs/exact_univ2.cpp
LIST=100000 ./exact_univ2 17 3 1 2 3 5 6 9 10 14           # the same for 8 ≤ n ≤ 16
CUT=1 MAXSLACK=1 ./exact_univ2 18 3 1 2 3 5 6 9 10 14 16
CUT=1 MAXSLACK=3 ./exact_univ2 19 3 1 2 3 5 6 9 10 14 16   # about two and a half minutes
```

It shares most of its code with `exact_univ.cpp`, so it is not an independent check.

## Files

`data/minimal_trees.txt` contains for each n ≤ 17 one smallest n-universal tree, and `data/trees_18_20.txt` those for n = 18, 19 and 20: n, the number of leaves, and the tree, where a dot is a leaf and a pair of brackets an inner vertex with its two subtrees. `data/smallest_trees_8_17.txt` contains all smallest n-universal trees for 8 ≤ n ≤ 17, with n in front. `lean/UBT.lean` and `lean/README.md` are the Lean proof and its description (version 3). The SHA-256 values of all files are in `SHA256SUMS`.
