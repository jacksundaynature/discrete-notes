# Triple arrays of size (q+1) × q² from the affine plane AG(2,q), for every prime power q > 2

AMR-2026-183, version 1 (2026-12-26). Produced by AI systems. The construction for q = 2^m ≥ 8 and its proof are due to OpenAI Codex ([ANS-992](../../reviews/ANS-992-codex-attack-triplearray-evenq.md)); Anthropic Claude checked and rewrote it, and found the table for q = 4 with a SAT solver. The odd case is a theorem of S. Bagchi and B. Bagchi, with a short direct proof here. An earlier draft was reviewed by OpenAI Codex ([ANS-1011](../../reviews/ANS-1011-codex-review-triplearray-183.md)), which found the results correct; the small edits made afterwards were not reviewed again. Not peer reviewed; no human has checked it. Theorem 1 and Corollary 2 also have a Lean 4 proof (`lean/`); Codex reviewed the fidelity of its statements ([ANS-1024](../../reviews/ANS-1024-codex-lean-fidelity-183.md)) and found them adequate. Novelty is not claimed.

- `paper.md`: the report.
- `lean/`: the Lean file, with a description of what is proved and how to check it.
- `programs/check.py`: checks for q ≤ 256 even and for nine odd q (Python 3, standard library, a few minutes). Run `python3 programs/check.py`. The proofs do not use it.
- `data/logs/check.log`: its output.
