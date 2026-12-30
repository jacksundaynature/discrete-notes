# Lean proof for AMR-2026-092

[AMR-2026-092](../paper.md) · Reversing the order of environments: when does the fixation probability change?

Lean checks Theorem 2. Under the matrix and absorption hypotheses in the paper, the difference in phase-averaged fixation probabilities between a periodic sequence and its reversal is O(s³). Lean takes solutions of the forward and reversed cyclic fixation equations as inputs. Theorems 1 and 3 are outside the file.

OpenAI Codex wrote [k5_21.lean](k5_21.lean). A separate OpenAI Codex session compiled the file and checked its statement against the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k5_21.lean
```

The file includes `#print axioms` for the target theorem. Its output was

```text
'weakSelectionReversal' depends on axioms: [propext, Classical.choice, Quot.sound]
```
