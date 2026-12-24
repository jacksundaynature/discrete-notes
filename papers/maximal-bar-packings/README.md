# AMR-2026-020: status and reproduction

*Maximal packings of the square grid by bars of three and of four cells: the minimum densities are 24/41 and 8/17* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1, bars of three cells: density 24/41 | proof | Section 2, checkable by hand | `verify_pattern82.py`; the reviewer's own program (ANS-467) |
| Theorem 1, bars of four cells: density 8/17 | proof | Section 5, checkable by hand | `check_m4.py`; the reviewer's own program (ANS-481) |
| Theorem 1, both packings, a second time | Lean | `lean/MaximalBarPackings.lean`: `theorem1_three`, `theorem1_four`, `covered3_iff` | not reviewed; compiled again by a second Claude agent |
| Theorem 2: the lower bound 24/41 with the error term 47N | computer-assisted proof | Section 3.4, and the two parts of the Proposition below | ANS-467 (which derived the constant 47) |
| Proposition of Section 3.3, part 1: 4 × 5 windows | computation (exact, integers, exhaustive) | `verify_certificate.cpp` | `check_stage1.py`; the reviewer's own program (ANS-467) |
| Proposition of Section 3.3, part 2: 6 × 6 windows | computation (exact, integers, exhaustive with proved pruning) | `verify_certificate.cpp` | the reviewer's own program (ANS-467) |
| Theorem 3: the lower bound 8/17 with the error term 46N | computer-assisted proof | Section 5; `check_m4.py` for the 4 × 4 windows (exact, integers, exhaustive) | the reviewer's own program and proof (ANS-481) |
| Theorem 4 (a): the covered set of a periodic packing of density 24/41 | computer-assisted proof | Section 6, `check_uniqueness.py`, and the Proposition of Section 3.3 | the reviewer's own programs (ANS-481), after a repair of our first version |
| Theorem 4 (b): uncountably many packings | proof | Section 6 | ANS-481 |
| Theorem 4 (b), a second time | Lean | `lean/MaximalBarPackings.lean`: `theorem4b` | not reviewed; compiled again by a second Claude agent |
| The remarks on packings that are not periodic (end of Section 6) | proof | Section 6 | ANS-487 |
| The bound 27/47 | computer-assisted proof | Section 7, `check_small.py` | two programs of the reviewer (ANS-467) |
| The bound 27/47, a second time | Lean | `lean/LowerBound2747.lean`: `bound_27_47`, `lowerDensity_ge`, `density_ge` | not reviewed; compiled again by a second Claude agent |
| Theorem 5: vertical periods 1 to 9 | proof for the upper bounds and for period 1; exact computation for the other lower bounds | Section 8, `check_certificate.cpp` | a separate checker of the reviewer (ANS-403) |
| The lower bounds 6/11 and 16/37 | literature | stated by Goddard; not used here | nobody |

The text of `paper.md` was written after ANS-403, ANS-467 and ANS-481. A confirmation review, ANS-487, checked selected parts of it (listed at the beginning of the paper) and found them correct. After that review only the statements about the review status were changed. Version 2 adds the Lean file for Theorem 1 and Theorem 4 (b), and version 3 the Lean file for the bound 27/47; these files and the passages on them were not reviewed.

## Lean

Theorem 1 (both packings) and Theorem 4 (b) were confirmed in Lean 4 (Section 11 of the paper). The definitions are copied from the Lean files of AMR-2026-037. The Lean proofs differ from the paper in two points. Theorem 1 is reduced to a general statement about packings given by residues modulo n, whose finite conditions (Checks 1, 3 and 4 of Section 2) are checked by the kernel. For Theorem 4 (b) the file uses only the 4 × 4 squares with upper left cell (0, 8 + 82k), one row of squares, instead of all squares whose upper left cell has residue 8; this is enough for uncountably many packings.

The lower bound 27/47 of Section 7 was also confirmed in Lean 4, for every maximal packing by bars of three cells, periodic or not, as a bound for the lower density. The proof follows Section 7: every 3 × 3 window of a maximal packing is legal, J(v) ≥ 0 is checked by the kernel for all 10,101 legal windows, and the sum over the positions is done with the explicit error term 8192N. The table φ is that of `data/certificate_27_47.txt`, extended by the two symmetries; the Lean statement does not depend on this choice.

Not formalized are Theorems 2 and 3 (the lower bounds 24/41 and 8/17), Theorem 4 (a) and Theorem 5. See [lean/README.md](lean/README.md). On an Apple M4 Max, checking `MaximalBarPackings.lean` took about 6 seconds and 3.3 GB of memory, and checking `LowerBound2747.lean` about 30 seconds and 4.0 GB; both need Lean v4.33.1 and Mathlib v4.33.1.

## Reproduce

Run from the folder `programs`. The compiled programs go to `../build`.

```
python3 verify_pattern82.py
python3 check_stage1.py ../data/certificate_24_41.txt
mkdir -p ../build
c++ -O3 -std=c++17 -pthread -o ../build/verify_certificate verify_certificate.cpp
../build/verify_certificate ../data/certificate_24_41.txt 4
python3 check_identity.py
python3 check_small.py ../data/certificate_27_47.txt
python3 check_m4.py ../data/certificate_8_17.txt
python3 check_uniqueness.py ../data/zero_windows.txt
```

The last argument of `verify_certificate` is the number of threads. With 4 threads it takes about 2 minutes on an Apple M4 Max; `check_m4.py` and `check_stage1.py` take about 20 seconds each, the other commands a few seconds. The controls must be rejected:

```
for k in 1 2 3 4; do ../build/verify_certificate ../data/certificate_24_41.txt 4 $k; done
```

The list of windows used in Section 6 can be computed again:

```
../build/verify_certificate ../data/certificate_24_41.txt 4 0 ../build/zero_windows.txt
cmp ../build/zero_windows.txt ../data/zero_windows.txt
```

For Section 8:

```
python3 verify_pattern.py
c++ -O2 -std=c++17 -o ../build/check_certificate check_certificate.cpp
for h in 1 2 3 4 5 6 7 8 9; do ../build/check_certificate ../data/certificate_h$h.txt; done
../build/check_certificate ../data/certificate_h9.txt corrupt      # control: must be rejected
c++ -O2 -std=c++17 -o ../build/make_certificate make_certificate.cpp
../build/make_certificate 9 16 27 | cmp - ../data/certificate_h9.txt
```

Requirements: Python 3 (standard library) and a C++17 compiler.

The folder `lean/` contains the Lean proofs of Theorem 1, Theorem 4 (b) and the bound 27/47, with their own README and checksums; how to check them is described there.

## Files

| File | Contents | SHA-256 |
|---|---|---|
| `data/word82.txt` | the word of Section 2 | `5152cc86ca530a283c6deb509af09cd747f824cba0a7df99bb4f614a44f48410` |
| `data/certificate_24_41.txt` | the tables F, A, B, C, E of Section 3.2 | `3b94232e03e0ef70ba3c618f93713bf8739d5b0b2411797d0c7b25b895a8fbc9` |
| `data/certificate_27_47.txt` | the table of Section 7 | `80930e88551555bc405119eb104b73eadd3f6625d888ff4585045ecc91b0273a` |
| `data/certificate_8_17.txt` | the table G of Section 5 | `d0c631a9bd4260a6bc9b8db4bcca8f37ff1a671997606878688be484042f85e0` |
| `data/zero_windows.txt` | the 2,446 windows with R = 0 (Section 6) | `fcbc5ddb671612e5330776abbff2aca23d0ba4b534bbe5fb9a36de2e97906ab6` |
| `data/pattern_9x81.txt` | picture of the packing of density 16/27 (Section 8) | `c31f97ded0f63ce5fc3466f6ddce749bbacb07ecc07575eb53d091171efdd8bd` |
| `data/certificate_h1.txt` | potentials for vertical period 1 (Section 8) | `bbf6539a9e48c7731cce2b3d53cf9dc6d8c9ed852fdb68ec3d2518d4c251901f` |
| `data/certificate_h2.txt` | potentials for vertical period 2 (Section 8) | `6ea8e11a7aefa0a8cda461be1841208593bab0e3bf2bd6e9d11cc0b7033f8370` |
| `data/certificate_h3.txt` | potentials for vertical period 3 (Section 8) | `2532e5c150fb9661b923d000b5b47bffe26260413abb2fda806a02e20554c8b9` |
| `data/certificate_h4.txt` | potentials for vertical period 4 (Section 8) | `fafdd4ca901479e89b5f55661b25a11e76989d3664663465011b6d3e0f50b5a4` |
| `data/certificate_h5.txt` | potentials for vertical period 5 (Section 8) | `bb5b4f4ef40026e957ada1415ad7de1c211c22d6d1623ffac665d7a15c3a4309` |
| `data/certificate_h6.txt` | potentials for vertical period 6 (Section 8) | `feca8d1969848e52ab48c5c33d5c53fc829af5cccb79319ed8b8b2214b41fb95` |
| `data/certificate_h7.txt` | potentials for vertical period 7 (Section 8) | `211a13f0224939bbeee7525744ad6087151e3c5aa379ceec1d5a2282f24eae03` |
| `data/certificate_h8.txt` | potentials for vertical period 8 (Section 8) | `641877d5a848b388caa23ceea7da93a51adeccdad55d5fb8a0cfb3f438fedbb1` |
| `data/certificate_h9.txt` | potentials for vertical period 9 (Section 8) | `70d280324566d01fa610d0c66b933b7c0443537d7eb31c96a62a630d69067ae0` |
| `programs/verify_pattern82.py` | checks Section 2; controls | `b938c3f610902e80d0d4abaa8d2dcc8cb86b776239daca89a5434a056a8e5f1f` |
| `programs/check_stage1.py` | part 1 of the Proposition | `65162d8dc01b41f9786027a695afb591b4ea12b2ddc2a8fabd9536674a71d1ef` |
| `programs/verify_certificate.cpp` | parts 1 and 2 of the Proposition; controls | `c5ec238877b01a3716b0b763f6b5ea019dab0031dafbc2eb1d817d8658452cf2` |
| `programs/check_identity.py` | formula (3) on periodic packings | `ed279be1e7b79c9a0b542b9c65b30d20adab46ee51f96fe8f92a4001c77116c5` |
| `programs/check_small.py` | Section 7; controls | `8c06f899d2e9d0dc6cd7cbcdcab91108c6146f7cb4490d3567c1e7cdfb7dae1a` |
| `programs/check_m4.py` | Section 5: packing, certificate, averages; controls | `cab0ef0715b1b9a6c848409dde845a3845ce704c8a2c87c8ce7d724dd508b30b` |
| `programs/check_uniqueness.py` | Section 6; control | `0f6d92a9926f3ce39dd2d2f7c864c349a31fec956b2cdd79532f50ff54690346` |
| `programs/verify_pattern.py` | checks the packing of density 16/27; controls | `ad32892acc5763df11a767e360b2a14440fd1aac94392005ca6dd72f4854127e` |
| `programs/check_certificate.cpp` | checks a certificate of Section 8 | `4d34b85e1cded1c4018d762984db84f9ed144733068f26e2ec188b073c1170e8` |
| `programs/make_certificate.cpp` | computes a certificate of Section 8; its output need not be trusted | `08c6c12ce4e1b5ac809f67cdd7c6d3b4344ed2c67285e6f9ec86d7611daca8b9` |
| `lean/MaximalBarPackings.lean` | Lean proof of Theorem 1 and Theorem 4 (b) | `3a47294d0efb2172d430d5750496eee0aeed2c924cf20bfbbd3ddb040a437453` |
| `lean/LowerBound2747.lean` | Lean proof of the bound 27/47 of Section 7 | `c9d596b8075d1522cf1c38dfd702abc08e8f11d1035bb946914b5fe9ce08b5b6` |
| `lean/README.md` | what the Lean files prove and how to check them | `91b932475032f71f5fa8d29684556aed7893239b9c5ffae693ce6d5bbdf294af` |
| `lean/SHA256SUMS` | checksums of the three files above | `6cb3e8ffff6d282d5610efefcda0852f94e4064bac2712d065f13415f2eb5596` |
