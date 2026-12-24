# Lean proof of Lemma 5, Theorems 2 and 3, the lower bound of Theorem 1, and the recursion of Corollary 4(b)

`Caterpillars.lean` is a Lean 4 proof of the following results of the report (`../paper.md`):

- Lemma 5;
- the upper bound of Theorem 2;
- Proposition 8, which is the lower bound of Theorem 1;
- the lower bound of Theorem 3;
- the recursion behind Corollary 4(b).

It has no `sorry`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file). The new version of the file adds, at its end, the proof that the quartet form of agreement used in all statements is the equality of the restricted trees (`agree_iff_ueq`; see "Agreement as equality of the restricted trees"), so that the statements are those of the report.

## What is proved

| Theorem | Statement |
|---|---|
| `Caterpillars.lemma5` | Lemma 5: for m ≥ 4 and a set `S` of m points, `Agree π S` holds if and only if `S` is an m-configuration (`∃ G, Grouped π m S G`). The two directions are `agree_of_grouped` and `grouped_of_agree`. |
| `Caterpillars.kappa_upper` | Theorem 2: let k = K + 1 caterpillars be given by injective position functions `π i` on a finite set of more than `2^(K+1) (m-3)^(2^K)` points, with m ≥ 5. Then there is a set `S` of m points on which they agree (`Agree π S`). `kappa_upper_config` states the same with an m-configuration as the conclusion. |
| `Caterpillars.prop8` | Proposition 8: for t ≥ 3, the two caterpillars of Section 4 live on the t² − 4 cells of the t × t grid without its corners and agree on no set of t + 1 cells. So κ_2(m) > (m − 1)² − 4 for m ≥ 4, the lower bound of Theorem 1. |
| `Caterpillars.forces_sq` | The recursion of Corollary 4(b): suppose any K + 1 caterpillars on more than B leaves agree on some m ≥ 4 leaves (`Forces K m B`). Then any K + 2 caterpillars on more than B² leaves agree on some m leaves. `forces_pow` iterates it: from `Forces 1 m B` it gives `Forces (j+1) m (B^(2^j))`. `erdos_szekeres` is the finite theorem of Erdős and Szekeres used in the proof. |
| `Caterpillars.theorem3` | Theorem 3: for k = K + 1 ≥ 2 and m ≥ 4 there are k caterpillars on `Nr m (2^K - 2)` points that agree on no set of m points. `Nr m r` is N_(2+r) of the report: N_2 = (m − 3)(m + 1), N_(j+1) = (m − 3) N_j + 2. |

How the bounds are stated:

- "κ_k(m) ≤ B + 1" means that every k caterpillars on more than B points agree on some m points.
- "κ_k(m) > N" means that there are k caterpillars on N points that agree on no m points.

Theorem 2 is proved for all k ≥ 1, while the report states it for k ≥ 2. All bounds are statements about natural numbers. The subtractions m − 3, t² − 4 and 2^K − 2 are not truncated under the hypotheses.

The upper bound of Theorem 1 (Section 3, which uses Greene's theorem) is not formalized. So Corollary 4(b) itself, κ_k(m) ≤ ((m − 3)(m + 1))^(2^(k−2)) + 1, is proved only up to this input: `forces_pow` gives it from `Forces 1 m ((m-3)*(m+1))`, which is the upper bound of Theorem 1. Corollary 4(a) is not formalized in this file.

*Added in versions 4 and 5 of the report:* the Lean file of AMR-2026-060 ([README](../../common-subtrees-of-caterpillars-exact/lean/README.md)) proves the exact value of κ_k(m) in another way and derives from it Theorems 1, 2 and 3, Corollary 4 and the limit of log log κ_k(m) − k. Section 9 of the report has the details.

## Agreement as equality of the restricted trees (added)

In the report, k caterpillars *agree* on a set S if they induce the same tree on S (as unrooted binary trees with the leaves named by the points). The statements of the file use `Agree π S` (all quartets of four distinct points of S are the same in all caterpillars). The added last part of the file proves that the two are equivalent.

| Theorem | Statement |
|---|---|
| `Trees.qt_determ`, `Trees.ueq_iff_qt` | Two trees with distinct leaves on the same set of leaves give the same unrooted binary tree (`UEq`) if and only if they have the same quartets on any four distinct leaves. |
| `Caterpillars.agree_iff_ueq` | For position functions `π i` that are injective on a nonempty set S: `Agree π S` holds if and only if for all i, j the caterpillar of `π i` on S, with the leaf for the point x renamed from `π i x` to `π j x`, and the caterpillar of `π j` on S are the same unrooted tree. |

**Trees.** The part `Trees` at the end of the file is taken from the Lean proof for AMR-2026-062 (version 6 of that file), with only the parts needed here. `Trees.BT` is the type of rooted binary trees with natural numbers at the leaves (`leaf a`, `node l r`), read as unrooted trees by suppressing the root; `WF` says that the leaves are distinct; `trip` is the rooted triple and `Qt` the quartet of the unrooted tree. `catS T` for a finite set T of natural numbers is the caterpillar (…((t_1, t_2), t_3)…, t_r) on the elements t_1 < ⋯ < t_r of T, the caterpillar in the order of ℕ (`catS_qt`: its quartets are those of that order). The caterpillar of the order `π i` on S is `catS (S.image (π i))`: its leaf `π i x` stands for the point x. The leaves are compared by renaming them with `π j ∘ invFunOn (π i) S`, which sends `π i x` to `π j x` (the hypothesis `[Nonempty α]` is needed only to write `invFunOn`; it holds when S is nonempty).

**Unrooted trees.** In the report two trees are the same unrooted tree if an isomorphism of the unrooted trees keeps the names of all leaves. `UEq X Y` is the equivalence relation generated by two steps: exchanging the two children of any vertices, anywhere in the tree (`Iso`), and moving the root of the whole tree to a neighbouring edge, `node (node X Y) Z` ~ `node X (node Y Z)` (used only at the root, never inside a subtree). This is the right notion in two steps. *Not too coarse:* each step gives the same unrooted tree with the same leaf names, so `UEq` identifies only such trees; in particular they have the same quartets (`ueq_qt`). *Not too fine:* two trees that are the same unrooted tree with the same leaf names have the same quartets, since a quartet ab\|cd is a property of the unrooted tree; by `qt_determ` they are related by `UEq`. `ueq_iff_qt` states both directions.

**The proof of `qt_determ`.** The root of both trees is moved next to a leaf c (`reroot`). Then the quartets ab\|dc are the rooted triples ab\|d of the rest (`qt_at_leaf`), and two rooted binary trees with the same rooted triples are isomorphic (`determ`, by induction: the root splits of the two trees agree, `split_eq`).

## Definitions

| Report (Sections 1, 2 and 4) | Lean |
|---|---|
| caterpillars given by linear orders π_1, …, π_k of the same n points | `π : Fin (K + 1) → α → ℕ`, each `π i` injective, `α` a finite type with n elements |
| reference order π_k | `π 0` |
| quartet x_p x_q \| x_r x_s for p < q < r < s | `Q (π i) a b c d`: a and b are both before or both after c and d |
| the caterpillars agree on S | `Agree π S`: every quartet of four distinct points of S is the same in all caterpillars; equivalent to the equality of the restricted trees by `agree_iff_ueq` |
| type ε ∈ {1, −1}^(k−1) and x <_ε y | `ε : Fin K → Bool` and `lt' π ε x y` |
| m-configuration with groups K_1, …, K_(m−2) | `Grouped π m S G`: \|S\| = m, the values of `G` on S lie in 1, …, m − 2, no three points share a value, two points share a value only if it is 1 or m − 2, and each `π i` is increasing or decreasing in `G` on S |
| the grid of Section 4 without the corners | `Pt t`, the cells `(a, b)` of `gridF t` |
| π_2 (by a + b) and π_1 (by a − b), with the exchanges | `pg t 0` and `pg t 1`, with the tie-breaks `tb0` and `tb1` |
| the blocks B_1, …, B_(m−1) of the proof of Theorem 3 | `Blk m α = Bool ⊕ (Fin (m - 3) × α)` with block numbers `bn` and the new orders `piB m π ε` |

`Agree` uses quartets in place of the equality of the restricted trees. The two are the same by `agree_iff_ueq` (see "Agreement as equality of the restricted trees"); the earlier versions of the file took this from the standard fact that a binary tree is determined by its quartets, which is now proved (`Trees.qt_determ`).

In `Grouped` the groups are the sets of points with the same value of `G`. Since \|S\| = m and there are m − 2 values, the groups have the sizes 2, 1, …, 1, 2. A configuration in the report is ordered by π_k. Here each order is only required to be monotone in `G`, which is the same after reversing `G` if necessary.

In Section 4, two cells of the same line are exchanged when both are present. `tb0` and `tb1` write this condition as explicit inequalities. The lemmas `tb0_spec` and `tb1_spec` show that, for every cell of the grid, these are the same as the literal rule "both cells are in the grid".

Examples at the end of the file, checked by `decide`, test the definitions:

- two caterpillars on four points with different quartets do not agree;
- reversal and the exchanges inside the two cherries do not change a caterpillar;
- `Nr` gives κ_3(5) ≥ 55 and κ_3(4) ≥ 10, as in the report.

## The proofs

**Lemma 5.** The report proves it through the description of a caterpillar by its order, up to reversal and the exchanges in the two cherries. Here the proof is direct.

- `agree_of_grouped`: if an order is increasing or decreasing in the groups, its quartets are those of the groups (`quartet_iff`).
- `grouped_of_agree`: the groups are taken from the ranks in the reference order. The ranks 0, 1 form the first group, the ranks m − 2, m − 1 the last one, and every other rank is a group of one point.
  - For each other order, take two pairs a, b and a′, b′, each with a in an earlier group than b. Both pairs have the same direction.
  - If a′ = a, use the quartet {a, x} | {b, b′} with x in the first group.
  - If b′ = b, use the quartet {a, a′} | {b, y} with y in the last group.
  - In general, combine two such steps.

**Theorem 2** follows Section 5.

- The value A_ε(x) is represented by the predicate `Lv π ε j x`: there are u ≠ u′ and a chain u, u′ <_ε c_3 <_ε … <_ε c_(j+3) = x.
- The class value is the number of j < m − 4 with `Lv π ε j x` (`cv`). This identifies the values m − 2 and m − 1 of the report and leaves m − 3 values.
- A chain with `Lv π ε (m-5) x` and two points y ≠ y′ above x gives an m-configuration (`config`, property 3 of the report).
- In a class of s points, the pairs of each type number at most s − 1 (`pred_count`, `succ_count`).
- The pairs of all 2^(k−1) types together are the s(s − 1)/2 pairs ordered by the reference order (`type_sum`, `halves`). So s ≤ 2^k.

**Proposition 8** follows Section 4, with one change in the case analysis. First, Lemma 5 turns agreement into a configuration, and the configuration is reversed if necessary so that it is increasing in π_2. In the increasing type the row a increases from group to group, and in the decreasing type the column b does (`inc_a`, `dec_b`).

The report uses the symmetry a ↦ t + 1 − a (or b ↦ t + 1 − b) to assume that the first group lies in one row (or column). Here the proof (`core`) splits into two cases instead:

1. The second group has a point with value at most 2. Then the first group consists of two points with value 1, and the local facts `inc_row` and `dec_col` about the rows (or columns) 1, 2 give a contradiction.
2. Otherwise, by induction, the last group consists of two points with value t. This is impossible for t = 3. For t ≥ 4 it contradicts the same local facts for the rows (or columns) t − 1, t.

**Theorem 3** follows Section 5.

- `block_step` is one step of the construction: blocks B_1 and B_(m−1) are single points and m − 3 blocks are copies.
- Pairs in different blocks have the new type ε (`lt'_diff`), and pairs in the same copy keep their old type (`lt'_copy`).
- Suppose there is an m-configuration. If its type is not ε, all its points lie in one block. That block must be a copy, and the configuration then gives one in the old example. If its type is ε, the block numbers increase from group to group, and the count of the report gives a contradiction (`core_blocks`).
- The induction (`induct`) starts from Proposition 8 with π_1 and π_k as in the report. The types that do not occur at the start are those with ε_i = −1 for some i ≥ 2. There are 2^(k−1) − 2 of them (`card_M0`), and each step uses one.

**Corollary 4(b), the recursion** follows the proof in Section 5. Among more than B² points there are B + 1 on which the last order is equal or reverse to the first one (`erdos_szekeres`, proved here by the usual pigeonhole argument with the longest increasing and decreasing chains). On these points the other K + 1 orders have an m-configuration, and the last order is monotone in its groups as well.

The file also contains Theorem 1 of the companion report AMR-2026-053 (`amr053_theorem1`, `Nr_ge`, `restrict_noagree`), which follows from Theorem 3 here.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that only imports `Mathlib`. No Lake project is included. To check it:

1. Build Mathlib at the commit above, for example with `lake exe cache get` in a Mathlib checkout.
2. Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies: `.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`.
3. Run:

```
lean Caterpillars.lean
```

It should print no errors, only warnings (unused simp arguments, deprecated names) and the output of `#print axioms`. On an Apple M4 Max this took about 26 seconds and 6.9 GB of memory (with the added part), most of it for loading Mathlib.

`SHA256SUMS` lists the checksums of the files in this folder.
