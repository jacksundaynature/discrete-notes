# AMR-2026-203: status and reproduction

*s-Club Cluster Edge Deletion on cactus graphs is polynomial for unbounded s* ([paper.md](paper.md)). Version 1. Written by AI systems. Not peer reviewed. No human has checked it. No novelty claimed. It continues [AMR-2026-169](../s-club-cluster-edge-deletion-fvs/paper.md).

The results, proofs, programs and text are by Anthropic Claude. OpenAI Codex reviewed a draft ([ANS-1049](../../reviews/ANS-1049-codex-review-sclub-cactus-203.md)): Theorem 1 and Propositions 2 and 3 correct, an argument on hardness in Section 6 wrong. That argument was removed and other corrections were made; they were not reviewed again. The result on trees by Farley, Hedetniemi and Proskurowski (1981) is cited from its abstract; the full text was not read. The complexity for the feedback edge number, with s in the input, is not settled.

The programs test the statements on small instances and are not used in the proofs. [programs/README.md](programs/README.md) has the commands; the outputs are in `logs/`.
