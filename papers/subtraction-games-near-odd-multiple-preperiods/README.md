# Status and reproduction

*Subtraction games {a, b, c} with b near an odd multiple of a, III: preperiods in the odd band* ([paper.md](paper.md)). AMR-2026-056. Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Review status

- **ANS-592** ([report](../../reviews/ANS-592-codex-056.md)) is about the text of `paper.md`. Verdict: correct. Theorems 1 to 3 and Corollary 4 reproduce the results of the notes with the repairs, and the arguments that are not in the notes are valid. The report recommends to say more clearly in Section 8.1 in which word of brackets the count is made. This was done.
- **Limits of ANS-592.** It is a confirmation, not blind and not a new complete review. The reviewer could not run our set of programs to the end, because of settings of its environment; it used programs of its own on smaller ranges. Of Section 10 it checked the paragraph on the case $a=1$.
- **Changes after ANS-592. They have not been reviewed.** In `paper.md`: the paragraph "The count" in Section 8.1, the status note and Section 12. This README. No theorem, no formula and no program was changed.

The theorems and most of the proofs come from three earlier notes, which are not published here. Codex reviewed the notes in two reports:

- **ANS-583** ([report](../../reviews/ANS-583-codex-oddband-outer-rows.md); Theorem 1, Lemma 1, the least period, the bound for $T$). Verdict: the statements are proved, with one repair. The proof of the least period used that no run of zeros is empty. This is false for $\sigma=+1$, $D=a$, for example for {1, 4, 23}. The report repairs the argument with the runs of odd values.
- **ANS-586** ([report](../../reviews/ANS-586-codex-oddband-small-a.md); Theorem 2, Lemmas 3 to 6, Theorem 3). Verdict: the statements are proved, with one repair. The proof of Lemma 4 used the formulas for the profiles without saying for which places they hold. The report repairs this with the windows (10).

The numbers in the reports are those of the notes:

| In the reports | In `paper.md` |
|---|---|
| Theorem 4 | Theorem 1 |
| Theorem 5 | the bound in Corollary 4 |
| Theorem 6 | Theorem 2 |
| Theorem 7 | Theorem 3 |
| Lemmas P, Q, R, S, C | Lemmas 1, 3, 4, 5, 6 |
| (28); (29), (30), (31); (32) | (20); (15), (16), (17); (18) |

**Limits of these two reports.** The reviewer read our proofs before completing every derivation of its own, so the reviews were not blind. The reviewer did not check the literature.

**What was written after these two reports** is listed in Section 12 of `paper.md`; ANS-592 found it correct, with the exceptions named there. Two items correct slips that were in the notes and that the two reports did not mention: the comparison of $x_K$ and $x'_K$ for $K\lt N$, where $x'_K$ can be negative, and an index in the proof of (17). No theorem is affected.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Reviewed |
|---|---|---|---|
| Theorem 1 | proof by hand | Sections 3 to 6 | ANS-592; in the notes: ANS-583 |
| Theorem 2 | proof by hand | Section 7 | ANS-592; in the notes: ANS-586 |
| Theorem 3 | proof by hand | Sections 8.1 to 8.3 | ANS-592; in the notes: ANS-586 |
| Corollary 4 | proof by hand | Section 8.4 | ANS-592; the bound also ANS-583, ANS-586 |
| Lemma 2 | proof by hand | Section 3 | ANS-592; ANS-586 has the repair in another form |
| The slope of $\ell$ (Section 1) | proof by hand | from the tables | ANS-592 |
| Preperiods are different for outcomes and Grundy values if $a=1$ | literature and computation, 30 games | `check_preperiod.py` | ANS-592: the sources, and 30 games with its own program |
| The Farey observation (Section 11) | computation | `check_turns.py` | no; ANS-586 calls it numerical |
| Section 10 | literature | sources named there | only the case $a=1$: ANS-592 |

## Reproduction

Python 3.9 or later, standard library only, and a C compiler.

```
cd data
sh ../programs/run_all.sh new      # all checks; about half a minute
diff -r new logs                   # no output
```

One game, here {7, 40, 304}:

```
cd programs
python3 formula.py 7 40 304        # prints the parameters, p, T and l
```

## Files

| Path | Contents |
|---|---|
| `programs/core.py` | the recurrence (4), the packets, the formulas of Theorems 1 to 3 |
| `programs/formula.py` | the formulas for one game |
| `programs/check_profiles.py` | Sections 3 to 5 |
| `programs/check_preperiod.py` | Theorems 1 and 2 against `direct.c`; the outcomes for $a=1$ |
| `programs/check_small_a.py` | Section 7 |
| `programs/check_turns.py` | Section 8 and the observation in Section 11 |
| `programs/direct.c` | least preperiod and least period from the definition |
| `programs/run_all.sh` | all checks |
| `data/logs/` | saved outputs |
| `SHA256SUMS` | check sums of all other files |

## Licence

Apache License 2.0.
