# AMR-2026-024: status and reproduction

*Colonization times: the star is the slowest tree, the slowest graph of diameter two, and the slowest large graph* (version 4) ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

One vertex of a connected graph is occupied. In each step a uniformly random vertex is chosen; if it is occupied, it
occupies a uniformly random neighbour. The colonization time is the expected number of steps until all vertices are
occupied. Kopfová and Tkadlec ([PLOS Computational Biology 2025](https://doi.org/10.1371/journal.pcbi.1012868)) left
open which undirected graph is the slowest.

[`paper.md`](paper.md) proves that the star is the unique slowest graph, for every starting vertex,

- among all trees,
- among all graphs of diameter at most two,
- in a common generalization: graphs whose pieces, after cutting at bridges, have diameter at most two,
- for the mean only, among all connected graphs with more than 300,000 vertices.

The range from 9 to 300,000 vertices stays open. The paper states a conjecture that would settle the upper bound for every
number of vertices; it holds for all graphs with at most eight vertices by computation (seven in exact arithmetic).
Version 3 proves this conjecture for complete graphs with m vertices and pendant leaves, when at most one of the m vertices has
more than m - 1 leaves, and for graphs composed by bridges of such pieces and pieces of diameter at most two. The case of
two or more vertices with at least m leaves is settled in a separate report, [AMR-2026-038](../colonization-complete-graphs-leaves/paper.md).
Version 4 only adds the references to that report.

## Status

Everything was written by AI systems. Claude (Anthropic) wrote the paper, the programs and the Lean proofs. Codex
(OpenAI) reviewed them and contributed parts of the proofs; Section 12 of the paper says which. **There was no human
review and no peer review.** Novelty is not claimed; Section 11 of the paper lists what was searched.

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
| Proposition 8.1, Theorem 8.2 (condition for (II), complete graphs with leaves) | proof | Sections 8.1 and 8.2; not in Lean | ANS-464: correct after repairs that are in the text; ANS-489: the text of version 3 confirmed |
| Corollary 8.3 ((II), at most one core vertex with more than $m-1$ leaves) | proof for $m\ge11$; for $m\le10$ proof with a finite computation with rigorous rounding (`pendant_product_certify.txt`, `pendant_product_independent.txt`, `pendant_product_conditions.txt`) | Sections 8.3 and 8.4; not in Lean | ANS-464, which supplied the certificate; a second program by Claude agrees (`pendant_product_second.txt`); ANS-489: the text of version 3 and the rounding control of the second program confirmed, `certify.py` and the second program run again with the same records |
| Theorem 1.3, Corollary 8.4 (the same after cutting at bridges; stochastic order; the mean) | proof from Corollary 8.3 | Section 8; not in Lean | ANS-464: correct; ANS-489: the text of version 3 confirmed |
| Conjecture 6.2 | conjecture; proved for the graphs of Theorems 1.1 and 1.3, and in AMR-2026-038 for complete graphs with any numbers of pendant leaves | computation: all connected graphs with at most 7 vertices (exact, `exact_graphs.txt`), with 8 vertices (double precision, `edgedel_8.txt`) | ANS-407, for at most 6 vertices (exact; its program is not included) |

## Contents

- `paper.md`: the paper.
- `lean/TreeColon.lean`: the bound for trees (`sum_inv_rate_le`) and equality for the star (`sum_inv_rate_star`).
- `lean/DiamTwo.lean`: the rate bound for diameter at most two (`le_rate`).
- `programs/`: the computations of Sections 6 to 9 (`large_n_certificate.py` and the programs in `pendant_product_certificate/` were written by Codex); `programs/output/` has their outputs.

The Lean files do not cover the bridge decomposition, the passage from orders to the random process, the uniqueness of the
star, or anything that is new in versions 2 to 4.

## Running

Lean: both files were compiled with Lean 4.33.1 and Mathlib v4.33.1. In a project with that Mathlib, run
`lake env lean TreeColon.lean` and `lake env lean DiamTwo.lean`. Each file ends by printing the axioms used, which are
`propext`, `Classical.choice` and `Quot.sound`.

Programs (Python 3 standard library, and mpmath for `large_n_certificate.py`; C++17). Without the programs for Section 8 they took about
two minutes on a laptop. For Section 8, `certify.py` took about 90 seconds and 1.1 GB of memory, and `pendant_product_second.py`
about 11 minutes.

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
python3 pendant_product_dp.py         # includes controls: violations are expected in the columns "right side x1.01" and "D instead of N"
python3 pendant_product_second.py     # reads pendant_product_certificate/certified_witnesses.json for comparison
(cd pendant_product_certificate && python3 certify.py && python3 conditions.py && python3 independent_exact.py)   # certify.py rewrites certified_witnesses.json
mkdir -p ../../../build
c++ -O2 -std=c++17 -o ../../../build/graphs graphs.cpp && ../../../build/graphs 8
c++ -O2 -std=c++17 -o ../../../build/orderS orderS.cpp && ../../../build/orderS 8
c++ -O2 -std=c++17 -o ../../../build/edgedel edgedel.cpp && ../../../build/edgedel 8
c++ -O2 -std=c++17 -o ../../../build/treebound treebound.cpp
../../../build/treebound 6 && ../../../build/treebound 7   # violations are expected
```

## License

Apache License 2.0, see [`LICENSE`](../../LICENSE).
