# AMR-2026-042: status and reproduction

*Colonization times: a product bound for complete bipartite graphs with pendant leaves at two vertices* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

One vertex of a connected graph is occupied. In each step a uniformly random vertex is chosen; if it is occupied, it occupies
a uniformly random neighbour. [AMR-2026-024](../colonization-times/paper.md) studies which graph takes the longest time to be
filled, and states a product inequality, (II), that would show that it is the star. This report proves (II) for every complete
bipartite graph K_{a,b} with a, b ≥ 2 in which at most two vertices have pendant leaves, with any numbers of leaves.
For general connected graphs (II) remains a conjecture. A supplement, [AMR-2026-043](../colonization-balanced-bipartite-core-by-core/paper.md),
considers K_{s,s} with leaves at all vertices, but proves the inequality only for the orders that occupy all leaves at one vertex of
K_{s,s} before the next one.

## Status

Claude (Anthropic) wrote the paper and the programs. Codex (OpenAI) reviewed notes in Japanese with the proofs.
It found all results proved; no mathematical correction was needed. A third report, ANS-528, reviewed the English text, found
Theorem 1.1 and Corollary 1.2 proved, and ran all programs again. **There was no human review and no peer review.** Novelty is
not claimed.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Section 3: leaves at one vertex | proof | paper | ANS-521, ANS-528 |
| Section 4: two vertices on opposite sides | proof; the constants (4.2) by exact computation | paper; `opposite_inequality.py` | ANS-521, ANS-528 |
| Section 5: two vertices on the same side, b ≥ a | proof from Theorem 1.1 of AMR-2026-038, which includes finite interval computations | paper | ANS-525, ANS-528 |
| Section 6: two vertices on the same side, a > b | proof; finitely many pairs (a, b) by exact computation | paper; `same_small.py` | ANS-525 and ANS-528, with independent programs |
| Corollary 1.2 | proof from Theorem 1.1 and results of AMR-2026-024 and AMR-2026-038 | paper | ANS-528 |
| (II) for all K_{a,b} with leaves at any vertices, 5 ≤ n ≤ 15 | exact computation; not part of the proof | `scan.py` | ANS-521, with an independent program |

Nothing in this report is formalized in Lean.

## Contents and running

`paper.md` is the paper; `programs/` has the programs and `programs/output/` their outputs. Python 3, no packages. All programs
use exact rational arithmetic; the only decimals in a decision are in the last line of `same_steps.py`, which is a plausibility check.

```
cd programs
python3 opposite_inequality.py        # part of the proof
python3 same_small.py                 # part of the proof
python3 one_centre.py                 # the rest are tests
python3 opposite_rates.py
python3 opposite_orders.py 13
python3 same_conditions.py
python3 same_steps.py 13
python3 same_table.py
python3 same_local.py
python3 brute.py
python3 scan.py 5 15                  # prints running times, which differ
python3 scan.py 5 10 deg              # controls: must report failures
python3 scan.py 5 10 leaf
```

`output/scan_controls.out` has the output of the last two commands.

## License

Apache License 2.0, see [`LICENSE`](../../LICENSE).
