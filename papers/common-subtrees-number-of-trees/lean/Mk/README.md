# Lean: Theorem 1 for M_k(m), Lemma 6, Proposition 7, Theorem 2 and Corollary 3(b) (versions 5 and 6)

The files in this folder prove, in Lean 4 with Mathlib, the following results of the report (`../../paper.md`), all for the number M_k(m) itself:

- Theorem 1 (version 5);
- Lemma 6, Proposition 7 and Theorem 2 (version 6);
- Corollary 3(b) with the constants c = 1/8 and C = 8: the lower bound (version 5) and the upper bound (version 6);
- the inequality (1) and the lower bound log log M_k(m) ≥ k − 1 of the proof of Corollary 3 (versions 6 and 5).

They have no `sorry`. All theorems use only the axioms `propext`, `Classical.choice` and `Quot.sound` (see `#print axioms` at the end of each file). The asymptotic statements of Corollary 3(a), which the text derives from (1) and the lower bound, are not stated in Lean. Part (c), which is quoted from the literature, is not formalized.

## What is proved

Logarithms are `Real.logb 2`, to base 2 as in the report.

| Theorem | File | Statement |
|---|---|---|
| `thm1_Mk` | `Theorem1Mk.lean` | Theorem 1: for k ≥ 2 and m ≥ 4, (m − 3)^(2^(k−1)) < `Mk k m`. |
| `thm1_053` | `Theorem1Mk.lean` | The same as a statement on trees: for K ≥ 1 and m ≥ 4, `¬ MkProp (K + 1) m ((m - 3) ^ (2 ^ K))`, that is, there are K + 1 trees with the leaves 0, …, (m − 3)^(2^K) − 1 that agree on no m leaves (they are caterpillars). |
| `lemma6` | `Lemma6.lean` | Lemma 6 (version 6): let k ≥ 2, q ≥ 1, M ≥ 1 and 1 ≤ u ≤ k. Let `t 0, …, t (u-1)` be plane trees with distinct leaves which contain a set X with \|X\| ≥ 256 k³ q M. Then (C) or (D) holds. (C): some `t v` is a comb (`IncCh` or `DecCh`) on a set Z ⊆ X with \|Z\| ≥ M. (D): there are q pairwise disjoint sets Y ⊆ X with at least two leaves each, which are separated in every `t v` (`SepT`) and of which none has a leaf between two leaves of another. |
| `prop7c` | `Prop7.lean` | Proposition 7 (version 6): let k ≥ 2, u ≤ k and m ≥ 2. Let `t 0, …, t (u-1)` be plane trees with distinct leaves which contain X, with F(u, m) ≤ log \|X\| (`Fk (Dk k) u m`, D = 10 + 3 log k). Then there is S ⊆ X with m elements on which every `t v` has the quartets of the caterpillar of the order of ℕ (`AgreeCT`); so the caterpillar and the u trees agree on S. |
| `caseD` | `Prop7.lean` | Case (D) of the proof of Proposition 7: from an agreement set S′ of at least two representatives, one leaf from each set, the two extra leaves give an agreement set with \|S′\| + 2 elements. |
| `G_bound` | `Thm2.lean` | The bound in the proof of Theorem 2: F(u, m) + D ≤ (D + log m) · C(u + ⌊m/2⌋ − 1, u) for m ≥ 2. |
| `thm2_main` | `Thm2.lean` | Any k ≥ 2 trees with the leaves 0, …, n − 1, where log n ≥ 2^(k−1) F(k, m), agree on some m ≥ 2 leaves. |
| `thm2_053` | `Thm2.lean` | Theorem 2: for k, m ≥ 2, log M_k(m) ≤ 1 + 2^(k−1) (10 + 3 log k + log m) C(k + ⌊m/2⌋ − 1, k). |
| `cor3_eq1` | `Cor3Upper.lean` | Inequality (1) of the proof of Corollary 3: for k, m ≥ 2, log log M_k(m) ≤ k + log(10 + 3 log k + log m) + log C(k + ⌊m/2⌋ − 1, k). |
| `cor3b_upper` | `Cor3Upper.lean` | Corollary 3(b), upper bound, with C = 8: for k, m ≥ 2, log log M_k(m) ≤ 8 · k · log(2 + m/k). |
| `loglog_ge_k` | `Cor3Lower.lean` | For k ≥ 2 and m ≥ 5, k − 1 ≤ log log M_k(m) (the lower bound in the proof of Corollary 3). |
| `cor3b_lower` | `Cor3Lower.lean` | Corollary 3(b), lower bound, with c = 1/8: for k ≥ 2 and m ≥ 5, (1/8) · k · log(2 + m/k) ≤ log log M_k(m). |
| `cor3b` | `Cor3.lean` | Corollary 3(b): for k ≥ 2 and m ≥ 5, (1/8) k log(2 + m/k) ≤ log log M_k(m) ≤ 8 k log(2 + m/k). |
| `lt_mk_V`, `nV_ge` | `Cor3Lower.lean` | The step from [1, Proposition 3]: if k ≥ 2, m ≥ 2, h ≥ 1 and k(h + 1) < m, then \|V_(k−1)(h)\| < M_k(m); and \|V_r(h)\| ≥ 2^(h^⌈r/2⌉) for h ≥ 2 (with ⌈r/2⌉ written `(r + 1) / 2`). |
| `mkprop_iff_mast`, `mk_least` | `MkBasic.lean` | For n ≥ 1: any k trees on n leaves agree on m leaves (`MkProp k m n`) if and only if m ≤ `mast k n`. For k, m ≥ 2, `Mk k m` is the least n ≥ 1 with mast_k(n) ≥ m, as M_k(m) is defined in [1]. |
| `mk_spec`, `mk_le_iff`, `mk_le_iff_mast`, `lt_mk`, `mast_mono` | `MkBasic.lean` | The other relations: `MkProp k m (Mk k m)`; for n ≥ 1, `Mk k m ≤ n` ↔ `MkProp k m n` ↔ m ≤ `mast k n`; if `MkProp k m n` fails, then n < `Mk k m`; mast_k(n) is non-decreasing in n ≥ 1. |

**Natural numbers.** Subtraction of natural numbers is truncated in Lean. In the statements, k − 1 and m − 3 are not truncated, since k ≥ 2 and m ≥ 4; in ⌊m/2⌋ − 1 and k + ⌊m/2⌋ − 1 (written `m / 2 - 1` and `k + m / 2 - 1`) there is no truncation either, since m ≥ 2. In the definition of F, m − 2 is used only for m ≥ 4. `m / 2` and `(r + 1) / 2` are divisions of natural numbers rounded down. In `cor3b_lower`, `cor3b_upper` and `cor3b`, m/k is the quotient of real numbers.

**Logarithms.** `Real.logb 2 0 = 0` in Lean. In the statements the arguments of the logarithms are positive: M_k(m) ≥ m ≥ 2 (from `mk_spec` and `mkprop_le`), so log M_k(m) ≥ 1. (The proof of `cor3_eq1` treats the case log M_k(m) = 0, which does not occur, with the value at 0.)

**Lemma 6, (D).** The report says that the sets Y_1, …, Y_q are intervals of X. The Lean statement says less: no leaf of one of the sets lies between two leaves of another. This is what the proof of Proposition 7 uses (the two extra leaves are the first two and the last two of the m leaves). The sets are cells of the classes (they are intervals of the leaves that are in no tiny class, not necessarily of X).

## Definitions

The definitions are those of the Lean file of AMR-2026-052, version 5 (`SeveralTrees.lean`, see below), whose README explains them:

- `BT` are binary trees with natural numbers at the leaves, `WF` says that the leaves are distinct, `Plane T` says that at every vertex the leaves on the left are smaller than those on the right (the leaf order is the order of ℕ), and `AgreeTT T U S` says that T and U induce the same unrooted tree on S.
- `MkProp k m n`: for all trees t 0, …, t (k−1) with distinct leaves and the leaves 0, …, n − 1, there is a set S ⊆ {0, …, n − 1} with m elements on which all of them induce the same unrooted tree as t 0.
- `Mk k m` is the least n ≥ 1 with `MkProp k m n`, and `mast k n` is the largest m ≤ n with `MkProp k m n`.
- `IncCh T Z` and `DecCh T Z` say that all triples of Z in T are of type L, or all of type R: T is a comb on Z. `SepT T A B` says that two leaves of A form a rooted triple with every leaf of B, so A lies in a clade without leaves of B.
- `AgreeCT T S` says that every quartet of four distinct leaves of S is the same in T and in the caterpillar of the order of ℕ (`Qc`). By `agreeT_iff` of that file this is agreement as defined in the report.

This is M_k(m) of Section 1: the least n such that any k unrooted binary trees on the same n labelled leaves have a common induced subtree with m leaves. Trees on n leaves are taken with the leaves 0, …, n − 1; this is no restriction after renaming. `mk_least` shows that `Mk` is also M_k(m) as defined in [1], through mast_k.

New definitions of version 6: `Fk D u m` is F(u, m) of Section 4 (F(0, m) = log m, F(u, m) = log m for m ≤ 3, F(u, m) = F(u − 1, m) + F(u, m − 2) + D for u ≥ 1 and m ≥ 4), and `Dk k` is D = 10 + 3 log k.

## The files

They are built in this order; each file imports earlier files (`Lemma6.lean` imports only `SeveralTrees.lean`).

1. `SeveralTrees.lean`: the Lean file of AMR-2026-052, version 5, unchanged (the same SHA-256 as `../../../common-subtrees-of-several-trees/lean/SeveralTrees.lean`). It contains `Mk`, `MkProp`, `mast`, the tuple V_r(h) (`V`, `nV`), Proposition 3 of [1] in the form `G_upper`, `mast_le_Gc`, `Gc_eq`, the classes, groups and cells of [1, Section 5] (`cls`, `allg`, `cell_step`), the blocks (`uag_blocks`), the Erdős–Szekeres step (`es_iter`), `normalize` and `thm3_main`.
2. `CaterpillarsThm1.lean`: lines 1 to 1581 of `../Caterpillars.lean` (the part up to `amr053_theorem1` and its `#print axioms`). Only the line `import Mathlib` is replaced by 15 imports of parts of Mathlib, which keeps the memory use low, and two comment lines are added at the top.
3. `MkBasic.lean`: the relations between `MkProp`, `mast` and `Mk`.
4. `Theorem1Mk.lean`: Theorem 1 for `Mk`. The caterpillars of `amr053_theorem1` are built as trees with the leaves 0, …, N − 1 (`catOrd`), and agreement is compared by quartets (`agreeTT_iff`).
5. `Cor3Lower.lean`: the lower bounds, as in the proof of Corollary 3 in Section 4 (for m < 12k Theorem 1; for m ≥ 12k the tuple V_(k−1)(h) with h = ⌊(m − 1)/k⌋ − 1).
6. `Lemma6.lean` (version 6): Lemma 6. τ = \|X\|/(2kq); every tree is heavy. *Case 1*: if the classes with fewer than 8k leaves of one tree have more than \|X\|/(4k) leaves together, there are fewer than 8kq groups (`allg_count`), so one group has more than \|X\|/(32k²q) leaves in such classes (`tiny_group`), hence more than \|X\|/(256k³q) ≥ M of these classes, and one leaf from each gives a comb (`comb_of_group`). *Case 2*: `cell_step` of the file of [1], with θ = 8k and at least two leaves per cell, gives q cells that are pairwise in different classes of every tree; as the classes of a tree are intervals of X, no leaf of one cell lies between two leaves of another.
7. `Prop7.lean` (version 6): Proposition 7, by induction on u + m. q and M are the least integers with log q ≥ F(u, m − 2) and log M ≥ F(u − 1, m), so that 256 k³ q M ≤ 2^F(u, m) ≤ \|X\|. *Case (C)*: the tree that is a comb on Z agrees with the caterpillar on every subset of Z (`agreeT_of_inc`, `agreeT_of_dec`); it is moved to the last place (`Equiv.swap`), and the induction hypothesis for the other u − 1 trees is applied to Z. *Case (D)*: the induction hypothesis for m − 2 is applied to the set of the least elements of the q sets, and `caseD` adds the second leaves z₁′ and z′ₘ₋₂. For `caseD` the caterpillar on the m leaves is rooted between its two last leaves and the rest (`T* = node (catS S″) (node zl zl')`, the same unrooted tree by `UEq.rot`); in this rooted tree both pairs z₁z₁′ and zₘ₋₂z′ₘ₋₂ are clades, so the sets are separated in it as in the trees, and `uag_blocks` of the file of [1], applied to T* and one tree at a time, gives agreement on the m leaves.
8. `Thm2.lean` (version 6): `G_bound` by induction (the recursion of the binomial coefficients); `prop7c_on`, Proposition 7 for trees that are plane on a set (through `normalize`); `thm2_main`, which is `thm3_main` of the file of [1] with Proposition 7 of this report in place of that of [1] (the leaves are renamed by their positions in the first tree, and the Erdős–Szekeres step `es_iter` gives N ≥ n^(1/2^(k−1)) leaves on which all k trees have the same order); and `thm2_053`, with n the least integer with log n ≥ 2^(k−1) F(k, m), so log n ≤ 1 + 2^(k−1) F(k, m).
9. `Cor3Upper.lean` (version 6): `cor3_eq1` from Theorem 2 with 1 + x ≤ 2x; `cor3b_upper` from (1) with x = m/k and ℓ = log(2 + x) ≥ 1: log(10 + 3 log k + log m) ≤ log(11 + 4 log k) + log ℓ ≤ (4k − 1) + ℓ, and log C(k + s, k) ≤ k (2 + ℓ), from C(n, k) ≤ n^k/k! and k^k/k! ≤ e^k ≤ 4^k; then k + (4k − 1 + ℓ) + k(2 + ℓ) ≤ 8kℓ.
10. `Cor3.lean` (version 6): the two bounds together.

## Versions and how to check

- Lean `v4.33.1` (`leanprover/lean4:v4.33.1`).
- Mathlib at commit `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`).

No Lake project is included. To check the files:

1. Build Mathlib at the commit above, for example with `lake exe cache get` in a Mathlib checkout.
2. Set `LEAN_PATH` to the directories with the compiled `.olean` files of Mathlib and its dependencies (`.lake/build/lib/lean` of Mathlib and of each package in `.lake/packages`), followed by a directory `build` in this folder.
3. Run, in this folder:

```
mkdir -p build
for f in SeveralTrees CaterpillarsThm1 MkBasic Theorem1Mk Cor3Lower Lemma6 Prop7 Thm2 Cor3Upper Cor3; do
  lean -o build/$f.olean $f.lean
done
```

Each step should print no errors. `SeveralTrees.lean` and `CaterpillarsThm1.lean` print warnings (unused simp arguments, deprecated names and the like); the other files print none. Each file prints the output of its `#print axioms` lines. On an Apple M4 Max the ten steps took 36, 14, 4, 4, 6, 7, 6, 4, 6 and 4 seconds, with at most 4.3 GB of memory.

`SHA256SUMS` lists the checksums of the files in this folder.
