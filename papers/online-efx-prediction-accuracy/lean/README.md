# Lean proof for AMR-2026-116

[AMR-2026-116](../paper.md) · How accurate must predictions be for online approximate EFX with two agents?

Lean checks Theorem 1. For 0 < a ≤ 1 and 0 ≤ η < 1/2 + a/(1+a), there is a fixed horizon and a common prediction such that every deterministic online algorithm fails to achieve a-EFX on some valuations with accuracy η for both agents. The bound in Theorem 2 for a > 1/2 is outside the file.

OpenAI Codex wrote [k7_17.lean](k7_17.lean). A separate OpenAI Codex session compiled the file and checked its statement against the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k7_17.lean
```

The file includes `#print axioms` for the target theorem. Its output was

```text
'onlineFailure' depends on axioms: [propext, Classical.choice, Quot.sound]
```
