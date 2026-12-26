# Lean proof of Lemmas 1, 2, 4, Propositions 3, 5, 6, 7, Theorems 1, 2, 3 and Section 7

This folder has five Lean files: `SeveralTrees.lean` (versions 1 to 5), and `MkBasic.lean`, `Thm2Order.lean`, `Thm3LogLog.lean` and `Thm2Const.lean` (version 6), which import it, directly or through each other, and prove the last sentences of Theorems 2 and 3 (see *The files of version 6* below). `SeveralTrees.lean` is unchanged in version 6.

`SeveralTrees.lean` is a Lean 4 proof of ten results of the report (`../paper.md`, Sections 1 to 6) and of Section 7:

- Lemma 1: if the caterpillar and r plane trees agree on Z, then Z is a union of at most r + 1 chains;
- Lemma 2: the bounds for chains of a product t ⊗ t′;
- Proposition 3: every chain of V_r(h) has at most h + 1 leaves, so the caterpillar and the r trees of V_r(h) agree on at most (r + 1)(h + 1) leaves;
- Lemma 4: the alternative (A) or (B) for r plane trees on more than Λ = (r + 1)(2M)^(r−1) leaves;
- Proposition 5: if log N > a_r(m), then a caterpillar and r plane trees on N leaves with the same leaf order agree on m leaves;
- Theorem 1: G_(2p−1)(n) = Θ_p(L^(1/p)) and G_(2p)(n) = Θ_p((L / log L)^(1/p)) with L = log n, stated as explicit inequalities with constants that exist;
- Proposition 6: k plane trees with the same leaf order that do not agree on any m leaves have, in every set of at least 2^(s_j) leaves, a set of 2^j leaves on which they agree as rooted trees (0 ≤ j ≤ ⌈log m⌉);
- Proposition 7: k plane trees with the same leaf order on N leaves, with log N ≥ 3a_(k−1)(m) + (11 + 4 log k)⌈log m⌉ + 2 + log k, agree on m leaves;
- Theorem 3: log M_k(m) ≤ 1 + 2^(k−1)(3a_(k−1)(m) + (11 + 4 log k)⌈log m⌉ + 2 + log k) for all k, m ≥ 2;
- Theorem 2: mast_k(n) = Θ_k(G_(k−1)(n)), and mast_k(n) = Θ_k(L^(2/k)) for even k and Θ_k((L / log L)^(2/(k−1))) for odd k ≥ 3, stated as inequalities in the same way as Theorem 1;
- Section 7 (three trees): mast_3(n) ≤ 3(h + 1) for n ≤ h^h; the two trees A and B of V_2(h) described by the first position δ in which two words differ; A and B alone agree on the 2^h words over two letters; and the statements for k = 3 (the order L / log L of mast_3(n), the case with a caterpillar, and log M_3(m) = O(m log m)).

Version 1 of the file had Lemmas 1 and 2 and Proposition 3. Version 2 adds Lemma 4 and Proposition 5. Version 3 adds Theorem 1, with a copy of the Erdős–Szekeres theorem from Mathlib (see below), and a proof that the function `G` used there is G_r(n) of the report, where the caterpillar may have any leaf order (`Gc_eq`). Version 4 adds Section 5 (Propositions 6 and 7), Theorem 3 and Theorem 2. (In a first, unpublished build of version 4, `Mk` did not exclude n = 0, which made `thm3` trivial; the condition n ≥ 1 was added before publication.) Version 5 adds Section 7. Each version up to 5 adds its parts at the end; the earlier parts are unchanged, except that version 3 adds four `import` lines at the top.

Status: the definitions and statements of version 4 were compared with the report in ANS-670 (`../../../reviews/ANS-670-codex-mast-lean-faithfulness.md`), which found them faithful; the reviewer did not compile the file, the proofs of version 3 were not reviewed, and the part of version 5 was not reviewed. The file of version 5 was compiled twice by Claude (the whole file). The four files of version 6 were compiled twice by Claude. ANS-698 (`../../../reviews/ANS-698-codex-052-lean-v6.md`) compared seven statements of `Thm2Order.lean` and `Thm3LogLog.lean` with the report and found them adequate; the reviewer did not compile the files. `Thm2Const.lean` was added after ANS-698; ANS-706 (`../../../reviews/ANS-706-codex-052-thm2const.md`) compared its four theorems with the report and found them adequate, also without compiling.

The file has no `sorry`. The theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of the file).

Two results of the report are not in `SeveralTrees.lean`: the last sentence of Theorem 3 (log log M_k(m) = O(k log(km))), and the equivalent form of Theorem 2 for log M_k(m) (the order m^(k/2), or m^((k−1)/2) log m). Version 6 proves them in separate files (`Thm3LogLog.lean`, and `Thm2Order.lean` and `Thm2Const.lean`).

Of Section 7, two parts are not formalized as they are written. The upper bound is proved through Proposition 3 (`prop3`, `G_upper`), not by the four cases of the report; the description of A and B by δ (`sec7_A`, `sec7_B`) is proved, but the four cases that use it are not. The paragraph on the lower bound is an explanation with approximate quantities ("slightly larger", "of order", "about"); its exact content is in Propositions 6 and 7, Theorem 3 and Theorem 1 for r = 2, and the file states it for k = 3 (`sec7_cat`, `sec7_B7`, `sec7_Mk`).

## What is in the file

The file has six parts.

1. **The Lean file of AMR-2026-062, unchanged** (lines 3 to 6 and 11 to 5714; lines 1 and 2 import the logarithm and real powers from Mathlib, for Proposition 5, and lines 7 to 10 are imports of the Erdős–Szekeres file). This is version 7 of `OneCat.lean` from the note on one caterpillar and one binary tree (`../../common-subtrees-caterpillars-and-a-tree/lean/`). It contains the definitions used here: binary trees `BT`, rooted triples, quartets, the caterpillar of a set of leaves, agreement as unrooted trees (`AgreeT`), chains of type L and R (`IncCh`, `DecCh`), and the product of two trees (`prodT`). That README explains these definitions; the main points are repeated below.
2. **The results of versions 1 and 2** (Lemmas 1, 2, 4 and Propositions 3, 5), in the namespace `OneCat.S052`, unchanged from version 2 (lines 5715 to 7288).
3. **The Erdős–Szekeres theorem, copied from Mathlib** (lines 7290 to 7463), between `section ErdosSzekeres` and `end ErdosSzekeres`. See the section *The copy of the Erdős–Szekeres theorem* below.
4. **The results of version 3** (Theorem 1 and `Gc_eq`), in the namespace `OneCat.S052`, unchanged from version 3 (lines 7465 to 8699; lines 8666 to 8699 are the `#print axioms` lines of versions 1 to 3).
5. **The results of version 4** (Section 5, Theorems 3 and 2), in the namespace `OneCat.S052`, unchanged from version 4 (lines 8702 to 11287, followed by their `#print axioms` lines up to line 11312).
6. **The results of version 5** (Section 7), at the end, in the namespace `OneCat.S052` (lines 11315 to 11817). They come in three pieces, each followed by its `#print axioms` lines: the statements for k = 3 (lines 11315 to 11382), the two trees on two letters (lines 11385 to 11580), and the description by δ (lines 11583 to 11817).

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
| `prop6` | Proposition 6 (version 4). Under `P6Hyp k m t X0` (see below), for every j ≤ `Nat.clog 2 m` = ⌈log m⌉: every X ⊆ X0 with `2 ^ sq k m j ≤ |X|` contains S with `S.card = 2 ^ j` and `RAg t k S`. |
| `prop7` | Proposition 7 (version 4). For k ≥ 2, m ≥ 2, plane trees `t 0, …, t (k-1)` containing X0, and `3 * ar m (k - 1) + (11 + 4 * logb 2 k) * Nat.clog 2 m + 2 + logb 2 k ≤ logb 2 |X0|`, there is S ⊆ X0 with m leaves and `UAg t k S`. |
| `prop7_on` | Proposition 7 for trees that are plane on the set Y (`PlaneOn (t v) Y`) instead of plane trees (version 4). |
| `thm3_main` | Theorem 3, main step (version 4). For k ≥ 2, m ≥ 2 and trees `t 0, …, t (k-1)` with distinct leaves and the leaves 0, …, n − 1, if `2 ^ (k - 1) * B7 k m ≤ logb 2 n`, there is S ⊆ {0, …, n − 1} with m elements and `AgreeTT (t v) (t 0) S` for all v < k. |
| `thm3` | Theorem 3 (version 4): `logb 2 (Mk k m) ≤ 1 + 2 ^ (k - 1) * B7 k m` for k ≥ 2, m ≥ 2, where `B7 k m` = 3a_(k−1)(m) + (11 + 4 log k)⌈log m⌉ + 2 + log k. |
| `thm2_even` | Theorem 2, even k = 2p (version 4). For p ≥ 1 there are c > 0, C > 0 and n₀ such that for all n ≥ n₀, `c * L ^ (1/p) ≤ mast (2 * p) n ≤ C * L ^ (1/p)` with L = `Real.logb 2 n`. Here L^(1/p) = L^(2/k). |
| `thm2_odd` | Theorem 2, odd k = 2p + 1 (version 4). For p ≥ 1 there are c > 0, C > 0 and n₀ such that for all n ≥ n₀, `c * (L / logb 2 L) ^ (1/p) ≤ mast (2 * p + 1) n ≤ C * (L / logb 2 L) ^ (1/p)`. Here 1/p = 2/(k − 1). |
| `thm2_theta` | Theorem 2, first form (version 4). For k ≥ 2 there are c > 0 and n₀ such that for all n ≥ n₀, `c * Gc (k - 1) n ≤ mast k n ≤ Gc (k - 1) n`. |
| `mast_le_Gc`, `lower_mast` | `mast k n ≤ Gc (k - 1) n` for k ≥ 1; and m ≤ `mast k n` if 2 ≤ m ≤ n and `2 ^ (k - 1) * B7 k m ≤ logb 2 n` (version 4). |
| `rag_union`, `uag_blocks`, `assemble` | Agreement on unions of separated sets (version 4): rooted agreement on two sets separated in every tree gives rooted agreement on their union; rooted agreement inside blocks and unrooted agreement on representatives give unrooted agreement on the union of the blocks. |
| `cells_card`, `choose_cells`, `cell_step` | Cells (version 4): the number of cells is at most the number of classes; a greedy choice of cells in different classes of every tree; the step (a)/(d) of the proof at one scale. |
| `allg_count`, `gr_mono`, `pick_group` | Groups (version 4): fewer than 4|X|/τ groups (`length * τ + 2 * τ ≤ 4 * |X|`); each group is of type L or of type R; the choice of a level and a group in (b) and (c). |
| `descent` | The descent (version 4): the situation (S_i) of the proof (`Sit`) leads to a contradiction, by strong induction on i. |
| `sec7_upper` | Section 7, upper bound (version 5). For h ≥ 1 and n ≤ h ^ h, `mast 3 n ≤ 3 * (h + 1)`. The three trees are the caterpillar and the two trees of `V h 2`, restricted to 0, …, n − 1. |
| `sec7_order` | Section 7, the order of mast_3 (version 5). There are c > 0, C > 0 and n₀ such that for all n ≥ n₀, `c * (L / logb 2 L) ≤ mast 3 n ≤ C * (L / logb 2 L)` with L = `Real.logb 2 n` (`thm2_odd` for p = 1). |
| `sec7_cat` | Section 7, the case with a caterpillar (version 5): the same inequalities for `Gc 2 n`, the largest m such that a caterpillar and two trees on n leaves always agree on m leaves (`thm1_even_report` for p = 1). |
| `sec7_B7`, `sec7_Mk` | Section 7, the bound of Section 5 for k = 3 (version 5): there is D with `B7 3 m ≤ D * m * logb 2 m` for m ≥ 2, and there is D > 0 with `logb 2 (Mk 3 m) ≤ 1 + D * m * logb 2 m` for m ≥ 2. |
| `sec7_A`, `sec7_B` | Section 7, the trees A and B (version 5). For h ≥ 1 and a < b < c < h ^ h: in `V h 2 0` (A), `trip b c a` (the triple a\|bc) holds exactly when `fd h h a b ≤ fd h h b c`, and `trip a b c` (ab\|c) exactly when `fd h h b c < fd h h a b`; in `V h 2 1` (B) the same with `<` in place of `≤` (a\|bc exactly when `fd h h a b < fd h h b c`, ab\|c exactly when `fd h h b c ≤ fd h h a b`). |
| `fd_spec` | `fd N k a b` is the first position in which the words a ≠ b of length k in base N differ (version 5): it is at most k, the digits (`dig`) before it are equal, and the digits in it are different. |
| `sec7_two_trip`, `sec7_two_trees` | Section 7, two trees (version 5). For h ≥ 2, the two trees of `V h 2` have the same rooted triples on the set `bw h h` of words over the letters 0, 1, and there is S ⊆ {0, …, h ^ h − 1} with `S.card = 2 ^ h` and `AgreeTT (V h 2 0) (V h 2 1) S`. |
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

**Agreement of k trees (version 4).** For a tuple `t : ℕ → BT` and k:
- `UAg t k S`: for all v < k, every quartet of four distinct leaves of S is the same in `t v` and in `t 0`. So the k trees agree on S as unrooted trees; by `agreeTT_iff`, `UAg t k S` is equivalent to `AgreeTT (t v) (t 0) S` for all v < k when S is contained in the leaves.
- `RAg t k S`: for all v < k, every rooted triple of three distinct leaves of S is the same in `t v` and in `t 0`. This is the rooted agreement of Proposition 6 in the form of triples. A separate lemma stating that it is the same as the isomorphism of the induced rooted trees is not in the file; it follows from `prune_some`, `determ` and `iso_trip` (ANS-670). It is used only inside the proof, and `uag_of_rag` gives unrooted agreement from it.
- `SepT T A B`: two distinct leaves of A form the triple xy\|z with every leaf z of B. For disjoint A and B, `SepT T A B ∧ SepT T B A` says that A and B lie in disjoint clades (they are separated).

**The hypotheses of Proposition 6 (version 4).** `P6Hyp k m t X0` says: k ≥ 2, m ≥ 2, the trees `t 0, …, t (k-1)` have distinct leaves, are plane trees (`Plane`, so they have the same leaf order, the order of ℕ) and contain the set X0, and `UAg t k S` holds for no S ⊆ X0 with m elements. `P6 k m t X0 j` is the conclusion for one j.

**Classes and groups (version 4).** For a tree T, a set X of leaves of T and a real τ:
- `Heavy τ X T`: T has more than τ leaves in X.
- `cls τ X T`: the τ-classes, the sets `leaves(v) ∩ X` (nonempty) for the highest vertices v with at most τ leaves in X. They partition X; in a plane tree they are intervals of X (`cls_convex`), and distinct classes are separated (`cls_sep`).
- `gr τ X T` and `allg τ X T`: the groups. Going down a chain of heavy vertices, the classes hanging off on the left form one group and those hanging off on the right another; at a vertex with two heavy children the chain ends, and the groups below are collected. `FamInc T F` (`FamDec T F`) says that leaves from three distinct sets of F form triples of type L (type R).

**Cells (version 4).** `Parts W k P τ` says that `P 0, …, P (k-1)` are partitions of W into nonempty intervals with at most τ elements. `cell W k P x` is the set of leaves of W in the same set as x in every partition; `cells W k P` is the set of cells. `mn C` is the least element of C. `ClsFam t k X Q τ` collects the properties of the classes used in the steps (a) and (d), and `tinyS Q θ` is the number of leaves in the classes with fewer than θ leaves.

**The numbers of Proposition 6 (version 4).** `mq m i` = (m + 2^i − 1) / 2^i = ⌈m / 2^i⌉. `lam k m i` = `ar (mq m i) (k - 1) + 11 + 4 * logb 2 k`, which is λ_(i+1) of the report. `sq k m` is s: `sq k m 0 = 0`, `sq k m 1 = 2 + logb 2 k`, `sq k m (i + 2) = sq k m (i + 1) + lam k m i`. `Lev k m i C` says that the class C has level i. `B7 k m` = `3 * ar m (k - 1) + (11 + 4 * logb 2 k) * Nat.clog 2 m + 2 + logb 2 k`, the bound of Proposition 7.

**M_k(m) and mast_k(n) (version 4).** `MkProp k m n` says that for all trees `t 0, …, t (k-1)` with distinct leaves and with the leaves 0, …, n − 1, there is S ⊆ {0, …, n − 1} with m elements such that `AgreeTT (t v) (t 0) S` for all v < k; then all k trees induce the same unrooted tree on S. `Mk k m` is the least n ≥ 1 with `MkProp k m n` (`sInf`); this is M_k(m) of the report, which defines it as the least n with mast_k(n) ≥ m (for n ≥ 1 the two conditions say the same; this is not proved in the file; since version 6 it is `mkprop_iff_mast` in `MkBasic.lean`). The condition n ≥ 1 is needed: a tree has at least one leaf, so there are no trees with the leaves 0, …, n − 1 for n = 0, and `MkProp k m 0` holds trivially. `mast k n` is the largest m ≤ n with `MkProp k m n` (`Nat.findGreatest`); this is mast_k(n). Trees on n leaves are taken with the leaves 0, …, n − 1, which is no restriction after renaming.

**Words and the trees of Section 7 (version 5).** The leaves 0, …, h^h − 1 of `V h 2` are read as the words of length h over h letters: x is the word of its digits in base h, the most significant digit first. The letters are 0, …, h − 1 (the report uses 1, …, h). `dig N k p x` = x / N^(k − p) mod N is the digit in position p (1 ≤ p ≤ k). `fd N k a b` is defined by recursion on k: it is 1 if the first digits differ, and 1 plus `fd` of the remaining digits otherwise (1 for k = 0); `fd_spec` shows that it is δ(a, b), the first position in which a and b differ. `bw N k` is the set of words of length k over the letters 0 and 1. `V h 2 0` is the power of left combs and `V h 2 1` the power of right combs, so they are the trees A and B of Section 7; `sec7_A` and `sec7_B` prove the description of the report. The report writes the triple of leaves i < j < l as i\|jl or ij\|l; in the file these are `trip j l i` and `trip i j l`.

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
- Proposition 6 (version 4) is stated for plane trees that contain the set X0, as for Lemma 4. Agreement is stated with quartets (`UAg`) and the rooted agreement of the conclusion with rooted triples (`RAg`); see *Agreement of k trees*. The numbers ⌈m / 2^i⌉ and ⌈log m⌉ are `mq m i` and `Nat.clog 2 m`.
- In Section 5 the report counts the groups through the number b of heavy vertices without heavy children. The file defines the groups by recursion on the tree (`gr`) and proves `length * τ + 2 * τ ≤ 4 * |X|` by induction, which gives fewer than 4|X|/τ groups, as in the report.
- In (a) and (d) the cells are formed from the classes that are not tiny, restricted to W. The number of cells is bounded through the least leaves: the least leaf of a cell is the least leaf of one of its classes (`cells_card`). In (a) the two cells are chosen by the same greedy lemma as the q cells in (d) (`choose_cells`).
- The situation (S_i) is the structure `Sit`. Its size condition is written `(1/2)^(i0 - i) * 2^(s_(i0+1)) / (64 k²) ≤ |X'|`, the same number as in the report. The descent is a strong induction on i.
- Proposition 7 is also proved for trees that are only plane on the set Y (`prop7_on`): the tree is restricted to Y (`prune`) and its children are swapped so that it becomes a plane tree (`srt`, `normalize`).
- Theorem 3 (version 4). The trees are rooted trees read as unrooted trees (see *Trees*), so no rooting step is needed. For the common leaf order, the leaves are renamed by their positions in the first tree (`pos`); then the first tree is plane on all leaves, and the Erdős–Szekeres step is used for the other k − 1 trees (`es_iter`), which gives |Y|^(2^(k−1)) ≥ n. The report's integer n with R ≤ log n ≤ R + 1 is ⌈2^R⌉.
- Theorem 2 says Θ_k in the report. Here it is stated as inequalities for n ≥ n₀, with constants that exist (`thm2_even`, `thm2_odd`), and in the first form as `c * Gc (k - 1) n ≤ mast k n ≤ Gc (k - 1) n` (`thm2_theta`). The lower bounds use Theorem 3 through `lower_mast`; the upper bounds use `mast_le_Gc` and Theorem 1.
- Section 7 (version 5). The letters of the words are 0, …, h − 1 instead of 1, …, h. `sec7_upper` holds for h ≥ 1 (the report takes h ≥ 2), and directly for every n ≤ h^h, which is the monotonicity step of the report. The k = 3 statements are inequalities for n ≥ n₀ with constants that exist, as in Theorems 1 and 2.

**Natural numbers.** Subtraction of natural numbers is truncated in Lean. It appears in `a + b - 1` in Lemma 2 (exact unless a = b = 0) and in `n - 1` in `Wt` and in `nV h r - 1` (exact, since nV h r ≥ 1 for h ≥ 1). The statements of `chain_bound` and `prop3` have no subtraction. In Lemma 4, `r - 1` is exact since r ≥ 1; in `Bn` and `Mv` the subtractions are written as patterns r + 2 and are exact. `prop5` compares real numbers. In Theorem 1, `G (2 * p - 1) n` is exact since p ≥ 1, and the bounds compare real numbers. In the proof of `es_step`, `|X| - 1` is exact since X is not empty. In version 4: `k - 1` is exact since k ≥ 2 (k ≥ 1 in `mast_le_Gc`); `m + 2 ^ i - 1` in `mq` is exact since 2^i ≥ 1; `i0 - i` and `i - i'` in Section 5 are exact since i < i0 and i' < i; `2 * p - 1` and `2 * p + 1 - 1` in Theorem 2 are exact since p ≥ 1. In version 5: `3 - 1` = 2; `h - 1` in the combs is exact since h ≥ 1; `k - p` in `dig` is exact for p ≤ k, which is the case in `fd_spec`, and `k + 1 - p = k - (p - 1)` is used there only for 2 ≤ p ≤ k + 1. The bounds of Propositions 6 and 7 and of Theorems 2 and 3 compare real numbers.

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

**Section 5 (version 4).** The proof follows Section 5 of the report.
- *Separated sets* (`rag_union`). If S_1 and S_2 lie in disjoint clades in every tree, a triple with two leaves in S_1 and one in S_2 is xy\|z in every tree, and a triple with leaves in S_1 only is decided by the agreement on S_1.
- *Blocks* (`uag_blocks`, `assemble`). If the leaves of U lie in blocks that are pairwise disjoint and separated in every tree, a quartet of U with leaves in four blocks is the quartet of the representatives; with two leaves in one block and two in two other blocks it holds in every tree; with leaves in two blocks it is decided by the block structure or by the rooted agreement in a block. So unrooted agreement on the representatives and rooted agreement in the blocks give unrooted agreement on U.
- *Classes and groups* (`cls`, `gr`). The classes are separated, are intervals in a plane tree, have at most τ leaves for τ ≥ 1, and every class is in a group (`allg_cover`). Along a chain, a class hanging off on the left lies to the left of the rest of the chain and is separated from it; this gives type L for the left groups (`gr_mono`), and type R for the right groups.
- *Cells* (`cell_step`). The leaves in tiny classes are at most |X|/4. The cells with fewer than β leaves have at most |X|/4 leaves together, because there are at most k|X|/θ cells and 4kβ ≤ θ (or β ≤ 1, when no cell is that small). Cells in different classes are chosen greedily (`choose_cells`); a chosen cell excludes only the cells in the k classes that contain it.
- *Levels and groups* (`pick_level`, `pick_group`). The tiny classes are divided by their levels i' < i. Since the sum of 2^(−(i−i')) is less than 1, some level has more than 2^(−(i−i')) |X|/(4k) leaves, and some group has at least the part 1/(number of groups) of these.
- *The descent* (`descent`). In (c) the new situation has a smaller level. In (d) the inequality (1) (`size_one`) gives q > 2^(a_(k−1)(⌈m/2^i⌉)) cells; their least leaves form a chain of type L or R of the tree t (`agreeT_of_inc`, `agreeT_of_dec`), Proposition 5 (`prop5G`) is applied to the other k − 1 trees, and the rooted agreement sets of the induction hypothesis are put into the cells (`assemble`). This gives unrooted agreement on 2^i ⌈m/2^i⌉ ≥ m leaves, a contradiction.
- *Proposition 7* (`prop7`). As in the report, a_(k−1)(x)/x is non-decreasing for k ≥ 2 (`ar_ratio`), so a_(k−1)(⌈m/2^i⌉) ≤ 2^(−(i−1)) a_(k−1)(m) for i ≥ 1 (`ar_mq_le`), and s_J ≤ 2 + log k + 3a_(k−1)(m) + (11 + 4 log k)J (`sum_ar_mq`, `sq_formula`). Proposition 6 with j = J gives a rooted agreement set of 2^J ≥ m leaves.
- *Theorem 2* (`thm2_even`, `thm2_odd`). From the bounds a_(2p−1)(m) ≤ A m^p and a_(2p)(m) ≤ A m^p log m, `B7 (2p) m ≤ D m^p` and `B7 (2p+1) m ≤ D m^p log m` (`B7_even`, `B7_odd`). The lower bounds are then obtained as in Theorem 1 (`lower_gen_odd`, `lower_gen_even`, with `floor_pick`).

**Section 7 (version 5).**
- *The upper bound* (`sec7_upper`). `mast 3 n ≤ Gc 2 n` (`mast_le_Gc`), `Gc 2 n = G 2 n` (`Gc_eq`), and `G 2 n ≤ 3(h + 1)` for n ≤ nV h 2 = h^h (`G_upper`, from Proposition 3). The report proves the bound for these trees by four cases on the types of a chain in A and B; the file uses the general chain bound of Proposition 3 instead.
- *A and B* (`sec7_A`, `sec7_B`). By induction on the number of factors: for a < b < c, if all three lie in one block the triple is that of the remainders and δ grows by 1 on both sides (`trip_prod_same`); if a, b lie in one block and c in a later one, the triple is ab\|c and δ(a, b) > 1 = δ(b, c) (`trip_prod_two`); if b, c lie in one block, the triple is a\|bc and δ(a, b) = 1 < δ(b, c); if the three blocks are different, the triple is that of the comb (`trip_prod_top`, `lc_left`, `rc_right`) and δ(a, b) = δ(b, c) = 1. A rooted tree has at most one of the triples a\|bc and ab\|c (`trip_excl`).
- *Two letters* (`sec7_two_trip`). By induction on the number of factors: three words over two letters cannot lie in three different blocks, so their triple is decided by the block pattern, which is the same in every tree of the product (`trip_prod_two`, `not_trip_prod_13`, `not_trip_prod_23`), or by the remainders. `sec7_two_trees` turns the equality of rooted triples into agreement through quartets (`agreeTT_iff`); `bw_card` counts 2^h words.
- *The statements for k = 3* (`sec7_order`, `sec7_cat`, `sec7_B7`, `sec7_Mk`) are `thm2_odd`, `thm1_even_report` and `B7_odd` for p = 1, and `thm3` with `sec7_B7`.

## The files of version 6

`MkBasic.lean`, `Thm2Order.lean`, `Thm3LogLog.lean` and `Thm2Const.lean` import `SeveralTrees.lean`, directly or through each other, and use its definitions (`Mk`, `MkProp`, `mast`, `ar`, `B7`, `nV`) and theorems (`thm3`, `B7_even`, `B7_odd`, `G_upper`, `mast_le_Gc`, `Gc_eq`, `nV_even`, `nV_odd`) without change. They add no definitions. Logarithms are `Real.logb 2`, to base 2 as in the report.

| Theorem | File | Statement |
|---|---|---|
| `thm3_loglog` | `Thm3LogLog.lean` | The last sentence of Theorem 3, with the constant 4: for k, m ≥ 2, log log M_k(m) ≤ 4 · k · log(k · m). |
| `ar_bound` | `Thm3LogLog.lean` | For m ≥ 2 and all r, a_r(m) + 2 ≤ (4m(r + 2))^(r+1). |
| `lower_mk` | `Thm2Order.lean` | For k ≥ 2, h ≥ 1 and k(h + 1) < m: \|V_(k−1)(h)\| < M_k(m) (`nV h (k - 1) < Mk k m`). |
| `pick_h` | `Thm2Order.lean` | For k ≥ 2 and m ≥ 4k, h = ⌊m/(2k)⌋ satisfies h ≥ 2, k(h + 1) < m and m ≤ 4kh. |
| `lower_even` | `Thm2Order.lean` | For p ≥ 1 and m ≥ 8p: m^p ≤ (8p)^p · log M_(2p)(m). |
| `lower_odd` | `Thm2Order.lean` | For p ≥ 1 and m ≥ (8p + 4)^2: m^p · log m ≤ 2 (8p + 4)^p · log M_(2p+1)(m). |
| `upper_even` | `Thm2Order.lean` | For p ≥ 1 there is C > 0 with log M_(2p)(m) ≤ C · m^p for all m ≥ 2. |
| `upper_odd` | `Thm2Order.lean` | For p ≥ 1 there is C > 0 with log M_(2p+1)(m) ≤ C · m^p · log m for all m ≥ 2. |
| `thm2_order_even` | `Thm2Order.lean` | The last sentence of Theorem 2 for k = 2p (p ≥ 1): there are c, C > 0 and m₀ with c · m^p ≤ log M_(2p)(m) ≤ C · m^p for all m ≥ m₀. The proof takes c = (8p)^(−p) and m₀ = 8p. |
| `thm2_order_odd` | `Thm2Order.lean` | The last sentence of Theorem 2 for k = 2p + 1 (p ≥ 1): there are c, C > 0 and m₀ with c · m^p log m ≤ log M_(2p+1)(m) ≤ C · m^p log m for all m ≥ m₀. The proof takes c = 1/(2 (8p + 4)^p) and m₀ = (8p + 4)^2. |
| `upper_even_explicit` | `Thm2Const.lean` | For p ≥ 1 and m ≥ 2: log M_(2p)(m) ≤ 4 · (32p)^p · m^p. |
| `upper_odd_explicit` | `Thm2Const.lean` | For p ≥ 1 and m ≥ 2: log M_(2p+1)(m) ≤ 19 · (32(p + 1))^p · m^p · log m. |
| `thm2_order_even_explicit` | `Thm2Const.lean` | For p ≥ 1 and m ≥ 8p: the bounds of `lower_even` and `upper_even_explicit` together. |
| `thm2_order_odd_explicit` | `Thm2Const.lean` | For p ≥ 1 and m ≥ (8p + 4)^2: the bounds of `lower_odd` and `upper_odd_explicit` together. |
| `ar_odd_bound`, `ar_even_bound` | `Thm2Const.lean` | For m ≥ 2: a_(2q+1)(m) + 2 ≤ (8(q + 1)m)^(q+1) for q ≥ 0, and a_(2p)(m) + 2 ≤ 3 (8(p + 1)m)^p · log m for p ≥ 0. |
| `mkprop_iff_mast`, `lt_mk` | `MkBasic.lean` | For n ≥ 1, `MkProp k m n` holds if and only if m ≤ `mast k n`; if `MkProp k m n` fails, then n < `Mk k m` (for k, m ≥ 2). |

The constants of the lower bounds are explicit. The constants of the upper bounds are explicit in `Thm2Const.lean`. In `Thm2Order.lean` the upper constants are existential in the statements: the proofs of `upper_even` and `upper_odd` obtain an existential D from `B7_even` and `B7_odd` of `SeveralTrees.lean`, which bound `B7 (2*p) m` by D m^p and `B7 (2*p+1) m` by D m^p log m. These lemmas use `ar_odd_le` and `ar_even_le`, whose constants are also existential.

*Proofs.* `thm3_loglog`: by `thm3`, log M_k(m) ≤ 1 + 2^(k−1) B ≤ 2^k B, where B = `B7 k m` is the bracket of Theorem 3. With `ar_bound` (by induction on r, two steps at a time), ⌈log m⌉ ≤ m and log k ≤ k, B ≤ 4 Q^k with Q = 4m(k + 1) ≤ 8km; so log log M_k(m) ≤ k + 2 + k(3 + log m + log k) ≤ 4k(log k + log m), since log k, log m ≥ 1. `lower_mk`: for n = \|V_(k−1)(h)\|, `mast_le_Gc`, `Gc_eq` and `G_upper` (Proposition 3) give mast_k(n) ≤ G_(k−1)(n) ≤ k(h + 1) < m, so the k trees do not always agree on m leaves (`mkprop_iff_mast`), and n < M_k(m) (`lt_mk`). `lower_even` and `lower_odd`: h = ⌊m/(2k)⌋ (`pick_h`), \|V_(2p−1)(h)\| = 2^(h^p) (`nV_odd`) and \|V_(2p)(h)\| = h^(h^p) (`nV_even`), with h ≥ m/(4k), and log h ≥ (1/2) log m when m ≥ (4k)^2. `upper_even` and `upper_odd`: `thm3` with `B7_even` and `B7_odd`, and 1 ≤ m^p, 1 ≤ m^p log m. `upper_even_explicit` and `upper_odd_explicit`: the recursion gives a_(r+2)(m) + 2 ≤ 4m(r + 3)(a_r(m) + 2) (`ar_step`), hence `ar_odd_bound` and `ar_even_bound` by induction; the rest of the bracket is at most (13 + 5k)m (`b7_rest`). So `B7 (2*p) m` ≤ 6 (8pm)^p and `B7 (2*p+1) m` ≤ 18 (8(p + 1)m)^p log m, and `thm3` gives the bounds, since 2^(2p−1) · 6 + 1 ≤ 4 · 4^p and 2^(2p) · 18 + 1 ≤ 19 · 4^p.

The text gives the last sentence of Theorem 2 as an equivalent form of the bounds for mast_k(n). The Lean proof does not go through these bounds: the lower bounds come directly from the tuple V_(k−1)(h) (Proposition 3) and the upper bounds from Theorem 3.

**Natural numbers.** Of the statements of version 6, only `lower_mk` has a subtraction, `k - 1`, which is exact since k ≥ 2. In `pick_h`, `m / (2 * k)` is the division of natural numbers rounded down. The seven main quantitative theorem conclusions of `Thm2Order.lean` and `Thm3LogLog.lean` (`thm3_loglog`, `lower_even`, `lower_odd`, `upper_even`, `upper_odd`, `thm2_order_even`, `thm2_order_odd`) and the conclusions of the theorems and lemmas of `Thm2Const.lean` compare real numbers. `lower_mk`, parts of `pick_h`, and several `MkBasic` lemmas concern natural numbers or propositions.

**Logarithms.** `Real.logb 2 0 = 0` in Lean. In the statements the arguments of the logarithms are positive: M_k(m) ≥ m ≥ 2 for k, m ≥ 2 (`mk_spec` and `mkprop_le` of `MkBasic.lean`), so log M_k(m) ≥ 1. (The proof of `thm3_loglog` also treats the case log M_k(m) = 0, which does not occur.)

**Axioms.** All theorems of the four files use only `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of each file). The files have no `sorry`.

**`MkBasic.lean`** is the file of the same name in the Lean folder of AMR-2026-053 (`../../common-subtrees-number-of-trees/lean/Mk/MkBasic.lean`), unchanged (the same SHA-256). It proves the relations between `MkProp`, `mast` and `Mk`.

## The copy of the Erdős–Szekeres theorem

The Archive of Mathlib, which contains the Erdős–Szekeres theorem, is not compiled into the Mathlib library, so the theorem cannot be imported. The file contains a copy of the Mathlib file `Archive/Wiedijk100Theorems/AscendingDescendingSequences.lean` at commit `0df444a360eaa60ab8c11dca51a86af692955474`, between `section ErdosSzekeres` and `end ErdosSzekeres`. The copy is unchanged, except that its `import` lines were moved to the top of the file (one of them, `Mathlib.Order.Interval.Finset.Nat`, was already there). Its copyright notice is kept: Copyright (c) 2020 Bhavik Mehta, released under the Apache 2.0 license as described in the file `LICENSE` of Mathlib. The rest of the file uses only the theorem `Theorems100.erdos_szekeres` from it.

## Checking

```
lean SeveralTrees.lean
```

The check needs Lean 4 v4.33.1 and Mathlib at commit 0df444a, with Mathlib on the `LEAN_PATH`. On the machine of the report the check took 35 seconds and used 4.1 GB of memory. The file is checked as one file; it does not import the file of AMR-2026-062, but contains it.

The files of version 6 are built in this order, with a directory `build` in this folder added at the end of the `LEAN_PATH`:

```
mkdir -p build
for f in SeveralTrees MkBasic Thm2Order Thm3LogLog Thm2Const; do
  lean -o build/$f.olean $f.lean
done
```

(`Thm3LogLog.lean` imports only `SeveralTrees.lean`, so it can also be built right after it; `Thm2Const.lean` imports `Thm2Order.lean` and `Thm3LogLog.lean`.) Each step should print no errors. `SeveralTrees.lean` prints warnings (unused simp arguments, deprecated names and the like); the four files of version 6 print none. Each file prints the output of its `#print axioms` lines. On an Apple M4 Max, `MkBasic.lean`, `Thm2Order.lean`, `Thm3LogLog.lean` and `Thm2Const.lean` took about 4, 12, 16 and 5 seconds, with at most 3.1 GB of memory.

`SHA256SUMS` lists the checksums of the files in this folder.
