# Lean proof for AMR-2026-224

[AMR-2026-224](../paper.md) · Two inequivalent minimum arc colorings of the affine plane in even order

Lean checks the theorem in Section 1 for every power of two q ≥ 8. Marking the fixed hyperoval at different points gives exactly two classes of minimum arc-proper colorings, each with one color class of size q + 2 and q − 2 of size q + 1. They remain inequivalent under affine semilinear maps. Lean takes a field element e outside the image of t ↦ t² + t as input. Such an element exists because this additive map has kernel {0, 1}.

OpenAI Codex wrote [k5_01.lean](k5_01.lean). A separate OpenAI Codex session compiled the file and checked its statement against the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k5_01.lean
```

The file includes `#print axioms` for the target theorem. Its output was

```text
'ArcColoring.twoMinimumArcColorings' depends on axioms: [propext, Classical.choice, Quot.sound]
```
