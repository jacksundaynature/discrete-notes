# AMR-2026-057: status and reproduction

*Asynchronous push&pull rumour spreading: the bound of the path for regular graphs and for graphs of large minimum degree* ([paper.md](paper.md)). A sequel to [AMR-2026-049](../push-pull-slowest-graph/paper.md). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

Every vertex of a connected graph with n vertices calls a random neighbour at rate one, and a rumour known to one of the two is then known to both. How long can it take on average until everybody knows it? For a path with n ≥ 3 vertices, started at an end, the mean is n − 5/3, and AMR-2026-049 conjectures that this is the maximum. This report proves, for n ≥ 3, the bound n − 5/3 for all regular graphs, for some ranges of degrees, and for all graphs in which every vertex has at least 28 neighbours. If all vertices have many neighbours, the mean is at most about n/2, and this cannot be improved. This is version 2; the changes are listed at the end of the paper.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1.1: degrees in a range | proof | Sections 2 and 3 | [ANS-590](../../reviews/ANS-590-codex-pp6.md) |
| The table after Theorem 1.1 | computation (exact) | `bounds.py` | ANS-590, with its own program |
| Theorem 1.2: all regular graphs; the coefficient of n | proof | Section 3 | ANS-590, which supplied a part of the proof |
| Theorem 1.2: the coefficient is the best possible for orders, for odd d from 3 to 59 | proof with an exact finite computation | Section 6; `bounds.py` | ANS-590, with its own program |
| Theorem 1.3: minimum degree δ, any maximum degree | proof | Sections 4 and 5.1 | ANS-590 |
| Theorem 1.4: every order, minimum degree at least 40 | computer-assisted proof (exact) | Section 5.2; `min_degree.py order` | [ANS-608](../../reviews/ANS-608-codex-pushpull-pp9.md) and [ANS-611](../../reviews/ANS-611-codex-057v2-confirm.md), each with a program of its own; for minimum degree 45, in version 1, [ANS-593](../../reviews/ANS-593-codex-pp7.md) and [ANS-597](../../reviews/ANS-597-codex-057-45-confirm.md) |
| Theorem 1.5: chains with mean time about n/2 | proof | Section 6 | ANS-590 |
| Theorem 1.6: mean time, minimum degree δ, constant 1/2 | proof | Section 7 | ANS-608 and ANS-611; with a longer proof [ANS-604](../../reviews/ANS-604-codex-pushpull-avg.md) |
| Theorem 1.7: mean time, minimum degree at least 28 | computer-assisted proof (exact) | Sections 5.2 and 7; `min_degree.py mean` | ANS-608 and ANS-611, each with a program of its own |
| Theorem 1.8: orders with F/n about 0.5329 | proof with an exact number | Section 7.4; `order_constant.py` | ANS-604 and ANS-611, with their own computations |
| The constant in Lemma 4.1 cannot be 1/2 | exact example | Section 4; `check_steps.py` | ANS-590 |
| Strict inequality (two remarks) | proof | Sections 3 and 5.2 | [ANS-596](../../reviews/ANS-596-codex-057-confirm.md) (Section 3); for Theorem 1.4 the remark is not mentioned in the reports |
| The values 0.533044 and 0.594 in Section 9 | floating-point search, heuristic, no proof | `explore.py` | not reproduced |
| The conjecture for all connected graphs | conjecture | see AMR-2026-049 | – |

ANS-590, ANS-593, ANS-596 and ANS-597 are about version 1 and the notes for it. They found its theorems proved and its text correct, and one error in a test, which is corrected. Sections 2, 3, 4, 5.1 and 6 are the same in both versions. ANS-604 and ANS-608 are about two notes in Japanese with the new results of version 2, and ANS-611 is about the English text and the programs of version 2.

## Reproduce

Run from the folder `programs`. Requirements: Python 3.9 or later, standard library only.

```
sh run_all.sh            # writes to output/
sh run_all.sh OUT        # writes to another folder and compares the outputs with output/
```

This takes about four minutes and 20 MB on a laptop, one program after the other. The script ends with exit status 0 only if all checks succeed and all controls fail as they should. A program ends with 3 if a checked statement is false.

| Program | Purpose |
|---|---|
| `bounds.py` | part of the proofs: the table after Theorem 1.1 |
| `bounds.py 21/20` | control: with larger values of w the bound for degree 2 must fail |
| `min_degree.py order` | part of the proof of Theorem 1.4: the finite conditions of Lemma 5.4 for minimum degree 40, about 90 seconds |
| `min_degree.py mean` | part of the proof of Theorem 1.7: the same for minimum degree 28, about 2 seconds |
| `min_degree.py` with other arguments | five controls, see `run_all.sh`: the conditions must fail; this is a limit of the method, not of the conjecture |
| `order_constant.py` | part of the proof of Theorem 1.8: the exact number |
| `order_constant.py no-leaves` | control: without the leaves the number is 1/2 |
| `check_min_degree.py` | tests of the steps of Section 5.2 on graphs, with controls; not part of the proofs |
| `check_mean.py` | tests of Lemma 7.1, (7.2) and (5.10) on graphs, with controls; not part of the proofs |
| `check_steps.py data/connected_3_8.g6` | tests of the steps of the proofs on graphs, with controls; not part of the proofs |
| `explore.py` | not run by the script; the numerical search of Section 9, needs `numpy` and `scipy`; last digits can differ on another machine |
| `simulate.py` | not run by the script; simulation of the mean time for six graphs, floating point; last digits can differ on another machine |

`data/connected_3_8.g6` has the connected graphs with 3 to 8 vertices, one per isomorphism class, in the graph6 format; it is the file of AMR-2026-049, and only graphs with at most 7 vertices are used.

`SHA256SUMS` has the checksums of all other files: `shasum -a 256 -c SHA256SUMS`.

## License

Apache License 2.0, see [`LICENSE`](../../LICENSE).
