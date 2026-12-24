# Status and reproduction

*Subtraction games {a, b, c} with b near an odd multiple of a: a supplement to Part I* ([paper.md](paper.md)). AMR-2026-059, a supplement to AMR-2026-046. Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Review status

- **ANS-594** (Codex) reviewed an earlier note in Japanese, which is not published here, with Theorem A, Proposition B and their proofs. Verdict: proved; no repair was needed. The report shows that the separate formula for $T=1$ is necessary, and that Proposition B is a row of the classification of Manabe.
- **ANS-600** (Codex) is a confirmation review of the text of `paper.md`. Verdict: correct for the four points in the request, which are the two statements, Section 2.3, the attribution of Proposition B, and what remains open together with the computed bound for $c$. No change was asked for.
- **Limits.** The reviews were not blind. The reviewer did not run our programs; it used separately written ones. Of the literature it read only the classification of Manabe.
- After ANS-600 no statement, no proof and no program was changed. The date line, the status note, Section 6 of `paper.md` and this README were changed; these changes **have not been reviewed**.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Reviewed |
|---|---|---|---|
| Theorem A | proof by hand, based on AMR-2026-046 | Section 2 | in the note: ANS-594; statement, Section 2.3 and the last difference in this text: ANS-600 |
| Proposition B | known [M]; proof by hand | Sections 1 and 3 | in the note: ANS-594; in this text: ANS-600 |
| The formulas hold for smaller $c$ | computation | `check_direct.py` | that it is marked as a computation, and 360 games with a separate program: ANS-600 |
| What remains open | from the literature and AMR-2026-046, 048 | Section 1 | ANS-600 |
| Section 5 | literature | sources named there | [M]: ANS-594, ANS-600; the rest: no |

## Reproduction

Python 3.9 or later, standard library only, and a C compiler.

```
cd data
sh ../programs/run_all.sh new      # all checks; less than a minute
diff -r new logs                   # no output
```

One game, here {7, 24, 340}:

```
cd programs
python3 formula.py 7 24 340        # prints N, delta, f, T, the preperiod and the period
```

## Files

| Path | Contents |
|---|---|
| `programs/check_supplement_words.py` | each step of Section 2 on words |
| `programs/check_direct.py` | Theorem A and Proposition B against `direct.c`; smaller $c$ |
| `programs/formula.py` | the formulas for one game |
| `programs/words.py`, `programs/check_words.py`, `programs/direct.c` | copies from AMR-2026-046 |
| `programs/run_all.sh` | all checks |
| `data/logs/` | saved outputs |
| `SHA256SUMS` | check sums of all other files |

## Licence

Apache License 2.0.
