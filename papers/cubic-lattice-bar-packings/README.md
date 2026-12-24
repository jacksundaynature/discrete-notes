# AMR-2026-044: status and reproduction

*Maximal packings of the cubic lattice by bars: bounds for the minimum density* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

Bars of m cells are placed on Z³ without overlap so that no further bar fits. The report proves 1.5003 < c₃ ≤ 2 for c₃ = liminf m·δ₃(m), where δ₃(m) is the minimum density. It gives packings for m = 3, 4, 5, 6 that are sparser than all planar ones. **The value of c₃ is open**, and so is δ₃(m) for every m ≥ 3.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Propositions 1 and 2, c₃ ≤ 2 | proof | Section 2; the upper bound uses the elementary construction in Section 2 of [AMR-2026-037](../goddard-bar-packings/paper.md) | ANS-523, ANS-540 |
| Theorem 3: c₃ ≥ 3/2 + 1/(1586+√2514944) | proof | Section 4 | ANS-523 (found three gaps and repaired them), ANS-540 (repaired version: proved), ANS-558 (the English text of Section 4: correct) |
| Proposition 6: densities 21/40, 4/9, 25/67, 10/31 for m = 3, 4, 5, 6 | computation (exact, exhaustive on a torus) | `data/bars3d_m*.txt`, `check_packings.py` | the reviewer's own programs (ANS-540, ANS-558) |
| Comparison with the planar minima for m = 3 to 6 | computer-assisted proof | [AMR-2026-020](../maximal-bar-packings/paper.md), [AMR-2026-037](../goddard-bar-packings/paper.md) | see there |
| δ_d(2) = 2/3 | proof | Section 5 | ANS-523, ANS-540 |
| Section 6: 11 packings of the pattern n = rm²+4m+r−5 | computation (exact) | `data/family.json`, `check_family.py` | the reviewer's own program (ANS-558) |
| Section 6: the pattern beats the plane only for m ≤ 6 | proof, for packings that exist | Section 6 | ANS-540 |
| Existence of the pattern for other m and r | **not claimed** | | |
| Section 7: no density below 21/40 for m = 3 and index ≤ 51 | computation (floating-point integer programming, no certificates) | `programs/search`, logs | ANS-558, in part: own count of the lattices, comparison with the logs, proof for the lattices that were left out; the integer programs were not run again |
| Section 7: annealing for larger index | heuristic | `gen.cpp`, logs | not reviewed |
| Section 8: two obstacles | proof | Section 8 | ANS-540 |
| Section 8: numerical search for the segment problem | heuristic | `slp.py`, `segd.cpp`, logs | ANS-558, in part: the table against the logs, and the best set for each N at 40,000 random points; the search was not run again |
| c₃ = 2, δ₃(3) = 21/40 | **open** (guesses) | | |

Reports, all by OpenAI Codex: [ANS-523](../../reviews/ANS-523-codex-q3-bars3d.md) and [ANS-540](../../reviews/ANS-540-codex-bars3d-v2.md) are about working notes in Japanese. [ANS-558](../../reviews/ANS-558-codex-044-confirm.md) is about Sections 4, 6, 7 and 8 of the English text and found them correct. **The reviewer could not run `run_checks.sh`**, because the output files were read-only for it, and so did not repeat the runs of `check_inequalities.py` and `check_inequalities_random.py`; Theorem 3 does not use them. Claude ran `run_checks.sh` in a fresh copy on 2026-12-24 JST: exit status 0, and the output was the same as in `programs/output`. The English text of the other sections was not reviewed separately. After ANS-558 only statements about the reviews and the checks were changed.

## Reproduce

Run from the folder `programs`.

```
bash run_checks.sh
```

It runs the four commands below, writes their output to `output/`, and ends with exit status 0 only if all checks and controls succeed. It takes about 20 seconds on an Apple M4 Max.

```
python3 check_packings.py ../data/bars3d_m3.txt ../data/bars3d_m4.txt ../data/bars3d_m5.txt ../data/bars3d_m6.txt
python3 check_family.py ../data/family.json
python3 check_inequalities.py ../data/low_density_packings.json
python3 check_inequalities_random.py
```

Only the first command is needed for the results in the table of Section 1; Theorem 3 needs none. The first three use only the standard library of Python 3. The last one needs numpy.

The searches are in `programs/search`. They need numpy and scipy (its solver HiGHS) and a C++17 compiler. We used Python 3.9.6, numpy 2.0.2 and scipy 1.13.1. Run from that folder:

```
python3 summarize.py                                   # checks from the logs that every index up to 51 is covered
python3 cyc.py 3 3 5 40 600 cyc.log                    # m d n0 n1 seconds file : cyclic quotients, minimum for each n
python3 better.py 3 41 51 1 21 40 300 better.log       # cyclic quotients, density below 21/40
python3 sublat.py nc 3 8 50 21 40 300 sublat.log       # non-cyclic quotients, density below 21/40
python3 sublat.py all 3 14 22 1 1 60 control.log       # control: all lattices, minimum
c++ -O3 -std=c++17 -o gen gen.cpp && ./gen 3 11 100 7 1.57499 12000       # m classes seconds seed target iterations
c++ -O3 -std=c++17 -o segd segd.cpp && python3 slp.py 8 2.7 110 1 slp.log # segments start seconds seed file
python3 segcheck.py slp.log
```

The integer programs took about 50 minutes in total. The annealing and `slp.py` stop after a given time, so their output depends on the speed of the machine. In the logs of `gen.cpp`, `end ... next n>=N` means that nothing was found from index N on. The logs were written by the same programs before file names, paths and comments were adapted for this folder.

## Files

| File | Contents | SHA-256 |
|---|---|---|
| `data/bars3d_m3.txt` | the packing for m = 3, bar by bar | `eb9a0568b1c79ad097af019b7bfbccd13cce1d737ba189975520e745cdb0c706` |
| `data/bars3d_m4.txt` | the same for m = 4 | `c082458b2e867769ea4c4e6add7aa00ecd0ab60762af7d67807c97d39cdf691e` |
| `data/bars3d_m5.txt` | the same for m = 5 | `b92dd94e54bd577c5b40e4c57b327ef7428122aa1f5356245be8db3c9c1868a1` |
| `data/bars3d_m6.txt` | the same for m = 6 | `4e24467e927f9d5d8c4acd6cedcb46afd4253da9f38ae205143ddfc71a370289` |
| `data/cyclic.json` | the same four packings as rules (directions counted from 0) | `4dfe27661567f7d19c5e0783492797ee4ef031eb80c538b33821e86ca37d5510` |
| `data/family.json` | the 11 packings of Section 6 | `daff62f712be7899d13b5a52c7246fe15567ca305ef6677614344bfb189885c2` |
| `data/low_density_packings.json` | the 111 packings used by `check_inequalities.py` | `8359759058b7770c57cc0cd7c2e68d4536e369f251692d108ffdec8fd0a2d3c9` |
| `programs/check_packings.py` | Proposition 6, from the lists of bars | `09cf5498c6d6f01f5e9f5b160bfc4267056faf84b26a59909c8938ab437f9e97` |
| `programs/check_family.py` | Section 6 | `4b8753e0a09d94f3e7e6fbb655b1d52eb34dd4643a7299801fdd1c44e2f300dc` |
| `programs/check_inequalities.py` | the counts of Lemma 4 on 111 packings | `7eb8909ecc5bf17328a4b7e1f1f0830443cfb65ad51d9113323b91a7599e1151` |
| `programs/check_inequalities_random.py` | Section 4.1 and part of Lemma 4 on 72 random cases | `9df582dd5f178e990118578aea242ce5d9e7ab166ae0e909fc0dcc0e61a590c4` |

`SHA256SUMS` lists the hash of every file except itself. Check with `shasum -a 256 -c SHA256SUMS`.
