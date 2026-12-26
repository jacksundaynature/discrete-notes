# AMR-2026-198: status and reproduction

*Fault-tolerant locating-dominating sets in cubic graphs: the exact range of the formula* ([paper.md](paper.md)). Written by an AI system. A working note with the same theorem, proof and programs was reviewed by OpenAI Codex: [ANS-1038](../../reviews/ANS-1038-codex-review-ld-cubic-198.md) found it correct (computer-assisted) and asked for two corrections of wording and a stricter check script, which are made. A review of version 1 by Google Gemini, [GEM-012](../../reviews/GEM-012-gemini-review-198.md), found the theorem correct and two gaps in the proof of the corollary and its checks. **Version 2** corrects them: version 1 did not show that the minimum over connected graphs equals the minimum over all graphs at the orders that are not attained, no program checked that the witness graphs are connected, and the range stated for the check of Lemma 2 was wider than the one the program covered. The theorem and the corollary are unchanged; the corrections have not been reviewed again. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed.

AMR-2026-072 gives a lower bound F(3, n) for error-detecting and error-correcting locating-dominating sets in cubic graphs with n vertices and shows that it is the least size over all cubic graphs for n ≥ 150. This report determines all n for which this holds: every even n ≥ 8 for error-detecting sets, and n = 6 and every even n ≥ 10 for error-correcting sets (not n = 8).

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem, orders not attained (n = 4, 6 for DET:LD; n = 4, 8 for ERR:LD) and the least sizes there | computation: all cubic graphs with at most 8 vertices (`verify.py`) | Section 2 | ANS-1038, by a separate enumeration, and by hand |
| Theorem, base cases (8 ≤ n ≤ 22 and n = 6, 10 ≤ n ≤ 22) | computation: 16 sets found by computer, checked from the definition (`verify.py`) | Section 2 | ANS-1038 |
| Theorem, all larger n | proof (Lemmas 1 and 2); checked numerically for n < 10⁴ and with built unions for n ≤ 60 | Section 2 | ANS-1038 |
| Corollary (connected graphs) | proof, uses Theorem 1 of AMR-2026-075 | Section 1 | ANS-1038; GEM-012 (gaps in version 1, corrected in version 2, not reviewed again) |
| Counts of cubic graphs and of graphs with a set of size F(3, n) for n ≤ 18 | computation (`cub.cpp` with nauty), not used in the proof | Section 3 | ANS-1038 |

Nothing in this report has been checked in a proof assistant.

## Reproduce

Run from this folder.

```
bash run_checks.sh
GENG=/path/to/geng bash run_checks.sh   # optional: also the counts of cub.cpp (nauty 2.8.9, C++17)
```

It ends with `ALL CHECKS PASSED` and exit status 0 only if all checks succeed: the printed results are compared with the expected lines, the control with a damaged set must fail with exit status 1, and with `GENG` the counts must equal `output/exhaustive.txt`. The first form takes about a second with the standard library of Python 3 (we used 3.9.6); the second about half a minute more. It writes only to temporary files.

## Files

- `programs/verify.py`: all checks used in the proof.
- `programs/cub.cpp`, `programs/cond.h` (from AMR-2026-072): the exhaustive count over connected cubic graphs.
- `output/witnesses.txt`: the 16 sets (kind, n, graph6, set as a hexadecimal bit mask, bit i for vertex i).
- `output/exhaustive.txt`: the counts of `cub.cpp` for n ≤ 18.
- `output/run_checks.out`: the output of `GENG=… bash run_checks.sh` on 2026-12-26.
