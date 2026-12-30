# Lean proof for AMR-2026-272

[AMR-2026-272](../paper.md) · Exact cop and round counts for directional localization on nearly complete bipartite graphs

Lean checks the theorem in Section 2, including connectivity, degeneracy k, the minimum number of cops and the optimal worst-case round count at that team size. For s distinct missing neighbors the optimal pair is (k, s + 1) when s ≤ 2 and (k + 1, 1) when s ≥ 3. The finite tests are supplementary.

OpenAI Codex wrote [k2_07.lean](k2_07.lean). A separate OpenAI Codex session compiled the file and compared the statement with the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run the following command with the path to this folder.

```sh
lake env lean -j1 /path/to/lean/k2_07.lean
```

The `#print axioms` output is shown below. Lean sometimes abbreviates `Classical.choice` to `choice`.

```text
'directionalRounds' depends on axioms: [propext, Classical.choice, Quot.sound]
```
