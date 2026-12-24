# AMR-2026-044: status and reproduction

*Maximal packings of the cubic lattice by bars: bounds for the minimum density* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

Bars of m cells are placed on Z³ without overlap so that no further bar fits. The report proves 1.5003 < c₃ ≤ 2 for c₃ = liminf m·δ₃(m), where δ₃(m) is the minimum density. It gives packings for m = 3, 4, 5, 6 that are sparser than all planar ones. **The value of c₃ is open**, and so is δ₃(m) for every m ≥ 3. Version 2 (2026-12-25) added a Lean proof of Proposition 6 and of δ₃(2) = 2/3 (folder `lean/`). Version 3 (2026-12-25) adds Lean proofs of Proposition 1 for d = 3 and of δ₃(m) ≤ 2m/(m²+1), both for every m ≥ 2. The theorems and their proofs are unchanged.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Propositions 1 and 2, c₃ ≤ 2 | proof | Section 2; the upper bound uses the elementary construction in Section 2 of [AMR-2026-037](../goddard-bar-packings/paper.md) | ANS-523, ANS-540 |
| Theorem 3: c₃ ≥ 3/2 + 1/(1586+√2514944) | proof | Section 4 | ANS-523 (found three gaps and repaired them), ANS-540 (repaired version: proved), ANS-558 (the English text of Section 4: correct) |
| Proposition 6: densities 21/40, 4/9, 25/67, 10/31 for m = 3, 4, 5, 6 | computation (exact, exhaustive on a torus) | `data/bars3d_m*.txt`, `check_packings.py` | the reviewer's own programs (ANS-540, ANS-558) |
| Proposition 6, a second time | Lean | `lean/CubicLatticeBarPackings.lean`: `prop6_three`, `prop6_four`, `prop6_five`, `prop6_six` | not reviewed; compiled again by a second Claude agent |
| Comparison with the planar minima for m = 3 to 6 | computer-assisted proof | [AMR-2026-020](../maximal-bar-packings/paper.md), [AMR-2026-037](../goddard-bar-packings/paper.md) | see there |
| δ_d(2) = 2/3 | proof | Section 5 | ANS-523, ANS-540 |
| δ₃(2) = 2/3 (d = 3 only), a second time | Lean | `lean/CubicLatticeBarPackings.lean`: `domino_upper`, `domino_lower`, `lowerDensity_ge`, `delta3_two` | not reviewed; compiled again by a second Claude agent |
| Proposition 1 for d = 3: δ₃(m) ≥ 3m/(2m²+2m−1) for every m ≥ 2, a second time | Lean | `lean/CubicLatticeBarPackings.lean`: `prop1_count`, `prop1`, `prop1_density` | not reviewed; compiled again by a second Claude agent |
| δ₃(m) ≤ 2m/(m²+1) for every m ≥ 2 (the lifted packings of AMR-2026-037, not the general Proposition 2), a second time | Lean | `lean/CubicLatticeBarPackings.lean`: `lift_upper`, `bounds_m` | not reviewed; compiled again by a second Claude agent |
| Section 6: 11 packings of the pattern n = rm²+4m+r−5 | computation (exact) | `data/family.json`, `check_family.py` | the reviewer's own program (ANS-558) |
| Section 6: the pattern beats the plane only for m ≤ 6 | proof, for packings that exist | Section 6 | ANS-540 |
| Existence of the pattern for other m and r | **not claimed** | | |
| Section 7: no density below 21/40 for m = 3 and index ≤ 51 | computation (floating-point integer programming, no certificates) | `programs/search`, logs | ANS-558, in part: own count of the lattices, comparison with the logs, proof for the lattices that were left out; the integer programs were not run again |
| Section 7: annealing for larger index | heuristic | `gen.cpp`, logs | not reviewed |
| Section 8: two obstacles | proof | Section 8 | ANS-540 |
| Section 8: numerical search for the segment problem | heuristic | `slp.py`, `segd.cpp`, logs | ANS-558, in part: the table against the logs, and the best set for each N at 40,000 random points; the search was not run again |
| c₃ = 2, δ₃(3) = 21/40 | **open** (guesses) | | |

Reports, all by OpenAI Codex: [ANS-523](../../reviews/ANS-523-codex-q3-bars3d.md) and [ANS-540](../../reviews/ANS-540-codex-bars3d-v2.md) are about working notes in Japanese. [ANS-558](../../reviews/ANS-558-codex-044-confirm.md) is about Sections 4, 6, 7 and 8 of the English text and found them correct. **The reviewer could not run `run_checks.sh`**, because the output files were read-only for it, and so did not repeat the runs of `check_inequalities.py` and `check_inequalities_random.py`; Theorem 3 does not use them. Claude ran `run_checks.sh` in a fresh copy on 2026-12-24 JST: exit status 0, and the output was the same as in `programs/output`. The English text of the other sections was not reviewed separately. After ANS-558 only statements about the reviews and the checks were changed. Version 2 added the Lean file, and version 3 extends it; this file and the passages on it were not reviewed.

## Lean

Proposition 6 and, for d = 3, the statement δ_d(2) = 2/3 of Section 5, Proposition 1 and the bound δ₃(m) ≤ 2m/(m²+1) of Section 2 were confirmed in Lean 4 (Section 12 of the paper). The last two hold for every m ≥ 2. The definitions follow the Lean files of AMR-2026-037, with squares replaced by cubes and two directions by three; [lean/README.md](lean/README.md) compares them with Section 1 of the paper. The Lean proofs differ from the paper in four points.

- *The density in Proposition 6.* The paper takes for granted that a packing given by residues has density equal to the proportion of covered residues. The Lean file proves this: `cube_mean` compares a cube with a period box, and `box_sum` shows that every residue occurs equally often in the period box. For m = 3 this needs a vector u with a · u ≡ 1 (mod n), because no coordinate of a is prime to n. The finite conditions are checked by the kernel.
- *The lower bound for dominoes.* The paper counts pairs of an empty cell and a covered neighbour on a torus. The Lean file uses the same two facts (every neighbour of an empty cell is covered; a domino has at most six empty neighbours), but moves charges in a finite cube, for any maximal packing, periodic or not. The result is 2N³ − 8N² ≤ 3 · (number of covered cells) in every cube of side N. The constant 8 is not in the paper.
- *Proposition 1.* The paper counts runs of empty cells and obstacles on a torus. The Lean file proves an inequality at every cell (the first covered cell after an empty cell, within m − 1 steps, is an obstacle) and sums it over a cube. The result is 3m·N³ − 18m³·N² ≤ (2m²+2m−1) · (number of covered cells) in every cube of side N, for every maximal packing, periodic or not. Only d = 3 is formalized, and the constant 18m³ is not in the paper.
- *The bound 2m/(m²+1).* The paper applies Proposition 2 to the planar packings of AMR-2026-037. The Lean file proves only this case. Lifted along (x₁, x₂, x₃) ↦ (x₁ + x₂, x₃), the planar packing becomes a packing given by residues modulo m² + 1 with a = (m, m, 1). Its finite conditions are proved by hand for every m ≥ 2. The general Proposition 2 is not formalized.

So for every m ≥ 2 the bounds 3m²/(2m²+2m−1) ≤ m·δ₃(m) ≤ 2m²/(m²+1) are in Lean; they tend to 3/2 and 2. Not formalized are Proposition 1 for d ≠ 3, the general Proposition 2, Theorem 3 (c₃ > 1.5003), the limit c₃ itself, the statement δ_d(2) = 2/3 for d = 2 and d ≥ 4, and Sections 6 to 8. On an Apple M4 Max, checking the file took about 9 seconds and 4.0 GB of memory; it needs Lean v4.33.1 and Mathlib v4.33.1.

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

Only the first command is needed for the results in the table of Section 1; Theorem 3 needs none. The folder `lean/` contains the Lean proofs of Proposition 6, of δ₃(2) = 2/3, of Proposition 1 for d = 3 and of δ₃(m) ≤ 2m/(m²+1), with its own README and checksums; how to check it is described there. The first three use only the standard library of Python 3. The last one needs numpy.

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
| `lean/CubicLatticeBarPackings.lean` | Lean proofs of Proposition 6, of δ₃(2) = 2/3, of Proposition 1 for d = 3 and of δ₃(m) ≤ 2m/(m²+1) | `db17ed5a514fa830ae40e88e9e0b4fd627246fc94b9c8668ece5698bf91b48ab` |
| `lean/README.md` | what the Lean file proves and how to check it | `86c65e26cb1d8d47adbc319efdc2d306b507e34ac84ffc2e2ce97354398a7677` |
| `lean/SHA256SUMS` | checksums of the two files above | `90e8ef278ec3971e5c7365e414ed3c08e733b76fd9a717e2c19cf95ca4cd4ba5` |

`SHA256SUMS` lists the hash of every file except itself. Check with `shasum -a 256 -c SHA256SUMS`.
