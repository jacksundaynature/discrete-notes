# AMR-2026-064: status and reproduction

*The minimum size of identifying codes and locating-dominating sets in regular graphs with a given number of vertices* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed. No human has checked any proof, computation or citation.

For every 3 ≤ d ≤ n − 1 with nd even, the report determines the minimum size of an identifying code (ID) and of a locating-dominating set (LD) over all d-regular graphs with n vertices. For d = n − 1 the graph is complete and has no ID. In all other cases the value is the least s that passes a count of the sizes of distinct subsets of an s-element set, except for one family of parameters for LD, which is excluded by parity. For n larger than about d²/2 the values are ⌈2n/(d+2)⌉ and ⌈2n/(d+3)⌉.

A part of the proof is a finite computation (1146 cases). Several special cases are known: identifying codes of size exactly 2n/(d+2) (Foucaud), and LD for d = n − 2 and for d = n − 3 with n ≥ 7 (Abdul Gafur and Saputro). The lower bounds 2n/(d+2) and 2n/(d+3) are due to Karpovsky, Chakrabarty and Levitin and to Slater. See Section 8 of the paper. Novelty is not claimed.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1, lower bounds and the excluded values | proof | Section 2; tested by `brute.cpp` | ANS-620 |
| Theorem 1, constructions for D ≥ 3, except the range of Section 4.2 | proof | Sections 3, 4.1 and 4.3; tested by `check.py graphs`, `largecase.py`, `cor.py` | ANS-620, with its own test of the 1102 graphs |
| Theorem 1, the range of Section 4.2 | computation (exact, 1146 cases) and one explicit graph | `check.py finite`, `data/id_4_8.txt` | ANS-620 and ANS-630, with separate programs |
| Theorem 1 for D ≤ 2 | proof | Section 5; tested by `small.py` | ANS-620 |
| Corollary 2 | proof | Section 1; tested by `cor.py` | ANS-620 |
| Lemma 7 | published theorem [ZZ]; the proof given here is by the reviewer | Section 3 | ANS-620 |
| Codes for all n ≤ 44 | computation (exact check of 1261 codes) | `data/codes.txt`, `codes.py` | ANS-620 and ANS-630, with separate programs |
| Theorem 1, lower bounds and the excluded values, and Corollary 2, lower bounds, a second time (version 2) | Lean | `lean/IdCodes.lean`: `ID_sparse`, `ID_dense`, `LD_sparse`, `LD_dense`, `LD_excl_sparse`, `LD_excl_dense`, `IDmin_sparse`, `IDmin_dense`, `LDmin_sparse`, `LDmin_dense`, `IDsizes_D0`, `cor2_ID`, `cor2_LD` | not reviewed; compiled twice by Claude |

The report [ANS-620](../../reviews/ANS-620-codex-codes-id.md), by OpenAI Codex, is about a working note in Japanese with the same results. It found everything proved, with the dependence on the finite computation, and no wrong statement. It asked for an explicit bound on n in Section 4.2, for more details in Section 4.3 and for a fuller account of known special cases. It also noticed that the first count of 1150 cases contained four cases outside the range. All this was changed afterwards. The report [ANS-630](../../reviews/ANS-630-codex-064-confirm.md), also by OpenAI Codex, is about this English text and its programs. It checked Sections 4.2 and 4.3, the graph H after Lemma 6, the construction for ID in Section 5, the statements about earlier work, `codes.py` and `run_checks.sh`. It found all of them correct and asked for no correction. It did not compare the other parts of the English text with the working note. After it only the statements about the reviews were changed.

## Lean

Version 2 adds a Lean 4 proof of the lower bounds of Theorem 1 and of Corollary 2, without `sorry` and with the standard axioms only: the inequalities of Section 2 for every code, the parity statements behind the excluded values, and the resulting lower bounds for ID(d, n) and LD(d, n), defined as infima. The constructions of Sections 3 to 5 and the computations, and so the upper bounds, are not proved in Lean. The Lean statements hold for every d, write the excluded values as n − s = 2^s − 1, and become trivial for s = n; see Section 10 of the paper. The reviews ANS-620 and ANS-630 do not cover the Lean proof, and it was not reviewed. [lean/README.md](lean/README.md) has the correspondence of the definitions, the versions of Lean and Mathlib, and how to check the file.

## Reproduce

Run from this folder.

```
bash run_checks.sh
```

It ends with `ALL CHECKS PASSED` and exit status 0 only if every check prints the expected line. It takes about 15 seconds on an Apple M4 Max and needs a C++17 compiler and the standard library of Python 3 (we used 3.9.6). It writes only to a temporary folder. The line `BAD ID 4 8 4 True` in the output is expected: it is the one case in which the general construction fails and the explicit graph is used. These commands do not compile the Lean file; `lean/README.md` says how to do this.

The search is not part of the checks. To repeat it:

```
clang++ -O3 -std=c++17 -o programs/find programs/find.cpp
programs/find LD 5 10 4 5 1          # kind d n s seconds seed : prints a code, or FAIL
```

`python3 programs/sweep.py 4 44` searches for all codes with 4 ≤ n ≤ 44 and appends them to `data/codes.txt`; move that file away first.

## Files

- `data/codes.txt`: 1261 codes, one per line: `OK`, kind, d, n, s and the edges. The detectors are the vertices 0 to s − 1.
- `data/id_4_8.txt`: the identifying code for d = 4, n = 8 of Section 4.2, in the same format.
- `programs/pred.py`: the least s that satisfies the necessary conditions from below and from above.
- `programs/build.py`: the formulas of Theorem 1 and the construction of Sections 3 and 4.
- `programs/check.py`, `largecase.py`, `cor.py`, `small.py`, `codes.py`: see Section 6 of the paper. `codes.py` does not use the other programs.
- `programs/brute.cpp`, `brutecmp.py`: the minima from all regular graphs with at most 10 vertices. (`brute.cpp` also prints a third kind of code, OLD, which is not used.)
- `programs/find.cpp`, `sweep.py`: the search.
- `output/run_checks.out`: the output of `run_checks.sh` on 2026-12-25.
- `lean/IdCodes.lean`, `lean/README.md`, `lean/SHA256SUMS`: the Lean proof of the lower bounds (version 2), see Section 10 of the paper.
