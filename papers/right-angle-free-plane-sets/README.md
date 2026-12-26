# AMR-2026-095: Sets without right angles in a plane over a finite field

Let $`R(q)`$ be the largest size of a set in $`\mathbb F_q^2`$ without three points that form a right angle. Lines give $`R(q)\ge q`$. A theorem of Bennett gives $`R(q)\le2q-2`$ for odd $`q`$ and the dot product. This report lowers the coefficient: $`R(q)\lt(7-\sqrt{29})q+\tfrac12`$, with $`7-\sqrt{29}=1.6148\ldots`$, for all symmetric bilinear forms that are nondegenerate and not alternating. The bound is also true if only right triangles are forbidden, and for that problem there are sets of size $`3q/2`$ for $`q=2^k\ge8`$. By computer, $`R(q)=q`$ for all prime powers $`11\le q\le25`$. For many $`q`$ that are not prime, there are right-angle-free sets of $`q`$ points that are not lines. No set with more than $`q`$ points is known to us for $`q\gt9`$.

The text is [paper.md](paper.md).

## Review status

Written by AI systems (Claude; reviews and several additions by Codex). [ANS-747](../../reviews/ANS-747-codex-right-angle-free.md) and [ANS-806](../../reviews/ANS-806-codex-right-triangles.md) reviewed earlier notes. ANS-747 confirmed Lemma 7 and the values of $`R(q)`$ for $`q\le23`$, and refuted a conjecture that was withdrawn. [ANS-835](../../reviews/ANS-835-codex-confirm-right-angle.md) found Theorems 2, 3 and 4 of an earlier draft correct; they are Theorems 1, 2 and 3 here. Lemma 9, the value $`W(16)=24`$ and Question 4 were added later and have not been reviewed. Not peer reviewed. No human has checked it. Nothing is checked in Lean. Novelty is not claimed.

## Evidence for each claim

| Claim | Evidence |
|---|---|
| Theorem 1 | proof in the paper, reviewed in ANS-806 and ANS-835; `bounds.py` tests the explicit form for $`q\lt1500`$ |
| Theorem 2 | proof in the paper, reviewed in ANS-806 and ANS-835; `char2.py` for $`q\le64`$ |
| $`W(16)=24`$ | two exhaustive searches with separate field arithmetic, `ex2.cpp` and `wsearch.cpp`; not reviewed |
| Lemma 9 | proof in the paper, not reviewed |
| Theorem 3 | proof in the paper, reviewed in ANS-835; two examples and the elliptic family $`(t,t^p)`$ are from ANS-747; `graphs.py` for ten values of $`q`$ |
| Propositions 4, 5, 6, 8 | from ANS-806, proofs in the paper; Proposition 8 uses a theorem of Dias da Silva and Hamidoune; `identities.py` |
| Lemma 7 | proof in the paper, reviewed in ANS-747 |
| Table 1 | exhaustive searches; the table says for each value which programs found it. $`R(25)`$, the two entries "no" for $`q=23`$, and most values of $`W(q)`$ come from **one program only** |
| Literature | limited search, see Section 9; one relevant manuscript could not be read |

## Reproduction

Python 3 (standard library) and a C++17 compiler (GCC or Clang). In the folder `data`:

```sh
sh ../programs/run_all.sh out      # about 2 minutes, one process
sh ../programs/run_long.sh out     # q = 23, and the second program for q = 16, 17
```

Then compare the files in `out` with those of the same name in `logs`. They are deterministic. The search for $`q=25`$ takes about half an hour; the command is at the end of `run_long.sh`. Its log has the times of the run. The output of the randomised search in `coset_search.txt` depends on the speed of the computer.

## Files

- `programs/gf.h`: field and direction tables, used by the three C++ programs
- `programs/ex3.cpp`, `programs/ex2.cpp`: exhaustive searches
- `programs/wsearch.cpp`: a separate exhaustive search for $`W(q)`$, $`q=2^k`$, that does not use `gf.h`
- `programs/coset.cpp`: randomised search among unions of cosets
- `programs/field.py`, `verify.py`, `search.py`, `noncol.py`: separate Python versions for small $`q`$
- `programs/graphs.py`, `char2.py`, `bounds.py`, `identities.py`: checks of Theorem 3, Theorem 2, the bounds, and Sections 4 to 6
- `data/logs/`: the outputs
- `SHA256SUMS`: checksums of all other files

## Licence

Apache License 2.0.
