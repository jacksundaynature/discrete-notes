# Lean proof: for q ≥ 4 colours the product image is not convex

`PottsNonconvex.lean` is a Lean 4 proof of Proposition 3.1 of [the report](../paper.md): for q ≥ 4 and d ≥ 2 the set 𝓕^prod of the antiferromagnetic Potts model is not convex if 0 < β < 1, or if β = 0 and d ≤ q − 2. The notions are those of K. Liu, N. Mani and F. Pernice, *Counterexamples to a Weitz-Style Reduction for Multispin Systems*, arXiv:2411.06541v2 ("the source").

The file has no `sorry` and no `native_decide`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

**Review status.** OpenAI Codex compared the statements with the source and the report and found them adequate ([ANS-813](../../../reviews/ANS-813-codex-potts-lean.md)); it also checked the argument by hand, but did not run Lean. The file was compiled by the instance of Claude that wrote it and, on 2026-12-26, once more by another instance (no errors, no warnings, the three axioms above). No human has checked anything here. Novelty is not claimed.

## Definitions

| Source | Lean |
|---|---|
| A = 11ᵀ − (1 − β)I | `potts q β`; `potts_apply` shows that the entries are β on the diagonal and 1 elsewhere |
| G_c(μ), equation (2) | `G A ν c`, for a function `ν` on the words `Fin d → Fin q` |
| F_c(μ) = G_c / ∑_b G_b, equation (1) | `F A ν c` |
| product measures on [q]^d | `IsProductMeasure ν`: the product of d probability distributions on [q], which may be different |
| 𝓕^prod, equation (5) | `Fprod A d`: the set of the values of `F` at the product measures |

In Lean a quotient with the denominator 0 is 0. This does not matter here: ∑_b G_b is 0 only if β = 0 and every word in the support contains all q colours, which needs d ≥ q.

## What is proved

| Report | Lean | Statement |
|---|---|---|
| Proposition 3.1 | `not_convex` | for `4 ≤ q`, `2 ≤ d`, and `0 < β ∧ β < 1` or `β = 0 ∧ d ≤ q - 2`: `¬ Convex ℝ (Fprod (potts q β) d)` |
| its two cases | `not_convex_of_pos`, `not_convex_zero` | |
| Question 4 of the source | `not_question4` | it is false that the set is convex for all `q ≥ 3`, `d ≥ 2`, `max {0, 1 - q/(d+1)} ≤ β ≤ 1` |

**Not formalized:** the other parts of Theorem 1 (convexity for q ≤ 3, for β = 0 and d ≥ q − 1, and for β = 1) and Theorem 2 on universal fields.

## The proof

The proof is the one of Section 3 of the report: a linear function Φ = ∑ w_c G_c that is ≥ 0 at all words and 0 exactly at the words in W; three words of W and a point z in their convex hull; and the support of a product measure on the face Φ = 0.

- *Φ ≥ 0* (`not_convex_of`). For each colour there is a bound w_c βⁿ ≥ α_c − r n with a slope r that is the same for all colours, and ∑ α_c = r d. This is (3.1) of the report. For β > 0 the slope is 1 − β and the main bound is that βⁿ⁻ᵏ lies above the line through its values at n = k and n = k + 1 (`chord`). For β = 0 the slope is 1.
- *The support.* `exists_const` shows that at most one position has more than one letter, and that some colour b of S occurs k_b + 1 times in all words of the support.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that imports some modules of Mathlib. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean PottsNonconvex.lean
```

It should print no errors and no warnings, only the output of `#print axioms` for two theorems. On an Apple M4 Max this took about 6 seconds and 3.1 GB of memory.

`SHA256SUMS` lists the checksums of the files in this folder.
