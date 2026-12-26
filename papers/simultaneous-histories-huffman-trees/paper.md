# Huffman-shaped trees maximize the number of tie-permitting labeled histories for every number of events

2026-12-26 (version 1)

> **Status.** AMR-2026-115. Written by an AI system, Anthropic Claude. Drafts were reviewed by OpenAI Codex: Theorem 1 ([ANS-847](../../reviews/ANS-847-codex-review-huffman-histories.md)), the present form of Section 3 ([ANS-848](../../reviews/ANS-848-codex-confirm-huffman-v2-sec3.md)) and Section 7 ([ANS-874](../../reviews/ANS-874-codex-review-huffman-uniqueness.md)). The proofs were found correct; the corrections that were asked for have been made, but were not reviewed again. **Corollary 8 was added afterwards and has not been reviewed. Not peer reviewed. No human has checked any proof, computation or citation.** Nothing is formalized. Part (i) of the two conjectures was already claimed as proved in a Zenodo record (Section 8); part (ii) was left open there. Novelty is not claimed.

## Abstract

In a tie-permitting labeled history of a rooted tree, incomparable internal vertices may belong to the same event. Dickey and Rosenberg conjectured that among all rooted trees with $`n`$ leaves in which every internal vertex has exactly $`r`$ children, one particular shape, the Huffman tree for equal weights, has the largest number of tie-permitting labeled histories with exactly $`z`$ events, for every $`z`$. We prove this for all $`r\ge2`$, $`n`$ and $`z`$. We also show that the shape is the only maximizer unless $`z`$ has the smallest possible value $`\lceil\log_rn\rceil`$, and determine all maximizers for that value. The proof is by induction and uses two exchange inequalities for the numbers of histories of two trees. One of them is derived from a theorem of Christofides related to the four functions theorem.

## 1. Result

Fix $`r\ge2`$. An *$`r`$-ary tree* is a finite rooted tree in which every vertex is a leaf or has exactly $`r`$ children; the order of the children does not matter. With $`w`$ internal vertices it has $`n=w(r-1)+1`$ leaves. A *history with $`z`$ events* of a tree $`T`$ is a map from the set of internal vertices onto $`\{1,\dots,z\}`$ that gives every internal vertex a larger value than each of its descendants. Let $`E(T,z)`$ be the number of these maps. This is the number of tie-permitting labeled histories with $`z`$ events for any fixed labeling of the leaves of $`T`$ [DR1, DR2].

Put $`q_k=1+r+\dots+r^{k-1}`$, so $`q_0=0`$, $`q_{k+1}=1+r\,q_k`$; this is the number of internal vertices of the perfect tree in which all leaves have depth $`k`$. Call a finite multiset of integers $`\ge0`$ *balanced* if there is a $`k\ge0`$ such that all its elements lie in $`[q_k,q_{k+1}]`$ and at most one of them is different from $`q_k`$ and $`q_{k+1}`$. For each number of elements and each sum there is exactly one balanced multiset. We define trees $`H_w`$ with $`w`$ internal vertices: $`H_0`$ is a single leaf, and for $`w\ge1`$ the subtrees at the children of the root of $`H_w`$ are $`H_{c_1},\dots,H_{c_r}`$, where $`\{c_1,\dots,c_r\}`$ is the balanced multiset with sum $`w-1`$.

**Theorem 1.** Let $`T`$ be an $`r`$-ary tree with $`w`$ internal vertices. Then $`E(T,z)\le E(H_w,z)`$ for all $`z\ge0`$.

**The conjectures.** $`H_w`$ is the tree that the algorithm of Huffman builds from $`n`$ equal weights, and this is the shape in [DR2, Theorem 19]; for $`r=2`$ it is the shape $`U_n^*`$ of [DR1, Theorem 7]. To see the first statement, note that the algorithm starts with $`n`$ trees $`H_0`$ and merges the $`r`$ smallest trees again and again. We claim that at every stage the sizes form a balanced multiset and all trees are of the form $`H_c`$. Let all sizes be in $`[q_k,q_{k+1}]`$, not all equal to $`q_{k+1}`$, with at most one strictly inside. If there are at least $`r`$ trees of size $`q_k`$, then $`r`$ of these are merged to a tree of size $`q_{k+1}`$. Otherwise all trees of size $`q_k`$, the one strictly inside if there is one, and some of size $`q_{k+1}`$ are merged. The new tree has a size in $`[q_{k+1},q_{k+2}]`$, and all others have size $`q_{k+1}`$. In both cases the merged sizes are balanced, so the new tree is again of the form $`H_c`$. (In the formula for the sizes of the subtrees printed in [DR2, version 1, Proposition 17 and Theorem 19] the number $`s`$ has to be rounded up, not down, as is noted in [S] and [L]. For $`r=3`$, $`n=23`$ this gives subtrees with $`5,9,9`$ leaves.)

So Theorem 1 is [DR2, Conjecture 20(ii)], and for $`r=2`$ it is [DR1, Conjecture 14(ii)]: "this same unlabeled topology has the largest number of tie-permitting labeled histories with exactly $`z`$ events". Dickey and Rosenberg note for $`r=2`$ that part (ii) implies part (i):

**Corollary 2.** $`H_w`$ is the only $`r`$-ary tree with $`w`$ internal vertices for which $`\sum_zE(T,z)`$ is largest.

*Proof.* It is a maximum by Theorem 1. For $`z=w`$ there are no ties, and $`H_w`$ is the only tree that maximizes $`E(T,w)`$ ([HG] and [DR1, Theorem 7] for $`r=2`$, [DR2, Theorem 19] in general). $`\square`$

By [DR1, Theorem 13 and Lemma 12], $`U_n^*`$ has then also the largest total number of tie-permitting labeled histories among all trees with $`n`$ leaves in which every internal vertex has at least $`2`$ and at most $`r`$ children. For $`n\ne3`$ it is the only one. For $`n=3`$ and $`r\ge3`$ the star with three leaves also has the total $`1`$; this exception to [DR1, Theorem 13] is noted in the README file of the Lean formalization [L] of [DR1], which also lists a proof for $`n\ne3`$. Another proof for $`n\ne3`$ is in the review [ANS-847](../../reviews/ANS-847-codex-review-huffman-histories.md), Section 2.

## 2. Notation

For a tree $`T`$ with $`w`$ internal vertices let $`F_T(j)`$ be the number of maps from the internal vertices to $`\{1,\dots,j\}`$ that give every vertex a larger value than each of its descendants. Choosing the set of values first, we get

```math
F_T(j)=\sum_{z=0}^{w}E(T,z)\binom jz. \qquad\text{(1)}
```

**The order.** Let $`\mathcal C`$ be the set of polynomials in $`j`$ that are combinations of the $`\binom jz`$, $`z\ge0`$, with coefficients $`\ge0`$. For polynomials $`f,g`$ write $`f\preceq g`$ if $`g-f\in\mathcal C`$. By (1), $`F_T\in\mathcal C`$, and Theorem 1 says $`F_T\preceq F_{H_w}`$. The set $`\mathcal C`$ is closed under sums and products, because

```math
\binom ja\binom jb=\sum_{z}\binom za\binom{a}{a+b-z}\binom jz .
```

So $`f\preceq g`$ and $`f'\preceq g'`$ imply $`ff'\preceq gg'`$ if all four are in $`\mathcal C`$. Let $`(Sf)(j)=\sum_{x=0}^{j-1}f(x)`$. Then $`S\binom jz=\binom j{z+1}`$, so $`S`$ preserves $`\mathcal C`$ and $`\preceq`$.

If $`T_1,\dots,T_r`$ are the subtrees at the children of the root of $`T`$, let $`p_T=F_{T_1}\cdots F_{T_r}`$. If the root has the value $`x+1`$, the values $`1,\dots,x`$ are left for each subtree. So

```math
F_T=S\,p_T, \qquad\text{(2)}
```

and $`F_T=1`$ if $`T`$ is a leaf. We write $`F_w,p_w`$ for $`F_{H_w},p_{H_w}`$; here $`p_w`$ is defined for $`w\ge1`$, and $`F_0=1`$.

## 3. An inequality for intersection and union

Consider the infinite rooted tree in which every vertex has $`r`$ children, numbered from $`1`$ to $`r`$. In this section $`A,B,\dots`$ are finite sets of its vertices that contain the parent of each of their vertices other than the root. Such a set is empty or contains the root. Its elements are the internal vertices of an $`r`$-ary tree, for which we write $`F_A`$; so $`F_\emptyset=1`$. Unions and intersections of such sets are sets of the same kind.

**Lemma 3.** For all $`A,B`$ we have $`F_AF_B\preceq F_{A\cap B}F_{A\cup B}`$.

The proof uses the following theorem of Christofides [C, Theorem 2.2], from which he derived his $`q`$-analogue of the four functions theorem of Ahlswede and Daykin. It follows from [C, Lemma 2.3], a form of the four functions theorem with set differences; the review ANS-847 derives Lemma 3 directly from that lemma. Let $`\alpha,\beta,\gamma,\delta`$ be functions with values $`\ge0`$ on the subsets of a finite set $`W`$. If $`\alpha(S)\beta(T)\le\gamma(S\cup T)\delta(S\cap T)`$ for all $`S,T\subseteq W`$, then

```math
\sum_{S\subseteq W}\alpha(S)\beta(W\setminus S)\le\sum_{S\subseteq W}\gamma(S)\delta(W\setminus S). \qquad\text{(3)}
```

*Proof of Lemma 3.* Let $`C=A\cap B`$ and $`D=A\cup B`$. Call a map from one of these sets to the positive integers *strict* if it gives every vertex a larger value than each of its descendants in the set; it is enough to require this for a vertex and its children. As in (1), the coefficient of $`\binom jz`$ in $`F_AF_B`$ is the number of pairs $`(f,g)`$ of strict maps, $`f`$ on $`A`$ and $`g`$ on $`B`$, whose values together are exactly the numbers $`1,\dots,z`$. The coefficient in $`F_DF_C`$ is the number of such pairs with $`f`$ on $`D`$ and $`g`$ on $`C`$.

To each pair $`(f,g)`$ of either kind belongs its *table*: for every $`v\in C`$ the numbers $`x_v\le y_v`$ which are the values of $`f`$ and $`g`$ at $`v`$ in increasing order, and for every $`v\in D\setminus C`$ the one value $`x_v`$ that is given to $`v`$. The set of all values depends only on the table. So it suffices to show that for every table there are at most as many pairs for $`(A,B)`$ as for $`(D,C)`$.

Fix a table and let $`W=\{v\in C:x_v\lt y_v\}`$. For $`S\subseteq W`$ let $`h_S`$ be the map on $`D`$ with $`h_S(v)=y_v`$ for $`v\in S`$ and $`h_S(v)=x_v`$ otherwise. Let $`\alpha(S),\beta(S),\gamma(S),\delta(S)`$ be $`1`$ if the restriction of $`h_S`$ to $`A`$, $`B`$, $`D`$, $`C`$, respectively, is strict, and $`0`$ otherwise. The pairs for $`(A,B)`$ with this table are $`(h_S|_A,h_{W\setminus S}|_B)`$ with $`S\subseteq W`$, so the left side of (3) counts them, and the right side counts those for $`(D,C)`$. It remains to check the condition of the theorem.

Let $`h_S`$ be strict on $`A`$ and $`h_T`$ on $`B`$. We have $`h_{S\cup T}=\max(h_S,h_T)`$ and $`h_{S\cap T}=\min(h_S,h_T)`$, and $`h_S=h_T`$ outside $`C`$. Let $`v\in D`$ be a vertex with parent $`u`$. If $`v\in C`$, then $`u\in C`$, and both $`h_S`$ and $`h_T`$ are larger at $`u`$ than at $`v`$. So the same holds for the maximum and the minimum. If $`v\in A\setminus B`$, then $`u\in A`$ and $`h_{S\cup T}(u)\ge h_S(u)\gt h_S(v)=h_{S\cup T}(v)`$. The case $`v\in B\setminus A`$ is the same with $`h_T`$. So $`h_{S\cup T}`$ is strict on $`D`$ and $`h_{S\cap T}`$ on $`C`$. $`\square`$

Appendix A contains another proof for the pairs $`A,B`$ that are needed below. It is by induction and does not use the four functions theorem.

## 4. Two sizes in the same interval

**Proposition 4.** Let $`q_k\le a,b\le q_{k+1}`$, and let $`\{a',b'\}`$ be the balanced multiset with $`a'+b'=a+b`$. Then $`F_aF_b\preceq F_{a'}F_{b'}`$.

Let $`N=r^k=q_{k+1}-q_k`$. We describe $`H_{q_k+n}`$ for $`0\le n\le N`$. In the infinite tree let $`Q_k`$ be the set of the $`q_k`$ vertices of depth less than $`k`$, and let $`X`$ be a set of $`n`$ of the $`N`$ vertices of depth $`k`$. For $`k\ge1`$ these $`N`$ vertices form $`r`$ *blocks* of $`r^{k-1}`$ vertices, one below each child of the root. We call $`X`$ *canonical* if it is empty or the full set, or if at most one block is partially filled (neither empty nor full) by $`X`$ and the part of $`X`$ in this block is canonical there. If $`X`$ is canonical, then $`Q_k\cup X`$ is the set of internal vertices of a tree of shape $`H_{q_k+n}`$. This follows by induction on $`k`$: the parts at the children of the root have the shapes $`H_c`$ with $`c\in[q_{k-1},q_k]`$, and at most one $`c`$ lies strictly inside.

**Lemma 5.** Let $`0\lt n,n'\lt r^k`$. There are canonical sets $`X,X'`$ with $`|X|=n`$, $`|X'|=n'`$, neither containing the other, such that $`X\cap X'`$ and $`X\cup X'`$ are canonical.

*Proof.* Induction on $`k`$; for $`k=0`$ there is nothing to prove. Let $`M=r^{k-1}`$, $`n=iM+s`$, $`n'=i'M+s'`$ with $`0\le s,s'\lt M`$; so $`i,i'\lt r`$.

*Both $`s,s'\gt0`$.* Take the partially filled parts of $`X`$ and $`X'`$ in the same block, as given by the induction hypothesis for $`s,s'`$, and choose the full blocks of both sets arbitrarily among the others. Union and intersection have at most this one partially filled block.

*One of them is $`0`$,* say $`s=0`$; so $`X`$ is to be a union of $`i`$ blocks, $`0\lt i\lt r`$. If $`s'=0`$, choose for $`X`$ and $`X'`$ two families of $`i`$ and $`i'`$ blocks, neither containing the other. This is possible because $`0\lt i,i'\lt r`$. If $`s'\gt0`$ and $`i'\ge1`$, choose any canonical $`X'`$, and let $`X`$ contain the partially filled block of $`X'`$ but not one of its full blocks. This is possible because $`1\le i\le r-1`$. If $`i'=0`$, let $`X`$ avoid the block of $`X'`$. In all cases union and intersection are canonical. $`\square`$

*Proof of Proposition 4.* Let $`a=q_k+n`$, $`b=q_k+n'`$. If one of the two excesses $`n,n'`$ is $`0`$ or $`N`$, then $`\{a,b\}`$ is balanced. Otherwise take $`X,X'`$ from Lemma 5. By Lemma 3, $`F_aF_b\preceq F_{q_k+|X\cap X'|}F_{q_k+|X\cup X'|}`$. The sum of the two sizes is the same as before, and the larger one has increased. After finitely many such steps one of the two excesses is $`0`$ or $`N`$. $`\square`$

## 5. Sizes on two sides of a perfect tree

**Proposition 6.** Let $`0\le b\lt q\lt a`$ with $`q=q_l`$ for some $`l`$, and let $`m=a+b-q`$. Then $`F_aF_b\preceq F_qF_m`$.

We first draw a conclusion.

**Lemma 7.** Suppose that Proposition 6 holds for all $`a,b`$ with $`a+b\le t`$. Let $`x_1,\dots,x_s`$ be integers $`\ge0`$ with sum at most $`t`$, and let $`\{y_1,\dots,y_s\}`$ be the balanced multiset with the same sum. Then $`\prod F_{x_i}\preceq\prod F_{y_i}`$. In particular, if $`s=r`$ and $`\sum x_i=w-1`$, then $`\prod F_{x_i}\preceq p_w`$.

*Proof.* As long as there are $`x_i\lt q_l\lt x_j`$ for some $`l`$, replace them by $`q_l`$ and $`x_i+x_j-q_l`$. The product does not decrease in the order $`\preceq`$ by Proposition 6, and the sum of the squares becomes smaller. So this ends, and then all numbers lie in one interval $`[q_k,q_{k+1}]`$. As long as two of them are strictly inside, replace them as in Proposition 4. This reduces the number of elements strictly inside. $`\square`$

*Proof of Proposition 6.* Induction on $`a+b`$. We have $`l\ge1`$; let $`q'=q_{l-1}`$, so $`q=1+rq'`$ and $`p_q=F_{q'}^{\,r}`$. Further $`b\lt m\lt a`$. Let $`a_1,\dots,a_r`$ and, if $`b\ge1`$, $`b_1,\dots,b_r`$ be the sizes of the subtrees at the children of the roots of $`H_a`$ and $`H_b`$. Since $`a\gt q_l`$ and $`b\lt q_l`$, we have $`a_i\ge q'\ge b_i`$ for all $`i`$. By induction, Proposition 6 and Lemma 7 can be used below for all pairs and multisets with sum less than $`a+b`$. A *move* at $`q'`$ or at $`q`$ is the replacement of $`F_xF_y`$ by $`F_{q'}F_{x+y-q'}`$ or $`F_qF_{x+y-q}`$, for $`x`$ and $`y`$ on different sides of $`q'`$ or $`q`$; if one of them is equal to $`q'`$ or $`q`$, nothing changes.

(a) *If $`b\ge1`$, then $`p_ap_b\preceq p_qp_m`$.* The product $`p_ap_b`$ belongs to the numbers $`a_i\ge q'`$ and $`b_i\le q'`$, with sum $`a+b-2=rq'+(m-1)`$. As long as there are $`b_i\lt q'\lt a_j`$, make a move at $`q'`$: if $`a_j+b_i-q'\ge q'`$, let this be the new $`a_j`$ and $`q'`$ the new $`b_i`$; otherwise let it be the new $`b_i`$ and $`q'`$ the new $`a_j`$. In the end all $`b_i`$ or all $`a_i`$ are equal to $`q'`$, which gives the factor $`p_q`$. The other $`r`$ numbers have the sum $`m-1`$, and their product is $`\preceq p_m`$ by Lemma 7.

(b) *If $`b\ge1`$, then $`F_ap_b\preceq F_qp_m`$, and if also $`m\ge q'`$, then $`F_ap_b\preceq F_mp_q`$.* The numbers are $`a,b_1,\dots,b_r`$ with sum $`a+b-1`$. For the first statement make a move at $`q`$ with $`a`$ and $`b_1`$. It leads to $`q`$, $`a+b_1-q`$, $`b_2,\dots,b_r`$, and the last $`r`$ numbers have the sum $`a+b-1-q=m-1`$. For the second statement make moves at $`q'`$ with $`a`$ and $`b_1`$, then with the result and $`b_2`$, and so on. The $`b_i`$ all become $`q'`$, and $`a`$ decreases to $`a+b-1-rq'=m`$. This is allowed because the number which starts as $`a`$ never falls below $`m\ge q'`$.

(c) *If $`m\le q`$, then $`p_aF_b\preceq F_mp_q`$. If $`m\ge q`$, then $`p_aF_b\preceq F_qp_m`$.* Here $`b=0`$ is allowed. The numbers are $`b,a_1,\dots,a_r`$ with sum $`a+b-1=m+rq'=q+(m-1)`$.
- Let $`m\le q'`$. Make moves at $`q'`$ with $`b`$ and $`a_1`$, then with the result and $`a_2`$, and so on. The $`a_i`$ all become $`q'`$, and $`b`$ increases to $`m\le q'`$.
- Let $`q'\le m\le q`$. The multiset $`\{m,q',\dots,q'\}`$ is balanced, and Lemma 7 applies.
- Let $`q\le m\le q_{l+1}`$. The numbers belonging to $`p_m`$ lie in $`[q',q]`$, at most one of them strictly inside. So together with $`q`$ they form a balanced multiset, and Lemma 7 applies.
- Let $`m\gt q_{l+1}`$. Then $`a\gt q_{l+1}`$ and so $`a_1\ge q`$. A move at $`q`$ with $`a_1`$ and $`b`$ leads to $`q`$, $`a_1+b-q`$, $`a_2,\dots,a_r`$, and the last $`r`$ numbers have the sum $`m-1`$. Apply Lemma 7 to them.

*Conclusion.* For polynomials $`f,g`$, splitting the double sum $`\sum_{x,y\lt j}f(x)g(y)`$ according to $`x\gt y`$, $`x\lt y`$ and $`x=y`$ gives

```math
(Sf)(Sg)=S\bigl(f\cdot Sg+Sf\cdot g+fg\bigr).
```

Hence $`F_qF_m=S(p_qF_m+F_qp_m+p_qp_m)`$, and $`F_aF_b=S(p_aF_b+F_ap_b+p_ap_b)`$ if $`b\ge1`$. If $`m\le q`$, then $`p_aF_b\preceq F_mp_q`$ by (c) and $`F_ap_b\preceq F_qp_m`$ by (b). If $`m\ge q`$, then $`p_aF_b\preceq F_qp_m`$ by (c) and $`F_ap_b\preceq F_mp_q`$ by (b), since $`m\ge q'`$. With (a), $`F_aF_b\preceq F_qF_m`$ follows. If $`b=0`$, then $`F_aF_b=S(p_aF_b)`$, and (c) is enough, because all terms are in $`\mathcal C`$. $`\square`$

## 6. Proof of Theorem 1, and computations

**Proof of Theorem 1.** We show $`F_T\preceq F_w`$ by induction on $`w`$. For $`w=0`$ both are $`1`$. For $`w\ge1`$ let $`x_1,\dots,x_r`$ be the numbers of internal vertices of the subtrees at the children of the root. Their sum is $`w-1`$. By induction and Lemma 7, $`p_T\preceq\prod F_{x_i}\preceq p_w`$, and applying $`S`$ gives $`F_T\preceq F_w`$. By (1) this is the assertion. $`\square`$

**Forests.** King and Rosenberg [KR, Conclusion] mention "the question of counting labeled histories, without and with simultaneous binary mergers, for forests of labeled topologies". Let $`\Phi`$ be a forest of $`s`$ $`r`$-ary trees with $`w`$ internal vertices in total, and define $`E(\Phi,z)`$ as for one tree; vertices of different trees may belong to the same event.

**Corollary 8.** Let $`\{y_1,\dots,y_s\}`$ be the balanced multiset with sum $`w`$, and let $`\Phi_0`$ consist of the trees $`H_{y_1},\dots,H_{y_s}`$. Then $`E(\Phi,z)\le E(\Phi_0,z)`$ for all $`z\ge0`$.

*Proof.* Let $`\Phi`$ consist of $`T_1,\dots,T_s`$, with $`x_1,\dots,x_s`$ internal vertices. As in (1), $`\sum_zE(\Phi,z)\binom jz=\prod F_{T_i}(j)`$. By Theorem 1 and Lemma 7, $`\prod F_{T_i}\preceq\prod F_{x_i}\preceq\prod F_{y_i}`$. $`\square`$

**Computations.** The program `check.py` uses exact integers and takes a few seconds. The computations are not part of the proof.
- All shapes up to $`15`$ leaves for $`r=2`$, $`25`$ for $`r=3`$, $`34`$ for $`r=4`$ and $`41`$ for $`r=5`$ satisfy Theorem 1. The recursion (2) was compared with direct counting for $`60`$ trees with at most $`6`$ internal vertices.
- $`H_w`$ is the Huffman shape for $`w\lt120`$ and $`r\le5`$, and $`U_n^*`$ for $`r=2`$ and $`n\lt400`$. The value $`E(U_{13}^*,4)=2`$ of [DR1] is reproduced.
- Proposition 6 and each statement in (a), (b), (c): all $`1237`$ cases with $`a+b\lt40,36,34`$ for $`r=2,3,4`$.
- Lemma 3: $`400`$ random pairs. Lemma A.2: $`400`$ random linked pairs, all coefficients in two variables. Lemma 5: all pairs of sizes for nine pairs $`(r,k)`$; Proposition 4 for those with $`r^k\le16`$.
- Two controls fail as they should: the inequality of Lemma 3 with the two sides exchanged, and Theorem 1 with a caterpillar in the place of $`H_w`$.
- Corollary 8 (program `check_unique.py`): all forests of at most $`5`$ trees with at most $`9`$ internal vertices for $`r=2`$ and $`7`$ for $`r=3`$. A single large tree in place of $`\Phi_0`$ fails as it should.

In ANS-847 the reviewer reports an independent comparison for all shapes with at most $`30`$, $`53`$, $`76`$ leaves for $`r=2,3,4`$, without a violation. Those programs are not included here.

**Remarks.** Proposition 6 cannot be refined to single steps. For $`r=2`$, $`F_5F_1\preceq F_4F_2`$ is false, although the sizes come closer to the perfect size $`3`$.

## 7. For which z the maximum is attained only once

Dickey and Rosenberg give examples of pairs $`(n,z)`$ for which more than one shape has the largest number of tie-permitting labeled histories with exactly $`z`$ events, and note that this does not happen for all $`z`$. This section characterizes the phenomenon.

The *height* $`h(T)`$ of a tree is the largest number of internal vertices on a path from the root to a leaf, and $`h(w)=h(H_w)`$. So $`h(w)=k+1`$ for $`q_k\lt w\le q_{k+1}`$, and $`h(0)=0`$. With $`n=1+(r-1)w`$ leaves, $`h(w)=\lceil\log_rn\rceil`$, and this is the smallest height of a tree with $`w`$ internal vertices. We have $`E(T,z)\gt 0`$ exactly for $`h(T)\le z\le w`$.

**Theorem 9.** Let $`T`$ be an $`r`$-ary tree with $`w`$ internal vertices, $`T\ne H_w`$. Then $`E(T,z)\lt E(H_w,z)`$ for all $`z`$ with $`h(w)\lt z\le w`$.

So among the values $`h(w)\le z\le w`$, for which there are histories at all, the maximum can be attained more than once only for $`z=h=\lceil\log_rn\rceil`$, the smallest number of events. For this value let $`w\ge1`$, $`h=h(w)`$ and $`\alpha=q_h-w`$, so $`n=r^h-(r-1)\alpha`$ and $`0\le\alpha\lt r^{h-1}`$. Let

```math
\alpha=\sum_{t=1}^{h-1}d_t\,r^{t-1},\qquad 0\le d_t\le r-1,
```

be the expansion in base $`r`$, and let $`c_1=1`$, $`c_{t+1}=c_t^{\,r}+1`$. Let $`P_h`$ be the $`r`$-ary tree of height $`h`$ with $`q_h`$ internal vertices. A *block of level $`t`$&#8203;* is the set of the $`r^{t-1}`$ internal vertices of depth $`h-1`$ in $`P_h`$ that lie below, or are equal to, a given vertex of depth $`h-t`$ (the root has depth $`0`$).

**Theorem 10.** The largest value of $`E(T,h)`$ is $`\prod_{t=1}^{h-1}c_t^{\,d_t}`$. The trees for which it is attained are those that arise from $`P_h`$ when, for $`t=1,\dots,h-1`$, $`d_t`$ blocks of level $`t`$, all pairwise disjoint, are turned into leaves. Two such choices give the same shape exactly if an automorphism of $`P_h`$ maps one to the other.

**Corollary 11.** The maximum of $`E(T,h)`$ is attained by one shape only if and only if the expansion of $`\alpha`$ with $`h-1`$ digits, the highest first, consists of some digits $`r-1`$ (possibly none), then possibly one arbitrary digit, then digits with sum at most $`1`$. This holds for $`1+(r-1)\frac{h(h-1)}2`$ of the $`r^{h-1}`$ possible values of $`\alpha`$.

For $`h\le2`$ the maximum is always unique. For $`r=2`$ the first exceptions are $`n=13`$ (with $`z=4`$) and $`n=21,25,26,27,29`$ (with $`z=5`$). For $`r=3`$ and $`z=3`$ they are $`n=17`$ and $`n=23`$. The family $`(2^k-3,k)`$ of [DR1] is the case $`\alpha=3`$, and the family of [DR2, Section 7] is $`\alpha=r^{k-2}-1`$, where the lowest $`k-2`$ digits are $`r-1`$. (The two trees given there have more than one history if $`k\ge4`$; for $`(r,n,z)=(3,65,4)`$ the number is $`4`$.) For large $`h`$ most values of $`\alpha`$ are exceptions.

### Strict forms of the inequalities

For $`f\preceq g`$ we say that $`f\preceq g`$ is *strict on* a set of integers if the coefficient of $`\binom jz`$ in $`g`$ is larger than in $`f`$ for every $`z`$ in the set. Two remarks will be used all the time.

(i) If $`f\preceq g`$ is strict on $`[u,v]`$ and the coefficients of $`p\in\mathcal C`$ are positive on $`[s,t]`$, then $`pf\preceq pg`$ is strict on $`[\max(u,s),v+t]`$. For the coefficients of $`\binom ja\binom jb`$ are positive exactly for $`\max(a,b)\le z\le a+b`$. In the same way, the coefficients of $`F_xF_y`$ are positive exactly on $`[\max(h(x),h(y)),x+y]`$, and those of $`p_w`$ on $`[h(w)-1,w-1]`$. Applying $`S`$ moves such a set by $`1`$.

(ii) If one inequality in a chain $`f_0\preceq f_1\preceq\cdots`$ is strict on a set, so is $`f_0\preceq f_i`$ for every later $`f_i`$.

**Lemma 12.** Let $`k\ge1`$, and let $`A,B`$ be sets as in Section 3 with $`Q_k\subseteq A,B\subseteq Q_{k+1}`$, neither containing the other. Then $`F_AF_B\preceq F_{A\cap B}F_{A\cup B}`$ is strict on $`[k+2,|A|+|B|]`$.

*Proof.* Let $`C=A\cap B`$, $`D=A\cup B`$. By the proof of Lemma 3 it suffices to find, for each such $`z`$, a table with set of values $`\{1,\dots,z\}`$ which belongs to a pair for $`(D,C)`$ but to no pair for $`(A,B)`$. Choose $`u\in A\setminus B`$ and $`v\in B\setminus A`$; both have depth $`k`$. Let $`\Pi`$ be the set of the vertices on the path from the parent of $`u`$ to the parent of $`v`$. It lies in $`Q_k\subseteq C`$. Let $`f`$ on $`D`$ and $`g`$ on $`C`$ be strict maps with

```math
g(x)\lt f(x)\ (x\in\Pi),\qquad g(x)\le f(y)\ \text{if } x\in\Pi,\ y\in\Pi\cup\{u,v\}\text{ and } x\text{ is the parent of }y. \qquad\text{(4)}
```

The table of $`(f,g)`$ belongs to no pair $`(h_S|_A,h_{W\setminus S}|_B)`$. Indeed $`\Pi\subseteq W`$, with lower value $`g`$ and upper value $`f`$ on $`\Pi`$. As $`h_S`$ is strict on $`A`$ and has the value $`f(u)`$ at $`u`$, its value at the parent of $`u`$ is larger than $`f(u)\ge g`$ there, so it is the upper one, and the parent of $`u`$ is in $`S`$. In the same way the parent of $`v`$ is in $`W\setminus S`$. Now let $`x,y\in\Pi`$ and let $`x`$ be the parent of $`y`$. If $`y\in S`$, then $`h_S(x)\gt h_S(y)=f(y)\ge g(x)`$, so $`x\in S`$. If $`y\in W\setminus S`$, then the same argument for $`h_{W\setminus S}`$ gives $`x\in W\setminus S`$. So either $`\Pi\subseteq S`$ or $`\Pi\subseteq W\setminus S`$, a contradiction.

It remains to find $`f,g`$ with (4) that together have exactly the values $`1,\dots,z`$.

*$`z=k+2`$.* Let $`f(x)=k+2-d`$ for $`x`$ of depth $`d`$. If $`C\ne Q_k`$, let $`g(x)=k+1-d`$. If $`C=Q_k`$, let $`g(x)=k+1-d`$ for $`d\le k-2`$ and $`g(x)=1`$ for $`d=k-1`$. In both cases (4) holds and the values are $`1,\dots,k+2`$.

*$`z\ge k+3`$.* On the disjoint union of a copy of $`D`$ and a copy of $`C`$ consider the relations that $`f`$ and $`g`$ are strict and that (4) holds with $`\lt `$ in all places. The relations between the two copies all lead from the copy of $`C`$ to a vertex of the same or of the next larger depth in the copy of $`D`$. So these relations generate a partial order. A chain which passes from depth $`j`$ in $`C`$ to depth $`j`$ or $`j+1`$ in $`D`$ has at most $`(k-j+1)+(j+2)=k+3`$ elements. Chains in one copy have at most $`k+1`$. A finite partial order has strict order-preserving maps onto $`\{1,\dots,z\}`$ for every $`z`$ from the length of its longest chain to its number of elements, here $`|C|+|D|=|A|+|B|`$. $`\square`$

**Lemma 13.** Let $`q_k\lt a,b\lt q_{k+1}`$, and let $`\{a',b'\}`$ be the balanced multiset with the same sum. Then $`F_aF_b\preceq F_{a'}F_{b'}`$ is strict on $`[k+2,a+b]`$.

*Proof.* Here $`k\ge1`$. The first step in the proof of Proposition 4 is strict on this set by Lemma 12; use (ii). $`\square`$

**Proposition 14.** Let $`0\le b\lt q_l\lt a`$, $`q=q_l`$, $`m=a+b-q`$ and $`H=\max(l,h(m))`$. Then $`F_aF_b\preceq F_qF_m`$ is strict on $`[H,a+b]`$.

*Proof.* Induction on $`a+b`$, with the notation and the statements (a), (b), (c) of the proof of Proposition 6. Since $`b\lt m\lt a`$ and $`a\gt q`$, we have $`h(a)\ge H`$. If $`h(a)\gt H`$, then the coefficient at $`z=H`$ is $`0`$ on the left and positive on the right. So for $`z=H`$ we may assume $`h(a)=H`$. Then $`H\ge l+1`$ and $`m\gt q`$.

*Case $`b\ge1`$, $`z\gt H`$.* It suffices that the inequality in (b) that is used in the conclusion is strict on $`[H,a+b-1]`$. If $`m\le q`$, then $`H=l`$, and the inequality is $`F_ap_b\preceq F_qp_m`$. The first step replaces $`a,b_1`$ by $`q`$ and $`a+b_1-q\le m\le q`$. By induction it is strict on $`[l,a+b_1]`$ for these two factors. The other factors $`F_{b_i}`$ have $`h(b_i)\le l-1`$, so by (i) the step is strict on $`[l,a+b-1]`$. If $`m\gt q`$, the inequality is $`F_ap_b\preceq F_mp_q`$, obtained by moves at $`q'`$. Since $`b\lt q`$, some $`b_i`$ is less than $`q'`$. The last move with such a $`b_i`$ leads to $`q'`$ and $`m`$, and the other factors are then equal to $`F_{q'}`$. By induction and (i) it is strict on $`[H,a+b-1]`$.

*Case $`b\ge1`$, $`z=H=h(a)`$.* It suffices that the inequality $`p_ap_b\preceq p_qp_m`$ in (a) is strict at $`H-1`$. There are $`i,j`$ with $`b_i\lt q'\lt a_j`$, so at least one move at $`q'`$ is made. All numbers that occur in these moves have height at most $`H-1`$, because $`h(a_j)\le H-1`$ and $`h(q')=l-1`$. So by induction and (i) the first move is strict on $`[H-1,a+b-2]`$. This interval is not empty, since $`a\ge h(a)=H`$ and $`b\ge1`$.

*Case $`b=0`$.* Now $`F_aF_0=S(p_a)`$ and $`F_qF_m=S(p_qF_m+F_qp_m+p_qp_m)`$ with $`m=a-q\ge1`$. If $`m\le q`$, then $`H=l\lt h(a)`$, so only $`z\gt l`$ is left. By (c), $`p_a\preceq F_mp_q`$, and $`F_qp_m`$ has positive coefficients on $`[l,a-1]`$. If $`m\gt q`$, then $`H=h(m)`$ and $`p_a\preceq F_qp_m`$ by (c). The remaining terms $`F_mp_q`$ and $`p_qp_m`$ have positive coefficients on $`[H,a-1]`$ and $`[H-1,a-2]`$. Applying $`S`$ gives $`[H,a]`$. $`\square`$

### Proof of Theorem 9

Induction on $`w`$. For $`w\le2`$ there is only one shape. Let $`w\ge3`$, let $`T_1,\dots,T_r`$ be the subtrees at the children of the root, $`x_i`$ their numbers of internal vertices, and $`h'=h(w)-1`$. By (2) it suffices that $`p_T\preceq p_w`$ is strict on $`[h'+1,w-1]`$. The numbers $`y_1,\dots,y_r`$ belonging to $`p_w`$ have $`\max h(y_i)=h'`$.

*The $`x_i`$ are balanced.* Then some $`T_i\ne H_{x_i}`$, so $`x_i\ge3`$, and $`h(x_i)\lt x_i`$. By Theorem 1, $`p_T\preceq F_{T_i}\prod_{k\ne i}F_{x_k}\preceq p_w`$. By induction and (i) the second inequality is strict from $`\max(h(x_i)+1,\max_{k\neq i}h(x_k))\le h'+1`$ up to $`w-1`$.

*The $`x_i`$ are not balanced.* Then $`p_T\preceq\prod F_{x_i}`$, and the proof of Lemma 7 leads from the $`x_i`$ to the $`y_i`$ by at least one move. After the last move all numbers are $`y_i`$, of height at most $`h'`$. If it is a move at some $`q_l`$, it is strict on $`[h',w-1]`$ by Proposition 14 and (i). Otherwise it replaces two numbers strictly between $`q_k`$ and $`q_{k+1}`$ by a balanced pair, one of which is larger than $`q_k`$. So $`k+1\le h'`$, and by Lemma 13 and (i) the move is strict on $`[h'+1,w-1]`$. $`\square`$

### Proof of Theorem 10 and Corollary 11

If $`h(T)\gt h`$, then $`E(T,h)=0`$. If $`h(T)=h`$, then $`E(T,h)=F_T(h)`$ by (1), because $`E(T,z)=0`$ for $`z\lt h`$.

**The values.** For $`0\le\alpha\le r^{s-1}`$ let $`g_s(\alpha)=F_{q_s-\alpha}(s)`$, for $`s\ge1`$. We claim that $`g_s(\alpha)=\prod_{t=1}^sc_t^{\,d_t}`$, where $`d_t`$ are the digits of $`\alpha`$. For $`s=1`$ we have $`\alpha\in\{0,1\}`$ and $`g_1(0)=F_1(1)=1`$, $`g_1(1)=F_0(1)=1=c_1`$, as claimed. Let $`s\ge2`$. For $`\alpha=r^{s-1}`$ the claim is $`F_{q_{s-1}}(s)=c_s`$, and (2) gives $`F_{q_{s-1}}(s)=\sum_{x\lt s}F_{q_{s-2}}(x)^r`$. The term $`x=s-1`$ is $`c_{s-1}^{\,r}`$, the term $`x=s-2`$ is $`1`$ because all values are forced, and the others are $`0`$. Now let $`\alpha\lt r^{s-1}`$. The tree $`H_{q_s-\alpha}`$ has height $`s`$, and in $`\sum_{x\lt s}p(x)`$ only $`x=s-1`$ counts, because a subtree has height $`s-1`$. The sizes of the subtrees are $`q_{s-1}-\alpha_i`$ with $`0\le\alpha_i\le r^{s-2}`$, sum $`\alpha`$, and at most one $`\alpha_i`$ strictly inside. So $`d_{s-1}`$ of the $`\alpha_i`$ are $`r^{s-2}`$, one is $`\alpha-d_{s-1}r^{s-2}`$ and the others are $`0`$. The claim follows by induction on $`s`$.

**The optimal trees.** Let $`T`$ have height $`h\ge2`$ and $`w=q_h-\alpha`$ internal vertices, and let $`T_i,x_i`$ be as above. As before, $`E(T,h)=\prod_iF_{T_i}(h-1)`$. We determine when this is equal to $`g_h(\alpha)`$, which is the maximum by Theorem 1.

*No $`x_i`$ is less than $`q_{h-2}`$.* Suppose $`x_i\lt q_{h-2}`$. Since $`w\gt q_{h-1}`$, some $`x_j`$ is larger than $`q_{h-2}`$. In the proof of Lemma 7 we may begin with a move at $`q_{h-2}`$ with this pair. All $`x`$ have height at most $`h-1`$, and so have the results of the move. So by Proposition 14 and (i) the inequality $`p_T\preceq p_w`$ is strict at $`z=h-1`$, and $`T`$ is not optimal.

So $`x_i=q_{h-1}-\alpha_i`$ with $`0\le\alpha_i\le r^{h-2}`$ and $`\sum\alpha_i=\alpha`$. By Theorem 1, $`F_{T_i}(h-1)\le g_{h-1}(\alpha_i)`$.

*Digits.* Let $`D_t`$ be the sum of the $`t`$-th digits of the $`\alpha_i`$, $`1\le t\le h-1`$. Then $`\sum D_tr^{t-1}=\alpha`$ and $`\prod g_{h-1}(\alpha_i)=\prod c_t^{\,D_t}`$. If some $`D_t\ge r`$, then $`t\lt h-1`$, since $`\alpha\lt r^{h-1}`$, and we may replace $`D_t,D_{t+1}`$ by $`D_t-r,D_{t+1}+1`$. This makes the product larger, because $`c_{t+1}\gt c_t^{\,r}`$. After finitely many such steps the $`D_t`$ are the digits $`d_t`$ of $`\alpha`$. Hence $`T`$ is optimal if and only if $`D_t=d_t`$ for all $`t`$ and $`F_{T_i}(h-1)=g_{h-1}(\alpha_i)`$ for all $`i`$. If $`\alpha_i=r^{h-2}`$, the last condition says that $`T_i=P_{h-2}`$: any other tree with $`q_{h-2}`$ internal vertices has $`E(T_i,z)\le E(P_{h-2},z)`$ for all $`z`$, with strict inequality at $`z=h-1`$ by Theorem 9. (For $`q_{h-2}\le2`$ there is only one tree; otherwise $`h-1\le q_{h-2}`$.) If $`\alpha_i\lt r^{h-2}`$, then $`T_i`$ must have height $`h-1`$ or less and be optimal in the same sense. In fact its height is $`h-1`$, as $`x_i\gt q_{h-2}`$.

*Blocks.* We show by induction on $`h`$ that the optimal trees are those in the theorem. For $`h=1`$ there is only $`P_1`$. Let $`h\ge2`$. If $`T`$ is optimal, then in $`T_i`$ with $`\alpha_i\lt r^{h-2}`$ the leaves arise from blocks as described, in the numbers given by the digits of $`\alpha_i`$, and $`T_i`$ with $`\alpha_i=r^{h-2}`$ arises from $`P_{h-1}`$ by one block of level $`h-1`$. Since $`D_t=d_t`$, the total numbers are right. Conversely, let disjoint blocks be given, $`d_t`$ of level $`t`$. The blocks below the $`i`$-th child of the root are either one block of level $`h-1`$, or $`e_t\le d_t\le r-1`$ blocks of level $`t\le h-2`$. In the second case the $`e_t`$ are the digits of $`\alpha_i=\sum e_tr^{t-1}\lt r^{h-2}`$. So $`D_t=d_t`$, the $`T_i`$ are optimal by induction, and $`T`$ is optimal.

*Shapes.* The internal vertices of $`T`$ are $`P_h`$ without the union $`X`$ of the blocks, and $`T`$ determines $`X`$ up to automorphisms of $`P_h`$. It remains to see that $`X`$ determines the blocks. A vertex $`y`$ of depth $`h-t`$, $`t\le h-1`$, has all its $`r^{t-1}`$ descendants of depth $`h-1`$ in $`X`$ only if one block contains them all, since smaller blocks have at most $`\sum_{s\lt t}(r-1)r^{s-1}=r^{t-1}-1`$ elements together. So the blocks are the maximal ones contained in $`X`$. This proves Theorem 10. $`\square`$

**Proof of Corollary 11.** We count the choices of blocks up to automorphisms, by induction on $`h`$. For $`h=1`$ there is one choice. The $`d_{h-1}`$ blocks of level $`h-1`$ lie below different children of the root, and the choice of these children does not matter. The other blocks lie below the remaining $`r-d_{h-1}\ge1`$ children. If there is no other block, or only one, the choice is unique. If there are at least two and $`r-d_{h-1}\ge2`$, then all of them can be placed below the same child (their total size is less than $`r^{h-2}`$, and one places them in the order of decreasing size), or two of them below different children and the others anywhere, for example below the child of one of the two. These choices are not equivalent. If $`d_{h-1}=r-1`$, all other blocks lie below the one remaining child, and the question is the same for $`h-1`$ and the digits $`d_{h-2},\dots,d_1`$. This gives the criterion. If exactly the first $`i\le h-2`$ digits are $`r-1`$, there are $`r-1`$ choices for the next digit and $`1+(h-2-i)`$ for the rest; together with $`\alpha=r^{h-1}-1`$ this makes $`1+(r-1)\sum_{i=0}^{h-2}(h-1-i)=1+(r-1)\frac{h(h-1)}2`$. $`\square`$

### Computation

The program `check_unique.py` goes through all shapes with at most $`22`$ leaves for $`r=2`$, $`37`$ for $`r=3`$, $`52`$ for $`r=4`$ and $`69`$ for $`r=5`$. For every $`(n,z)`$ with $`h\le z\le w`$ it compares the maximum of $`E(T,z)`$ and the number of shapes that attain it with Theorems 9 and 10 and Corollary 11. All $`559`$ pairs agree. The pairs with more than one shape are

| $`r`$ | $`(n,z)`$: number of shapes |
|---|---|
| 2 | (13,4): 2, (21,5): 2 |
| 3 | (17,3): 2, (23,3): 2, (35,4): 2 |
| 4 | (31,3): 2, (34,3): 2, (43,3): 3, (46,3): 2 |
| 5 | (49,3): 3, (53,3): 2, (57,3): 2, (69,3): 4 |

A criterion with "at most $`2`$" in place of "at most $`1`$" fails, as it should. The program `check_strict.py` computes Proposition 14 and Lemma 13 for all pairs with $`a+b\le45,55,60,70`$ for $`r=2,3,4,5`$, and Lemma 12 for six pairs $`(r,k)`$, for two of them with $`6000`$ random pairs of sets and otherwise with all. In ANS-874 the reviewer reports an independent enumeration that also identifies the maximizing shapes.

## 8. Earlier work

Searched on 2026-12-26: DataCite, arXiv, OpenAlex and Semantic Scholar (partly refused because of rate limits), the web, and on GitHub issues in several collections of open problems and of proposed solutions, the overview files of aadrianvv/kiwi-math-slopdrop, and in part the code search (which has rate limits). "Not found" means only that.

- **[DR1], [DR2]** state the conjectures and verify them for $`r=2`$, $`n\le21`$ and $`r=3`$, $`n\le29`$. Without ties, the result is due to Hammersley and Grimmett [HG] for $`r=2`$ and to [DR2] for all $`r`$.
- **[S]** (3 December 2026) claims a proof of the parts (i), also for each fixed number of available values, that is, $`F_T(j)\le F_{H_w}(j)`$ for all $`j`$. It uses the inequality for intersection and union for sets of positions in a perfect tree, with values instead of coefficients. The abstract says that the "fixed-event questions in Conjectures 14(ii) and 20(ii)" remain undecided. Only the abstract was read. Lemma 3 and Proposition 4 carry this idea over to all coefficients. We do not know how sizes on two sides of a perfect tree are treated in [S].
- An issue on GitHub (Okidoki9903/unsolved-science, no. 4042, 2 December 2026) lists the question as open, without answers.
- **[C]** proves a $`q`$-analogue of the four functions theorem that Björner [B] had asked for, with inequalities between the coefficients of powers of $`q`$. Lemma 3, where the coefficients belong to a different basis, follows from an intermediate step of that proof, as shown in Section 3. The draft reviewed in ANS-847 had only the proof in Appendix A. [C] was read completely, [B] only in part.
- **[L]** formalizes [DR1] and [DR2] in Lean. In the state of 7 December 2026 it treats Conjectures 14 and 20 as open and uses them only as hypotheses.

- **[KR]** gives the recursion for $`E(T,z)`$ in the binary case, in the language of tournaments, and raises the question about forests.

A proof of the parts (ii), a characterization of the cases with several maximizers, and Corollary 8 were not found.

## Appendix A. Another proof of Lemma 3 for linked sets

**Two variables.** We also use polynomials in $`i`$ and $`i'=i+d`$. Let $`\mathcal C_2`$ be the set of combinations with coefficients $`\ge0`$ of $`\binom ix\binom dy`$, $`x,y\ge0`$, and write $`f\preceq_2g`$ if $`g-f\in\mathcal C_2`$. Again $`\mathcal C_2`$ is closed under sums and products. If $`f\in\mathcal C`$, then $`f(i)`$, $`f(i')`$ and $`f(i')-f(i)`$ are in $`\mathcal C_2`$, by $`\binom{i+d}z=\sum_y\binom i{z-y}\binom dy`$. If $`f\in\mathcal C_2`$, then putting $`d=0`$ gives an element of $`\mathcal C`$. We write $`f(x,y)`$ for the value at $`i=x,i'=y`$.

**Lemma A.1.** Let $`f\in\mathcal C_2`$. Then

```math
\sum_{0\le x\lt j}f(x,x)\in\mathcal C,\qquad \sum_{0\le x\lt y\lt j}f(x,y)\in\mathcal C,\qquad \sum_{0\le x\lt j\le y\lt j+e}f(x,y)\in\mathcal C_2 ,
```

the last one as a polynomial in $`i=j`$ and $`d=e`$.

*Proof.* The first statement is clear. Let $`f=\binom ia\binom db`$. For $`x\lt y`$ we have $`\binom{y-x}b=\binom{y-x-1}b+\binom{y-x-1}{b-1}`$, where the second term is absent for $`b=0`$, and

```math
\sum_{x\lt y\lt j}\binom xa\binom{y-x-1}{c}=\sum_{y\lt j}\binom y{a+c+1}=\binom j{a+c+2}.
```

For $`x\lt j\le y`$ we have $`\binom{y-x}b=\sum_c\binom{j-x}c\binom{y-j}{b-c}`$. The sum over $`y`$ gives $`\binom e{b-c+1}`$. In the sum over $`x`$ we write $`\binom{j-x}c=\binom{j-x-1}c+\binom{j-x-1}{c-1}`$ and use $`\sum_{x\lt j}\binom xa\binom{j-x-1}c=\binom j{a+c+1}`$. $`\square`$

**Linked sets.** The sets $`A,B,\dots`$ are as in Section 3. For $`A\ne\emptyset`$ let $`A_1,\dots,A_r`$ be the parts of $`A`$ in the trees at the children of the root, which are sets of the same kind; $`p_A=\prod_cF_{A_c}`$.

We call $`A`$ and $`B`$ *linked* if $`A\subseteq B`$ or $`B\subseteq A`$, or if both are not empty, for all $`c`$ with at most one exception $`A_c\subseteq B_c`$ or $`B_c\subseteq A_c`$, and in the exceptional case $`A_c`$ and $`B_c`$ are linked. (This is a recursive definition.)

**Lemma A.2.** Let $`A,B`$ be linked, $`C=A\cap B`$, $`D=A\cup B`$. Then, with $`i'=i+d`$,

```math
\begin{aligned}
&F_A(i)F_B(i')\preceq_2F_C(i)F_D(i'),\qquad F_B(i)F_A(i')\preceq_2F_C(i)F_D(i'),&&(\mathrm{A1})\\
&F_A(i)F_B(i')+F_B(i)F_A(i')\preceq_2F_C(i)F_D(i')+F_D(i)F_C(i').&&(\mathrm{A2})
\end{aligned}
```

In particular $`F_AF_B\preceq F_CF_D`$ (put $`d=0`$ in (A1)).

*Proof.* Induction on $`|D|`$. If one of the sets is empty, say $`B`$, then $`C=\emptyset`$, $`D=A`$; the two sides of (A2) are equal, and (A1) holds because $`F_A(i)\preceq_2F_A(i')`$. Let both sets be nonempty.

*Step 1: (A1) and (A2) hold for $`p_A,p_B,p_C,p_D`$ instead of $`F_A,F_B,F_C,F_D`$.* Note $`C_c=A_c\cap B_c`$ and $`D_c=A_c\cup B_c`$. By induction, (A1) and (A2) hold for the pairs $`A_c,B_c`$. All of these are linked, also if $`A\subseteq B`$ or $`B\subseteq A`$. Let $`L`$ be the set of $`c`$ with $`B_c\subseteq A_c`$ and $`R`$ the set of the other $`c`$ with $`A_c\subseteq B_c`$; at most one index $`c=m`$ is left. Let

```math
\begin{aligned}
U&=\prod_{c\in L}F_{B_c}(i)F_{A_c}(i'), & U_0&=\prod_{c\in L}F_{A_c}(i)F_{B_c}(i'),\\
V&=\prod_{c\in R}F_{A_c}(i)F_{B_c}(i'), & V_0&=\prod_{c\in R}F_{B_c}(i)F_{A_c}(i'),
\end{aligned}
```

and let $`\alpha=F_{A_m}(i)F_{B_m}(i')`$, $`\beta=F_{B_m}(i)F_{A_m}(i')`$, $`\gamma=F_{C_m}(i)F_{D_m}(i')`$, $`\delta=F_{D_m}(i)F_{C_m}(i')`$, or $`\alpha=\beta=\gamma=\delta=1`$ if there is no $`m`$. All these are in $`\mathcal C_2`$. By (A1) for the pairs $`A_c,B_c`$ and multiplication, $`u=U-U_0`$ and $`v=V-V_0`$ are in $`\mathcal C_2`$. By (A1) and (A2) for $`c=m`$, also $`\gamma-\alpha`$, $`\gamma-\beta`$ and $`\gamma+\delta-\alpha-\beta`$ are in $`\mathcal C_2`$. Now

```math
\begin{aligned}
p_C(i)p_D(i')&=UV\gamma, & p_D(i)p_C(i')&=U_0V_0\delta,\\
p_A(i)p_B(i')&=U_0V\alpha, & p_B(i)p_A(i')&=UV_0\beta .
\end{aligned}
```

This gives (A1) for the products, and (A2) follows from the identity

```math
UV\gamma+U_0V_0\delta-U_0V\alpha-UV_0\beta
=U_0V_0(\gamma+\delta-\alpha-\beta)+U_0v(\gamma-\alpha)+uV_0(\gamma-\beta)+uv\gamma .
```

*Step 2: from the products to the sums.* Let $`\Phi(x,y)=p_C(x)p_D(y)-p_A(x)p_B(y)`$ and $`\Psi(x,y)=\Phi(x,y)+\Phi(y,x)`$. By Step 1, $`\Phi`$ and $`\Psi`$ are in $`\mathcal C_2`$ as polynomials in $`x`$ and $`y-x`$. By (2), for $`j'=j+e`$,

```math
\begin{aligned}
F_C(j)F_D(j')-F_A(j)F_B(j')&=\sum_{x\lt j,\;y\lt j'}\Phi(x,y)\\
&=\sum_{x\lt j}\Phi(x,x)+\sum_{x\lt y\lt j}\Psi(x,y)+\sum_{x\lt j\le y\lt j'}\Phi(x,y),
\end{aligned}
```

which is in $`\mathcal C_2`$ by Lemma A.1. Exchanging $`A`$ and $`B`$ we get the other half of (A1). In the same way the difference of the two sides of (A2) is

```math
\sum_{x\lt j,\;y\lt j'}\Psi(x,y)=\sum_{x\lt j}\Psi(x,x)+2\sum_{x\lt y\lt j}\Psi(x,y)+\sum_{x\lt j\le y\lt j'}\Psi(x,y). \qquad\square
```

The sets $`Q_k\cup X`$ and $`Q_k\cup X'`$ constructed in the proof of Lemma 5 are linked: in the first case only the block with the two partially filled parts can be an exception, and in the second case every block is full or empty for one of the two sets. So this lemma can replace Lemma 3 in the proof of Proposition 4.

## References

- [B] A. Björner, A q-analogue of the FKG inequality and some applications, arXiv:0906.1389.
- [C] D. Christofides, A q-analogue of the four functions theorem, arXiv:0909.5137v1.
- [DR1] E. H. Dickey, N. A. Rosenberg, Labeled histories and maximally probable labeled topologies with multifurcation, arXiv:2511.16799v1. Section 3 read in part.
- [DR2] E. H. Dickey, N. A. Rosenberg, Maximally probable tree topologies with r-furcation, arXiv:2602.07426v1. Sections 6 and 7 read in part.
- [HG] J. M. Hammersley, G. R. Grimmett, Maximal solutions of the generalized subadditive inequality, 1974. Cited after [DR1] and [DR2], not consulted.
- [KR] M. C. King, N. A. Rosenberg, A mathematical connection between single-elimination sports tournaments and evolutionary trees, *Mathematics Magazine* 96 (2023), 484–497. Read in part.
- [L] google-deepmind/formal-papers-2025 (arxiv/2511.16799) and google-deepmind/formal-papers-2026 (arxiv/2602.07426), GitHub, state of 7 December 2026. The README files were read; the Lean files were not checked.
- [S] Zixuan He, Unique maximizers for tie-permitting histories of full trees, Zenodo, 10.5281/zenodo.24803066 (3 December 2026). Only the abstract was read.
