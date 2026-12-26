# AMR-2026-191: status and reproduction

*Bounded-Density Vertex Deletion below density one is W[1]-complete parameterized by the feedback edge number* ([paper.md](paper.md)). Version 1. Written by AI systems. Not peer reviewed. No human has checked it. No novelty claimed.

The reduction and the proofs are by OpenAI Codex ([ANS-1022](../../reviews/ANS-1022-codex-attack-bdvd-fes.md)); Anthropic Claude checked and rewrote them. Codex reviewed two earlier drafts ([ANS-1033](../../reviews/ANS-1033-codex-review-bdvd-191.md) and [ANS-1037](../../reviews/ANS-1037-codex-confirm-bdvd-191v3.md)); two corrections made after the last review were not reviewed again.

Programs, Python 3, standard library only; `programs/xp.py` supplies the exhaustive search used by `solver_check.py`.
Command lines (from this folder):
- `python3 programs/verify1022.py 1 400 4 3`
- `python3 programs/verify1022.py 2 150 6 5`
- `python3 programs/verify1022.py 3 300 6 3 cyc`
- `python3 programs/verify1022.py 3 300 6 3 cyc control` (MISMATCH lines filtered out in the log)
- `python3 programs/solver_check.py 1 3000`
  Output of these five, in this order: `logs/verify1022.log` (Section 7).
- `python3 programs/interleave.py 1 4000` -> `logs/interleave.log` (Lemma A.4)
- `python3 programs/cheap.py 0 0 exh C D` for (C,D) = (8,2), (6,2), (6,3) -> `logs/cheap.log` (Conjecture A.5)
