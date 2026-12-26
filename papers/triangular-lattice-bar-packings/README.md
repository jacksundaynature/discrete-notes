# AMR-2026-070: status and reproduction

*Sparse maximal packings of bars on the triangular lattice* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed. No human has checked any proof, computation or citation.

Bars of k consecutive cells are placed in the three directions of the triangular lattice, without overlap and so that no further bar can be added. t(k) is the infimum of the density of covered cells. The report proves 3k/(2k² + 1) ≤ t(k) ≤ 2k/(k² + 1) for every k ≥ 2 and, with a finite certificate, liminf k·t(k) ≥ 54341/31250 = 1.738912 (since version 3; 28/17 = 1.647… in versions 1 and 2). Version 4 improved the lower bounds for k = 3, 4, 5 to 0.542961, 0.410256 and 0.331320. Version 2 added a lower bound in terms of Fibonacci numbers for k ≤ 60, which is the best one of the report for most k between 10 and 59. The value is determined only for k = 2. Novelty is not claimed.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1(a): lower bound, t(2) = 2/3 | proof | Lemma 2, Corollary 4 | ANS-649, with a different arrangement of the same argument |
| Theorem 1(a): upper bound | proof | Proposition 9; `packings.py` for k ≤ 60 | ANS-649, own program for k ≤ 100 |
| Theorem 1(a), t(3) ≥ 1/2, Proposition 9 and the upper bounds of Theorem 1(c) for k = 3, 4, 5, 6, a second time | Lean | [lean/TriangularLatticeBarPackings.lean](lean/TriangularLatticeBarPackings.lean): `theorem1_a`, `t_two`, `t_three`, `prop9`, `table_bounds`; compiled twice by Claude | ANS-711: definitions and main theorems compared with the paper; Lean not run |
| Theorem 1(b), the constant 1.738912 | proof and computation (exact) | Lemma 5, Theorem 6; `windows_blocks.cpp`, `windows_second.py` with 141 windows | ANS-681, own program (`windows_fourth.cpp`) |
| Theorem 1(b), the bound for k divisible by 4 | proof and computation (exact) | Lemma 5, Theorem 6; `windows_any.cpp`, `windows_blocks.cpp`, `windows_second.py` with 111 windows | ANS-668, own program (`windows_third.cpp`) |
| Theorem 1(b), the bound for even k | proof and computation (exact) | Lemma 5, Theorem 6; `windows.cpp` | ANS-649, own program |
| Theorem 1(c), lower bounds for k = 3, 4, 5 | proof and computation (exact) | Proposition 8; `strip.cpp`, `strip_check.cpp`, `strip_small.py` | ANS-692: the proof for k = 3, and the transitions for heights 3 and 4 with its own program; ANS-701: the proof for k = 3, 4, 5, `strip_check.cpp` read and run on our three files of potentials, all accepted; no second program for these three computations |
| Theorem 1(c), lower bounds for k = 6 to 9 | proof and computation (exact) | Proposition 3; `side.cpp` | ANS-656, own program (`side_second.cpp`) |
| Theorem 1(c), upper bounds | explicit packings (exact check) | `data/packings.json`, `packings.py` | ANS-649, own program |
| Theorem 1(d), Theorem 10(c) | proof and computation (exact) | Section 8; `labels.cpp`, `side_bars.cpp` for k ≤ 20 | ANS-660: `labels.cpp` run again for k ≤ 60, own program (`side_third.py`) for k ≤ 20; ANS-666: the English text, `labels.cpp` run again for k ≤ 60 |
| Theorem 10(a), (b): growth of d_k | proof | Section 8; `one_side.py` for examples | ANS-660 (found a gap in Lemma 14 and repaired it); ANS-666: the English text |
| d_k = D_k for every k | conjecture | Theorem 10(c) | no |
| Corollary 7 (segments) | proof and computation (exact) | Section 5; `windows_blocks.cpp`, `windows_second.py`, `lemma.py` | ANS-649 (found a gap and repaired it), ANS-656; ANS-668 and ANS-681 for m = 4 |
| Proposition 15 (limit of the method of Section 4 for m = 2, 4, 6) | proof and computation (exact) | Section 10; `ceilings.py` | ANS-692 and ANS-701, own programs |
| No better packing for k = 3 with at most 48 cells per period | heuristic (floating point) | Section 7; not included | no |

The reviews [ANS-649](../../reviews/ANS-649-codex-tri1.md) and [ANS-656](../../reviews/ANS-656-codex-tri-confirm.md), by OpenAI Codex, are about a working note with the same results, not about this English text. In the note Proposition 3, Lemma 5, Theorem 6, Corollary 7, Proposition 8 and Proposition 9 of versions 1 to 3 have the names Theorem 8, Lemma 2, Theorem 3, Corollary 5, Theorem 6 and Proposition 7. The old Proposition 8, about finite regions, is no longer in the report. ANS-649 found a gap in the proof of the bound for segments and repaired it, and asked for some definitions and sentences to be made precise. Its run for k = 4 was interrupted; we ran the same program to the end. ANS-656 found the changed and new parts correct. [ANS-660](../../reviews/ANS-660-codex-tri-dk.md) is about a second working note, with the results of Section 8. In that note Lemmas 11 to 14 have the names Lemma 1 to Lemma 4, and `labels.cpp` and `side_bars.cpp` have the names `relax.cpp` and `dk.cpp`. [ANS-666](../../reviews/ANS-666-codex-tri-v2-confirm.md) is about a draft of version 2 of this English text, namely Section 8, Theorem 1(d) and the descriptions of the reviews and changes. It found no mathematical error and asked for one change of wording before the table in Section 8, which was made. After it only that passage and the descriptions of the reviews were changed in version 2. [ANS-668](../../reviews/ANS-668-codex-tri-m4.md) is about a third working note, with the certificate for m = 4 and 111 windows (version 3). It found all claims proved and recomputed the least weight with its own program. It found that `windows_second.py`, then called `second.py`, accepted the invalid factor M = 0 and then reported a false result; the certificate itself was not affected. The program now tests M and the signs, and stops if the search was not completed. [ANS-681](../../reviews/ANS-681-codex-tri-141.md) is about the certificate with 141 windows and `windows_blocks.cpp`, then called `pdb.cpp`. It found all claims proved and recomputed the least weight with its own program. It found that `windows_blocks.cpp` did not reject weights outside the range of its integers; the certificate itself was not affected. After it the programs `windows_blocks.cpp` and `windows_second.cpp` got tests of the ranges, and `windows_blocks.py` was rewritten without NumPy; it passes on the exit status. [ANS-692](../../reviews/ANS-692-codex-tri-t3-ceiling.md) is about two more working notes, with the strip for k = 3 and with Proposition 15 (version 4). It found the proofs correct and checked the families of Proposition 15 with its own program. It could not run the computation for the strip of height 9, so the number for k = 3 was not confirmed. It found that the program that tests the certificate, then called `check.cpp` and only for k = 3, did not limit mu; `strip_check.cpp` does. [ANS-701](../../reviews/ANS-701-codex-strip-bounds.md) is about Section 6 and Proposition 15 in a draft of version 4 of this English text. It found both proved, with no correction. It read `strip_check.cpp`, then called `checkk.cpp`, found that it tests every transition and that no integer can overflow, and ran it on our three files of potentials: all three were accepted. It did not write a second program for these computations, and it did not run `strip.cpp` or `run_checks.sh`. After it only the descriptions of the reviews, of the files and of the changes were changed in version 4, and the Lean file and the statements about it were added. [ANS-711](../../reviews/ANS-711-codex-070-lean.md) is about the Lean file. It found the definitions and seven theorems adequate and did not run Lean. It asked for two corrections in descriptions, which were made. Theorem 1(b) and (d), the certificates and all lower bounds in the table of Theorem 1(c), Corollary 7, Section 8 and Proposition 15 are not in Lean. The rest of the English text of the changes of versions 3 and 4 was not reviewed.

## Reproduce

Run from this folder.

```
bash run_checks.sh
```

It ends with `ALL CHECKS PASSED` and exit status 0 only if every check prints the expected line. It takes about 25 minutes on an Apple M4 Max, about 2.3 GB of memory and up to 1.3 GB in the temporary folder. It needs a C++17 compiler and the standard library of Python 3 (we used 3.9.6). It writes only to a temporary folder. The programs stop by themselves if the number of states becomes too large.

### The three files of potentials (Section 6)

They are not in the repository because of their size. `run_checks.sh` makes each of them, tests it with `strip_check.cpp` and deletes it. For the lower bounds only the test matters. To make one file and keep it, here for k = 3 (H = 9):

```
c++ -O2 -std=c++17 -pthread -o strip programs/strip.cpp
c++ -O2 -std=c++17 -pthread -o strip_check programs/strip_check.cpp
W=$(tail -n +2 data/strip_k3.txt)
./strip 3 9 120 build g3
echo "360 60 180987 $W" | ./strip 3 9 120 dump g3
echo "$W" | ./strip_check 3 9 180987 1000000 g3.pot
shasum -a 256 g3.pot
```

For the other two, use `data/strip_k4.txt` or `data/strip_k5.txt` and replace 3, 9, 180987 and 360 by k, H, mu and the number of sweeps in the table. The number of sweeps can change the file, but a file is a proof whenever `strip_check.cpp` accepts it. For k = 5 `run_checks.sh` uses 360 sweeps, so the file that it makes and tests is different from the one in the table, which the reviewer tested; `strip_check.cpp` accepts both. With the numbers in the table we made the three files again on 2026-12-26 and got the SHA-256 values of the files that the reviewer tested:

| k | H | mu | sweeps | bytes | SHA-256 |
|---|---|---|---|---|---|
| 3 | 9 | 180987 | 360 | 68568100 | b6d947be2d59a47c3e2db6134bc8ec068fb7ba443609f51f2ab9d5a44db239e2 |
| 4 | 8 | 102564 | 360 | 197897944 | 326ac021aa3030c7b13ffe849f5b8e3fc728b216f3e2346f36663cf786d52743 |
| 5 | 7 | 66264 | 180 | 131005408 | 5d3aac83888a06cb7f49297b759b5795a1ee40971ade76ee029c4843643feafe |

## Files

- `lean/`: the Lean file, with its own [README](lean/README.md), which says what is proved and how to check it. `run_checks.sh` does not run Lean.
- `data/packings.json`: the packings of Section 7. A bar is given by its direction (1, 2, 3) and its first residue.
- `data/windows_21.txt`, `windows_57.txt`: the certificates of Section 4 with m = 2. First line m, n, S; then d, e, x, y and the weight.
- `data/windows_111.txt`, `windows_141.txt`: the certificates with m = 4. First line m, the number of windows, S; then the same as above.
- `data/strip_k3.txt`, `strip_k4.txt`, `strip_k5.txt`: the weights of Section 6. First line k, H, S, mu; then the numbers a(0), …, a(H-1); then b(-k+1), …, b(H-1).
- `data/ceilings.json`: the families of Proposition 15, with the periods (C, 0) and (A, B) and the positions d, e, x, y.
- `data/*_dual.txt`: the coefficients of the linear lower bounds that the exhaustive programs use, see Section 9.
- `programs/packings.py`, `lemma.py`, `inequalities.py`, `windows.cpp`, `side.cpp`, `one_side.py`, `labels.cpp`, `side_bars.cpp`: see Section 9 of the paper.
- `programs/windows_any.cpp`, `windows_second.py`, `windows_second.cpp`, `windows_blocks.py`, `windows_blocks.cpp`, `windows_m4.py`: the checks for m = 4, see Section 9.
- `programs/windows_third.cpp`: the reviewer's program for the certificate with m = 4, unchanged. It reads `cert_111.txt` and `dual_111.txt` in the current folder and writes files there; `run_checks.sh` runs it in a temporary folder. According to ANS-668 it was written before the reviewer opened our programs.
- `programs/windows_fourth.cpp`: the same for 141 windows (ANS-681). It reads `dual_141.txt` in the current folder.
- `programs/strip.cpp`: computes the certificate for a strip (all states and the function p). `programs/strip_check.cpp`: tests it. `programs/strip_small.py`: compares both with the definition for small heights. `programs/strip_controls.py`: wrong inputs for `strip_check.cpp`.
- `programs/ceilings.py`: the check for Proposition 15.
- `programs/side_second.cpp`: the reviewer's program for Section 3, unchanged. According to ANS-656 it was written before the reviewer opened `side.cpp`.
- `programs/side_third.py`: the reviewer's program for Section 8, unchanged. It stops with an error after 45 seconds for one k.
- `output/run_checks.out`: the output of `run_checks.sh` on 2026-12-25.
