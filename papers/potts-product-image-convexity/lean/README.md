# Lean proof: when the product image is convex (Theorem 1)

`PottsProductImage.lean` is a Lean 4 proof of Theorem 1 of [the report](../paper.md): for q, d ≥ 2 and 0 ≤ β ≤ 1 the set 𝓕^prod of the antiferromagnetic Potts model is convex if and only if β = 1, or q ≤ 3, or β = 0 and d ≥ q − 1. The notions are those of K. Liu, N. Mani and F. Pernice, *Counterexamples to a Weitz-Style Reduction for Multispin Systems*, arXiv:2411.06541v2 ("the source").

The file has no `sorry` and no `native_decide`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

**Review status.** Written by one instance of Anthropic Claude, and compiled by it and by another instance (no errors, no warnings, the three axioms above for all five theorems). An earlier file with only the part for q ≥ 4 (`PottsNonconvex.lean`, in version 1 of the report, SHA-256 `0caffd5b…`), whose definitions and proofs are contained here without a change, was compiled in the same way. OpenAI Codex reviewed the statements and the proof for three colours ([ANS-833](../../../reviews/ANS-833-codex-potts-lean-full.md)) and, for the earlier file, the statements and the proof for q ≥ 4 ([ANS-813](../../../reviews/ANS-813-codex-potts-lean.md)). It found both adequate and did not run Lean. This README was corrected after ANS-833 and adapted to version 2 of the report, and not reviewed again. No human has checked anything here. Novelty is not claimed.

## Definitions

| Source | Lean |
|---|---|
| A = 11ᵀ − (1 − β)I | `potts q β`; `potts_apply` shows that the entries are β on the diagonal and 1 elsewhere |
| G_c(μ), equation (2) | `G A ν c`, for a function `ν` on the words `Fin d → Fin q` |
| F_c(μ) = G_c / ∑_b G_b, equation (1) | `F A ν c` |
| product measures on [q]^d | `IsProductMeasure ν`: the product of d probability distributions on [q], which may be different |
| 𝓕^prod, equation (5) | `FprodDef A d`: the values of `F` at the product measures with ∑_b G_b ≠ 0, as in the report |
| the same without the condition on ∑_b G_b | `Fprod A d`, used in `not_convex` and `not_question4` |

In Lean a quotient with the denominator 0 is 0. For β = 0 and d ≥ q there are product measures with ∑_b G_b = 0, for which F is not defined, and `Fprod` would contain the additional point 0. So the classification is stated for `FprodDef`. `FprodDef_eq` shows that the two sets are equal if β > 0 or d < q; this includes all parameters in `not_convex` and all parameters of Question 4 of the source.

## What is proved

| Report | Lean | Statement |
|---|---|---|
| Theorem 1, as a statement on convexity | `convex_iff` | for `2 ≤ q`, `2 ≤ d`, `0 ≤ β ≤ 1`: `Convex ℝ (FprodDef (potts q β) d) ↔ β = 1 ∨ q ≤ 3 ∨ (β = 0 ∧ q - 1 ≤ d)` |
| Propositions 2.2 and 2.3, as convexity | `convex_three` | q = 3, 0 < β < 1, d ≥ 1: 𝓕^prod is convex |
| Proposition 2.3, for 𝓕^prod | `FprodDef_three` | for q = 3, 0 < β < 1 and degree d = e + 1 ≥ 1 the set consists of the points of the simplex with positive coordinates that satisfy the inequalities (2.1) (`Good β e`) |
| Proposition 3.1 | `not_convex` | for `4 ≤ q`, `2 ≤ d`, and `0 < β ∧ β < 1` or `β = 0 ∧ d ≤ q - 2`: `¬ Convex ℝ (Fprod (potts q β) d)` |
| Proposition 4.1 | `FprodDef_zero` | for `2 ≤ q` and `q ≤ d + 1`: `FprodDef (potts q 0) d = stdSimplex ℝ (Fin q)` |
| Question 4 of the source | `not_question4` | it is false that the set is convex for all `q ≥ 3`, `d ≥ 2`, `max {0, 1 - q/(d+1)} ≤ β ≤ 1` |

**Not formalized:** the set 𝓕 of all F(μ) and the equality 𝓕^prod = 𝓕 of Propositions 2.2 and 2.3, in the place of which the Lean file has convexity (the two are equivalent by Lemma A.1 of the source, see Section 1 of the report); that the set is a single point for β = 1, see below; Lemma 2.1 and the proof of Proposition 2.2 with the winding number; Theorem 2 and its Corollary on universal fields; the computations.

## The proof

**Three colours.** The proof is that of Proposition 2.3 of the report, which was written from the Lean file. The other proof in the report, with the winding number of a loop (Proposition 2.2), is not used. Let s = 1 − β.

- For 0 < β < 1 and d ≥ 1 the set consists of the points x of the simplex with positive coordinates for which (1 + β) x_c ≤ x_a / βⁱ + x_b / βʲ for all orders a, b, c of the three colours and all i, j ≥ 0 with i + j = d − 1 (`Good`; (2.1) in the report). These inequalities are linear, so the set is convex.
- They hold for G of every word, since βⁿ / βᵏ ≥ 1 − s(n − k) for all integers n, k ≥ 0, where n − k may be negative (`chord`, `two_chords`; (2.2) in the report), and hence for G of every product measure (`good_G`).
- Conversely, let x be a vector with positive coordinates that satisfies them. Its sum need not be 1. The proof (`att`) shows by induction on d that some product measure has G = t x with t > 0; for x in the simplex this gives F = x.
  - *Largest coordinate.* Let x_c be the largest coordinate. The inequalities with x_c on the left imply all the others, so only they have to be checked (`good_of_max`).
  - *Case 1,* (1 + β) x_c ≤ x_a + x_b. Then (`centre`) u_y = (1 − λ x_y) / s with λ = (2 + β) / (x_1 + x_2 + x_3) is a probability distribution, and 1 − s u_y = λ x_y. One position gets u and all others the uniform distribution. For d = 1 the inequalities say that this case holds, which is the base of the induction.
  - *Case 2,* (1 + β) x_c > x_a + x_b. Then `exists_weight` gives a number w with β ≤ w ≤ 1 and integers I, J ≥ 0 with I + J = d − 1 such that, with h = 1 + β − w, we have βᴵ x_c ≤ x_a / w ≤ x_c and βᴶ x_c ≤ x_b / h ≤ x_c; this is (2.3) in the report. One position gets the distribution with 1 − s u = (w, h, 1) at a, b, c. The vector g = (x_a / w, x_b / h, x_c) has the largest coordinate x_c, and the bounds with βᴵ and βᴶ give the inequalities for d − 1 with x_c on the left. So the induction applies to g.

**At least four colours.** The structure is that of Section 3 of the report: a linear function Φ = ∑ w_c G_c that is ≥ 0 at all words and 0 exactly at the words in W; three words of W and a point z in their convex hull; and the support of a product measure on the face Φ = 0.

- *Φ ≥ 0.* This is the proof of the claim in Section 3 of the report. It (`not_convex_of`) uses for each colour a bound w_c βⁿ ≥ α_c − r n, (3.1) in the report, with a slope r that is the same for all colours, and ∑ α_c = r d. Since the counts of a word have the sum d, adding the bounds gives Φ ≥ 0, and equality holds only if it holds for each colour. For β > 0 the slope is 1 − β and the main bound is that βⁿ / βᵏ lies above the line through its values at n = k and n = k + 1 (`chord`). For β = 0 the slope is 1.
- *The support.* `exists_const` shows that at most one position has more than one letter, and that some colour b of S occurs k_b + 1 times in all words of the support.

**β = 0 and d ≥ q − 1.** As in Section 4 of the report, with the intermediate value theorem. Here every colour c other than one colour L gets one or more positions, r_c in number, and each of them has the colour c with probability 1 − (t x_c)^(1/r_c), and L otherwise.

**Two colours, and β = 1.** For q = 2 and β > 0 the first coordinates form a connected subset of the line. For β = 1 every point of the set is the uniform vector (`convex_one`), which gives convexity. That the set is not empty, so that it is exactly this point as Theorem 1 says, is clear but not stated in Lean.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that imports some modules of Mathlib. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean PottsProductImage.lean
```

It should print no errors and no warnings, only the output of `#print axioms` for five theorems. On an Apple M4 Max this took about 8 seconds and 3.3 GB of memory.

`SHA256SUMS` lists the checksums of the files in this folder.
