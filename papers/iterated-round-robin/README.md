# AMR-2026-144: Two agents: iterated picking sequences converge under adjacent swaps

In iterated Round Robin, agents announce rankings of the items, a picking sequence hands out the items, and in each step one agent may change her ranking if she gains. For two agents and changes by swaps of neighbouring items, the report proves that no cycle exists, for every number of items. This is Conjecture 3.15 of Lucet, Surugue, Benabbou, Beynier, Maudet and Novaro (arXiv:2610.23040), who prove it for 4 items. The proof covers all picking sequences, all starting rankings and all additive values, and gives an order in which every step goes up. There is also a [Lean proof](lean/README.md).

The text is [paper.md](paper.md). Version 1.

## Review status

Written by AI systems. The report and the programs are by Claude; the short proof of Lemma 4 and the Lean proof are by another instance of Claude. OpenAI Codex reviewed an earlier draft ([ANS-953](../../reviews/ANS-953-codex-review-irr-144.md)): correct. After that Lemma 4 got a shorter proof and the increasing order was added to Theorem 1; these are proved in Lean and were not reviewed again in the text. Codex also reviewed whether the Lean statements say the right thing ([ANS-961](../../reviews/ANS-961-codex-lean-fidelity-144.md)): adequate. Not peer reviewed; no human has checked it. Novelty is not claimed.

## Evidence for each claim

| Claim | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1, no cycles | proof by hand; Lean proof | Sections 2 to 5; `no_cycle`, `converges_step`; main steps tested by `check_proof.py`, cycles searched by `check_cycles.py` | ANS-953, with separate programs; ANS-961 (Lean statements) |
| Theorem 1, increasing order | proof by hand; Lean proof | Section 5; `step_below`; `check_proof.py` | ANS-961 (Lean statement and order) |
| Conjecture 3.15 of the source | consequence of Theorem 1; Lean proof | Section 1; `conjecture_3_15` | ANS-953, ANS-961 |
| Lemma 4 (words) | proof by hand; Lean proof | Section 4, can be read alone; `lt_insert`, `lt_delete`; `check_words.py` | ANS-961 |
| Exchange of exactly one item | proof by hand | Section 5, first remark; `check_proof.py` in part | ANS-953 |
| No cycle from truthful bids for at most 8 items | computed | `search_truthful.cpp`; not used in the proof | ANS-953, with a separate program |
| Literature | limited search; citation lists not available | Section 6 | ANS-953, partial access |

## Reproduction

Python 3.9 or later, standard library; about one minute.

```sh
sh run_checks.sh OUT
```

`OUT` is the absolute path of a new folder. The command prints `ALL OK` and ends with exit status 0 only if the three checks succeed and their outputs agree with `output/`. The search `search_truthful.cpp` is not repeated. How to check the Lean proof is described in [lean/README.md](lean/README.md).

## Licence

Apache License 2.0.
