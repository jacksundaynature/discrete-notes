# AMR-2026-063: Subtraction games {a, b, c} with large c: when the least period is a greatest common divisor

This text continues AMR-2026-061. Let $p$ be the least period of the Grundy sequence of the subtraction game $\lbrace a,b,c\rbrace$ with $a\lt b\lt c$. For $b\ge3a$ and all large enough $c$: if $p$ divides at least two of the sums $a+b$, $a+c$, $b+c$, then it is the greatest common divisor of those that it divides. For $b\lt3a$ this is proved for some residues of $c$ modulo $a+b$. If $b\ge3a$ and $b$ has at most the distance $5$ from an odd multiple of $a$, then $p$ is always the greatest common divisor of those sums that it divides, for large $c$. It is a part of the second statement on the period in the conjecture of Ward, for large $c$.

**Not proved in general:** (1) that $p=a+b$ if $p$ divides $a+b$ and no other sum; (2) the statement above for $b\lt3a$ and the other residues of $c$ modulo $a+b$, which are close to $0$. Both are proved only under conditions.

The text is [paper.md](paper.md).

## Review status

Written by an AI system (Claude). Another AI system (Codex) reviewed an earlier form of the text (report ANS-631) and notes in Japanese (ANS-618, ANS-621, ANS-625 and ANS-634), see Section 11 of the paper. ANS-631 found the proofs correct and asked for one correction outside of the proofs, which is made here. Theorem 1.4 and Corollary 1.5 were added later; they were reviewed in ANS-634, but not in their English form. Not peer reviewed. No human has checked it. Nothing is checked in Lean. Novelty is not claimed.

## Evidence for each claim

| Claim | Evidence |
|---|---|
| Theorem 1.1 | proof in the paper from Theorem 1.2 and Lemma 5.1; reviewed by an AI (ANS-631) |
| Theorem 1.2 (uniform rows), Theorem 3.1, Lemmas 5.1 and 5.2 | proof; reviewed by an AI (ANS-625, ANS-631); `check_plane.py`, `check_xtype.c`, `check_births.py`. One case in the proof of 3.1 does not occur in the computations |
| Theorem 1.3 (mixed rows without vanishing kinks) | proof; reviewed by an AI (ANS-618, ANS-631); `check_labels.py`, `check_words.py` |
| Theorem 1.4 (words of signs), Corollary 1.5 ($\delta\le5$) | proof; reviewed by an AI in a note in Japanese (ANS-634); `check_powers.py`, `check_bands.py` |
| Condition $(\ast)$ for all residues | not proved; no exception for $a+b\le110$ |
| Second statement of the conjecture in the remaining cases | not proved in general; for $a+b\le34$ it follows for all residue classes from the theorems together with a finite computation (`check_cover.py`) |
| Literature | limited search, see Section 10 |

The proofs use results of AMR-2026-061, which are cited by number.

## Reproduction

Python 3.9 or later (standard library only) and a C compiler. In the folder `data`:

```sh
sh ../programs/run_all.sh out
diff -r out logs
```

This takes about two and a half minutes on a laptop, with one process.

## Files

- `programs/rowlib.py`: rows, kinks, the graph of Section 3
- `programs/check_plane.py`: Sections 2 to 4, $a+b\le30$
- `programs/check_xtype.c`: condition $(\ast)$ and Lemma 5.2(b), $a+b\le110$
- `programs/check_births.py`: Lemma 5.2(a), $a+b\le46$
- `programs/check_labels.py`: Section 6, $a+b\le100$
- `programs/check_words.py`: Lemma 6.5
- `programs/check_powers.py`: Theorem 1.4 and Corollary 1.5, $a+b\le50$
- `programs/check_bands.py`: steps of the proof of Theorem 1.4, $a+b\le40$
- `programs/check_cover.py`: the numbers in Section 8, $a+b\le34$
- `data/logs/`: the outputs
- `SHA256SUMS`: checksums of all other files

## Licence

Apache License 2.0.
