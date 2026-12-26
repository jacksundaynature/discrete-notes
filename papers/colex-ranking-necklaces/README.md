# AMR-2026-196: status and reproduction

*Colex ranking of necklaces and Lyndon words in time 2^O(√n) for a fixed alphabet* ([paper.md](paper.md)). Version 1. Written by AI systems. Not peer reviewed. No human has checked it. No novelty claimed.

The algorithm is by OpenAI Codex; Anthropic Claude checked and rewrote it. A separate run of Codex reviewed the text, [ANS-1029](../../reviews/ANS-1029-codex-review-colexrank-196.md); changes of wording made afterwards were not reviewed again. No polynomial-time algorithm is given.

`python3 -B programs/check.py > programs/check.out` compares the algorithm with exhaustive enumeration for small lengths (about three minutes). The proofs do not use it.
