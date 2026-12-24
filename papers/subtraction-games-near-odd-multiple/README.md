# Status and reproduction

*Subtraction games {a, b, c} with b near an odd multiple of a: explicit preperiods for large c* ([paper.md](paper.md)). AMR-2026-046. Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Review status

- **ANS-536** (Codex; not published here) reviewed an earlier note in Japanese with the case $\delta=1$. It found a gap in the initial condition of the main lemma, which can be repaired, and the theorem proved after the repair. The reviewer compared 10,898 games with $\delta=1$ with a separately written program.
- **ANS-546** (Codex) reviewed an earlier note in Japanese with Theorem 1 for the classes (C). Verdict: proved, after the restriction of Lemma 3 to $T\ge1$. The report also asked for a clearer wording of Lemma 8 and corrected the description of the range of one check. The reviewer compared the note with separately written programs.
- **ANS-553** (Codex) reviewed the text of this paper. Verdict: proved, for every mathematical point in the request (the corrections after ANS-546, the class (Z), the identity (F) and the tail in Lemma 5, Lemmas 2 and 12, the induction in Section 8, the least period, the comparison with [M]); no change was asked for. The report does not discuss the proofs of Propositions 2 and 3 in Section 9. **The reviewer read the programs but did not run them**: the attempt stopped in its environment before compilation, so the numbers of our programs were not reproduced in this review.
- After ANS-553 no statement, no proof and no program was changed. The following changes **have not been reviewed**: the report number and the date line, the status note, the sentence on ANS-553 in Section 10 and the sentence on the reports in Section 13 of `paper.md`, and this README.
- Version 2 only adds a sentence at the end of Section 1, the reference [II] and this remark; they **have not been reviewed**.

Compared with the notes reviewed in ANS-536 and ANS-546, the following is new. ANS-553 reviewed these points, except the proof of Proposition 3, and it did not run the programs:

- the class (Z) for $\delta\ge2$ in Theorem 1, with Lemma 11 (only $\delta=1$ was in the reviewed note), and its cases in Lemmas 5 and 6;
- the identities (F) in part (3) of the proof of Lemma 6: one of them had a wrong index in the note, where only an inequality that follows from both versions was used;
- two reasons in the proof of Lemma 5 (the tail after a negative unit), which were wrong or missing in the note; the statement of the lemma is the same;
- Lemma 2 for all $\delta$, which now carries the case $T=0$, and the proof of Lemma 12 by one table;
- the induction at the beginning of Section 8, which spells out how the phase and the bound for $c$ are used;
- the proof of the least period, which follows the proposal in ANS-546;
- the self-contained proof of Proposition 3, and the comparison with Manabe's Table 1;
- the programs, which were written again in one folder.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1, classes (C) | proof by hand | Sections 3 to 8 | ANS-553; ANS-546 (earlier note), also with its own program |
| Theorem 1, class (Z) | proof by hand | Lemmas 5, 6, 11, Section 8 | ANS-553; $\delta=1$ also ANS-536 (earlier note), with its own program |
| Proposition 2 | proof by hand; known [M] for $\gcd(a,b,c)=1$ | Section 9 | $\delta=1$: ANS-536; $\delta\ge2$: proof not reviewed; comparison with [M]: ANS-553 |
| Proposition 3 | proof by hand; known [M] | Section 9 | ANS-536 (earlier version of the proof); comparison with [M]: ANS-553 |
| Corollary 4 | follows from the above | Section 1 | not reviewed in this form |
| List of open residues, end of Section 1 | literature [M] and computation | `check_theorem.py` | not checked separately |
| Numbers in Section 10 | computation | `data/logs/` | in part ANS-536 and ANS-546 (with their own programs); not run in ANS-553 |
| Section 11 | literature | sources named there | in part ANS-546; [M] in ANS-553 |

## Reproduction

Python 3.9 or later, standard library only, and a C compiler.

```
cd data
sh ../programs/run_all.sh new      # all checks; less than a minute
diff -r new logs                   # no output
```

The period and the preperiod of one game, here {3, 7, 70}:

```
cd programs
python3 formula.py 3 7 70          # prints the case, T, the preperiod and the period
```

## Files

| Path | Contents |
|---|---|
| `programs/words.py` | the words of Section 3 and Lemmas 10 to 12, the numbers $T$, $\rho$, and the formulas of Theorem 1 |
| `programs/formula.py` | Theorem 1 and Propositions 2 and 3 for one game |
| `programs/check_words.py` | first words, (R), (S), Lemmas 2 to 5 and 7, (F), the statements of Section 8, with wrong inputs |
| `programs/direct.c` | least preperiod and least period from the definition |
| `programs/check_theorem.py` | the formulas against `direct.c`; the comparison with Table 1 of [M] |
| `programs/run_all.sh` | all checks |
| `data/logs/` | saved outputs |
| `SHA256SUMS` | check sums of all other files |

## Licence

Apache License 2.0.
