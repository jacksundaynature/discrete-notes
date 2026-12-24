# Lean proof of Theorem 1: one caterpillar and one binary tree

`OneCat.lean` is a Lean 4 proof of Theorem 1 of the note on a caterpillar and an arbitrary binary tree:

```
U(r) = p_(r+1)  for r ≥ 1,     equivalently     P(m) = p_(m-1) + 1  for m ≥ 4,
```

where p_0, p_1, p_2, … = 0, 1, 2, 5, 12, 29, 70, … are the Pell numbers. The file proves P(m) = p_(m−1) + 1 for all m ≥ 3, which includes the range m ≥ 4 of the note.

Version 2 of the file adds Theorem 10 (rooted trees with bounded chains and bounded agreement sets), see the section "Theorem 10" below. Version 3 adds Corollary 2 (the guaranteed size g(n)), see the section "Corollary 2" below. Version 4 adds Theorem 3 (`thm3`), proved from Theorem 10 as in Remark 3. Version 5 adds Section 5 of the note (several caterpillars and one binary tree): Theorem 7, Corollary 8 and Theorem 9, see the section "Several caterpillars" below. Version 6 adds the proof that an unrooted binary tree is determined by its quartets (`qt_determ`), and with it that the quartet form of agreement used in all the proofs is the definition of agreement sets in the note, for one caterpillar (`agree_iff_induced`) and for several (`agreeAll_iff_induced`); see the section "Quartets and induced trees" below. Version 7 states Theorem 1, Corollary 2, Theorem 10, Theorem 7 and Corollary 8 also with the numbers defined directly by the definitions of agreement sets in the note; see the section "Statements with the definitions of the note" below.

Both bounds are proved. The file has no `sorry`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

## What is proved

| Theorem | Statement |
|---|---|
| `OneCat.Pnum_eq` | For m ≥ 3: `Pnum m = pell (m - 1) + 1`. `Pnum m` is the `sInf` of the numbers n such that every tree `T : BT` with `T.WF` and at least n leaves has a set S of m leaves with `AgreeCT T S`. |
| `OneCat.exact_iff` | For m ≥ 3 and n ≥ 1: every tree with exactly n leaves has a set of m leaves on which it agrees with the caterpillar if and only if `pell (m - 1) < n`. This is the form of Corollary 2 for a fixed number of leaves. |
| `OneCat.U_le` | Upper bound of Theorem 1: for r ≥ 1, if every agreement set of `T` has at most r + 1 leaves, then `T` has at most `pell (r + 1)` leaves. |
| `OneCat.U_ge` | Lower bound of Theorem 1: for every r there is a tree with exactly `pell (r + 1)` leaves all of whose agreement sets have at most r + 1 leaves. |
| `OneCat.lemma4` | Lemma 4: U(2) ≤ 5. |
| `OneCat.L5a`, `OneCat.L5b` | Lemma 5 (a) and (b). |
| `OneCat.upper_step` | Proposition 6: U(r) ≤ 2 U(r−1) + U(r−2) for r ≥ 3, in the form used by the induction. |
| `OneCat.lower_bound` | Section 3: the comb of the trees R(r − l, l), with Σ_l D(r − l, l) = p_(r+1) leaves (`qs_eq_pell`). |
| `OneCat.agree_iff` | For a tree with distinct leaves, agreeing with the caterpillar on S is the same as having the quartet ab\|cd for all a < b < c < d in S. |
| `OneCat.Fnum_eq` | Theorem 10: for max(a, d) ≤ r ≤ a + d, `Fnum r a d = ∑ j ∈ Icc (r - a) d, D (r - j) j`. *Version 2.* |
| `OneCat.Fnum_all` | Theorem 10 for all r, a, d, with the reduction to a′ = min(a, r), d′ = min(d, r), r′ = min(r, a′ + d′) (`Fnum_reduce`). *Version 2.* |
| `OneCat.T10_upper`, `OneCat.T10_lower` | The two bounds of Theorem 10. *Version 2.* |
| `OneCat.gcomb_bound` | Agreement sets of arbitrary blocks attached to a path, the generalization of `comb_bound`. *Version 2.* |
| `OneCat.gnum_eq` | Corollary 2, first part: for m ≥ 3, `gnum n = m` whenever `pell (m - 1) < n ≤ pell m`. *Version 3.* |
| `OneCat.gnum_log` | Corollary 2, second part: for n ≥ 3, log n / log(1+√2) + 1 ≤ g(n) < log n / log(1+√2) + 3, so g(n) = log n / log(1+√2) + O(1). *Version 3.* |
| `OneCat.thm3` | Theorem 3: `Dnum a d = D a d`, where `Dnum a d` is the `sSup` of the numbers of leaves of trees `R : BT` with `R.WF`, `IncB R a` and `DecB R d`. The upper bound (`thm3_upper`) is Remark 3: by `within` (statement (5)) such a tree has only agreement sets with at most a + d + 1 leaves, and Theorem 10 with r = a + d gives D(a, d); the direct proof of Section 2 is not formalized. The lower bound is the tree R(a, d) (`Rt_props`). *Version 4.* |
| `OneCat.T7` | Theorem 7: for m ≥ 4, `pell (m - 3) ^ (2 ^ K) + 1 ≤ PKnum K m ≤ pell (m - 1) ^ (2 ^ K) + 1`. Here K + 1 caterpillars and one binary tree are compared, so k = K + 2 and q = 2^(k−2) = 2^K. `PKnum K m` is the `sInf` of the numbers n such that every tree `T : BT` with `T.WF` and at least n leaves, and every K + 1 caterpillars on its leaves, have a set S of m leaves with `AgreeAll T σ S`. *Version 5.* |
| `OneCat.T7_upper`, `OneCat.T7_lower` | The two bounds of Theorem 7: without a common agreement set of m leaves there are at most p_(m−1)^q leaves; and there are a tree and K + 1 caterpillars with p_(m−3)^q leaves whose common agreement sets have at most m − 1 leaves. *Version 5.* |
| `OneCat.gk_range` | Corollary 8, first part: if m ≥ 4 and p_(m−1)^q < n ≤ p_m^q, then m ≤ `gk K n` ≤ m + 2. *Version 5.* |
| `OneCat.gk_log` | Corollary 8, second part: for n > p_3^q = 5^q, log n / (q log(1+√2)) + 1 ≤ g_k(n) < log n / (q log(1+√2)) + 5, so for fixed k, g_k(n) = log n / (2^(k−2) log(1+√2)) + O(1). *Version 5.* |
| `OneCat.qt_determ`, `OneCat.ueq_iff_qt` | Two trees with distinct leaves on the same set of leaves give the same unrooted binary tree (`UEq`) if and only if they have the same quartets on any four distinct leaves. *Version 6.* |
| `OneCat.determ` | Two rooted binary trees on the same leaves with the same rooted triples of distinct leaves are isomorphic (`Iso`, exchanging children). *Version 6.* |
| `OneCat.agree_iff_induced` | For S a nonempty set of leaves of `T`: `AgreeCT T S` holds if and only if `T` and the caterpillar on the leaves of `T` (`catS`) induce the same unrooted tree on S: `T.prune S = some P`, `(catS T.leaves).prune S = some Q` and `UEq P Q`. This is the definition of an agreement set in Section 1 of the note. *Version 6.* |
| `OneCat.agreeAll_iff_induced` | The same for several caterpillars: `AgreeAll T σ S` holds if and only if `T` and the first caterpillar induce the same unrooted tree on S, and each caterpillar i is the same unrooted tree on S as the first one. *Version 6.* |
| `OneCat.PnumT_eq`, `OneCat.gnumT_eq`, `OneCat.gnumT_log`, `OneCat.FnumT_eq`, `OneCat.FnumT_all`, `OneCat.T7T`, `OneCat.gkT_range`, `OneCat.gkT_log` | Theorem 1, Corollary 2, Theorem 10, Theorem 7 and Corollary 8 for the numbers defined with agreement sets as in the note (`AgreeT`, `AgreeAllT`); see the section "Statements with the definitions of the note". *Version 7.* |
| `OneCat.T9` | Theorem 9: if for each type ε the chains of <_ε that are increasing chains of a rooted tree R have at most a_ε steps and the decreasing ones at most d_ε steps, then R has at most ∏_ε D(a_ε, d_ε) leaves; and for all a_ε, d_ε this number is attained (`T9_upper`, `T9_lower`). *Version 5.* |

The lines `example : pell 1 = 1 ∧ … ∧ pell 6 = 70` at the end check the Pell numbers.

## How the objects are read

**Trees.** `BT` is the inductive type of finite rooted binary trees with natural numbers at the leaves (`leaf n` and `node l r`). `T.WF` says that the two subtrees at every node have disjoint sets of leaves, so the leaves are distinct. "Arbitrary binary tree" in the theorems means such a tree, read as an unrooted binary tree by suppressing the root: every unrooted binary tree with at least two leaves is obtained in this way, by putting a root on any edge. All statements depend on the tree only through its quartets, and the quartets do not change when the root is moved (`Qt_rot`). Two trees give the same unrooted tree if one arises from the other by exchanging children and by moving the root along edges; this is `UEq` (version 6). The leaves are natural numbers, and the caterpillar is the one whose leaves come in the order of the natural numbers. This covers an arbitrary caterpillar: list its leaves along the caterpillar (in either direction, with the two leaves of each end cherry in either order) and rename the i-th leaf to i, in both trees at once. The renaming changes neither tree up to the names of the leaves, and it turns the caterpillar into the one of the natural order.

**Quartets.** `T.trip y z w` is the rooted triple yz\|w (some node has y, z on one side and w on the other). `T.Qt a b c d` is the quartet ab\|cd of the unrooted tree: yz\|w holds for both (y, z, w) = (a, b, c), (a, b, d), or for both (c, d, a), (c, d, b). For the caterpillar of the natural order the quartet is `Qc a b c d`: a, b are both smaller or both larger than c, d.

**Agreement.** `AgreeCT T S` says that every quartet of four distinct leaves of S is the same in `T` and in the caterpillar. This is used in place of the equality of the two restricted trees. That the two are the same is proved in version 6 (`agree_iff_induced`, see the section "Quartets and induced trees"); versions 1 to 5 took it from the standard fact that a binary tree is determined by its quartets, which is now proved (`qt_determ`). `AgS T S` is the sorted form (ab\|cd for a < b < c < d in S), equivalent by `agree_iff`.

**P(m).** `Pnum m` is defined with "at least n leaves". The set of such n is closed upwards, so this is the same as the least n from which on every tree has the property. The form with exactly n leaves is `exact_iff`.

**Natural numbers.** All statements are about natural numbers. The subtractions are not truncated under the hypotheses: m − 1 ≥ 2 and m − 2 ≥ 1 for m ≥ 3; in the proof r − 1 ≥ 2 and r − 2 ≥ 1 for r ≥ 3 (Proposition 6 and Lemma 5); the blocks R(r − l, l) of the lower bound use r − l only for l ≤ r.

## The proofs, and where they differ from the note

**Branches.** For a leaf c of a tree with at least three leaves, `Dec T c B1 B2` says that `B1` and `B2` are the two branches of c, each a rooted tree with the root next to c: their leaves are the leaves other than c, and every quartet of `T` is the quartet of the tree `node (node B1 B2) (leaf c)` (`dec_exists`, proved by rerooting). A quartet uv\|cw through c is then the rooted triple uv\|w of `node B1 B2` (`Dec.qt_c`). Chains of a branch "with the root next to c" are written as quartets with c: a decreasing chain is `DecAt T c Y` (vw\|cu whenever v, w < u in Y), an increasing chain is `IncAt T c Z`.

**(2), (3), (4)** are `ext2`, `up_or_lo` and `mixed_up` with the parts of Lemma 5 that use (4). The types upper-free, lower-free, mixed, top- and bottom-critical (`upF`, `loF`, `mixed`, `topC`, `botC`) are defined for the leaf sets of the two branches, symmetrically. For Proposition 6 one pair of branches is chosen for each leaf (`br`); the definitions do not depend on the choice, as they are symmetric in the two branches.

**Lemma 4.** The Lean proof differs from the note. Let c be the largest leaf and suppose there is no agreement set with four leaves. Then the rooted tree `node B1 B2` of the branches of c has no triple pq\|s with p < q < s (`NT_of_small`). In such a rooted tree no node has two subtrees with two leaves each, so from the top one meets a single leaf d, then a single leaf d′, then a single leaf d″, and two further leaves e < f below (`desc`). The conditions on the triples give d″ < max(e, f) = f and so on; either {d′, d″, e, f} or {d, d′, d″, f} is an agreement set with four leaves (`L4_core`). This needs five leaves besides c, so six leaves in all.

**Lemma 5.** As in the note, with c the largest leaf for (a) and the smallest for (b). Case 1 (all other leaves of S in one branch) adds a leaf of the other branch to S. In Case 2 the leaves of S in the two branches are compared by `agS_pair`; the side with two or more leaves forms the decreasing chain with r − 1 leaves. Part (b) is written out separately, with the order reversed.

**Proposition 6.** The partition into L, M, H is the one of the note. The bounds |L|, |H| ≤ U(r − 1) and |M| ≤ U(r − 2) apply the induction hypothesis to the tree induced on L, M or H (`restrict_exists`, `restrict_small`). For y in M the branch B′ = {x_y, z_y} is found as in the note (`cherry_core`). Its consequences are recorded as quartets (`Ch`): the cherry x_y z_y\|st, the quartets st\|y x_y and st\|y z_y, and the replacement of y by x_y or z_y in quartets with three other leaves. x_y and z_y are not mixed (`notMixed`), the sets C_y are disjoint (`ch_disj`), and S ∪ {x_(c_1), z_(c_r)} is an agreement set with r + 2 leaves (`M_ext`).

**Induction.** `upper_bound` is a strong induction on r: r = 1 is trivial (any three leaves form an agreement set), r = 2 is Lemma 4, and r ≥ 3 is Proposition 6. A tree with at most five leaves satisfies the bound directly, since p_(r+1) ≥ 12 for r ≥ 3.

**Lower bound.** The trees R(a, d) of Theorem 3 are built from Delannoy numbers (`Rt`, `Rt_props`), with the bounds on increasing and decreasing chains (`blockInc`, `blockDec`); the upper bound of Theorem 3 is not used for Theorem 1; it is proved in version 4 from Theorem 10 (`thm3`). The comb of R(r − l, l), l = 0, …, r, has p_(r+1) leaves, and an agreement set has at most r + 1 leaves (`within`, `comb_bound`).

## Theorem 10 (version 2)

**Definition.** `Fnum r a d` is the `sSup` of the numbers of leaves of trees `R : BT` with `R.WF`, `IncB R a` (every increasing chain has at most a steps, that is a(R) ≤ a), `DecB R d` (d(R) ≤ d), and only agreement sets with the caterpillar (`AgreeCT`) of at most r + 1 leaves. Here R is a rooted tree: its root is the top node of the term, and the chains are taken with respect to it. The agreement sets do not depend on the root.

**Upper bound** (`T10_upper`). As in the note: the blocks X_0, …, X_(r−a−1), R, X_(d+1), …, X_r are attached to a path (`gcomb`). Before that, the leaves of each block are renamed into an interval of width M = 3^r + |R| by their ranks (`BT.map`, `ren`). Renaming by a strictly increasing map keeps the chains and the agreement sets (`IncB_map`, `DecB_map`, `small_map`). `gcomb_bound` shows that an agreement set lies in one block (then R is bounded by the hypothesis and X_j by `within`), or has at most kd_i + 1 leaves in its first block i, ka_j + 1 in its last block j, and one in each block between. The five cases of the note are then checked by arithmetic, and Theorem 1 (`upper_bound`) gives the bound. The case r = 0 is the one-leaf tree. The separate cases a = 0, d = 0 and r = 1 of the note are not needed.

**Lower bound** (`T10_lower`). The blocks X_(r−a), …, X_d attached to a path, with the root on the edge next to X_d: this is the choice l = d − 1 allowed in the note (version 3, Section 11). For r = a + d the tree is R(a, d). The bounds on the chains are proved by induction along the path (`inc_node`, `dec_node`): in `node L Q`, with all leaves of L smaller than those of Q, an increasing chain with leaves in Q has at most one leaf in L, and a decreasing chain with leaves in L has at most one leaf in Q. The agreement sets are bounded by `gcomb_bound` directly, without going through the tree of Section 3.

**Other values** (`Fnum_reduce`). Every increasing or decreasing chain is an agreement set (`agS_of_incCh`, `agS_of_decCh`), and every agreement set has at most a(R) + d(R) + 1 leaves (`within`). So the conditions for (r; a, d) and for (r′; a′, d′) define the same trees.

**Natural numbers in Theorem 10.** r − a ≥ 0 and r − d ≥ 0 by the hypotheses; r − j ≥ 0 for the indices j ≤ r of the blocks; a + d − r ≥ 0 for r ≤ a + d; d + 1 − (r − a) = a + d − r + 1.

## Corollary 2 (version 3)

`gnum n` is the `sSup` of the numbers m such that every tree `T : BT` with `T.WF` and exactly n leaves has a set S of m leaves with `AgreeCT T S` (`Gset`). This is g(n) of the note: the largest m such that a caterpillar and a binary tree on the same n leaves always have a common subtree with m leaves, in the reading of the section "How the objects are read".

`gnum_eq` follows from `exact_iff` for m and m + 1, since the set is closed downwards (`Gset_down`). The note states it for m ≥ 4; it holds for m ≥ 3. For the logarithmic form the note uses the closed formula of the Pell numbers; the Lean proof uses only φ^i ≤ p_(i+2) and p_(i+1) ≤ φ^i with φ = 1 + √2 (`pell_lo`, `pell_hi`, by induction from φ² = 2φ + 1), and gives the explicit bounds of `gnum_log`. Every n ≥ 3 lies in a range p_(m−1) < n ≤ p_m with m ≥ 3 (`exists_range`).

## Several caterpillars (version 5)

**Caterpillars and types.** There are K + 1 caterpillars, so k = K + 2 trees in all and q = 2^(k−2) = 2^K types. The first caterpillar is the one of the natural order, as in Theorem 1. The others are given by maps `σ i : ℕ → ℕ` (`i : Fin K`) that are injective on the leaves: caterpillar i is the caterpillar whose leaves come in the order of the values `σ i x`. Its quartets are `QcF (σ i) a b c d = Qc (σ i a) (σ i b) (σ i c) (σ i d)`. Arbitrary caterpillars are covered by the renaming of the section "How the objects are read" for the first caterpillar, and by taking `σ i x` to be the position of x in caterpillar i. `AgreeAll T σ S` says that `AgreeCT T S` holds and that each caterpillar i has the same quartets as the first one on four distinct leaves of S; so all k trees have the same quartets on S. A type is `ε : Fin K → Bool`. The coordinate ε_1 = 1 of the note is not written: `ltE σ ε x y` (x <_ε y) says x < y and, for each i, `σ i x < σ i y` if `ε i` and `σ i y < σ i x` otherwise. `ChainE σ ε C` says that any x < y in C have x <_ε y.

**Upper bounds** (`T7_upper`, `T9_upper`). As in the note. `mirsky` is the product bound in a general form: if every two leaves x < y are comparable in one of the strict orders indexed by a finite type, and the chains of each order e have at most b_e elements, then there are at most ∏_e b_e leaves. The proof maps x to the vector of the numbers of elements of the longest chains ending at x; this vector is injective. On a chain of <_ε every caterpillar has the same quartets as the first one (`qc_chain`). For Theorem 7 the tree induced on a chain then has only agreement sets with at most m − 1 leaves, and Theorem 1 (`upper_bound`) bounds the chain by p_(m−1). For Theorem 9 the tree induced on a chain satisfies a(R) ≤ a_ε and d(R) ≤ d_ε, and Theorem 3 (`thm3_upper`) bounds the chain by D(a_ε, d_ε).

**Lower bounds** (`T7_lower`, `T9_lower`). The words of the note are encoded as numbers: one step of the construction (`prodT`, `prodS`) replaces each leaf x of a tree T by a copy of a block B with the leaves x·N + y, y < N, and extends each order lexicographically, with the new letter compared in the direction of a new type e (`flp`). The construction is iterated over the list of all types (`bT`, `bS`); the letters are numbered by the types, and the order of the letters does not matter. The rooted triples of the substituted tree are those of T for leaves from three different blocks and those of B for leaves from one block (`trip_bind_top`, `trip_bind_same`). Two leaves in one block have the type e, and two leaves in different blocks have the type of their blocks (`ltE_same`, `ltE_top`). So a chain of the type e lies in one block, and a chain of another type has its leaves in different blocks. Both pass to a chain of B or of T, with the same agreement or chain property (`Transfer`, for `AgS`, `IncCh`, `DecCh`). This gives the bounds on chains of each type (`b_bound`). For Theorem 7 the block is the tree of Theorem 1 with r′ = m − 4 (`lower_bound`, renamed by `ren`), so chains of each type on which the tree agrees with the first caterpillar have at most m − 3 leaves; for m = 4 the block has one leaf. For Theorem 9 the block for the type ε is R(a_ε, d_ε).

**Theorem 7, the common agreement sets.** The note uses that a caterpillar determines its order up to reversal and up to exchanging the first two and the last two leaves. The Lean proof shows the needed consequence directly (`rigid`): for five leaves u < x < y < z < v of a common agreement set, the five quartets force the value of y under each σ i to lie between those of x and z (`betw`). So each σ i is increasing or decreasing on the set without its smallest and largest leaf (`inner`), and this set is a chain of one type. It has at most m − 3 leaves, and the common agreement set at most m − 1 (`card_le_inner`).

**P_k(m) and g_k(n).** `PKnum K m` is defined with "at least n leaves", like `Pnum`. `gk K n` is the `sSup` of the numbers m such that every tree with exactly n leaves and every K + 1 caterpillars on its leaves have a common agreement set of m leaves (`GKset`). In `gk_range` the number m is the L of the note, and the hypothesis n > p_3^q of `gk_log` is the condition L ≥ 4. For the upper bound of `gk_range` the tree of `T7_lower` for m + 3 is restricted to n of its leaves (`restrict_exists`). The logarithmic bounds use `pell_lo` and `pell_hi` as for Corollary 2.

**Theorem 9, statement.** The chains in the hypotheses are sets C of leaves with `ChainE σ ε C` and `IncCh R C` (or `DecCh R C`), and "at most a_ε steps" is C.card ≤ a_ε + 1. R is a rooted tree, as in Theorem 10.

**Natural numbers in Section 5.** m − 1 ≥ 3 and m − 3 ≥ 1 for m ≥ 4, and m − 4 + 1 = m − 3. In `flp` the letter y < N is reversed to N − 1 − y, which is not truncated. The letters of a leaf z are z / N and z % N.

## Quartets and induced trees (version 6)

**Unrooted trees.** In the note two trees on the same leaves are the same unrooted tree if there is an isomorphism of the unrooted trees that keeps the name of every leaf. A `BT` is read as an unrooted tree by suppressing its root, which sits on an edge. `UEq X Y` is the equivalence relation generated by two kinds of steps:

- `Iso`: an isomorphism of rooted trees that keeps the leaf names, that is, exchanging the two children of any vertices. It acts anywhere in the tree, inside subtrees as well.
- `rot`: moving the root to a neighbouring edge, `node (node X Y) Z` ~ `node X (node Y Z)`. After the root is suppressed both trees have one inner vertex joining X, Y and Z, so they are the same unrooted tree. This step is used only at the root of the whole tree, never inside a subtree; inside subtrees only `Iso` is used.

Moving the root along any path of edges is a sequence of such steps: `rot` moves it down into the left child of the root, and an `Iso` step at the root (exchanging the two children) first, if it is to go into the right child (`reroot`). So `UEq` contains all re-rootings and leaf-preserving isomorphisms, and each step keeps the unrooted tree with its leaf names. Conversely, two trees that are the same unrooted tree with the same leaf names have the same quartets, because a quartet ab\|cd is a property of the unrooted tree (the path from a to b does not meet the path from c to d). By `qt_determ` they are then related by `UEq`. So `UEq` is exactly "the same unrooted tree, with the names of the leaves kept". Equivalent trees have the same leaves, the same property `WF` and the same quartets (`ueq_leaves`, `ueq_wf`, `ueq_qt`).

**Both directions** (`ueq_iff_qt`). For trees `X`, `Y` with distinct leaves and the same set of leaves, `UEq X Y` holds if and only if `X.Qt a b c d ↔ Y.Qt a b c d` for all distinct leaves a, b, c, d. The direction from `UEq` to the quartets is `ueq_qt`; the direction from the quartets to `UEq` is `qt_determ`.

**Determination by quartets** (`qt_determ`). For trees with at most two leaves `determ` applies directly, since there are no three distinct leaves. Otherwise take a leaf c. Moving the root along edges brings both trees to the form `node (leaf c) B` (`reroot`, `reroot_top`). In this form the quartet ab\|dc is the rooted triple ab\|d of B (`qt_at_leaf`). So B and B′ have the same leaves and the same rooted triples, and they are isomorphic by `determ`. `determ` is proved by induction: the root splits of the two trees agree, because a leaf x of one side and a leaf y of the other side of one tree that were on the same side of the other tree would give a rooted triple in one tree that does not hold in the other (`split_eq`). The same proof is used in the Lean file for the report on universal binary trees (AMR-2026-045).

**Agreement sets** (`agree_iff_induced`). The statement is the definition of Section 1 as it stands: S is an agreement set if `T` and the caterpillar induce the same unrooted tree on S, written `∃ P Q, T.prune S = some P ∧ (catS T.leaves).prune S = some Q ∧ UEq P Q`; the theorem says that this is equivalent to `AgreeCT T S`. `catS S` is the rooted caterpillar (…((s_1, s_2), s_3)…, s_k) on the elements s_1 < ⋯ < s_k of S (`catF`, built by splitting off the largest element). Its rooted triples are xy\|z exactly for x, y < z (`catS_props`), so its quartets are `Qc` (`catS_qt`): it is the caterpillar of the natural order. The tree induced on S is `prune S` (the smallest subtree containing S, with the vertices with one child suppressed), as in Section 1 of the note. Its quartets are those of the tree (`prune_spec`). So both sides of `agree_iff_induced` compare the same quartets, and `qt_determ` turns equality of quartets into equality of unrooted trees.

**Several caterpillars** (`agreeAll_iff_induced`). Caterpillar i is the caterpillar of the order `σ i`. On S it is compared with the first caterpillar after renaming the leaves by `σ i`: `(catS S).map (σ i)` and `catS (S.image (σ i))` are the same unrooted tree. The renaming is injective on S, so it changes neither tree except for the names of the leaves (`Qt_map`, `cat_agree_iff`).

**What this changes.** The main theorems keep their statements with `AgreeCT`, `AgS` and `AgreeAll`. By these equivalences they are the statements of the note about agreement sets; version 7 also states them with the definitions of the note (next section). The description (1) of agreement sets by the path from c_1 to c_s is still not formalized; no proof uses it.

## Statements with the definitions of the note (version 7)

`AgreeT T S` is the definition of an agreement set in Section 1 of the note, written out: for all P and Q, if `T.prune S = some P` and `(catS T.leaves).prune S = some Q`, then `UEq P Q`; that is, `T` and the caterpillar induce the same unrooted tree on S. `AgreeAllT T σ S` is the definition of a common agreement set in Section 5: `AgreeT T S`, and for nonempty S and each i, `UEq ((catS S).map (σ i)) (catS (S.image (σ i)))`, as on the right-hand side of `agreeAll_iff_induced`. For empty S both hold trivially (there are no induced trees; `prune_emptyset`). For S a set of leaves of `T`, `agreeT_iff` gives `AgreeT T S ↔ AgreeCT T S`, and `agreeAllT_iff` gives `AgreeAllT T σ S ↔ AgreeAll T σ S` when the `σ i` are injective on the leaves of `T`. This includes empty S, so the sets below are equal for all parameters.

The numbers are defined again with these definitions in place of `AgreeCT` and `AgreeAll`, and shown equal to the old ones:

| New number | Defined as | Equal to |
|---|---|---|
| `PnumT m` (P(m)) | `sInf (PsetT m)` | `Pnum m` (`PnumT_eq_Pnum`, from `PsetT_eq`) |
| `gnumT n` (g(n)) | `sSup (GsetT n)` | `gnum n` (`gnumT_eq_gnum`, from `GsetT_eq`) |
| `FnumT r a d` (F(r; a, d)) | `sSup` as for `Fnum` | `Fnum r a d` (`FnumT_eq_Fnum`) |
| `PKnumT K m` (P_k(m), k = K + 2) | `sInf (PKsetT K m)` | `PKnum K m` (`PKnumT_eq_PKnum`, from `PKsetT_eq`) |
| `gkT K n` (g_k(n), k = K + 2) | `sSup (GKsetT K n)` | `gk K n` (`gkT_eq_gk`, from `GKsetT_eq`) |

The main statements for the new numbers, with the same hypotheses as before:

| Theorem | Statement |
|---|---|
| `OneCat.PnumT_eq` | Theorem 1: `PnumT m = pell (m - 1) + 1` for m ≥ 3. |
| `OneCat.gnumT_eq`, `OneCat.gnumT_log` | Corollary 2, as `gnum_eq` and `gnum_log`. |
| `OneCat.FnumT_eq`, `OneCat.FnumT_all` | Theorem 10, as `Fnum_eq` and `Fnum_all`. |
| `OneCat.T7T` | Theorem 7, as `T7`. |
| `OneCat.gkT_range`, `OneCat.gkT_log` | Corollary 8, as `gk_range` and `gk_log`. |

Theorem 3 (`thm3`) and Theorem 9 (`T9`) are about chains and do not involve agreement, so they are not restated. `exact_iff`, `U_le`, `U_ge` and the separate bounds (`T7_upper`, `T7_lower`, `T10_upper`, `T10_lower`) keep the quartet form; by `agreeT_iff` and `agreeAllT_iff` they hold with the new definitions as well.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

The file is a single module that only imports Mathlib. No Lake project is included. To check it:

1. Build Mathlib at the commit above, for example with `lake exe cache get` in a Mathlib checkout.
2. Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies: `.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`.
3. Run:

```
lean OneCat.lean
```

It should print no errors, only warnings (unused simp arguments, deprecated names, linter suggestions) and the output of `#print axioms`. On an Apple M4 Max this took about 13 seconds and 3.5 GB of memory (version 7), most of it for loading Mathlib.

`SHA256SUMS` lists the checksums of the files in this folder.
