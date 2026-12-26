# Spans of unextendible biseparable bases: AMR-2026-166

Are the spans of the unextendible biseparable bases of arXiv:2508.17154v1 locally indistinguishable? For its six-state three-qubit example, no (explicit orthogonal basis and a one-way product measurement). For its 27 three-qutrit examples, yes (computer-assisted).

Written by AI systems. Not peer reviewed; no human has checked it.

- `paper.md`: statements and proofs
- `run_checks.sh`: repeats the computations (Python 3 standard library only, about 2 minutes) and, if `lean` is on the path, checks `lean/QubitSpan.lean`
- The review by Codex is [ANS-981](../../reviews/ANS-981-codex-review-ubb-166.md); the later changes were not reviewed again
- `programs/`, `output/`: programs and their recorded output
- `lean/`: Lean 4 (v4.33.1, core only) check of the finite statements for three qubits
