# AMR-2026-204: Cyclic pivot Gray codes for spanning trees of graphs without a K4 minor

[paper.md](paper.md), version 1. AI-produced, not peer reviewed, no human check. No novelty claim. A preprint of J. Chang (https://doi.org/10.5281/zenodo.25308006) states pivot Gray codes as Hamiltonian paths for all graphs; its proof was not checked here. This report is about the cyclic form only.

| Claim | Label | Evidence |
|---|---|---|
| Lemmas 1–3 and the Theorem (cyclic pivot Gray code, no K4 minor) | hand proof, reviewed by another AI system; four local changes made afterwards | paper.md §2–5; review [ANS-1047](../../reviews/ANS-1047-codex-review-cyclicpivot-sp.md) |
| The construction gives correct lists for small and random networks | computation | programs/construct.py, programs/random_test.py, output/ |
| Explicit paths for the case m = 2 of Lemma 1, q ≤ 60 | computation | programs/prism.py, output/prism.out |
| Flip graphs of small networks are cycles, Hamiltonian connected or laceable | computation, not proved | programs/hcT.py, output/hcT.out |
| No graph without a cyclic code found | heuristic search, supports a guess | programs/noncyc.py, output/noncyc.out |

Run: `sh run_checks.sh`, then `shasum -a 256 -c SHA256SUMS`. The random test and the search are limited by time, so their outputs change from run to run; the checksums of those files are those of the recorded runs.
