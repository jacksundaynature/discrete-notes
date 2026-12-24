# AMR-2026-041: status and reproduction

*Subtraction games {a, ka, c} with even k: an explicit preperiod, and the bound k − 1 for its slope* ([paper.md](paper.md)). A supplement to AMR-2026-035. Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Review status

- **ANS-522** (Codex) reviewed an earlier note in Japanese with Lemma 4 and the bounds of Theorem 2, and found them proved. The closed forms that are now Lemmas 5 and 6 were only computed in that note.
- **ANS-524** (Codex) reviewed the text of this paper. Verdicts: Theorems 1 and 2 and Corollary 3 proved, Lemmas 5 and 6 proved, no gap found.
- After ANS-524 no statement and no proof was changed. **ANS-530** (Codex) reviewed the following changes and ran the programs again. It found them correct, except that the reference to Zhang did not cover $k=4$:
  - the status note, the condition $M\ge2$ in the entry on Eriksson (asked for in the report), and Section 10;
  - Section 8: the entry on Zhang's formula for $a=1$, the descriptions of three more checks (Section 4, Lemma 6, the example of Theorem 2), the paragraph on the checks by the reviewer, and small changes in the wording;
  - the programs were written again in one folder, in English. The reviewer ran the earlier versions. All numbers in the paper that both versions compute are the same. The comparison with Zhang's formula is new.
- After ANS-530 only this reference (Section 8, and the comment in `programs/known.py`) and the statements about the review were changed.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemma 4 | proof by hand | Section 2 | ANS-522, ANS-524 |
| Theorem 2, bounds for $E$ and $\ell$ | proof by hand; uses Sections 5 and 6 of AMR-2026-035 | Section 4 | ANS-522, ANS-524 |
| Theorem 2, the example with $E=k-1$ | proof by hand | end of Section 6 | ANS-524 |
| Lemmas 5 and 6 | proof by hand; uses the states of AMR-2026-035 | Section 5 | ANS-524, also with its own program for $m\le24$ |
| Theorem 1 | proof by hand | Section 6 | ANS-524, also with its own program for 9,126 games |
| Corollary 3 | proof by hand | Section 7 | ANS-524 |
| Numerical checks in Section 8 | computation, not used in any proof | `data/logs/`, `codex_checks/` | ANS-524 (some of them, with the earlier programs); ANS-530 (all of `run_all.sh`) |
| Literature in Section 8 | limited search | – | ANS-524 and ANS-530 compared entries with the sources; the search itself was not repeated |

## Reproduce

Python 3.9 or later, standard library only.

```
cd data
sh ../programs/run_all.sh new      # all checks; about two minutes
diff -r new logs                   # no output
```

The preperiod of one game, here {5, 20, 1000}:

```
cd programs
python3 formula.py 4 5 1000        # k a c; prints the preperiod, p0, E and the survivor
```

The programs of the reviewer, with a C++ compiler:

```
cd codex_checks
python3 local_check.py | cmp - local_check.log
python3 ../programs/make_expected.py                 # writes replay_expected.tsv from Theorem 1
c++ -O2 -std=c++17 -o replay_independent replay_independent.cpp
./replay_independent | cmp - replay_independent.log
```

`replay_independent` computes the Grundy values without the other programs, and compares the preperiods with the list. The lines "REDUCIBLE" are expected: if no class survives, the theorem only says that the period divides $(k+1)a$.

## Files

| Path | Contents |
|---|---|
| `programs/formula.py` | Theorem 1; prints the preperiod of one game |
| `programs/check_formula.py` | Theorem 1 against the computed sequences, and $E$ against the state machine |
| `programs/tables.py` | Theorem 1 against the tables of AMR-2026-035; Corollary 3 |
| `programs/signs.py`, `steps.py` | Lemma 4, the survivors and $E$; the intermediate statements of Section 4 |
| `programs/positions.py` | Lemmas 5 and 6 |
| `programs/slope.py`, `known.py` | the example of Theorem 2; the formulas of Zhang and Eriksson for $a=1$ |
| `programs/states.py`, `rowcheck.py` | the state machine, direct computation; `rowcheck.py` is copied unchanged from AMR-2026-035 |
| `programs/make_expected.py`, `run_all.sh` | the list for the program of the reviewer; all checks |
| `data/table_k*.txt` | the tables of the preperiod for $k=4,6,8,10$, copied unchanged from AMR-2026-035 |
| `data/logs/` | saved outputs |
| `codex_checks/` | programs of the reviewer (ANS-524) with their outputs, unchanged |
| `SHA256SUMS` | check sums of all other files |

## Licence

Apache License 2.0.
