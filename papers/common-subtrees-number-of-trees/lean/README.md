# Lean proof of Theorem 1

`Caterpillars.lean` is a Lean 4 proof of Theorem 1 of the report (`../paper.md`). For k ≥ 2 and m ≥ 4 there are k caterpillars on (m − 3)^(2^(k−1)) leaves that agree on no set of m leaves, so M_k(m) > (m − 3)^(2^(k−1)). It has no `sorry`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file). The third version of the file added, at its end, the proof that the quartet form of agreement used in all statements is the equality of the restricted trees (`agree_iff_ueq`; see "Agreement as equality of the restricted trees"), so that the statements are those of the report. The fourth version adds Theorem 1 stated with agreement as defined in the report (`amr053_theorem1T`; see "Theorem 1 with the definition of the report").

## What is proved

| Theorem | Statement |
|---|---|
| `Caterpillars.amr053_theorem1` | For k = K + 1 ≥ 2 and m ≥ 4 there are k caterpillars, given by injective position functions `π i` on a finite type with `(m-3)^(2^K)` elements, that agree on no set of m leaves. |
| `Caterpillars.amr053_theorem1T` | The same with agreement as defined in the report (`AgreeT`): the k caterpillars induce the same unrooted tree on no set of m leaves. *Added in the fourth version of the file.* |

The report states Theorem 1 for m ≥ 5; the proof here also covers m = 4. The bound M_k(m) > N follows because a common induced subtree of the caterpillars would be one for these k trees. The subtraction m − 3 is a subtraction of natural numbers and is not truncated for m ≥ 4.

Theorem 1 for the number M_k(m) itself and the lower bounds of Corollary 3 (version 5 of the report), and Lemma 6, Proposition 7, Theorem 2 and the upper bound of Corollary 3(b) (version 6), are proved in the folder `Mk`, with its own README; `Caterpillars.lean` is unchanged in versions 5 and 6.

## Definitions

| Report (Sections 1 and 2) | Lean |
|---|---|
| caterpillars with orders π_1, …, π_k of the same leaves | `π : Fin (K + 1) → α → ℕ`, each `π i` injective, `α` a finite type |
| quartet x_p x_q \| x_r x_s for p < q < r < s | `Q (π i) a b c d`: a and b are both before or both after c and d |
| the trees agree on a set Y | `Agree π Y`: every quartet of four distinct leaves of Y is the same in all caterpillars; equivalent to the equality of the induced trees by `agree_iff_ueq` |

`Agree` uses quartets in place of the equality of the induced trees. The two are the same by `agree_iff_ueq` (see "Agreement as equality of the restricted trees"); the earlier version of the file took this from the standard fact that a binary tree is determined by its quartets, which is now proved (`Trees.qt_determ`). A test by `decide` at the end of the file checks two small cases. Two caterpillars on four leaves with different quartets do not agree. Reversal and the exchanges in the two cherries do not change a caterpillar.

## Agreement as equality of the restricted trees (added)

In the report, k caterpillars *agree* on a set S if they induce the same tree on S (as unrooted binary trees with the leaves named by the points). The statements of the file use `Agree π S` (all quartets of four distinct points of S are the same in all caterpillars). The added last part of the file proves that the two are equivalent.

| Theorem | Statement |
|---|---|
| `Trees.qt_determ`, `Trees.ueq_iff_qt` | Two trees with distinct leaves on the same set of leaves give the same unrooted binary tree (`UEq`) if and only if they have the same quartets on any four distinct leaves. |
| `Caterpillars.agree_iff_ueq` | For position functions `π i` that are injective on a nonempty set S: `Agree π S` holds if and only if for all i, j the caterpillar of `π i` on S, with the leaf for the point x renamed from `π i x` to `π j x`, and the caterpillar of `π j` on S are the same unrooted tree. |

**Trees.** The part `Trees` at the end of the file is taken from the Lean proof for AMR-2026-062 (version 6 of that file), with only the parts needed here. `Trees.BT` is the type of rooted binary trees with natural numbers at the leaves (`leaf a`, `node l r`), read as unrooted trees by suppressing the root; `WF` says that the leaves are distinct; `trip` is the rooted triple and `Qt` the quartet of the unrooted tree. `catS T` for a finite set T of natural numbers is the caterpillar (…((t_1, t_2), t_3)…, t_r) on the elements t_1 < ⋯ < t_r of T, the caterpillar in the order of ℕ (`catS_qt`: its quartets are those of that order). The caterpillar of the order `π i` on S is `catS (S.image (π i))`: its leaf `π i x` stands for the point x. The leaves are compared by renaming them with `π j ∘ invFunOn (π i) S`, which sends `π i x` to `π j x` (the hypothesis `[Nonempty α]` is needed only to write `invFunOn`; it holds when S is nonempty).

**Unrooted trees.** In the report two trees are the same unrooted tree if an isomorphism of the unrooted trees keeps the names of all leaves. `UEq X Y` is the equivalence relation generated by two steps: exchanging the two children of any vertices, anywhere in the tree (`Iso`), and moving the root of the whole tree to a neighbouring edge, `node (node X Y) Z` ~ `node X (node Y Z)` (used only at the root, never inside a subtree). This is the right notion in two steps. *Not too coarse:* each step gives the same unrooted tree with the same leaf names, so `UEq` identifies only such trees; in particular they have the same quartets (`ueq_qt`). *Not too fine:* two trees that are the same unrooted tree with the same leaf names have the same quartets, since a quartet ab\|cd is a property of the unrooted tree; by `qt_determ` they are related by `UEq`. `ueq_iff_qt` states both directions.

**The proof of `qt_determ`.** The root of both trees is moved next to a leaf c (`reroot`). Then the quartets ab\|dc are the rooted triples ab\|d of the rest (`qt_at_leaf`), and two rooted binary trees with the same rooted triples are isomorphic (`determ`, by induction: the root splits of the two trees agree, `split_eq`).

## Theorem 1 with the definition of the report (added in the fourth version)

`AgreeT π S` is the definition of agreement in the report, written out: for all i and j, caterpillar i on S, with its leaves renamed from `π i x` to `π j x`, and caterpillar j on S are the same unrooted tree (`UEq`), as on the right-hand side of `agree_iff_ueq`. For empty S it holds trivially. (The renaming uses `invFunOn`, which needs an element of the type; it is taken from S.) `agreeT_iff` says that `AgreeT π S ↔ Agree π S` when the `π i` are injective on S, and `amr053_theorem1T` is `amr053_theorem1` with `¬ AgreeT π S` in place of `¬ Agree π S`.

## The proof: a different route

The report proves Theorem 1 with Lemma 4 (agreement on m leaves gives m − 2 leaves on which any two orders are equal or reverse) and the extremal example of Lemma 5 (words of length 2^(k−1) over q = m − 3 letters). **The Lean proof does not use Lemmas 4 and 5.** It uses the companion report AMR-2026-055 (*Common induced subtrees of several caterpillars*), whose results are formalized in the same file:

- `lemma5`: the caterpillars agree on m ≥ 4 leaves exactly when the leaves form an m-configuration (Lemma 5 of AMR-2026-055).
- `prop8` and `theorem3`: k caterpillars on N_(2^(k−1)) leaves that agree on no m leaves, where N_2 = (m − 3)(m + 1) and N_(j+1) = (m − 3) N_j + 2 (Proposition 8 and Theorem 3 of AMR-2026-055).
- `Nr_ge`: N_(2^(k−1)) ≥ (m − 3)^(2^(k−1)−1) (m + 1) ≥ (m − 3)^(2^(k−1)).
- `restrict_noagree`: restricting the caterpillars to (m − 3)^(2^(k−1)) of these leaves keeps the property.

The file also contains the upper bound of Theorem 2 of AMR-2026-055 (`kappa_upper`), which is not needed here. Its README in the folder of that report describes these proofs.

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

It should print no errors, only warnings (unused simp arguments, deprecated names) and the output of `#print axioms`. On an Apple M4 Max this took about 24 seconds and 6.9 GB of memory (with the added part), most of it for loading Mathlib.

`SHA256SUMS` lists the checksums of the files in this folder.
