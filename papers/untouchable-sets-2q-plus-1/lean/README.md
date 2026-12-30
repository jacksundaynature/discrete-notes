# Lean proof for AMR-2026-132

[AMR-2026-132](../paper.md) · Untouchable sets of size 2q+1 in PG(2,q) for q ≡ 1 (mod 4): partial results — a family of three half-conics, sets on three lines, and Dover's conic question

Lean checks Theorem 1, the equivalence between untouchability of the set of 2q + 1 points built from three half-conics and conditions (A)–(D) for prime powers q congruent to 1 modulo 4. The proof uses normalized projective representatives. The existence searches and the other theorems are outside the file.

OpenAI Codex wrote [k2_29.lean](k2_29.lean). A separate OpenAI Codex session compiled the file and compared the statement with the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k2_29.lean
```

The `#print axioms` output is shown below. Lean sometimes abbreviates `Classical.choice` to `choice`.

```text
'untouchableCriterion' depends on axioms: [propext, Classical.choice, Quot.sound]
```
