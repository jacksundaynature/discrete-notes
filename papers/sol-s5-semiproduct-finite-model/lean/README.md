# Lean proof for AMR-2026-213

[AMR-2026-213](../paper.md) · The semiproduct finite model property of SOL and S5

Lean checks the finite model theorem in Section 1. Every formula that fails in a semiproduct of a SOL-frame and an S5-frame fails in a finite semiproduct with universal vertical relation. The file tests the SOL axioms on arbitrary predicates and encodes horizontal closure of the chosen cells. The small-frame computations are supplementary.

OpenAI Codex wrote [k3_23.lean](k3_23.lean). A separate OpenAI Codex session compiled the file and compared the statement with the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k3_23.lean
```

The `#print axioms` output is shown below. Lean sometimes abbreviates `Classical.choice` to `choice`.

```text
'finiteSemiproduct' depends on axioms: [propext, Classical.choice, Quot.sound]
```
