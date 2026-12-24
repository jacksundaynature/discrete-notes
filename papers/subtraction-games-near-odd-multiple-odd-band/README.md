# Status and reproduction

*Subtraction games {a, b, c} with b near an odd multiple of a, II: the odd band* ([paper.md](paper.md)). AMR-2026-048. Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Review status

- **ANS-576** (Codex; [report](../../reviews/ANS-576-codex-048.md)) reviewed the text of this paper. Verdict: Theorems 1, 2 and 3 are proved under their stated hypotheses. All points of the request were found proved or correct, with one exception of scope: the draft said that the two families in Section 1 show that the bound $C$ depends on $a$. They have $M=1$, and the paper assumes $M\ge2$, so they do not show this for the range of the theorem. No theorem is affected. The report also proposed to say in Lemma 8 that only indices are meant for which the sequences are defined.
- **Limits of ANS-576.** The reviewer read our arguments before completing every derivation of its own, so the review was not blind. It did not run our full set of programs again, because a setting of its environment prevented this; it compared parts of the results with programs of its own (the numbers are in Section 12 of `paper.md`). It did not check the literature. It does not discuss the proofs of Lemmas 1, 2, 6, 9 and 12 one by one.
- **Changes after ANS-576. They have not been reviewed.** In `paper.md`: the status note; in Section 1 the paragraph on the bound $C$ and the paragraph on the review, which replaces a table; the words "(not reviewed)" at Theorems 2 and 3 and the corresponding sentences at the beginning of Sections 10 and 11 were removed; the clause on the indices in Lemma 8; the sentences on ANS-576 at the end of Section 12; the time of the last search in Section 13; one sentence in Section 15. In `programs/check_threshold.py`: the comment in the first line. This README. No theorem, no other statement and no proof was changed, and the outputs of the programs are the same.
- Version 2 only adds a sentence in Section 1, a sentence at the end of Section 14, the reference [III] and this remark; they **have not been reviewed**.

Earlier notes were reviewed by Codex, too. The notes are not published here. The numbers of theorems, lemmas and lines in these three reports are those of the notes; a remark at the end of each report gives the numbers in `paper.md`.

- **ANS-564** ([report](../../reviews/ANS-564-codex-oddband.md); the case $\sigma=+1$ of Theorem 1, with divisibility only in the three rows (H)): a gap in the text as written, repairable; the period table proved after the repairs that the report gives. The gaps were the use of a statement on finitely many turns for infinitely many, and the argument for $\ell(c+h)-\ell(c)$. Wrong were a wording by which the bound $C$ would not depend on $a$, and two examples in which the predicted and the actual period were exchanged.
- **ANS-567** ([report](../../reviews/ANS-567-codex-oddband-minus.md); $\sigma=-1$): a gap in the argument for $\ell(c+h)-\ell(c)$, repaired in the report; the period table proved with the repairs of ANS-564. Wrong were the same wording on $C$ and the sentence that the slope of $\ell$ in $c$ is a multiple of $h$ (it is an integer; the increment for the step $h$ is a multiple of $h$).
- **ANS-570** ([report](../../reviews/ANS-570-codex-oddband-exact.md); the exact period in the rows (H)): proved, with the first two notes as repaired.

ANS-576 confirms that these repairs and corrections were made. Theorem 2 with Section 10, the values $2$ and $3$ in Lemmas 3 and 4, and Theorem 3 with Section 11 were reviewed for the first time in ANS-576.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Reviewed |
|---|---|---|---|
| Theorem 1, rows (A), (B) | proof by hand | Sections 2 to 8 | ANS-576; earlier notes: ANS-564, ANS-567 |
| Theorem 1, rows (H) | proof by hand | Sections 2 to 9 | ANS-576; earlier notes: ANS-564, ANS-567, ANS-570 |
| Theorem 1, $\ell(c+h)-\ell(c)$ | proof by hand | Lemma 8, Section 8.5 | ANS-576; the argument was proposed in ANS-564 and ANS-567 |
| Theorem 2 | proof by hand | Section 10 | ANS-576 |
| Theorem 3 | proof by hand | Section 11 | ANS-576 |
| Formula and exception for $\sigma=-1$, $D\lt a\lt2D$ | computation | `check_preperiod.py` | not checked; ANS-576 says that this is not proved here |
| The two families with $M=1$ in Section 1 | proof by hand in ANS-564, ANS-567; computation for $a\le100$ | `check_threshold.py` | found by the reviewer; values computed again in ANS-576 for $a\le100$ |
| $T\le2N-3$ in the cases (A), (B) | computation | `check_turns.py` | ANS-564 repeated the computation |
| Section 13 | literature | sources named there | no |

## Reproduction

Python 3.9 or later, standard library only, and a C compiler.

```
cd data
sh ../programs/run_all.sh new      # all checks; about a minute
diff -r new logs                   # no output
```

One game, here {7, 40, 258}:

```
cd programs
python3 formula.py 7 40 258        # prints the parameters, p, T and l
```

## Files

| Path | Contents |
|---|---|
| `programs/core.py` | the recurrence (3), the map $G$, the packets, the formulas of Theorems 1 and 2 |
| `programs/formula.py` | the formulas for one game |
| `programs/check_recurrence.py` | (4), (5), Lemmas 1 and 2 |
| `programs/check_words.py` | Lemmas 3 and 4 |
| `programs/check_turns.py` | Lemmas 5 to 7, Lemma 8 (a) |
| `programs/check_late.py` | Lemma 8 (b), Section 8.1 for $\sigma=-1$ |
| `programs/check_packets.py` | Section 9 |
| `programs/check_preperiod.py` | Section 10, Theorem 2 against `direct.c` |
| `programs/check_bound.py` | Section 11, Theorem 3 |
| `programs/check_period.py` | Theorem 1 against `direct.c` |
| `programs/check_threshold.py` | the two families, small $c$ |
| `programs/direct.c` | least preperiod and least period from the definition |
| `programs/run_all.sh` | all checks |
| `data/logs/` | saved outputs |
| `SHA256SUMS` | check sums of all other files |

## Licence

Apache License 2.0.
