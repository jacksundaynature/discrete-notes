# AMR-2026-049: status and reproduction

*The slowest graph for asynchronous push&pull rumour spreading: trees, maximum degree four, and a linear bound for all graphs* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

Every vertex of a connected graph with n vertices calls a random neighbour at rate one, and a rumour known to one of the two is then known to both. How long can it take on average until everybody knows it? The known bound is 4n (Acan, Collevecchio, Mehrabian, Wormald). For a path with n ≥ 3 vertices, started at an end, the mean is n − 5/3, and we conjecture that this is the maximum for n ≥ 3.

**Lean proof (version 2, 2026-12-30).** Lean checks the admissible-order bound and equality case of Theorem 1.1. On a tree with n ≥ 3 vertices the sum of reciprocal transmission rates is at most n − 5/3. Equality forces a path listed from one end. The paper obtains the expected-time bound by averaging these sums in (1.1). The probabilistic reduction and Theorems 1.2–1.4 are outside this file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1.1: maximum n − 5/3 for trees, for every order of learning; equality only for the path | proof; constants by exact computation | Section 3; `lemma_exact.py` | [ANS-565](../../reviews/ANS-565-codex-pushpull.md), with its own program. See also the [Lean proof](lean/README.md) for the scope given above. |
| Theorem 1.2: the same for all connected graphs of maximum degree at most 4 | computer-assisted proof (exact, integers) | Section 6; `certificate.json`, `check_certificate.py` | [ANS-574](../../reviews/ANS-574-codex-pushpull-deg4.md), with its own program |
| Theorem 1.3: less than 1.586 n for all connected graphs | proof | Section 5 | ANS-565 |
| Theorem 1.4: at most 2n − 3 for pull only, sharp | proof | Section 4 | ANS-565 |
| The conjecture for all connected graphs | conjecture | tests for n ≤ 8; proved for trees and for maximum degree at most 4 | – |
| The slopes 1.042 and 1 of linear programs in Section 8 | floating-point computation, no proof | runs whose programs are not included | not reviewed |

ANS-565 and ANS-574 are about working notes that were written before this text. A confirmation review, [ANS-578](../../reviews/ANS-578-codex-049-confirm.md), found the statements, the proofs and the rewritten programs `configurations.py`, `check_certificate.py` and `check_graphs.py` correct. `certificate.json` is the file that ANS-574 checked. [ANS-571](../../reviews/ANS-571-codex-pushpull-deg3.md) is about an earlier proof for maximum degree 3, which is no longer in the paper, and about `charge.py`.

ANS-578 found one gap in the reproduction: `run_all.sh` could not make a folder in a read-only copy, so the reviewer did not run the whole script. It can now write to other folders. The programs now also show a failure by their exit status, which they did not do before. The author has run the changed script completely in a read-only copy, and all outputs are the same as before. These changes, and the changes of the status notes and of a few sentences in the paper, have not been reviewed.

## Reproduce

Run from the folder `programs`. Requirements: Python 3.9 or later, standard library only, and a C++17 compiler called `c++`.

```
sh run_all.sh                   # writes to output/ and build/
sh run_all.sh OUT BUILD         # writes to two other folders and compares the outputs with output/
```

This takes about 41 seconds and 130 MB on a laptop, one program after the other. The script ends with exit status 0 only if all checks succeed and all controls fail as they should. Every program ends with 0 if its checks succeed and with 3 if a checked statement is false. The files `output/*_control.out` are from runs with a deliberately changed statement.

The proofs use only `lemma_exact.py` (Lemma 3.1) and `check_certificate.py` with `configurations.py` and `certificate.json` (Section 6). The other programs are tests; Section 7 of the paper lists them with their ranges and controls. The programs in C++ and `charge.py` use floating-point numbers and print rounded values, so on another machine a last digit could differ.

`data/connected_3_8.g6` has the connected graphs with 3 to 8 vertices, `data/trees_9_13.g6` the trees with 9 to 13 vertices, one per isomorphism class, in the graph6 format. They are used only in tests.

`SHA256SUMS` has the checksums of all other files: `shasum -a 256 -c SHA256SUMS`.

## License

Apache License 2.0, see [`LICENSE`](../../LICENSE).
