# AMR-2026-079: status and reproduction

*Fault-tolerant locating-dominating sets in regular graphs: the exact range of the formula* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed.

AMR-2026-072 gives a formula F(d, n) for the minimum size of error-detecting and error-correcting locating-dominating sets over all d-regular graphs with n vertices, if n is large. This report determines for every d ≥ 4 the number n₀(d) from which on the formula holds. For identifying codes it lowers the constants of AMR-2026-077.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 (error-detecting locating-dominating sets, exact) | proof; computation for d ≤ 13 (`det.py`) and three graphs (`graphs.py`) | Sections 3 and 4 | ANS-696, a working note, by hand and with separate programs |
| Theorem 2, lower bound for d ≠ 9 | proof | Section 3 | ANS-696, by hand |
| Theorem 2, F(d, n) ≥ 2d + 11 and d ≥ 41 (Lemma 15) | proof; uses a published theorem [Si] | Section 5 | ANS-696, by hand and with one separate construction |
| Theorem 2, the rest, and d = 9 | proof; uses a published theorem [CHR]; 117 systems found by computer (`cover.py`), a finite computation for d ≤ 40 (`finite.py`) and one graph (`d9.py`) | Sections 5 and 6 | ANS-700, a working note, by hand and with separate programs |
| Theorem 2, 4 ≤ d ≤ 8: replacement of an older computation by `finite.py` | computation | Section 6 | the older computation: ANS-700, 1490 cases; the new one: ANS-719, all 158 systems and the 127 whole graphs with nd even |
| Theorem 3 (identifying codes, constants 49 and 55) | proof; uses a published theorem [Si]; 111 blocks found by computer (`verify_blocks.py`) | Section 7 | ANS-699, a working note, by hand and with a separate program for the blocks |

[ANS-696](../../reviews/ANS-696-codex-ld-exact.md), [ANS-699](../../reviews/ANS-699-codex-ic-err-ld.md) and [ANS-700](../../reviews/ANS-700-codex-ld-n0.md), by OpenAI Codex, are about working notes in Japanese. They found the theorems proved and asked for corrections, which are made. We have not read the original papers [Si] and [CHR]; the reviewer compared the two statements with them. The English text was written afterwards. [ANS-719](../../reviews/ANS-719-codex-079-manuscript.md), also by OpenAI Codex, is a review of the English text, of the proofs and programs that were changed, and of a full run of `run_checks.sh`. It asked for three corrections (a theorem number, the wording about the constants 49 and 55, and the exit status of `det.py`), which are made; the corrected version has not been reviewed again. ANS-699 also treats a partial result for error-correcting locating-dominating sets, which is contained in Theorem 2 and does not appear in the paper. ANS-696 calls the exact formula for error-correcting sets a conjecture; it was made before the note with Theorem 2, and the conjecture turned out to be wrong for d = 9.

Nothing in this report has been checked in a proof assistant.

## Reproduce

Run from this folder.

```
bash run_checks.sh
```

It ends with `ALL CHECKS PASSED` and exit status 0 only if every program returns 0 and prints the expected lines. It took about 11 minutes and 0.11 GB of memory on an Apple M4 Max, and needs the standard library of Python 3 (we used 3.9.6) and a C++17 compiler. It writes only to temporary files.

## Files

- `programs/det.py`, `small.cpp`: Theorem 1. `programs/graphs.py`: whole graphs with all edges for d ≤ 9, both kinds.
- `programs/base.py`, `base.json`: the systems of Section 5, their definition (`good`) and the search. `finite.py`, `cover.py`, `d9.py`: the computations for Theorem 2. `compose.py`, `errcyc.py`: tests of Lemmas 12 and 15. `controls.py`: wrong inputs.
- `programs/verify_blocks.py`, `blocks_DET_IC.json`, `blocks_ERR_IC.json`: the blocks of Section 7. `cert.py`: the search that found them. `ic.py`, `bbg.py`, `setup.py`: tests of Theorem 3.
- `output/run_checks.out`: the output of `run_checks.sh` on 2026-12-26.
