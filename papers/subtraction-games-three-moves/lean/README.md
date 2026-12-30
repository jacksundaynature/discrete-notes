# Lean proof for AMR-2026-028

[AMR-2026-028](../paper.md) · Subtraction games with two fixed moves and one varying move: the games {3, 8, c}, and Zhang's linearity conjecture for all two-move bases with a + b ≤ 52

Lean checks the table in Theorem 1 for the subtraction game {3, 8, c} for every c > 8. It proves the least eventual period and least preperiod in all eleven residue classes modulo 11, including the exceptions at 11, 12, 17 and 22. The separate computation for c ≤ 8 and Theorems 2 and 3 are outside the file.

OpenAI Codex wrote [k6_25.lean](k6_25.lean). A separate OpenAI Codex session compiled the file and checked its statement against the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k6_25.lean
```

The file includes `#print axioms` for the target theorem. Its output was

```text
'grundyTable' depends on axioms: [propext, Classical.choice, Quot.sound]
```
