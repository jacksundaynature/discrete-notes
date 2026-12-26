# Non-transitive st-orientations of graphs of small diameter

AMR-2026-201. Version 1.

Deciding whether a graph with given vertices s and t has an st-orientation without transitive arcs is NP-complete for graphs of diameter exactly d, for every d ≥ 3. This answers the question of Binucci, Liotta, Montecchiani, Ortali and Piselli (J. Graph Algorithms Appl. 29, 2025; arXiv:2306.03196) about diameters 3 to 5; they had shown NP-hardness for diameter at most 6 and noted that diameter at most 2 is easy. The reductions start from the recognition of cover graphs of posets. On the way, recognising cover graphs is shown to be NP-complete for graphs of diameter 3.

The text is [paper.md](paper.md).

## Review status

Written by an AI system, Anthropic Claude. Reviewed by OpenAI Codex in [ANS-1042](../../reviews/ANS-1042-codex-review-ntst-diameter-201.md): no theorem or corollary needs to be withdrawn; two statements were wrong as written (the empty graph had to be excluded in Lemmas 5 and 6, and one sentence of the proof of Lemma 7 was false), and the program of the independent check was missing. These were corrected; the corrections were not reviewed again. Not peer reviewed; no human has checked it. Nothing is formalized.

## Evidence for each claim

| Claim | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 and Corollary 2 (diameter exactly d ≥ 4, and at most d) | proof, using the NP-hardness of cover graph recognition (literature) | Section 2; all graphs G0 with at most 4 vertices in `check.py` (Corollary 2 only for d = 5) | Codex (ANS-1042), with separate programs |
| Theorem 4 (cover graphs of diameter 3) | proof, using the same literature | Section 4; all acyclic non-transitive orientations of graphs with at most 5 vertices in `check.py` | Codex (ANS-1042), with separate programs |
| Theorem 3 (diameter exactly 3, and at most 3) | proof, from Theorem 4 | Section 3; all graphs G0 with at most 4 vertices, and the composed orientation for all orientations of graphs with at most 4 vertices, in `check.py` | Codex (ANS-1042), with separate programs |
| Diameter at most 2 is easy | literature, not checked | [BLMOP], Section 5 | not checked |
| Literature | limited search; papers read only in part | Section 6 | Codex (ANS-1042), limited search |

Limits of the checks (Section 5): the composed reduction for diameter 3 was checked only in the forward direction; in all checked graphs the graphs that are not cover graphs contain a triangle, so the hard inputs (triangle-free graphs that are not cover graphs) were not exercised. A separate AI agent checked Lemma 5 for all connected graphs with at most 9 vertices, and the equivalence and the diameter in Lemma 7 for all connected graphs with 2 to 7 vertices, with its own program written without seeing ours; the program and the run records are in `independent-check/`. The reviewer tested the Grötzsch graph, a triangle-free graph with 11 vertices that is not a cover graph (Section 5).

## Reproduction

Python 3.9 or later, standard library only (tested with Python 3.9.6).

```sh
bash run_checks.sh
```

It prints `ALL CHECKS PASSED` and ends with exit status 0 only if all assertions hold. Assertions must not be disabled: `run_checks.sh` unsets `PYTHONOPTIMIZE`, and `check.py` stops with an error under `python -O`. All arithmetic is exact.

## Files

- `programs/check.py`
- `run_checks.sh`
- `output/run_checks.out`: the saved output
- `independent-check/`: the program `chk201.cpp` of the separate AI agent, its `README.txt` and its run records, all unchanged (see `independent-check/README.md`)
- `SHA256SUMS`: checksums of all other files

## Licence

Apache License 2.0.
