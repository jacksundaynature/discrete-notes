# The Möbius function of the weak order on alternating sign matrices is unbounded

2027-01-02 (version 1)

> **Status.** AMR-2027-009, version 1. This report was first published on 2027-01-02 as AMR-2026-437; only its number was changed. Written by AI systems: Anthropic Claude obtained the results and wrote the proofs, the programs and this text. One review was made by a separate Anthropic Claude session ([CLA-010](../../reviews/CLA-010-claude-review-AMR-2027-009.md), a summary; Section 11); it is a system of the same family as the author, so this is not an independent check in the usual sense. **Not peer reviewed. No human has checked any proof, computation or citation.**
>
> **What is known and what is new.** Höngesberg, Konvalinka and Rubey [HKR, Conjecture 1] conjectured in 2026 that the Möbius function of the weak order on chain quilts, which include the alternating sign matrices, takes only the values −1, 0, 1. We show that this fails, and decide for which types $`(P,C_k)`$ it holds. Defant [D] had already disproved a stronger conjecture of Hamaker and Reiner [HR] on the topology of the intervals; his interval has Möbius value 1, so it does not decide the question treated here. We found no earlier counterexample. The tools (0-Hecke action, fibre lemma) are standard. Section 10 says what was searched and what could not be read.
>
> **What rests on what.** Theorem 1 is a statement about one poset with 290 elements; it is checked by a short program, and Section 4 reduces it to a table. Theorem 2 follows from it by a proof without a computer, except that part (b) uses a second poset with 5101 elements. Theorem 3 (a) is a finite computation (9904 cases for the largest size), done by two programs; Theorem 3 (b) follows from Theorem 2 without a further computation. Theorem 4 uses a check of all ASMs of size at most 5. The operators (1) and their index range are taken from [HKR], which also says that they extend the weak order of [HR]; we did not compare this with the original text of [HR]. Nothing was formalized in a proof assistant.

## Abstract

Hamaker and Reiner defined a weak order on the alternating sign matrices of size $`n`$ that extends the weak order on permutations. Höngesberg, Konvalinka and Rubey extended it to chain quilts and conjectured that its Möbius function takes values in $`\{-1,0,1\}`$ only. We give an alternating sign matrix of size 6 for which the interval up to the identity matrix has Möbius value $`-2`$; its open interval is homotopy equivalent to a wedge of two 3-spheres. Block sums then give intervals of ASMs of size $`n`$ with $`|\mu|\ge2^{\lfloor n/6\rfloor}`$, and a matrix of size 8 gives $`|\mu|\ge3^{\lfloor n/8\rfloor}`$. So the Möbius function is unbounded and its maximum grows at least exponentially. For quilts of type $`(P,C_k)`$ the conjecture is true if $`\min\{\operatorname{rank}P,k\}\le5`$ and false for every $`P`$ and $`k`$ if $`\min\{\operatorname{rank}P,k\}\ge6`$. We also explain how the exceptional intervals arise, and show that the stronger conjecture of Hamaker and Reiner is true for matrices of size at most 5. The results for sizes at most 5 are computer-assisted.

## 1. Results

**The weak order.** Let $`P`$ be a finite bounded graded poset and $`C_k=\{0<1<\dots<k\}`$. A *quilt of type* $`(P,C_k)`$ [BK, HKR] is a map $`f:P\times C_k\to\mathbb N`$ with $`f(\hat0,i)=f(p,0)=0`$, with $`f(\hat1,k)=\min\{\operatorname{rank}P,k\}=:m`$, and such that $`f`$ grows by 0 or 1 along each cover relation of $`P\times C_k`$. Write $`f_i(p)=f(p,i)`$. For $`1\le i\le m-1`$ let $`f\cdot\pi_i`$ be the quilt obtained from $`f`$ by replacing $`f_i`$ with
```math
\min\{f_{i-1}+1,\;f_{i+1}\}.\qquad\text{(1)}
```
These maps satisfy the relations of the 0-Hecke monoid of the symmetric group $`S_m`$ [HKR, Proposition 18]. The *weak order* is $`f\le g`$ if $`g`$ arises from $`f`$ by a sequence of maps $`\pi_i`$. Since $`f\cdot\pi_i\ge f`$ pointwise, this is a partial order. For $`P=C_n`$, $`k=n`$ the quilts are the corner-sum matrices $`f(a,b)`$ of the alternating sign matrices (ASMs) of size $`n`$, and the order is the weak order of Hamaker and Reiner [HR] (up to reversal, which changes neither the intervals nor their Möbius values). It has the identity matrix $`I_n`$ as its largest element. We write $`\mu`$ for the Möbius function.

**Conjecture** [HKR, Conjecture 1]. "The Möbius function for the weak order on chain quilts has values in $`\{-1,0,+1\}`$."

Here the operators $`\pi_i`$ act on the *rows* $`i`$ of an ASM $`(a_{ij})`$ with $`f_i(j)=\sum_{a\le i,\,b\le j}a_{ab}`$. Let
```math
A=\begin{pmatrix}0&0&0&0&1&0\\0&0&1&0&-1&1\\0&0&0&0&1&0\\0&1&0&0&0&0\\1&-1&0&1&0&0\\0&1&0&0&0&0\end{pmatrix},\qquad
B=\begin{pmatrix}0&0&0&0&0&1&0&0\\0&0&0&1&0&-1&1&0\\0&0&1&-1&0&1&0&0\\0&1&-1&1&0&0&0&0\\1&-1&0&0&1&0&0&0\\0&0&1&0&0&-1&0&1\\0&1&-1&0&0&1&0&0\\0&0&1&0&0&0&0&0\end{pmatrix}.
```

**Theorem 1.** In the weak order on ASMs of size 6 the interval $`[A,I_6]`$ has 290 elements and $`\mu(A,I_6)=-2`$. The order complex of the open interval $`(A,I_6)`$ is homotopy equivalent to $`S^3\vee S^3`$.

Let $`M(n)`$ be the maximum of $`|\mu(x,y)|`$ over all intervals $`[x,y]`$ of ASMs of size $`n`$.

**Theorem 2.** (a) $`M(p+q)\ge M(p)M(q)`$ for all $`p,q\ge1`$.

(b) $`M(n)\ge2^{\lfloor n/6\rfloor}`$ and $`M(n)\ge3^{\lfloor n/8\rfloor}`$. So $`M`$ is unbounded, and $`\lim M(n)^{1/n}`$ exists in $`[3^{1/8},\infty]`$.

**Theorem 3.** Let $`m=\min\{\operatorname{rank}P,k\}`$.

(a) If $`m\le5`$, the Möbius function of the weak order on $`\mathrm{Quilts}(P,C_k)`$ takes values in $`\{-1,0,1\}`$.

(b) If $`m\ge6`$, it takes a value of absolute value at least $`\max\{2^{\lfloor m/6\rfloor},3^{\lfloor m/8\rfloor}\}\ge2`$.

So Conjecture 1 of [HKR] holds for $`\mathrm{Quilts}(P,C_k)`$ exactly if $`\min\{\operatorname{rank}P,k\}\le5`$.

**Theorem 4.** Let $`x<y`$ be ASMs of size $`n\le5`$. If $`y=x\cdot w_J`$ for a set $`J`$ of indices $`i`$ with $`x\cdot\pi_i\ne x`$ (see Section 2 for $`w_J`$), then the open interval $`(x,y)`$ is homotopy equivalent to the sphere $`S^{|J|-2}`$. Otherwise it is contractible.

Theorem 4 is the conjecture of Hamaker and Reiner [HR, Conjecture 8.2] in the form stated by Defant [D, Section 1.3], for $`n\le5`$. By Defant's example it is false for $`n=6`$. Theorem 1 gives another example, of a different kind: $`I_6=A\cdot w_J`$ with $`J=\{1,\dots,5\}`$ (Section 4), but the open interval is not a 3-sphere.

## 2. Words and families of sets

**Sorting.** Give each subset $`M\subseteq[m]=\{1,\dots,m\}`$ its word $`s_1\dots s_m\in\{0,1\}^m`$ with $`s_i=1`$ if and only if $`i\in M`$. Let $`M\cdot\pi_i`$ be the set whose word arises by replacing $`s_is_{i+1}=01`$ by $`10`$, and $`M\cdot\pi_i=M`$ if $`s_is_{i+1}\ne01`$. For a *family* $`x=(M_p)_{p\in E}`$ of subsets, $`x\cdot\pi_i=(M_p\cdot\pi_i)_{p\in E}`$: all words are sorted at the places $`i,i+1`$ at the same time.

**Lemma 5.** Let $`f`$ be a quilt of type $`(P,C_k)`$ and $`M_p=\{i\in[k]:f_i(p)>f_{i-1}(p)\}`$. Then $`f_i(p)=|M_p\cap[i]|`$, and $`f\cdot\pi_i`$ corresponds to the family $`(M_p\cdot\pi_i)_p`$.

*Proof.* The first statement is clear. Write $`c=f_{i-1}(p)`$. If $`s_is_{i+1}`$ is $`00,01,10,11`$, then $`f_{i+1}(p)=c,c+1,c+1,c+2`$, and (1) is $`c,c+1,c+1,c+1`$. So $`f_i(p)`$ changes only for $`01`$, and then the new word has $`10`$ at these places. ∎

Since only $`\pi_1,\dots,\pi_{m-1}`$ are used, the letters after the first $`m`$ never change. So every interval $`[x,y]`$ of the weak order on $`\mathrm{Quilts}(P,C_k)`$ is an interval $`[x,y]`$ in the set of all families $`(M_p)_{p\in P}`$ of subsets of $`[m]`$, ordered by the action. For ASMs the family is $`(M_1,\dots,M_{n-1})`$, where $`M_j`$ is the set of rows $`i`$ with $`a_{i1}+\dots+a_{ij}=1`$. (These are the rows of the monotone triangle of the transposed matrix.) We write such a family in the form $`M_1|M_2|\dots|M_{n-1}`$. Then
```math
A=5|46|246|2456|13456,\qquad B=5|47|368|2468|24568|134578|1234578,\qquad I_n=1|12|123|\dots|12\cdots(n-1).
```

**The elements $`x\cdot w_J`$.** The action of the 0-Hecke monoid gives $`x\cdot w`$ for $`w\in S_m`$: apply the $`\pi_i`$ along a reduced word, from left to right. For a family $`x=(M_p)`$ we also write $`f_i(p)=|M_p\cap[i]|`$; by the proof of Lemma 5, $`\pi_i`$ changes only the function $`f_i`$ and does not decrease it. For $`J\subseteq[m-1]`$ let $`w_J`$ be the longest element of the subgroup generated by the $`s_i`$, $`i\in J`$. Since $`w_J`$ has reduced words that end with any given $`i\in J`$, the element $`x\cdot w_J`$ is fixed by all $`\pi_i`$, $`i\in J`$. So it can be found by applying the $`\pi_i`$, $`i\in J`$, in any order until nothing changes. If $`J'\subseteq J`$, then $`x\cdot w_{J'}\le x\cdot w_J`$. Put
```math
D(x)=\{i:x\cdot\pi_i\ne x\}.
```

**Lemma 6.** For $`J\subseteq D(x)`$ the set of rows $`i`$ in which $`x`$ and $`x\cdot w_J`$ have different functions $`f_i`$ is $`J`$. So the elements $`x\cdot w_J`$, $`J\subseteq D(x)`$, are pairwise different.

*Proof.* The operators $`\pi_i`$ with $`i\in J`$ change only the rows in $`J`$. If $`i\in J`$, take a reduced word of $`w_J`$ that begins with $`i`$. The first step increases $`f_i`$ at some place, since $`i\in D(x)`$, and no later step decreases it. ∎

## 3. The complexes $`K_x(z)`$

For $`x\le z`$ let
```math
K_x(z)=\{J\subseteq D(x):x\cdot w_J\le z\},\qquad e_x(z)=\sum_{J\in K_x(z)}(-1)^{|J|}.
```
This is a simplicial complex (with the empty set as a face), and $`-e_x(z)`$ is its reduced Euler characteristic. For $`z>x`$ it has at least one vertex. We call it a *cone* if there is a vertex $`i`$ such that $`J\cup\{i\}\in K_x(z)`$ for all $`J\in K_x(z)`$; then it is contractible and $`e_x(z)=0`$. If $`z`$ is above $`x\cdot\pi_i`$ for all $`i\in J`$ but not above $`x\cdot w_J`$, the complex is not a simplex. This cannot happen in the weak order of permutations, but it happens here.

**Proposition 7.** Let $`x<y`$. Put $`a_x(y)=(-1)^{|J|}`$ if $`y=x\cdot w_J`$ with $`J\subseteq D(x)`$, and $`a_x(y)=0`$ if there is no such $`J`$. Then
```math
\mu(x,y)=a_x(y)-\sum_{x<{}z\le y}e_x(z)\,\mu(z,y).
```

*Proof.* By Lemma 6, $`e_x(z)=\sum_{x\le u\le z}a_x(u)`$ for all $`z\ge x`$, where $`a_x(x)=1`$. Möbius inversion in $`[x,y]`$ gives $`a_x(y)=\sum_{x\le z\le y}e_x(z)\mu(z,y)`$, and $`e_x(x)=1`$. ∎

**Proposition 8.** Let $`x<y`$ and suppose that $`K_x(z)`$ is contractible for all $`z`$ with $`x<z\le y`$. If $`y=x\cdot w_J`$ with $`J\subseteq D(x)`$, then $`(x,y)\simeq S^{|J|-2}`$. Otherwise $`(x,y)`$ is contractible.

*Proof.* Let $`Q=\{J\subseteq D(x):J\ne\emptyset,\ x\cdot w_J<y\}`$, ordered by inclusion, and $`\varphi:Q\to(x,y)`$, $`J\mapsto x\cdot w_J`$. By Lemma 6, $`x\cdot w_J\ne x`$ for $`J\neq\emptyset`$, so $`\varphi`$ is defined, and it preserves the order. For $`z\in(x,y)`$ the fibre $`\{J\in Q:\varphi(J)\le z\}`$ is the poset of nonempty faces of $`K_x(z)`$, which is contractible. By Quillen's fibre lemma [Q] $`\varphi`$ is a homotopy equivalence.

If $`y=x\cdot w_J`$, then every $`J'\in K_x(y)`$ is a subset of $`J`$: the functions $`f_i`$ do not decrease along the order, so the rows in which $`x\cdot w_{J'}`$ differs from $`x`$ are among those in which $`y`$ does, and Lemma 6 applies. So $`Q`$ consists of the nonempty proper subsets of $`J`$, and this is the face poset of the boundary of a simplex with $`|J|`$ vertices. Otherwise $`Q`$ is the poset of nonempty faces of $`K_x(y)`$, which is contractible. ∎

Here $`S^{-1}`$ is the empty space, which belongs to the case $`|J|=1`$. An interval whose Möbius value or homotopy type is not the predicted one therefore contains an element $`z>x`$ for which $`K_x(z)`$ is not contractible.

**Example.** For general families this happens already for $`m=4`$. Let $`x=2|124|34`$ and $`z=1|123|13`$. Then $`D(x)=\{1,2,3\}`$ and
```math
x\cdot w_{\{1,2\}}=1|124|14,\quad x\cdot w_{\{1,3\}}=1|123|34,\quad x\cdot w_{\{2,3\}}=2|123|23,\quad x\cdot w_{\{1,2,3\}}=1|123|12.
```
The first three are below $`z`$ (apply $`\pi_3`$ to the first, $`\pi_2,\pi_3,\pi_1`$ to the second, $`\pi_1`$ to the third), the last one is larger than $`z`$. So $`K_x(z)`$ is the boundary of a triangle, and $`e_x(z)=1`$. There are 14 elements above or equal to $`x`$, and $`\mu(x,z)=-1`$, although $`z`$ is not of the form $`x\cdot w_J`$.

## 4. Proof of Theorem 1

Let $`x=A=5|46|246|2456|13456`$. All five operators change $`A`$, so $`D(A)=\{1,2,3,4,5\}`$. The elements above $`A`$ are found by applying the operators repeatedly; there are 290. Let
```math
z_0=1|13|123|1235|12345 .
```
The elements above or equal to $`z_0`$ are $`z_0`$, $`1|12|123|1235|12345`$, $`1|13|123|1234|12345`$ and $`I_6`$, since only $`\pi_2`$ and $`\pi_4`$ change $`z_0`$ and they act on different sets. So $`\mu(z_0,I_6)=1`$.

**Claim 9** (computation). The complex $`K_A(z_0)`$ has the facets $`\{1,3,5\},\{2,3,4\},\{1,2,4,5\}`$. For all other $`z`$ with $`A<z\le I_6`$ the complex $`K_A(z)`$ is a cone.

*Verification.* The program `example.py` computes the 290 elements and all complexes from the corner-sum matrices. There are 45 different complexes for $`z\neq A,z_0`$. In 246 cases $`K_A(z)`$ is a full simplex, and in the other 42 cases its facets (written without brackets) are the following, with the number of $`z`$:

| facets | $`z`$ | | facets | $`z`$ | | facets | $`z`$ |
|---|---|---|---|---|---|---|---|
| 12, 13 | 6 | | 124, 134 | 3 | | 234, 1245 | 1 |
| 35, 45 | 6 | | 235, 245 | 3 | | 1235, 1245 | 1 |
| 125, 135 | 6 | | 135, 1245 | 3 | | 1245, 1345 | 1 |
| 135, 145 | 6 | | 124, 234 | 2 | | 1235, 1245, 2345 | 1 |
| | | | 234, 245 | 2 | | 1234, 1245, 1345 | 1 |

In each row the facets have a common vertex, so the complex is a cone.

*The Möbius value.* The pairwise intersections of the facets of $`K_A(z_0)`$ are $`\{3\},\{1,5\},\{2,4\}`$, and the three facets have no common vertex. Since $`\sum_{J\subseteq F}(-1)^{|J|}=0`$ for $`F\ne\emptyset`$ and $`=1`$ for $`F=\emptyset`$, inclusion and exclusion over the facets gives $`e_A(z_0)=0-0+1=1`$. Further $`I_6=A\cdot w_{D(A)}`$, because $`w_{[5]}`$ sorts every word completely. So $`a_A(I_6)=(-1)^5=-1`$, and Proposition 7 gives
```math
\mu(A,I_6)=-1-e_A(z_0)\,\mu(z_0,I_6)=-1-1=-2 .
```

*The homotopy type.* We use the map $`\varphi(J)=A\cdot w_J`$ as in Proposition 8. Since $`K_A(z_0)`$ is not a simplex, $`z_0`$ is not one of the elements $`A\cdot w_J`$: if $`z_0=A\cdot w_J`$, then $`K_A(z_0)`$ would consist of all subsets of $`J`$, as shown in the proof of Proposition 8. So $`\varphi`$ maps the set $`Q`$ of nonempty proper subsets of $`\{1,\dots,5\}`$ to $`R=(A,I_6)\setminus\{z_0\}`$, and its fibres $`K_A(z)`$, $`z\in R`$, are contractible. Hence $`R\simeq Q\simeq S^3`$. In the same way, $`\varphi`$ restricted to the poset of nonempty faces of $`K_A(z_0)`$ gives $`(A,z_0)\simeq K_A(z_0)`$. By the nerve of the three facets, in which each two but not all three meet, in simplices, this is homotopy equivalent to $`S^1`$. The open interval $`(z_0,I_6)`$ consists of two incomparable elements and is $`S^0`$. So the link of $`z_0`$ in the order complex of $`(A,I_6)`$ is the join $`(A,z_0)*(z_0,I_6)\simeq S^1*S^0=S^2`$. The order complex of $`(A,I_6)`$ is that of $`R`$ with a cone over this link attached. The inclusion of the link in $`R`$ is a map from $`S^2`$ to $`S^3`$ up to homotopy equivalence, so it is null-homotopic, and the result is homotopy equivalent to $`S^3\vee S^3`$. ∎

There are two other intervals with $`|\mu|\ge2`$ for $`n=6`$. They start at $`5|46|246|2356|13456`$ and $`5|36|246|2456|13456`$, have 318 elements each and end at $`I_6`$; their Möbius value is also $`-2`$ (Section 9).

## 5. Proof of Theorem 2

For ASMs $`x`$ and $`x'`$ of sizes $`p`$ and $`q`$ let $`x\oplus x'`$ be the block diagonal matrix, an ASM of size $`p+q`$.

**Lemma 10.** For intervals $`[x,y]`$ and $`[x',y']`$ of ASMs of sizes $`p`$ and $`q`$, the interval $`[x\oplus x',y\oplus y']`$ is isomorphic to $`[x,y]\times[x',y']`$.

*Proof.* Let $`x=(M_1,\dots,M_{p-1})`$ and $`x'=(M'_1,\dots,M'_{q-1})`$. The words of $`x\oplus x'`$ are the words of the $`M_j`$ followed by $`q`$ zeros, the word $`1^p0^q`$, and the words $`1^p`$ followed by the word of $`M'_j`$. In all of them the letters at the places $`p,p+1`$ are not $`01`$. So $`\pi_p`$ changes nothing. The operators $`\pi_i`$ with $`i<p`$ change only the words of the first kind, where they act on $`x`$, and those with $`i>p`$ act on $`x'`$. The result is again of the form $`u\oplus u'`$. So the elements above $`x\oplus x'`$ are the $`u\oplus u'`$ with $`u\ge x`$, $`u'\ge x'`$, and $`u\oplus u'\le v\oplus v'`$ if and only if $`u\le v`$ and $`u'\le v'`$. ∎

The Möbius function of a product is the product of the Möbius functions. This gives (a). By (a) and Theorem 1, $`M(6k)\ge2^k`$, more exactly $`\mu(A\oplus\dots\oplus A,I_{6k})=(-2)^k`$, and with $`M(r)\ge1`$ for all $`r\ge1`$ we get the first inequality of (b). For the second we use $`B`$:

**Claim 11** (computation). In the weak order on ASMs of size 8 the interval $`[B,I_8]`$ has 5101 elements, and $`\mu(B,I_8)=-3`$.

By (a), $`\log M(n)`$ is superadditive, and Fekete's lemma shows that $`\lim M(n)^{1/n}`$ exists and is equal to $`\sup_nM(n)^{1/n}\ge3^{1/8}`$; it may be infinite. ∎

## 6. Chain quilts: proof of Theorem 3

(a) By Lemma 5 each interval $`[x,y]`$ of $`\mathrm{Quilts}(P,C_k)`$ with $`m\le5`$ is an interval in the action on families of subsets of $`[m]`$. The poset of all elements above $`x`$ depends only on the set of different subsets that occur in $`x`$. The sets $`\emptyset`$ and $`[m]`$ never change. For $`m=1`$ there are no operators. So for each $`m\in\{2,3,4,5\}`$ we have to consider the families of distinct subsets other than $`\emptyset,[m]`$, which are finitely many.

**Claim 12** (computation). Call two families equivalent if there is a bijection between the elements above them that respects the starting point and all $`\pi_i`$. For $`m=2,3,4,5`$ there are 2, 9, 126, 9904 classes. For a representative $`x`$ of each class and all $`z\ge x`$ (3, 31, 1474 and 543848 pairs) we have $`\mu(x,z)\in\{-1,0,1\}`$.

*Verification.* The classes are found by adding the subsets one at a time; the class of a family with one more subset depends only on the class of the family and on the subset. Indeed, the class of $`x`$ is given by the partition of $`S_m`$ into the sets of $`w`$ with equal $`x\cdot w`$, and the partition of a union of two families is the common refinement of their partitions. The empty family is counted as one class. In `families.cpp` a class is stored by the transition table of the operators. In `partitions.cpp` it is stored as this partition of $`S_m`$. Both programs give the same numbers.

(b) Let $`m\ge6`$. By Theorem 2 there is an interval $`[x,y]`$ of ASMs of size $`m`$ with $`|\mu(x,y)|\ge\max\{2^{\lfloor m/6\rfloor},3^{\lfloor m/8\rfloor}\}`$. For an ASM $`g`$ of size $`m`$ with corner sums $`g_i(j)`$, $`0\le i,j\le m`$, define
```math
\hat g(p,i)=g_{\min(i,m)}(\min(\operatorname{rank}p,m)),\qquad p\in P,\ i\in C_k .
```
This is a quilt: it is 0 if $`p=\hat0`$ or $`i=0`$, it grows by 0 or 1 along cover relations because $`g`$ does, and $`\hat g(\hat1,k)=g_m(m)=m`$. The map $`g\mapsto\hat g`$ is injective, as $`P`$ has elements of all ranks $`0,\dots,m`$, and it commutes with the operators $`\pi_i`$, $`1\le i\le m-1`$, by (1). So the elements above $`\hat x`$ are the $`\hat g`$ with $`g\ge x`$, with the same order, and $`\mu(\hat x,\hat y)=\mu(x,y)`$. ∎

**Remark.** In [HKR] the operators are defined for $`i\le m-1`$ only, and we follow this. If $`\operatorname{rank}P<k`$ one could also use $`\pi_i`$ for $`m\le i\le k-1`$. We did not study this variant, except that (a) then still holds for $`k\le5`$, by the same argument with $`k`$ in place of $`m`$.

**Proposition 13.** Every family $`(M_1,\dots,M_r)`$ of subsets of $`[m]`$ occurs in chain quilts: there are a bounded graded poset $`P`$ of rank $`m`$ and an $`f\in\mathrm{Quilts}(P,C_m)`$ such that the elements above $`f`$ form a poset isomorphic to the elements above the family.

*Proof.* For $`M\subseteq[m]`$ with elements $`a_1<\dots<a_s`$ and complement $`c_1<\dots<c_{m-s}`$ consider the chain of sets
```math
\emptyset\subset\{a_1\}\subset\dots\subset\{a_1,\dots,a_s\}=M\subset M\cup\{c_1\}\subset\dots\subset M\cup\{c_1,\dots,c_{m-s}\}=[m].\qquad\text{(2)}
```
We show that the chain of $`M\cdot\pi_i`$ arises by applying $`\pi_i`$ to all sets of the chain of $`M`$. So all sets in the chain are determined by $`M`$ in a way that is compatible with the action.

*Case 1: $`i\notin M`$, $`i+1\in M`$.* Let $`i+1=a_u`$ and $`i=c_v`$. Then $`M\cdot\pi_i`$ has the same elements as $`M`$ except that $`a_u`$ is now $`i`$, and $`c_v`$ is now $`i+1`$; the order of the elements and their numbers do not change. Now $`\{a_1,\dots,a_t\}`$ contains $`i+1`$ and not $`i`$ if $`t\ge u`$, and is changed by $`\pi_i`$ to the new set with the same $`t`$; if $`t<u`$ it contains neither and does not change. The set $`M\cup\{c_1,\dots,c_t\}`$ contains $`i+1`$; for $`t<v`$ it does not contain $`i`$, and $`\pi_i`$ changes it to the new one; for $`t\ge v`$ it contains both, and the new set is the same.

*Case 2: otherwise.* Then $`M\cdot\pi_i=M`$, and we have to show that no set of the chain contains $`i+1`$ but not $`i`$. If $`i\in M`$, each $`\{a_1,\dots,a_t\}`$ that contains $`i+1`$ contains the smaller element $`i`$, and the sets that contain $`M`$ contain $`i`$. If $`i,i+1\notin M`$, the subsets of $`M`$ do not contain $`i+1`$, and a set $`M\cup\{c_1,\dots,c_t\}`$ that contains $`i+1`$ contains $`i`$.

Now let $`P`$ consist of $`\hat0`$, $`\hat1`$ and $`r`$ disjoint chains with $`m-1`$ elements between them, and let $`f(p,i)=|N_p\cap[i]|`$, where $`N_p`$ runs through the chain (2) of $`M_j`$ along the $`j`$-th chain of $`P`$. Consecutive sets in (2) differ by one element, so $`f`$ is a quilt. By Lemma 5 the operators act on it by sorting the sets $`N_p`$, and by what was shown all $`N_p`$ are determined by the sets in the family. Conversely, each $`M_j`$ is the member with $`|M_j|`$ elements of its chain (2), and $`|M_j|`$ does not change under the operators (sets $`\emptyset`$ and $`[m]`$ never change). So the map from the elements above $`f`$ to the elements above the family is a bijection that commutes with all $`\pi_i`$. ∎

**Claim 14** (computation). For the families
```math
\begin{aligned}x&=5|2457|134567|146|37,&z&=1|1234|123457|123|13&&(m=7),\\ x&=1567|12457|7|1268|2345|1345678,&z&=1234|12345|2|1234|1234|1234568&&(m=8)\end{aligned}
```
we have $`\mu(x,z)=-3`$ and $`\mu(x,z)=6`$.

The product construction of Section 5 works for families too. For families $`(M_j)`$ of subsets of $`[p]`$ and $`(M'_j)`$ of subsets of $`[q]`$ take the sets $`M_j`$ and $`[p]\cup(p+M'_j)`$ in $`[p+q]`$. The letters of their words at the places $`p,p+1`$ are never $`01`$, and the proof of Lemma 10 applies. If $`m`$ is not a multiple of 8, take the empty family for the remaining places. Hence for each $`m`$ there is a poset $`P`$ of rank $`m`$ such that the Möbius function of $`\mathrm{Quilts}(P,C_m)`$ has a value of absolute value at least $`6^{\lfloor m/8\rfloor}`$.

By the example in Section 3 and Proposition 13, the analogue of the statement in Theorem 4 for chain quilts fails already for a poset $`P`$ of rank 4 and $`k=4`$. For $`m\le3`$ it is true by Proposition 8, since all complexes $`K_x(z)`$, $`z>x`$, are cones in the 2 and 9 classes of Claim 12; `families.cpp` and `partitions.cpp` check this too.

## 7. Proof of Theorem 4

**Claim 15** (computation). For $`n\le4`$ and all ASMs $`x<z`$ of size $`n`$ the complex $`K_x(z)`$ is a cone. For $`n=5`$ the same is true with 8 exceptions. In these the facets are edges that form a path with the vertices $`1,2,3,4`$: $`\{12,23,34\}`$ (5 times), $`\{12,13,24\}`$, $`\{13,23,24\}`$ and $`\{13,24,34\}`$ (once each).

So all these complexes are contractible, and Theorem 4 follows from Proposition 8. ∎

For $`n=6`$ there are 197 pairs $`x<z`$ with $`e_x(z)\neq0`$, and 448 of the 670924 intervals $`[x,y]`$, $`x\le y`$, do not have the Möbius value that the statement of Theorem 4 would give. In 175 of them the value is $`1`$ instead of $`0`$, as in the example of Defant.

## 8. How large is $`M(n)`$?

The values for the intervals $`[x,I_n]`$ are:

| $`n`$ | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|
| number of ASMs | 7 | 42 | 429 | 7436 | 218348 | 10850216 |
| smallest $`\mu(x,I_n)`$ | −1 | −1 | −1 | −2 | −2 | −3 |
| largest $`\mu(x,I_n)`$, $`x=I_n`$ included | 1 | 1 | 1 | 1 | 2 | 2 |

For $`n\le6`$ all intervals were computed, and $`M(3)=M(4)=M(5)=1`$, $`M(6)=2`$. For $`n=7,8`$ other intervals $`[x,y]`$ with $`y\ne I_n`$ were not computed, so the table gives only lower bounds for $`M(7)`$ and $`M(8)`$. The reviewer confirmed the whole table with a program of its own. The value $`-3`$ occurs 228 times for $`n=8`$.

We do not know a good upper bound. In particular the following is open: is $`\lim M(n)^{1/n}`$ finite? Proposition 7 gives $`|\mu(x,y)|\le1+\sum_{x<z\le y}|e_x(z)|\,|\mu(z,y)|`$. So large values need many elements $`z`$ with $`e_x(z)\ne0`$, or some for which $`e_x(z)`$ or $`\mu(z,y)`$ is already large.

## 9. Computations

All computations are exact and finite. `bash run_checks.sh` needs Python 3 and a C++17 compiler, runs for about 10 seconds and compares the results with `output/`.

* `example.py` checks Theorem 1, except the homotopy type, and Claim 9. It starts from the matrix $`A`$ and uses only the definition (1). It also computes $`\mu`$ for $`A\oplus I_1`$, $`A\oplus S`$ and $`S\oplus A`$ with the permutation matrix $`S`$ of size 2; the values are $`-2,2,2`$, in agreement with Lemma 10.
* `families.cpp` and `partitions.cpp` check Claim 12.
* `bounds.cpp` computes the intervals of Claims 11 and 14, the example of Section 3, and again $`[A,I_6]`$.
* `asm_small.py` computes all intervals of ASMs for $`3\le n\le6`$ and checks Claim 15.
* `asm_top.cpp` computes $`\mu(x,I_n)`$ for all $`x`$. `run_checks.sh` runs it for $`n\le7`$. The output for $`n=8`$ is in `output/asm_top_8.txt`; it took 9 minutes.

The values of $`\mu`$ for $`n=6`$ had been found before in our own search for problems by two other programs of earlier Claude sessions, which agree with these numbers; and a third one computed $`\mu(A\oplus A,I_{12})=4`$ in the poset with $`290^2=84100`$ elements.

## 10. Prior work and searches

* [HKR] is an extended abstract (FPSAC 2026, 12 pages). We read its Section 5, with the definition of the operators and Conjecture 1, in the original, and the definition of quilts through an automatic reading. It announces a full paper "in preparation", which we did not find; it may contain more on this question.
* [HR] defines the weak order on monotone triangles and states Conjecture 8.2. We read it only through automatic summaries.
* [D] contains a counterexample to that conjecture: an interval of ASMs of size 6 whose open interval is not contractible, with Möbius value 1. We read this passage in an automatic reading of a stored copy; the current version 2 is of 6 September 2026. We found no statement on values of absolute value 2 or on boundedness in it.
* [EKW1] and [EKW2] study the weak order on ASMs; we read them only through automatic summaries. [EKW1] remarks after its Proposition 3.20, with thanks to Reiner, that the intervals from a certain ASM and from its transpose to the identity have different Möbius functions; no value outside $`\{-1,0,1\}`$ was found in either paper.
* A paper of Li and Wang on Möbius matrices of posets of regions (arXiv:2612.43465) came up in the search. We read only its abstract. It concerns hyperplane arrangements and does not mention ASMs.

On 2027-01-02 three sessions searched the web in several wordings for a counterexample or a proof, and the author session also looked at the arXiv search page for papers in mathematics that mention "weak order" and "alternating sign"; it lists four papers, [HR], [D], [EKW1] and [EKW2]. Nothing was found. The counterexample is easy to find by computer once one looks at size 6, so others may have it already, above all the authors of [HKR].

## 11. Review

One separate Anthropic Claude session reviewed the first draft on 2027-01-02. It was told that the draft might be wrong, had no access to our programs by instruction, and worked without the web. So the statements about the literature were not checked by it, including the exact form of the definitions and of the conjectures.

It read every proof and found no error in a theorem, lemma, proof or number. With programs of its own, written from the definitions in this text, it verified Theorem 1 with Claim 9 and its table, Claims 11, 12, 14 and 15, the numbers in Section 7, the values for $`A\oplus I_1`$, $`A\oplus S`$ and $`S\oplus A`$, and the complete table of Section 8 including $`n=8`$. It also computed the homology of the open interval $`(A,I_6)`$ modulo the prime 32003: the reduced Betti numbers in the dimensions 0 to 3 are 0, 0, 0, 2, in agreement with $`S^3\vee S^3`$.

It reported one false side remark in Section 8 (on what large values need), a missing reference in Section 6, a missing direction in the proof of Proposition 13, missing reasons in the product construction for families and in Claim 12, and points of wording. These were corrected. The corrected text was not reviewed again. No human has checked anything.

## References

* [BK] S. Billey, M. Konvalinka, *Generalized rank functions and quilts of alternating sign matrices*, arXiv:2412.03236.
* [D] C. Defant, *Weak order on the MacNeille completion of Bruhat order*, arXiv:2605.08033.
* [EKW1] L. Escobar, P. Klein, A. Weigandt, *Algebra and geometry of ASM weak order*, arXiv:2502.19266.
* [EKW2] L. Escobar, P. Klein, A. Weigandt, *Weak order: Alternating sign matrices, monotone triangles, and bumpless pipe dreams*, arXiv:2606.13518.
* [HKR] H. Höngesberg, M. Konvalinka, M. Rubey, *Properties of the quilt lattice*, extended abstract, FPSAC 2026, Séminaire Lotharingien de Combinatoire, Article #84, 12 pp.
* [HR] Z. Hamaker, V. Reiner, *Weak order and descents for monotone triangles*, arXiv:1809.10571.
* [Q] D. Quillen, *Homotopy properties of the poset of nontrivial p-subgroups of a group*, Adv. Math. 28 (1978), 101–128.
