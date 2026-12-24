# AMR-2026-058: status and reproduction

*The minimum size of fault-tolerant identifying codes in regular graphs with a given number of vertices* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed. No human has checked any proof, computation or citation.

Sequel to AMR-2026-054. For every d ≥ 3 and all large n with nd even, the smallest redundant, error-detecting or error-correcting identifying code over all d-regular graphs with n vertices has the size of the lower bound of AMR-2026-054, rounded up, except for a few residue classes of n, in which it is larger by one. For d = 3, 4 and 5 the answer is given for every n. Version 2 also studies the number n0(d) from which on the formula holds: it is determined for redundant codes and every d, and it is (2/3)d² + O(d) for the other two kinds. Version 3 (2026-12-25) extends the Lean proof and changes nothing else.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemma 4 (the slack as a sum) | proof | Section 2; tested by `ident.py` | ANS-595 |
| Theorem 1 (a) | proof | Section 3 | ANS-595 |
| Theorem 1 (a), a second time | Lean | `lean/FaultTolerantCodes.lean`: `red_bound`, `det_bound`, `err_bound`, `red_F_odd`, `red_F_three`, `det_F`, `err_F` | not reviewed; compiled again by a second Claude agent |
| Theorem 1 (b) | proof; the proof of Lemma 6 is by the reviewer | Section 5; tested by `construct.py` for 3 ≤ d ≤ 6 | ANS-595; ANS-603 confirms the two steps of the repaired proof of Lemma 6, with the better count of Section 8 |
| Theorems 2 and 3, lower bounds | proof | Theorem 1 (a) | ANS-595 |
| Theorems 2 and 3, constructions | proof (Lemma 5) with 289 graphs checked by computer (exact) | Section 4, `data/graphs.json`, `check.py` | ANS-595, with its own program |
| Theorem 2, main rows (RED:IC n ≥ 8, DET:IC n ≥ 10, ERR:IC n ≥ 8), a second time | Lean | `lean/FaultTolerantCodes.lean`: `amr058_theorem2`; Lemma 5: `glue_code`, `glue_degree`, `glue_connected` | not reviewed; compiled again by a second Claude agent |
| Theorem 2, column "Small n" for n = 4 and 6, a second time | Lean | `lean/FaultTolerantCodes.lean`: `amr058_theorem2_small` | not reviewed; compiled again by a second Claude agent |
| Theorem 3, first table (minimum F(d,n)), a second time | Lean | `lean/FaultTolerantCodes.lean`: `amr058_theorem3` | not reviewed; compiled again by a second Claude agent |
| Theorem 2, n ≤ 8 | computation (exact, all cubic graphs) | `small.py` | ANS-595, with its own program |
| Agreement with Table 2 of Jean and Seo for 8 ≤ n ≤ 20 | comparison with published values | `small.py` | ANS-595 |
| Theorem 3, small n | computation (exact; complete search and 31 graphs) | Section 4, `data/minima.json`, `minima.py`, `exact.cpp`; again by `brute.cpp` (n ≤ 10) and `second.py` (n > 10) | ANS-603 |
| Theorem 7, Lemma 9 | proof; for d ≤ 8 also computation (exact) | Sections 6 and 7; tested by `necessary.py`, `red.py` | ANS-606, with its own program for the cases left to computation |
| Section 7, remark on connected graphs | proof (Step 5 of Section 5) | Section 7 | ANS-614 |
| Theorem 8 (a) | proof | Section 8; `absorb.py` tests its Step 1 | ANS-603 for the constant 23; ANS-614 for the constant 17 |
| Theorem 8 (b), lower bound | proof (Lemma 10) | Section 6; tested by `necessary.py` | ANS-603, ANS-606 |
| Theorem 8 (b), upper bound | proof that uses a published theorem [GKLO] | Section 8 | ANS-603 for P < 1; ANS-606 for P = 1 and Lemma 13 |

The report [ANS-595](../../reviews/ANS-595-codex-codes-n.md), by OpenAI Codex, is about a working note in Japanese with the theorems of version 1. It found one gap, in the proof of Lemma 6, and repaired it; the paper uses this repair. It asked for some clarifications, which were made. The reports [ANS-603](../../reviews/ANS-603-codex-codes-small.md) and [ANS-606](../../reviews/ANS-606-codex-codes-red.md), also by OpenAI Codex, are about two further working notes, with the new results of version 2. They found the theorems of these notes proved. ANS-603 asked for an explicit convention for n0(d) with odd d. The scripts of the two notes did not run to the end for the reviewer, because they wrote into read-only folders, and one did not enforce all counters. The script `run_checks.sh` here writes only to a temporary folder and stops with an error if a check fails. The reviewer did not repeat the 22 minutes of `second.py` for its largest case (DET, d = 5, n = 18). The report [ANS-614](../../reviews/ANS-614-codex-058v2-confirm.md) compared the English text and the programs of version 2, without the Lean files, with the reviewed notes. It found them correct, ran `run_checks.sh` to the end with `ALL CHECKS PASSED`, and suggested two changes of wording, which were made. Later changes concern only the passages on Lean and small wording. After the first review, `small.py` was changed so that it stops with an error if a result differs from the expected one.

## Lean

Theorem 1 (a), Theorem 2 without the value 7 for DET:IC and n = 8, and the first table of Theorem 3 were confirmed in Lean, with the statement that a connected graph attains the minimum. For Theorem 1 (a) the Lean file does not prove all of Lemma 4, but the parts that Section 3 uses, by a route without the components of H. For Theorems 2 and 3 it proves Lemma 5 and checks 176 graphs of `data/graphs.json` in the kernel (39 for d = 3 and 137 for d = 4, 5); for the induction it also assumes that the edge x₁y₁ is not a bridge, and it treats the three kinds of codes as instances of one definition. For n = 6 and d = 3 the kernel checks all graphs on 6 labelled vertices. The entries "no code for n ≤ 6" of Theorem 2 are read as n = 4, 6, because there is no cubic graph with 1, 2, 3 or 5 vertices.

Not formalized are Theorem 1 (b), the value 7 for DET:IC and n = 8 in Theorem 2 (a computation), the second table of Theorem 3 (computations), and Theorems 7 and 8. The file defines the three kinds of codes by the characterizations of Jean and Seo, as the paper does; the equivalence with the original definitions is not proved in Lean. See [lean/README.md](lean/README.md). Checking the file took about 6 minutes and 7.2 GB of memory on an Apple M4 Max.

## Reproduce

Run from this folder.

```
bash run_checks.sh
```

It ends with `ALL CHECKS PASSED` and exit status 0 only if all checks succeed. It takes about 80 seconds on an Apple M4 Max and needs a C++17 compiler and the standard library of Python 3 (we used 3.9.6). It does not repeat `second.py`, which takes about 22 minutes; it only reads the last line of the saved output. To repeat it, run `python3 -B programs/second.py > output/second.out`.

The search is not part of the checks. To repeat a part of it:

```
clang++ -O3 -std=c++17 -o programs/sa programs/sa.cpp
programs/sa DET 3 22 16 10 1          # kind d n s seconds seed : prints the edges, or FAIL
mkdir -p logs; bash programs/run.sh DET 3 10 80 12 > logs/det3.txt      # all n from 10 to 80, 12 seconds per try
```

`programs/collect.py` puts the graphs from `logs/` into `data/graphs.json` and overwrites that file.

## Files

- `data/graphs.json`: 289 graphs with kind, d, n, s and the edges. The detectors are the vertices 0 to s − 1.
- `programs/val.py`: the formula F(d, n). `check.py` has its own copy.
- `programs/ident.py`, `small.py`, `check.py`, `construct.py`: see Section 10 of the paper.
- `data/minima.json`: the 45 small cases for d = 4 and 5, with the value of the formula, the minimum and a graph (or null if there is no code).
- `programs/minima.py`, `exact.cpp`, `brute.cpp`, `second.py`: Theorem 3 for small n. `exact.cpp` is limited to at most 10 detectors.
- `programs/necessary.py`, `red.py`, `below.py`, `absorb.py`: tests for Sections 6, 7 and 8.
- `programs/sa.cpp`, `run.sh`, `collect.py`: the search.
- `lean/`: the Lean proof of Theorem 1 (a), Lemma 5 and most of Theorems 2 and 3, with its own README and checksums. It is not part of `run_checks.sh`.
- `output/run_checks.out`, `second.out`: the output of `run_checks.sh` and of `second.py` on 2026-12-24.
