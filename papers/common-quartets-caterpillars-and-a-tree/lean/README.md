# Lean proof of Theorems 1 and 2: bounds for common subtrees of caterpillars and a tree

`P4.lean` is a Lean 4 proof of Theorem 1 of the report (`../paper.md`), with the lower bound that the report states after it, and of Theorem 2:

```
2^k + 2 ≤ P_k(4) ≤ 5 · 2^(k−2) + 1    for all k ≥ 2,
P_k(m) ≥ x_q + 1                       for all k ≥ 2 and m ≥ 4,
```

where q = 2^(k−2), x_1 = p_(m−1) and x_(j+1) = p_(m−3) x_j + 2 (p_i are the Pell numbers).

Version 1 of the file proved the upper bound of Theorem 1. Version 2 added the lower bound (the third part below), and version 3 adds Theorem 2 (the fourth part); the earlier parts are unchanged.

The file has no `sorry`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

## What is in the file

The file has four parts.

1. **The Lean file of AMR-2026-062, unchanged.** This is version 7 of `OneCat.lean` from the note on one caterpillar and one binary tree (`../../common-subtrees-caterpillars-and-a-tree/lean/`). It contains the definitions used here: trees, quartets, caterpillars, common agreement sets, and the number `P_k(m)`. It also contains the proofs that the quartet form of agreement is agreement as defined in the text (`agree_iff_induced`, `agreeAll_iff_induced`, `agreeT_iff`, `agreeAllT_iff`). That README explains these definitions; the main points are repeated below.
2. **The upper bound**, in the namespace `OneCat.P4`.
3. **The lower bound** (version 2). It has a part of the Lean file of AMR-2026-060 (version 6, `../../common-subtrees-of-caterpillars-exact/lean/`) in the namespace `Caterpillars`, copied without change, and the bridge to `PKnumT` in `OneCat.P4`. See "The lower bound" below.
4. **Theorem 2** (version 3), at the end, in the namespace `OneCat.T2` and the theorem `OneCat.P4.T2_lower`. See "Theorem 2" below.

| Theorem | Statement |
|---|---|
| `OneCat.P4.T2_lower` | Theorem 2: `T2.xs m (2 ^ K) + 1 ≤ PKnumT K m` for all K and m ≥ 4. `T2.xs m j` is x_j (with x_0 = 0). *Version 3.* |
| `OneCat.T2.claim` | The claim in the proof of Theorem 2: for distinct types, every common agreement set of the tree B_j and the orders has at most m − 1 leaves. *Version 3.* |
| `OneCat.P4.P4_bounds` | Theorem 1 with the lower bound: `2 ^ (K + 2) + 2 ≤ PKnumT K 4 ∧ PKnumT K 4 ≤ 5 * 2 ^ K + 1` for all K. *Version 2.* |
| `OneCat.P4.P4_lower` | The lower bound: `2 ^ (K + 2) + 2 ≤ PKnumT K 4`, that is, 2^k + 2 ≤ P_k(4). *Version 2.* |
| `Caterpillars.lower4` | k = K + 2 caterpillars on 2^k + 1 leaves that agree on no four leaves (from `Caterpillars.theorem3` of the file of AMR-2026-060 with m = 4). *Version 2.* |
| `OneCat.P4.P4_upper` | Theorem 1: `PKnumT K 4 ≤ 5 * 2 ^ K + 1` for all K. Here k = K + 2, so 2^(k−2) = 2^K. |
| `OneCat.P4.mem_PKset4` | The same as membership: `5 * 2 ^ K + 1 ∈ PKset K 4`. That is, any tree with at least 5 · 2^K + 1 leaves and K + 1 caterpillars on its leaves have a common agreement set of 4 leaves. |
| `OneCat.P4.lemma4` | Lemma 4: two disjoint sets with at least 2^j + 1 leaves each have subsets with at least two leaves each that are separated in all of j orders. |

## How the objects are read

The definitions are those of the file of AMR-2026-062.

**Trees.** A tree is a `BT`: a rooted binary tree with natural numbers at the leaves, with `T.WF` (distinct leaves). It is read as an unrooted binary tree by suppressing the root. `T.Qt a b c d` is the quartet ab\|cd of the unrooted tree.

**Caterpillars.** There are K + 1 caterpillars.
- The first one has the order of the natural numbers.
- The others have the orders given by maps `σ i : ℕ → ℕ` (`i : Fin K`) that are injective on the leaves of the tree.

By renaming the leaves this covers k − 1 arbitrary caterpillars and an arbitrary tree, as explained in the README of AMR-2026-062. The quartet of the caterpillar of the order `f` is `QcF f a b c d`, that is, f(a), f(b) are both smaller or both larger than f(c), f(d).

**Common agreement sets.** `AgreeAllT T σ S` says that the tree and all caterpillars induce the same unrooted tree on S. This is the definition in the report ("common induced subtree"). `PKnumT K m` is the least n such that any tree with at least n leaves and any K + 1 caterpillars on its leaves have a common agreement set of m leaves. It is equal to `PKnum K m`, which is defined with the quartet form (`PKnumT_eq_PKnum`). Since the set of such n is closed upwards, "at least n leaves" gives the same number as the definition in the report.

**Natural numbers.** The statements have no subtraction. In the proof, the subtractions of cardinalities (the leaves outside a subtree, `card_sdiff_of_subset`) are of subsets, so they are exact.

## The proof

The proof follows Section 2 of the report.

**Lemma 4** (`lemma4`) is proved by induction on the number of orders, with one order at a time (`halve`). For one order, `reach3` goes through the order until one of the sets has t + 1 leaves before the current position (`Nat.find`). At that point the other set has at most t leaves before it, because one position holds at most one leaf. `reach3` is stated for three disjoint sets; for two sets the third one is empty.

**Steps (i) to (iv).**
- *Step (i).* The edges of the unrooted tree are the rooted subtrees (`Sub Y T`). If a subtree and its complement both had at least 2q + 1 leaves (q = 2^K), then Lemma 4 for all K + 1 orders would give two leaves inside and two outside that are separated in all orders. Their quartet holds in the tree (`qt_of_sub`) and in all caterpillars, so the four leaves are a common agreement set (`exists_agree_of_sep`, `agreeAll4`).
- *Step (ii).* The vertex v is found by going down from the root into a child with more than 2q leaves, as long as there is one. The three parts at v = `node l r` are the leaves of l, the leaves of r, and the other leaves. If v were the root, the third part would be empty, and n ≤ 4q.
- *Steps (iii) and (iv)* are `reach3` for the three parts in the order of the natural numbers, followed by Lemma 4 for the K orders `σ i` (`finish`).
  - If the first part to reach q + 1 leaves is l or r, the quartet comes from that subtree.
  - If it is the third part, the quartet comes from the subtree v, read with the two pairs exchanged.

**Four leaves.** A set of four leaves {p, q, s, t} with pq\|st in the tree and in all caterpillars is a common agreement set (`agreeAll4`). For the tree and the first caterpillar this is `agS4'` of the file of AMR-2026-062. For the other caterpillars it is checked for all orderings of the four leaves.

## The lower bound (version 2)

The report takes the lower bound from the value of κ_k(4) for k caterpillars (Snir and Yuster, and AMR-2026-060): there are k caterpillars on 2^k + 1 leaves that agree on no four leaves, and a caterpillar is a binary tree.

**The caterpillars.** The namespace `Caterpillars` is the part of the Lean file of AMR-2026-060 (version 6) up to `theorem3`, the lower bound for κ_k(m) of AMR-2026-055. It is copied without change, except that the declarations that `theorem3` does not use are left out (the list is in the comment before it in the file), and so is the module comment at the beginning of that file. In it, caterpillars are injective position functions `π i : β → ℕ` on a finite type β, and `Agree π S` says that every quartet of four distinct points of S is the same in all of them; the quartet `Q (π i) a b c d` is the one of the order `π i`, as `QcF` above. `lower4` is `theorem3` for m = 4, where N_(2^(k−1)) = 5 + 2 (2^(k−1) − 2) = 2^k + 1 (`Nr4`).

**The bridge** (`P4_lower`). Given the k = K + 2 caterpillars π 0, …, π (K + 1) of `lower4`:
- the leaf x gets the label π 0 x, so the first caterpillar of `PKnumT` (the order of ℕ) is π 0;
- the maps σ i send the label of x to π (i + 1) x, for i < K;
- the tree is the caterpillar of the last order π (K + 1) (`catS` of the file of AMR-2026-062), with the leaves renamed to the labels.

A common agreement set of four leaves would give four points on which all k caterpillars have the same quartets (`AgreeAll`, through `PKnumT_eq_PKnum`), which `lower4` excludes. So 2^k + 1 is not in the set that defines `PKnum`, and neither is any smaller number, as the set is closed upwards.

**Natural numbers.** `Nr` and the copied part use subtractions such as m − 3 and 2^K − 2; for m = 4 and K ≥ 1 they are exact. The statement of `P4_lower` has no subtraction.

## Theorem 2 (version 3)

The proof follows Section 4 of the report. The comment before the namespace `OneCat.T2` in the file explains the objects.

**The trees.** T_0 and B_1 are the trees of AMR-2026-062, Theorem 1, for r = m − 4 and r = m − 2 (`lower_bound` there), with the leaves renamed to 0, 1, 2, … (`base_tree`). One level of the construction (`wT`) is the rooted tree ((z, T_0), z′) in which each leaf c of T_0 is replaced by a copy of the tree of the inner levels. The leaves are numbered so that the order of the natural numbers is the lexicographic order of the words of the report, with z as the coordinate −1 and z′ as the coordinate n_0 = p_(m−3): z = 0, the leaf y of the copy at c is 1 + c·N + y (N the number of leaves of the inner tree), and z′ = n_0 N + 1. So the number of leaves is n_0 N + 2, and after j levels it is x_j (`gN_eq`).

**The orders.** A type is `e : Fin K → Bool`, one direction for each of the K orders `σ i` other than the first one. The first caterpillar has the order of the natural numbers, which is increasing at every level, so the types are the vectors in {1, −1}^(k−1) with first component 1 of the report. At a level of type e the order `σ i` compares the coordinate in the direction `e i` and the rest by the inner order (`wS`). The 2^K types are used once each (the list `univ.toList`).

**The claim** (`claim`, by induction on the number of levels, with one level in `step`) follows the report: if all leaves are in one copy, the induction hypothesis applies to the copy; otherwise (1) two leaves with the same coordinate are at the smallest or the largest coordinate, (2) no three leaves have the same coordinate, (3) at most m − 3 coordinates are leaves of T_0, and the count gives at most m − 1 leaves. In (2) the report compares the leaves at the first level at which they differ; the file uses instead that two leaves of one copy are ordered as in one of the types of the inner levels (`g_props`), which differ from the type of the outer level.

**Natural numbers.** The statement of `T2_lower` uses m − 1 and m − 3 in `T2.xs`; for m ≥ 4 they are exact. In the proof, the subtractions z − 1 are taken only for leaves z ≠ 0.

## Not in the file

- Theorem 3, P_4(4) = 19, which rests on a computation.
- The comparison of the lower bounds, and the computations of the report.

The file was written by Claude and compiled by Claude. It was not reviewed.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that only imports `Mathlib`. No Lake project is included. To check it:

1. Build Mathlib at the commit above, for example with `lake exe cache get` in a Mathlib checkout.
2. Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies: `.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`.
3. Run:

```
lean P4.lean
```

It should print no errors, only warnings (unused simp arguments, deprecated names, linter suggestions) and the output of `#print axioms`. On an Apple M4 Max this took about 21 seconds and 4.4 GB of memory, most of it for loading Mathlib.

`SHA256SUMS` lists the checksums of the files in this folder.
