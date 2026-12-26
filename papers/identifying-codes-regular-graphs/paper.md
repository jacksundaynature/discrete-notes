# The minimum size of identifying codes and locating-dominating sets in regular graphs with a given number of vertices

2026-12-25 (version 2). Version 2 adds a Lean proof of the lower bounds of Theorem 1 and of Corollary 2 (`lean/`, Section 10). The statements, the proofs in the text, the programs and the data are those of version 1.

> **Status.** AMR-2026-064. Written by an AI system (Anthropic Claude). A part of the proof of Theorem 1 is a finite computation: 1146 cases, see Section 4.2. A second AI system (OpenAI Codex) reviewed a working note in Japanese with the same results ([ANS-620](../../reviews/ANS-620-codex-codes-id.md)). It found the theorem, the corollary and all lemmas proved, with this dependence on a computation, and repeated the computation with its own program. It asked for clarifications, which were made afterwards. A second review by the same system ([ANS-630](../../reviews/ANS-630-codex-064-confirm.md)) confirmed the changed passages in this English text, the statements about earlier work and the programs, and asked for no correction. After it only the statements about the reviews were changed. The lower bounds of Theorem 1 and of Corollary 2 (Section 2) are also proved in Lean 4 (folder `lean`, see Section 10); the Lean file was not reviewed. The constructions (Sections 3 to 5) and the computations are not proved in Lean. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed; several special cases are known, see Section 8.

## Abstract

An identifying code of a graph is a set S of vertices such that the sets N[v] ∩ S are nonempty and distinct for all vertices v. For a locating-dominating set this is required only for the vertices outside S. For every 3 ≤ d ≤ n − 1 with nd even we determine the minimum size of an identifying code and of a locating-dominating set over all d-regular graphs with n vertices. For d = n − 1 the graph is complete and has no identifying code. In all other cases the answer is the least s that passes a simple count of the sizes of distinct subsets of an s-element set. For locating-dominating sets there is one family of exceptions, which comes from parity. If n is larger than about d²/2, the values are ⌈2n/(d+2)⌉ and ⌈2n/(d+3)⌉.

## 1 Definitions and results

Graphs are finite and simple, and need not be connected. Let $`S`$ be a set of vertices, $`s=|S|`$, and let $`N(v)`$ and $`N[v]`$ be the open and the closed neighbourhood of $`v`$. The set $`S`$ is

- an *identifying code* (ID) if the sets $`N[v]\cap S`$ are nonempty and distinct for all vertices $`v`$;
- a *locating-dominating set* (LD) if the sets $`N(v)\cap S`$ are nonempty and distinct for all $`v\notin S`$.

We call the elements of $`S`$ *detectors*. Let $`\mathrm{ID}(d,n)`$ and $`\mathrm{LD}(d,n)`$ be the minimum size of such a set over all $`d`$-regular graphs with $`n`$ vertices. So the minimum is over the graphs and the sets; we do not claim that every regular graph has a code of this size.

Let $`w(s,m)`$ be the minimum of $`|A_1|+\dots+|A_m|`$ over all choices of $`m`$ distinct nonempty subsets of a set with $`s`$ elements. It is attained by taking small sets first. If $`m>2^s-1`$, let $`w(s,m)=\infty`$; also $`w(s,0)=0`$.

**Theorem 1** (computer-assisted). Let $`3\le d\le n-1`$ with $`nd`$ even, and let $`D=n-1-d`$.

| | $`2d\le n-1`$ (sparse case) | $`2d\ge n`$ (dense case) |
|---|---|---|
| $`\mathrm{ID}(d,n)`$ is the least $`s`$ with | $`w(s,n)\le(d+1)s`$ | $`w(s,n-1)\le Ds`$; no code exists if $`D=0`$ |
| $`\mathrm{LD}(d,n)`$ is the least $`s`$ with | $`w(s,n-s)\le ds`$ | $`n-s\le2^s-1`$ and $`w(s,n-s-1)\le Ds`$ |

For LD the following $`s`$ are not admitted: $`n=2^s+s-1`$ with $`s\ge3`$ odd, where $`d`$ is odd in the sparse case and $`D`$ is even in the dense case.

**Corollary 2.** If $`n>d(d+2)/2`$, then $`\mathrm{ID}(d,n)=\lceil2n/(d+2)\rceil`$. If $`n>(d-1)(d+3)/2`$, then $`\mathrm{LD}(d,n)=\lceil2n/(d+3)\rceil`$.

*Proof.* Since $`d\ge3`$, both assumptions imply $`n\ge2d+1`$. For ID let $`s=\lceil2n/(d+2)\rceil`$. Then $`s\ge d+1`$ and $`n\le s(d+2)/2\le s(s+1)/2=s+\binom s2`$. So $`w(s,n)\le2n-s\le(d+1)s`$. Conversely, $`w(s',n)\ge2n-s'`$ for all $`s'`$, so $`w(s',n)\le(d+1)s'`$ implies $`s'\ge2n/(d+2)`$. For LD let $`s=\lceil2n/(d+3)\rceil`$. Then $`s\ge d`$ and $`n\le s(s+3)/2`$, so $`n-s\le s+\binom s2`$. If $`n-s\ge s`$, then $`w(s,n-s)=2(n-s)-s\le ds`$; otherwise $`w(s,n-s)=n-s<s`$. Since $`s\ge3`$, we have $`s+\binom s2<2^s-1`$, so $`s`$ is not excluded. The converse is as before, with $`w(s',n-s')\ge2(n-s')-s'`$. ∎

The exclusion in Theorem 1 matters. For example $`\mathrm{LD}(5,10)=4`$, $`\mathrm{LD}(17,36)=\mathrm{LD}(19,36)=6`$ and $`\mathrm{LD}(65,134)=\mathrm{LD}(67,134)=\mathrm{LD}(69,134)=8`$, while the inequalities alone would give 3, 5 and 7.

For $`d=n-2`$ the values are $`\mathrm{ID}=n-1`$ and $`\mathrm{LD}=n/2`$. For $`d=n-3`$ they are $`\mathrm{ID}=\lceil2(n-1)/3\rceil`$ and $`\mathrm{LD}=\lceil2(n-1)/5\rceil`$, except that $`\mathrm{LD}(3,6)=3`$. The two formulas for LD are known, see Section 8.

## 2 The lower bounds

Let $`S`$ be a code of size $`s`$.

*Sparse case.* For ID, the $`n`$ sets $`N[v]\cap S`$ are nonempty and distinct, and their sizes add up to $`(d+1)s`$. For LD, the sizes of the $`n-s`$ sets $`N(v)\cap S`$ with $`v\notin S`$ add up to $`ds-2e`$, where $`e`$ is the number of edges inside $`S`$.

*Dense case.* The complement $`\Gamma`$ of the graph is $`D`$-regular, and $`N[v]\cap S=S\setminus N_\Gamma(v)`$. For $`v\notin S`$ this is also $`N(v)\cap S`$. So the condition is that the *traces* $`N_\Gamma(v)\cap S`$ are distinct and different from $`S`$; the empty trace is allowed. For ID there are $`n`$ traces, with total size $`Ds`$. For LD there are $`n-s`$ traces, with total size $`Ds-2e`$, where $`e`$ is the number of edges of $`\Gamma`$ inside $`S`$. The total size of $`q`$ distinct subsets, one of which may be empty, is at least $`w(s,q-1)`$. For LD there must be $`n-s`$ subsets other than $`S`$, so $`n-s\le2^s-1`$.

*The excluded values.* Let $`n-s=2^s-1`$. In the sparse case all nonempty subsets of $`S`$ occur, so $`ds-2e=s2^{s-1}`$. For $`s\ge2`$ the right side is even, so $`ds`$ is even. In the dense case all subsets other than $`S`$ occur, so $`Ds-2e=s2^{s-1}-s`$, and $`(D+1)s`$ is even. This excludes $`s`$ if $`s`$ is odd and $`d`$ is odd (sparse case) or $`D`$ is even (dense case). The value $`s=1`$ does not occur in the range of the theorem.

So the size of every code satisfies the conditions of Theorem 1, and the minimum is at least the value given there.

## 3 Preparations for the construction

Fix the least $`s`$ that satisfies the conditions. We construct a code of size $`s`$. From now on let $`D`$ be $`d`$ in the sparse case and $`n-1-d`$ in the dense case. We construct a $`D`$-regular graph $`\Gamma`$, which is the graph itself in the sparse case and its complement in the dense case. So $`n\ge2D+1`$ in the sparse case and $`n\ge2D+2`$ in the dense case. In Sections 3 and 4 let $`D\ge3`$; Section 5 treats $`D\le2`$.

We choose the detectors $`S=\lbrace1,\dots,s\rbrace`$ and the traces as follows.

- *Sparse, ID.* No edges inside $`S`$, so $`N[u]\cap S=\lbrace u\rbrace`$ for $`u\in S`$. The $`m=n-s`$ other vertices get distinct sets with at least 2 elements, such that every detector is in exactly $`K=D`$ of them.
- *Dense, ID.* If $`s`$ is even, a perfect matching of $`\Gamma`$ inside $`S`$; the traces of the detectors are then all sets with one element, and one vertex outside $`S`$ gets the trace $`\emptyset`$. If $`s`$ is odd, a matching that misses only the detector $`s`$, which has the trace $`\emptyset`$; one vertex outside $`S`$ gets the trace $`\lbrace s\rbrace`$. The remaining $`m=n-s-1`$ vertices get distinct sets with at least 2 and at most $`s-1`$ elements, such that every detector is in exactly $`K=D-1`$ of them.
- *Sparse, LD.* The $`m=n-s`$ vertices outside $`S`$ get distinct nonempty sets. Inside $`S`$ there is a graph $`H`$ with $`e`$ edges.
- *Dense, LD.* One vertex outside $`S`$ gets the trace $`\emptyset`$. The remaining $`m=n-s-1`$ vertices get distinct sets with at least 1 and at most $`s-1`$ elements. Inside $`S`$ there is a graph $`H`$ with $`e`$ edges.

The sizes of the $`m`$ sets have to add up to $`T=Ks`$ for ID and to $`T=Ds-2e`$ for LD. Let lo and hi be the least and the greatest total size of $`m`$ distinct sets of the permitted sizes. By Lemma 3, $`s\le n/2`$. So the conditions of Theorem 1 say that $`\mathrm{lo}\le Ks`$ for ID (subtract $`s`$ for the sets with one element on both sides) and $`\mathrm{lo}\le Ds`$ for LD.

**Lemma 3.** Let $`D\ge3`$ and $`t=\lfloor(n-1)/2\rfloor`$. Then $`s\le t`$, that is, $`m\ge s+1`$ in the sparse case and $`m\ge s`$ in the dense case, except in two cases:

- (α) sparse, ID, $`D=3`$, $`n=8`$, where $`s=m=4`$;
- (β) dense, ID, $`D=3`$, where $`s=n/2\ge4`$ and $`m=s-1`$.

*Proof.* It is enough to show that $`t`$ satisfies the conditions. We have $`n\ge7`$ in the sparse case and $`n\ge8`$ in the dense case, so $`t\ge3`$.

*Sparse, ID.* For $`s=t`$ we have $`m\le t+2`$. If $`t\ge4`$, then $`\binom t2\ge t+2`$, and $`m`$ sets with two elements have total size at most $`2(t+2)\le3t`$. If $`t=3`$, then $`n\in\lbrace7,8\rbrace`$ and $`D=3`$, so $`n=8`$, since $`nd`$ is even. This is (α): for $`s=3`$ there are only four sets with at least two elements, but five are needed, and for $`s=4`$ we have $`\mathrm{lo}=8\le12`$.

*Dense, ID.* If $`n`$ is odd, then $`m=t`$, and pairs have total size $`2t\le Kt`$. If $`n`$ is even and $`D\ge4`$, then $`n\ge10`$, $`t\ge4`$, $`m=t+1\le\binom t2`$, and $`2(t+1)\le3t\le Kt`$. If $`D=3`$, then $`n`$ is even, since $`nD`$ is even, and $`K=2`$. The total size is at least $`2(n-s-1)`$, so $`2(n-s-1)\le2s`$ and $`s\ge n/2`$; and $`s=n/2`$ satisfies the condition. This is (β).

*LD.* For $`s=t`$ we have $`m\le t+2`$. All sets with one element and at most two pairs have total size at most $`t+4\le3t`$. In the dense case also $`n-t\le t+2\le2^t-1`$, and these sets are different from $`S`$. The value $`t`$ is not excluded, since $`n\le2t+2<2^t+t-1`$. ∎

**Lemma 4.** Let the permitted sizes be $`j,\dots,k`$. The total size of $`m`$ distinct sets of permitted sizes can be every integer between lo and hi.

*Proof.* If the total size is not maximal, there is a size $`i<k`$ that is used, while not all sets of size $`i+1`$ are used. Replace a set of size $`i`$ by an unused set of size $`i+1`$. This increases the total size by 1. ∎

**Lemma 5.** (i) For ID, $`Ks\le\mathrm{hi}`$. (ii) For LD, there is an $`e\ge0`$ with $`\mathrm{lo}\le Ds-2e\le\mathrm{hi}`$ and $`2e\le s(s-1)`$.

*Proof.* Let $`f(m)`$ be the greatest total size of $`m`$ sets. It is a concave function of $`m`$, since it is attained by taking large sets first.

(i) *Sparse case.* Let $`M=2^s-1-s`$ be the number of sets with at least 2 elements. Then $`f(s+1)=s+s(s-1)=s^2`$ and $`f(M)=s2^{s-1}-s`$. Both are equal to $`s(m+s-1)/2`$ for the respective $`m`$. By concavity $`f(m)\ge s(m+s-1)/2=s(n-1)/2\ge Ds`$ for $`s+1\le m\le M`$. In case (α) we have $`f(4)=4+3\cdot3=13\ge12`$.

*Dense case.* Let $`M'=2^s-2-s`$. Then $`f(s)=s(s-1)\ge s(2s-3)/2`$ and $`f(M')=s2^{s-1}-2s\ge s(M'+s-3)/2`$. By concavity $`f(m)\ge s(m+s-3)/2=s(n-4)/2\ge s(D-1)`$ for $`s\le m\le M'`$. The condition $`m\le M'`$ means $`n\le2^s-1`$. We know that $`n-1\le2^s-1`$. If $`n=2^s`$, then $`w(s,n-1)=s2^{s-1}\le Ds`$ and $`D\ge n/2`$, a contradiction. In case (β) we have $`f(s-1)=(s-1)^2\ge2s`$, since $`s\ge4`$.

(ii) We have $`f(0)=0`$, and $`f(2^s-1)=s2^{s-1}\ge s(2^s-1)/2`$ in the sparse case and $`f(2^s-2)=s(2^s-2)/2`$ in the dense case. By concavity $`\mathrm{hi}=f(m)\ge sm/2`$. Let $`e\ge0`$ be the least number with $`Ds-2e\le\mathrm{hi}`$. If $`e=0`$, then $`\mathrm{lo}\le Ds`$ is the condition on $`s`$. Let $`e\ge1`$. Then $`Ds-2e\ge\mathrm{hi}-1`$, which is at least lo if $`\mathrm{lo}<\mathrm{hi}`$. Since $`n\ge7`$, we have $`s\ge3`$ (for $`s\le2`$ the conditions give $`n\le5`$), so at least two sizes are permitted. Therefore $`\mathrm{lo}=\mathrm{hi}`$ only if all permitted sets are used, that is, if $`n-s=2^s-1`$. Then $`Ds-\mathrm{hi}`$ is even, because the values of $`s`$ for which it is odd are excluded (Section 2), and $`Ds-2e=\mathrm{hi}`$. Finally $`m\ge2D+1-s`$ in both cases, so $`2e\le Ds-sm/2+1\le s(s-1)/2+1\le s(s-1)`$. ∎

**Lemma 6.** One can change the sets, without changing the number of sets of each size, such that the numbers of sets that contain the various detectors differ by at most 1.

*Proof.* Suppose that $`x`$ is in at least two more sets than $`y`$. Then more sets contain $`x`$ and not $`y`$ than contain $`y`$ and not $`x`$. So there is a set $`A`$ with $`x\in A`$ and $`y\notin A`$ such that $`(A\setminus\lbrace x\rbrace)\cup\lbrace y\rbrace`$ is not among the sets. Replace $`A`$ by it. The sum of the squares of the numbers decreases. ∎

For ID the total size is $`Ks`$, so now every detector is in exactly $`K`$ sets. For LD let $`H`$ be a graph in which the degree of a detector $`u`$ is $`D`$ minus the number of sets that contain $`u`$. These degrees add up to $`2e`$ and differ by at most 1. So they are nonnegative, and they are at most $`s-1`$, because $`2e\le s(s-1)`$. Such a graph exists: among all graphs with $`s`$ vertices and $`e`$ edges take one with the least sum of the squares of the degrees. If the degree of $`x`$ were at least two larger than that of $`y`$, there would be a neighbour $`z\ne y`$ of $`x`$ that is not adjacent to $`y`$, and we could replace the edge $`xz`$ by $`yz`$ and decrease the sum. So its degrees differ by at most 1, and they are then determined by $`s`$ and $`e`$.

It remains to find the edges between the vertices outside $`S`$: a graph in which the vertex with the trace $`A`$ has degree $`D-|A|`$. The sum of these numbers is even, because $`nD`$ is even.

**Lemma 7** (Zverovich and Zverovich [ZZ, Theorem 6]). Let $`a\ge b\ge1`$, and let $`r_1,\dots,r_N`$ be integers between $`b`$ and $`a`$ with an even sum. If $`N\ge(a+b+1)^2/(4b)`$, there is a graph with these degrees.

*Proof* (given by the reviewer). We use the theorem of Erdős and Gallai. Since $`(a+b+1)^2-4b(a+1)=(a+1-b)^2\ge0`$, we have $`N\ge a+1`$. The sum of the $`k`$ largest numbers is at most $`ka`$. If $`k\le b`$, then $`k(k-1)+\sum_{i>k}\min(r_i,k)=k(N-1)\ge ka`$. If $`k>b`$, this expression is at least $`k(k-1)+(N-k)b`$, and this is at least $`ka`$, because $`k(a+b+1-k)\le(a+b+1)^2/4\le Nb`$. ∎

## 4 The remaining edges

Let $`N=n-s`$. The traces have at most $`s`$ elements, and at most $`s-1`$ in the dense case.

### 4.1 The case 3s ≤ 2D − 1

All numbers $`D-|A|`$ are at least $`D-s\ge(D+1)/3`$. Moreover $`N\ge(4D+4)/3`$ in the sparse case and $`N\ge(4D+7)/3`$ in the dense case. For fixed $`a`$ the function $`h(b)=(a+b+1)^2/(4b)`$ is convex, so it suffices to look at the ends of the interval $`(D+1)/3\le b\le a`$.

- Sparse case, $`a=D-1`$. For $`b=(D+1)/3`$ we have $`h=(4D+1)^2/(12(D+1))\le(4D+4)/3`$. For $`b=a`$ we have $`h=D+1/(4(D-1))\le(4D+4)/3`$.
- Dense case, $`a=D`$. For $`b=(D+1)/3`$ we have $`h=4(D+1)/3\le(4D+7)/3`$. For $`b=D`$ we have $`h=D+1+1/(4D)\le(4D+7)/3`$.

So Lemma 7 gives the graph.

### 4.2 The case 3s ≥ 2D and s ≤ 11

Here $`D\le16`$. Also $`n`$ is bounded: since $`w(s,q)\ge2q-s`$, the conditions of Theorem 1 give

| sparse, ID | dense, ID | sparse, LD | dense, LD |
|---|---|---|---|
| $`2n\le(D+2)s`$ | $`2n\le(D+1)s+2`$ | $`2n\le(D+3)s`$ | $`2n\le(D+3)s+2`$ |

and therefore $`n\le105`$. The program `check.py` (mode `finite`) goes through all $`D`$ with $`3\le D\le16`$ and all $`n\le130`$. For 1146 combinations of the kind, the case, $`D`$ and $`n`$, the least $`s`$ satisfies $`s\le11`$ and $`3s\ge2D`$; the largest $`n`$ is 96. In each of them the program determines the numbers of sets of each size as in Lemma 4, starting with the smallest total size and always enlarging a set of the least possible size. Then it checks the condition of Erdős and Gallai for the numbers $`D-|A|`$. These depend only on the numbers of sets of each size, which Lemma 6 does not change, so the sets themselves need not be examined.

The condition holds in all cases but one: dense, ID, $`D=3`$, $`n=8`$, $`s=4`$, that is $`d=4`$. In this case $`\lbrace0,1,2,3\rbrace`$ is an identifying code of the 4-regular graph with the vertices $`0,\dots,7`$ and the edges

04 05 06 07 12 14 15 16 23 26 27 35 36 37 45 47.

### 4.3 The case 3s ≥ 2D and s ≥ 12

Let $`K`$ be as in Section 3 for ID, and $`K=D`$ for LD. We show that for LD the total size $`T=Ds`$ can be attained, so $`e=0`$. We have $`D\le\frac32s`$ and $`T=Ks\le\frac32s^2`$. Since $`s`$ is minimal, $`s-1`$ does not satisfy the conditions. With $`s-1`$ detectors, $`m+1`$ sets would be needed.

**Case I.** *For ID, $`m+1\le\binom{s-1}2`$; for LD, $`m+1\le(s-1)+\binom{s-1}2`$.* So with $`s-1`$ detectors, sets with 2 elements (for LD, with 1 or 2 elements) would be enough. Since $`s-1\ge11`$, these sets are permitted also in the dense case, and there are far fewer of them than $`2^{s-1}-2`$, so $`s-1`$ is not an excluded value. Hence $`s-1`$ fails only because the total size is too large.

- *ID.* We have $`2(m+1)>K(s-1)`$, so $`2m\le T\le2m+1+K`$. Take $`x=T-2m\le K+1`$ sets with 3 elements and $`m-x`$ pairs. This is possible, since $`m\ge(11K-1)/2\ge K+1`$ and $`x\le\frac32s+1<\binom s3`$.
- *LD.* By Lemma 3, $`m\ge s`$. So the least total size is $`2m-s`$, attained by $`s`$ sets with one element and $`m-s`$ pairs. We have $`2(m+1)-(s-1)>D(s-1)`$, so $`x=Ds-(2m-s)\le D+2`$. Replace $`x`$ pairs by sets with 3 elements. This is possible, since $`m-s\ge((D-1)s-D-2)/2\ge(11D-14)/2\ge D+2`$.

All sets have at most 3 elements. If $`D\ge4`$, the numbers $`D-|A|`$ are between $`D-3`$ and $`D`$, and $`(2D-2)^2/(4(D-3))=D+1+4/(D-3)\le D+5\le m`$. Here we use $`m\ge(11(D-1)-1)/2`$ for ID and $`m\ge(11D+10)/2`$ for LD, which follow from the first inequality in each item. Lemma 7 gives the graph. Now let $`D=3`$.

- *Sparse, ID.* The numbers are 1 for the pairs and 0 for the other sets. The number of pairs is even, and a perfect matching of the corresponding vertices is enough.
- *Dense, ID.* By (β), $`m=s-1`$ and $`T=2s`$, so there are 2 sets with 3 elements and $`s-3\ge9`$ pairs. One further vertex, with the trace $`\emptyset`$ or $`\lbrace s\rbrace`$, needs degree 3 or 2. Join it to 3 or 2 of the vertices that need degree 1, and take a perfect matching of the others.
- *LD.* There are $`s\ge12`$ sets with one element. After removing the zeros we have at least 12 numbers between 1 and 3, and $`(3+1+1)^2/4=6.25`$. Lemma 7 gives the graph.

**Case II.** *Otherwise* $`m\ge\binom{s-1}2`$ for ID and $`m\ge\binom s2`$ for LD. From $`\mathrm{lo}\le T`$ we get $`Ks\ge2m\ge(s-1)(s-2)`$ for ID and $`Ds\ge2m-s\ge s^2-2s`$ for LD. So $`K\ge s-2`$ and $`D\ge10`$. Moreover $`m\le(T+s)/2\le\frac34s^2+\frac12s`$. For $`s\ge12`$ this is at most $`\binom s2+\binom s3`$ and at most $`\binom s4`$. So the least total size is attained by sets with at most 3 elements, and there are at least $`m`$ sets with 4 elements, of total size $`4m\ge2(s-1)(s-2)\ge\frac32s^2\ge T`$. By Lemma 4, with sizes at most 4, the total size $`T`$ can be attained. The numbers $`D-|A|`$ are between $`D-4`$ and $`D`$, and

```math
\frac{(2D-3)^2}{4(D-4)}=D+1+\frac{25}{4(D-4)}\le D+3\le\frac32s+3\le\binom{s-1}2\le m.
```

Lemma 7 gives the graph. This proves Theorem 1 for $`D\ge3`$ in both cases.

## 5 Degrees n − 1, n − 2 and n − 3

It remains to treat the dense case with $`D\le2`$. We describe $`\Gamma`$.

*$`D=0`$.* The graph is complete. All sets $`N[v]\cap S`$ are equal, so there is no identifying code. For LD at most one vertex is outside $`S`$, so the minimum is $`n-1`$.

*$`D=1`$.* Here $`\Gamma`$ is a perfect matching. For ID, at most one vertex has its partner outside $`S`$, so $`s\ge n-1`$, and $`n-1`$ detectors suffice. For LD, two partners cannot both be outside $`S`$, since both traces would be empty. So $`s\ge n/2`$, and one vertex from each pair suffices.

*$`D=2`$.* By Section 2, $`s\ge2(n-1)/3`$ for ID and $`s\ge2(n-1)/5`$ for LD. For LD and $`n=6`$ the condition $`n-s\le2^s-1`$ gives $`s\ge3`$.

*Construction for ID.* Let $`\Gamma=C_n`$ if $`n`$ is odd and $`\Gamma=C_{n-3}\cup C_3`$ if $`n`$ is even. In an odd cycle $`C_L`$ the pairs of vertices at distance two (for $`L=3`$, all pairs) form again a cycle of length $`L`$. On this cycle write 1 for a detector and 0 for another vertex. Two vertices of $`C_L`$ have the same trace with one element only if there is a pattern 0, 1, 0, and every empty trace comes from two consecutive zeros. Traces with two elements are distinct, because no two vertices of $`\Gamma`$ have the same neighbourhood. So all traces are distinct if every run of ones has length at least 2 and the runs of zeros have length 1, except for at most one run of length 2 in all of $`\Gamma`$. This allows $`\lfloor(L+2)/3\rfloor`$ zeros in one cycle and one zero in the additional $`C_3`$, together $`\lfloor(n+2)/3\rfloor`$ zeros. So $`s=n-\lfloor(n+2)/3\rfloor=\lceil2(n-1)/3\rceil`$. The traces have at most two elements and $`s\ge4`$, so they are different from $`S`$.

*Construction for LD.* For $`n=6`$ take three consecutive vertices of $`C_6`$. Let $`n\ge7`$, $`n-1=5q+r`$ with $`0\le r\le4`$, and $`\Gamma=C_n`$. Write around the cycle the word axPxa $`q`$ times, then the word $`B_r`$, and then the letter o, where $`B_0,\dots,B_4`$ are the empty word, x, xa, xPx and axPx. The detectors are the vertices with the letter x. Their number is $`2q+\lceil2r/5\rceil=\lceil2(n-1)/5\rceil`$. The traces of the other vertices are distinct: each set with one or two elements and the empty set occur at most once. Since $`s\ge3`$, no trace is equal to $`S`$.

The program `small.py` checks these constructions for all $`n\le200`$. This completes the proof of Theorem 1. ∎

## 6 Computations

The checks are exact and use only the standard library of Python 3 and a C++17 compiler. Only the mode `finite` of `check.py` and the graph with $`d=4`$, $`n=8`$ are used in the proof; the other checks are tests.

- `check.py`, mode `finite`: the 1146 cases of Section 4.2. The reviewer obtained the same cases, and the same exception, with a separate program (ANS-620).
- `brute.cpp` finds the minima for 19 pairs $`(d,n)`$ with $`n\le10`$ from all $`d`$-regular graphs, without theory. All 38 values agree with Theorem 1 (for complete graphs, that no identifying code exists).
- `check.py`, mode `formula`: for all $`n\le90`$ and $`d\le n-2`$ (5590 cases) the least $`s`$ of Theorem 1 agrees with the least $`s`$ that satisfies the necessary conditions from below and from above (`pred.py`).
- `check.py`, mode `graphs`: carries out the construction of Sections 3 and 4 for $`7\le n\le44`$ and $`3\le d\le n-4`$ (1102 cases) and checks the codes from the definitions. Only the case named in Section 4.2 fails. As a control the last detector is removed; the result was never a code. This is not a test of minimality, which follows from Section 2.
- `small.py`: the constructions of Section 5 for $`n\le200`$ (586 cases), and the code with $`d=4`$ and $`n=8`$.
- `largecase.py`: the choice of the sets in Section 4.3 for $`12\le s\le22`$ (7099 cases).
- `cor.py`: Lemma 3 and Corollary 2 in 6266 and 2550 cases.
- `codes.py` checks the 1261 codes in `data/codes.txt` from the definitions. They have the size given by Theorem 1, one for every pair $`(d,n)`$ with $`n\le44`$ and each kind for which there is a code. They were found with simulated annealing (`find.cpp`, `sweep.py`), which does not use the construction of the proof.

## 7 What is not shown

- *Connected graphs.* We did not examine whether the minimum is always attained by a connected graph.
- *A proof without a computer.* Section 4.2 depends on a program.
- *A formal proof of the upper bounds.* The lower bounds of Theorem 1 and of Corollary 2 (Section 2) are proved in Lean 4, see Section 10. The upper bounds, that is, the constructions of Sections 3 to 5 with Lemmas 3 to 7, and the computation of Section 4.2 have not been checked in a proof assistant.

## 8 Earlier work and searches

The following is known.

- *Lower bounds.* The bound $`2n/(d+2)`$ for identifying codes is due to Karpovsky, Chakrabarty and Levitin [KCL]. The bound $`2n/(d+3)`$ for locating-dominating sets in $`d`$-regular graphs is due to Slater [Sl, Theorem 2]; we know it from [BDLP, Lemma 15]. Counting the small subsets first, as in Section 2, is Lemma 6.4 in the thesis of Stanton [St]. His Theorems 6.5 and 6.6 give graphs that attain such a bound for special families of $`(d,n)`$; in Theorem 6.6 one vertex may have degree $`d-1`$.
- *Identifying codes of size exactly $`2n/(d+2)`$.* Foucaud characterized the graphs that attain this bound [F1, Section 3.2], [F2, Theorem 4.3]: subdivide every edge of a $`d`$-regular graph once and add edges between the new vertices. By [F2, Corollary 4.2] infinitely many of them are regular. So the case of Corollary 2 for identifying codes in which $`2n/(d+2)`$ is an integer follows from this known construction. The characterization does not concern the cases in which one has to round up or in which $`n`$ is small compared with $`d^2`$.
- *Locating-dominating sets for $`d=n-2`$ and $`d=n-3`$.* Abdul Gafur and Saputro [GS] determined the least size for $`(n-2)`$-regular graphs and for complements of cycles with $`n\ge7`$ vertices. Their values are $`n/2`$ and $`\lceil(2n-2)/5\rceil`$. With the lower bound of Section 2 this gives $`\mathrm{LD}(n-2,n)`$, and $`\mathrm{LD}(n-3,n)`$ for $`n\ge7`$. So these values are not new.

We could not obtain the paper of Charon, Hudry and Lobstein on extremal cardinalities [CHL], and neither could the reviewer. We have not seen the originals of [KCL], [Sl], [ZZ] and [F1], and of [GS] we have seen only the abstract; the reviewer consulted [KCL], [ZZ], [F1] and a transcription of [GS], and what we say about [F1] and the theorems of [GS] relies on the review.

On 2026-12-24 we searched arXiv, Crossref, DataCite (which covers Zenodo), the web, issues, pull requests and code on GitHub, and the earlier reports of this series for "identifying code", "locating-dominating" and "location-domination" together with "regular graphs", "minimum" and similar words. The reviewer made a separate search. We found no paper that determines the minimum for all $`(d,n)`$. The searches were not exhaustive, and we do not claim that the results are new.

The reports AMR-2026-051, 054 and 058 of this series are about fault-tolerant variants of identifying codes. For these the corresponding formulas are different, and for given $`d`$ they are proved there only for large $`n`$ or for $`d\le5`$.

## 9 Provenance

- The choice of the problem, the proofs except that of Lemma 7, the programs, the codes and this text: Claude.
- The proof of Lemma 7 given here, the bound $`n\le105`$ in Section 4.2, the count of 1146 cases, the argument for the graph $`H`$ after Lemma 6, the estimate for the sets with at most 3 elements in Case II, and several explanations in Sections 4.3 and 5: Codex (ANS-620).
- The Lean proof of version 2 (Section 10): Claude.

## 10 The Lean proof (version 2)

The file `lean/IdCodes.lean` contains proofs in Lean 4 with Mathlib, without `sorry` and with the standard axioms only (`propext`, `Classical.choice`, `Quot.sound`), of

- the inequalities of Section 2 for every code. For an identifying code $`S`$ of size $`s`$ of a $`d`$-regular graph with $`n`$ vertices, $`w(s,n)\le(d+1)s`$ and $`w(s,n-1)\le Ds`$ (`ID_sparse`, `ID_dense`), and there is no identifying code if $`D=0`$ and $`n\ge2`$ (`ID_none`). For a locating-dominating set, $`w(s,n-s)\le ds`$, $`n-s\le2^s-1`$ and $`w(s,n-s-1)\le Ds`$ (`LD_sparse`, `LD_dense`);
- the parity statements behind the excluded values: if $`n-s=2^s-1`$ and $`s\ge2`$, then $`ds`$ and $`(D+1)s`$ are even (`LD_excl_sparse`, `LD_excl_dense`);
- the lower bounds of Theorem 1: $`\mathrm{ID}(d,n)`$ and $`\mathrm{LD}(d,n)`$ are at least the least $`s`$ that satisfies the conditions of the table, with the excluded values for LD (`IDmin_sparse`, `IDmin_dense`, `LDmin_sparse`, `LDmin_dense`), and no identifying code exists if $`D=0`$ (`IDsizes_D0`);
- the lower bounds of Corollary 2: $`\mathrm{ID}(d,n)\ge\lceil2n/(d+2)\rceil`$ and $`\mathrm{LD}(d,n)\ge\lceil2n/(d+3)\rceil`$ (`cor2_ID`, `cor2_LD`), from $`w(s,m)\ge2m-s`$ (`w_lower`).

*Not in Lean.* The upper bounds of Theorem 1 and of Corollary 2, that is, the constructions of Sections 3, 4 and 5 with Lemmas 3 to 7, the computation of Section 4.2 and the other computations of Section 6. The separate arguments for $`D=1`$ in Section 5 are not formalized either; the lower bounds above do not use them.

*The form of the statements.* Graphs are the finite simple graphs of Mathlib (`SimpleGraph`), not necessarily connected. Identifying codes, locating-dominating sets, $`N[v]`$, $`w`$ and the minima $`\mathrm{ID}(d,n)`$, $`\mathrm{LD}(d,n)`$ are defined as in Section 1 (`IsID`, `IsLD`, `cnbhd`, `w`, `IDmin`, `LDmin`); $`w`$ takes values in $`\mathbb N\cup\lbrace\infty\rbrace`$, with $`w(s,m)=\infty`$ if there are no $`m`$ distinct nonempty subsets. The minima are taken over the $`d`$-regular graphs on the vertices $`0,\dots,n-1`$, and the bounds on them assume that such a graph with a code of the kind exists. The Lean statements differ from the text in three points.

1. *All $`d`$.* The inequalities of the sparse case and those of the dense case are both proved for every $`d`$, without the distinction $`2d\le n-1`$ or $`2d\ge n`$ and without the assumptions $`3\le d\le n-1`$ and $`nd`$ even. Section 2 shows them in this generality; Theorem 1 uses each in its own case.
2. *Excluded values.* They are written as $`n-s=2^s-1`$ with $`s\ge3`$ odd, instead of $`n=2^s+s-1`$. For $`s\le n`$ the two conditions are the same. The parity statements hold for all $`s\ge2`$.
3. *Subtraction of natural numbers.* The only place where it is truncated is $`n-s-1`$ for $`s=n`$, when all vertices are detectors. There the expression $`w(s,n-s-1)`$ of the text is not defined, and the Lean statement reads $`w(s,0)\le Ds`$, which is true and says nothing. The other differences $`n-s`$, $`D=n-1-d`$ (for $`n\ge1`$) and $`2^s-1`$ are not truncated.

The proofs follow Section 2. The traces are carried to subsets of a fixed set with $`s`$ elements by a bijection, the total sizes are computed by double counting, and the number of incidences inside $`S`$ is even by the handshake lemma for the graph induced on $`S`$. For Corollary 2 at most $`s`$ of the sets have one element.

The Lean proof was written by Claude and compiled twice by Claude. It was not reviewed. The folder `lean` has its own README, with the correspondence of the definitions and the versions of Lean and Mathlib.

## References

- [BDLP] N. Bousquet, Q. Deschamps, T. Lehtilä, A. Parreau, Locating-dominating sets: from graphs to oriented graphs, arXiv:2112.01910.
- [CHL] I. Charon, O. Hudry, A. Lobstein, Extremal cardinalities for identifying and locating-dominating codes in graphs, *Discrete Mathematics* 307 (2007), 356–366, <https://doi.org/10.1016/j.disc.2005.09.027>. Not seen by us.
- [F1] F. Foucaud, Identifying codes in special graph classes, Master thesis, Université Bordeaux 1, 2009. Not seen by us.
- [F2] F. Foucaud, Combinatorial and algorithmic aspects of identifying codes in graphs, PhD thesis, Université Bordeaux 1, 2012, <https://theses.hal.science/tel-00766138>.
- [GS] A. K. Abdul Gafur, S. W. Saputro, On locating-dominating set of regular graphs, *Journal of Mathematics* 2021, 8147514, <https://doi.org/10.1155/2021/8147514>. Only the abstract seen by us.
- [KCL] M. G. Karpovsky, K. Chakrabarty, L. B. Levitin, On a new class of codes for identifying vertices in graphs, *IEEE Transactions on Information Theory* 44 (1998), 599–611, <https://doi.org/10.1109/18.661507>. Not seen by us; the bound is quoted in F. Foucaud, G. Perarnau, Bounds for identifying codes in terms of degree parameters, arXiv:1103.3756.
- [Sl] P. J. Slater, Fault-tolerant locating-dominating sets, *Discrete Mathematics* 249 (2002), 179–189, <https://doi.org/10.1016/S0012-365X(01)00244-8>. Not seen by us.
- [St] B. M. Stanton, On vertex identifying codes for infinite lattices, PhD thesis, Iowa State University, arXiv:1102.2643 (2011).
- [ZZ] I. E. Zverovich, V. E. Zverovich, Contributions to the theory of graphic sequences, *Discrete Mathematics* 105 (1992), 293–303, <https://doi.org/10.1016/0012-365X(92)90152-6>. Not seen by us.

## Changes

- 2026-12-26 (correction, no new version), after an audit by OpenAI Codex ([ANS-795](../../reviews/ANS-795-codex-audit-061.md)): the abstract and `README.md` state the condition $`3\le d\le n-1`$ and that a complete graph has no identifying code. Theorem 1 had both; no theorem or proof changed.
- 2026-12-25 (version 2): Lean proof of the lower bounds of Theorem 1 and of Corollary 2 (`lean/`, Section 10), and the notes on it in the status, Sections 7 and 9 and `README.md`. The statements, the proofs in the text, the programs and the data are unchanged.
- 2026-12-25 (version 1): first version.
