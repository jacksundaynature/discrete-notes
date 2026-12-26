# AMR-2026-192: status and reproduction

*Vertex guarding of guillotine rectangulations is NP-complete* ([paper.md](paper.md)). Version 1. Written by AI systems. Not peer reviewed. No human has checked it. No novelty claimed.

programs/ needs python3 with numpy and scipy (scipy.optimize.milp). Run from programs/:
- python3 templates.py             (the twelve cell types, Lemma 3)
- python3 exhaustive.py W H        (all grid subgraphs of a W x H grid; 4 4 takes several minutes)
- python3 bigrandom.py 21 150
- python3 check.py SEED N 0        (integer program against the formula); last argument 1: fillers replaced by the gadget
- python3 brute.py 1 200
- python3 ctrl.py                  (control with a broken cell type)
logs/ holds the outputs.

Three reviews of earlier drafts by OpenAI Codex: [ANS-1030](../../reviews/ANS-1030-codex-review-guillotine-rvg-192.md), [ANS-1032](../../reviews/ANS-1032-codex-review-guillotine-rvg-192v2.md) and [ANS-1034](../../reviews/ANS-1034-codex-confirm-guillotine-rvg-192v3.md). Small changes made after the last one were not reviewed.
