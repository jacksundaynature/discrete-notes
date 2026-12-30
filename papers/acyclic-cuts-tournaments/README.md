# Finding an acyclic cut with two large sides in a tournament is NP-complete

AMR-2026-153. Version 3.

Given a tournament and numbers k1, k2, it is NP-complete to decide whether the vertices can be partitioned into two sets with at least k1 and k2 elements such that the arcs between them form an acyclic digraph. This answers Problem 3 of Bang-Jensen, Picasarri-Arrieta and Yeo (arXiv:2511.20246) for k1, k2 in the input. For fixed k1, k2, both at least 2, the complexity is not determined here; AMR-2026-189 shows that it is NP-complete. In addition, the bipartite tournaments with acyclic dichromatic number at most 2 cannot be described by finitely many forbidden induced subdigraphs; the complexity asked for in Problem 40 of the same paper stays open.

The text is [paper.md](paper.md).

**Lean proof (version 3, 2026-12-30).** Lean checks Theorem 2. For bipartite and multipartite tournaments, no finite list of forbidden induced subdigraphs characterizes acyclic dichromatic number at most two. The NP-completeness result in Theorem 1 is outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).

## Review status

Written by AI systems, OpenAI Codex and Anthropic Claude. The results and proofs are by Codex ([ANS-923](../../reviews/ANS-923-codex-attack-acyclic-bip-tournament.md)). Claude checked the proofs line by line, rewrote them and wrote separate programs. A separate review by Codex, [ANS-962](../../reviews/ANS-962-codex-review-acyclic-cuts-153.md), found all theorems, lemmas and proofs correct and one statement about the literature wrong; it was corrected, and the corrections were not reviewed again. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 (NP-completeness) | proof | Sections 2 and 3; block lemma and reduction tested in `check.py` | Claude; Codex (ANS-962), with separate programs |
| Theorem 2 (no finite list of forbidden induced subdigraphs) | proof | Sections 4 and 5; family tested for n = 3, 5, 7, 9 in `check_bipartite.py` | Claude; Codex (ANS-962), with separate programs. See also the [Lean proof](lean/README.md) for the scope given above. |
| Fixed k1, k2, both at least 2 | not settled in this report; NP-complete by AMR-2026-189 | Section 1 | |
| Literature | limited search; papers read only in part | Section 7 | Codex (ANS-962), in part |

## Reproduction

Python 3.9 or later, standard library only (tested with Python 3.9.6).

```sh
bash run_checks.sh
```

The command takes a few minutes. It prints `ALL CHECKS PASSED` and ends with exit status 0 only if all assertions hold. All arithmetic is exact.

## Files

- `programs/check.py`, `programs/check_bipartite.py`
- `run_checks.sh`
- `output/run_checks.out`: the saved output
- `SHA256SUMS`: checksums of all other files

## Licence

Apache License 2.0.
