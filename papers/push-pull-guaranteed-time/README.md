# AMR-2026-066: status and reproduction

*The guaranteed time of push&pull rumour spreading: best constants* ([paper.md](paper.md)). Version 4. A sequel of [AMR-2026-049](../push-pull-slowest-graph/paper.md) and [AMR-2026-065](../push-pull-fastest-graph/paper.md); continued in [AMR-2026-069](../push-pull-synchronous-average/paper.md). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

Every vertex of a connected graph with n vertices calls random neighbours, and a rumour known to one of the two is then known to both. The guaranteed time is the time after which everybody knows the rumour with probability at least 1 − 1/n. An earlier paper by other authors gave bounds for it and asked for the best constants. This report determines them: at most log n + 1 times the average time, at most about ¼ n log n, and, for the asynchronous protocol, at least log n − 1. The slowest graph for the guaranteed time is, up to a factor that tends to 1, the double star; for the average time the slowest one is conjectured to be the path. For the synchronous protocol AMR-2026-069 proves this for trees and for maximum degree at most six.

**Lean proof (version 4, 2026-12-30).** Lean checks both bounds of Theorem 1.1. For synchronous and asynchronous push&pull on a connected graph with n ≥ 2 vertices, a deadline at most (log n + 1) times the worst starting mean gives failure probability at most 1/n for every start. The file uses a recurrence for tail probabilities in discrete rounds and backward equations for continuous time. The other spread-time bounds are outside its scope. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1.1: factor log n + 1 | proof | Section 3 | proof supplied by [ANS-632](../../reviews/ANS-632-codex-gst.md); the text reviewed in [ANS-639](../../reviews/ANS-639-codex-066-gst-confirm.md). See also the [Lean proof](lean/README.md) for the scope given above. |
| Theorem 1.2: upper bound with constant 1/4 | proof | Sections 2 and 4 | ANS-632, ANS-639 |
| Theorem 1.3: lower bound and a fast graph | proof, uses Lemma 4.1 of AMR-2026-065 | Section 5 | ANS-632, ANS-639 |
| Remark 3.1: a sharper form of Theorem 1.1 | depends on two papers of which only the abstracts were read | Section 3 | ANS-639, only under the assumption that the two papers apply; its correction was made |
| Conjecture 1.4: the largest synchronous average time | conjecture | Section 6: computation in double precision without interval arithmetic, for n ≤ 9 and for trees with n ≤ 14. In AMR-2026-069: a proof for trees and for maximum degree at most six, and exact arithmetic for n ≤ 8 | the maximum for n ≤ 7: ANS-632; for n ≤ 5 in exact arithmetic: ANS-639 |
| Tests of the steps | exact, floating point and simulation, see Section 7 | `small.py`, `orders.py`, `ifra.py`, `doublestar.py`, `simulate.py` | ANS-632, except `ifra.py`; `simulate.py` was only read there |

ANS-632 is about a working note in Japanese. ANS-639 is about the changes made after it and about the English text of the proofs. The other parts of the English text were not reviewed separately. Version 2 adds the references to AMR-2026-069 and changes the sentences that depend on it; version 4 updates the results that are quoted from there. The list is under "Changes" in the paper. The changes of version 4 in Sections 1, 6 and 8 of the paper and in this file were checked in [ANS-664](../../reviews/ANS-664-codex-sync-069v2-confirm.md).

## Reproduce

Run from the folder `programs`. Requirements: Python 3.9 or later (standard library only) and a C++17 compiler.

```
sh run_all.sh            # writes to output/
sh run_all.sh OUT        # writes to another folder and compares the outputs with output/
sh run_long.sh OUT       # n = 9 and trees with up to 14 vertices, about 30 minutes
```

`run_all.sh` takes about one minute and 110 MB on a laptop, one program after the other. It ends with exit status 0 only if all checks succeed, all controls fail as they should and, with `OUT`, all outputs are the same as the saved ones.

| Program | Purpose |
|---|---|
| `small.py` | tests of the lemmas and theorems on all connected graphs with at most 7 vertices, with controls |
| `orders.py` | test of Lemma 2.2 on graphs with larger degrees, with controls |
| `ifra.py` | test of Remark 3.1, with controls |
| `doublestar.py` | the guaranteed time of the double star, started at a centre |
| `sync.cpp` | the largest synchronous average time, Section 6; with a third argument it is a control |
| `extend.py`, `trees.py` | the lists of graphs for `run_long.sh` |
| `simulate.py` | not run by the scripts, about 80 seconds; the simulation of Section 7, floating point; last digits can differ on another machine |

`data/connected_3_8.g6` has the connected graphs with 3 to 8 vertices, one per isomorphism class, in the graph6 format; it is the file of AMR-2026-049.

`SHA256SUMS` has the checksums of all other files: `shasum -a 256 -c SHA256SUMS`.

## License

Apache License 2.0, see [`LICENSE`](../../LICENSE).
