# AMR-2026-094: status and reproduction

*Fault-tolerant identifying codes in regular graphs: a lower bound for the range of the formula, and exact values for small degrees* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed.

AMR-2026-058 gives a formula F(d, n) for the minimum size of error-detecting and error-correcting identifying codes over all d-regular graphs with n vertices, exact for large n. This report gives a lower bound for the number n₀(d) from which on it is exact, n₀(d) > (2/3)d² + (2/5)d − 4 and n₀(d) > (2/3)d² + (4/9)d − 5 for all d outside two short lists, and shows by computation that a sharpened form of the bound is the exact value for 6 ≤ d ≤ 58 (error-correcting) and 6 ≤ d ≤ 56 (error-detecting).

**Lean proof (version 2, 2026-12-30).** Lean checks both parts of Theorem 1, including the slack inequalities for error-correcting and error-detecting identifying codes in regular graphs, the small-code bounds and the extra odd-size bound. The degree lists in Corollary 2 and the computer-assisted exact values in Theorem 3 are outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 (counting inequalities) | proof | Section 2 | ANS-750, by hand. See also the [Lean proof](lean/README.md) for the scope given above. |
| Corollary 2 (lists of degrees, lower bounds) | proof; computation for d < 5000 (`n0.py`) | Section 3 | ANS-750, by hand and with separate arithmetic; the simplified proof and the bound N(d) > qc/p − 4 were added afterwards and not reviewed |
| Theorem 3 (exact values) | proof with computations: systems found by computer (`window.py`, `exc.py`) and checked from the definitions | Sections 4 and 5 | ANS-750: the argument, 7,385 systems regenerated and checked with a separate program, 64 of them completed to whole graphs; for the larger degrees only the records were checked |
| Conjecture | conjecture | Section 1 | — |

[ANS-750](../../reviews/ANS-750-codex-ic-n0.md), by OpenAI Codex, is about a working note in English with the same theorems and programs; its line numbers refer to that note, which is not published. It asked for one correction, which is made. The text was written afterwards and has not been reviewed. The windows for d ≥ 26 that the reviewer saw were computed with a version of the search program that had an error (it could only cause missing cases, and there were none); see the end of Section 5 for the run after the correction.

The [Lean proof](lean/README.md) covers Theorem 1 only.

## Reproduce

Run from this folder.

```
bash run_checks.sh          # windows for d <= 25 and the exceptional degrees, about a minute
bash run_checks.sh full     # all windows of Theorem 3
```

Each ends with `ALL CHECKS PASSED` and exit status 0 only if every check succeeds. Needs the standard library of Python 3 (we used 3.9.6) and a C++17 compiler; one process at a time. It writes only to a temporary folder. The full run took 71 minutes on an Apple M4 Max on 2026-12-26, after the correction of the search program; its memory use was not measured (the reviewer measured about 0.13 GB for a search process). The quick run takes about a minute.

## Files

- `src/sys.cpp`, `src/sys3.cpp`: the searches. `src/window.py`: the windows and the check from the definitions (`check`). `src/exc.py`: the exceptional degrees. `src/n0.py`: N(d), L(d) and the final checks. `src/lower.py`: F and N(d).
- `src/check.py`: checks on the graphs of AMR-2026-058, not used in the proofs; run as `python3 src/check.py ../fault-tolerant-identifying-codes-orders/data/graphs.json`.
- `output/full.out`: the output of `run_checks.sh full` on 2026-12-26; `output/win_ERR.txt`, `output/win_DET.txt`, `output/exc_ERR.txt`, `output/exc_DET.txt`: its records.
