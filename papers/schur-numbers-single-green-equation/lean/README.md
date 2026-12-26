# Lean: where the single green equation fails

`SingleGreenAll.lean` is one file, needs only Mathlib (checked with Lean v4.33.1 and Mathlib v4.33.1), and uses no `sorry` and no `native_decide`. In a Lake project with Mathlib:

```sh
lake env lean /path/to/SingleGreenAll.lean
```

It takes well under a minute and about 3.5 GB of memory. The two `#print axioms` lines at the end report `propext`, `Classical.choice`, `Quot.sound` only.

## What is proved

`Passes k N` says: there is a 3-colouring of `{1, …, N}` with no solution of `x + y = t` in red or in blue and no solution of `x + y + (k-2) z = t` in green.

* `SingleGreen.single_equation_fails`: for every `k ≥ 50` there is such a colouring of `{1, …, 10k-19}` (Theorem 1 of the report; the statement is written out, without `Passes`).
* `SingleGreen.single_equation_fails_all`: for every `k ≥ 6` other than 10, 11, 12, `Passes k (S k)`. The cases `k ≤ 49` are explicit words checked by the kernel.

## What is not proved in Lean

* `S k` is **defined** as `9k-5` if `k ≡ 1 (mod 5)` and `9k-4` otherwise. These are the values of `S(3;2,2,k)` given by Ahmed, Boza and Revuelta (arXiv:2612.27463v1, Theorem 1.1). That they are the Schur numbers is not proved here.
* The positive side: that no colouring of `{1, …, S k}` passes the test for `k = 3, 4, 5, 10, 11, 12`. This is computation (`../programs`).
* The second question: the counts of extremal colourings and the surplus at `k = 12`. This is computation too.

A second AI review (ANS-970) checked the revised passages and the fidelity of the Lean statements by reading the source without recompiling it. It confirmed the mathematical statements and identified two comments that overstate the mask checks. Those two comments have since been rewritten.
