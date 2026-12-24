# AMR-2026-050: status and reproduction

*Maximal packings of the square grid by horizontal bars of one length and vertical bars of another* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1: d(a,b) ≤ (a+b)/(ab+1), a/(2a−1), b/(2b−1) for all a, b ≥ 2 | proof | Section 2, checkable by hand; `check_packings.py` for examples | ANS-533 |
| Which of the three bounds is smaller (end of Section 2) | proof | Section 2, one identity | ANS-577 |
| Theorem 2: d(2,b) = b/(2b−1) | proof | Section 3, checkable by hand | ANS-547, ANS-572 |
| Theorems 1 and 2, a second time, as bounds for the covered cells in every square | Lean | `lean/BarPackings.lean`: `theorem1`, `d_two`, `d_two'` | not reviewed; compiled twice by Claude |
| Lemma 6: the identity for the costs, with border terms | proof | Section 4; `test_ratio.py` for examples on tori | ANS-572 for the identity up to border terms; ANS-577 for the present form |
| Proposition 7: all steps for lengths up to 10, and the comparisons between lengths 11 and 10 | computation (exact, integers, exhaustive) | `check_ratio.py` | the reviewer's own program (ANS-572) |
| Proposition 8 and Theorem 3: the infinitely many pairs with bounded ratio | computer-assisted proof | Section 5 and Proposition 7 | ANS-572; ANS-577 for the last step, from the strips to the plane |
| Proposition 9 | computation (exact, integers, exhaustive) | `check_pair.py` | the reviewer's own program (ANS-533) |
| Theorem 4: (3,4) and (4,5), with error terms | computer-assisted proof | Section 6 and Proposition 9; `test_pair.py` for the constants | ANS-533; ANS-577 for the present wording, with its own computation of the constants |
| Conjecture 5 | conjecture | Section 7 gives numerical evidence for some pairs | – |
| Section 7: linear programs and search | floating-point computation and search, no proof | runs whose programs are not included | not reviewed |
| d(3,3) = 24/41 and d(a,a) = 2a/(a²+1) for a ≥ 4 | computer-assisted proofs | [AMR-2026-020](../maximal-bar-packings/paper.md), [AMR-2026-037](../goddard-bar-packings/paper.md) | see there |

ANS-533 ([report](../../reviews/ANS-533-codex-tromino-ab.md)), ANS-547 ([report](../../reviews/ANS-547-codex-tromino-a2.md)) and ANS-572 ([report](../../reviews/ANS-572-codex-bars-ab.md)) are about working notes that were written before this text. The certificates are the files that ANS-533 and ANS-572 checked. The programs were rewritten in English for this text. Their numbers agree with those of the reviewed versions. A confirmation review, ANS-577 ([report](../../reviews/ANS-577-codex-050-confirm.md)), checked the comparison in Section 2, Lemma 6 and its use, the proof of Theorem 4 and the statements about the earlier reviews, and found them correct. It ran all commands below and tried a failure in each program, which gave a nonzero exit status.

ANS-577 found one gap in the tests: `check_packings.py` tested the packing V with one bar removed for b from 2 to 12, but V itself only up to b = 9. After the review the missing test was put back with the code given in the report. The only other changes are one row of the table in Section 8, the statements about the review status, the provenance and the hashes. These changes have not been reviewed. ANS-577 was not a full audit of the text, and it did not cover Section 7, the literature searches or the citations.

Version 2 adds a Lean proof of Theorems 1 and 2, which none of the four reports covers. The density d(a,b) is not defined in Lean; the theorems are stated as inequalities for the number of covered cells in every square of N × N cells. In two places the Lean proof takes another route than Sections 2 and 3; see Section 12 of the paper and [lean/README.md](lean/README.md). Theorems 3 and 4 and Conjecture 5 are not formalized.

## Reproduce

Run from the folder `programs`.

```
python3 check_ratio.py ../data/certificate_ratio2.txt ../data/certificate_ratio5.txt
python3 check_pair.py ../data/certificate_4_5.txt
python3 check_pair.py ../data/certificate_3_4.txt
python3 test_pair.py ../data/certificate_4_5.txt
python3 test_pair.py ../data/certificate_3_4.txt
python3 test_ratio.py
python3 check_packings.py
```

Together they take a little more than two minutes on an Apple M4 Max. The first three commands check the finite parts of Theorems 3 and 4. The constants in Theorem 4 are computed by the next two. Each program ends with exit status 0 only if its checks succeed. Do not use the option `-O` of Python, which switches off some of the tests. Requirements: Python 3, standard library only. These commands do not compile the Lean file; `lean/README.md` says how to do this.

## Files

| File | Contents | SHA-256 |
|---|---|---|
| `data/certificate_ratio2.txt` | the tables of Section 5 for a, b ≥ 4 and ratio at most 2 | `560e83be5d09cd84f731ec498e37fe04c73c530a4a7f134b85ac25deee70fdd8` |
| `data/certificate_ratio5.txt` | the tables of Section 5 for a, b ≥ 5 and ratio at most 5 | `66d50f3de0a4882e840c6bad48048521ab06700931d3b60746516fad98a2b033` |
| `data/certificate_4_5.txt` | the tables of Section 6 for (4,5) | `4ac0098865c7671007ce852024d769b77b6e341ef98f883f33033d8280cc228f` |
| `data/certificate_3_4.txt` | the tables of Section 6 for (3,4) | `33f910f2be478a8fd165a44e19cc25e0e058021b342c10d6b5f6d4933d9662e0` |
| `programs/check_ratio.py` | Proposition 7 | `062373cca60d32578fdb3f49f5d186cee3a9a8a998dc9ad7abb5d0c820ca7d4b` |
| `programs/test_ratio.py` | tests and controls for `check_ratio.py` | `28bc47a20224092886278fb367a54a744fb70dcc3d335ff1c22cd83c9e1f317a` |
| `programs/check_pair.py` | Proposition 9 | `a3a06dd1040f72c6ae84dd60204410c8a7165695b349fd5b8be51ce08d26ef3c` |
| `programs/test_pair.py` | tests and controls for `check_pair.py`; the constants C of Section 6 | `22dc7ebf422fce9023ed01970476cdd767dfe8e3fa6818f86197ab59dac9b5dd` |
| `programs/check_packings.py` | the packings S and V, the comparison in Section 2, the steps of Section 3 on examples | `80be58b64bb3486e916a9312824a955d2bcfbb9b5927020f2f55e04d9e4ea0e4` |
| `lean/BarPackings.lean` | the Lean proof of Theorems 1 and 2 | `22c8cdbe85f626b3af35797a519588490c26f1c735ad2610801b6c87deb86bd6` |
| `lean/README.md` | what is proved in Lean, and how to check it | `3ac9da8a80126345a10bdfd3e666149f6431fadf5ab2e3c6aa0b55889600a8b7` |
