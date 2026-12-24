# Lean proof of Theorem 1: the upper bound for a common quartet

`P4.lean` is a Lean 4 proof of Theorem 1 of the report (`../paper.md`):

```
P_k(4) ≤ 5 · 2^(k−2) + 1    for all k ≥ 2.
```

The file has no `sorry`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

## What is in the file

The file has two parts.

1. **The Lean file of AMR-2026-062, unchanged.** This is version 7 of `OneCat.lean` from the note on one caterpillar and one binary tree (`../../common-subtrees-caterpillars-and-a-tree/lean/`). It contains the definitions used here: trees, quartets, caterpillars, common agreement sets, and the number `P_k(m)`. It also contains the proofs that the quartet form of agreement is agreement as defined in the text (`agree_iff_induced`, `agreeAll_iff_induced`, `agreeT_iff`, `agreeAllT_iff`). That README explains these definitions; the main points are repeated below.
2. **The new part**, at the end, in the namespace `OneCat.P4`.

| Theorem | Statement |
|---|---|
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

**Natural numbers.** The statement has no subtraction. In the proof, the subtractions of cardinalities (the leaves outside a subtree, `card_sdiff_of_subset`) are of subsets, so they are exact.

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

## Not in the file

- The lower bound 2^k + 2 ≤ P_k(4). The report takes it from the value of κ_k(4) for k caterpillars (Snir and Yuster, and AMR-2026-060).
- Theorem 2, the lower bound for general m.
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

It should print no errors, only warnings (unused simp arguments, deprecated names, linter suggestions) and the output of `#print axioms`. On an Apple M4 Max this took about 15 seconds and 3.7 GB of memory, most of it for loading Mathlib.

`SHA256SUMS` lists the checksums of the files in this folder.
