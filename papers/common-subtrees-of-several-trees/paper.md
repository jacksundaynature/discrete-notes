# Common subtrees of several leaf-labelled binary trees

2026-12-26 (version 6). Version 2 replaced the statements that Chapter 7 of the thesis of Humphries could not be read by a comparison with it, and added the answer to a question of Section 8. Version 3 added a Lean proof of Lemmas 1, 2 and 4, Propositions 3 and 5 and Theorem 1 (`lean/`, Section 12). Version 4 added Lean proofs of Propositions 6 and 7 and Theorems 2 and 3, except the last sentence of each of the two theorems. Version 5 added a Lean proof of most of Section 7. Version 6 adds Lean proofs of the last sentences of Theorems 2 and 3. The theorems and proofs in the text are those of version 1. The changes of versions 2 to 6 have not been reviewed, except that the definitions and statements of the Lean file of version 4, and eleven Lean statements of version 6, were compared with the text (Section 10).

> **Status.** AMR-2026-052. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed an earlier draft and found Sections 2 to 4 and Theorem 1 proved, and Theorems 2 and 3 in a weaker form, with a gap of a power of $`\log\log n`$ (report [ANS-568](../../reviews/ANS-568-codex-mast-k.md)). Section 5 is new since then, and so are the present forms of Theorems 2 and 3 and Section 7. The same system reviewed these parts in a second report, [ANS-575](../../reviews/ANS-575-codex-mast-k-v5.md), and found them proved. The programs have not been run by the reviewer; no proof uses them. Lemmas 1, 2 and 4, Propositions 3 and 5 and Theorem 1 (since version 3), and Propositions 6 and 7 and Theorems 2 and 3 except their last sentences (since version 4), are also proved in Lean 4 (folder `lean`, see Section 12); so are, since version 5, the upper bound of Section 7, the description of its trees $`A`$ and $`B`$, its remark on two trees and its statements for $`k=3`$, but not the four cases of its proof of the upper bound; and so are, since version 6, the last sentences of Theorems 2 and 3, the first with explicit constants in the lower and the upper bounds, the second with the explicit constant $`4`$. A third report of the same system, [ANS-670](../../reviews/ANS-670-codex-mast-lean-faithfulness.md), compared the definitions and statements of version 4 in the Lean file with the text and found them faithful; it did not compile the file, and the proofs of version 3 were not reviewed. The Lean proof of Section 7, added in version 5, was written after that report and has not been reviewed. The Lean proofs of version 6 were also written after it. A fourth report, [ANS-698](../../reviews/ANS-698-codex-052-lean-v6.md), compared seven statements of version 6 with the text and found them adequate; it did not compile the files. The statements with explicit constants in the upper bounds (`lean/Thm2Const.lean`) were added after that report; a fifth report, [ANS-706](../../reviews/ANS-706-codex-052-thm2const.md), compared them with the text, checked how the constants follow from Theorem 3, and found both adequate, again without compiling the files. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed: Section 11 lists what was searched. What is said there about Chapter 7 of the thesis of Humphries is taken from a later review report; we have not read that chapter ourselves.

## Abstract

Let $`\mathrm{mast}_k(n)`$ be the largest number $`m`$ such that any $`k`$ unrooted binary trees on the same $`n`$ labelled leaves have a common induced subtree with $`m`$ leaves, and let $`M_k(m)`$ be the least $`n`$ with $`\mathrm{mast}_k(n)\ge m`$. Markin proved $`\mathrm{mast}_2(n)=\Theta(\log n)`$. Among the earlier upper bounds for $`M_k(m)`$ that we found, the best one for fixed $`k\ge 4`$ is triply exponential in $`m`$, and for $`k=3`$ it is doubly exponential (both from Currie, Czabarka, Fischer, Simmons, Székely and Wicke, 2026). We show that for fixed $`k`$ the function $`M_k(m)`$ is a single exponential of a polynomial in $`m`$, and that the degree of the polynomial grows with $`k`$. For every fixed $`k`$ we find the order of magnitude: with $`L=\log_2n`$,

```math
\mathrm{mast}_k(n)=\Theta_k\big(L^{2/k}\big)\quad(k\ \text{even}),\qquad \mathrm{mast}_k(n)=\Theta_k\big((L/\log L)^{2/(k-1)}\big)\quad(k\ge3\ \text{odd}).
```

So three trees already differ from two: $`\mathrm{mast}_3(n)=\Theta(\log n/\log\log n)`$. For $`k=2`$ the argument gives another proof of Markin's theorem. The extremal examples contain a caterpillar; the order of magnitude is the same with and without the condition that one tree is a caterpillar.

**Labels.** *Proof*: a complete handwritten argument is given here. *Computation*: a finite check by the enclosed program, with its range. *Literature*: quoted from the cited source.

## 1. Definitions and results

A tree here is an unrooted binary tree whose leaves are labelled bijectively by a set $`X`$; $`T|Y`$ is the induced binary subtree on $`Y\subseteq X`$. Trees agree on $`Y`$ if their induced subtrees on $`Y`$ are equal as labelled trees. A caterpillar with order $`1,\dots,N`$ is the tree in which $`ab|ce`$ holds for all $`a\lt b\lt c\lt e`$. All logarithms are to base 2.

For $`r\ge 0`$ let $`G_r(n)`$ be the largest $`m`$ such that any $`r+1`$ trees on the same $`n`$ leaves, at least one of them a caterpillar, agree on some $`m`$ leaves. Clearly $`\mathrm{mast}_{k}(n)\le G_{k-1}(n)`$, and both functions are non-decreasing in $`n`$.

**Theorem 1 (proof).** Let $`p\ge 1`$ be fixed. Then, as $`n\to\infty`$ and with $`L=\log n`$,

```math
G_{2p-1}(n)=\Theta_p\big(L^{1/p}\big),\qquad G_{2p}(n)=\Theta_p\big((L/\log L)^{1/p}\big).
```

Theorem 1 is also proved in Lean (Section 12, version 3), in the form of inequalities: for $`n\ge n_p`$, $`G_r(n)`$ is at least $`c_p`$ times and at most $`C_p`$ times $`L^{1/p}`$, or $`(L/\log L)^{1/p}`$ for $`r=2p`$, with constants $`c_p,C_p\gt0`$ and $`n_p`$ that exist. The Lean proof has not been reviewed.

The case $`G_1(n)=\Theta(\log n)`$ is known (*literature*): the lower bound is due to Martin and Thatte [6], and a balanced tree together with a caterpillar gives the upper bound [2, 6].

**Theorem 2 (proof).** For every fixed $`k\ge2`$ we have $`\mathrm{mast}_k(n)=\Theta_k(G_{k-1}(n))`$. That is, $`\mathrm{mast}_k(n)=\Theta_k(L^{2/k})`$ for even $`k`$ and $`\mathrm{mast}_k(n)=\Theta_k((L/\log L)^{2/(k-1)})`$ for odd $`k\ge3`$. Equivalently, $`\log M_k(m)`$ has the order $`m^{k/2}`$ for even $`k`$ and $`m^{(k-1)/2}\log m`$ for odd $`k\ge3`$.

Theorem 2 is also proved in Lean (Section 12, version 4), in the form of inequalities as for Theorem 1, and in the form $`cG_{k-1}(n)\le\mathrm{mast}_k(n)\le G_{k-1}(n)`$ for $`n\ge n_k`$, with $`c\gt0`$ and $`n_k`$ that exist. Since version 6 the last sentence (the order of $`\log M_k(m)`$) is also in Lean, as inequalities: for $`k=2p`$ and $`m\ge8p`$, $`m^p\le(8p)^p\log M_k(m)`$; for $`k=2p+1`$ and $`m\ge(8p+4)^2`$, $`m^p\log m\le2(8p+4)^p\log M_k(m)`$; and, for all $`m\ge2`$, $`\log M_k(m)\le4(32p)^pm^p`$ for $`k=2p`$ and $`\log M_k(m)\le19(32(p+1))^pm^p\log m`$ for $`k=2p+1`$ (in all four, $`p\ge1`$). The Lean statement of version 4 was compared with the text in ANS-670, and the bounds of version 6 in ANS-698 (lower bounds) and ANS-706 (upper bounds) (Section 10); the reviewer did not compile the files.

**Theorem 3 (proof).** Define $`a_0(m)=\log m`$, $`a_1(m)=2m`$ and, for $`r\ge 2`$,

```math
a_r(m)=2m\big((r-1)(a_{r-2}(m)+2)+\log(r+1)\big).
```

Then for all $`k\ge 2`$ and $`m\ge 2`$

```math
\log M_k(m)\ \le\ 1+2^{k-1}\,\big(3a_{k-1}(m)+(11+4\log k)\lceil\log m\rceil+2+\log k\big).
```

In particular $`\log\log M_k(m)=O(k\log (km))`$, uniformly in $`k`$ and $`m`$.

The displayed bound of Theorem 3 is also proved in Lean (Section 12, version 4), and since version 6 so is the last sentence, with the constant $`4`$: $`\log\log M_k(m)\le4k\log(km)`$ for all $`k,m\ge2`$. The Lean statements were compared with the text in ANS-670 (version 4) and ANS-698 (version 6) (Section 10); the reviewer did not compile the files.

For comparison (*literature*): $`M_k(m)\le \mathrm{tw}_3\big(2^k(k-1)m+O(\log k)\big)`$ with $`\mathrm{tw}_3(x)=2^{2^{2^x}}`$, for $`k\ge3`$ and $`m\ge6`$ [1, Theorem 2]; $`M_k(m)\le M_2(M_{k-1}(m))`$ [1, (1.5)]; and $`M_2(m)=2^{\Theta(m)}`$ [2]. So for fixed $`k`$ the first bound is triply exponential in $`m`$. The abstract of [1] calls it a four-times iterated exponential; the function $`\mathrm{tw}_3`$ has three exponentiations, and a fourth one appears only in the dependence on $`k`$, through the factor $`2^k`$. We therefore quote the formula. For $`k=3`$ the recursion gives the doubly exponential bound $`M_3(m)\le 2^{2^{O(m)}}`$, which is better; for $`k=4`$ it gives a triply exponential bound, and for $`k\ge5`$ a higher tower. We found no other bound for general $`m`$ in [1]. The case $`m=4`$ (a common quartet) has been treated separately, with bounds that are exponential in $`k`$ [3, 4]; nothing here improves them.

## 2. Plane trees and chains

A rooted plane binary tree $`t`$ on the leaves $`1\lt 2\lt\dots\lt N`$, in this left-to-right order, is given by $`N-1`$ distinct numbers $`d_1,\dots,d_{N-1}`$: the root separates $`\lbrace 1,\dots,i\rbrace`$ from $`\lbrace i+1,\dots,N\rbrace`$ where $`d_i`$ is the smallest number, and so on in both parts. For $`i\lt j`$ put $`\mu(i,j)=\min(d_i,\dots,d_{j-1})`$. For $`i\lt j\lt l`$ the rooted triple is

* $`i|jl`$ (type L) if $`\mu(i,j)\lt\mu(j,l)`$,
* $`ij|l`$ (type R) if $`\mu(i,j)\gt\mu(j,l)`$.

The *left comb* has $`d_1\lt d_2\lt\dots`$, so all its triples have type L; the *right comb* has $`d_1\gt d_2\gt\dots`$, and all its triples have type R. (The names say where the single leaves hang.)

For an $`r`$-tuple $`\mathbf t=(t_1,\dots,t_r)`$ of such trees with the same leaf order and for $`\sigma\in\lbrace L,R\rbrace^r`$, a *$`\sigma`$-chain* is a set $`Z`$ of leaves such that every triple of $`Z`$ has type $`\sigma_i`$ in $`t_i`$, for every $`i`$. Sets with at most two leaves are chains.

**Lemma 1 (proof).** Let the trees $`c,t_1,\dots,t_r`$ agree, as unrooted trees, on a set $`Z`$, where $`c`$ is the caterpillar with order $`1,\dots,N`$ and the $`t_i`$ are plane trees with this leaf order. Then $`Z`$ is a union of at most $`r+1`$ chains (for various $`\sigma`$).

Lemma 1 is also proved in Lean (Section 12, version 3). The Lean proof has not been reviewed.

*Proof.* Let $`Z=\lbrace z_1\lt\dots\lt z_s\rbrace`$, fix one tree $`t=t_i`$, and put $`g_j=\mu(z_j,z_{j+1})`$; these are distinct numbers, because they are minima of the distinct $`d_i`$ over disjoint ranges. Suppose $`a\lt b\lt e`$ and $`g_b\gt g_a`$, $`g_b\gt g_e`$. Take the leaves $`z_a,z_b,z_{b+1},z_{e+1}`$. Then $`\mu(z_a,z_b)\le g_a\lt g_b`$ and $`\mu(z_{b+1},z_{e+1})\le g_e\lt g_b`$, so the clade of $`z_b,z_{b+1}`$ contains neither $`z_a`$ nor $`z_{e+1}`$, and the quartet is $`z_bz_{b+1}|z_az_{e+1}`$. In $`c`$ it is $`z_az_b|z_{b+1}z_{e+1}`$, a contradiction. So $`g_1,\dots,g_{s-1}`$ first decreases and then increases: there is $`h`$ with $`g_1\gt\dots\gt g_h\lt g_{h+1}\lt\dots\lt g_{s-1}`$. For leaves among $`z_1,\dots,z_{h+1}`$ every triple has type R, and for leaves among $`z_{h+1},\dots,z_s`$ every triple has type L. The leaf $`z_{h+1}`$ may be put into either part. Hence $`Z`$ is cut once into two consecutive parts, of type R and of type L. The $`r`$ cuts for the $`r`$ trees cut $`Z`$ into at most $`r+1`$ consecutive parts, and each part is a chain. ∎

## 3. The construction (upper bounds for mast)

For tuples $`\mathbf t`$ on $`N`$ leaves and $`\mathbf t'`$ on $`N'`$ leaves, both of the same length $`r\ge1`$, let $`\mathbf t\otimes\mathbf t'`$ be the tuple on $`NN'`$ leaves obtained by replacing every leaf of $`t_i`$ by a copy of $`t'_i`$. The copies are called blocks; they are intervals in the leaf order and clades in every tree. Let $`F_\sigma(\mathbf t)`$ be the largest size of a $`\sigma`$-chain. Call $`\sigma`$ *pure* if it is constant and *mixed* otherwise.

**Lemma 2 (proof).** Let $`r\ge1`$. If $`\sigma`$ is pure, then $`F_\sigma(\mathbf t\otimes\mathbf t')\le F_\sigma(\mathbf t)+F_\sigma(\mathbf t')-1`$. If $`\sigma`$ is mixed, then $`F_\sigma(\mathbf t\otimes\mathbf t')\le\max(2,F_\sigma(\mathbf t),F_\sigma(\mathbf t'))`$.

Lemma 2 is also proved in Lean (Section 12, version 3). The Lean proof has not been reviewed.

*Proof.* Let $`Z`$ be a $`\sigma`$-chain which meets at least two blocks and has at least three leaves. Suppose a block contains two leaves $`i\lt j`$ of $`Z`$. If $`Z`$ has a leaf $`l`$ in a later block, the triple is $`ij|l`$ in every tree, so $`\sigma`$ is constantly R; if $`Z`$ has a leaf in an earlier block, $`\sigma`$ is constantly L. So for mixed $`\sigma`$ every block contains at most one leaf of $`Z`$, and $`Z`$ gives a $`\sigma`$-chain of $`\mathbf t`$ of the same size. For $`\sigma`$ constantly L only the last block met by $`Z`$ can contain more than one leaf, for R only the first one. The blocks met by $`Z`$ form a chain of $`\mathbf t`$ and the leaves in one block form a chain of $`\mathbf t'`$, which gives the first bound. If $`Z`$ lies in one block or has at most two leaves, both bounds are clear. ∎

Fix $`h\ge 2`$. Define tuples $`V_r=V_r(h)`$ of length $`r`$. $`V_0`$ is the empty tuple on $`h`$ leaves. $`V_1`$ is the complete balanced tree on $`2^h`$ leaves. For $`r\ge 2`$ let $`W_r`$ consist of the left comb, the right comb and the $`r-2`$ trees of $`V_{r-2}`$, all on the leaves of $`V_{r-2}`$, and let $`V_r=W_r\otimes\dots\otimes W_r`$ with $`h`$ factors. The numbers of leaves are $`|V_r|=|V_{r-2}|^h`$, so

```math
|V_{2p}(h)|=h^{h^p},\qquad |V_{2p-1}(h)|=2^{h^p}.
```

**Proposition 3 (proof).** Every chain of $`V_r(h)`$, $`r\ge 1`$, has at most $`h+1`$ leaves. Consequently the caterpillar with the common leaf order and the $`r`$ trees of $`V_r(h)`$ agree on at most $`(r+1)(h+1)`$ leaves.

Proposition 3 is also proved in Lean (Section 12, version 3). The Lean proof has not been reviewed.

*Proof.* In a balanced tree of height $`h`$ a chain of $`s`$ leaves gives $`s-1`$ nested vertices, so $`s\le h+1`$. Let $`r\ge 2`$. The left comb has no triple of type R and the right comb has none of type L, so a pure chain of $`W_r`$ has at most two leaves, and by Lemma 2 a pure chain of $`V_r`$ has at most $`h+1`$ leaves. A mixed chain of $`W_r`$ is in particular a chain of $`V_{r-2}`$ (for $`r=2`$: a set of at most $`h`$ leaves), so it has at most $`h+1`$ leaves by induction; by Lemma 2 the same holds in $`V_r`$. The last statement is Lemma 1. ∎

## 4. Trees with a caterpillar (lower bound)

**Lemma 4 (proof).** Let $`r\ge 1`$, $`M\ge 1`$ be integers, let $`t_1,\dots,t_r`$ be plane trees with the same leaf order on a set $`X`$, and put $`\Lambda=(r+1)(2M)^{r-1}`$. If $`|X|\gt\Lambda`$, then at least one of the following holds.

* (A) There is $`Y\subset X`$ with $`|Y|\ge|X|/\Lambda`$ such that the first leaf $`x`$ of $`X`$, or the last leaf $`x`$ of $`X`$, lies outside the clade spanned by $`Y`$ in every $`t_i`$.
* (B) There are $`Z\subseteq X`$ with $`|Z|\ge M`$ and two indices $`a\ne b`$ such that all triples of $`Z`$ have type L in $`t_a`$ and type R in $`t_b`$.

Lemma 4 is also proved in Lean (Section 12, version 3). The Lean proof has not been reviewed.

*Proof.* Let $`X=\lbrace 1,\dots,N\rbrace`$. The root of $`t_i`$ cuts $`X`$ into $`\lbrace 1,\dots,p_i\rbrace`$ and $`\lbrace p_i+1,\dots,N\rbrace`$. The numbers $`p_1,\dots,p_r`$ cut $`X`$ into at most $`r+1`$ intervals; let $`J_0`$ be a longest one, $`|J_0|\ge N/(r+1)`$. Let $`A`$ be the set of $`i`$ for which $`J_0`$ lies to the right of the cut, and $`B`$ the set of the other $`i`$. For $`i\in A`$ the clade spanned by any subset of $`J_0`$ does not contain the leaf $`1`$; for $`i\in B`$ it does not contain $`N`$.

For $`i\in A`$ consider the path in $`t_i`$ from the right child of the root down to the leaf $`N`$. The clades hanging off this path, together with $`\lbrace N\rbrace`$, are intervals which partition $`\lbrace p_i+1,\dots,N\rbrace`$; call them the pieces of $`t_i`$. Two leaves $`j\lt j'`$ in different pieces and a leaf $`l\gt j'`$ in a third, later piece form a triple $`j|j'l`$. Symmetrically, for $`i\in B`$ the pieces are the clades hanging off the path from the left child of the root to the leaf $`1`$, together with $`\lbrace 1\rbrace`$, and leaves $`j\lt j'\lt l`$ in three different pieces form a triple $`jj'|l`$.

Start with $`J=J_0`$ and call all $`i`$ active. As long as $`A`$ and $`B`$ both contain active indices and some active $`i`$ has a piece $`P`$ with $`|P\cap J|\ge|J|/(2M)`$, replace $`J`$ by $`P\cap J`$ and make $`i`$ inactive. While both sets contain active indices, at most $`r-2`$ replacements have been made, so $`|J|\ge N/((r+1)(2M)^{r-2})\gt 2M`$ and therefore $`|P\cap J|\gt 1`$. (For $`r=1`$ one of the sets is empty from the start.) So $`P`$ is not the piece $`\lbrace N\rbrace`$ or $`\lbrace 1\rbrace`$, but a clade which contains neither $`1`$ nor $`N`$: for $`i\in A`$ the leaf $`1`$ is on the other side of the root, and $`N`$ is in another piece; similarly for $`i\in B`$. Hence for an inactive $`i`$ the clade spanned by a subset of $`J`$ contains neither $`1`$ nor $`N`$.

*Case 1: the procedure stops because $`A`$ or $`B`$ has no active index.* At most $`r-1`$ replacements were made, so $`|J|\ge N/\Lambda`$. If $`B`$ has no active index, take $`Y=J`$ and $`x=1`$; if $`A`$ has none, take $`x=N`$. This is (A).

*Case 2: it stops with active $`a\in A`$ and $`b\in B`$.* Then every piece of $`t_a`$ and of $`t_b`$ meets $`J`$ in fewer than $`|J|/(2M)`$ leaves. Choose $`z_1=\min J`$, and let $`z_{j+1}`$ be the first leaf of $`J`$ after the pieces of $`t_a`$ and of $`t_b`$ that contain $`z_j`$. Pieces are intervals, so between $`z_j`$ (included) and $`z_{j+1}`$ (excluded) there are fewer than $`|J|/(2M)`$ leaves of $`J`$. So at least $`2M`$ leaves are chosen. They lie in different pieces of $`t_a`$ and in different pieces of $`t_b`$, which gives (B). ∎

**Proposition 5 (proof).** Let $`r\ge 0`$, $`m\ge 2`$. If a caterpillar $`c`$ with order $`1,\dots,N`$ and $`r`$ plane trees with the same leaf order are given and $`\log N\gt a_r(m)`$, then the $`r+1`$ trees agree, as unrooted trees, on $`m`$ leaves.

Proposition 5 is also proved in Lean (Section 12, version 3). The Lean proof has not been reviewed.

*Proof.* Induction on $`r`$ in steps of two. For $`r=0`$ the condition is $`N\gt m`$. Let $`r\ge 1`$; for $`r\ge 2`$ let $`M`$ be the least integer with $`\log M\gt a_{r-2}(m)`$, and for $`r=1`$ let $`M=1`$. Since $`M\ge 2`$ for $`r\ge2`$, we have $`\log M\le a_{r-2}(m)+1`$. Then $`2m\log\Lambda\le a_r(m)`$ (for $`r=1`$ both sides are $`2m`$), so $`N\gt\Lambda^{2m}`$. Put $`X_0=\lbrace 1,\dots,N\rbrace`$ and apply Lemma 4 to $`X_0`$, then to $`X_1=Y`$, and so on, for as long as (A) holds, at most $`2m`$ times; the sizes satisfy $`|X_j|\gt\Lambda^{2m-j}`$, so the lemma applies each time.

If (B) occurs at some step, then on $`Z`$ the trees $`t_a`$ and $`t_b`$ are unrooted caterpillars with the order of $`Z`$, and so is $`c`$. So the three trees agree on $`Z`$, and it is enough to find an agreement set in $`Z`$ for $`c`$ and the other $`r-2`$ trees. Here $`|Z|\ge M`$ and $`\log M\gt a_{r-2}(m)`$, and the induction hypothesis applies.

Otherwise we get leaves $`x_1,\dots,x_{2m}`$ with $`x_j\in X_{j-1}`$ outside the clade spanned by $`X_j`$ in every $`t_i`$. At least $`m`$ of them were chosen on the same side, say as first leaves. These form an increasing sequence, and each of them is separated in every $`t_i`$ from all the later ones: every triple has type L. So each $`t_i`$ is on this set the unrooted caterpillar with the given order, like $`c`$. For last leaves the sequence is decreasing and all triples have type R; the unrooted tree is again the caterpillar in the order of the leaves. ∎

## 5. Trees without a caterpillar (lower bound)

Two sets of leaves are *separated* in a tree if they lie in disjoint clades. If $`Y_1,Y_2`$ are separated in every one of $`k`$ trees, and the trees agree as rooted trees on $`S_1\subseteq Y_1`$ and on $`S_2\subseteq Y_2`$, then they agree as rooted trees on $`S_1\cup S_2`$.

**Classes, heavy vertices, chains.** Let $`t`$ be a plane tree on a set $`X`$ and $`1\le\tau\lt|X|`$. Call a vertex heavy if its clade has more than $`\tau`$ leaves. The root is heavy, and every ancestor of a heavy vertex is heavy. The maximal clades with at most $`\tau`$ leaves are the *$`\tau`$-classes* of $`t`$. They partition $`X`$ into intervals of the leaf order.

The heavy vertices without heavy children span disjoint clades, so their number $`b`$ is less than $`|X|/\tau`$. There are $`b-1`$ heavy vertices with two heavy children. Divide the other heavy vertices into chains, a chain being a maximal sequence in which each vertex is the parent of the next one. The top of a chain is the root or a child of a vertex with two heavy children, so there are at most $`2(b-1)+1\lt2|X|/\tau`$ chains. Every class is spanned by a child of a vertex in a chain. So the classes are divided into fewer than $`4|X|/\tau`$ *groups*, according to the chain and to whether they are left or right children. Going down a chain, the left children move to the right in the leaf order, and each of them is separated from the clade that contains all later ones. So three leaves from three classes of a left group form a triple of type L; in a right group they form a triple of type R.

**Proposition 6 (proof).** Let $`k\ge2`$, $`m\ge2`$, and put $`s_0=0`$, $`s_1=2+\log k`$ and, for $`l\ge1`$,

```math
s_{l+1}=s_l+\lambda_l,\qquad \lambda_l=a_{k-1}(\lceil m/2^{l-1}\rceil)+11+4\log k.
```

Let $`k`$ plane trees with the same leaf order be given which do not agree, as unrooted trees, on any set of $`m`$ leaves. Let $`0\le j\le\lceil\log m\rceil`$. Then every set $`X`$ of at least $`2^{s_j}`$ leaves contains a set of $`2^j`$ leaves on which the $`k`$ trees agree as rooted trees.

Proposition 6 is also proved in Lean (Section 12, version 4), with the rooted agreement written as the equality of all rooted triples. The Lean statement was compared with the text in ANS-670 (Section 10); the reviewer did not compile the file.

*Proof.* Induction on $`j`$; $`j=0`$ is trivial. Let $`0\le j\lt\lceil\log m\rceil`$, let the statement hold for $`0,\dots,j`$, and let $`|X|\ge2^{s_{j+1}}`$. We say that a class has level $`0`$ if it has fewer than $`4k2^{s_1}`$ leaves, and level $`i\ge1`$ if its number of leaves is at least $`4k2^{s_i}`$ and less than $`4k2^{s_{i+1}}`$.

*Start.* Consider the $`\tau`$-classes of all $`k`$ trees for $`\tau=|X|/(4k)\ge1`$. If $`j\ge1`$, call a class tiny if it has fewer than $`4k2^{s_j}`$ leaves; if $`j=0`$, no class is tiny.

(a) Suppose that in every tree the tiny classes contain together at most $`|X|/(4k)`$ leaves. Let $`W`$ be the set of leaves that are in no tiny class, so $`|W|\ge\frac34|X|`$ (and $`W=X`$ if $`j=0`$). A *cell* is a non-empty intersection of $`k`$ classes that are not tiny, one from each tree. The cells are intervals and partition $`W`$. The first leaf of a cell is the first leaf of one of the $`k`$ classes, so there are at most as many cells as there are non-tiny classes in all trees together. For $`j\ge1`$ this is at most $`k|X|/(4k2^{s_j})=\frac14|X|2^{-s_j}`$, and so the cells with fewer than $`2^{s_j}`$ leaves contain together at most $`\frac14|X|`$ leaves. Therefore the cells with at least $`2^{s_j}`$ leaves contain together at least $`\frac12|X|`$ leaves; for $`j=0`$ this is trivial. Let $`Y_1`$ be such a cell. The $`k`$ classes that contain $`Y_1`$ have together at most $`k\tau=\frac14|X|`$ leaves. So there is another such cell $`Y_2`$ which is not contained in their union, and $`Y_2`$ is in a different class from $`Y_1`$ in every tree. So $`Y_1`$ and $`Y_2`$ are separated in every tree. By induction each contains a rooted agreement set of $`2^j`$ leaves, and together we have $`2^{j+1}`$ leaves, as required.

(b) Otherwise $`j\ge1`$ and for some tree $`t`$ the tiny classes contain more than $`|X|/(4k)`$ leaves. Their levels are $`0,\dots,j-1`$. Since $`\sum_{i\lt j}2^{-(j-i)}\lt1`$, there is a level $`i\lt j`$ such that the tiny classes of level $`i`$ contain more than $`2^{-(j-i)}|X|/(4k)`$ leaves. There are fewer than $`4|X|/\tau=16k`$ groups, so in some group the classes of level $`i`$ contain together at least $`2^{-(j-i)}|X|/(64k^2)`$ leaves. Let $`X'`$ be the union of these classes. We are in the following situation, with $`i_0=j`$:

> $`(S_i)`$: a set $`X'`$ of leaves, partitioned into classes of level $`i`$ of a tree $`t`$, which belong to one group; and
> $`|X'|\ge 2^{s_{i_0+1}-(i_0-i)}/(64k^2)`$ for some $`i_0`$ with $`i\lt i_0\le j`$.

*Size.* Put $`\tau_i=4k2^{s_{i+1}}`$, an upper bound for the classes of level $`i`$. In situation $`(S_i)`$ we have

```math
\frac{|X'|}{2k\tau_i}\ \ge\ \frac{2^{(s_{i_0+1}-s_{i+1})-(i_0-i)}}{512k^4}\ =\ \frac{1}{512k^4}\prod_{l=i+1}^{i_0}2^{\lambda_l-1}\ \ge\ \frac{2^{\lambda_{i+1}-1}}{512k^4}\ =\ 2^{a_{k-1}(\lceil m/2^i\rceil)+1}.\qquad(1)
```

In particular $`|X'|\gt\tau_i`$.

*Descent.* In situation $`(S_i)`$ restrict all trees to $`X'`$. For $`t`$ use the given partition of $`X'`$; for every other tree use its $`\tau_i`$-classes. If $`i\ge1`$, call a class tiny if it has fewer than $`4k2^{s_i}`$ leaves; for $`i=0`$ no class is tiny. No class of $`t`$ is tiny.

(c) Suppose that for some tree $`u\ne t`$ the tiny classes contain more than $`|X'|/(4k)`$ leaves. Then $`i\ge1`$, the levels of the tiny classes are $`0,\dots,i-1`$, and as in (b) for some $`i'\lt i`$ the tiny classes of level $`i'`$ contain more than $`2^{-(i-i')}|X'|/(4k)`$ leaves. There are fewer than $`4|X'|/\tau_i`$ groups. So in some group they contain at least

```math
2^{-(i-i')}\,\frac{\tau_i}{16k}=2^{-(i-i')}\,2^{s_{i+1}}/4
```

leaves. This is situation $`(S_{i'})`$ for the tree $`u`$, with $`i_0=i`$. The level has become smaller, so (c) happens only finitely often.

(d) Finally suppose that in every tree the tiny classes contain at most $`|X'|/(4k)`$ leaves. We define cells as in (a). In the same way (for $`i=0`$ trivially) the cells with at least $`2^{s_i}`$ leaves contain together at least $`\frac12|X'|`$ leaves. Choose such cells one after another, each in a different class from all earlier ones in every tree. A chosen cell excludes only the cells in the $`k`$ classes that contain it, which have together at most $`k\tau_i`$ leaves. So we can choose $`q\ge|X'|/(2k\tau_i)`$ cells $`Y_1,\dots,Y_q`$, which are pairwise separated in every tree.

Take one leaf from each $`Y_c`$. On these $`q`$ leaves $`t`$ is, as an unrooted tree, the caterpillar with the given leaf order, because the leaves lie in different classes of one group. By (1) $`\log q\gt a_{k-1}(m')`$ with $`m'=\lceil m/2^i\rceil`$, and $`m'\ge2`$ because $`2^i\lt2^j\lt m`$. By Proposition 5 the $`k`$ trees agree on $`m'`$ of these leaves. By induction each of the corresponding cells $`Y_c`$, with at least $`2^{s_i}`$ leaves, contains a set $`S_c`$ of $`2^i`$ leaves on which the trees agree as rooted trees. In every tree the sets $`S_c`$ lie in disjoint clades, so the induced tree on their union arises from the tree on the $`m'`$ leaves by replacing the leaf in $`Y_c`$ by the rooted tree on $`S_c`$. So the $`k`$ trees agree, as unrooted trees, on $`2^im'\ge m`$ leaves. This contradicts the assumption, so (d) does not occur, and the proof is complete. ∎

**Proposition 7 (proof).** Let $`k,m\ge2`$. If $`k`$ plane trees with the same leaf order have $`N`$ leaves and $`\log N\ge3a_{k-1}(m)+(11+4\log k)\lceil\log m\rceil+2+\log k`$, then they agree on $`m`$ leaves.

Proposition 7 is also proved in Lean (Section 12, version 4). The Lean statement was compared with the text in ANS-670 (Section 10); the reviewer did not compile the file.

*Proof.* Let $`J=\lceil\log m\rceil`$. Suppose they do not. The function $`a_{k-1}(x)/x`$ is non-decreasing for $`x\ge1`$, by the definition of $`a_r`$. For $`l\ge2`$ and $`2^{l-1}\le m`$ we have $`\lceil m/2^{l-1}\rceil\le m/2^{l-2}`$, so $`a_{k-1}(\lceil m/2^{l-1}\rceil)\le2^{-(l-2)}a_{k-1}(m)`$. Hence

```math
s_J=2+\log k+\sum_{l=1}^{J-1}\lambda_l\ \le\ 2+\log k+3a_{k-1}(m)+(11+4\log k)J\ \le\ \log N .
```

By Proposition 6 with $`j=J`$ the trees agree on $`2^J\ge m`$ leaves, a contradiction. ∎

*Proof of Theorem 3.* Let $`k`$ unrooted trees on $`n`$ leaves be given. Root each of them by subdividing an arbitrary edge, and draw it in the plane. (Agreement of the rooted trees implies agreement of the unrooted ones.) By the Erdős–Szekeres theorem two linear orders on $`s`$ leaves have a common subset of at least $`\sqrt s`$ leaves on which they are equal or reverse to each other, and a tree can be reflected. After $`k-1`$ steps there are $`N\ge n^{1/2^{k-1}}`$ leaves on which all $`k`$ trees have the same leaf order. By Proposition 7 it is enough that $`\log n\ge R:=2^{k-1}(3a_{k-1}(m)+(11+4\log k)\lceil\log m\rceil+2+\log k)`$, and there is an integer $`n`$ with $`R\le\log n\le R+1`$. For the last statement, $`a_r(m)+2\le 2m\cdot r\cdot(a_{r-2}(m)+2)\cdot C`$ with an absolute constant $`C`$, so $`a_r(m)\le (C'rm)^{r/2+1}`$. ∎

## 6. Proof of Theorems 1 and 2

*Lower bounds.* For fixed $`r`$ the recursion gives $`a_{2p-1}(m)=O_p(m^p)`$ and $`a_{2p}(m)=O_p(m^p\log m)`$. In the situation of $`G_r`$, draw the caterpillar with leaf order $`1,\dots,n`$; the Erdős–Szekeres step with the other $`r`$ trees costs only a constant factor in $`\log n`$. By Proposition 5 $`m`$ leaves are found as soon as $`\log n\ge C_r a_r(m)`$, which gives $`G_{2p-1}(n)\ge cL^{1/p}`$ and $`G_{2p}(n)\ge c(L/\log L)^{1/p}`$. For $`k`$ trees, Theorem 3 gives $`\log M_k(m)=O_k(a_{k-1}(m))`$, that is, $`O_k(m^{p})`$ for $`k=2p`$ and $`O_k(m^{p}\log m)`$ for $`k=2p+1`$. Solving for $`m`$ gives the lower bounds of Theorem 2.

*Upper bounds.* Given $`n`$, let $`h`$ be the least integer with $`|V_r(h)|\ge n`$. By Proposition 3 and monotonicity $`G_r(n)\le(r+1)(h+1)`$. For $`r=2p-1`$ we have $`2^{(h-1)^p}\lt n`$, so $`h=O(L^{1/p})`$. For $`r=2p`$ we have $`(h-1)^p\log(h-1)\lt L`$, so $`h=O_p((L/\log L)^{1/p})`$. This proves Theorem 1. For Theorem 2 use $`\mathrm{mast}_k(n)\le G_{k-1}(n)`$: $`k=2p`$ gives $`L^{1/p}=L^{2/k}`$, and $`k=2p+1`$ gives $`(L/\log L)^{1/p}=(L/\log L)^{2/(k-1)}`$. ∎

## 7. Three trees

The case $`k=3`$ is the first new one. Here the upper bound can be written down directly, and we indicate what the lower bound says. With $`L=\log n`$,

```math
c\,\frac{L}{\log L}\ \le\ \mathrm{mast}_3(n)\ \le\ C\,\frac{L}{\log L}.
```

*Upper bound (proof).* Let $`h\ge2`$. The leaves are the $`h^h`$ words of length $`h`$ over $`\lbrace1,\dots,h\rbrace`$ in lexicographic order, and $`\delta(i,j)`$ is the first position in which the words $`i`$ and $`j`$ differ. For $`i\lt j\lt l`$ define

* in tree $`A`$: $`i|jl`$ if $`\delta(i,j)\le\delta(j,l)`$, and $`ij|l`$ otherwise;
* in tree $`B`$: $`i|jl`$ if $`\delta(i,j)\lt\delta(j,l)`$, and $`ij|l`$ otherwise.

These are the two trees of $`V_2(h)`$: at every vertex of the $`h`$-ary tree of words, $`A`$ joins the $`h`$ branches by a left comb and $`B`$ by a right comb. The third tree is the caterpillar with the lexicographic order. By Lemma 1 a common subtree of the three trees is a union of at most three chains. Let $`z_1\lt\dots\lt z_s`$ be a chain with $`s\ge3`$ and $`\delta_j=\delta(z_j,z_{j+1})`$.

* Type L in both trees: $`\delta_1\lt\delta_2\lt\dots\lt\delta_{s-1}\le h`$, so $`s\le h+1`$.
* Type R in both trees: $`\delta_1\gt\delta_2\gt\dots`$, so $`s\le h+1`$.
* Type L in $`A`$ and R in $`B`$: $`\delta(z_i,z_j)=\delta(z_j,z_l)`$ for all $`i\lt j\lt l`$, so all $`\delta(z_i,z_j)`$ are equal. The words agree before one position and have different letters there, so $`s\le h`$.
* Type R in $`A`$ and L in $`B`$: $`\delta_1\gt\delta_2`$ and $`\delta_1\lt\delta_2`$, which is impossible.

So the three trees agree on at most $`3(h+1)`$ leaves, while $`\log n=h\log h`$. For other $`n`$ use monotonicity.

*Why two trees behave differently.* The trees $`A`$ and $`B`$ alone have a common subtree with $`2^h`$ leaves: the words over $`\lbrace1,2\rbrace`$, on which they are equal. In the case of three trees the caterpillar forbids it, because a common subtree must then be a caterpillar.

*Lower bound (Sections 4 and 5 for $`k=3`$).* Here $`a_2(m)=2m(\log m+2+\log3)`$.

* Suppose that one of the three trees is a caterpillar. Lemma 4 with $`r=2`$ and $`M`$ slightly larger than $`m`$ splits off one leaf at the cost of a factor of order $`m`$, or finds that the two other trees are opposite combs on more than $`m`$ leaves, so that all three trees are the same caterpillar there. After $`2m`$ leaves have been split off, $`m`$ of them lie on the same side. This needs $`m^{O(m)}`$ leaves, and by the upper bound this is the right order in the exponent.
* In general, Proposition 6 doubles a rooted common subtree again and again. If it has $`2^j`$ leaves, doubling it costs a factor of about $`2^{a_2(m/2^{j-1})}`$: if the doubling fails, one tree is a caterpillar on many separated sets, each with a common subtree of $`2^i`$ leaves for some $`i\lt j`$, and then $`m/2^i`$ of these sets are enough. The exponents $`a_2(m),a_2(m/2),a_2(m/4),\dots`$ have a sum of order $`a_2(m)`$, so nothing is lost against the case with a caterpillar.

Most of this section is also proved in Lean (Section 12, version 5): the displayed bound, in the form of inequalities as for Theorem 2; the upper bound $`\mathrm{mast}_3(n)\le3(h+1)`$ for $`n\le h^h`$, through Proposition 3 instead of the four cases above; the description of $`A`$ and $`B`$ by $`\delta`$; the common subtree of $`A`$ and $`B`$ with $`2^h`$ leaves; and, for the lower bound, the case with a caterpillar ($`G_2(n)`$) and $`\log M_3(m)=O(m\log m)`$. The Lean proof has not been reviewed.

## 8. What remains open here

1. The constants. For $`k=2p`$ the ratio $`\log M_k(m)/m^p`$ is bounded from both sides for fixed $`k`$; does it converge as $`m\to\infty`$? The same question for odd $`k`$ with $`m^p\log m`$.
2. The dependence on $`k`$. The factor $`2^{k-1}`$ in Theorem 3 comes from giving all trees one leaf order. Is it necessary when $`k`$ grows with $`m`$? *Added in version 2:* for $`m\ge5`$ a factor $`2^{k-1}`$ is necessary, since $`M_k(m)\gt(m-3)^{2^{k-1}}`$, already for caterpillars; for all $`k\ge2`$, $`m\ge5`$ the order of $`\log\log M_k(m)`$ is $`k\log(2+m/k)`$. See [AMR-2026-053](../common-subtrees-number-of-trees/paper.md).

## 9. Computation

`programs/check_mast.py`, `programs/check_scales.py` and `programs/check_three.py` (Python 3, integers only) check the statements on small cases; the outputs are in `data/`. `programs/control_scales.py` and `programs/control_constants.py` contain controls: they weaken one step, and the check must fail. None of this is part of any proof.

* Chains of $`V_r(h)`$ for $`(r,h)=(1,2),(1,3),(1,5),(2,2),(2,3),(2,4),(3,2),(4,2)`$, up to 256 leaves: never more than $`h+1`$.
* Exact largest agreement sets of the caterpillar and $`V_r(h)`$ for $`(r,h)=(1,2),(1,3),(1,4),(2,2),(2,3),(3,2)`$, up to 27 leaves: 4, 6, 8, 4, 7, 6, against the bounds 6, 8, 10, 9, 12, 12.
* Lemma 4: 3000 tuples of 2 to 4 trees with 40 to 150 leaves (random and nested combs); the procedure of the proof always ended with (A), with (B), or, when $`|X|`$ was too small, with $`|J|\le 2M`$.
* Proposition 6: the steps (a) to (d) with arbitrary small thresholds in the place of $`2^{s_i}`$, for 1500 tuples of 2 or 3 trees with 4096 leaves (random trees, combs and nested combs) and 1 to 4 thresholds. All inequalities of the proof are asserted. It ended with (a) 483 times, with (d) 919 times, of these 173 times after one descent (c) and 7 times after two; in the other 98 cases $`|X'|\le\tau_i`$, which (1) excludes for the thresholds of the proof.
* Controls for Proposition 6 (`programs/control_scales.py`): if left and right children of a chain are put into one group, the check fails for 10 of 21 tuples (it passes for all 21 without this change); if the tiny classes are not excluded in (a), two opposite combs with 4096 leaves give no separated pair of cells with more than one leaf among the 200 cells tried.
* Controls for the constants of Section 5 (`programs/control_constants.py`): with $`2|X|/\tau`$ in the place of the bound $`4|X|/\tau`$ for the number of groups, the check fails for a tree with 26 groups (the bound of the proof is 32, the weakened one 16); with weights 1 in the place of $`2^{-(j-i)}`$ it fails for a tree whose tiny classes have two levels; both inputs pass with the original constants, the first one ending with $`|X'|\le\tau_i`$. For the sum in Proposition 7 (floating point, $`2\le k\le8`$, 3037 values of $`m`$) the largest ratio of $`s_J`$ to its bound was 0.7285; with $`a_{k-1}(m)`$ in the place of every $`a_{k-1}(\lceil m/2^{l-1}\rceil)`$ the bound fails for 21154 of 21259 pairs.
* Control for Proposition 3: with two left combs in place of a left and a right comb the bound $`h+1`$ fails (chain of 10 leaves against 5).
* Section 7: for words of length $`h`$ over $`q`$ letters, $`(q,h)=(2,2),(3,2),(2,3),(3,3),(2,4),(4,2),(5,2)`$: the description by $`\delta`$ agrees with the nested combs for all triples, and the largest chains have $`h+1`$, $`h+1`$, $`q`$ and 2 leaves in the four cases. Control: with $`B`$ replaced by $`A`$ the bound $`h+1`$ fails.

## 10. Review

A second AI system (OpenAI Codex) reviewed Draft 2 of this note (report [ANS-568](../../reviews/ANS-568-codex-mast-k.md), 24 December 2026). Draft 2 had the present Sections 2 to 4 and the weaker result $`\mathrm{mast}_k(n)=(\log n)^{1/\lfloor k/2\rfloor+o(1)}`$, with a gap of a power of $`\log\log n`$ for $`k\ge2`$.

* *Found proved:* Lemmas 1, 2 and 4, Propositions 3 and 5, Theorem 1, and the weaker forms of Theorems 2 and 3 of that draft. The dichotomy at one scale from which those were derived (Lemma 6 and Proposition 7 of Draft 2) was also found correct; it is replaced here by the present Section 5, and the numbers 6 and 7 now denote other statements.
* *Corrected after the report:* the quotation of [1, Theorem 2], where $`2^k`$ had been misprinted as $`2k`$; the description of the bounds of [1]; the credit for $`G_1`$; the condition $`r\ge1`$ in Lemma 2; the way of rooting.
* *Not covered by this report:* Section 5, the present Theorems 2 and 3, Section 7, and the programs. The reviewer checked small cases with a separate program, for the statements of Draft 2.
* *Open point of the report:* priority, because Chapter 7 of [5] could not be read. It has been read since then by the reviewer of another note (Section 11).

The second report, [ANS-575](../../reviews/ANS-575-codex-mast-k-v5.md) (24 December 2026), is about Draft 5, whose Sections 1 to 8 are the present ones without any change.

* *Found proved:* Propositions 6 and 7, Theorem 3 with its explicit bound, Theorem 2, and Section 7. The quotations and attributions in Section 1 were found correct.
* *Open point of the report:* priority. The comparison with the named sources is accurate, but this does not show that there is no earlier result.
* *Not repeated:* the computations of Section 9. The reviewer did not run our programs, and its own program for this draft stopped before its first test.

After the second report we changed only the status, one sentence of the abstract on earlier bounds, the place of the output files in Section 9, this section, and Section 11. These changes have not been reviewed.

A third report, [ANS-670](../../reviews/ANS-670-codex-mast-lean-faithfulness.md), compared the Lean file of version 4 with the text. It found the definitions and the statements of Propositions 6 and 7 and Theorems 2 and 3 faithful, and no definition that makes a statement trivial. It asked for two changes of wording, which are made: the list of what is not in Lean (Section 12) now includes the results quoted in Section 8, and two sentences that named Theorems 2 and 3 without their exceptions now state them. The reviewer did not compile the file, because the check for other Lean processes failed on its machine, and it did not review the proofs of version 3. The parts of versions 5 and 6 were written after it.

A fourth report, [ANS-698](../../reviews/ANS-698-codex-052-lean-v6.md), compared seven Lean statements of version 6 with the text: `thm3_loglog`, `lower_even`, `lower_odd`, `upper_even`, `upper_odd`, `thm2_order_even` and `thm2_order_odd` (Section 12). It found them adequate, and it found that the definition of $`M_k(m)`$ in Lean does not make them trivial. It asked for two changes of wording in `lean/README.md` (which lemmas the constants of `upper_even` and `upper_odd` come from, and which statements compare real numbers), which are made. The reviewer did not compile the files. The file `lean/Thm2Const.lean` was added after this report.

A fifth report, [ANS-706](../../reviews/ANS-706-codex-052-thm2const.md), is about the changes made after ANS-698. It compared the four theorems of `lean/Thm2Const.lean` (`upper_even_explicit`, `upper_odd_explicit`, `thm2_order_even_explicit`, `thm2_order_odd_explicit`) with the text, checked by hand how their constants follow from Theorem 3, and found both adequate. It confirmed the two changes of wording, and it found no sentence among the changes that overstates what is in Lean. The reviewer did not compile the files. After this report only the sentences on the reviews and on the number of compilations were changed. Apart from these three reports, the Lean proofs of Section 12 were not reviewed.

## 11. Earlier work and searches

*Searches on 24 December 2026 (JST).* DataCite: agreement subtree, maximum agreement subtree, common subtree, common quartet, the authors of [1, 2, 3], and paraphrases such as "several trees", "same branching", "agree on"; also the 561 records (297 titles) of one automated author who published many notes on binary trees in November 2026, once as a list and once by the words agreement, caterpillar, phylogenetic, Szekeres, subtree, leaves, tree, tanglegram, Ramsey, comb, logarithm. arXiv abstracts: agreement subtree, agreement subtrees, common subtree. The texts of [1, 2, 3, 4]. In these places we found no bound for $`M_k(m)`$ with $`k\ge3`$ and general $`m`$ better than those of [1] quoted in Section 1. The case $`m=4`$ is treated in [3, 4]. The lists of papers citing [1] and [2] were not available to us.

*The thesis of Humphries [5] (2008).* Automatic retrieval of the text was refused to us. The reviewer of AMR-2026-053 (OpenAI Codex) could read the extracted text of Chapter 7, printed pages 75 to 86, and describes it in Section 7 of the report [ANS-581](../../reviews/ANS-581-codex-multik.md). The chapter defines $`M_k(m)`$, written $`\tau_k(m)`$, and the corresponding number $`\kappa_k(m)`$ for $`k`$ caterpillars. The bounds quoted in the report are for caterpillars: $`\kappa_k(m)\le g^{k-1}(m)`$, the iterate of $`g(x)=x^2-2x+2`$ (Corollary 7.2.10), that is, $`\kappa_k(m)\le(m-1)^{2^{k-1}}+1`$; $`\kappa_2(m)\gt m^2-2m-3`$ (Theorem 7.3.5); $`\kappa_2(5)=13`$ (Theorem 7.3.6). So for fixed $`k`$ the number for caterpillars is at most a polynomial in $`m`$, while $`\log M_k(m)`$ has the order given in Theorem 2. For general trees, [3] says that the chapter proves $`M_k(m)`$ finite with bounds of tower type; the report does not quote these bounds, and we have not compared ours with them. The report is not a search for all earlier results. Novelty is not claimed.

*The note of Yorke and Valyu DeepResearch [4].* Its text concerns common quartets only, that is, $`M_k(4)`$; it has no bound for general $`m`$.

The proof of Section 5 replaces the pieces along one path in [2] by a decomposition of all trees at several scales. The use of the Erdős–Szekeres theorem to give all trees one leaf order, and the idea of adding one leaf while the rest shrinks by a bounded factor, are taken from [2]; see also [6].

## 12. The Lean proof (versions 3 to 6)

The file `lean/SeveralTrees.lean` contains a proof of Lemmas 1, 2 and 4, Propositions 3 and 5 and Theorem 1 (version 3) and of Propositions 6 and 7, Theorem 2 except its last sentence, and the displayed bound of Theorem 3 (version 4) and most of Section 7 (version 5) in Lean 4 with Mathlib, without `sorry` and with the standard axioms only (`propext`, `Classical.choice`, `Quot.sound`). The parts of versions 4 and 5 are added at the end of the file; the earlier parts are unchanged. The Lean proof was written by Claude; the file of version 5 was compiled twice by Claude. ANS-670 compared its definitions and statements of version 4 with the text (Section 10); the reviewer did not compile it. Version 6 adds four files, `lean/MkBasic.lean`, `lean/Thm2Order.lean`, `lean/Thm3LogLog.lean` and `lean/Thm2Const.lean`, which import `lean/SeveralTrees.lean`, directly or through each other, and prove the last sentences of Theorems 2 and 3, also without `sorry` and with the standard axioms only; `lean/SeveralTrees.lean` is unchanged. These files were written by Claude. They were compiled twice by Claude, and ANS-698 and, for `lean/Thm2Const.lean`, ANS-706 compared their main statements with the text (Section 10); the reviewer did not compile them. `lean/README.md` has the details, the versions of Lean and Mathlib, and how to check the files.

*The definitions.* The first part of the file is the Lean file of [7], unchanged (its version 7). The definitions are taken from there or follow Sections 1 to 4.

- A tree is a rooted binary tree with distinct natural numbers at the leaves, read as an unrooted tree by forgetting the root. Every unrooted binary tree arises in this way.
- A plane tree is a tree in which, at every vertex, the leaves of the left subtree are smaller than those of the right subtree; the leaf order is the order of the natural numbers. The leaves are numbered from $`0`$ instead of $`1`$.
- Triples of type L and R, chains and $`\sigma`$-chains are defined by rooted triples, as in Section 2. The numbers $`d_i`$ and $`\mu(i,j)`$ are not used.
- Agreement with the caterpillar is defined as in the text: the tree and the caterpillar of the order of the natural numbers induce the same unrooted tree on the set (`AgreeT`). [7] proves in Lean that this is equivalent to the agreement of all quartets.
- The product $`\mathbf t\otimes\mathbf t'`$, the tuples $`V_r(h)`$ and the numbers $`a_r(m)`$, with logarithms to base 2, follow Sections 3 and 4.
- $`G_r(n)`$ is `Gc r n`, defined as in Section 1: the largest $`m\le n`$ such that any caterpillar and any $`r`$ trees, all with the leaves $`0,\dots,n-1`$, agree on some set of $`m`$ leaves, that is, each of the $`r`$ trees induces on it the same unrooted tree as the caterpillar. The caterpillar may have any order of the leaves (`IsCatOrd`). The proof uses the number `G r n`, in which the caterpillar has the order of the natural numbers, and `Gc_eq` proves `Gc r n = G r n` by renaming the leaves by their rank in the order of the caterpillar.
- (Version 4.) $`k`$ trees agree on a set as unrooted trees if every quartet of four leaves of the set is the same in all trees (`UAg`); this is equivalent to the equality of the induced unrooted trees (`agreeTT_iff`). They agree as rooted trees if every rooted triple is the same in all trees (`RAg`); this form is used in Proposition 6. A separate lemma stating its equivalence with the isomorphism of the induced rooted trees is not in the file; it follows from `prune_some`, `determ` and `iso_trip` of the file (ANS-670).
- (Version 4.) $`\mathrm{mast}_k(n)`$ is `mast k n`, the largest $`m\le n`$ such that any $`k`$ trees with the leaves $`0,\dots,n-1`$ agree on some set of $`m`$ leaves; $`M_k(m)`$ is `Mk k m`, the least $`n\ge1`$ with this property for $`m`$.
- (Version 4.) The $`\tau`$-classes, the groups and the cells of Section 5 are defined by recursion on the tree (`cls`, `gr`) and as intersections of classes (`cell`). The numbers $`s_l`$ are `sq k m l`, with $`\lceil m/2^i\rceil=(m+2^i-1)/2^i`$ and $`\lceil\log m\rceil`$ given by `Nat.clog 2 m`.
- (Version 5.) The leaves $`0,\dots,h^h-1`$ of $`V_2(h)`$ are read as words of length $`h`$: the digits in base $`h`$, the most significant first, so the letters are $`0,\dots,h-1`$ instead of $`1,\dots,h`$. $`\delta(a,b)`$ is `fd h h a b`, defined by recursion on the length; `fd_spec` proves that it is the first position in which the digits differ. The trees $`A`$ and $`B`$ are `V h 2 0` and `V h 2 1`, the powers of left combs and of right combs.

*The statements.*

- `lemma1` is Lemma 1: the set is the union of $`r+1`$ sets, each of them a $`\sigma`$-chain for some $`\sigma`$. `agree_le` gives the bound $`(r+1)c`$ used in Proposition 3 when every $`\sigma`$-chain has at most $`c`$ leaves.
- `lemma2` is Lemma 2, `chain_bound` and `prop3` are the two statements of Proposition 3, `lemma4` is Lemma 4 and `prop5` is Proposition 5.
- `thm1_odd_report` and `thm1_even_report` are Theorem 1, for `Gc`: for $`p\ge1`$ there are $`c,C\gt0`$ and $`n_0`$ such that for all $`n\ge n_0`$, with $`L=\log n`$,

```math
cL^{1/p}\le G_{2p-1}(n)\le CL^{1/p},\qquad c\,(L/\log L)^{1/p}\le G_{2p}(n)\le C\,(L/\log L)^{1/p}.
```

- `prop6` is Proposition 6: under the hypotheses `P6Hyp k m t X0` (plane trees containing a set $`X_0`$ of leaves, with no set of $`m`$ leaves of $`X_0`$ on which they agree as unrooted trees), every $`X\subseteq X_0`$ with $`|X|\ge2^{s_j}`$, $`j\le\lceil\log m\rceil`$, contains $`2^j`$ leaves on which they agree as rooted trees.
- `prop7` is Proposition 7, and `prop7_on` is the same for trees that are plane on the set only.
- `thm3_main` is the main step of Theorem 3: for $`k,m\ge2`$ and $`\log n\ge R=2^{k-1}(3a_{k-1}(m)+(11+4\log k)\lceil\log m\rceil+2+\log k)`$, any $`k`$ trees with the leaves $`0,\dots,n-1`$ agree on some set of $`m`$ leaves. `thm3` is the displayed bound $`\log M_k(m)\le1+R`$.
- `thm2_even` and `thm2_odd` are Theorem 2: for $`p\ge1`$ there are $`c,C\gt0`$ and $`n_0`$ such that for all $`n\ge n_0`$

```math
cL^{1/p}\le \mathrm{mast}_{2p}(n)\le CL^{1/p},\qquad c\,(L/\log L)^{1/p}\le \mathrm{mast}_{2p+1}(n)\le C\,(L/\log L)^{1/p}.
```

- `thm2_theta` is the first form: for $`k\ge2`$ there are $`c\gt0`$ and $`n_0`$ with $`cG_{k-1}(n)\le\mathrm{mast}_k(n)\le G_{k-1}(n)`$ for $`n\ge n_0`$.
- (Version 5.) `sec7_upper`: $`\mathrm{mast}_3(n)\le3(h+1)`$ for $`h\ge1`$ and $`n\le h^h`$. `sec7_order` is the displayed bound of Section 7 in the form of inequalities: there are $`c,C\gt0`$ and $`n_0`$ with $`c\,L/\log L\le\mathrm{mast}_3(n)\le C\,L/\log L`$ for $`n\ge n_0`$ (`thm2_odd` for $`p=1`$).
- (Version 5.) `sec7_A` and `sec7_B`: for $`a\lt b\lt c\lt h^h`$, $`A`$ has the triple $`a|bc`$ if $`\delta(a,b)\le\delta(b,c)`$ and $`ab|c`$ otherwise, and $`B`$ the same with $`\lt`$ in place of $`\le`$. `sec7_two_trees`: for $`h\ge2`$, $`A`$ and $`B`$ agree on the $`2^h`$ words over two letters (`sec7_two_trip`: they have the same rooted triples there).
- (Version 5.) `sec7_cat` is Theorem 1 for $`r=2`$ (the case with a caterpillar), and `sec7_Mk` is $`\log M_3(m)\le1+Dm\log m`$ for $`m\ge2`$, with a constant $`D\gt0`$ that exists, from Theorem 3 and $`B_3(m)=O(m\log m)`$ (`sec7_B7`).
- (Version 6.) `thm3_loglog` (`lean/Thm3LogLog.lean`) is the last sentence of Theorem 3 with the constant $`4`$: $`\log\log M_k(m)\le4k\log(km)`$ for all $`k,m\ge2`$.
- (Version 6.) `lower_even` and `lower_odd` (`lean/Thm2Order.lean`) are the lower bounds of the last sentence of Theorem 2: for $`p\ge1`$, $`m^p\le(8p)^p\log M_{2p}(m)`$ for $`m\ge8p`$, and $`m^p\log m\le2(8p+4)^p\log M_{2p+1}(m)`$ for $`m\ge(8p+4)^2`$. `upper_even` and `upper_odd` are the upper bounds: for $`p\ge1`$ there is $`C\gt0`$ with $`\log M_{2p}(m)\le Cm^p`$, or $`\log M_{2p+1}(m)\le Cm^p\log m`$, for all $`m\ge2`$. `thm2_order_even` and `thm2_order_odd` state the two bounds together, with $`c,C\gt0`$ and $`m_0`$ that exist; their proofs take $`c=(8p)^{-p}`$ and $`m_0=8p`$, or $`c=1/(2(8p+4)^p)`$ and $`m_0=(8p+4)^2`$:

```math
c\,m^p\le\log M_{2p}(m)\le C\,m^p,\qquad c\,m^p\log m\le\log M_{2p+1}(m)\le C\,m^p\log m\qquad(m\ge m_0).
```

- (Version 6.) `upper_even_explicit` and `upper_odd_explicit` (`lean/Thm2Const.lean`) are the upper bounds with explicit constants: for $`p\ge1`$ and all $`m\ge2`$,

```math
\log M_{2p}(m)\le4(32p)^p\,m^p,\qquad \log M_{2p+1}(m)\le19\,(32(p+1))^p\,m^p\log m.
```

  `thm2_order_even_explicit` states this bound for $`k=2p`$ together with `lower_even`, for $`m\ge8p`$, and `thm2_order_odd_explicit` the bound for $`k=2p+1`$ together with `lower_odd`, for $`m\ge(8p+4)^2`$. So for each $`k\ge2`$ all constants, and the $`m`$ from which the bounds hold, are given.

- (Version 6.) `MkBasic.lean` proves the relations between `MkProp`, `mast` and `Mk`; it is the file of the same name of [AMR-2026-053](../common-subtrees-number-of-trees/paper.md), unchanged. Of it, `Thm2Order.lean` uses `mkprop_iff_mast` (for $`n\ge1`$, any $`k`$ trees on $`n`$ leaves agree on $`m`$ leaves if and only if $`m\le\mathrm{mast}_k(n)`$) and `lt_mk` (if they do not, then $`n\lt M_k(m)`$).

The subtractions of natural numbers in the statements are listed in `lean/README.md`; `2 * p - 1` in Theorems 1 and 2 and `k - 1` in Theorems 2 and 3 are exact since $`p\ge1`$ and $`k\ge2`$. Of the statements of version 6, only `lower_mk` has a subtraction, `k - 1`, which is exact since $`k\ge2`$.

*Differences from the text.*

- Proposition 3 is proved for $`h\ge1`$; the text assumes $`h\ge2`$.
- In Lemma 2 the mixed bound is $`\max(a,b)`$ instead of $`\max(2,a,b)`$. This is a little stronger, and the same for trees with at least two leaves. The pure bound is proved when $`\sigma`$ takes the value L at one index (or the value R at one index), which covers a constant $`\sigma`$.
- Lemma 1 is proved by induction on the tree instead of with the numbers $`\mu(i,j)`$. For one plane tree whose two subtrees both meet $`Z`$, the cut is the largest leaf of $`Z`$ in the left subtree: three leaves of $`Z`$ on the left, with a leaf of $`Z`$ on the right, have type R because of the quartet in the caterpillar, and three leaves on the right, with this cut, have type L. Lemma 1 is proved for any plane trees containing $`Z`$.
- In Case 2 of Lemma 4 the leaves are chosen greedily, each one outside the pieces of $`t_a`$ and of $`t_b`$ that contain the leaves chosen before, instead of one after another along the order. Every leaf of $`J`$ shares a piece of $`t_a`$ or of $`t_b`$ with fewer than $`|J|/M`$ leaves of $`J`$, so at least $`M`$ leaves are chosen, which is the bound needed for (B).
- Lemma 4 and Proposition 5 are stated for plane trees that contain the set $`X`$. For Theorem 1 they are proved again for trees that are plane on $`X`$ only, that is, with no leaves $`a\lt b\lt c`$ of $`X`$ forming the triple $`ac|b`$; the proofs are the same.
- In Proposition 5 the number $`M`$ of the proof is replaced by a natural number that can be smaller; the threshold is still at most $`2^{a_r(m)}`$.
- Theorem 1 is stated as inequalities with constants that exist, not with $`\Theta_p`$. The step of Section 6 that gives all trees one leaf order is the Erdős–Szekeres theorem applied to the positions of the leaves in each tree in turn; it gives a set $`Y`$ with $`n\le|Y|^{2^r}`$ on which all $`r`$ trees are plane, so $`\log|Y|\ge2^{-r}\log n`$. For the upper bound the trees of $`V_r(h)`$ are restricted to the leaves $`0,\dots,n-1`$ directly, so the monotonicity of $`G_r`$ is not used.
- The proof of Theorem 1 works with `G r n`, in which the caterpillar has the order of the natural numbers. The definition `Gc` of Section 1, with a caterpillar of any order, is also in the Lean file, and `Gc_eq` proves that the two numbers are equal; `thm1_odd` and `thm1_even` are Theorem 1 for `G`.
- The Erdős–Szekeres theorem is in the Archive of Mathlib, which is not compiled into the Mathlib library. The Lean file therefore contains a copy of the Mathlib file `Archive/Wiedijk100Theorems/AscendingDescendingSequences.lean` at commit `0df444a360eaa60ab8c11dca51a86af692955474`, unchanged except that its `import` lines were moved to the top of the file. That file is Copyright (c) 2020 Bhavik Mehta and is released under the Apache 2.0 license; its copyright notice is kept in the copy.

- (Version 4.) Proposition 6 is stated for plane trees that contain the set $`X_0`$, as Lemma 4. The groups of Section 5 are counted by induction on the tree, which gives (number of groups)$`\cdot\tau+2\tau\le4|X|`$, instead of through the number $`b`$. The cells are counted through their least leaves: the least leaf of a cell is the least leaf of one of its classes. In (a) the two cells are chosen by the same greedy choice as the cells in (d). The descent is a strong induction on the level $`i`$.
- (Version 4.) Proposition 7 is also proved for trees that are plane on the set only: the tree is restricted to the set and its children are swapped so that it becomes a plane tree.
- (Version 4.) In Theorem 3 the trees are already rooted (see *The definitions*), so the rooting step is not needed. For one leaf order the leaves are renamed by their positions in the first tree, and the Erdős–Szekeres step is applied to the other $`k-1`$ trees, as in the text. The integer $`n`$ with $`R\le\log n\le R+1`$ is $`\lceil2^R\rceil`$.
- (Version 4.) Theorem 2 is stated as inequalities with constants that exist, as Theorem 1. The lower bounds use `thm3_main` and the bounds $`a_{2p-1}(m)\le Am^p`$ and $`a_{2p}(m)\le Am^p\log m`$; the upper bounds use $`\mathrm{mast}_k(n)\le G_{k-1}(n)`$ and Theorem 1.
- (Version 6.) The text gives the last sentence of Theorem 2 as an equivalent form of the bounds for $`\mathrm{mast}_k(n)`$. The Lean proof does not go through these bounds. The upper bounds come from Theorem 3. Let $`B_k(m)`$ be the bracket of Theorem 3. For `upper_even` and `upper_odd`, the lemmas `B7_even` and `B7_odd` give $`B_{2p}(m)\le Dm^p`$ and $`B_{2p+1}(m)\le Dm^p\log m`$ with a constant $`D`$ that exists; they use $`a_{2p-1}(m)\le Am^p`$ and $`a_{2p}(m)\le Am^p\log m`$ (`ar_odd_le`, `ar_even_le`). For the explicit constants, $`a_{r+2}(m)+2\le4m(r+3)(a_r(m)+2)`$ for $`m\ge2`$ (`ar_step`) gives $`a_{2p-1}(m)+2\le(8pm)^p`$ and $`a_{2p}(m)+2\le3(8(p+1)m)^p\log m`$ (`ar_odd_bound`, `ar_even_bound`), and the rest of the bracket is at most $`(13+5k)m`$ (`b7_rest`); so $`B_{2p}(m)\le6(8pm)^p`$ and $`B_{2p+1}(m)\le18(8(p+1)m)^p\log m`$, and the factor $`2^{k-1}`$ and the summand $`1`$ of Theorem 3 give the constants. The lower bounds come directly from the tuple $`V_{k-1}(h)`$ with $`h=\lfloor m/(2k)\rfloor`$: then $`k(h+1)\lt m`$, so for $`n=|V_{k-1}(h)|`$ we have $`\mathrm{mast}_k(n)\le G_{k-1}(n)\le k(h+1)\lt m`$ by Proposition 3 (`G_upper`), hence $`M_k(m)\gt|V_{k-1}(h)|`$ (`lower_mk`), which is $`2^{h^p}`$ for $`k=2p`$ and $`h^{h^p}`$ for $`k=2p+1`$ (`nV_odd`, `nV_even`); and $`h\ge m/(4k)`$, and $`\log h\ge\frac12\log m`$ for $`m\ge(4k)^2`$.
- (Version 6.) The last sentence of Theorem 3 is derived from the displayed bound with $`a_r(m)+2\le(4m(r+2))^{r+1}`$ for $`m\ge2`$ (`ar_bound`, by induction on $`r`$), $`\lceil\log m\rceil\le m`$ and $`\log k\le k`$: the bracket of Theorem 3 is at most $`4(4m(k+1))^k`$, so $`\log\log M_k(m)\le k+2+k\log(4m(k+1))\le k+2+k(3+\log m+\log k)\le4k\log(km)`$.
- (Version 5.) The upper bound of Section 7 is proved through Proposition 3 for $`r=2`$ ($`\mathrm{mast}_3(n)\le G_2(n)`$ and $`G_2(n)\le3(h+1)`$ for $`n\le|V_2(h)|=h^h`$), not by the four cases of the text. It holds for $`h\ge1`$ and directly for every $`n\le h^h`$, so the monotonicity step is not needed. The description of $`A`$ and $`B`$ and the remark on two trees are proved by induction on the number of factors of the product.

*Not in Lean.* The following are not in the file:

- in Section 7, the four cases of the proof of the upper bound (the bound itself is in Lean, see above), and the paragraph on the lower bound as it is written: it is an explanation with approximate quantities, and its exact content is Propositions 6 and 7, Theorem 3 and Theorem 1 for $`r=2`$;
- the earlier bounds quoted in Section 1;
- the computations of Section 9;
- the results of AMR-2026-053 quoted in Section 8: $`M_k(m)\gt(m-3)^{2^{k-1}}`$ for $`m\ge5`$, and the order $`k\log(2+m/k)`$ of $`\log\log M_k(m)`$.

## References

1. B. Currie, É. Czabarka, M. Fischer, H. Simmons, L. Székely, K. Wicke, *On agreement subtrees in multiple phylogenetic trees*, arXiv:2607.12778v2 (2026).
2. A. Markin, *On the extremal maximum agreement subtree problem*, Discrete Appl. Math. 285 (2020), 612–620; arXiv:1812.06951.
3. V. Jandhyala, *Common quartets of several phylogenetic trees: h(3) = 14 and exponential bounds for h(k)*, doi:10.5281/zenodo.24406672 (2026).
4. H. Yorke and Valyu DeepResearch, *Three phylogenetic trees on fourteen leaves always share a quartet*, preprint (2026), github.com/valyuAI/research.
5. P. J. Humphries, *Combinatorial aspects of leaf-labelled trees*, PhD thesis, University of Canterbury (2008), doi:10.26021/1326.
6. D. M. Martin, B. D. Thatte, *The maximum agreement subtree problem*, Discrete Appl. Math. 161 (2013), 1805–1817; arXiv:1201.5168.
7. [*Common subtrees of caterpillars and one binary tree*](../common-subtrees-caterpillars-and-a-tree/paper.md), AMR-2026-062 (2026).

## Changes

- Version 6 (2026-12-26): Lean proofs of the last sentences of Theorems 2 and 3, with explicit constants, in four files added to the folder `lean/` (`MkBasic.lean`, `Thm2Order.lean`, `Thm3LogLog.lean`, `Thm2Const.lean`; `SeveralTrees.lean` is unchanged), and the notes on them in the status, after Theorems 2 and 3 and in Sections 10 and 12; the last sentences of Theorems 2 and 3 are removed from the list of what is not in Lean. The statements, the proofs in the text, the programs and the data are unchanged. Seven Lean statements were compared with the text in ANS-698 (Section 10), and two sentences of `lean/README.md` were corrected after it; `Thm2Const.lean` was added after it and compared with the text in ANS-706.
- Version 5 (2026-12-25): a Lean proof of most of Section 7 (the upper bound through Proposition 3, the description of $`A`$ and $`B`$, the remark on two trees and the statements for $`k=3`$), added to the Lean file of version 4 (`lean/`, Section 12), and the notes on it in the status, after Section 7 and in Sections 10 and 12. The statements, the proofs in the text, the programs and the data are unchanged. Not reviewed.
- Version 4 (2026-12-25; not published separately, its changes are part of version 5): a Lean proof of Propositions 6 and 7 and Theorems 2 and 3, except the last sentence of each theorem, added to the Lean file of version 3 (`lean/`, Section 12), and the notes on it in the status, after these results and in Section 10. The statements, the proofs in the text, the programs and the data are unchanged. The definitions and statements of the Lean file were compared with the text in ANS-670 (Section 10), and two sentences on what is in Lean were corrected after it; the other changes were not reviewed.
- Version 3 (2026-12-25): a Lean proof of Lemmas 1, 2 and 4, Propositions 3 and 5 and Theorem 1 (`lean/`, Section 12, reference [7]), and the notes on it in the status, after these results and in Section 10. The statements, the proofs in the text, the programs and the data are unchanged. Not reviewed.
- Version 2 (2026-12-24): Section 11 compares with Chapter 7 of [5]; the status and Section 10 are changed accordingly; Section 8 refers to AMR-2026-053 for the dependence on $`k`$. Not reviewed.
- Version 1 (2026-12-24): first public version.
