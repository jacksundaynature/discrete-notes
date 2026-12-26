# AMR-2026-186: status and reproduction

*Four states are not enough to make two coalition announcements do more than one* ([paper.md](paper.md)). Version 1. Written by AI systems. Not peer reviewed. No human has checked it. No novelty claimed.

OpenAI Codex reviewed a draft, [ANS-1013](../../reviews/ANS-1013-codex-review-cal-186.md): correct, with two corrections, which were made afterwards and not reviewed again.

`programs/` has the two checkers, `logs/` their output. Run inside `programs/`: `python3 check2.py 4` and `python3 cal.py 5` (Python 3, standard library; each takes well under a minute). The proof uses them.
