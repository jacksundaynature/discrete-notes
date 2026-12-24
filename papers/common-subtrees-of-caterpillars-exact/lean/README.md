# Lean proof of Theorem 1 of AMR-2026-060: the exact value of κ_k(m)

`Kappa060.lean` is a Lean 4 proof of the main result of the report AMR-2026-060 (*The number of leaves that force a common subtree of caterpillars*):

```
κ_k(m) = (m-3)^(2^(k-1) - 1) (m - 3 + 2^k) + 1     for all k ≥ 2 and m ≥ 4.
```

Both bounds are proved, for m ≥ 5 and for m = 4. Version 3 of the file adds Proposition 3 of the report as stated there, and the results of AMR-2026-055 for κ, derived from the exact value (see the section "Added in version 3"). Version 4 adds the asymptotic consequences stated after Theorem 1 of AMR-2026-060 and after Corollary 4 of AMR-2026-055 (see "Added in version 4"). Version 5 proves that the quartet form of agreement used in all statements is the equality of the restricted trees, so that the statements are those of the report (see "Added in version 5"). Version 6 states Theorem 1 also with κ_k(m) defined directly by the definition of agreement in the report (see "Added in version 6"). The file has no `sorry`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

## What is proved

The number of caterpillars is k = K + 1. `Bnd K m` is (m-3)^(2^K - 1) (m - 3 + 2^(K+1)), that is κ_k(m) − 1.

| Theorem | Statement |
|---|---|
| `Caterpillars.kappa_eq` | For K ≥ 1 and m ≥ 4: `kappa K m = (m - 3) ^ (2 ^ K - 1) * (m - 3 + 2 ^ (K + 1)) + 1`. Here `kappa K m` is defined as the `sInf` of the numbers n such that any K + 1 caterpillars on n leaves (injective position functions on a finite type with n elements) agree on some set of m leaves. |
| `Caterpillars.kappa060` | For K ≥ 1 and m ≥ 4: `Forces K m (Bnd K m)` (any K + 1 caterpillars on more than `Bnd K m` leaves agree on some m leaves), and there are K + 1 caterpillars on exactly `Bnd K m` leaves that agree on no m leaves. |
| `Caterpillars.upper060` | Upper bound for m ≥ 5 (Proposition 3 with Lemma 2). Holds for all K ≥ 0. |
| `Caterpillars.lower060` | Lower bound for m ≥ 5: an example on `Bnd K m` leaves. Holds for all K ≥ 0. |
| `Caterpillars.upper4_config` | Upper bound for m = 4: K + 1 orders on more than 2^(K+1) + 1 points have a 4-configuration (the remark at the end of Section 2 of the report). |
| `Caterpillars.lemma2_upper` | Lemma 2, upper bound: if the orders on a set C satisfy the pattern σ, then \|C\| ≤ 1 + j(σ). |
| `Caterpillars.lemma2_lower` | Lemma 2, lower bound: for every pattern σ there are orders on 1 + j(σ) points that satisfy σ. |
| `Caterpillars.sval_eq` | Lemma 2 as an equation: `sval σ = 1 + jc σ`, where `sval σ` (s(σ) of the report) is the `sSup` of the numbers of points with K + 1 injective orders that satisfy σ. *Added in version 3.* |
| `Caterpillars.prop3` | Proposition 3 as stated in the report: for K ≥ 1 and m ≥ 5, `kappa K m - 1 = ∑ σ, (m - 5) ^ (2 ^ K - jc σ) * sval σ`, the sum over all 3^N patterns (N = 2^K types; q − 2 = m − 5). *Added in version 3.* |

The lower bound for m = 4 is Theorem 3 of AMR-2026-055 (`Caterpillars.theorem3`, contained in the file), whose example has N_(2^(k−1)) = 2^k + 1 points for m = 4 (`Nr4`).

Examples at the end of the file check the formula against the values quoted in the report (κ_3(5) = 81, κ_3(6) = 298, κ_4(5) = 2305) and against κ_2(m) = m² − 2m − 2.

### Natural numbers

All statements are about natural numbers. The subtractions are not truncated under the hypotheses:

- m − 3 ≥ 1 for m ≥ 4, and m − 3 ≥ 2 for m ≥ 5 (where the construction needs at least two blocks);
- 2^K − 1 ≥ 0 is exact, since 2^K ≥ 1;
- in the count of the construction, q^r (1 + j) + 2 r q^(r−1) (with q = m − 3), the term q^(r−1) is multiplied by 2r, so the value of r − 1 at r = 0 does not matter;
- the number of middle blocks q − 2 is exact for q ≥ 2;
- the label values m − 4 and m − 5 of the upper bound are used only for m ≥ 5.

## Added in version 3: the results of AMR-2026-055 for κ

The following theorems state the results of AMR-2026-055 for `kappa K m` (with k = K + 1). They are derived from `kappa_eq` by arithmetic; they do **not** formalize the proofs of AMR-2026-055 (Lemma 6 and Proposition 7, which use Greene's theorem, remain unformalized).

| Theorem | Statement |
|---|---|
| `Caterpillars.kappa2_eq` | Theorem 1 of AMR-2026-055: `kappa 1 m = m ^ 2 - 2 * m - 2` for m ≥ 4. |
| `Caterpillars.kappa_upper_bound` | Theorem 2: `kappa K m ≤ 2 ^ (K + 1) * (m - 3) ^ (2 ^ K) + 1` for K ≥ 1, m ≥ 5. |
| `Caterpillars.kappa_gt_N` | Theorem 3: `Nr m (2 ^ K - 2) < kappa K m` for K ≥ 1, m ≥ 4, where `Nr m r` is N_(2+r) (N_2 = (m−3)(m+1), N_(j+1) = (m−3) N_j + 2). This one uses `theorem3` and the upper bound of `kappa060`. |
| `Caterpillars.cor4a` | Corollary 4(a), with logarithms to base 2 (`Real.logb 2`) as in AMR-2026-055: 2^K log₂(m − 3) < log₂ κ ≤ 2^K log₂(m − 3) + (K + 1) + 1 for K ≥ 1, m ≥ 5 (2^(k−1) = 2^K and k + 1 = K + 2). |
| `Caterpillars.cor4b` | Corollary 4(b): `kappa K m ≤ ((m - 3) * (m + 1)) ^ (2 ^ (K - 1)) + 1` for K ≥ 1, m ≥ 4. The inequality used is q^(h−1)(q + 4h) ≤ (q + 4)^h (`binom_aux`). |

**Proposition 3.** With Lemma 2 (`sval_eq`) and the exact value (`kappa_eq`), Proposition 3 reduces to the identity Σ_σ w^(#M(σ)) (1 + j(σ)) = (w + 2)^N + 2N (w + 2)^(N−1) for w = q − 2. The proof expands the product Π_ε Σ_p over the types (`Fintype.prod_sum`) and does not count patterns by binomial coefficients (`sum_A`, `sum_B`). The proof of the report counts points of classes directly; that count is the one used for the upper bound (`upper060_config`), see below.

**Natural numbers in the additions.** m − 5 ≥ 0 and m − 3 ≥ 2 for m ≥ 5; m − 3 ≥ 1 for m ≥ 4; 2^K − jc σ is the number of types with the letter M, since jc σ ≤ 2^K; K − 1 ≥ 0 and 2^(K−1) ≥ 1 for K ≥ 1; in `kappa K m - 1` the value of `kappa K m` is at least 1.

## Added in version 4: asymptotic consequences

| Theorem | Statement |
|---|---|
| `Caterpillars.ratio_eq` | AMR-2026-060, after Theorem 1: for K ≥ 1 and m ≥ 4, κ / (m − 3)^(2^K) = 1 + 2^(K+1)/(m − 3) + 1/(m − 3)^(2^K) (in ℝ; with k = K + 1 this is 1 + 2^k/(m − 3) + (m − 3)^(−2^(k−1))). |
| `Caterpillars.ratio_unbounded` | For fixed m ≥ 4, this ratio tends to infinity as K → ∞ (`Tendsto … atTop atTop`). |
| `Caterpillars.kappa_expansion` | κ_k(m) = m^N − N m^(N−1) + O_k(m^(N−2)) with N = 2^(k−1), with an explicit constant: \|κ − (m^N − N m^(N−1))\| ≤ 11 N² m^(N−2) for K ≥ 1, m ≥ 4. The proof uses 0 ≤ (x−3)^N − x^N + 3N x^(N−1) ≤ (9/2) N (N−1) x^(N−2) and 0 ≤ x^M − (x−3)^M ≤ 3M x^(M−1) for x ≥ 3 (`E_bound`, `H_bound`, by induction). |
| `Caterpillars.loglog_limit` | AMR-2026-055, after Corollary 4: for fixed m ≥ 5, log₂ log₂ κ_k(m) − k → −1 + log₂ log₂(m − 3) as k → ∞ (`Real.logb 2`; k = K + 1). The proof squeezes log₂ κ / 2^K between log₂(m − 3) and log₂(m − 3) + (K + 2)/2^K by `cor4a`. |

These are derived from `kappa_eq` (and `cor4a`); the statements are those of the reports, with the O-term made explicit.

## Added in version 5: agreement as equality of the restricted trees

In the report, k caterpillars *agree* on a set S if they induce the same tree on S (as unrooted binary trees with the leaves named by the points). The statements of the file use `Agree π S` (all quartets of four distinct points of S are the same in all caterpillars). Version 5 proves that the two are equivalent.

| Theorem | Statement |
|---|---|
| `Trees.qt_determ`, `Trees.ueq_iff_qt` | Two trees with distinct leaves on the same set of leaves give the same unrooted binary tree (`UEq`) if and only if they have the same quartets on any four distinct leaves. |
| `Caterpillars.agree_iff_ueq` | For position functions `π i` that are injective on a nonempty set S: `Agree π S` holds if and only if for all i, j the caterpillar of `π i` on S, with the leaf for the point x renamed from `π i x` to `π j x`, and the caterpillar of `π j` on S are the same unrooted tree. |

**Trees.** The part `Trees` at the end of the file is taken from the Lean proof for AMR-2026-062 (version 6 of that file), with only the parts needed here. `Trees.BT` is the type of rooted binary trees with natural numbers at the leaves (`leaf a`, `node l r`), read as unrooted trees by suppressing the root; `WF` says that the leaves are distinct; `trip` is the rooted triple and `Qt` the quartet of the unrooted tree. `catS T` for a finite set T of natural numbers is the caterpillar (…((t_1, t_2), t_3)…, t_r) on the elements t_1 < ⋯ < t_r of T, the caterpillar in the order of ℕ (`catS_qt`: its quartets are those of that order). The caterpillar of the order `π i` on S is `catS (S.image (π i))`: its leaf `π i x` stands for the point x. The leaves are compared by renaming them with `π j ∘ invFunOn (π i) S`, which sends `π i x` to `π j x` (the hypothesis `[Nonempty α]` is needed only to write `invFunOn`; it holds when S is nonempty).

**Unrooted trees.** In the report two trees are the same unrooted tree if an isomorphism of the unrooted trees keeps the names of all leaves. `UEq X Y` is the equivalence relation generated by two steps: exchanging the two children of any vertices, anywhere in the tree (`Iso`), and moving the root of the whole tree to a neighbouring edge, `node (node X Y) Z` ~ `node X (node Y Z)` (used only at the root, never inside a subtree). This is the right notion in two steps. *Not too coarse:* each step gives the same unrooted tree with the same leaf names, so `UEq` identifies only such trees; in particular they have the same quartets (`ueq_qt`). *Not too fine:* two trees that are the same unrooted tree with the same leaf names have the same quartets, since a quartet ab\|cd is a property of the unrooted tree; by `qt_determ` they are related by `UEq`. `ueq_iff_qt` states both directions.

**The proof of `qt_determ`.** The root of both trees is moved next to a leaf c (`reroot`). Then the quartets ab\|dc are the rooted triples ab\|d of the rest (`qt_at_leaf`), and two rooted binary trees with the same rooted triples are isomorphic (`determ`, by induction: the root splits of the two trees agree, `split_eq`).

## Added in version 6: Theorem 1 with the definition of the report

| Theorem | Statement |
|---|---|
| `Caterpillars.agreeT_iff` | For position functions `π i` that are injective on S: `AgreeT π S ↔ Agree π S`. |
| `Caterpillars.kappaT_eq_kappa` | `kappaT K m = kappa K m` for all K, m. |
| `Caterpillars.kappaT_eq` | Theorem 1 with the definition of the report: for K ≥ 1 and m ≥ 4, `kappaT K m = (m - 3) ^ (2 ^ K - 1) * (m - 3 + 2 ^ (K + 1)) + 1`. |

`AgreeT π S` is the definition of agreement in the report, written out: for all i and j, caterpillar i on S, with its leaves renamed from `π i x` to `π j x`, and caterpillar j on S are the same unrooted tree (`UEq`), as on the right-hand side of `agree_iff_ueq`. For empty S it holds trivially. (The renaming uses `invFunOn`, which needs an element of the type; it is taken from S.) `kappaT K m` is defined as `kappa K m`, with `AgreeT` in place of `Agree`. Since the two numbers are equal, every statement about `kappa` in the file, for example Proposition 3 and the results of AMR-2026-055, holds for `kappaT` as well; they are not restated.

## Definitions

| Report | Lean |
|---|---|
| caterpillars given by linear orders π_1, …, π_k of the same n points | `π : Fin (K + 1) → α → ℕ`, each `π i` injective, `α` a finite type with n elements |
| reference order π_k | `π 0` |
| quartet x_p x_q \| x_r x_s for p < q < r < s | `Q (π i) a b c d`: a and b are both before or both after c and d |
| the caterpillars agree on S | `Agree π S`: every quartet of four distinct points of S is the same in all caterpillars; equivalent to the equality of the restricted trees by `agree_iff_ueq` (version 5) |
| type ε ∈ {1, −1}^(k−1) and x <_ε y | `ε : Fin K → Bool` and `lt' π ε x y` |
| m-configuration with groups K_1, …, K_(m−2) | `Grouped π m S G`: \|S\| = m, the values of `G` on S lie in 1, …, m − 2, no three points share a value, two points share a value only if it is 1 or m − 2, and each `π i` is increasing or decreasing in `G` on S |
| pattern σ : E → {L, H, M} | `σ : (Fin K → Bool) → Pat` |
| the orders on C satisfy σ | `∀ ε, SatOn π C ε (σ ε)` |
| j(σ) | `jc σ` |
| the labels A_ε(x) of Section 3 | `Lv π ε j x` (there are u ≠ u′ and a chain u, u′ <_ε c_3 <_ε … <_ε c_(j+3) = x) and the class value `cv π m ε x`, the number of j < m − 4 with `Lv π ε j x` |
| κ_k(m) | `kappa K m` (an `sInf`, see above); `kappaT K m` with agreement as in the report, equal to it (version 6) |

`Agree` uses quartets in place of the equality of the restricted trees. Version 5 proves that the two are the same (`agree_iff_ueq`, see "Added in version 5"); versions 1 to 4 took this from the standard fact that a binary tree is determined by its quartets, which is now proved (`Trees.qt_determ`). Lemma 5 of AMR-2026-055 (`lemma5`: for m ≥ 4, agreement on m points is the same as an m-configuration) is proved in the file from this definition.

## The proofs, and where they differ from the report

**Lemma 2, upper bound** (`wclaim`, `lemma2_upper`). The claim of Section 2 is proved with arbitrary weights: for weights wl, wh on the types, if at every full type no set A with wl(δ) + 1 points is δ-below a set B with wh(δ) + 1 points, then no A →_δ B exists for any prefix δ whose sizes exceed the summed weights. The induction is on the length of the prefix, downwards. The four sets A⁺, A⁻, B⁺, B⁻ are the first or last points of A and B in the order π_(i+1) (by rank). Instead of the points a, a′, b, b′ of the report the proof asks whether all of A⁺ precede all of B⁺; if not, a point of B⁺ precedes a point of A⁺, and the ranks give B⁻ before A⁻. With wl = [σ = L] and wh = [σ = H] this is Lemma 2. With wl = wh = 1 it is the upper bound for m = 4 (`upper4_config`), as in the remark of the report.

**Proposition 3, upper bound** (`upper060_config`). The classes are those of the formalization of AMR-2026-055: the class value `cv` counts the labels below m − 4, so the value 0 is A_ε = 1, the value m − 4 is "top" (A_ε = m − 2 or m − 1), and the values in between are the labels 3, …, m − 3. Each class satisfies its pattern (L by property 1, M by property 2, H by properties 2–4 of the report), so Lemma 2 bounds it by 1 + j. The total is computed by double counting, Σ_v (1 + #{ε : v_ε is 0 or m − 4}) = q^N + 2N q^(N−1) with N = 2^(k−1), and not by the sum over patterns with binomial coefficients.

**Lemma 2, lower bound** (`lemma2_lower`). The points are p_0, …, p_j as in the report, with explicit positions: p_0 in the middle, and p_t at distance t above or below it in each order, according to the letter of the type ε_t and the direction of the order.

**Proposition 3, lower bound** (`compose_good`, `lower_induct`, `lower060`). The lexicographic construction of the report is built one position of the words at a time. The invariant (`Good`) is stated for partial patterns ρ, with `none` at the types not yet used: injective orders that satisfy ρ at the used types and have no m-configuration. One step takes an unused type e and q = m − 3 blocks ordered in the type e: block 0 is an example for ρ with e ↦ L, block q − 1 for e ↦ H, and the q − 2 blocks in between for e ↦ M. A configuration of a type other than e lies in one block. For a configuration of type e the block numbers increase from group to group, strictly because of the obstructions at the end blocks (L in block 0, H in block q − 1, no pair of type e in the middle blocks), and q + 1 groups do not fit into q blocks (`core_strict`). This is the endpoint argument of the report. The start (all types used) is Lemma 2, lower bound, with the fact that orders satisfying a letter at every type have no m-configuration (`noconf_full`). The number of points satisfies N(r + 1) = 2 N_L(r) + (q − 2) N_M(r), which gives q^r (1 + j) + 2 r q^(r−1) for r unused types, and Bnd K m for r = 2^K.

**m = 4.** The report takes this case from the literature (Snir and Yuster) and notes how both bounds follow from the present argument and from Theorem 3 of AMR-2026-055. Here the upper bound is `upper4_config` and the lower bound is `theorem3`.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that only imports `Mathlib`. No Lake project is included. To check it:

1. Build Mathlib at the commit above, for example with `lake exe cache get` in a Mathlib checkout.
2. Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies: `.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`.
3. Run:

```
lean Kappa060.lean
```

It should print no errors, only warnings (unused simp arguments, deprecated names, linter suggestions) and the output of `#print axioms`. On an Apple M4 Max this took about 30 seconds and 7.0 GB of memory (version 6), most of it for loading Mathlib.

`SHA256SUMS` lists the checksums of the files in this folder.
