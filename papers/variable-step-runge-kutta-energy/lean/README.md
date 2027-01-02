# Lean proof for AMR-2026-431

[AMR-2026-431](../paper.md) · Energy stability of explicit Runge–Kutta methods of order 4k with variable steps: a sharp criterion

Lean checks Theorem 1 (`energy_variable_steps`), Theorem 2 (a) (`J_diss`, `energy_sharp`) and, except for the borderline value κ = κ_p, Theorem 3 (a), (b) (`energy_wait_two`, `energy_wait`, `energy_wait_sharp`, `waiting_time`), for real vector spaces with a symmetric positive semidefinite form. The bound `lam` on the step size is chosen before the space, the operator and the list of steps. The counterexamples use one operator `J` on finitely supported sequences, modelled as real polynomials. `waiting_time` contains the existence and uniqueness of α_p = 1/κ_p.

Not in the file: Theorem 2 (b) (the case of equality) and κ = κ_p; Theorem 3 (b) with finite matrices; Theorem 3 (c); the table; the reduction of `p`-stage methods of linear order `p` to the Taylor method; the extension of `J` to ℓ² with norm at most 5/2; the remarks on other orders and on more stages.

Anthropic Claude wrote [RKVariableSteps.lean](RKVariableSteps.lean). Separate Anthropic Claude sessions, the same kind of system, compiled it and compared its statements with the report. No human has verified the proof.

## How to check

Use Lean `leanprover/lean4:v4.33.1` and Mathlib at commit
`0df444a360eaa60ab8c11dca51a86af692955474`. From the root of a Lake project with this Mathlib revision and its dependencies built, run

```sh
lake env lean -j1 /path/to/lean/RKVariableSteps.lean
```

It takes about 85 seconds. The `#print axioms` output was

```text
'RKSteps.energy_variable_steps' depends on axioms: [propext, Classical.choice, Quot.sound]
'RKSteps.energy_wait_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'RKSteps.energy_wait' depends on axioms: [propext, Classical.choice, Quot.sound]
'RKSteps.J_diss' depends on axioms: [propext, Classical.choice, Quot.sound]
'RKSteps.energy_sharp' depends on axioms: [propext, Classical.choice, Quot.sound]
'RKSteps.energy_wait_sharp' depends on axioms: [propext, Classical.choice, Quot.sound]
'RKSteps.waiting_time' depends on axioms: [propext, Classical.choice, Quot.sound]
```
