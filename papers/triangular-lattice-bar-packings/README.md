# AMR-2026-070: status and reproduction

*Sparse maximal packings of bars on the triangular lattice* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed. No human has checked any proof, computation or citation.

Bars of k consecutive cells are placed in the three directions of the triangular lattice, without overlap and so that no further bar can be added. t(k) is the infimum of the density of covered cells. The report proves 3k/(2k² + 1) ≤ t(k) ≤ 2k/(k² + 1) for every k ≥ 2 and, with a finite certificate, liminf k·t(k) ≥ 28/17. Version 2 adds a lower bound in terms of Fibonacci numbers for k ≤ 60, which is the best one of the report for most k between 10 and 59. The value is determined only for k = 2. Novelty is not claimed.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1(a): lower bound, t(2) = 2/3 | proof | Lemma 2, Corollary 4 | ANS-649, with a different arrangement of the same argument |
| Theorem 1(a): upper bound | proof | Proposition 9; `packings.py` for k ≤ 60 | ANS-649, own program for k ≤ 100 |
| Theorem 1(b) | proof and computation (exact) | Lemma 5, Theorem 6; `windows.cpp` | ANS-649, own program |
| Theorem 1(c), lower bounds for k = 3, 4, 5 | proof and computation (exact) | Proposition 8; `cells.cpp` | ANS-649 for k = 3; the reviewer's program run by us for k = 3, 4, 5 |
| Theorem 1(c), lower bounds for k = 6 to 9 | proof and computation (exact) | Proposition 3; `side.cpp` | ANS-656, own program (`side_second.cpp`) |
| Theorem 1(c), upper bounds | explicit packings (exact check) | `data/packings.json`, `packings.py` | ANS-649, own program |
| Theorem 1(d), Theorem 10(c) | proof and computation (exact) | Section 8; `labels.cpp`, `side_bars.cpp` for k ≤ 20 | ANS-660: `labels.cpp` run again for k ≤ 60, own program (`side_third.py`) for k ≤ 20; ANS-666: the English text, `labels.cpp` run again for k ≤ 60 |
| Theorem 10(a), (b): growth of d_k | proof | Section 8; `one_side.py` for examples | ANS-660 (found a gap in Lemma 14 and repaired it); ANS-666: the English text |
| d_k = D_k for every k | conjecture | Theorem 10(c) | no |
| Corollary 7 (segments) | proof and computation (exact) | Section 5; `windows.cpp`, `lemma.py` | ANS-649 (found a gap and repaired it), ANS-656 |
| No better packing for k = 3 with at most 48 cells per period | heuristic (floating point) | Section 7; not included | no |

The reviews [ANS-649](../../reviews/ANS-649-codex-tri1.md) and [ANS-656](../../reviews/ANS-656-codex-tri-confirm.md), by OpenAI Codex, are about a working note with the same results, not about this English text. In the note Proposition 3, Lemma 5, Theorem 6, Corollary 7, Proposition 8 and Proposition 9 have the names Theorem 8, Lemma 2, Theorem 3, Corollary 5, Theorem 6 and Proposition 7. ANS-649 found a gap in the proof of the bound for segments and repaired it, and asked for some definitions and sentences to be made precise. Its run for k = 4 was interrupted; we ran the same program to the end. ANS-656 found the changed and new parts correct. [ANS-660](../../reviews/ANS-660-codex-tri-dk.md) is about a second working note, with the results of Section 8. In that note Lemmas 11 to 14 have the names Lemma 1 to Lemma 4, and `labels.cpp` and `side_bars.cpp` have the names `relax.cpp` and `dk.cpp`. [ANS-666](../../reviews/ANS-666-codex-tri-v2-confirm.md) is about a draft of version 2 of this English text, namely Section 8, Theorem 1(d) and the descriptions of the reviews and changes. It found no mathematical error and asked for one change of wording before the table in Section 8, which was made. After it only that passage and the descriptions of the reviews were changed.

## Reproduce

Run from this folder.

```
bash run_checks.sh
```

It ends with `ALL CHECKS PASSED` and exit status 0 only if every check prints the expected line. It takes about 13 minutes on an Apple M4 Max and about 500 MB of memory. It needs a C++17 compiler and the standard library of Python 3 (we used 3.9.6). It writes only to a temporary folder. The programs stop by themselves if the number of states becomes too large.

## Files

- `data/packings.json`: the packings of Section 7. A bar is given by its direction (1, 2, 3) and its first residue.
- `data/windows_21.txt`, `windows_57.txt`: the certificates of Section 4. First line m, n, S; then d, e, x, y and the weight.
- `data/cells_k3.txt`, `cells_k4.txt`, `cells_k5.txt`: the weights of Section 6. First line k, 4, S; then the direction, the first cell of the bar and the weight.
- `data/*_dual.txt`: the coefficients of the linear lower bounds that the exhaustive programs use, see Section 9.
- `programs/packings.py`, `lemma.py`, `inequalities.py`, `windows.cpp`, `cells.cpp`, `side.cpp`, `one_side.py`, `labels.cpp`, `side_bars.cpp`: see Section 9 of the paper.
- `programs/cells_second.cpp`: the reviewer's program for Section 6, unchanged. According to its first lines it was written before the reviewer read our program.
- `programs/side_second.cpp`: the reviewer's program for Section 3, unchanged. According to ANS-656 it was written before the reviewer opened `side.cpp`.
- `programs/side_third.py`: the reviewer's program for Section 8, unchanged. It stops with an error after 45 seconds for one k.
- `output/run_checks.out`: the output of `run_checks.sh` on 2026-12-25.
