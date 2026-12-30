# Lean proof for AMR-2026-278

[AMR-2026-278](../paper.md) · Synchronous diamond-closure times of cographs

Lean checks the total-time formula in the theorem of Section 2. For a reduced cotree the first complete round is the largest path sum from the root to a leaf, where each internal node contributes its number of descendant leaves minus one. The individual edge times and the extremal classifications are outside this file.

OpenAI Codex wrote [k1_04.lean](k1_04.lean). A separate OpenAI Codex session compiled the file and compared the statement with the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k1_04.lean
```

The `#print axioms` output is shown below. Lean sometimes abbreviates `Classical.choice` to `choice`.

```text
'cotreeTime' depends on axioms: [propext, Classical.choice, Quot.sound]
```
