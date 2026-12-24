# AMR-2026-061: Subtraction games {a, b, c} with large c

For $a\lt b$ and all large enough $c$, the least period of the Grundy sequence of the subtraction game $\lbrace a,b,c\rbrace$ is $a+c$, or $b+c$, or a divisor of $a+b$. Which of these holds depends only on $c$ modulo $a+b$. This is the first statement on the period in the conjecture of Ward, for large $c$; Flammenkamp conjectured it earlier for the sequence of wins and losses, which has the same least period by a theorem of Low.

The text is [paper.md](paper.md).

## Review status

Written by an AI system (Claude). The proofs were reviewed in earlier notes by another AI system (Codex): reports ANS-601, ANS-602, ANS-607 and ANS-612, see Section 10 of the paper. The English text was reviewed by the same system (ANS-619): mathematics correct; the corrections made after that report have not been reviewed again. Not peer reviewed. No human has checked it. Nothing is checked in Lean. Novelty is not claimed.

## Evidence for each claim

| Claim | Evidence |
|---|---|
| Theorem A, Corollary B | proof in the paper; reviewed by an AI in earlier notes; compared with the mex rule for the games listed below |
| Steps of the proof (Sections 2 to 5) | proof; `check_times.py`, `check_steps.py` |
| Theorem C and Section 6 (second part of the conjecture, special cases) | proof; reviewed by an AI in an earlier note; `check_symmetry.py` |
| Second part of the conjecture in the remaining cases | not proved here; no exception in the computations |
| Least preperiod of the Grundy values affine in $c$ | not proved; no exception in 6,392 residue classes |
| Literature | limited search, see Section 9 |

## Reproduction

Python 3.9 or later (standard library only) and a C compiler. In the folder `data`:

```sh
sh ../programs/run_all.sh out
diff -r out logs
```

This takes about two minutes on a laptop, with one process.

## Files

- `programs/direct.c`: least period and preperiod of the Grundy sequence from the mex rule
- `programs/check_times.py`: Section 2 and the formulas for the times in Section 5
- `programs/check_steps.py`, `total.py`: Lemma 2.4, Sections 3 and 4, all $a+b\le40$
- `programs/check_periods.py`: Theorem A(2) and Corollary B, all $a+b\le34$
- `programs/check_symmetry.py`: Theorem C and Section 6, all $a+b\le34$
- `programs/check_random.py`: 4,000 random games with $60\le a+b\le160$
- `data/logs/`: the outputs
- `SHA256SUMS`: checksums of all other files

## Licence

Apache License 2.0.
