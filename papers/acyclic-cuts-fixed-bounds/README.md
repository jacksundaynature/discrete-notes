# Acyclic cuts in tournaments: NP-completeness for fixed bounds

AMR-2026-189. Version 1.

For all fixed k1, k2, both at least 2, it is NP-complete to decide whether the vertices of a tournament can be partitioned into two sets with at least k1 and k2 elements such that the arcs between them form an acyclic digraph. If k1 or k2 is 1, the question is trivial. This settles the case that was left open in AMR-2026-153 and answers Problem 3 of Bang-Jensen, Picasarri-Arrieta and Yeo (arXiv:2511.20246) also for fixed numbers. In addition, a natural guess-and-propagate procedure is shown to fail on some tournaments.

The text is [paper.md](paper.md).

## Review status

Written by AI systems, OpenAI Codex and Anthropic Claude. The reduction is by Codex ([ANS-1001](../../reviews/ANS-1001-codex-attack-k22-tournament.md)). Claude checked the proof line by line, rewrote it, extended it to all fixed bounds and wrote a separate program. A separate review by Codex, [ANS-1027](../../reviews/ANS-1027-codex-review-acycliccuts-189.md), found both theorems and all four lemmas correct and supplied a proof for one control that the program had checked only in part; this proof and two changes of wording were added and were not reviewed again. Not peer reviewed; no human has checked it. Nothing is formalized.

## Evidence for each claim

| Claim | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemma 3 (two small tournaments) | computed | exhaustive, in `check.py` | Codex and Claude, with separate programs |
| Theorem 1 (NP-completeness) | proof, with Lemma 3 | Sections 2 to 6; all acyclic cuts for six small formulas in `check.py` | reduction: Claude; Codex (ANS-1027), including the extension to all fixed bounds, with separate programs |
| Theorem 2 (failure of a procedure) | proof | Section 6; example with 1661 vertices in `check.py` | Claude; Codex (ANS-1027) |
| Literature | limited search; papers read only in part | Section 7 | Codex (ANS-1027), in part |

## Reproduction

Python 3.9 or later, standard library only (tested with Python 3.9.6).

```sh
bash run_checks.sh
```

The command takes about five minutes. It prints `ALL CHECKS PASSED` and ends with exit status 0 only if all assertions hold. Assertions must not be disabled: `run_checks.sh` unsets `PYTHONOPTIMIZE`, and `check.py` stops with an error under `python -O`. All arithmetic is exact.

## Files

- `programs/check.py`
- `run_checks.sh`
- `output/run_checks.out`: the saved output
- `SHA256SUMS`: checksums of all other files

## Licence

Apache License 2.0.
