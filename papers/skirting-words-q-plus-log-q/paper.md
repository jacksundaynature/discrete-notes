# Skirting all words of length q over q letters needs q + (1+o(1)) log₂ q words

2027-01-02 (version 1)

> **Status.** AMR-2027-012, version 1. This report was first published on 2027-01-02 as AMR-2026-440; only its number was changed. Written by AI systems: Anthropic Claude obtained the results and wrote the proofs, the programs and this text. One review was made by a separate Anthropic Claude session ([CLA-013](../../reviews/CLA-013-claude-review-AMR-2027-012.md), a summary; Section 9); it is a system of the same family as the author, so this is not an independent check in the usual sense. **Not peer reviewed. No human has checked any proof, computation or citation.**
>
> **What is known and what is new.** The number $`f(q,q)`$ was studied by Adriaensen, Ihringer, Martin and Villagrán [AIMV], who state $`f(q,q)\le 2q-1`$. The better upper bound used here, $`q+\log_2q+O(\log\log q)`$, follows at once from another proposition of the same paper and a classical theorem, although it is not stated there; we do not claim it as new. New, as far as we know, are the lower bound with the same leading terms (Theorem 1), its version for the domination number (Theorem 2), and the exact values for $`5\le q\le15`$ (Theorem 3; for $`q=5`$ only the upper bound is new). Section 8 says what was searched and what could not be read.
>
> **What rests on what.** Theorems 1 and 2 are proved by hand. The lower bounds in Theorem 3 for $`q\ge6`$ are finite computations; for $`q\le5`$ there is a short proof. Nothing here was formalized in a proof assistant.

## Abstract

A word $`x`$ skirts a word $`y`$ of the same length if they differ in every position. Let $`f(q,q)`$ be the smallest size of a set $`S`$ of words of length $`q`$ over $`q`$ letters such that every word of this kind is skirted by an element of $`S`$. Equivalently, $`f(q,q)`$ is the total domination number of the direct product of $`q`$ copies of the complete graph $`K_q`$, and the smallest number of half-open cubes of side $`1-1/q`$ that cover the torus $`(\mathbb R/\mathbb Z)^q`$. We show
```math
f(q,q)=q+\log_2q+E(q),\qquad -O\big(\sqrt{\log q\,\log\log q}\big)\le E(q)\le\tfrac12\log_2\log_2q+O(1).
```
The upper bound comes from known results on covering arrays. The lower bound is proved by a greedy choice followed by a sunflower argument, and it also holds for the ordinary domination number. We also determine the exact values $`f(5,5)=8`$, $`f(q,q)=q+4`$ for $`6\le q\le10`$ and $`f(q,q)=q+5`$ for $`11\le q\le15`$, the last two with computer assistance.

## 1. Results

Let $`q\ge2`$ and $`[q]=\{1,\dots,q\}`$. For $`x,y\in[q]^n`$ we say that $`x`$ *skirts* $`y`$ if $`x_i\ne y_i`$ for all $`i`$. A set $`S\subseteq[q]^n`$ is *skirting* if every $`y\in[q]^n`$ is skirted by some $`x\in S`$, and $`f(n,q)`$ is the smallest size of a skirting set. These are the definitions of [AIMV], who show $`f(n,q)=n+1`$ for $`n<q`$. So $`n=q`$ is the first case that is not trivial.

Let $`\mathrm{CAN}(2,q,2)`$ be the smallest $`g`$ for which there are $`q`$ subsets $`A_1,\dots,A_q`$ of a $`g`$-element set such that for all $`i\ne j`$ the four sets $`A_i\cap A_j`$, $`A_i\setminus A_j`$, $`A_j\setminus A_i`$ and the complement of $`A_i\cup A_j`$ are nonempty. By Kleitman and Spencer [KS] and Katona [K] it is the smallest $`g`$ with
```math
\binom{g-1}{\lfloor g/2\rfloor-1}\ge q,
```
and hence equal to $`\log_2q+\frac12\log_2\log_2q+O(1)`$.

For $`r\ge1`$ let
```math
B(r)=\min_{t\ge1}\left(\frac{r-1}t+2^{\lfloor(r-1)(1+1/t)\rfloor}\sum_{d=0}^{t}d!\,(3r-1)^{d+1}\right),
```
where $`t`$ runs through the positive integers.

**Theorem 1.** Let $`q\ge3`$ and $`r=f(q,q)-q`$. Then $`r\le\mathrm{CAN}(2,q,2)-2`$ and $`q\le B(r)`$. Consequently
```math
\log_2q-O\big(\sqrt{\log q\,\log\log q}\big)\ \le\ f(q,q)-q\ \le\ \log_2q+\tfrac12\log_2\log_2q+O(1).
```

The bound $`r\le\mathrm{CAN}(2,q,2)-2`$ is Proposition 8 of [AIMV] with $`v=2`$; see Section 3.

Let $`G_q=K_q\times\dots\times K_q`$ be the direct product of $`q`$ copies of $`K_q`$: its vertices are the words in $`[q]^q`$, and two words are adjacent if they differ in every position. Then $`f(q,q)`$ is the total domination number $`\gamma_t(G_q)`$. The domination number $`\gamma(G_q)\le\gamma_t(G_q)`$ is the smallest size of a set $`D`$ such that every word *outside* $`D`$ is skirted by an element of $`D`$.

**Theorem 2.** Let $`r\ge1`$. If $`q\ge8r+8`$ and $`q>B(r)`$, then $`\gamma(G_q)>q+r`$. Consequently $`\gamma(G_q)=q+(1+o(1))\log_2q`$, with the same error terms as in Theorem 1.

**Theorem 3.** $`f(3,3)=5`$, $`f(4,4)=7`$, $`f(5,5)=8`$,
```math
f(q,q)=q+4\quad(6\le q\le10),\qquad f(q,q)=q+5\quad(11\le q\le15).
```

The values for $`q=3,4`$ were computed in [AIMV]. The bound $`f(5,5)\ge8`$ is contained in known results on the domination number (Section 8).

**Corollary 4.** (a) $`f(q,q)-f(q-1,q)=(1+o(1))\log_2q`$, while $`f(n,q)-f(n-1,q)=1`$ for $`2\le n<q`$.

(b) The smallest number of half-open cubes of side $`1-1/q`$ that cover the torus $`(\mathbb R/\mathbb Z)^q`$ is $`f(q,q)=q+(1+o(1))\log_2q`$.

Part (a) is related to Problem 3 in [AIMV], which asks for better lower bounds on $`f(n,q)-f(n-1,q)`$.

## 2. Partitions and partial transversals

Let $`S=(x^1,\dots,x^N)`$ be a list of words in $`[q]^q`$; repetitions are allowed, and $`|S|=N`$. We call the indices $`1,\dots,N`$ *rows*. Position $`j`$ gives a partition $`P_j`$ of the rows into at most $`q`$ nonempty *classes*: two rows are in the same class if their words have the same letter in position $`j`$.

The *excess* of a partition of $`N`$ rows into $`m`$ classes is $`N-m=\sum_C(|C|-1)`$. For a list $`P_1,\dots,P_M`$ of partitions of the same set (repetitions are allowed), a *partial transversal* is a choice of a nonempty set $`J\subseteq\{1,\dots,M\}`$ and one class $`C_j\in P_j`$ for every $`j\in J`$. Its excess is
```math
e=\Big|\bigcup_{j\in J}C_j\Big|-|J|.
```

**Lemma 5.** (a) Let $`|S|=q+r`$. Then $`S`$ is skirting if and only if every partial transversal of $`P_1,\dots,P_q`$ has excess at most $`r-1`$.

(b) If a list of partitions has a partial transversal with excess at least $`r\ge1`$, it has one with $`|J|\le r`$.

(c) If every partial transversal of a list has excess at most $`r-1`$, this remains true when partitions are replaced by refinements.

*Proof.* (a) If a word $`y`$ is not skirted, every row agrees with $`y`$ in some position. Let $`J`$ be the set of positions $`j`$ where the letter $`y_j`$ occurs in some row, and let $`C_j`$ be the class of this letter. The union of these classes contains all $`q+r`$ rows, so the excess is at least $`r`$. Conversely, let a partial transversal have excess at least $`r`$. At most $`q+r-(|J|+r)=q-|J|`$ rows are not in the union. Assign to them different positions outside $`J`$. Let $`y_j`$ be the letter of $`C_j`$ for $`j\in J`$, and let $`y_i`$ be the $`i`$-th letter of the assigned row in the other positions (any letter if no row is assigned). Every row agrees with $`y`$ somewhere, so $`y`$ is not skirted.

(b) Take one with the smallest $`|J|`$. If some $`C_i`$ had at most one element outside the union of the others, we could remove $`i`$ without decreasing the excess (for $`|J|\ge2`$; if $`|J|=1`$ there is nothing to show). So every $`C_i`$ has at least two elements that are in no other chosen class. If $`|J|>r`$, any $`r`$ of the classes have a union of at least $`2r`$ elements, and so an excess of at least $`r`$, a contradiction.

(c) A class of a refinement is contained in a class of the partition. ∎

We also need the lemma of Erdős and Rado [ER]: a family of more than $`d!\,(m-1)^d`$ different $`d`$-element sets contains a *sunflower* with $`m`$ petals, that is, $`m`$ sets $`D_1,\dots,D_m`$ and a set $`K`$ (the kernel) with $`D_i\cap D_j=K`$ for all $`i\ne j`$. The sets $`D_i\setminus K`$ are the petals; they are pairwise disjoint.

**Proposition 6.** Let $`r\ge1`$, and let $`P_1,\dots,P_M`$ be partitions of a finite set with excess at least $`r`$. If $`M>B(r)`$, there is a partial transversal with excess at least $`r`$.

*Proof.* Suppose that all partial transversals have excess at most $`r-1`$. By Lemma 5 (c) we may replace each partition by a refinement with excess exactly $`r`$ (splitting one element off a class with at least two elements decreases the excess by 1). Let $`t\ge1`$ be an integer.

*Step 1: a small set that nearly contains all classes.* Start with $`J_0=\emptyset`$, $`U=\emptyset`$. As long as there is a class $`C`$ of a partition $`P_j`$, $`j\notin J_0`$, with $`|C\setminus U|\ge t+1`$, add $`j`$ to $`J_0`$ with $`C_j=C`$, and add the elements of $`C`$ to $`U`$. Each step increases $`|U|-|J_0|`$ by at least $`t`$. This number is at most $`r-1`$, so at the end
```math
|J_0|\le\frac{r-1}t,\qquad |U|\le r-1+|J_0|\le(r-1)\Big(1+\frac1t\Big),
```
and every class of every $`P_j`$ with $`j\notin J_0`$ has at most $`t`$ elements outside $`U`$.

*Step 2: good classes.* Let $`m=3r`$. Let $`j\notin J_0`$ and let $`C`$ be a nonsingleton class of $`P_j`$. Put $`A=C\cap U`$ and $`D=C\setminus U`$, so that $`|D|\le t`$. We call $`C`$ *good* if there are $`m`$ different indices $`i_1,\dots,i_m\notin J_0`$, classes $`C'_s\in P_{i_s}`$ and a set $`K\subseteq D`$ such that
```math
C'_s\cap U=A,\qquad C'_s\setminus U=K\cup E_s,\qquad |K|+|E_s|=|D|\qquad(s=1,\dots,m),
```
where the sets $`E_s`$ are disjoint from $`K`$ and pairwise disjoint. (They may all be empty. Then $`K=D`$ and $`C'_s=C`$.)

*Step 3: every partition $`P_j`$ with $`j\notin J_0`$ has a nonsingleton class that is not good.* Suppose that all nonsingleton classes $`C_1,\dots,C_k`$ of $`P_j`$ are good. Since the excess is $`r`$, we have $`\sum_i(|C_i|-1)=r`$, so $`k\le r`$ and $`\sum_i|C_i|=r+k\le2r`$. Let $`A_i,D_i`$ be as above, and let $`K_i\subseteq D_i`$ be a set as in the definition of "good" for $`C_i`$. We choose, for $`i=1,\dots,k`$ in this order, one of the $`m`$ classes that belong to $`C_i`$; write $`C'_i`$ for it, $`E_i`$ for its set $`E_s`$, and $`h_i`$ for the index of its partition. We want that

* $`h_i`$ is different from $`h_1,\dots,h_{i-1}`$, and
* $`E_i`$ is disjoint from all $`K_l`$ with $`l\ne i`$ and from $`E_1,\dots,E_{i-1}`$.

The first condition excludes at most $`k-1\le r-1`$ of the $`m`$ classes. The elements to be avoided in the second one lie in a set of size at most $`\sum_{l\ne i}|D_l|\le2r`$, because $`|K_l|+|E_l|=|D_l|`$ for $`l<i`$ and $`|K_l|\le|D_l|`$ for $`l>i`$. Since the sets $`E_s`$ are pairwise disjoint, this excludes at most $`2r`$ classes. As $`m=3r>(r-1)+2r`$, a choice is possible.

Now $`C'_1,\dots,C'_k`$ is a partial transversal. The sets $`A_1,\dots,A_k`$ are pairwise disjoint subsets of $`U`$. The sets $`K_1,\dots,K_k,E_1,\dots,E_k`$ are outside $`U`$ and pairwise disjoint: the $`K_i`$ because the $`D_i`$ are disjoint, and the others by the choice. Hence the union of the $`C'_i`$ has $`\sum_i(|A_i|+|K_i|+|E_i|)=\sum_i|C_i|=r+k`$ elements, and the excess is $`r`$. This is a contradiction.

*Step 4: counting.* By Step 3 we can choose for each $`j\notin J_0`$ a nonsingleton class of $`P_j`$ that is not good, with sets $`A=A(j)`$ and $`D=D(j)`$. Fix $`A\subseteq U`$ and $`d\in\{0,\dots,t\}`$ and consider the set $`I`$ of all $`j`$ with $`A(j)=A`$ and $`|D(j)|=d`$. We claim $`|I|\le d!\,(m-1)^{d+1}`$. Otherwise there are two cases (for $`d=0`$ only the first one is possible, because $`D(j)=\emptyset`$). If one set $`D`$ occurs as $`D(j)`$ for at least $`m`$ indices $`j\in I`$, the chosen classes of these partitions are all equal to $`A\cup D`$, and with $`K=D`$ and empty $`E_s`$ they show that this class is good. If not, there are more than $`d!\,(m-1)^d`$ different sets $`D(j)`$, $`j\in I`$. By [ER] there is a sunflower with $`m`$ petals among them. Choose one index $`j`$ for each of its $`m`$ sets. With its kernel $`K`$ and its petals $`E_s`$ the classes chosen for these indices show that each of the $`m`$ classes involved is good. Both cases contradict the choice.

There are $`2^{|U|}`$ sets $`A`$, and therefore
```math
M\le|J_0|+2^{|U|}\sum_{d=0}^td!\,(3r-1)^{d+1}\le\frac{r-1}t+2^{\lfloor(r-1)(1+1/t)\rfloor}\sum_{d=0}^td!\,(3r-1)^{d+1}.
```
This holds for each $`t\ge1`$, so $`M\le B(r)`$. ∎

## 3. Proof of Theorem 1 and Corollary 4

**Upper bound** (known). Let $`g=\mathrm{CAN}(2,q,2)`$ and $`r=g-2`$. Since $`q\ge3`$, we have $`g\ge4`$. Let $`A_1,\dots,A_q`$ be different sets of size $`\lfloor g/2\rfloor`$ that contain a fixed point of a $`g`$-element set $`X`$; there are enough of them by the formula for $`g`$. For $`i\ne j`$ we have $`A_i\cap A_j\ne\emptyset`$; the sets $`A_i\setminus A_j`$ and $`A_j\setminus A_i`$ are not empty, because the sizes are equal; and $`|A_i\cup A_j|\le2\lfloor g/2\rfloor-1<g`$.

Take $`N=q+g-2`$ rows, $`g`$ of which form the set $`X`$. Let $`P_j`$ consist of $`A_j`$, $`X\setminus A_j`$ and $`q-2`$ singletons. This is a partition into $`q`$ classes, so it is given by words with $`q`$ letters. A partial transversal may be assumed to contain no singleton class, since a singleton does not increase the excess (and alone it has excess $`0\le r-1`$). If $`|J|=1`$, the excess is at most $`\lceil g/2\rceil-1\le g-3=r-1`$ because $`g\ge4`$. If $`|J|=2`$, the union is not all of $`X`$ by the properties above, and the excess is at most $`(g-1)-2=r-1`$. If $`|J|\ge3`$, it is at most $`g-3`$. By Lemma 5 (a) the words form a skirting set. If two rows had the same word, the set of words would only be smaller. So $`f(q,q)\le q+g-2`$.

In [AIMV, Proposition 8] this is the case $`v=2`$ of the inequality $`f(n,q)\le q-v+\mathrm{SAN}(n+v-q,n,v)`$, together with $`\mathrm{SAN}(2,n,2)=\mathrm{CAN}(2,n,2)`$. Here $`\mathrm{SAN}(t,n,v)`$ is the smallest number of words in $`[v]^n`$ whose restrictions to any $`t`$ positions are skirting in $`[v]^t`$.

**Lower bound.** Let $`S`$ be a skirting set with $`q+r`$ words, $`r=f(q,q)-q`$. We have $`r\ge1`$, because $`q`$ or fewer words can all be met by one word $`y`$, one in each position. Each of the partitions $`P_1,\dots,P_q`$ has at most $`q`$ classes and hence excess at least $`r`$. By Lemma 5 (a) and Proposition 6, $`q\le B(r)`$.

**Asymptotics.** By the upper bound, $`r\le\log_2q+O(\log\log q)`$. Since $`q\le B(r)`$, $`r`$ tends to infinity with $`q`$. Choose $`t=\lceil\sqrt{r/\log_2(r+1)}\,\rceil`$ in the definition of $`B(r)`$. The sum has $`t+1`$ terms, each at most $`t!\,(3r)^{t+1}`$, so
```math
\log_2q\le\log_2B(r)\le r+\frac rt+O(t\log r)=r+O\big(\sqrt{r\log r}\big).
```
With $`r=O(\log q)`$ we get $`r\ge\log_2q-O(\sqrt{\log q\,\log\log q})`$. ∎

*Proof of Corollary 4.* (a) follows from $`f(n,q)=n+1`$ for $`n<q`$ [AIMV, Lemma 2] and Theorem 1. (b) Let $`\pi`$ be the map that sends $`x\in(\mathbb R/\mathbb Z)^q`$, with coordinates represented in $`[0,1)`$, to the word $`(\lfloor qx_i\rfloor)_i`$ over the letters $`0,\dots,q-1`$. For a word $`c`$, the cube $`\prod_i[\frac{c_i+1}q,\frac{c_i+q}q)`$ of side $`1-1/q`$ is the set of all $`x`$ such that $`\pi(x)`$ differs from $`c`$ in every position. So a skirting set gives a cover with equally many cubes. Conversely, a half-open interval $`[a,a+1-\frac1q)`$ of $`\mathbb R/\mathbb Z`$ contains exactly $`q-1`$ of the $`q`$ points $`\frac iq`$. Hence each cube of a cover meets the points $`\frac1q(y_1,\dots,y_q)`$ exactly in those for which the word $`y`$ is skirted by a certain word $`c`$, and these words form a skirting set. ∎

For closed cubes the result is the same: in the last step replace the points $`\frac iq`$ by a translate that meets no face of a cube of the cover.

The dictionary in (b) is well known for discrete tori; compare [BJ].

## 4. Proof of Theorem 2

Let $`r\ge1`$, $`q\ge8r+8`$ and $`q>B(r)`$, and suppose that $`\gamma(G_q)\le q+r`$. Supersets of dominating sets are dominating, so there is a dominating set $`D`$ with exactly $`q+r`$ words. We use the partitions of its rows as in Section 2. Call a word $`y`$ *bad* if it agrees with every element of $`D`$ in at least one position. A bad word is not skirted by any element of $`D`$, so it belongs to $`D`$. Therefore there are at most $`q+r`$ bad words.

All partitions have excess at least $`r`$. By Proposition 6 and Lemma 5 (b) there is a partial transversal with $`k=|J|\le r`$ and excess at least $`r`$. Let $`F`$ be the set of the $`q-k`$ positions outside $`J`$ and $`R`$ the set of rows outside the union; $`|R|\le q-k`$. As in the proof of Lemma 5 (a), each injective map $`\sigma:R\to F`$ gives bad words: those with the letter of $`C_j`$ in the positions $`j\in J`$, the letter of the row $`\rho`$ in the position $`\sigma(\rho)`$, and any letters in the remaining positions.

*Case 1: $`|R|<q-k`$.* Choose two different positions $`i,i'\in F`$; there are at least $`q-r\ge2`$. There is an injective map whose image does not contain $`i`$, and it gives $`q`$ bad words that differ only in position $`i`$. In the same way there are $`q`$ bad words that differ only in position $`i'`$. These two sets of words have at most one common element. So there are at least $`2q-1>q+r`$ bad words, a contradiction.

*Case 2: $`|R|=q-k`$.* If some class of some $`P_j`$ has at least $`r+2`$ elements, we replace our partial transversal by this class alone. Then $`k=1`$ and $`|R|\le q-2<q-1`$, and we are in Case 1. So we may assume that all classes have at most $`r+1`$ elements. Now there are $`(q-k)!`$ bijections $`\sigma:R\to F`$. Each gives one bad word, which is an element $`x`$ of $`D`$. For a given $`x\in D`$, the word of $`\sigma`$ can be $`x`$ only if for all $`i\in F`$ the row $`\sigma^{-1}(i)`$ is in the class of $`x`$ in $`P_i`$. So at most $`(r+1)^{q-k}`$ bijections give $`x`$, and
```math
(q-k)!\le(q+r)(r+1)^{q-k}.
```
Put $`s=q-k`$. Then $`s\ge q-r\ge\frac78q`$ and $`s\ge q-r\ge7(r+1)`$, so that
```math
\frac{s!}{(r+1)^s}\ge\Big(\frac s{e(r+1)}\Big)^s\ge\Big(\frac7e\Big)^{7q/8}>2^q>2q>q+r,
```
a contradiction. Hence $`\gamma(G_q)>q+r`$.

For the consequence, the calculation in Section 3 shows that for a suitable constant $`c`$ and all large $`q`$ the integer $`r=\lfloor\log_2q-c\sqrt{\log q\,\log\log q}\rfloor`$ satisfies $`q>B(r)`$ and $`q\ge8r+8`$. The upper bound holds since $`\gamma(G_q)\le f(q,q)`$. ∎

## 5. Small values

For $`r\ge1`$ let $`Q(r)`$ be the largest $`M`$ for which there are $`M`$ partitions (of any finite set, repetitions allowed) with excess $`r`$ such that all partial transversals have excess at most $`r-1`$. By Proposition 6 it is finite. By Lemma 5 (a) and (c),
```math
f(q,q)\le q+r\ \Longrightarrow\ q\le Q(r),
```
where we use that supersets of skirting sets are skirting. Trivially $`Q(1)=0`$: a class with two elements has excess 1. The construction in Section 3 gives $`Q(r)\ge\binom{r+1}{\lfloor r/2\rfloor}`$ for $`r\ge2`$.

**Lemma 7.** $`Q(2)=3`$.

*Proof.* Let $`r=2`$. A class with three elements has excess 2, so every partition has exactly two nonsingleton classes, both with two elements. Let $`\{a,b\},\{c,d\}`$ be those of one partition, and let $`C`$ be such a class of another one. The unions of $`C`$ with $`\{a,b\}`$ and with $`\{c,d\}`$ have at most 3 elements, so $`C`$ meets both and $`C\subset\{a,b,c,d\}`$. So every partition comes from one of the three perfect matchings of $`\{a,b,c,d\}`$, and none occurs twice, since $`\{a,b\}`$ and $`\{c,d\}`$ from two copies have excess 2. All three together have the property. ∎

**Claim 8** (computation). $`Q(3)=5`$ and $`Q(4)=10`$.

*Verification.* By Lemma 5 (b) the condition has to be tested only for $`|J|\le r`$. The program `families.cpp` lists, one from each isomorphism class, all families of $`1,2,3,\dots`$ partitions with this property, where elements that were not used before may be added in each step. Since subfamilies of such families have the property too, no family is missed. The numbers of isomorphism classes are

| number of partitions | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| $`r=2`$ | 1 | 1 | 1 | 0 | | | | | | | |
| $`r=3`$ | 2 | 28 | 28 | 17 | 1 | 0 | | | | | |
| $`r=4`$ | 4 | 326 | 187869 | 27924 | 8851 | 845 | 21 | 1 | 1 | 1 | 0 |

*Proof of Theorem 3.* We have $`Q(1)=0`$, $`Q(2)=3`$, $`Q(3)=5`$ and $`Q(4)=10`$. This gives $`f(q,q)\ge q+2`$ for all $`q`$, $`f(q,q)\ge q+3`$ for $`q\ge4`$, $`f(q,q)\ge q+4`$ for $`q\ge6`$ and $`f(q,q)\ge q+5`$ for $`q\ge11`$. The upper bounds come from Section 3, except for $`q=5`$. There the eight words
```math
00111,\ 22000,\ 00022,\ 11100,\ 11211,\ 22122,\ 33333,\ 44444
```
over the letters $`0,\dots,4`$ form a skirting set. The corresponding partitions are, on the first six rows $`0,\dots,5`$, $`\{02,34,15\}`$ twice, $`\{12,035\}`$ once and $`\{13,04,25\}`$ twice. ∎

So for $`q=5`$ one word less is needed than the construction in Section 3 gives. By the computation it is the only family of five partitions with $`r=3`$, up to isomorphism. For $`r=4`$ the only family of ten partitions consists of the ten partitions of a 6-element set into two sets of size 3, which is the construction of Section 3. We know no other $`r`$ with $`Q(r)>\binom{r+1}{\lfloor r/2\rfloor}`$.

**Question.** Is $`f(q,q)=q-2+\mathrm{CAN}(2,q,2)`$ for all $`q\ge6`$? By Theorem 3 this holds for $`q\le15`$. It would follow from $`Q(r)=\binom{r+1}{\lfloor r/2\rfloor}`$ for all $`r\ge4`$.

## 6. Remarks

1. In terms of $`Q`$, the results say $`\log_2Q(r)=r+O(\sqrt{r\log r})`$, and the construction gives $`\log_2Q(r)\ge r-\frac12\log_2r-O(1)`$. We do not know whether the square root is needed. Better bounds for sunflowers do not change its order here, because already the factor $`(3r)^t`$ from the number of petals is too large.
2. The sets $`A(j)`$ in Step 4 are arbitrary subsets of $`U`$. In the construction of Section 3 the sets $`A_j`$ form an intersecting antichain.
3. For $`n\ge q`$, $`f(n,q)`$ is strictly increasing in $`n`$ [AIMV, Lemma 6], so $`f(n,q)\ge n+(1-o(1))\log_2q`$. For $`n=q+1`$ this is probably not sharp: for $`q+r`$ words the same argument as in Lemma 5 (a) then forbids partial transversals of excess $`r-1`$, too.
4. In the inequality $`f(q,q)\le q-v+\mathrm{SAN}(v,q,v)`$ of [AIMV], no choice of $`v`$ can improve the leading terms that $`v=2`$ gives, by Theorem 1. For $`q=20`$ the choice $`v=2`$ gives $`f(20,20)\le26`$; the value 35 in [AIMV] comes from an example with $`v=4`$.
5. The explicit bound $`q\le B(r)`$ is weak for small $`q`$: $`\log_2B(r)`$ is about 10.2, 27.8 and 167.5 for $`r=3,10,100`$.

## 7. Computations

All computations are exact and finite. `bash run_checks.sh` needs a C++17 compiler, runs for about 15 seconds and compares the results with `output/`; it contains everything except $`Q(4)=10`$. With the option `--long` it also runs the computations for $`r=4`$ (about 11 minutes on four processor cores, nearly all of it for `families.cpp`).

* `families.cpp` verifies Claim 8 as described above. The isomorphism test produces a canonical form that is itself a family, so different classes are never identified.
* `direct.cpp` verifies the case $`r=3`$ a second time without isomorphism tests, for the numbers of points that are needed for Theorem 3: it fixes the number $`q+3`$ of rows and the first partition up to a permutation of the rows, and searches all families of six partitions for $`q=6,\dots,10`$. It also confirms Lemma 7 on 6 and 7 rows. It shares no code with the first program.
* `pairs.cpp` is a second program for $`r=4`$, with another method: it takes one representative for each type of pair of partitions, searches all further partitions, and then forbids this type. It finds no family of 11 partitions on at most 12 points, and families of 10. For more points it became too slow, and we stopped it. According to `families.cpp`, families of five or more partitions with $`r=4`$ have at most 12 points. So the statement $`Q(4)\le10`$, and with it the lower bound $`q+5`$ for $`11\le q\le15`$, rests on one program as far as families on more than 12 points are concerned.
* `constructions.cpp` writes down the words of the upper bounds for $`3\le q\le15`$ and the eight words for $`q=5`$. For $`q\le8`$ it tests all $`q^q`$ words directly, and for all $`q\le15`$ it computes the possible sets of rows that are not met.

The programs were written by the author session. An earlier Claude session had found the upper bound of Section 3, without noticing that it follows from [AIMV], and a weaker lower bound of the form $`q+c\log q/\log\log q`$.

## 8. Prior work and searches

* [AIMV] was read through an automatic reader that returns short quotations and summaries (version 1, a copy stored on 2026-12-17). It states $`f(q,q)\le2q-1`$ (Lemma 4), $`f(3,3)=5`$, $`f(4,4)=7`$ and $`f(20,20)\le35`$. According to the reader it has no sentence on the case $`v=2`$ of Proposition 8 or on the asymptotics of $`f(q,q)`$.
* Domination of direct products of complete graphs: Mekiš [M], Defant and Iyer [DI] and Vemuri [V] bound $`\gamma(K_{n_1}\times\dots\times K_{n_t})`$ from below. For $`n_1=\dots=n_t=t\ge4`$, [V, Theorems 1.2 and 1.5] give $`\gamma\ge t+3`$; this contains $`f(4,4)\ge7`$ and $`f(5,5)\ge8`$. We read [V] through the same reader, and [M], [DI] only as quoted there. We found no lower bound in this literature that tends to infinity faster than $`t+O(1)`$ when all $`n_i=t`$.
* Coverings of tori by cubes, also known as the inverse football pool problem: [BJ], and the papers of Bogdanov, Grigoryan and Zhukovskii [BGZ] on three-dimensional tori. They treat a fixed dimension or a fixed side and large dimension. We found nothing on side $`1-1/q`$ in dimension $`q`$. McEliece and Taylor (1973) and Östergård and Riihonen (2003) were not opened.
* Rainbow matchings for equivalence relations (arXiv:1503.03671) are a neighbouring subject with a different question.

On 2027-01-02 three sessions searched the web in several wordings. The search pages of arXiv and Zenodo and lists of citing papers were not consulted. The proof of Theorem 1 is short, so an earlier proof in other terms may exist that we did not find.

## 9. Review

One separate Anthropic Claude session reviewed the first draft on 2027-01-02. It was told that the draft might be wrong and worked without the web. So the statements about the literature were not checked by it.

It read every proof and found no error in a theorem, lemma or claim. Before it opened our programs it wrote its own, from the definitions. With these it tested the eight words for $`q=5`$ and the construction of Section 3 for $`q\le8`$ against all words, reproduced the numbers of isomorphism classes for $`r=2`$ and $`r=3`$, confirmed the lower bounds for $`q=4,\dots,10`$, and compared Lemma 5 (a), (b) with the definition on 6000 random lists of words. All results agreed with the text.

It pointed out that $`f(5,5)\ge8`$ already follows from [V], that Lemma 5 has to be stated for lists of words, that the torus statement needs half-open cubes or an additional remark, and that $`Q(2)=3`$ has a short proof, which we took over; and it noted several imprecise remarks. These points were corrected. The result $`Q(4)=10`$ and the values for $`11\le q\le15`$ were added after the review, and the corrected text was not reviewed again. No human has checked anything.

## References

* [AIMV] S. Adriaensen, F. Ihringer, W. J. Martin, R. R. Villagrán, Skirting the n-tuples, arXiv:2602.01080 (2026).
* [BJ] D. Barnes, S. Jaffe, Cubes in the torus, arXiv:2608.16883 (2026).
* [BGZ] I. I. Bogdanov, O. Grigoryan, M. Zhukovskii, Covering three-tori with cubes, Australas. J. Combin. 95 (2026); arXiv:2112.12202.
* [DI] C. Defant, S. Iyer, Domination and upper domination of direct product graphs, arXiv:1708.01305.
* [ER] P. Erdős, R. Rado, Intersection theorems for systems of sets, J. London Math. Soc. 35 (1960) 85–90.
* [K] G. O. H. Katona, Two applications (for search theory and truth functions) of Sperner type theorems, Period. Math. Hungar. 3 (1973) 19–26.
* [KS] D. J. Kleitman, J. Spencer, Families of k-independent sets, Discrete Math. 6 (1973) 255–262.
* [M] G. Mekiš, Lower bounds for the domination number and the total domination number of direct product of graphs, Discrete Math. 310 (2010) 3310–3317.
* [V] H. Vemuri, Domination in direct products of complete graphs, arXiv:1908.02445 (2019).

[ER], [K], [KS], [M] and [DI] were not opened; they are classical or cited through [V], and their bibliographic data are from memory.

## Changes

- Version 1 (2027-01-02): first version.
