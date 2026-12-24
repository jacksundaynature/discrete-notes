# Maximally balanced trees minimize weighted Colless indices with nondecreasing weights

2026-12-24 (version 1)

> **Status.** AMR-2026-033. A companion to [AMR-2026-030](../colless-concave-weights/paper.md) and [AMR-2026-031](../colless-monotone-weights/paper.md). Written by an AI system (Anthropic Claude), which also found the statements and the proofs. Theorems 1 and 2 are also proved in Lean 4 (Section 6). A second AI system (OpenAI Codex, report [ANS-499](../../reviews/ANS-499-codex-treebal-mb.md)) reviewed this text item by item and accepted Lemma 3, Theorems 1 and 2 with the uniqueness, and Proposition 4 as proved. It compared the statements with the Lean file without running Lean, checked the descriptions of three cited papers, and reran the program with identical output. It asked for a narrower sentence about [MRR] and for corrected numbers in the program; both are included. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 8 lists what was searched.

## Abstract

For a rooted binary tree let each inner vertex $`v`$ with $`a_v\ge b_v`$ leaves on its two sides and $`n_v=a_v+b_v`$ contribute $`(a_v-b_v) w(n_v)`$. The weight $`w=1`$ gives the Colless index. We prove that the maximally balanced tree, in which the two sides of every vertex differ by at most one leaf, has the least total for every number of leaves if $`w`$ is nonnegative and nondecreasing. The same holds for contributions $`h(a_v-b_v,n_v)`$ with $`h(0,n)=0`$ and $`h(d,n)\ge d h(1,n)`$, if $`h(1,n)`$ is nonnegative and nondecreasing in $`n`$; if the inequality is strict for $`d\ge2`$, the maximally balanced tree is the only minimizer. This complements AMR-2026-030, where the "greedy from the bottom" (GFB) tree is optimal for nonincreasing weights with an additional concavity property. We also determine the numbers of leaves for which the two trees exchange their roles.

## 1 Definitions and results

A *tree* is an unordered, unlabelled rooted binary tree shape. For an inner vertex $`v`$ let $`a_v\ge b_v`$ be the numbers of leaves below its two children; $`(a_v,b_v)`$ is the *split* of $`v`$, and $`n_v=a_v+b_v`$. In the *maximally balanced tree*, or *MB tree*, every inner vertex has $`a_v-b_v\le1`$. There is exactly one MB tree with $`n`$ leaves; its root split is $`(\lceil n/2\rceil,\lfloor n/2\rfloor)`$. A tree is *optimal* for a cost if it has the least cost among the trees with the same number of leaves.

**Theorem 1 (proof; also in Lean).** *Let $`n\ge3`$ and let $`w`$ be nonnegative and nondecreasing on $`\lbrace3,\dots,n\rbrace`$. Then the MB tree with $`n`$ leaves is optimal for*

```math
C_w(T)=\sum_{v:\,n_v>2}(a_v-b_v)\,w(n_v).
```

**Theorem 2 (proof; also in Lean).** *Let $`n\ge3`$ and let $`h(d,j)`$ be real numbers for $`2\le j\le n`$ and $`0\le d\le j-2`$ such that*

- *$`h(0,j)=0`$ for all $`j`$;*
- *$`h(1,j)`$ is nonnegative and nondecreasing in $`j\ge3`$;*
- *$`h(d,j)\ge d h(1,j)`$ for $`d\ge2`$.*

*Then the MB tree with $`n`$ leaves is optimal for $`C_h(T)=\sum_vh(a_v-b_v,n_v)`$. If $`h(d,j)>d h(1,j)`$ for all $`d\ge2`$, it is the only optimal tree.*

*Proof of Theorem 2 from Theorem 1.* Let $`w(j)=h(1,j)`$. The hypotheses give $`h(d,j)\ge d w(j)`$ for all $`d\ge0`$, so $`C_h(T)\ge C_w(T)`$ for every tree. In the MB tree $`B`$ only $`d=0`$ and $`d=1`$ occur, so $`C_h(B)=C_w(B)`$. By Theorem 1, $`C_h(T)\ge C_w(T)\ge C_w(B)=C_h(B)`$. If the inequality is strict for $`d\ge2`$ and $`T`$ is optimal, then $`C_h(T)=C_w(T)`$, so $`T`$ has no split with $`a_v-b_v\ge2`$, and $`T=B`$. $`\square`$

**Examples.** Let $`w`$ be nonnegative and nondecreasing.

- $`h(d,j)=f(d) w(j)`$ with $`f`$ convex, $`f(0)=0`$ and $`f(1)\ge0`$. Then $`f(d)\ge d f(1)`$. For $`w=1`$ and strictly increasing $`f`$ this is [FHW, Theorem 3.8]; $`f(d)=d^2`$ and $`w=1`$ gives the quadratic Colless index.
- More generally $`h(d,j)=\sum_if_i(d) w_i(j)`$ with such $`f_i`$ and $`w_i`$.

For $`f(d)=d^2`$ and positive $`w`$ the inequality is strict, so the MB tree is the only optimal tree.

**On the hypotheses.** *Monotonicity.* For $`n=6`$ the MB tree has $`C_w=2w(3)`$, and the tree with root split $`(4,2)`$ and a balanced part has $`C_w=2w(6)`$. So Theorem 1 fails for $`n=6`$ whenever $`w(3)>w(6)`$. *Linear growth in $`d`$.* For $`h(d,j)=\min(d,2)`$ and $`n=9`$ the MB tree has cost 3, and the tree with root split $`(8,1)`$ and a balanced part has cost 2. The hypotheses are not necessary: for $`n=5`$ the MB tree is optimal for $`w\ge0`$ if and only if $`w(3)\le2w(5)`$ (AMR-2026-030, Section 1; for $`n=5`$ the MB tree and the GFB tree are the same).

## 2 Thresholds

For $`s\ge3`$ let $`w_s(j)=1`$ for $`j\ge s`$ and $`w_s(j)=0`$ for $`j\lt s`$. Every nonnegative nondecreasing weight on $`\lbrace3,\dots,n\rbrace`$ is

```math
w=w(3)\,w_3+\sum_{s=4}^n\bigl(w(s)-w(s-1)\bigr)\,w_s
```

with nonnegative coefficients, and $`C_w`$ is linear in $`w`$. So it is enough to prove Theorem 1 for the weights $`w_s`$.

Fix $`s\ge3`$ and let $`M(n)`$ be the value of $`C_{w_s}`$ for the MB tree with $`n`$ leaves, that is, the number of its vertices $`v`$ with $`n_v\ge s`$ and $`n_v`$ odd. Put $`M(0)=0`$. Then, with $`[\cdot]`$ equal to 1 if the condition holds and 0 otherwise, for all $`x\ge0`$:

- $`M(n)=0`$ for $`n\lt s`$;
- $`M(2x)=2M(x)`$;
- $`M(2x+1)=M(x)+M(x+1)+[2x+1\ge s]`$.

**Lemma 3.** *Let $`a\ge b\ge0`$.*

- *(P) $`M(a+b)\le M(a)+M(b)+(a-b)`$.*
- *(Q) If $`b\lt s`$ and $`a-b\ge3`$, then $`M(a+b)\le M(a)+M(b)+(a-b)-1`$.*

*Proof of Theorem 1 from Lemma 3.* We show $`C_{w_s}(T)\ge M(n)`$ by induction on the number $`n`$ of leaves of $`T`$. For $`n\lt s`$ the right side is 0. Let $`n\ge s`$ and let $`(a,b)`$ be the root split of $`T`$. By induction and (P), $`C_{w_s}(T)\ge M(a)+M(b)+(a-b)\ge M(n)`$. $`\square`$

The statement (P) alone is not strong enough for the induction below; (Q) supplies the missing unit in one of the cases.

## 3 Proof of Lemma 3

We use induction on $`a+b`$. If $`a+b\lt s`$, then $`M(a+b)=0`$ and both statements are clear. Let $`a+b\ge s`$ and put

```math
S(a,b)=M(a)+M(b)+(a-b)-M(a+b),\qquad x=\lfloor a/2\rfloor,\quad y=\lfloor b/2\rfloor,\quad D=x-y\ge0.
```

We have to show $`S(a,b)\ge0`$, and $`S(a,b)\ge1`$ in the situation of (Q). The recursion for $`M`$, applied to $`a`$, $`b`$ and $`a+b`$, gives:

| $`a`$ | $`b`$ | $`S(a,b)`$ |
|---|---|---|
| even | even | $`2S(x,y)`$ |
| odd | odd | $`S(x+1,y)+S(x,y+1)+[a\ge s]+[b\ge s]`$ if $`a>b`$; 0 if $`a=b`$ |
| odd | even | $`S(x,y)+S(x+1,y)-1+[a\ge s]`$ |
| even | odd | $`S(x,y)+S(x,y+1)-1+[b\ge s]`$ |

For example, let $`a=2x`$ and $`b=2y+1`$. Then $`M(a+b)=M(x+y)+M(x+y+1)+1`$, $`M(a)=2M(x)`$, $`M(b)=M(y)+M(y+1)+[b\ge s]`$, and $`a-b=(x-y)+(x-y-1)`$. The arguments of $`S`$ on the right satisfy the conditions of the lemma and have a smaller sum than $`a+b`$.

**Proof of (P).** In the first two rows $`S(a,b)\ge0`$ by induction.

*Odd, even.* If $`a\ge s`$, this is clear by induction. If $`a\lt s`$, then $`b\lt a`$, and the two halves of $`a+b`$ are at most $`a`$, so $`M(a+b)=1\le a-b`$, while $`M(a)=M(b)=0`$.

*Even, odd.* If $`b\ge s`$, this is clear by induction. Let $`b\lt s`$. If $`a=b+1`$, then $`(a,b)`$ is the split of the MB tree, and $`S(a,b)=0`$ by the recursion for $`M(a+b)`$. Otherwise $`a-b\ge3`$, and the claim follows from (Q), which is proved next for the same $`a,b`$.

**Proof of (Q).** Let $`b\lt s`$ and $`a-b\ge3`$. Then $`y+1\lt s`$, and if $`b`$ is odd, also $`y+2\lt s`$, because $`y+2\le\frac{s-2}2+2\lt s`$ for $`s\ge3`$. We use two facts about pairs $`(x',y')`$ in the table, where $`y'\in\lbrace y,y+1\rbrace`$ is smaller than $`s`$.

- *(i)* If $`x'-y'\ge3`$, then $`S(x',y')\ge1`$. This is (Q) for a smaller sum.
- *(ii)* If $`x'-y'=2`$ and $`y'+1\lt s`$, then $`S(x',y')\ge2`$. Indeed $`x'+y'=2(y'+1)`$, so $`M(x'+y')=2M(y'+1)=0`$.

*Even, even.* Here $`D\ge2`$. By (ii) or (i), $`S(x,y)\ge1`$, so $`S(a,b)\ge2`$.

*Odd, odd.* Here $`D\ge2`$. By (i), $`S(x+1,y)\ge1`$, and $`S(x,y+1)\ge0`$.

*Odd, even.* Here $`D\ge1`$, and it is enough that $`S(x,y)+S(x+1,y)\ge2`$. For $`D=1`$ we have $`S(x+1,y)\ge2`$ by (ii). For $`D=2`$ we have $`S(x,y)\ge2`$ by (ii). For $`D\ge3`$ both terms are at least 1 by (i).

*Even, odd.* Here $`a-b=2D-1`$, so $`D\ge2`$, and it is enough that $`S(x,y)+S(x,y+1)\ge2`$. For $`D=2`$ we have $`S(x,y)\ge2`$ by (ii). For $`D=3`$ we have $`S(x,y+1)\ge2`$ by (ii), since $`y+2\lt s`$. For $`D\ge4`$ both terms are at least 1 by (i).

The terms that are not mentioned are at least 0 by (P) for smaller sums. $`\square`$

## 4 When the two trees exchange their roles

Write $`n=2^k+r`$ with $`0\le r\lt2^k`$. The *GFB split* of $`n`$ is $`(2^{k-1}+r,2^{k-1})`$ if $`r\le2^{k-1}`$ and $`(2^k,r)`$ if $`r\ge2^{k-1}`$, and in the *GFB tree* every inner vertex has the GFB split. For the constant weight both trees are optimal [CFHRW]. AMR-2026-030 gives conditions for nonincreasing weights under which the GFB tree is optimal, and AMR-2026-031 shows that it is optimal for all nonnegative nonincreasing weights exactly if $`n=2^k`$ or $`n=3\cdot2^k`$.

**Proposition 4 (proof).** *Let $`n\ge3`$.*

- *(a) The GFB tree is optimal for every nonnegative nondecreasing weight if and only if $`n\in\lbrace2^k-1,2^k,2^k+1\rbrace`$ for some $`k`$. These are the numbers for which the GFB tree and the MB tree are the same.*
- *(b) The MB tree is optimal for every nonnegative nonincreasing weight if and only if $`n=3`$ or $`n=2^k`$ for some $`k`$.*

*Proof.* (a) For these $`n`$ the two trees are the same [CFHRW, Corollary 7], and Theorem 1 applies. For the other $`n`$ take the weight with $`w(n)=1`$ and $`w(j)=0`$ for $`j\lt n`$. The MB tree has $`C_w\le1`$. The difference of the GFB split of $`n=2^k+r`$ is $`\min(r,2^k-r)`$, which is at least 2.

(b) For $`n=3`$ there is one tree, and for $`n=2^k`$ the MB tree has $`C_w=0`$. Let $`2^k\lt n\lt2^{k+1}`$ and $`n\ne3`$, so $`k\ge2`$, and take $`w(j)=1`$ for $`j\le2^k`$ and $`w(j)=0`$ for $`j>2^k`$. By AMR-2026-031, Section 2, there is a tree with $`C_w=0`$, and a tree with at most $`2^k`$ leaves has $`C_w=0`$ only if its number of leaves is a power of 2. The two parts of the MB tree have $`\lceil n/2\rceil`$ and $`\lfloor n/2\rfloor`$ leaves, which lie between $`2^{k-1}`$ and $`2^k`$. If both were powers of 2, they would be equal, and $`n`$ a power of 2, or they would be $`2^k`$ and $`2^{k-1}`$, which differ by more than 1. So the MB tree has $`C_w>0`$. $`\square`$

## 5 Remark

For $`h(d,j)=d^2w(j)`$ the weight may decrease a little. The program finds that the MB tree is optimal for $`(a_v-b_v)^2/n_v`$ for all $`n\le300`$ (computation). For $`(a_v-b_v)^2/n_v^2`$ it is not optimal at $`n=6`$: the MB tree has cost $`\frac29`$, and the tree with root split $`(4,2)`$ and a balanced part has cost $`\frac19`$. We did not study which decrease is possible.

## 6 The Lean proof

The file `lean/MB.lean` contains proofs of Theorems 1 and 2 in Lean 4 with Mathlib. It does not depend on the Lean files of the other reports. It has no `sorry` and no `native_decide`. The command `#print axioms` lists only `propext`, `Classical.choice` and `Quot.sound` for the theorems below (for `exists_mb` only the first and the last).

| Statement here | Lean (namespace `MBal`) | Remark |
|---|---|---|
| $`M(n)`$ and its recursion | `M`, `M_small`, `M_even`, `M_odd` | |
| Lemma 3 | `PQ` | (P) and (Q) in one induction; in (Q) the term $`M(b)=0`$ is left out |
| $`C_{w_s}(T)\ge M(n)`$, with equality for the MB tree | `BT.le_ci`, `BT.ci_mb` | |
| Theorem 1 | `BT.thm1` | |
| Theorem 2 | `BT.thm2`, `BT.thm2_unique` | `BT.Hyp` states the hypotheses |
| MB tree | `BT.exists_mb`, `BT.mb_iso` | existence and uniqueness for every number of leaves |

The trees in Lean are ordered. `thm2_unique` states that a tree has the least cost if and only if it is related to the MB tree by `Iso`, that is, equal to it up to exchanging the two children at inner vertices. The file also checks that $`h(d,j)=d^2`$ satisfies the hypotheses with the strict inequality. The other examples, Proposition 4 and Section 5 are not formalized. A second AI session built the file again, with the same result.

## 7 Computations

No proof above depends on a computation. The program uses exact arithmetic.

| Claim | Label | Range |
|---|---|---|
| Lemma 3, the table in Section 3 and the special cases of the proof | computation | $`a+b\le130`$, $`3\le s\le131`$ |
| Theorem 1 for the weights $`w_s`$, by the minimum over all splits | computation | $`3\le n,s\le200`$ |
| Theorem 2, and only the MB split optimal in the strict case | computation | 300 pseudorandom $`h`$, $`n\le40`$ |
| Proposition 4, on the weights that generate the nondecreasing and the nonincreasing ones | computation | $`3\le n\le200`$ |
| $`\min(d,2)`$ for $`n=9`$; Section 5 | computation | as stated |

Control: the program reports failures if (Q) is claimed for $`a-b\ge2`$, if the weight in Theorem 1 is $`1/n`$, and if the numbers $`2^k-1`$ are left out in Proposition 4(a).

For ANS-499 the reviewer wrote a separate program that works with the trees themselves. It confirms Lemma 3 for $`a+b\le180`$, and for $`3\le n\le16`$, over all 19,765 shapes, the least costs for the weights $`w_s`$, both parts of Proposition 4, and the uniqueness of the optimal tree for $`h(d,j)=d(d-1)`$.

## 8 Earlier work and searches

- [CFHRW] determines the least Colless index and all trees that attain it. The MB tree and the GFB tree are among them; by Corollary 7 there, they are the same exactly for $`n=2^m`$ and $`n=2^m\pm1`$, and then the optimal tree is unique. This is the case $`w=1`$ of Theorem 1.
- [FHW] studies $`\sum_vf(a_v-b_v)`$. Theorem 3.8: for strictly increasing and convex $`f`$ the MB tree is optimal, and it is the only optimal tree if $`f(1)-f(0)\lt f(2)-f(1)`$. The proof uses the condition $`d f(1)\le f(d)`$ (Lemma 3.11), which corresponds to the third condition of Theorem 2. There is no dependence on $`n_v`$. [FHW] and [CFS] also study $`\sum_vf(n_v)`$, which does not depend on $`a_v-b_v`$.
- [CMR] introduces the quadratic Colless index $`\sum_v(a_v-b_v)^2`$.
- [MRR] defines Colless-like indices for trees with arbitrary degrees from a function $`f`$ and a dissimilarity. The function $`f`$ there depends on the number of children of a vertex, not on its number of leaves. On binary trees the indices for the mean deviation from the median and for the standard deviation are constant multiples of the Colless index (Proposition 6), and the index for the variance is a constant multiple of the quadratic Colless index (Proposition 7). For these three choices of dissimilarity, the binary restrictions have no nonconstant weight depending on $`n_v`$. The general framework permits other dissimilarities, and some of them give such weights (an example is in ANS-499). In [MRR] we did not find a statement about the binary trees with a given number of leaves that have the least value for such weights.

On 2026-12-24 we searched the catalogue of DataCite with eleven combinations of "Colless", "maximally balanced", "quadratic Colless", "Colless-like", "tree balance", "total cophenetic index", "balance value" and "metaconcept" with weight, minimum and extremal trees, made one web search, and looked for the words weight and quadratic in the HTML versions of [CFHRW] and [FHW]. In these searches we did not find a theorem on the least value of $`\sum_vh(a_v-b_v,n_v)`$ for costs that depend on both quantities, apart from AMR-2026-023, AMR-2026-030 and AMR-2026-031. The searches were not exhaustive.

## 9 Provenance

- Statements, proofs, program, Lean proof and this text: Claude.
- Review (report ANS-499): Codex. Taken over from it: the sentence that limits the description of [MRR] to three dissimilarities, and the corrected numbers in the program. Not covered by it: a run of Lean, the list of searches in Section 8, and the changes made after it, which are these corrections and the descriptions of the review.

## References

- [CFHRW] T. M. Coronado, M. Fischer, L. Herbst, F. Rosselló, K. Wicke, On the minimum value of the Colless index and the bifurcating trees that achieve it, arXiv:1907.05064.
- [CFS] Cleary, Fischer and St. John, The GFB tree and tree imbalance indices, *Bulletin of Mathematical Biology* (2025), arXiv:2502.12854v3.
- [CMR] T. M. Coronado, A. Mir, F. Rosselló, Squaring within the Colless index yields a better balance index, arXiv:2007.14731 (only the abstract was read).
- [FHW] M. Fischer, T. N. Hamann, K. Wicke, Metaconcepts of rooted tree balance, arXiv:2506.08614v3.
- [MRR] A. Mir, F. Rosselló, L. Rotger, Sound Colless-like balance indices for multifurcating trees, arXiv:1805.01329.
- AMR-2026-023, [The minimum of the equal weights Colless index of binary trees](../equal-weights-colless/paper.md).
- AMR-2026-030, [A concavity condition under which greedy-from-the-bottom trees minimize weighted Colless indices](../colless-concave-weights/paper.md).
- AMR-2026-031, [For which numbers of leaves is the greedy-from-the-bottom tree optimal for every nonincreasing weight?](../colless-monotone-weights/paper.md).

## Changes

- Version 1 (2026-12-24): first public version. It contains the corrections from ANS-499.
