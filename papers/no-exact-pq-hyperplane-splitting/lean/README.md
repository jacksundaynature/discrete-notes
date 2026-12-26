# Lean proof: no exact (p,q)-theorem for bisecting point sets with hyperplanes

`NoExactPQ.lean` is a Lean 4 file for [the report](../paper.md) (AMR-2026-150). It proves Theorem 1 for finite sets, Theorem 2 for finite sets and measures, and both cases of the main theorem at α = 1/2. So it answers the question of Portal and Rubin [PR] in the negative at α = 1/2.

The file has no `sorry` and no `native_decide`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file). No result from the literature is assumed.

**Who wrote it.** Anthropic Claude wrote the file. The construction in the plane, and Theorem 2 with its measure version and proof, are due to OpenAI Codex; Theorem 1 for all dimensions is due to Anthropic Claude (see the report). **Review status.** The finite-set and measure definitions and theorem statements have received independent AI fidelity reviews by OpenAI Codex, which found them adequate; these reviews did not run Lean. Another instance of Claude compiled the file independently, without errors or warnings and with the axioms named above. No human has checked anything here. Novelty is not claimed.

[PR] L. Portal, N. Rubin, *Helly-Type Theorems for Splitting Point Sets*, arXiv:2609.02180.

## Definitions

The definitions for finite sets, except the one of general position, were compared with the TeX source of [PR].

| Report and [PR] | Lean |
|---|---|
| ℝ^d | `Fin d → ℝ` |
| hyperplane {x : a·x = c} | a pair `a`, `c` with `a ≠ 0` |
| P is α-split by the hyperplane: each closed half-space contains at least α\|P\| points of P | `Splits α a c P` |
| (p,q,α)-property with respect to hyperplanes | `PQProperty p q α P`: each set of p indices contains q indices whose members are α-split by one hyperplane |
| the family is β-split by at most C hyperplanes | `SplitBy C β P`: there is a set of at most C hyperplanes such that each member is β-split by one of them |
| family of n finite sets | `P : Fin n → Finset (Fin d → ℝ)` |
| the union of the sets is in general position: no d+1 of its points lie on a hyperplane | `GeneralPosition P`: each hyperplane contains at most d points of the union |
| probability measure with smooth compactly supported density | `dens f` with `IsSmoothDensity f`: f : ℝ^d → ℝ is C^∞, has compact support, is nonnegative and has integral 1; `dens f` is the measure with density f (it is a probability measure by `IsSmoothDensity.isProbabilityMeasure`) |
| the hyperplane α-splits the measure μ: both closed half-spaces have measure at least α | `MSplits α a c μ` |
| the (p,q,α)-property and splitting by at most C hyperplanes, for measures | `MPQProperty p q α μ`, `MSplitBy C β μ` |

## What is proved

| Report | Lean | Statement |
|---|---|---|
| Theorem 1 | `theorem_1` | for d ≥ 2, k ≥ d + 1 and n ≥ k there are n pairwise disjoint finite sets of odd size in ℝ^d such that every k of them are 1/2-split by one hyperplane, no hyperplane 1/2-splits more than k of them, and C hyperplanes suffice to 1/2-split all members if and only if C ≥ ⌈n/k⌉ |
| Theorem 2, finite sets | `theorem_2` | the same with nonempty sets of even size whose union is in general position |
| Main theorem, finite sets, α = 1/2 | `no_exact_pq` | for d ≥ 2 and p ≥ q ≥ d + 1 there is no number C such that every family of at least p pairwise disjoint nonempty finite sets with union in general position and with the (p,q,1/2)-property is 1/2-split by at most C hyperplanes |
| Theorem 2, measures | `theorem_2_measures` | for d ≥ 2, k ≥ d + 1 and n ≥ k there are n probability measures on ℝ^d with smooth compactly supported densities and pairwise disjoint supports such that every k of them are 1/2-split by one hyperplane, no hyperplane 1/2-splits more than k of them, and C hyperplanes suffice to 1/2-split all members if and only if C ≥ ⌈n/k⌉ |
| Main theorem, measures, α = 1/2 | `no_exact_pq_measures` | the statement of `no_exact_pq` for families of such measures with pairwise disjoint supports |

In `no_exact_pq` and `no_exact_pq_measures` the number C may depend on d, p, q and on α = 1/2. In `no_exact_pq`, without the conditions "disjoint", "nonempty" and "general position" the statement is weaker, so it holds as well.

| Step of the proof | Lean |
|---|---|
| Labels | `exists_labels` |
| Points of Theorem 1; d+1 of them can be dependent only if all have the same label | `lft`, `cv`, `finite_bad`, `exists_position` |
| No hyperplane contains more than k points | `on_hyperplane` |
| These steps together | `exists_base` |
| Splitting | `alt_sum`, `alt_split`, `half_count`, `base_signs` |
| Number of hyperplanes needed | `cover_iff`, `splitBy_iff` |
| Theorem 2: the choice of δ, condition (3) | `exists_radius` |
| Theorem 2: the choice of the new points | `finite_bad'`, `exists_displacement` |
| Theorem 2, measures: the bumps; a hyperplane through the centre gives at least half the bump mass to each closed side | `exists_bump`, `half_mass` |

**Not formalized:** Theorem 3; Theorem 4, which also includes the case α = 1/2 in the plane for all k ≥ 1; hence the main theorem for 0 < α < 1/2; the explicit construction of Section 5.1; the remarks of Section 6 and the computations.

## Where the proof differs from the report

- *Labels.* The report adds all singletons if C(n−1, k−1) is even. The Lean proof adds the singleton {i} for those i that lie in an even number of the k-element sets. So the number C(n−1, k−1) is not needed.
- *Points.* The point on the hyperplane with label j is taken on the curve (t, t², …, t^(d−1), jt + j²). An affine subspace that does not contain the hyperplane meets this curve in finitely many points, since a nonzero polynomial has finitely many roots. So all but finitely many t with the required sign and size can be used. The bound on |x₁| is 3J + 1 instead of 2J.
- *General position.* The definition `GeneralPosition` counts the points on each hyperplane. The proofs use linear independence of vectors (1, x) in ℝ^(d+1). Theorem 1 allows dependence among d+1 points only when all have the same label. Theorem 2 proves general position by linear independence of every subset of at most d+1 displaced vectors (1, x). The points are chosen in an arbitrary order; the report takes them in the order of the labels in Theorem 1.
- *Theorem 2, the new points.* The two new points at x are x + (τ, τ², …, τ^d) with a small τ > 0 and a small τ < 0. For small τ the sign of τ decides on which side of the hyperplane with label j ≥ 1 the point lies. Again all but finitely many τ can be used.
- *Theorem 2, the choice of δ.* The report takes a limit of hyperplanes. The Lean proof uses that, for each set G of k+1 points of Theorem 1, the sum of |a·x − c| over the points x of G has a positive minimum over all (a, c) of norm 1. For finite sets no balls are used: if the two new points at x are not strictly on one side of a hyperplane, then |a·x − c| is small.
- *Theorem 2, measures.* The balls are those of the maximum norm. The bumps are symmetric about their centres, x ↦ 2z − x, but not radially symmetric for the Euclidean norm. Only "at least half on each closed side" is proved for a hyperplane through the centre; this suffices.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that imports Mathlib. No Lake project is included. To check it, build Mathlib at the commit above (for example `lake exe cache get` in a Mathlib checkout). Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), and run

```
lean NoExactPQ.lean
```

It should print no errors and no warnings, only the output of `#print axioms` for six theorems. On an Apple M4 Max this took 53 seconds and 6.2 GB of memory.

`SHA256SUMS` lists the checksums of the files in this folder.
