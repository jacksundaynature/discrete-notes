# AMR-2026-032: status and reproduction

*How small can an MSTD set of dimension d be?* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| m(1) = 8, m(2) = 11, Lemma 4 | literature | Hegarty; Zhu; Wilcox for the example with eleven points | ANS-471 |
| Theorem 1(a), Lemma 5, the examples | proof | Section 3; `check_examples.py` | ANS-469 |
| Theorem 1(b): m(d) >= 2d - 64 sqrt(d) | proof | Section 5; `lower.py` tests the inequalities of Steps 1, 2 and 3(i) on examples and 400 random sets | ANS-485, ANS-497, with separate programs; the constants and the case k = 0 are due to these reports |
| Theorem 2: 13 <= m(3) <= 15 | proof, computer-assisted | Lemma 6, `flat5.cpp`, `flat6.cpp`, [SEARCH.md](SEARCH.md), logs in `data` | ANS-469 (eleven points), ANS-486 (twelve points): code audited, most runs repeated |
| Theorem 3 | proof | Section 4 | ANS-469 |
| Lemma 6 | proof | Section 6; `weight.py`, `centres.cpp` | ANS-485 |
| m(3) = 15; a constant larger than 2 in Theorem 1(b) | conjecture | none | |
| Section 8: infinitely many classes for every k >= 11 (theorem of Zhu) | Lean | `lean/MSTD.lean` | the statement was compared with Zhu's in ANS-471; the reviewer did not run Lean |

Reports: [ANS-469](../../reviews/ANS-469-codex-mstd-dim.md), [ANS-471](../../reviews/ANS-471-codex-mstd-prior.md), [ANS-485](../../reviews/ANS-485-codex-mstd-lower.md), [ANS-486](../../reviews/ANS-486-codex-mstd-m3-13.md), [ANS-497](../../reviews/ANS-497-codex-mstd-paper.md). The first four are about notes and programs, the last one about the whole text. After the last report only the case k = 0 in Section 5, status lines, file names and formatting were changed. `SEARCH.md` is a corrected translation of notes audited in ANS-486 and was not reviewed in this wording. The scripts `check_examples.py`, `check_controls.py`, `check_logs.py` and `run_search.sh`, and the logs for seven to ten points and for eleven points with p = 7 to 10, were made for this release and were not reviewed. The runs for eleven points give the same numbers of states as those in ANS-469.

## Reproduce

Run from this folder. Python 3, standard library only. The first three commands take seconds, the others less than two minutes.

```
python3 programs/check_examples.py      # the examples of Section 3 and glued sets
python3 programs/check_logs.py          # the saved logs are complete and contain no MSTD set
python3 programs/check_controls.py      # the controls
python3 programs/weight.py              # Lemma 6: the algebra and the numbers of centres
python3 programs/lower.py               # Section 5: the inequalities on examples and random sets
```

The outputs must agree with the files of the same name in `data`.

All searches again, one process, about an hour; needs a C++17 compiler with 128-bit integers (gcc or clang):

```
sh programs/run_search.sh OUT           # then: diff -r OUT data
```

Single files:

```
c++ -O2 -std=c++17 -o centres programs/centres.cpp && ./centres 12    # the numbers of centres by a separate count
cc -O2 -o brute programs/brute.c && ./brute 9 9 40 && ./brute 10 10 44    # data/controls/classes.txt
```

**Lean.** Lean 4.33.1 with Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474`. In a Lean project that has this Mathlib as a dependency, with `D` the absolute path of the folder `lean`:

```
lake env lean "$D/MSTD.lean"
```

This takes about 10 seconds and 2.3 GB of memory, and prints the axioms `propext`, `Classical.choice` and `Quot.sound`.

## Files

| Path | Contents |
|---|---|
| `SEARCH.md` | why the search is complete, arithmetic, controls |
| `programs/flat5.cpp`, `flat6.cpp`, `flat7.cpp` | the searches |
| `programs/run_search.sh` | all runs |
| `data/search_small`, `data/search12` | logs for at most eleven points and for twelve points |
| `data/controls` | outputs of the control runs, and the classes of nine and ten integers from `brute.c` |
| `lean/MSTD.lean` | Section 8 |
| `SHA256SUMS` | checksums of all files |

The preprint of Zhu is not included; see reference 3 of the paper.
