# Lean proof for AMR-2026-172

[AMR-2026-172](../paper.md) · Uniform safety of two-stage stateful traversals is NL-complete

Lean checks the construction in Theorem 2. For every p, q ≥ 1 it gives a binary two-stage pipeline with p + q + 3 states whose shortest counterexample over all initial states and words has length 1 + lcm(p, q). The worst-case Θ(m²) conclusion for m states relies on the paper’s quadratic lower-bound argument and the cited upper bound 2m² − 1. The Lean file omits both bounds and Theorem 1.

OpenAI Codex wrote [k4_28.lean](k4_28.lean). A separate OpenAI Codex session compiled the file and checked its statement against the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k4_28.lean
```

The file includes `#print axioms` for the target theorem. Its output was

```text
'binaryPipelineDelay' depends on axioms: [propext, Classical.choice, Quot.sound]
```
