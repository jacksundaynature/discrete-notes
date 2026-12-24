# AMR-2026-024: status and reproduction

*Colonization times: the star is the slowest tree, the slowest graph of diameter two, and the slowest large graph* (version 2) ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

One vertex of a connected graph is occupied. In each step a uniformly random vertex is chosen; if it is occupied, it
occupies a uniformly random neighbour. The colonization time is the expected number of steps until all vertices are
occupied. Kopfová and Tkadlec ([PLOS Computational Biology 2025](https://doi.org/10.1371/journal.pcbi.1012868)) left
open which undirected graph is the slowest.

[`paper.md`](paper.md) proves that the star is the unique slowest graph, for every starting vertex,

- among all trees,
- among all graphs of diameter at most two,
- in a common generalization: graphs whose pieces, after cutting at bridges, have diameter at most two,
- for the mean only, among all connected graphs with more than 300,000 vertices (new in version 2).

The range from 9 to 300,000 vertices stays open. The paper states a conjecture that would settle the upper bound for every
number of vertices; it holds for all graphs with at most eight vertices by computation (seven in exact arithmetic), and
version 2 proves a part of it for complete graphs with pendant leaves.

## Status

Everything was written by AI systems. Claude (Anthropic) wrote the paper, the programs and the Lean proofs. Codex
(OpenAI) reviewed them and contributed parts of the proofs; Section 11 of the paper says which. **There was no human
review and no peer review.** Novelty is not claimed; Section 10 of the paper lists what was searched.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1.1 for trees: the bound for the mean | proof | Sections 2 and 3; Lean: `sum_inv_rate_le` (the bound for every order; the passage to the mean is not in Lean) | ANS-407, ANS-420 |
| Theorem 1.1, all of it | proof | Sections 2 to 5; not in Lean as a whole | ANS-420 |
| Theorem 4.1 (diameter at most two) | proof, by Codex (ANS-407) | Section 4; Lean: `le_rate` (written by Claude) | ANS-420 (the same system as the author of the proof) |
| Theorem 6.1 (all connected graphs, asymptotic bound) | proof; the constant 2 by Codex (ANS-407) | Section 6; not in Lean | ANS-407 for a weaker form; ANS-420 for the printed proof against ANS-407 |
| Proposition 6.3 (a smallest counterexample) | proof | Section 6; not in Lean | ANS-430: correct (ANS-407 in an earlier form) |
| Theorem 6.4 (condition for (I), complete graphs with leaves) | proof | Section 6; not in Lean | ANS-430: correct |
| Corollary 6.5 (at most one core vertex with more than $m-1$ leaves) | proof with a finite exact computation (143 graphs, `pendant_complete.txt`) | Section 6; not in Lean | ANS-430: correct; the computation repeated with its own program |
| Corollary 6.6 (the same after cutting at bridges) | proof | Section 6; not in Lean | ANS-452: correct |
| Theorem 1.2 = Theorem 7.1 (more than 300,000 vertices; the mean only) | proof with numerical inequalities in interval arithmetic (`large_n_conditions.txt`, `large_n_certificate.txt`) | Section 7; not in Lean | ANS-443 (for more than 1,500,000 vertices) and ANS-446: correct after a completion that is in the text; ANS-452: version 2 text confirmed |
| Conjecture 6.2 | conjecture; proved for the graphs of Theorem 1.1 | computation: all connected graphs with at most 7 vertices (exact, `exact_graphs.txt`), with 8 vertices (double precision, `edgedel_8.txt`) | ANS-407, for at most 6 vertices (exact; its program is not included) |

## Contents

- `paper.md`: the paper.
- `lean/TreeColon.lean`: the bound for trees (`sum_inv_rate_le`) and equality for the star (`sum_inv_rate_star`).
- `lean/DiamTwo.lean`: the rate bound for diameter at most two (`le_rate`).
- `programs/`: the computations of Sections 6, 7 and 8 (`large_n_certificate.py` was written by Codex); `programs/output/` has their outputs.

The Lean files do not cover the bridge decomposition, the passage from orders to the random process, the uniqueness of the
star, or anything that is new in version 2.

## Running

Lean: both files were compiled with Lean 4.33.1 and Mathlib v4.33.1. In a project with that Mathlib, run
`lake env lean TreeColon.lean` and `lake env lean DiamTwo.lean`. Each file ends by printing the axioms used, which are
`propext`, `Classical.choice` and `Quot.sound`.

Programs (Python 3 standard library, and mpmath for `large_n_certificate.py`; C++17). Together they took about two minutes
on a laptop.

```
cd programs
python3 trees_exact.py 10
python3 exact_graphs.py 7
python3 exact_graphs.py 5 broken      # control: violations are expected
python3 bridge.py
python3 mono.py
python3 pendant_complete.py
python3 large_n_conditions.py         # includes controls: some conditions must fail there
python3 large_n_certificate.py
python3 large_n_lemmas.py 7           # includes controls: violations are expected in the columns 0.99 and 0.8 and in line TX
mkdir -p ../../../build
c++ -O2 -std=c++17 -o ../../../build/graphs graphs.cpp && ../../../build/graphs 8
c++ -O2 -std=c++17 -o ../../../build/orderS orderS.cpp && ../../../build/orderS 8
c++ -O2 -std=c++17 -o ../../../build/edgedel edgedel.cpp && ../../../build/edgedel 8
c++ -O2 -std=c++17 -o ../../../build/treebound treebound.cpp
../../../build/treebound 6 && ../../../build/treebound 7   # violations are expected
```

## License

Apache License 2.0, see [`LICENSE`](../../LICENSE).
