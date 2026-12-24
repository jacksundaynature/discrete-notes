# Lean proof of Theorem 1: one caterpillar and one binary tree

`OneCat.lean` is a Lean 4 proof of Theorem 1 of the note on a caterpillar and an arbitrary binary tree:

```
U(r) = p_(r+1)  for r ≥ 1,     equivalently     P(m) = p_(m-1) + 1  for m ≥ 4,
```

where p_0, p_1, p_2, … = 0, 1, 2, 5, 12, 29, 70, … are the Pell numbers. The file proves P(m) = p_(m−1) + 1 for all m ≥ 3, which includes the range m ≥ 4 of the note.

Version 2 of the file adds Theorem 10 (rooted trees with bounded chains and bounded agreement sets), see the section "Theorem 10" below.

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

The lines `example : pell 1 = 1 ∧ … ∧ pell 6 = 70` at the end check the Pell numbers.

## How the objects are read

**Trees.** `BT` is the inductive type of finite rooted binary trees with natural numbers at the leaves (`leaf n` and `node l r`). `T.WF` says that the two subtrees at every node have disjoint sets of leaves, so the leaves are distinct. "Arbitrary binary tree" in the theorems means such a tree, read as an unrooted binary tree by suppressing the root: every unrooted binary tree with at least two leaves is obtained in this way, by putting a root on any edge. All statements depend on the tree only through its quartets, and the quartets do not change when the root is moved (`Qt_rot`). The leaves are natural numbers, and the caterpillar is the one whose leaves come in the order of the natural numbers. This covers an arbitrary caterpillar: list its leaves along the caterpillar (in either direction, with the two leaves of each end cherry in either order) and rename the i-th leaf to i, in both trees at once. The renaming changes neither tree up to the names of the leaves, and it turns the caterpillar into the one of the natural order.

**Quartets.** `T.trip y z w` is the rooted triple yz\|w (some node has y, z on one side and w on the other). `T.Qt a b c d` is the quartet ab\|cd of the unrooted tree: yz\|w holds for both (y, z, w) = (a, b, c), (a, b, d), or for both (c, d, a), (c, d, b). For the caterpillar of the natural order the quartet is `Qc a b c d`: a, b are both smaller or both larger than c, d.

**Agreement.** `AgreeCT T S` says that every quartet of four distinct leaves of S is the same in `T` and in the caterpillar. This is used in place of the equality of the two restricted trees. It rests on the standard fact that a binary tree is determined by its quartets, so two restrictions to S are the same tree exactly when they have the same quartets. `AgS T S` is the sorted form (ab\|cd for a < b < c < d in S), equivalent by `agree_iff`.

**P(m).** `Pnum m` is defined with "at least n leaves". The set of such n is closed upwards, so this is the same as the least n from which on every tree has the property. The form with exactly n leaves is `exact_iff`.

**Natural numbers.** All statements are about natural numbers. The subtractions are not truncated under the hypotheses: m − 1 ≥ 2 and m − 2 ≥ 1 for m ≥ 3; in the proof r − 1 ≥ 2 and r − 2 ≥ 1 for r ≥ 3 (Proposition 6 and Lemma 5); the blocks R(r − l, l) of the lower bound use r − l only for l ≤ r.

## The proofs, and where they differ from the note

**Branches.** For a leaf c of a tree with at least three leaves, `Dec T c B1 B2` says that `B1` and `B2` are the two branches of c, each a rooted tree with the root next to c: their leaves are the leaves other than c, and every quartet of `T` is the quartet of the tree `node (node B1 B2) (leaf c)` (`dec_exists`, proved by rerooting). A quartet uv\|cw through c is then the rooted triple uv\|w of `node B1 B2` (`Dec.qt_c`). Chains of a branch "with the root next to c" are written as quartets with c: a decreasing chain is `DecAt T c Y` (vw\|cu whenever v, w < u in Y), an increasing chain is `IncAt T c Z`.

**(2), (3), (4)** are `ext2`, `up_or_lo` and `mixed_up` with the parts of Lemma 5 that use (4). The types upper-free, lower-free, mixed, top- and bottom-critical (`upF`, `loF`, `mixed`, `topC`, `botC`) are defined for the leaf sets of the two branches, symmetrically. For Proposition 6 one pair of branches is chosen for each leaf (`br`); the definitions do not depend on the choice, as they are symmetric in the two branches.

**Lemma 4.** The Lean proof differs from the note. Let c be the largest leaf and suppose there is no agreement set with four leaves. Then the rooted tree `node B1 B2` of the branches of c has no triple pq\|s with p < q < s (`NT_of_small`). In such a rooted tree no node has two subtrees with two leaves each, so from the top one meets a single leaf d, then a single leaf d′, then a single leaf d″, and two further leaves e < f below (`desc`). The conditions on the triples give d″ < max(e, f) = f and so on; either {d′, d″, e, f} or {d, d′, d″, f} is an agreement set with four leaves (`L4_core`). This needs five leaves besides c, so six leaves in all.

**Lemma 5.** As in the note, with c the largest leaf for (a) and the smallest for (b). Case 1 (all other leaves of S in one branch) adds a leaf of the other branch to S. In Case 2 the leaves of S in the two branches are compared by `agS_pair`; the side with two or more leaves forms the decreasing chain with r − 1 leaves. Part (b) is written out separately, with the order reversed.

**Proposition 6.** The partition into L, M, H is the one of the note. The bounds |L|, |H| ≤ U(r − 1) and |M| ≤ U(r − 2) apply the induction hypothesis to the tree induced on L, M or H (`restrict_exists`, `restrict_small`). For y in M the branch B′ = {x_y, z_y} is found as in the note (`cherry_core`). Its consequences are recorded as quartets (`Ch`): the cherry x_y z_y\|st, the quartets st\|y x_y and st\|y z_y, and the replacement of y by x_y or z_y in quartets with three other leaves. x_y and z_y are not mixed (`notMixed`), the sets C_y are disjoint (`ch_disj`), and S ∪ {x_(c_1), z_(c_r)} is an agreement set with r + 2 leaves (`M_ext`).

**Induction.** `upper_bound` is a strong induction on r: r = 1 is trivial (any three leaves form an agreement set), r = 2 is Lemma 4, and r ≥ 3 is Proposition 6. A tree with at most five leaves satisfies the bound directly, since p_(r+1) ≥ 12 for r ≥ 3.

**Lower bound.** The trees R(a, d) of Theorem 3 are built from Delannoy numbers (`Rt`, `Rt_props`), with the bounds on increasing and decreasing chains (`blockInc`, `blockDec`); the upper bound of Theorem 3 is not used and not formalized. The comb of R(r − l, l), l = 0, …, r, has p_(r+1) leaves, and an agreement set has at most r + 1 leaves (`within`, `comb_bound`).

## Theorem 10 (version 2)

**Definition.** `Fnum r a d` is the `sSup` of the numbers of leaves of trees `R : BT` with `R.WF`, `IncB R a` (every increasing chain has at most a steps, that is a(R) ≤ a), `DecB R d` (d(R) ≤ d), and only agreement sets with the caterpillar (`AgreeCT`) of at most r + 1 leaves. Here R is a rooted tree: its root is the top node of the term, and the chains are taken with respect to it. The agreement sets do not depend on the root.

**Upper bound** (`T10_upper`). As in the note: the blocks X_0, …, X_(r−a−1), R, X_(d+1), …, X_r are attached to a path (`gcomb`). Before that, the leaves of each block are renamed into an interval of width M = 3^r + |R| by their ranks (`BT.map`, `ren`). Renaming by a strictly increasing map keeps the chains and the agreement sets (`IncB_map`, `DecB_map`, `small_map`). `gcomb_bound` shows that an agreement set lies in one block (then R is bounded by the hypothesis and X_j by `within`), or has at most kd_i + 1 leaves in its first block i, ka_j + 1 in its last block j, and one in each block between. The five cases of the note are then checked by arithmetic, and Theorem 1 (`upper_bound`) gives the bound. The case r = 0 is the one-leaf tree. The separate cases a = 0, d = 0 and r = 1 of the note are not needed.

**Lower bound** (`T10_lower`). The blocks X_(r−a), …, X_d attached to a path, with the root on the edge next to X_d: this is the choice l = d − 1 allowed in the note (version 3, Section 11). For r = a + d the tree is R(a, d). The bounds on the chains are proved by induction along the path (`inc_node`, `dec_node`): in `node L Q`, with all leaves of L smaller than those of Q, an increasing chain with leaves in Q has at most one leaf in L, and a decreasing chain with leaves in L has at most one leaf in Q. The agreement sets are bounded by `gcomb_bound` directly, without going through the tree of Section 3.

**Other values** (`Fnum_reduce`). Every increasing or decreasing chain is an agreement set (`agS_of_incCh`, `agS_of_decCh`), and every agreement set has at most a(R) + d(R) + 1 leaves (`within`). So the conditions for (r; a, d) and for (r′; a′, d′) define the same trees.

**Natural numbers in Theorem 10.** r − a ≥ 0 and r − d ≥ 0 by the hypotheses; r − j ≥ 0 for the indices j ≤ r of the blocks; a + d − r ≥ 0 for r ≤ a + d; d + 1 − (r − a) = a + d − r + 1.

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

It should print no errors, only warnings (unused simp arguments, deprecated names, linter suggestions) and the output of `#print axioms`. On an Apple M4 Max this took about 11 seconds and 3.4 GB of memory (version 2), most of it for loading Mathlib.

`SHA256SUMS` lists the checksums of the files in this folder.
