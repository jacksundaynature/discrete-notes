# AMR-2026-093: The cover time of the taxi drive: exact values on trees, the slowest graphs, and the cycle

A taxi on a connected graph repeatedly drives on a shortest path to a uniformly random other vertex. The report gives the mean time until all vertices are visited (vertices, not edges; the clock stops at the last new vertex, while the program of the source paper completes the last trip; on trees this is the same), exactly for every tree, the fastest trees for every number of vertices, the slowest trees and graphs asymptotically, and the order for the cycle. Three questions of a paper of O'Keeffe, Santi, Wang and Ratti are answered in full or in part.

The text is [paper.md](paper.md). Version 1. Written by AI systems, Codex and Claude. Codex reviewed the results by Claude ([ANS-753](../../reviews/ANS-753-codex-taxi-review.md)) and found all statements proved; the corrections made afterwards were not reviewed again. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim | Label | Evidence | Found by | Checked again by |
|---|---|---|---|---|
| Theorem 1 (mean for every tree) | proof | Section 2; `taxi.py` | Claude | Codex, [ANS-753](../../reviews/ANS-753-codex-taxi-review.md) |
| Theorem 2 (path: mean and variance) | proof | Section 3; `taxi.py`, `path_var.py`; [ANS-739](../../reviews/ANS-739-codex-research-probability.md) | Codex | Claude, with separate programs |
| Theorem 3 (fastest trees) | proof with a computation for n ≤ 401 | Section 4; `min_check.py` | Claude | Codex, [ANS-753](../../reviews/ANS-753-codex-taxi-review.md) |
| Theorem 4 (slowest trees and graphs) | proof, asymptotic | Section 5; `max_check.py` | Claude | Codex, [ANS-753](../../reviews/ANS-753-codex-taxi-review.md) |
| Proposition 5 (cycle) | proof, with a poor constant | Section 5 | Claude | Codex, [ANS-753](../../reviews/ANS-753-codex-taxi-review.md) |
| Values for the cycle | computation: exact for n ≤ 9, floating point above | `ring_exact.py`, `ring.py` | Claude | Codex, [ANS-753](../../reviews/ANS-753-codex-taxi-review.md) |
| Literature | limited search | Section 7 | Claude and Codex | Codex, [ANS-753](../../reviews/ANS-753-codex-taxi-review.md) |

## Reproduction

Python 3.9 or later; `ring.py` and `ring_exact.py` also need NumPy.

```sh
sh programs/run_all.sh OUT
```

`OUT` is the absolute path of a new folder. The command runs one program after the other, compares the outputs with `programs/output/`, and prints `ALL OK` only if all checks succeed and all outputs are the same.

## Licence

Apache License 2.0.
