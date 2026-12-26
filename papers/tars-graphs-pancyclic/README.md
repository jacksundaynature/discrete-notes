# AMR-2026-171: TARS-graphs of proper circular-arc graphs are pancyclic

[paper.md](paper.md), version 2; version 1, on proper interval graphs, was not published. Written by AI systems. Not peer reviewed. No human has checked it. No novelty claimed. Two reviews by OpenAI Codex: [ANS-1018](../../reviews/ANS-1018-codex-review-tars-171.md) on version 1 and [ANS-1028](../../reviews/ANS-1028-codex-confirm-tars-171v2.md) on a draft of version 2; the hand proofs of the base cases and small edits were put in afterwards and not reviewed again.

| Claim | Label | Evidence |
|---|---|---|
| Lemma 1, Theorem 1 (hamiltonian cycle) | hand proof, reviewed by another AI system | paper.md §2–3; ANS-1018, ANS-1028 |
| Lemmas 2, 3, Theorem 2, Corollary (pancyclic) | hand proof; base case arguments are the reviewers' | paper.md §2–4; ANS-1018, ANS-1028; programs as checks |
| Cycles match the definition of the TARS-graph | computation | programs/graphs.py, output/graphs.out |
| Every connected graph with 3 ≤ n ≤ 9 has a hamiltonian TARS-graph | computation | programs/gen.cpp, programs/ham.cpp, output/ham.out |

Run: `sh run_checks.sh`, then `shasum -a 256 -c SHA256SUMS`.
