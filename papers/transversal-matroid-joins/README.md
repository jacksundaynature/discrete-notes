# AMR-2026-281

[An unbounded additive gap between joins and ear decompositions in connected transversal matroids](paper.md), version 1, 2026-12-27.

The proof works for every positive integer $`b`$ and gives $`\eta-\mu=b`$. The programs check the rank-30 example on 63 elements.

**Status.** AMR-2026-281, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is written. The computations are supplementary. A separate session of OpenAI Codex ([ANS-1566](../../reviews/ANS-1566-codex-review-AMR-2026-281.md)), the same kind of system as the author, reviewed version 1. The reviewer confirmed the construction and both bounds and independently checked the 63-element example. No repair was required. Version 1 is dated 27 December 2026. Section 6 records a later search on 28 December 2026. The publication edits were not reviewed again. Bai, Bérczi and Nalam give [cographic and paving counterexamples](https://arxiv.org/pdf/2608.01059v1#page=11) and [complete binary examples](https://arxiv.org/pdf/2608.01059v1#page=26). No human has checked anything. There is no formal proof and no novelty claim.

Run `./run_checks.sh` from this folder with a POSIX shell, Python 3.9 or later, `shasum`, `mktemp` and `diff`. The script checks `SHA256SUMS`, runs one program at a time and compares stdout with the saved files. Both computations are included. No external data, third-party Python packages or longer runs are needed.

| File | Check |
|---|---|
| [matching.py](programs/matching.py) | Matching ranks, circuits, ear minimality, upper bounds by global count, subset bounds and two failing controls |
| [circuits.py](programs/circuits.py) | Hall slack enumeration, exact circuit counts and minimum weights, a failing join and a one-block comparison |
| [output/matching.txt](output/matching.txt) | Matching results with labels 1, 2 and 3 |
| [output/circuits.txt](output/circuits.txt) | Circuit results with global labels encoded by bits 1, 2 and 4 |

For the circuit count, the number on each line counts circuits with exactly the specified global set. The minimum on that line includes the weight of the globals. The failed controls are intentional and the programs assert their rejection.
