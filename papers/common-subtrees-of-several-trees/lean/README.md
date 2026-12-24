# Lean proof of Lemmas 1, 2, 4, Propositions 3, 5 and Theorem 1

`SeveralTrees.lean` is a Lean 4 proof of six results of the report (`../paper.md`, Sections 1 to 4 and 6):

- Lemma 1: if the caterpillar and r plane trees agree on Z, then Z is a union of at most r + 1 chains;
- Lemma 2: the bounds for chains of a product t ⊗ t′;
- Proposition 3: every chain of V_r(h) has at most h + 1 leaves, so the caterpillar and the r trees of V_r(h) agree on at most (r + 1)(h + 1) leaves;
- Lemma 4: the alternative (A) or (B) for r plane trees on more than Λ = (r + 1)(2M)^(r−1) leaves;
- Proposition 5: if log N > a_r(m), then a caterpillar and r plane trees on N leaves with the same leaf order agree on m leaves;
- Theorem 1: G_(2p−1)(n) = Θ_p(L^(1/p)) and G_(2p)(n) = Θ_p((L / log L)^(1/p)) with L = log n, stated as explicit inequalities with constants that exist.

Version 1 of the file had Lemmas 1 and 2 and Proposition 3. Version 2 adds Lemma 4 and Proposition 5. Version 3 adds Theorem 1, with a copy of the Erdős–Szekeres theorem from Mathlib (see below), and a proof that the function `G` used there is G_r(n) of the report, where the caterpillar may have any leaf order (`Gc_eq`). Each version adds its parts at the end; the earlier parts are unchanged, except that version 3 adds four `import` lines at the top.

Status: not reviewed; compiled twice by Claude (the whole file).

The file has no `sorry`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

The other results of the report (Section 5, Theorems 2 and 3, and Section 7) are not in the file.

## What is in the file

The file has four parts.

1. **The Lean file of AMR-2026-062, unchanged** (lines 3 to 6 and 11 to 5714; lines 1 and 2 import the logarithm and real powers from Mathlib, for Proposition 5, and lines 7 to 10 are imports of the Erdős–Szekeres file). This is version 7 of `OneCat.lean` from the note on one caterpillar and one binary tree (`../../common-subtrees-caterpillars-and-a-tree/lean/`). It contains the definitions used here: binary trees `BT`, rooted triples, quartets, the caterpillar of a set of leaves, agreement as unrooted trees (`AgreeT`), chains of type L and R (`IncCh`, `DecCh`), and the product of two trees (`prodT`). That README explains these definitions; the main points are repeated below.
2. **The results of versions 1 and 2** (Lemmas 1, 2, 4 and Propositions 3, 5), in the namespace `OneCat.S052`, unchanged from version 2 (lines 5715 to 7288).
3. **The Erdős–Szekeres theorem, copied from Mathlib** (lines 7290 to 7463), between `section ErdosSzekeres` and `end ErdosSzekeres`. See the section *The copy of the Erdős–Szekeres theorem* below.
4. **The results of version 3** (Theorem 1 and `Gc_eq`), at the end, in the namespace `OneCat.S052`.

| Theorem | Statement |
|---|---|
| `lemma1` | Lemma 1. If the plane trees `t 0, …, t (r-1)` and the caterpillar agree on Z (`AgreeT (t i) Z` for all i < r), then there are sets `P 0, …, P r` whose union is Z, each of them a σ-chain for some σ. |
| `agree_le` | The consequence used in Proposition 3: if every σ-chain of the tuple has at most c leaves, then `Z.card ≤ (r + 1) * c`. |
| `lemma2` | Lemma 2. If every σ-chain of t has at most a leaves and every σ-chain of t′ at most b, then a σ-chain of t ⊗ t′ has at most `a + b - 1` leaves when σ takes the value L at some i (or the value R at some i), and at most `max a b` when σ takes both values. |
| `chain_bound` | Proposition 3, first statement: for h ≥ 1 and r ≥ 1, every σ-chain of `V h r` has at most h + 1 leaves. |
| `prop3` | Proposition 3, second statement: for h ≥ 1 and r ≥ 1, if the caterpillar and the r trees of `V h r` agree on Z ⊆ {0, …, nV h r − 1}, then `Z.card ≤ (r + 1) * (h + 1)`. Here `AgreeT (V h r i) Z` says that the tree `V h r i` restricted to Z is the same unrooted tree as the caterpillar of the order of ℕ restricted to Z, so the hypothesis says that Z is a common agreement set of the caterpillar and the r trees of V_r(h), as in Proposition 3 of the report. |
| `V_props` | The trees of `V h r` (r ≥ 1) are plane trees with distinct leaves, and their leaves are 0, …, nV h r − 1. |
| `lemma4` | Lemma 4 (version 2). For r ≥ 1, M ≥ 1 and plane trees containing X with `|X| > (r + 1) * (2 * M) ^ (r - 1)`: (A) there are Y ⊆ X with `|X| ≤ |Y| * Λ` and the first or the last leaf x of X, not in Y, with `Exc (t i) Y x` for all i < r; or (B) there are Z ⊆ X with at least M leaves and a ≠ b such that Z is an `IncCh` of `t a` and a `DecCh` of `t b`. |
| `prop5` | Proposition 5 (version 2). For m ≥ 2, plane trees `t 0, …, t (r-1)` containing X, and `ar m r < logb 2 |X|`, there is S ⊆ X with m leaves and `AgreeT (t i) S` for all i < r. |
| `prop5nat'` | Proposition 5 with a threshold in natural numbers: the same conclusion if `Bn m r < |X|` (version 2). `prop5nat` is the same for the trees with indices in a finite set. |
| `Bn_le` | `Bn m r ≤ 2 ^ ar m r` for m ≥ 1, which gives `prop5` from `prop5nat'` (version 2). |
| `thm1_odd` | Theorem 1, odd case (version 3). For p ≥ 1 there are c > 0, C > 0 and n₀ such that for all n ≥ n₀, `c * L ^ (1/p) ≤ G (2 * p - 1) n ≤ C * L ^ (1/p)` with L = `Real.logb 2 n`. |
| `thm1_even` | Theorem 1, even case (version 3). For p ≥ 1 there are c > 0, C > 0 and n₀ such that for all n ≥ n₀, `c * (L / logb 2 L) ^ (1/p) ≤ G (2 * p) n ≤ C * (L / logb 2 L) ^ (1/p)` with L = `Real.logb 2 n`. |
| `thm1_odd_report`, `thm1_even_report` | Theorem 1 for `Gc`, the function G_r(n) of the report with a caterpillar of any leaf order: the same statements as `thm1_odd` and `thm1_even` with `Gc` in place of `G` (version 3). |
| `Gc_eq` | `Gc r n = G r n` for all r and n (version 3): fixing the order of the caterpillar to the order of ℕ does not change G_r(n). |
| `G_lower` | The lower bound in natural form (version 3): if 2 ≤ m ≤ n and `2 ^ r * ar m r < logb 2 n`, then `m ≤ G r n`. |
| `G_upper` | The upper bound in natural form (version 3): if h ≥ 1, r ≥ 1 and 1 ≤ n ≤ `nV h r`, then `G r n ≤ (r + 1) * (h + 1)`. |
| `agree_lower` | The lower bound for one caterpillar and r arbitrary trees (version 3): r trees with the leaves 0, …, n − 1, m ≥ 2 and `2 ^ r * ar m r < logb 2 n` give m leaves on which they agree with the caterpillar. |
| `es_step`, `es_iter` | The Erdős–Szekeres step (version 3): a set X of leaves of a tree has a subset Y with `|X| ≤ |Y| ^ 2` on which the tree is plane (`PlaneOn`); for r trees, `|X| ≤ |Y| ^ (2 ^ r)`. |
| `lemma4G`, `prop5G` | Lemma 4 and Proposition 5 for trees that are plane on X (`PlaneOn (t i) X`) instead of plane trees (version 3). The proofs are those of `lemma4` and `prop5`. |
| `nV_even`, `nV_odd` | `nV h (2 * p) = h ^ (h ^ p)` and `nV h (2 * p + 1) = 2 ^ (h ^ (p + 1))`, the numbers of leaves |V_2p(h)| and |V_2p−1(h)| (for p + 1 in place of p). |

## How the objects are read

**Trees.** A tree is a `BT`: a rooted binary tree with natural numbers at the leaves, with `T.WF` (distinct leaves). It is read as an unrooted binary tree by suppressing the root. `T.trip y z w` is the rooted triple yz\|w.

**Plane trees.** `Plane t` says that at every vertex the leaves of the left subtree are smaller than those of the right subtree. These are the plane trees of Section 2, with the left-to-right order given by the order of the natural numbers. The report numbers the leaves 1, …, N; here they are 0, …, N − 1.

**Triple types and chains.** For leaves i < j < l of a plane tree, the triple is i\|jl (type L) or ij\|l (type R). A set C of leaves all of whose triples have type L is an `IncCh` (every leaf u is separated from any two larger leaves v, w: `trip v w u`). A set all of whose triples have type R is a `DecCh`. For a tuple of trees `t : ℕ → BT`, a length r and `σ : ℕ → Bool`, `SigCh t r σ C` says that, for every i < r, C is an `IncCh` of `t i` if `σ i = true` (type L) and a `DecCh` of `t i` if `σ i = false` (type R). This is the σ-chain of the report. Only the first r trees and the first r values of σ are used.

**Agreement.** `AgreeT T Z` says that T and the caterpillar of the order of the natural numbers induce the same unrooted tree on Z. This is the definition of agreement in the report. In Lemma 1 the caterpillar is compared with each plane tree; then all r + 1 trees agree on Z. The file of AMR-2026-062 proves that this is the same as the quartet form (`agreeT_iff`), which is used in the proof.

**Products.** `prodT T B N` replaces every leaf x of T by a copy of B with the leaves x·N + y. If T has the leaves 0, …, n − 1 and B the leaves 0, …, N − 1, the product has the leaves 0, …, nN − 1, and the block of the leaf z is z / N. `prT t t' N` is the tuple of the products `prodT (t i) (t' i) N`. This is t ⊗ t′ of the report.

**The tuples V_r(h).** The definitions follow Section 3.
- `lc o k` is the left comb on o, …, o + k, `rc k` the right comb on 0, …, k, and `bal o h` the complete balanced tree of height h on o, …, o + 2^h − 1.
- `nV h r` is the number of leaves: `nV h 0 = h`, `nV h 1 = 2 ^ h`, `nV h (r + 2) = nV h r ^ h`.
- `Wt V n` is the tuple W_r: the left comb and the right comb on n leaves, followed by the trees of V.
- `pw W N k` is the product W ⊗ ⋯ ⊗ W with k factors (`pw W N 0` is the tree with the single leaf 0).
- `V h 1` is the balanced tree of height h, and `V h (r + 2) = pw (Wt (V h r) (nV h r)) (nV h r) h`. The tuple V_0 of the report is used only through its number of leaves h, so `V h 0` is not used.

**Trees plane on a set (version 3).** `PlaneOn T X` says that there are no leaves a < b < c in X with ac\|b in T. This is the condition that the order of ℕ on X is a left-to-right order of the tree induced on X, or its reverse. A plane tree is plane on every set (`planeOn_of_plane`). `toList T` is the list of the leaves from left to right and `pos T x` the position of x in it.

**The function G_r(n) (version 3).** `GOK r n m` says that for all trees `t 0, …, t (r-1)` with distinct leaves and with the leaves 0, …, n − 1, there is a set S ⊆ {0, …, n − 1} with m elements such that `AgreeT (t i) S` for all i < r. `G r n` is the largest m ≤ n with `GOK r n m` (`Nat.findGreatest`). Since `AgreeT (t i) S` compares `t i` with the caterpillar of the order of ℕ on S, the r trees and the caterpillar then all induce the same unrooted tree on S. Here the caterpillar has the order of ℕ; in the report it may have any order of the n leaves. The file also defines the function of the report and proves that it is the same:
- `AgreeTT T U S` says that the trees T and U induce the same unrooted tree on S (the definition of `AgreeT`, with U in place of the caterpillar).
- `IsCatOrd C f` says that C is the caterpillar with the leaf order given by f: f is injective on the leaves, and for distinct leaves, ab\|cd holds in C exactly when f(a), f(b) are both smaller or both larger than f(c), f(d).
- `GOKc r n m` says that for every caterpillar C with the leaves 0, …, n − 1 (of any order f) and all trees `t 0, …, t (r-1)` with distinct leaves and with the leaves 0, …, n − 1, there is S ⊆ {0, …, n − 1} with m elements such that `AgreeTT (t i) C S` for all i < r. Then the r + 1 trees all induce the same unrooted tree on S. `Gc r n` is the largest m ≤ n with `GOKc r n m`. This is G_r(n) of the report.
- `Gc_eq` proves `Gc r n = G r n`. The proof renames the leaves by their rank in the order f (`rk`), which turns C into the caterpillar of the order of ℕ; agreement is compared through quartets (`agreeTT_iff`, from `ueq_iff_qt` of the file of AMR-2026-062).

The trees here are rooted trees read as unrooted trees (see *Trees*); every unrooted binary tree arises in this way.

**Clades (version 2).** `Exc T Y x` says that yy′\|x holds for all distinct y, y′ in Y. Together with x ∉ Y, this says that x lies outside the clade spanned by Y: if Y has at least two leaves, the vertex that spans Y is the last common ancestor of two of its leaves.

**The numbers of Proposition 5 (version 2).** `ar m r` is a_r(m) of Theorem 3, with `Real.logb 2` for log: `ar m 0 = logb 2 m`, `ar m 1 = 2m`, `ar m (r + 2) = 2m ((r + 1)(ar m r + 2) + logb 2 (r + 3))`. The proof uses the natural numbers `Bn m r`: `Bn m 0 = m`, and for r ≥ 1, `Bn m r = Λ ^ (2m)` with Λ = (r + 1)(2M)^(r−1), where M = 1 for r = 1 and M = `Bn m (r - 2) + 1` for r ≥ 2 (`Mv`). This M can be smaller than the M of the report (the least integer with log M > a_(r−2)(m)); `Bn_le` shows that the threshold is still at most 2^(a_r(m)).

**Differences from the report.**
- Proposition 3 is proved for h ≥ 1; the report assumes h ≥ 2.
- In Lemma 2 the mixed bound is `max a b` instead of max(2, a, b). This is a little stronger, and the same when the trees have at least two leaves.
- In Lemma 2 the pure bound is proved when σ takes the value L at one index (or the value R at one index), which covers a constant σ.
- Lemma 1 is proved for any plane trees containing Z; the trees need not have the same leaves. Some of the sets `P k` may be empty.
- Lemma 4 and Proposition 5 are stated for plane trees that contain the set X (and their triples on X), not for trees whose leaves are exactly X. On X the triples are those of the induced trees, so this is the same statement.
- `prop5nat` holds for every m, and `Bn_le` for m ≥ 1; only `prop5` assumes m ≥ 2, as the report does.
- Theorem 1 says Θ_p in the report. Here it is stated as inequalities for n ≥ n₀, with c, C and n₀ that exist; they are not written as formulas. In the even case L / log L is written `logb 2 n / logb 2 (logb 2 n)`. The upper bound in natural form, `G_upper`, needs no monotonicity of G_r: the trees of V_r(h) are restricted to the leaves 0, …, n − 1 directly.

**Natural numbers.** Subtraction of natural numbers is truncated in Lean. It appears in `a + b - 1` in Lemma 2 (exact unless a = b = 0) and in `n - 1` in `Wt` and in `nV h r - 1` (exact, since nV h r ≥ 1 for h ≥ 1). The statements of `chain_bound` and `prop3` have no subtraction. In Lemma 4, `r - 1` is exact since r ≥ 1; in `Bn` and `Mv` the subtractions are written as patterns r + 2 and are exact. `prop5` compares real numbers. In Theorem 1, `G (2 * p - 1) n` is exact since p ≥ 1, and the bounds compare real numbers. In the proof of `es_step`, `|X| - 1` is exact since X is not empty.

## The proof

**Lemma 1.** The report uses the numbers μ(i, j). The file uses induction on the tree instead (`cut`). For one plane tree t = (l, r) that agrees with the caterpillar on Z, there is a cut m such that the leaves of Z up to m form a chain of type R and those from m on form a chain of type L.
- If Z lies in one subtree, the cut comes from that subtree.
- Otherwise m is the largest leaf of Z in l. Take three leaves of Z in l and a leaf d of Z in r. The quartet with d holds in the caterpillar, so the triple of the three leaves has type R. In the same way, three leaves of Z in r, together with m, give type L. A triple with leaves on both sides has type R if two leaves are on the left, and type L if two leaves are on the right.

For r trees with cuts m_0, …, m_(r−1), the leaf z goes into the set P_k with k = #{i : m_i < z}. The number k is between 0 and r. In P_k all leaves are on the same side of every cut, so P_k is a σ-chain.

**Lemma 2.** This follows the report.
- In the product, a triple from three blocks is the triple of the blocks (`trip_prod_top`), a triple from one block is the triple in the block (`trip_prod_same`), and two leaves of one block with a leaf of another block form the triple ab\|c (`trip_prod_two`).
- So the blocks met by a chain form a chain of t, and the leaves of a chain in one block form a chain of t′.
- In a chain of type L only the last block met can contain two leaves (`inc_uniq`). In a chain of type R only the first one can (`dec_uniq`).

**Proposition 3.** The proof is by strong induction on r.
- For r = 1, a chain of the balanced tree of height h has at most h + 1 leaves (`inc_node`, `dec_node` of the file of AMR-2026-062).
- For r + 2, a chain of W_(r+2) with σ_0 = σ_1 has at most two leaves (the combs). Any chain of W_(r+2) has at most h + 1 leaves: for r = 0 it has at most h leaves, and for r ≥ 1 it is a chain of V_r.
- Lemma 2 then gives, for the product with k factors (k ≤ h), at most k + 1 leaves for constant σ and at most h + 1 leaves for any σ.
- The second statement of Proposition 3 is Lemma 1 (`agree_le`).

**Lemma 4 (version 2).** The proof follows the report, written with rooted triples.
- *The cuts* (`setcut`). For each tree, the vertex that spans X cuts X at a number p: two leaves of X after p form a triple with every leaf of X up to p, and two leaves up to p form a triple with every leaf after p. The r cuts divide X into the r + 1 sets of Lemma 1, and the largest one, J_0, has at least |X|/(r + 1) leaves. A tree is in A if J_0 lies after its cut, and then the first leaf of X is outside the clade of every subset of J_0; otherwise it is in B, and the last leaf is outside.
- *Pieces.* For a tree in A, the piece of a leaf j is j together with the leaves y with jy\|N, where N is the last leaf of X. These are the leaves in the clade hanging off the path to N that contains j. For a tree in B the first leaf of X takes the place of N. The last leaf, or the first one, lies outside the clade of every subset of a piece (`exc_piece`).
- *The procedure* (`proc`) is an induction on the number of active trees. If all trees of A, or all trees of B, are inactive, this gives (A). If some active tree has a piece with at least |J|/(2M) leaves of J, then J is replaced by this piece and the tree becomes inactive. Both A and B still have active trees, so at most r − 2 replacements were made before, and |J| keeps the bound.
- *Case 2.* All pieces of an active tree a of A and an active tree b of B have fewer than |J|/(2M) leaves of J. Every leaf of J is related to fewer than |J|/M leaves of J by being in the same piece of a or of b. A greedy choice (`greedy`) gives at least M leaves of J, no two in the same piece of a or of b. In a plane tree, two leaves u < v < N in different pieces form the triple u\|vN (`tripL`); so these leaves form a chain of type L in a and, in the same way, of type R in b. The report takes the leaves one after another along the order; the greedy choice gives the same bound.

**Proposition 5 (version 2).** The proof follows the report.
- *The iteration* (`iter`). Lemma 4 is applied at most 2m times. Each time (A) holds, the first or the last leaf x is put aside and the set is replaced by Y. The leaves put aside as first leaves form a chain of type L in every tree, and those put aside as last leaves form a chain of type R. After 2m steps one of the two sets has m leaves.
- *The case (B)* uses the induction hypothesis for the caterpillar and the other r − 2 trees on Z, with |Z| ≥ M > `Bn m (r - 2)`. On Z the trees a and b are caterpillars with the order of Z (`agreeT_of_inc`, `agreeT_of_dec`).
- *The numbers.* `Bn_le` shows `Bn m r ≤ 2 ^ ar m r`, as in the report: M ≤ 2^(a_(r−2)(m) + 1), and then (r + 1)(2M)^(r−1) ≤ 2^(a_r(m)/(2m)).

**Theorem 1 (version 3).** The proof follows Section 6 of the report.
- *One leaf order* (`es_step`, `es_iter`). In a tree, a leaf between two others in the left-to-right order is not outside their clade (`trip_pos`). The Erdős–Szekeres theorem, applied to the positions of the leaves of X, gives Y with |X| ≤ |Y|² whose order of ℕ is the left-to-right order or its reverse; so the tree is plane on Y. This is done for the r trees one after another.
- *Lemma 4 and Proposition 5 on Y* (`lemma4G`, `prop5G`). The proofs of `lemma4` and `prop5` use planarity only through triples of leaves of X, and the cut of X at the root (`setcutG`): if X meets both subtrees, no leaf of X in one subtree lies between two leaves of X in the other. So they hold for trees that are plane on X, with the same proofs. Since log |Y| ≥ 2^(−r) log n, Proposition 5 gives the lower bound `agree_lower` and `G_lower`.
- *The upper bound* (`G_upper`). The trees of V_r(h) are restricted to 0, …, n − 1 (`prune_spec` of the file of AMR-2026-062); the restricted trees induce the same quartets on these leaves, and Proposition 3 bounds every common agreement set.
- *The order of the caterpillar* (`Gc_eq`). For n ≥ 1, `GOKc r n m` and `GOK r n m` are equivalent (`GOKc_iff`). One direction takes the caterpillar of the order of ℕ. For the other, the trees are renamed by x ↦ the number of leaves y with f(y) < f(x), a bijection of {0, …, n − 1}; the agreement set found for the renamed trees is pulled back. For n = 0 both functions are 0.
- *The arithmetic* (`thm1_odd`, `thm1_even`). By induction, a_(2p−1)(m) ≤ A m^p and a_(2p)(m) ≤ A m^p log m for m ≥ 2 (`ar_odd_le`, `ar_even_le`). For the lower bound, m is the integer part of (y / 2B)^(1/p) with y = L (odd case) or y = L / log L (even case) and B = 2^r A (`floor_pick`). For the upper bound, h is the least integer at least L^(1/p) (odd case: |V_(2p−1)(h)| = 2^(h^p) ≥ n) or (a p L / log L)^(1/p) with a = 4 / (log_e 2)² + 2 (even case: |V_(2p)(h)| = h^(h^p) ≥ n). The even case uses (log₂ x)² ≤ 4x / (log_e 2)² for x ≥ 1 (`logb_sq_le`).

## The copy of the Erdős–Szekeres theorem

The Archive of Mathlib, which contains the Erdős–Szekeres theorem, is not compiled into the Mathlib library, so the theorem cannot be imported. The file contains a copy of the Mathlib file `Archive/Wiedijk100Theorems/AscendingDescendingSequences.lean` at commit `0df444a360eaa60ab8c11dca51a86af692955474`, between `section ErdosSzekeres` and `end ErdosSzekeres`. The copy is unchanged, except that its `import` lines were moved to the top of the file (one of them, `Mathlib.Order.Interval.Finset.Nat`, was already there). Its copyright notice is kept: Copyright (c) 2020 Bhavik Mehta, released under the Apache 2.0 license as described in the file `LICENSE` of Mathlib. The rest of the file uses only the theorem `Theorems100.erdos_szekeres` from it.

## Checking

```
lean SeveralTrees.lean
```

The check needs Lean 4 v4.33.1 and Mathlib at commit 0df444a, with Mathlib on the `LEAN_PATH`. On the machine of the report the check took 24 seconds and used 3.8 GB of memory. The file is checked as one file; it does not import the file of AMR-2026-062, but contains it.
