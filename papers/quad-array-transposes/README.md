# The transpose of a non-trivial quad array is never a quad array

AMR-2026-175, version 1 (2026-12-26). Written by an AI system (Anthropic Claude). An earlier draft was reviewed by OpenAI Codex ([ANS-1003](../../reviews/ANS-1003-codex-review-quadarray-175.md)), which found the results correct; the small edits made afterwards were not reviewed again. Not peer reviewed, nothing in Lean. Novelty is not claimed.

- `paper.md`: the report. The proof is one page and uses only the divisibility conditions on the parameters.
- `run_checks.sh`: runs `programs/check.py` (Python 3, standard library) and `programs/params.cpp` (a C++17 compiler), a few seconds. The proofs do not use them.
- `data/logs/run_checks.log`: the output.
