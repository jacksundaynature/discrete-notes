# AMR-2026-069: status and reproduction

*The largest average time of synchronous push&pull rumour spreading: trees, and a linear bound for all graphs* ([paper.md](paper.md)). Version 3. A sequel of [AMR-2026-066](../push-pull-guaranteed-time/paper.md) and the synchronous counterpart of [AMR-2026-049](../push-pull-slowest-graph/paper.md). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

In every round each vertex of a connected graph with n vertices calls a random neighbour, all at the same time, and a rumour known to one of the two is then known to both. How many rounds are needed on average until everybody knows the rumour, for the slowest graph? For n ≥ 3 the path needs (4/3)n − 2 rounds, and AMR-2026-066 conjectures that no graph is slower. This report proves it for trees, and for all connected graphs with maximum degree at most six, checks it exactly for all connected graphs with at most 8 vertices, and proves the weaker bound (3 − √2) n, about 1.586 n, for all graphs. An earlier paper by other authors has the bound 4.6 n.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1: trees, at most (4/3)n − 2, equality only for a path started at an end | proof | Section 2 | [ANS-642](../../reviews/ANS-642-codex-sync-tree.md), for the note in Japanese; the English statement and Lemma 1 in its present form: [ANS-653](../../reviews/ANS-653-codex-sync-confirm.md) |
| Theorem 2: all connected graphs, coefficient 1.6508… | proof | Sections 3 and 4 | ANS-642, for the note; the English statement and formula (3.1): ANS-653 |
| Theorem 3: pull only, at most 2(n − 1) − d(s) | proof | Sections 3 and 4 | ANS-642, for the note; the English statement and formula (3.1): ANS-653 |
| Theorem 4 (new in version 2): all connected graphs, at most (3 − √2) n − (3 + d(s))/2 | proof | Section 4.1 | [ANS-658](../../reviews/ANS-658-codex-sync-coef.md), for a note in Japanese; the English text: [ANS-664](../../reviews/ANS-664-codex-sync-069v2-confirm.md) |
| Theorem 5 (new in version 2): maximum degree at most six, at most (4/3)n − 2, equality only for a path started at an end | proof | Section 4.2 | [ANS-661](../../reviews/ANS-661-codex-sync-deg6.md), for a note in Japanese; the English text: ANS-664 |
| Other graphs with equality in Theorem 3 | proof, short | last paragraph of Section 4; `pull_equality.py` for n ≤ 8 | ANS-653; the value for the complete graph with three vertices is from ANS-642 |
| The conjecture for all connected graphs with 3 ≤ n ≤ 8 | computation in rational arithmetic | Section 5, `exact.py` | ANS-642: the program was found correct and run again for n ≤ 7; a separate program agrees for n ≤ 6 and for eight graphs with n = 8 |
| The conjecture for graphs with n ≥ 9 that have a cycle and a vertex of degree at least seven | open | for n = 9 only floating point, in AMR-2026-066 | |
| Section 6: for maximum degree eight inequality (4.2), on which the proof of Theorem 5 rests, can fail (new in version 3) | example, computed in rational arithmetic | end of Section 6, `degree8_chain.py` | [ANS-667](../../reviews/ANS-667-codex-sync-deg8.md) |
| Section 6: for this example the mean is still smaller than (4/3)n − 2 (new in version 3) | proof with a computation in rational arithmetic | end of Section 6, `degree8_mean.py` | [ANS-672](../../reviews/ANS-672-codex-sync-069v3-confirm.md) |

ANS-642 is about a working note in Japanese. The changes made after it are listed in Section 7 of the paper. ANS-653 is about these changes and the English statements of the theorems. ANS-658 and ANS-661 are about two more notes in Japanese, with the proofs of Theorems 4 and 5. ANS-664 is about the English statements and proofs of these two theorems. After ANS-658 and ANS-661 two programs, `states.py` and `degree6_courses.py`, were corrected (Section 7 of the paper); ANS-667 confirms the correction. The other parts of the English text were not reviewed separately.

## Reproduce

Run from the folder `programs`. Requirements: Python 3.9 or later, standard library only.

```
sh run_all.sh            # writes to output/
sh run_all.sh OUT        # writes to another folder and compares the outputs with output/
sh run_long.sh OUT       # the computations for n = 8 for Theorems 1 to 4, between three and four minutes
sh run_degree6.sh OUT    # the long tests of Theorem 5, about 20 minutes
```

`run_all.sh` takes about two and a half minutes and about 14 MB on a laptop, one program after the other. It ends with exit status 0 only if all checks succeed, all controls fail as they should and, with `OUT`, all outputs are the same as the saved ones.

| Program | Purpose |
|---|---|
| `exact.py` | the exact largest average time over all starts, for all graphs in a file; with a fourth argument it is a control |
| `local.py`, `treesum.py` | Lemma 2 and the sum in the proof of Theorem 1, exact, with controls |
| `region.py` | the estimate for two children in Lemma 1, exact, with a control |
| `drift.py` | Lemma 3 and Theorems 2 and 3 for all connected graphs with at most 7 vertices, with controls |
| `charge.py` | the losses in the proof of Theorem 2 for larger degrees, floating point, with controls |
| `states.py` | Lemma 4 for random configurations, exact, with a control |
| `losses.py` | Lemma 4 and the sum of the losses for Theorem 4, for all connected graphs with at most 8 vertices, with controls |
| `charge_half.py` | the groups in the proof of Theorem 4 in random graphs, floating point, with controls |
| `degree6_bounds.py`, `degree6_local.py` | the inequalities in the proof of Theorem 5, exact, with controls |
| `degree6_courses.py` | inequality (4.2) for all connected graphs with at most 8 vertices, exact, with a control |
| `degree6_charge.py` | the types and Lemma 9 in whole graphs, floating point; the examples at the end of Section 4.2 |
| `pull_equality.py` | two graphs with equality in Theorem 3, exact, with a control |
| `degree8_chain.py` | the chain of complete graphs in Section 6, exact |
| `degree8_mean.py` | the upper bound for the mean on this chain, exact, with a control and a comparison with the definition |
| `trees.py` | the list of all trees with at most 11 vertices for `treesum.py` |

`data/connected_3_8.g6` has the connected graphs with 3 to 8 vertices, one per isomorphism class, in the graph6 format; it is the file of AMR-2026-049.

`SHA256SUMS` has the checksums of all other files: `shasum -a 256 -c SHA256SUMS`.

## License

Apache License 2.0, see [`LICENSE`](../../LICENSE).
