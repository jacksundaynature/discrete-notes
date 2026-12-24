# Lean proof of the recursive lower bound for universal binary trees

`UBT.lean` is a Lean 4 proof of Theorem 1 of the report on the size of a smallest universal binary tree, together with Lemma 2. It shows

- u(n) ≥ 1 + ∑_{s=2}^{n} u(⌊n/s⌋) for n ≥ 1, and
- u(n) ≥ F(n) for every n, where F(n) = ∑_{m≤n} H(m) and H(m) is the number of ordered factorizations of m.

The file also proves that F satisfies the recursion (1) of the report, that n-universal trees exist, and that the definition of induced binary subtrees used in the proofs is the one of the report.

The rest of the report is not formalized: Lemma 1 (the agreement of b(n) and u(n)), Theorems 2 and 3, Section 5 onward, and all computations.

The file has no `sorry`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

## Definitions and their counterparts in the report

Trees are rooted binary trees with leaves labelled by natural numbers: `BT` with the constructors `leaf a` and `node l r`. `T.WF` says that the leaves are distinct. A tree of the report has no labels; every n-leaf binary tree can be labelled by distinct natural numbers, and the definitions below allow any renaming of the leaves, so "every n-leaf binary tree" is "every `S` with `S.WF` and n leaves".

| Report (Sections 1 and 3) | Lean |
|---|---|
| rooted binary tree; the children are not ordered | `BT` with `WF`; the order of the children plays no role in `Induced`, `Iso` and `trip` |
| the tree obtained from the smallest subtree of T containing the leaves in A by suppressing the vertices with one child | `T.prune A` (removes the other leaves and suppresses the vertices left with one child) |
| S is an induced binary subtree of T | `Induced S T`: there is an injective map f of the leaves of S into the leaves of T such that `S.map f` (S with its leaves renamed by f) is isomorphic (`Iso`) to `T.prune (f(leaves of S))` |
| isomorphism of rooted trees with unordered children | `Iso`: `leaf a ≅ leaf a`, and `node l r ≅ node l' r'` if `l ≅ l'` and `r ≅ r'`, or `l ≅ r'` and `r ≅ l'` |
| (used in the proofs) | `Emb S T`: an injective map f of the leaves of S into the leaves of T with `S.trip a b c ↔ T.trip (f a) (f b) (f c)` for distinct leaves a, b, c of S. `trip T y z w` is the rooted triple yz\|w (the last common ancestor of y, z is strictly below that of y, z, w) |
| T is n-universal | `Univ n T`: `T.WF` and `Emb S T` for every `S` with `S.WF` and n leaves |
| u(n) | `u n`: the `sInf` of the numbers of leaves of n-universal trees |
| height of a vertex | `height` (of the subtree below it) |
| N_h(T), the number of vertices of height h | `(reps h T).card`: `reps h T` contains, for every vertex of height h, the leftmost leaf below it |
| H(m), the number of ordered factorizations of m into factors at least 2, H(1) = 1 | `H m`, defined by H(1) = 1 and H(m) = ∑ H(d) over the divisors d < m of m (the last factor is m/d ≥ 2); H(0) = 0 |
| F(n) | `F n`, defined by the recursion (1): F(0) = 0 and F(n) = 1 + ∑_{s=2}^{n} F(⌊n/s⌋) for n ≥ 1. `F_eq_sum_H` shows F(n) = ∑_{m=1}^{n} H(m) |

`induced_iff` shows that `Induced S T` and `Emb S T` are equivalent, so `Univ n T` is n-universality in the sense of the report (`univ_iff`) and `u n` is the u(n) of the report (`u_eq_induced`). The key step is `determ`: two rooted binary trees on the same leaves with the same rooted triples of distinct leaves are isomorphic.

### The definition of Section 1, step by step

Section 1 of the report says: S is an induced binary subtree of T if S is obtained from the smallest subtree of T containing some set of leaves of T by suppressing the vertices with one child. In Lean this reads as follows.

1. *Some set of leaves of T.* The set is the image A = f(leaves of S) of an injective map f into the leaves of T. The map f records which leaf of T plays the part of which leaf of S; it is needed only because the Lean trees carry labels.
2. *The smallest subtree containing A, with the vertices with one child suppressed.* This is `T.prune A`, defined by recursion on T: a leaf in A is kept, a leaf outside A is removed, a subtree with no leaf in A is removed, and a vertex with exactly one remaining child is replaced by that child. The vertices above the last common ancestor of A have one remaining child, so they are removed too, and the root of `T.prune A` is the last common ancestor of A. So `T.prune A` is the smallest subtree containing A, with the vertices with one child suppressed. (`prune_some` shows that its leaves are A and that its rooted triples are those of T.)
3. *S is obtained.* "Obtained" means equal as unlabelled rooted trees with unordered children. With labels this is `Iso (S.map f) (T.prune A)`: after renaming the leaves of S by f, the two trees are equal up to swapping the two children of any vertices.
4. *T contains every n-leaf binary tree in this sense.* `T.WF` and `Induced S T` for every `S` with `S.WF` and n leaves (`univ_iff`). An unlabelled n-leaf tree has labellings by distinct natural numbers, and `Induced` does not depend on the labelling chosen, since f is arbitrary.

The trees in this file are rooted. The root of `BT` is the root of the tree in the report, and only rooted triples are used.

### Difference from the reading of the Lean proof for the report on one caterpillar and one binary tree (AMR-2026-062)

The first part of `UBT.lean` (the type `BT`, `WF`, rooted triples, quartets, rooted subtrees `Sub` and `prune`) is copied from the Lean proof for AMR-2026-062. Its comment at the top says that `BT` is read as an unrooted tree by suppressing the root. That reading belongs to Theorem 1 of AMR-2026-062, which is about unrooted trees. Here `BT` is always read as a rooted tree, as in Theorems 9 and 10 of AMR-2026-062. The quartets `Qt`, `Qc` and the agreement sets of that first part are not used here.

The two proofs also treat "the same restricted tree" differently. In the Lean proof for AMR-2026-062, two restrictions of trees to a set of leaves are compared by their quartets (`AgreeCT`), and the equality of the restricted trees rests on the standard fact that an unrooted binary tree is determined by its quartets. That fact was not proved there when this file was written; it is proved there since version 6 of that file, in version 5 of AMR-2026-062 (`qt_determ`, with `agree_iff_induced`). Here the corresponding fact for rooted trees and rooted triples is proved (`determ`), and the statements use the definition of the report itself (`Induced`, with `prune` and `Iso`) through `induced_iff`. No unproved fact about trees is used.

### F and H

The recursion (1) is the definition of `F` in Lean. The report derives (1) from F(n) = ∑_{m≤n} H(m) by splitting off the first factor; Lean goes the other way and proves F(n) = ∑_{m=1}^{n} H(m) from (1) (`F_eq_sum_H`), by counting the pairs (s, d) with s ≥ 2 and d·s ≤ n in two ways (`double_sum`). The arguments ⌊n/s⌋ are natural-number divisions.

`H` is defined by H(1) = 1 and H(m) = ∑_{d ∣ m, d < m} H(d) for m ≥ 2 (`H_eq`): an ordered factorization of m ≥ 2 into factors at least 2 is an ordered factorization of a proper divisor d (empty for d = 1) followed by the last factor m/d ≥ 2. This is the usual recursion for A074206. Lean does not define ordered factorizations as lists of factors, so the step from this recursion to the count of factorizations is the one-line argument just given, not a Lean proof. Theorem 1 does not depend on it: `F_le_u` is stated with `F` defined by (1).

## What is proved

| Lean | Statement |
|---|---|
| `OneCat.lemma2_u` | **Lemma 2.** If T is n-universal and 0 ≤ h ≤ n − 1 (written `h + 1 ≤ n`), then N_h(T) ≥ u(⌊n/(h+1)⌋). |
| `OneCat.lemma2` | The core of Lemma 2: if T is n-universal, h ≥ 1 and k(h+1) ≤ n, every tree R with k leaves is induced by leaves of T that represent vertices of height h (`reps h T`). |
| `OneCat.key` | For 1 ≤ h ≤ n − 1, the tree induced on `reps h T` is ⌊n/(h+1)⌋-universal and has N_h(T) leaves. |
| `OneCat.u_rec` | **Theorem 1.** For n ≥ 1: 1 + ∑_{s=2}^{n} u(⌊n/s⌋) ≤ u(n). |
| `OneCat.F_le` | Every n-universal tree has at least F(n) leaves (n ≥ 1). |
| `OneCat.F_le_u` | **Theorem 1, second part.** F(n) ≤ u(n) for all n. |
| `OneCat.F_eq` | The recursion (1): F(n) = 1 + ∑_{s=2}^{n} F(⌊n/s⌋) for n ≥ 1. |
| `OneCat.F_eq_sum_H` | F(n) = ∑_{m=1}^{n} H(m). |
| `OneCat.sum_H_le_u` | ∑_{m=1}^{n} H(m) ≤ u(n). |
| `OneCat.univ_full` | The complete binary tree of depth n − 1 is n-universal (n ≥ 1). So the `sInf` in `u n` is a minimum. |
| `OneCat.determ` | Rooted binary trees with the same leaves and the same rooted triples of distinct leaves are isomorphic. |
| `OneCat.induced_iff`, `OneCat.univ_iff`, `OneCat.u_eq_induced` | The definition of the report agrees with the one used in the proofs (see above). |

## Remarks on the proofs

The proofs follow Section 3 of the report, with these differences.

**The tree on the vertices of height h.** The report suppresses the vertices with one child in the tree T_h of the vertices of height at least h. The Lean proof represents each vertex of height h by the leftmost leaf below it and takes the tree that T induces on these leaves. Both trees have N_h(T) leaves and the same shape (this is not used: the Lean statement of Lemma 2 is proved directly for the induced tree). For h = 0 the statement is u(n) ≤ |T| (`reps 0 T` is the set of all leaves).

**The extension of R\* to n leaves.** R\* is built by substituting a caterpillar with h + 1 leaves for each leaf of R (`BT.bind`). The report extends R\* to n leaves by splitting leaves; the Lean proof attaches a caterpillar with the missing number of new leaves at the root (`ext_exists`). Either way R\* is an induced subtree of an n-leaf tree, which is all that is used.

**The choice of ψ(x).** The report takes ψ(x) on a longest descending path from φ(x). The Lean proof takes the smallest rooted subtree V_x of T that contains the images of the h + 1 leaves of the caterpillar for x (`lca_exists`), and ψ(x) is any vertex of height h in V_x. The height of V_x is at least h because the images induce a caterpillar with h + 1 leaves (`height_ge`). Subtrees for different leaves of R are disjoint (`sub_cases` and a triple of R\*), and the rooted triple of three leaves in three disjoint rooted subtrees does not depend on which leaves are taken (`swap_all`). This replaces the argument with last common ancestors.

**The count.** The equation |T| = 1 + ∑_{h≥1} N_h(T) is `card_leaves_eq`; the sum over h ≥ n is dropped, as in the report.

**The induction.** `F_le` is proved by strong induction for every n-universal tree, applying the induction hypothesis to the ⌊n/(h+1)⌋-universal trees of `key`. The report uses u(1) = 1 = F(1), (1) and induction; this is the same argument.

## Natural numbers

All quantities are natural numbers. ⌊n/s⌋ is the division of natural numbers, which rounds down, as in the report. The only subtraction in a statement is n − 1 in `univ_full`, under the hypothesis n ≥ 1, so it is not truncated. The hypotheses 0 ≤ h ≤ n − 1 of Lemma 2 are written `h + 1 ≤ n`. The value u(0) (equal to 1, since every tree has a leaf and the condition on 0-leaf trees is empty) does not occur in the report and is not used: the arguments ⌊n/s⌋ with 2 ≤ s ≤ n are at least 1.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that imports Mathlib. Its first part (binary trees, rooted triples, rooted subtrees and `prune`) is shared with the Lean files of earlier reports on binary trees. To check it, build Mathlib at the commit above (for example with `lake exe cache get` in a Mathlib checkout), set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies, and run `lean UBT.lean`. It should print no errors, only linter warnings (including a deprecation note for one Mathlib import), the output of `#check` and the output of `#print axioms`. On an Apple M4 Max this took about 8 seconds and 3.2 GB of memory, most of it for loading Mathlib.
