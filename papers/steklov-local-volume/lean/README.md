# Lean proof for AMR-2026-330

[AMR-2026-330](../paper.md) · Local volume near equality in the warped Steklov bound

Lean checks the interval model in Theorem 3, part 1 (Section 4.1). For a circle fibre of arbitrary positive length and every fixed positive index it constructs smooth positive warping functions with deficit tending to zero from above and proves the exact limit of the integral on each fixed interior interval after multiplication by the cube root of the deficit. The proof starts from the explicit spectral formula for the interval. The paper supplies its identification with the geometric Steklov operator. The other sharpness cases are outside the file.

OpenAI Codex wrote [k3_24.lean](k3_24.lean). A separate OpenAI Codex session compiled the file and compared the statement with the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k3_24.lean
```

The `#print axioms` output is shown below. Lean sometimes abbreviates `Classical.choice` to `choice`.

```text
'localSharpness' depends on axioms: [propext, Classical.choice, Quot.sound]
```
