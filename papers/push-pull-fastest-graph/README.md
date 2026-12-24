# AMR-2026-065: status and reproduction

*The fastest graph for asynchronous push&pull rumour spreading* ([paper.md](paper.md)). A counterpart of [AMR-2026-049](../push-pull-slowest-graph/paper.md). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

Every vertex of a connected graph with n vertices calls a random neighbour at rate one, and a rumour known to one of the two is then known to both. How short can the average time be until everybody knows it? In the complete graph it is about log n. This report proves that the shortest possible average time is ½ log n + ½ log log n, up to a bounded error. It is attained by a graph with one hub that is joined to all others and a sparse random graph on the others.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1.1: lower bound with constant 1/2 | proof | Section 2 | [ANS-615](../../reviews/ANS-615-codex-pushpull-fastest.md) |
| Theorem 1.2: lower bound with the second term | proof | Section 3 | ANS-615; the explicit condition in part (ii) [ANS-628](../../reviews/ANS-628-codex-pushpull-confirm.md) |
| Theorem 1.3, start at the hub | proof | Section 4 | ANS-615 |
| Theorem 1.3, other starts | proof | Section 4 | ANS-615 found a gap and gave a repair; ANS-628 found the repaired proof correct |
| Table in Section 5: fastest graphs for n ≤ 8 | computation (exact) | `small.py` | ANS-615, with its own programs and its own list of graphs |
| Tests of the steps | exact, floating point and simulation, see Section 6 | `steps.py`, `sets.py` | ANS-615 (`steps.py`), ANS-628 (`sets.py`) |
| Times for n up to 100,001 | simulation | `simulate.py` | run again in ANS-628 |

The reports are about a working note in Japanese with the same theorems, proofs and programs. The English text has not been reviewed.

## Reproduce

Run from the folder `programs`. Requirements: Python 3.9 or later, standard library only.

```
sh run_all.sh            # writes to output/
sh run_all.sh OUT        # writes to another folder and compares the outputs with output/
```

This takes about 35 seconds and 140 MB on a laptop, one program after the other. The script ends with exit status 0 only if all checks succeed and, with `OUT`, all outputs are the same as the saved ones. A program ends with 3 if a check fails or a control does not fail.

| Program | Purpose |
|---|---|
| `small.py data/connected_3_8.g6 8` | the table of Section 5, exact; it also checks the formula for complete graphs and stars |
| `steps.py data/connected_3_8.g6` | tests of the steps of the lower bound, with controls; not part of the proofs |
| `sets.py` | test of the first bound in (4.1) on random graphs, with a control; not part of the proofs |
| `simulate.py` | not run by the script; the simulation of Section 6, floating point, about 10 seconds and 160 MB; last digits can differ on another machine |

`data/connected_3_8.g6` has the connected graphs with 3 to 8 vertices, one per isomorphism class, in the graph6 format; it is the file of AMR-2026-049.

`SHA256SUMS` has the checksums of all other files: `shasum -a 256 -c SHA256SUMS`.

## License

Apache License 2.0, see [`LICENSE`](../../LICENSE).
