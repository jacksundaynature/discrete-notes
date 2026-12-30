# Lean proof for AMR-2026-244

[AMR-2026-244](../paper.md) · Semi-connectedness from the highest ascent coefficient

Lean checks part 1 of the theorem in Section 1. Symmetry of the highest ascent coefficient implies semi-connectedness when every interior strongly connected component is a singleton and the source has only singleton optimal first blocks or the sink has only singleton optimal last blocks. The statement takes the unique ends as given and encodes symmetry by counts of optimal colorings. The finite size bounds in parts 2 and 3 are outside the file.

OpenAI Codex wrote [k3_22.lean](k3_22.lean). A separate OpenAI Codex session compiled the file and compared the statement with the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k3_22.lean
```

The `#print axioms` output is shown below. Lean sometimes abbreviates `Classical.choice` to `choice`.

```text
'ascentEnds' depends on axioms: [propext, Classical.choice, Quot.sound]
```
