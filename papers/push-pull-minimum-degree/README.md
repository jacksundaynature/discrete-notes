# AMR-2026-057: status and reproduction

*Asynchronous push&pull rumour spreading: the bound of the path for regular graphs and for graphs of large minimum degree* ([paper.md](paper.md)). A sequel to [AMR-2026-049](../push-pull-slowest-graph/paper.md). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

Every vertex of a connected graph with n vertices calls a random neighbour at rate one, and a rumour known to one of the two is then known to both. How long can it take on average until everybody knows it? For a path, started at an end, the mean is n − 5/3, and AMR-2026-049 conjectures that this is the maximum. This report proves the bound n − 5/3 for all regular graphs, for some ranges of degrees, and for all graphs in which every vertex has at least 45 neighbours.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1.1: degrees in a range | proof | Sections 2 and 3 | [ANS-590](../../reviews/ANS-590-codex-pp6.md) |
| The table after Theorem 1.1 | computation (exact) | `bounds.py` | ANS-590, with its own program |
| Theorem 1.2: all regular graphs; the coefficient of n | proof | Section 3 | ANS-590, which supplied a part of the proof |
| Theorem 1.2: the coefficient is the best possible for orders, for odd d from 3 to 59 | proof with an exact finite computation | Section 6; `bounds.py` | ANS-590, with its own program |
| Theorem 1.3: minimum degree δ, any maximum degree | proof | Sections 4 and 5.1 | ANS-590 |
| Theorem 1.4: minimum degree at least 45 | computer-assisted proof (exact) | Section 5.2; `min_degree.py` | [ANS-593](../../reviews/ANS-593-codex-pp7.md) and [ANS-597](../../reviews/ANS-597-codex-057-45-confirm.md), each with its own program |
| Theorem 1.5: chains with mean time about n/2 | proof | Section 6 | ANS-590 |
| The constant in Lemma 4.1 cannot be 1/2 | exact example | Section 4; `check_steps.py` | ANS-590 |
| Strict inequality (two remarks) | proof | Sections 3 and 5.2 | [ANS-596](../../reviews/ANS-596-codex-057-confirm.md) (Section 3), ANS-597 (Section 5.2) |
| The values 0.533 and 0.594 in Section 8 | floating-point search, heuristic, no proof | `explore.py` | not reproduced |
| The conjecture for all connected graphs | conjecture | see AMR-2026-049 | – |

ANS-590 and ANS-593 are about working notes in Japanese that were written before this text. ANS-590 found one error, in a test: four orders used in the test were not admissible. This is corrected. ANS-593 found no error. ANS-596 is about the English text and its programs in an earlier form, with 86 in place of 45 in Theorem 1.4. ANS-597 is about the changes from that form to the present one. Both found everything correct and asked for no change.

## Reproduce

Run from the folder `programs`. Requirements: Python 3.9 or later, standard library only.

```
sh run_all.sh            # writes to output/
sh run_all.sh OUT        # writes to another folder and compares the outputs with output/
```

This takes about two minutes and 15 MB on a laptop, one program after the other. The script ends with exit status 0 only if all checks succeed and all controls fail as they should. A program ends with 3 if a checked statement is false.

| Program | Purpose |
|---|---|
| `bounds.py` | part of the proofs: the table after Theorem 1.1 |
| `bounds.py 21/20` | control: with larger values of w the bound for degree 2 must fail |
| `min_degree.py` | part of the proof of Theorem 1.4: the finite conditions of Section 5.2 for minimum degree 45, about 90 seconds |
| `min_degree.py 45 29/500 63/100` | control: with a larger constant the conditions must fail |
| `min_degree.py 44 29/500 6181/10000`, `min_degree.py 44 3/50 6181/10000` | controls: for minimum degree 44 the conditions must fail; this is a limit of the method, not of the conjecture |
| `check_min_degree.py` | tests of the steps of Section 5.2 on graphs, with controls; not part of the proofs |
| `check_steps.py data/connected_3_8.g6` | tests of the steps of the proofs on graphs, with controls; not part of the proofs |
| `explore.py` | not run by the script; the numerical search of Section 8, needs `numpy` and `scipy`; last digits can differ on another machine |

`data/connected_3_8.g6` has the connected graphs with 3 to 8 vertices, one per isomorphism class, in the graph6 format; it is the file of AMR-2026-049, and only graphs with at most 7 vertices are used.

`SHA256SUMS` has the checksums of all other files: `shasum -a 256 -c SHA256SUMS`.

## License

Apache License 2.0, see [`LICENSE`](../../LICENSE).
