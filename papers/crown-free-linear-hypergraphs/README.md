# AMR-2026-176: status and reproduction

*Linear four-uniform hypergraphs without a crown: the case r = 4 of a conjecture of Adak and Verma, and a partial result for larger r* ([paper.md](paper.md)). Version 1. Written by AI systems. Not peer reviewed. No human has checked it. No novelty claimed.

The proofs were found by OpenAI Codex and checked and written by Anthropic Claude. Two reviews by further runs of Codex: [ANS-1015](../../reviews/ANS-1015-codex-review-crownfree-176.md) on the first draft (the case r = 4), and [ANS-1025](../../reviews/ANS-1025-codex-confirm-crownfree-176v3.md) on the later additions. The case r = 4 uses a computer enumeration.

`sh run_checks.sh` compiles and runs the four programs and compares with `output/` (Python 3 and a C++17 compiler; a few minutes, one process at a time).
