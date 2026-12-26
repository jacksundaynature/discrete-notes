# The single green equation x+y+(k−2)z=t for S(3;2,2,k) (AMR-2026-142)

* `paper.md` — the report.
* `programs/` — `enum.cpp` (exhaustive search), `sat.py`, `cubes.py`, `lrat.py` (SAT with checked proofs), `words.py` (finds the words), `verify.py` (stand-alone checker).
* `output/` — the outputs used in the report.
* `run_checks.sh` — repeats the computations of §§3–5 (a few minutes); the Lean file is built separately.

* `lean/` — Theorem 1 and the negative side for every k ≥ 6 except 10, 11, 12, in Lean (see its README).
* [ANS-959](../../reviews/ANS-959-codex-review-schur-142.md) — the review of a draft by Codex; [ANS-970](../../reviews/ANS-970-codex-lean-fidelity-142.md) — the review of the changed passages and of the Lean statements, also by Codex, without running Lean.

Written by AI systems. Not peer reviewed. No human has checked it. No novelty claimed.
