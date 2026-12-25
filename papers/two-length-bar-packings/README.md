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
| Theorem 4 and Proposition 9, a second time, as bounds for the covered cells in every square with the constants C of Section 6 | Lean (the certificates are checked in the Lean kernel) | `lean/Theorem4/`: `bound45`, `theorem4_45`, `bound34`, `theorem4_34` | ANS-655 (confirmation review, without building Lean); compiled twice by Claude |
| Proposition 11: all inequalities for the seven certificates of Section 13 | computation (exact, integers, exhaustive) | `check_fixed_b.cpp`; saved output in `logs/check_fixed_b_output.txt` | source audited and all 284 numbers of conditions derived separately in ANS-609, which could not run the C++ program; the full run was reproduced by a second run of the same program with identical output, and once more in ANS-626; `test_fixed_b.py` evaluates 15 of the 284 runs with separate code |
| Theorem 10: shorter length 4 to 8 and ratio above 5, in finite ranges | computer-assisted proof | Section 13 and Proposition 11 | ANS-609, for the working note; ANS-626, for Section 13 |
| Proposition 12, Theorem 13, Lemma 14: contacts between bars; the conjectured bound for packings without bad chains | proof | Section 14, checkable by hand; `test_contacts.py` for examples on tori | ANS-624, for the working note; ANS-640, for Section 14 |
| Theorem 15: a weaker lower bound for all a, b ≥ 4 | proof | Section 14, checkable by hand; `test_contacts.py` for the values | ANS-624, for the working note; ANS-640, for Section 14 |
| Conjecture 5 | conjecture | Section 7 gives numerical evidence for some pairs | – |
| Section 7: linear programs and search | floating-point computation and search, no proof | runs whose programs are not included | not reviewed |
| d(3,3) = 24/41 and d(a,a) = 2a/(a²+1) for a ≥ 4 | computer-assisted proofs | [AMR-2026-020](../maximal-bar-packings/paper.md), [AMR-2026-037](../goddard-bar-packings/paper.md) | see there |

ANS-533 ([report](../../reviews/ANS-533-codex-tromino-ab.md)), ANS-547 ([report](../../reviews/ANS-547-codex-tromino-a2.md)) and ANS-572 ([report](../../reviews/ANS-572-codex-bars-ab.md)) are about working notes that were written before this text. The certificates are the files that ANS-533 and ANS-572 checked. The programs were rewritten in English for this text. Their numbers agree with those of the reviewed versions. A confirmation review, ANS-577 ([report](../../reviews/ANS-577-codex-050-confirm.md)), checked the comparison in Section 2, Lemma 6 and its use, the proof of Theorem 4 and the statements about the earlier reviews, and found them correct. It ran all commands below and tried a failure in each program, which gave a nonzero exit status.

ANS-577 found one gap in the tests: `check_packings.py` tested the packing V with one bar removed for b from 2 to 12, but V itself only up to b = 9. After the review the missing test was put back with the code given in the report. The only other changes are one row of the table in Section 8, the statements about the review status, the provenance and the hashes. These changes have not been reviewed. ANS-577 was not a full audit of the text, and it did not cover Section 7, the literature searches or the citations.

Version 2 adds a Lean proof of Theorems 1 and 2, which none of the four reports covers. The density d(a,b) is not defined in Lean; the theorems are stated as inequalities for the number of covered cells in every square of N × N cells. In two places the Lean proof takes another route than Sections 2 and 3; see Section 12 of the paper and [lean/README.md](lean/README.md).

Version 3 adds Theorem 10. ANS-609 ([report](../../reviews/ANS-609-codex-bars-ratio6.md)) is about the working note in Japanese on which Section 13 is based, and about its program and certificates. It found the argument from the certificates to the plane proved, and the program correct and complete for the stated intervals, by an audit of the source. The referee could not compile the C++ program in its environment. The full C++ run was reproduced independently by a second run (the coordinating instance of Claude, same program), with output identical to the saved log. The certificates are published unchanged. In `check_fixed_b.cpp` and `test_fixed_b.py` only comments and message texts were translated, and the names of the files changed. After this the full run was made once more, and all its numbers are those of the reviewed log.

ANS-609 found a gap in the description of the controls: the note said that one entry of F can be changed by a large amount without a failure, but did not name the entry. `controls_fixed_b.py` now contains such a control with two named entries, and it also records whether a rejection comes from an error in the input or from a negative value. A confirmation review of version 3, ANS-626 ([report](../../reviews/ANS-626-codex-050v3-confirm.md)), found Section 13, the translated programs and the new controls correct, and its full run of the C++ program gave the saved output. It compared the additions to Section 7 with our records of the runs, but did not repeat them. It asked for one correction in the wording, on when the checker reports an error in the input. The sentence in Section 13 and the comment in `controls_fixed_b.py` were changed as proposed. This change and the statements about ANS-626 were not reviewed.

Version 4 adds Section 14, with two theorems proved by hand. ANS-624 ([report](../../reviews/ANS-624-codex-bars-ratio7.md)) is about the working note in Japanese on which this section is based. It found both theorems and all steps proved, and wrote out the argument for the border of a square, which the note had left out. The text follows this argument. The report found two defects in the test programs of the note, which are not published: some failures were only printed, and the programs tested a fractional assignment of the gaps and not the one in the proof. `test_contacts.py` was written after the report; in it every statement is an assertion, and it uses the assignment of the proof. A confirmation review of version 4, ANS-640 ([report](../../reviews/ANS-640-codex-050v4-sec14.md)), found Section 14 and `test_contacts.py` correct, and its run of the program gave the saved output. It asked for one correction in the wording, on the arithmetic in `test_contacts.py`; it was made as proposed. After the review a paragraph in Section 7 on further numerical evidence was removed. These changes and the statements about this review were not reviewed.

Version 5 adds a Lean proof of the bounds of Theorem 4 for (3,4) and (4,5) ([lean/Theorem4/README.md](lean/Theorem4/README.md)). The tables of the two certificates are written into the Lean files, and Proposition 9 is checked for all steps in the Lean kernel; `lean/Theorem4/check_tables.py` and `check_tables34.py` compare the tables with the files in `data`. The bounds are proved with the constants C = 32709/875 and 28603/1300 of Section 6. The Lean proof checks all states that the rules allow, not only those that can be continued to the left; it shows with finer labels that every column of a maximal packing is in the table of legal columns; and it defines the label of an empty cell by the nearest covered cell to its left. Section 12 of the paper lists these differences. Version 6 adds the confirmation review ANS-655 ([report](../../reviews/ANS-655-codex-lean050-thm4.md)) of this Lean proof. It compared the definitions and the statements with the paper and checked that all states are checked, that the columns of a maximal packing are legal and that the labels of empty runs are right, and found these correct; it did not build Lean. It found one wrong number, the size of the largest blocks of steps (3,025, not 3,000), which was corrected in Section 12 and in `lean/Theorem4/README.md`. The formalizing agent compiled it, and the coordinating instance of Claude compiled it once more, separately, with the same result. Theorems 3, 10, 13 and 15 and Conjecture 5 are not formalized.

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

These commands are for Theorems 1 to 4. Together they take a little more than two minutes on an Apple M4 Max. The first three commands check the finite parts of Theorems 3 and 4. The constants in Theorem 4 are computed by the next two. Each program ends with exit status 0 only if its checks succeed. Do not use the option `-O` of Python, which switches off some of the tests. Requirements: Python 3, standard library only. These commands do not compile the Lean files; `lean/README.md` and `lean/Theorem4/README.md` say how to do this.

For Theorem 10, also from the folder `programs`:

```
sh run_fixed_b.sh
python3 test_fixed_b.py ../data/certificate_fixed_b4_9_24.txt 4 9 24 ../data/certificate_fixed_b4_24_28.txt 4 24 28 ../data/certificate_fixed_b5_26_50.txt 5 26 50 ../data/certificate_fixed_b5_50_60.txt 5 50 60 ../data/certificate_fixed_b6_30_90.txt 6 30 90 ../data/certificate_fixed_b7_35_105.txt 7 35 105 ../data/certificate_fixed_b8_40_120.txt 8 40 120
python3 controls_fixed_b.py
```

The first command is the finite part of the proof. It needs a C++17 compiler with 128-bit integers under the name `c++`, uses one processor core and took 164 seconds on an Apple M4 Max. It ends with exit status 0 only if all seven certificates pass. The other two are tests and controls and took 17 seconds and 376 seconds. Their outputs should be the files in `logs`.

For the statements in Section 14, which do not depend on it:

```
python3 test_contacts.py
```

It took 11 seconds, and its output should be `logs/test_contacts_output.txt`.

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
| `data/certificate_fixed_b4_9_24.txt` | the tables of Section 13 for b = 4 and 9 ≤ a ≤ 24 | `980ca56ed49d2b99c88f554dd2161b0630671a7fb603fcc9546b91c2f36a7a7b` |
| `data/certificate_fixed_b4_24_28.txt` | the tables of Section 13 for b = 4 and 24 ≤ a ≤ 28 | `54dba346573047859ca31552e7f2525f8131bffcca581fbc0bbe513b51eb49c8` |
| `data/certificate_fixed_b5_26_50.txt` | the tables of Section 13 for b = 5 and 26 ≤ a ≤ 50 | `074ecfb39e78c72e181acded2e88144bd728770b650d52b1bd8ae47611ed540c` |
| `data/certificate_fixed_b5_50_60.txt` | the tables of Section 13 for b = 5 and 50 ≤ a ≤ 60 | `868c88275cf5d6d0898bd164b5d7fe409e0d1f53f9677d0debf226428ace155f` |
| `data/certificate_fixed_b6_30_90.txt` | the tables of Section 13 for b = 6 and 30 ≤ a ≤ 90 | `4012dfb1f66df5afa189e0b2ea1023677f1d2e14e8ed5679c5aefcdeb99e0178` |
| `data/certificate_fixed_b7_35_105.txt` | the tables of Section 13 for b = 7 and 35 ≤ a ≤ 105 | `151e4a85ed4ac48870f7f04a181c194295afaf6b79e7377f1f285df8d8a1201b` |
| `data/certificate_fixed_b8_40_120.txt` | the tables of Section 13 for b = 8 and 40 ≤ a ≤ 120 | `158466cb6a33cc202e1f3c668f2e889007b58c56da92770c5520d3ea9fdaeabb` |
| `programs/check_fixed_b.cpp` | Proposition 11 | `8794d88ae2ca377413eff6fe9ee23e3ee5d801763431e845adaf140117e0f15a` |
| `programs/run_fixed_b.sh` | compiles `check_fixed_b.cpp` and checks the seven certificates | `c0cf7b35e5eed87ebc7749466a2cb25cd18bcb4c869f6253b658a8283435bc35` |
| `programs/test_fixed_b.py` | tests of `check_fixed_b.cpp` and the certificates of Section 13; uses `check_ratio.py` | `9dedabea42de0a44fb6a75add0d3aadeee5ba581f7e48cce18c19e0db52ee711` |
| `programs/controls_fixed_b.py` | controls for `check_fixed_b.cpp` | `b4f5a29dd99d176dec406446c742e696ea7ba67b99101f14e57e9c77b8828217` |
| `programs/test_contacts.py` | tests of the statements in Section 14 | `d1268bc8113606e94a6648ed0bb81f848b70ed1ef4aac8f7ced92318cecf7c48` |
| `logs/test_contacts_output.txt` | output of `test_contacts.py` | `6a7de9debf585b74cb4675fcb87bee5cba21d828c73af1a7d0b8b95a66ecba58` |
| `logs/check_fixed_b_output.txt` | output of `run_fixed_b.sh` | `90f9bc330cb92d2ac90a8b49f646b3d2ee693b08c5eac888e7b708bb1f83a8ea` |
| `logs/test_fixed_b_output.txt` | output of `test_fixed_b.py` | `3444ae370bd3d63b37bee59da0f790f57ef75f66b47b2935f5a1bc36a6841b9f` |
| `logs/controls_fixed_b_output.txt` | output of `controls_fixed_b.py` | `772317fd4dc2b98774f63e2d83a58c8937a2995c2e47446573de59c651f99114` |
| `lean/BarPackings.lean` | the Lean proof of Theorems 1 and 2 | `22c8cdbe85f626b3af35797a519588490c26f1c735ad2610801b6c87deb86bd6` |
| `lean/README.md` | what is proved in Lean, and how to check it | `4a79f385684fcb87544ab32d48cf3319a2bca24841c67af41d0e28d381259fae` |
| `lean/Theorem4/README.md` | the Lean proof of the bounds of Theorem 4: what is proved, the files, the differences from the text, and how to build it | `ead36aa70654a3abfb42b2ef1ee9839ef6ba3bb9df1507869034002799d9bc65` |
| `lean/Theorem4/SHA256SUMS` | the checksums of the other 16 files in `lean/Theorem4` (12 Lean files, `build.sh`, `check_tables.py`, `check_tables34.py`, `README.md`) | `5bc9e6fb536a32b5a4ce6b77e997af0a0da5d772dd1612df8235e87f9a091e35` |
