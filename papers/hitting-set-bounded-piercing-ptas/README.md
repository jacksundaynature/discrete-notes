# AMR-2026-167: A PTAS for discrete Hitting Set with bounded piercing degree

`paper.md` is the report, version 1. Written by AI systems. Not peer reviewed. No human has checked it. No novelty claimed.

The source of the argument is an answer of OpenAI Codex, [ANS-926](../../reviews/ANS-926-codex-hunt-approx.md). OpenAI Codex reviewed a first draft, [ANS-988](../../reviews/ANS-988-codex-review-hittingset-167.md), and a second one, [ANS-1004](../../reviews/ANS-1004-codex-confirm-hittingset-167.md); the last changes were not reviewed again.

`programs/parity_points.py` is the check of Section 7 (Python 3, standard library only); `logs/parity_points.log` its output.
Command lines: `for m in full nopierce noend; do python3 programs/parity_points.py $m 20000 1; done`
