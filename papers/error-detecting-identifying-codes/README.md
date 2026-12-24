# AMR-2026-051: status and reproduction

*Error-detecting identifying codes: the minimum density in cubic graphs and in four infinite grids* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

An error-detecting identifying code (DET:IC) is a set of detectors on the vertices of a graph that locates an intruder and notices one false negative. The bound 3n/4 for cubic graphs with n vertices, conjectured in arXiv:2208.06052v1, **was refuted in October 2026 by the project trureturing** with codes of density 18/25 (see Section 7 of the paper). The report proves that 18n/25 is a lower bound, so that 18/25 is the exact constant, and that the smallest counterexample has 22 vertices. It also determines the minimum density in the hexagonal (3/4), square (14/23), triangular (8/15) and king (35/72) grids. **The journal version of the paper with the conjecture could not be read.**

Version 2 only adds a Lean proof of Theorem 1, the statements about it, and a reference to AMR-2026-058.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1: at least 18n/25 | proof | Section 2 | ANS-573, ANS-580 |
| Theorem 1: graphs with 22 and 50 vertices | computation (exact, all vertices and pairs) | `data/cubic_graphs.json`, `check_cubic_1.py` | `check_cubic_2.py`; ANS-573 |
| Theorem 1: equality for 50m vertices (existence known before: trureturing) | proof, from the graph with 50 vertices | Section 3 | `check_cubic_2.py` for m ≤ 6; ANS-573 |
| Theorem 1: at least 3n/4 for n ≤ 20 | proof | Section 3 | `check_relations.py`; ANS-573, ANS-580 |
| Theorem 1, all four parts, a second time | Lean | `lean/ErrorDetectingCodes.lean`: `amr051_theorem1` | not reviewed; compiled twice by Claude |
| Theorem 2: upper bounds | computation (exact, one period) | `data/periodic_codes.json`, `check_codes.py` | ANS-573 |
| Theorem 2: lower bounds | computer-assisted proof | Proposition 3, certificates in `data`, `check_cert.py` | the reviewer's own program in C++ (ANS-573); ANS-580 for Proposition 3 |
| Section 5: values of the linear programs | computation (floating point); not used in the proof | `programs/search`, logs | not reviewed |
| Section 6: random tests of Theorem 1 | computation; not used in the proof | `search/test_cubic_thm.py`, log | not reviewed |

Reports, both by OpenAI Codex: [ANS-573](../../reviews/ANS-573-codex-detic.md) is about a working note in Japanese. It found both theorems proved, and found that the note had missed the earlier refutation of the conjecture. [ANS-580](../../reviews/ANS-580-codex-051-confirm.md) is about the English text: it found Sections 2 and 3, Proposition 3 and the attributions correct, and ran `run_checks.sh` with exit status 0. The English text of the other sections, the searches and the random tests were not reviewed separately. In version 1 only statements about the reviews and the checks were changed after ANS-580. The Lean files and the other additions of version 2 were not reviewed.

## Lean

`lean/ErrorDetectingCodes.lean` is a proof of Theorem 1 in Lean 4 with Mathlib, without `sorry` and with the axioms `propext`, `Classical.choice` and `Quot.sound` only. [lean/README.md](lean/README.md) says what is proved, with which versions, and how to check it.

- **What is formalized:** all four parts of Theorem 1, that is, the bound 18n/25, the connected cubic graphs with 50m vertices and codes of 36m vertices, the graph with 22 vertices, and the bound 3n/4 for n ≤ 20.
- **Another route than the report:** the lower bound is the case Δ = 3 of the bound of [AMR-2026-054](../fault-tolerant-identifying-codes-degree/paper.md) (`det_bound`). For n ≤ 20 the remaining case n = 18, |S| = 13 is excluded because 25|S| − 18n is never 1 (`det_slack_ne_one`), a part of Theorem 1 (a) of [AMR-2026-058](../fault-tolerant-identifying-codes-orders/paper.md). Both results are proved in the same file.
- **The graphs:** those with 22 and 50 vertices are copied from `data/cubic_graphs.json`. The family with 50m vertices is given by voltages in ℤ/m on the graph with 50 vertices, with voltage 1 on the edge 32-33 and 0 on the others.
- **Not formalized:** Theorem 2 and Proposition 3, and the intermediate steps of Sections 2 and 3 where the Lean proof takes the other route.
- **Review status:** the Lean files were added after ANS-580 and were not reviewed by another AI system. Claude compiled the file on 2026-12-24, and the coordinating instance of Claude compiled it once more, with the same axioms. No human has checked anything here.

## Reproduce

Run from the folder `programs`.

```
bash run_checks.sh
```

It does not check the Lean file. It runs the commands below, writes their output to `output/` if that folder is writable, and ends with exit status 0 only if all checks succeed and all controls fail as they should. It takes about 20 seconds on an Apple M4 Max and needs only the standard library of Python 3 (we used 3.9.6).

```
python3 check_cubic_1.py
python3 check_cubic_2.py
python3 check_relations.py
python3 check_codes.py
python3 check_cert.py ../data/hex_3x3.json            # the same for sqr_5x5, tri_5x4, kng_5x4
python3 check_cert.py ../data/hex_3x3.json control    # one entry changed: must print FAILED
```

The searches are in `programs/search`. They need numpy and scipy with its solver HiGHS (we used 2.0.2 and 1.13.1). Run from that folder:

```
python3 det.py SQR 17 30 11 18 60 up.log              # grid n0 n1 P Q seconds log : periodic codes of density below P/Q, for all period lattices of index n0 to n1
python3 win.py KNG 4 4                                # grid w h : value of the linear program
python3 lpred.py SQR 5 5 out                          # the same, reduced by symmetry (6x4 for the king grid took 23 minutes)
python3 rebuild.py                                    # the king code from the optimal solution in logs/kng64.primal.npz
python3 cert.py HEX 3 3 400 hex.json                  # the certificate for the hexagonal grid
python3 exact.py TRI 5 4 8 15 tri.json logs/ctl_TRI.log
python3 exact.py KNG 5 4 35 72 kng.json logs/rec_KNG.log
python3 exact.py SQR 5 5 14 23 sqr.json logs/up_SQR.log   # about 9 minutes
python3 cubic.py                                      # the graphs with 22 and 50 vertices
python3 test_cubic_thm.py                             # random tests of Theorem 1
```

After the programs were moved to this folder we ran `win.py`, `rebuild.py`, `cert.py`, `test_cubic_thm.py` and `exact.py` again. All four certificates came out identical to those in `data`. In `lp.log` the last run is incomplete, because we stopped it and used `lpred.py` instead.

## Files

| File | Contents | SHA-256 |
|---|---|---|
| `data/cubic_graphs.json` | edges and non-detectors of the graphs with 22 and 50 vertices | `94aeb6a718083ae749d576bf17fe8829119f5b33232aef45e8c7bf9bb81c4a19` |
| `data/periodic_codes.json` | the four periodic codes: periods (a,0),(b,c) and the list of detectors | `83c2544baa8003410cae1301e4fefcaaf768177c0383fef7668ef6e7440a4513` |
| `data/hex_3x3.json` | certificate for the hexagonal grid | `3dc5f69a200f4b43bc0b32844e7666acb3508c9704277cf3aab70fbbc315e4a3` |
| `data/sqr_5x5.json` | certificate for the square grid (4 MB) | `741ef160e26b56ba9f09323ec39bbac6242dbbbca99e14ac01aed20e7f1aad2d` |
| `data/tri_5x4.json` | certificate for the triangular grid | `10fe77503fde75aa502700d71416d6d8b215a45dc69b72ffc557ec819fb0e691` |
| `data/kng_5x4.json` | certificate for the king grid | `b61029125253406b3cfa70e71e1324c69dd72710ff5dc868a514b413ca5208cd` |
| `programs/check_cubic_1.py` | the two cubic graphs, with sets | `8006d88ca791f2c5a014a0ffa480b92c703f0e6cb35f802c26b4473ccb3f0e8a` |
| `programs/check_cubic_2.py` | the same with bit masks, and the coverings | `00666e9a17d5334e4fdcfb666680a7003eb3e012aa5d2a76edd758c48735df21` |
| `programs/check_relations.py` | the integers allowed by (a) to (d) | `5db69a518375a6d7ec698c9445b773e8e25dde7127eac789b100b9eea3e63fe2` |
| `programs/check_codes.py` | the periodic codes | `7a1ad793fce541818f2e44bef51f39baacf0db3fb8591ce4fe258e8af56669d1` |
| `programs/check_cert.py` | the certificates | `8ad8b2dfedeb03126127055565fba29ad2e38a8fb496663c11dc6be3fff0ef16` |
| `lean/ErrorDetectingCodes.lean` | the Lean proof of Theorem 1 | `f68e61ee0cf2ea35a34b8a0cf71954f5bc50b30e695d201f0bf0ab43983f4db6` |

`SHA256SUMS` lists the hash of every file except itself. Check with `shasum -a 256 -c SHA256SUMS`.
