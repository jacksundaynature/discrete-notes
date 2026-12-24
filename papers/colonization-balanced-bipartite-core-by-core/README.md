# AMR-2026-043: status and reproduction

*Colonization times: core-by-core orders in balanced complete bipartite graphs with pendant leaves* ([paper.md](paper.md)). A supplement to [AMR-2026-042](../colonization-complete-bipartite-leaves/paper.md). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

One vertex of a connected graph is occupied. In each step a uniformly random vertex is chosen; if it is occupied, it occupies
a uniformly random neighbour. [AMR-2026-024](../colonization-times/paper.md) states a product inequality, (II), for all
occupation orders. It would show that the star takes the longest time to be filled. This report takes the complete bipartite graph
K_{s,s}, s ≥ 2, with any numbers of pendant leaves at all its vertices. It proves the inequality of (II) for the *core-by-core*
orders, in which all leaves at a vertex of K_{s,s} are occupied before the next vertex of K_{s,s}.

**Not covered:** other orders, unequal sides K_{a,b} with a ≠ b, and the stronger table inequality (P) described in Section 1.
Appendix A (new in version 2) has partial results for unequal sides and examples in which three ways to complete the proof fail; it proves (II) for no such graph.
So (II) and the bound for the colonization time are not proved here for these graphs.

## Status

Written by Claude (Anthropic), reviewed by Codex (OpenAI; [ANS-538](../../reviews/ANS-538-codex-colon-kab8.md): proved). This review was of a note in
Japanese. A second report, [ANS-541](../../reviews/ANS-541-codex-043.md), reviewed the English text of version 1 and found it correct. The changes after each report are
listed at the top of the paper. Appendix A was reviewed as notes ([ANS-550](../../reviews/ANS-550-codex-colon-kab14.md), [ANS-557](../../reviews/ANS-557-codex-colon-propR.md): its statements are proved) and in parts of the
English text with its main program ([ANS-582](../../reviews/ANS-582-codex-043appendix.md): correct). The last changes of version 2 were not reviewed. **There was no human review and no peer review.** Novelty is not claimed.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1.1 | proof; finitely many inequalities by exact integer enclosures | paper, Sections 2 to 5; `finite.py` | ANS-538, with an independent enclosure of the logarithm; ANS-541 |
| Theorem 1.1 for all core-by-core orders with n ≤ 10 | exact computation; not part of the proof | ANS-538, with its own program | |
| The single steps, on random core-by-core orders | floating point test; not part of the proof | `steps.py` | ANS-538, with another seed |
| Section 6: the estimates fail for K_{2,3} | exact example | paper; supplied by ANS-538 | the author, by hand; ANS-541 |
| Section 6: the three examples for overlapping stars | exact computation; not part of the proof | `overlap.py` | ANS-541, with an independent program |
| Proposition A.1 and Lemma A.2 (unequal sides) | proof | Section A.2 | ANS-550; ANS-582 for Proposition A.1 and Lemma A.2(i) as written here |
| Proposition A.3 | proof | Section A.2 | ANS-557 |
| Section A.3: (A.7) to (A.10) fail for the orders in the table; what is said there about (II) for these orders; the example against P(y_z) | certified computation, exact rates and enclosures rounded outwards | `unequal_examples.py` | ANS-550 and ANS-557, with their own programs, except (II) for j < N in the second example, and the margins for a = 700, 600, 400, which they computed without certified rounding; ANS-582 for the program and a rerun |
| Section A.4: (II) for small unequal sides, core-by-core orders | computation with outward rounding, exhaustive in the stated range | `unequal_margin.cpp`; `unequal_orders.py` for a part | ANS-582 ran the same programs again; no independent program |
| Unequal sides in general, also for core-by-core orders | open | Section A.5 | – |

Nothing in this report is formalized in Lean.

## Contents and running

`paper.md` is the paper; `programs/` has the programs and `programs/output/` their outputs. Python 3, no packages, one thread.
Times and peak memory were measured on one laptop.

| Command, in `programs/` | Output | Purpose | Time | Memory |
|---|---|---|---|---|
| `python3 finite.py` | `finite.out` | part of the proof; must end with `ALL True`, exit status 0 | 10 s | 20 MB |
| `python3 finite.py 1` | `finite_control.out` | control; must end with `ALL False`, exit status 1 | 10 s | 21 MB |
| `python3 steps.py 1 1500` | `steps.out` | attempt to break the steps, not used in the proof | 5 s | 10 MB |
| `python3 steps.py 2 300 lam`, then `g`, then `neq` in place of `lam` | `steps_controls.out` | controls; must report failures | 4 s in total | 10 MB |
| `python3 overlap.py` | `overlap.out` | the examples of Section 6 and a control | 2 s | 37 MB |
| `sh run_unequal.sh` | the six files `unequal_*.out` | all programs of Appendix A with their controls, not used for Theorem 1.1; needs a C++17 compiler called `c++`, and writes to `output/` and `build/`; must end with `done`, exit status 0 | 66 s | 137 MB |

`unequal_order.txt` is the order of the first example of Section A.3: a and b, then for each core its side (0 for A, 1 for B) and its number of leaves.

`SHA256SUMS` has the checksums of all other files: `shasum -a 256 -c SHA256SUMS`.

## License

Apache License 2.0, see [`LICENSE`](../../LICENSE).
