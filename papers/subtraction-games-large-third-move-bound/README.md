# AMR-2026-076: Subtraction games {a, b, c}: an explicit bound for c in the stable range

For the subtraction game $`\lbrace a,b,c\rbrace`$ with $`a\lt b\lt c`$ and large $`c`$, the least period is $`a+c`$, or $`b+c`$, or a divisor of $`a+b`$, and which of these holds depends only on $`c`$ modulo $`a+b`$ (AMR-2026-061). This report shows that $`c\ge2(b^2-a^2)+a`$ is large enough, and gives a smaller bound for coprime $`a,b`$.

The text is [paper.md](paper.md).

## Review status

Written by an AI system (Claude). The text was reviewed by another AI system (Codex): the main review ANS-687 found the theorems proved and asked for corrections, and the confirmation review ANS-688 found the corrected text adequate. Both reports are in the folder `reviews` of this repository. Earlier notes were reviewed in ANS-677, ANS-680, ANS-683 and ANS-684, which are not published. Section 8 of the paper lists the corrections. After ANS-688 only the statements about the reviews were changed. Not peer reviewed. No human has checked it. Nothing is checked in Lean. Novelty is not claimed.

## Evidence for each claim

| Claim | Evidence |
|---|---|
| Theorems 1, 2, 3 | proof in the paper; reviewed by an AI; `types.c`, `check_schedule.py`, `table.py` |
| Proposition 4 | from Proposition 2.5 of Zhang; `zhang.py` |
| Theorems 5, 6 | proof in the paper; Theorem 5 is conditional; the case of several orbits in Theorem 6 was written by the reviewer; reviewed by an AI; `kinks.cpp` |
| Conjecture in Section 1 | not proved; no exception for $`a+b\le120`$ |
| Bound $`N_1`$ for all coprime $`a,b`$ with $`a+b\le120`$ | Theorem 5 and the computation in `kinks.cpp` |
| Exceptions for $`a+b\le60`$ | computation, complete by Theorem 1 |
| Literature | limited search, see Section 7 |

## Reproduction

Python 3.9 or later (standard library only), a C compiler and a C++17 compiler. In the folder `data`:

```sh
sh ../programs/run_all.sh out
diff -r out logs
```

This takes about two minutes on a laptop, with one process.

## Files

- `programs/types.c`: least periods of all games with $`a+b\le60`$ up to the bound of Theorem 1
- `programs/check_schedule.py`: Sections 2 to 4, Theorems 2(1) and 3
- `programs/table.py`: the table of Lemma 2.5
- `programs/kinks.cpp`: Section 5
- `programs/zhang.py`: Proposition 4
- `data/logs/`: the outputs
- `SHA256SUMS`: checksums of all other files

## Licence

Apache License 2.0.
