# How close to uniform can random greedy be on a tree with n vertices?

2027-01-02 (version 1)

> **Status.** AMR-2027-019, version 1. Written by AI systems: Anthropic Claude obtained the results and wrote the proofs, the programs and this text. One review was made by a separate Anthropic Claude session ([CLA-020](../../reviews/CLA-020-claude-review-AMR-2027-019.md), a summary; Section 10); it is a system of the same family as the author, so this is not an independent check in the usual sense. **Not peer reviewed. No human has checked any proof, computation or citation.**
>
> **What is known and what is new.** Fairfax-Ball [F] introduced the quantity $`a_n`$ studied here, proved $`a_n>0`$ for $`n\ge3`$ and $`a_n=O(\sqrt{\log n}/n^2)`$ for $`n=2^k+k+1`$, and left the size of $`a_n`$ open: no upper bound for all $`n`$, no lower bound beyond $`a_n>0`$. Theorem 1 (the order of $`a_n`$ in the worst case and in the best case), Theorem 2 (the shape of trees with small bias) and Theorem 3 (the first $`n`$ at which a mixed spider is not optimal) are ours as far as we know. We found no earlier answer. Section 9 says what was searched and what could not be read.
>
> **What rests on what.** Theorems 1 and 2 are proved in full in the text, without use of results of [F]; the constants $`c,C,\delta`$ are not computed. That $`\liminf a_nn^2/\sqrt{\log n}`$ is finite is a result of [F], and it also follows from Lemma 1. Theorem 3 is an exhaustive computer search in floating point, with the winners recomputed in rational numbers. Nothing here was formalized in a proof assistant.

## Abstract

Scan the vertices of a tree in a uniformly random order and keep each vertex that has no kept neighbour. The result is a random maximal independent set. Let $`b(T)`$ be the total variation distance between its law and the uniform law on all maximal independent sets of the tree $`T`$, and let $`a_n`$ be the least value of $`b(T)`$ over all trees with $`n`$ vertices. Fairfax-Ball showed that $`a_n>0`$ for $`n\ge3`$, and that $`a_n=O(\sqrt{\log n}/n^2)`$ along the sequence $`n=2^k+k+1`$. We prove that $`a_n\le C(\log n)^{1/6}n^{-4/3}`$ for every $`n\ge3`$, and that this order is attained for infinitely many $`n`$, for example for $`n=(4^q-1)/3`$, and, with a smaller constant, for all $`n`$ outside a set of arbitrarily small density. We also prove $`a_n\ge c\sqrt{\log n}/n^2`$ for every $`n\ge3`$, so the sequence of Fairfax-Ball is optimal up to a constant factor. The lower bounds rest on a description of all trees with $`b(T)\le\delta/n`$: after the removal of some vertices of large degree, the centres, only single vertices and single edges remain, and a centre that meets $`\kappa`$ of these edges is adjacent to between $`\frac14 2^\kappa`$ and $`4\cdot2^\kappa`$ of the single vertices. Mixed spiders have only one centre. An exhaustive computer search finds that they attain $`a_n`$ for $`3\le n\le25`$ and that at $`n=26`$ a tree with two centres is better.

## 1. Definitions and results

All graphs are finite. For a forest $`H`$ let $`\mathcal M(H)`$ be the set of its maximal independent sets and $`m(H)=|\mathcal M(H)|`$; for the empty forest $`m=1`$. Let $`U=U_H`$ be the uniform law on $`\mathcal M(H)`$, and let $`G=G_H`$ be the law of the set that *random greedy* produces: scan the vertices in a uniformly random order and *choose* each vertex with no chosen neighbour. The *bias* of a tree is

```math
b(T)=d_{TV}(G_T,U_T)=\tfrac12\sum_{I\in\mathcal M(T)}|G_T(I)-U_T(I)| ,\qquad a_n=\min\{b(T):T\text{ a tree with }n\text{ vertices}\}.
```

The *mixed spider* $`T_{k,l}`$ [F] has a centre $`c`$, $`k`$ *arms* (paths $`c`$, $`u_i`$, $`v_i`$) and $`l`$ leaves at $`c`$; it has $`2k+l+1`$ vertices. We write $`\log`$ for the logarithm to base 2, $`\mathrm{dist}(n,X)`$ for the distance from $`n`$ to a set $`X`$ of integers, and

```math
\lambda_n=(\log n)^{1/6}\,n^{-4/3}.
```

Fairfax-Ball proved that $`b(T)=0`$ only for trees with one or two vertices, and that $`b(T_{k,2^k-k})=O(\sqrt k/4^k)`$, which gives $`a_n=O(\sqrt{\log n}/n^2)`$ for $`n=2^k+k+1`$ [F, Theorems 1.1 and 1.2]. Section 9 of [F] states that $`a_n`$, its minimisers and a matching lower bound are left open. (We know [F] through automatic summaries, see Section 9, so the numbers of its theorems and sections are quoted with that caution.)

**Theorem 1.** There are constants $`C,c>0`$ with the following properties.

(a) $`a_n\le C\lambda_n`$ for all $`n\ge3`$.

(b) $`a_n\ge c\sqrt{\log n}/n^2`$ for all $`n\ge3`$.

(c) $`a_n\ge c\lambda_n`$ for all $`n=(4^q-1)/3`$, $`q\ge2`$.

(d) For every $`\eta\in(0,1)`$ and all $`N\ge N_0(\eta)`$, all but at most $`\eta N`$ of the integers $`3\le n\le N`$ satisfy $`a_n\ge c\,\eta^{2/3}\lambda_n`$.

So $`\limsup a_n/\lambda_n`$ and, with the result of [F], $`\liminf a_nn^2/\sqrt{\log n}`$ are positive and finite. The reason for the two different orders is arithmetic. A centre with $`k`$ arms should have about $`2^k`$ neighbours, so the number of vertices of a good tree is close to a sum of powers of two. For most $`n`$ one has to use a small centre, which costs about $`\sqrt k/4^k`$, or to miss the exact number at a large centre by some $`r`$, which costs at least about $`r/n^2`$. The best compromise is at $`2^k\approx n^{2/3}(\log n)^{1/6}`$.

**Theorem 2.** There is a $`\delta>0`$ such that every tree $`T`$ with $`n\ge3`$ vertices and $`b=b(T)\le\delta/n`$ has a nonempty set $`C`$ of vertices, the *centres*, for which

(i) every component of $`T-C`$ is a single vertex or a single edge (a $`K_2`$);

(ii) a centre $`c`$ that is adjacent to $`\ell_c`$ of the single vertices and $`\kappa_c`$ of the edges satisfies $`\tfrac14 2^{\kappa_c}\le\ell_c\le4\cdot2^{\kappa_c}`$ and $`\ell_c\ge1/(2\sqrt b)`$, and more precisely

```math
\bigl|2^{\kappa_c}-\ell_c-\kappa_c-1\bigr|\le16\,b\,\ell_c^2+32\,\ell_c\sum_{c'\in C}\frac1{\ell_{c'}-1}+4 .
```

By Theorem 1(a) every tree that attains $`a_n`$ has this shape if $`n`$ is large. The number of its centres is then $`O(n^{1/3}/(\log n)^{1/6})`$; this is shown after Proposition 9. The next statement says that one centre is usually not enough.

**Corollary.** There is a constant $`C'`$ such that, if some mixed spider with $`n`$ vertices attains $`a_n`$, then $`|n-2^k|\le C'n^{2/3}(\log n)^{1/6}`$ for some integer $`k`$.

**Theorem 3** (computer search). For $`3\le n\le25`$ exactly one tree, up to isomorphism, with $`n`$ vertices attains $`a_n`$, and it is the mixed spider in Table 1; the same is true for $`n=27`$. For $`n=26`$ exactly one tree, up to isomorphism, attains $`a_n`$: it consists of two copies of $`T_{3,6}`$ whose centres are joined by an edge, and its bias is $`\frac{4057}{327184}=0.012399\ldots`$, while the best mixed spider, $`T_{4,17}`$, has bias $`\frac{45457}{3500640}=0.012985\ldots`$.

**Table 1.** Least bias. Every entry is attained by one tree only.

| $`n`$ | tree | $`a_n`$ | $`n`$ | tree | $`a_n`$ |
|---|---|---|---|---|---|
| 3 | $`T_{1,0}`$ | 0.166667 | 16 | $`T_{4,7}`$ | 0.027002 |
| 4 | $`T_{1,1}`$ | 0.083333 | 17 | $`T_{4,8}`$ | 0.020037 |
| 5 | $`T_{1,2}`$ | 0.066667 | 18 | $`T_{4,9}`$ | 0.014347 |
| 6 | $`T_{2,1}`$ | 0.100000 | 19 | $`T_{4,10}`$ | 0.009471 |
| 7 | $`T_{2,2}`$ | 0.033333 | 20 | $`T_{4,11}`$ | 0.006062 |
| 8 | $`T_{2,3}`$ | 0.035417 | 21 | $`T_{4,12}`$ | 0.003092 |
| 9 | $`T_{2,4}`$ | 0.050794 | 22 | $`T_{4,13}`$ | 0.004267 |
| 10 | $`T_{3,3}`$ | 0.043403 | 23 | $`T_{4,14}`$ | 0.006082 |
| 11 | $`T_{3,4}`$ | 0.023016 | 24 | $`T_{4,15}`$ | 0.008540 |
| 12 | $`T_{3,5}`$ | 0.012153 | 25 | $`T_{4,16}`$ | 0.010762 |
| 13 | $`T_{3,6}`$ | 0.011849 | 26 | two $`T_{3,6}`$, centres joined | 0.012400 |
| 14 | $`T_{3,7}`$ | 0.019544 | 27 | $`T_{4,18}`$ | 0.015010 |
| 15 | $`T_{3,8}`$ | 0.025952 | | | |

The exact fractions are in `output/winners.txt`.

## 2. Tools

*Clocks.* We give the vertices independent uniform times $`t_x\in[0,1]`$ and scan them in the order of time. We write $`s=1-t`$ throughout. Let

```math
\rho(s)=\tfrac12(1+s^2),\qquad s\le\rho(s)\le1 .
```

In a component $`K_2=\{u,v\}`$ greedy chooses the earlier vertex, its time is later than $`t`$ with probability $`s^2`$, and the probability that $`u`$ is *not* chosen before time $`t`$ is $`1-(t-t^2/2)=\rho(s)`$.

*Total variation.* If $`A`$ is a set of outcomes, then $`|G(A)-U(A)|\le b`$. If $`U(A)=U(B)`$, then $`|G(A)-G(B)|\le2b`$.

*First vertex.* A vertex that precedes all its $`d`$ neighbours is chosen, so its probability is at least $`1/(d+1)`$. A vertex with $`a`$ leaf neighbours is chosen with probability at most $`1/(a+1)`$, since it must precede them, unless it is a leaf itself.

*Counting.* For a vertex $`w`$ of a forest $`F`$

```math
m(F-w)\le m(F)\le2\,m(F-w). \qquad\text{(1)}
```

For the first inequality map $`J\in\mathcal M(F-w)`$ to $`J\cup\{w\}`$ if $`J`$ contains no neighbour of $`w`$ and to $`J`$ otherwise. For the second one, the sets in $`\mathcal M(F)`$ without $`w`$ belong to $`\mathcal M(F-w)`$, and a set $`I\ni w`$ can be recovered from any maximal independent set $`J\supseteq I\setminus\{w\}`$ of $`F-w`$, because $`I=(J\setminus N(w))\cup\{w\}`$. The second inequality is Lemma 4.1 of [F].

*Arms.* Let $`z`$, $`u`$, $`v`$ be a path in a tree $`H`$ where $`u`$ has degree 2 and $`v`$ is a leaf. We run greedy on $`H-\{z,u,v\}`$ and let $`\theta`$ be the first time at which a neighbour of $`z`$ is chosen, $`\theta=\infty`$ if this never happens. Then

```math
2b(H)\ \ge\ \int_0^1P(t<\theta<\infty)\,\bigl(t-\tfrac12t^2\bigr)\,dt . \qquad\text{(2)}
```

*Proof.* Let $`A=\{z\notin I,\ v\in I\}`$ and let $`B`$ be the event that $`I`$ contains $`u`$ and a neighbour of $`z`$ other than $`u`$. If $`I\in A`$, then $`z`$ has a neighbour in $`I`$, and it is not $`u`$. So exchanging $`u`$ and $`v`$ is a bijection between $`A`$ and $`B`$, and $`U(A)=U(B)`$. Now run greedy on $`H`$. If $`\theta<t_z`$, then $`z`$ is not chosen, the rest is not influenced by $`z`$, and the earlier one of $`u,v`$ is chosen; given everything else, $`A`$ and $`B`$ are equally likely. If $`\theta>t_z`$, then either $`u`$ precedes $`v`$ and $`z`$, and $`u`$ is chosen, $`z`$ is not, and $`B`$ occurs if and only if $`\theta<\infty`$; or $`z`$ is chosen and neither $`A`$ nor $`B`$ occurs. So $`G(B)-G(A)=P(t_z<\theta<\infty,\ t_u<\min(t_v,t_z))`$, which is the right side of (2). ∎

We shall also see in Section 4 that (2) gives a short proof of $`a_n>0`$ for $`n\ge3`$.

## 3. The upper bound

**Lemma 1.** For $`k\ge1`$ and $`r\ge0`$ we have $`b(T_{k,2^k-k+r})\le2(\sqrt k+r)/4^k`$.

*Proof.* Let $`N=2^k`$, $`l=N-k+r\ge1`$ and $`A=l+k+1=N+1+r`$. The maximal independent sets are $`\{c,v_1,\dots,v_k\}`$ and the $`N`$ sets that contain all leaves and one vertex of each arm. Let $`J`$ be binomial with parameters $`k,\frac12`$ and $`W=2J-k`$. Given which vertex of each arm precedes the other one, and that $`j`$ of them are of the form $`u_i`$, the centre is chosen if and only if it precedes the leaves and these $`j`$ vertices, and this has probability $`\int_0^1s^{l+2j}dt=1/(l+2j+1)`$. So the set with the centre has probability $`E\frac1{A+W}`$, and a set without the centre that contains $`j`$ of the $`u_i`$ has probability $`\frac1N(1-\frac1{l+2j+1})`$; this is the computation of [F]. Hence

```math
2b=\Bigl|E\frac1{A+W}-\frac1{N+1}\Bigr|+E\Bigl|\frac1{A+W}-\frac1{N+1}\Bigr|\le2E\,\frac{|W+r|}{(N+1)(A+W)} . \qquad\text{(3)}
```

Since $`A+W\ge l+1>N-k\ge N/2`$ and $`E|W|\le\sqrt k`$, the claim follows. ∎

**Lemma 2 (gluing).** Let $`k_1,\dots,k_M\ge1`$ and $`l_1,\dots,l_M\ge2`$, and let $`T`$ be obtained from the disjoint union of the spiders $`T_i=T_{k_i,l_i}`$ by identifying one leaf of each of them into one vertex $`y`$. Then $`b(T)\le\sum_ib(T_i)+2\sum_{i\ne j}l_i^{-2}l_j^{-1}`$.

*Proof.* We call the vertices of $`T_i`$ other than its copy $`y_i`$ of $`y`$ private. For $`I\in\mathcal M(T)`$ let $`I_i\in\mathcal M(T_i)`$ have the same private vertices as $`I`$ and contain $`y_i`$ if and only if $`c_i\notin I`$. Since every centre has a private leaf and $`y\in I`$ if and only if $`I`$ contains no centre, $`I\mapsto(I_1,\dots,I_M)`$ is a bijection $`\mathcal M(T)\to\prod\mathcal M(T_i)`$. So it carries $`U_T`$ to $`\prod U_{T_i}`$, and it remains to compare $`G_T`$ with $`\prod G_{T_i}`$, because the total variation distance of two product laws is at most the sum of the distances of the factors.

We use the same times of private vertices for $`T`$ and for the disjoint union, and independent times $`t_{y_i}`$. Let $`f_i`$ be the event that $`c_i`$ precedes the private vertices next to it that greedy on the private vertices other than the centres chooses. If exactly one event $`f_i`$ occurs we put $`t_y=t_{y_i}`$, otherwise $`t_y=t_{y_1}`$. This choice depends on private times only, so $`t_y`$ is uniform and independent of them. In $`T_i`$ the centre is chosen if and only if $`f_i`$ occurs and $`t_{c_i}<t_{y_i}`$. In $`T`$ it is chosen if and only if $`f_i`$ occurs and $`y`$ was not chosen before; so if no $`f_i`$ or exactly one occurs, the two results correspond to each other. If more than one occurs, they still do unless $`t_{c_i}>\min(t_y,t_{y_i})`$ for some $`i`$ for which $`f_i`$ occurs. The events $`f_i`$ are independent, and

```math
P(f_j)=\int_0^1s^{l_j-1}\rho(s)^{k_j}dt\le\frac1{l_j},\qquad P(f_i,\,t_{c_i}>t')=\int_0^1s^{l_i-1}\rho(s)^{k_i}(1-s)\,dt\le\frac1{l_i^2}
```

for a uniform time $`t'`$ independent of the private times. So the results differ with probability at most $`\sum_{i\ne j}2\,l_i^{-2}l_j^{-1}`$. ∎

**Proof of Theorem 1(a).** Let $`g(k)=2^k+k`$ and let $`m\ge2`$ be an integer with $`g(m)\le n-1`$. We choose the largest $`k_1`$ with $`g(k_1)\le n-1`$, subtract, and go on with the remainder as long as it is at least $`g(m)`$. Since $`g(k+1)-g(k)=2^k+1\le g(k)`$, the remainder after the subtraction of $`g(k)`$ is smaller than $`g(k)`$. So we get $`k_1>k_2>\dots>k_M\ge m`$ and $`n-1=\sum_ig(k_i)+r`$ with $`0\le r<g(m)`$. Put $`l_1=2^{k_1}-k_1+r`$ and $`l_i=2^{k_i}-k_i`$ for $`i\ge2`$; all are at least 2. The tree of Lemma 2 has $`\sum_i(l_i+2k_i+1)-(M-1)=1+\sum_ig(k_i)+r=n`$ vertices.

We have $`n\le g(k_1+1)\le3\cdot2^{k_1}`$, $`r\le\frac32 2^m`$ and $`l_i\ge2^{k_i-1}`$. Lemma 1, Lemma 2 and the fact that the $`k_i\ge m`$ are different give

```math
a_n\le\sum_{k\ge m}\frac{2\sqrt k}{4^k}+\frac{2r}{4^{k_1}}+2\sum_il_i^{-2}\sum_jl_j^{-1}\le\frac{3\sqrt m}{4^m}+\frac{27\cdot2^m}{n^2}+\frac{43}{8^m} . \qquad\text{(4)}
```

For large $`n`$ we take the $`m`$ with $`\frac12n^{2/3}(\log n)^{1/6}<2^m\le n^{2/3}(\log n)^{1/6}`$, and all three terms are $`O(\lambda_n)`$. For the finitely many other $`n`$ the claim holds with a suitable constant. ∎

## 4. A vertex at the periphery

**Lemma 3.** For every $`K`$ there is a $`\delta_K>0`$ such that every tree $`H`$ with at least three vertices and $`b(H)\le\delta_K`$ has a vertex $`z`$ for which $`H-z`$ consists of $`a\ge0`$ single vertices, $`k\ge K`$ components $`K_2`$, and at most one further tree $`F`$.

*Proof.* Let $`b=b(H)`$. We show that $`b`$ is bounded below by a positive constant that depends only on $`K`$ if there is no such $`z`$.

*Step 1.* If $`H`$ is a star with $`a\ge2`$ leaves, its centre has probability $`\frac12`$ under $`U`$ and $`\frac1{a+1}\le\frac13`$ under $`G`$, so $`b\ge\frac16`$. Now let $`H`$ not be a star.

*Step 2.* Let $`y`$ be a vertex with exactly one neighbour $`z`$ that is not a leaf, and with $`a\ge1`$ leaves. We show that $`a=1`$ if $`b<\frac1{192}`$. Let $`F`$ be the component of $`H-y`$ that contains $`z`$. There are $`D=m(F-z)`$ sets in $`\mathcal M(H)`$ with $`y`$ and $`m(F)`$ sets without $`y`$. So $`U(y\in I)\ge\frac13`$ by (1), and $`G(y\in I)\le\frac1{a+1}`$. If $`a\ge3`$, then $`b\ge\frac1{12}`$. Let $`a=2`$. Then $`G(y\in I)=\frac13-\pi`$, where $`\pi`$ is the probability that $`y`$ precedes its leaves and $`z`$ is chosen before $`y`$. Hence $`\pi\le b`$ and $`U(y\in I)=D/(D+m(F))\le\frac13+b`$, which gives $`m(F)\ge(2-9b)D`$. At most $`D`$ sets in $`\mathcal M(F)`$ do not contain $`z`$, so at least $`(1-9b)D`$ contain it, and $`U(z\in I)\ge(1-9b)D/(D+m(F))\ge\frac13(1-9b)`$ since $`m(F)\le2D`$. So $`G(z\in I)\ge\frac13-4b\ge\frac14`$. Let $`g(t)`$ be the probability that in greedy on $`F-z`$ no neighbour of $`z`$ is chosen before time $`t`$. This function is decreasing, and $`\int_0^1g\ge G(z\in I)\ge\frac14`$, so $`\int_0^{1/2}g\ge\frac18`$. If $`t_z<\frac12`$, no neighbour of $`z`$ in $`F`$ is chosen before $`z`$, and $`\frac12<t_y<`$ the times of both leaves of $`y`$, then the event of $`\pi`$ occurs. So $`\pi\ge\frac18\cdot\frac1{24}=\frac1{192}`$.

*Step 3.* Let $`b<\frac1{192}`$. Let $`H'`$ be $`H`$ without its leaves. This is a tree with at least two vertices, and its leaves are the vertices $`y`$ of Step 2; each of them has exactly one leaf of $`H`$. If $`H'`$ has two vertices, $`H`$ is the path with four vertices. Its three sets have probabilities $`\frac38,\frac14,\frac38`$, so $`b=\frac1{12}`$. Otherwise $`H'`$ without its leaves is a nonempty tree $`H''`$. Let $`z`$ be its only vertex, or one of its leaves. Then the neighbours of $`z`$ in $`H`$ are $`a\ge0`$ leaves, $`k\ge1`$ leaves $`u_i`$ of $`H'`$, each with one further neighbour $`v_i`$, and at most one vertex $`w`$ of $`H''`$. So $`H-z`$ has the required form except that we have to show $`k\ge K`$. Let $`F`$ be the component that contains $`w`$, and assume $`k<K`$.

*Step 4: $`a\ge1`$ or $`k\ge2`$.* Let $`D=m(F-w)`$, or $`D=1`$ if $`w`$ does not exist. There are $`D`$ sets with $`z`$ and, by (1), at most $`2^k\cdot2D`$ sets without $`z`$. So $`\frac1{1+2^K}\le U(z\in I)\le\frac1{a+1}+b`$, and $`a\le2^{K+1}+1`$ if $`b`$ is small enough in terms of $`K`$. We apply (2) to the arm $`z,u_1,v_1`$. There is another neighbour $`x`$ of $`z`$ that is a leaf or some $`u_i`$. It is chosen after time $`t`$ with probability at least $`\frac12(1-t)^2`$, and independently the other neighbours of $`z`$, at most $`a+k-1`$ in number if we leave out $`u_1`$ and $`x`$, have times later than $`t`$ with probability at least $`(1-t)^{a+k-1}`$. So

```math
2b\ge\int_0^1\tfrac12(1-t)^{a+k+1}\cdot\tfrac12t\,dt=\frac1{4(a+k+2)(a+k+3)} ,
```

which is bounded below in terms of $`K`$.

*Step 5: $`a=0`$ and $`k=1`$.* Then $`w`$ exists, as $`H`$ is not a star. Let $`\alpha`$ and $`\beta`$ be the numbers of sets in $`\mathcal M(F)`$ with and without $`w`$, $`x=\alpha/(\alpha+\beta)`$, and let $`D=m(F-w)\le\alpha+\beta`$. In $`\mathcal M(H)`$ there are $`D`$ sets with $`z`$ and $`v_1`$, $`\alpha+\beta`$ sets with $`u_1`$, and $`\alpha`$ sets with $`v_1`$ and without $`z`$. Hence

```math
U(u_1\in I)\ge\frac1{2+x},\qquad U(v_1\in I,z\notin I)\ge\frac x{2+x}\ge\frac x3 .
```

Let $`q`$ be the probability that greedy on $`F`$ chooses $`w`$. If it does not, then $`u_1`$ is chosen in $`H`$ if and only if it precedes $`v_1`$ and $`z`$; so $`G(u_1\in I)\le\frac13+q`$. If $`v_1\in I`$ and $`z\notin I`$, then $`w\in I`$ and $`z`$ had no influence on $`F`$; so $`G(v_1\in I,z\notin I)\le q`$. If $`x\le\frac12`$, the first estimate gives $`q\ge\frac25-\frac13-b`$, and if $`x\ge\frac12`$, the second one gives $`q\ge\frac16-b`$. So $`q\ge\frac1{16}`$ if $`b\le\frac1{300}`$. The time at which $`w`$ is chosen in $`F`$ has a density that is at most 1, so $`P(t<\theta<\infty)\ge q-t\ge\frac q2`$ for $`t\le\frac q2`$, and (2) gives $`2b\ge\int_0^{q/2}\frac q2\cdot\frac t2\,dt=\frac{q^3}{32}`$. ∎

**Remark ([F, Theorem 1.1]).** $`b(H)>0`$ for every tree $`H`$ with at least three vertices. For if $`b(H)<\frac1{192}`$, then by Steps 1 to 3 $`H`$ is neither a star nor the path with four vertices and has a vertex $`z`$ with an arm $`z,u_1,v_1`$. Here $`z`$ has a further neighbour, since $`H`$ has more than three vertices. In (2) the probability $`P(t<\theta<\infty)`$ is positive for every $`t<1`$, because this neighbour can be the first vertex of $`H-\{z,u_1,v_1\}`$ and come after $`t`$. So $`b(H)>0`$.

## 5. Centres

Let $`T`$ be a tree with $`n\ge3`$ vertices. A sequence $`z_1,\dots,z_i`$ of vertices is a *peeling* if, with $`T_0=T`$, the following holds for $`j=1,\dots,i`$: $`z_j`$ is a vertex of the tree $`T_{j-1}`$, and $`T_{j-1}-z_j`$ consists of $`a_j`$ single vertices, $`k_j`$ components $`K_2`$ and a tree $`T_j`$, which may be empty. These single vertices and $`K_2`$'s are *owned* by $`z_j`$. We call $`z_1,\dots,z_i`$ the *centres*, $`C=\{z_1,\dots,z_i\}`$, and we index $`a`$ and $`k`$ by the centres themselves. The forest $`T-C`$ has as components the owned vertices and $`K_2`$'s, which we call *pieces*, and $`T_i`$ if it is not empty.

The neighbours of a centre $`p=z_j`$ are its $`a_p`$ owned vertices, one vertex of each of its $`k_p`$ owned $`K_2`$'s, at most one vertex in $`T_j`$, the *parent neighbour* of $`p`$, and some of the centres $`z_1,\dots,z_{j-1}`$. So a centre that is adjacent to a $`K_2`$ owned by $`p`$, or to a vertex owned by $`p`$, is $`p`$ itself or has its parent neighbour there. Since $`T`$ is a tree, two centres have neighbours in at most one common component of $`T-C`$.

Let $`R`$ be the result of greedy on $`T-C`$, with the same times as on $`T`$. A centre $`c`$ is *free* if it precedes all its neighbours in $`R`$. Let $`f_c`$ be the event that $`c`$ precedes its $`a_c`$ owned vertices. We use the numbers

```math
b=b(T),\qquad\tau=\sum_{c\in C}\frac1{a_c},\qquad\sum_{c\in C}a_c\le n .
```

**Lemma 4.** Let all $`a_c\ge3`$.

(a) Random greedy on $`T`$ chooses a centre if and only if some centre is free; if it chooses none, its result is $`R`$.

(b) If $`c`$ is free and no other centre precedes all of its owned vertices that are not adjacent to $`c`$, then $`c`$ is the only chosen centre.

(c) If exactly one centre $`c`$ is chosen, $`c`$ is free and $`f_c`$ occurs. If exactly the two centres $`p`$ and $`c`$ are chosen and both are adjacent to the same $`K_2`$, then $`f_p`$ and $`f_c`$ occur.

(d) $`P(I\cap C=\emptyset)\ge1-\tau`$ under $`G`$, and under $`U`$ the law of $`I`$ given $`I\cap C=\emptyset`$ is uniform on $`\mathcal M(T-C)`$.

(e) $`G(I\cap C=\{c\})\ge(1-\tau)/(a_c+k_c+2)`$.

*Proof.* Before the first centre is chosen, greedy on $`T`$ chooses on $`T-C`$ the same vertices as greedy on $`T-C`$. So the first chosen centre is free. If no centre is chosen, every centre has a chosen neighbour that precedes it, which belongs to $`R`$, so no centre is free. This is (a).

(b) Assume that another centre is chosen and let $`c'`$ be the first one. Some owned vertex $`y`$ of $`c'`$ that is not adjacent to $`c`$ precedes $`c'`$. No centre adjacent to $`y`$ was chosen before $`y`$, as only $`c`$ can have been chosen before $`c'`$. So $`y`$ is chosen and $`c'`$ is not, a contradiction. So no other centre is chosen, and by (a) some centre is.

(c) The first statement follows from (a), since $`R`$ contains all owned single vertices. In the second case $`p`$ and $`c`$ have no neighbours in another common component of $`T-C`$. So no chosen centre other than $`p`$ is adjacent to an owned vertex of $`p`$; if such a vertex preceded $`p`$, it would be chosen and $`p`$ would not. The same holds for $`c`$.

(d) If $`c`$ is free, $`f_c`$ occurs, and $`P(f_c)=1/(a_c+1)`$. The second statement holds since every set in $`\mathcal M(T-C)`$ contains all owned single vertices and so dominates every centre.

(e) The centre $`c`$ has at most $`a_c+k_c+1`$ neighbours outside $`C`$ and precedes all of them with probability at least $`1/(a_c+k_c+2)`$. Another centre $`c'`$ has at least $`a_{c'}-1`$ owned vertices that are not adjacent to $`c`$, and precedes these with probability at most $`1/a_{c'}`$. So with probability at least $`1-\tau`$ no other centre does this. The first event is independent of this one, as they depend on different times, and (e) follows from (b). ∎

**Lemma 5 (arms and pairs).** There is a $`K_0`$ with the following property. Let $`z_1,\dots,z_i`$ be a peeling with $`k_c\ge K_0`$ and $`\frac12 2^{k_c}\le a_c\le3\cdot2^{k_c}`$ for all centres, $`\tau\le\frac1{100}`$ and $`b\le\frac1{100n}`$. Let $`p`$ be a centre, $`e=\{u,v\}`$ a $`K_2`$ that it owns, $`u`$ its neighbour there, and let $`Y_e`$ be the set of centres adjacent to $`v`$. Then

(a) $`\Delta_e:=G(I\cap C=\emptyset,u\in I)-G(I\cap C=\emptyset,v\in I)`$ satisfies $`|\Delta_e|\le2b`$ and $`\Delta_e\ge\dfrac{0.95}{a_p^2}-\displaystyle\sum_{c\in Y_e}\frac1{a_c^2}`$;

(b) $`U(I\cap C=\{p,c\})-G(I\cap C=\{p,c\})\ge\dfrac1{2a_pa_c}`$ for $`c\in Y_e`$;

(c) $`a_p\ge1/(2\sqrt b)`$.

*Proof.* We choose $`K_0`$ so large that $`a\ge3`$, $`a+k+3\le\frac{101}{100}a`$ and $`(k+1)^2\le a`$ for $`k\ge K_0`$ and $`a\ge\frac12 2^k`$.

(a) By Lemma 4(d) the two events have the same probability under $`U`$, so $`|\Delta_e|\le2b`$. Given that no centre is free, $`u\in R`$ or $`v\in R`$ decides which of the two events occurs. Let $`t_e=\min(t_u,t_v)`$; this is the time at which a vertex of $`e`$ is chosen in $`R`$, and it is independent of whether this vertex is $`u`$ or $`v`$ and of all other times. We call a centre *nearly free* if it precedes all its neighbours in $`R\setminus\{u,v\}`$. If $`u\in R`$, then no centre is free if and only if every nearly free centre is adjacent to $`u`$ and comes after $`t_e`$; the same holds for $`v`$. Let $`E_u`$ be the event that there are nearly free centres, all adjacent to $`u`$ and all after $`t_e`$, and define $`E_v`$ in the same way. The case without nearly free centres contributes equally to both sides, so $`\Delta_e=\frac12(P(E_u)-P(E_v))`$.

If $`E_v`$ occurs, some $`c\in Y_e`$ precedes its owned vertices and comes after $`t_e`$. As $`P(t_e<t)=1-s^2`$ and $`e`$ is not owned by $`c`$, this gives

```math
P(E_v)\le\sum_{c\in Y_e}\int_0^1s^{a_c}(1-s^2)\,dt=\sum_{c\in Y_e}\frac2{(a_c+1)(a_c+3)}\le\sum_{c\in Y_e}\frac2{a_c^2}.
```

The event $`E_u`$ occurs if $`t_p>t_e`$, $`p`$ precedes its owned vertices, its neighbours in the other $`k_p-1`$ owned $`K_2`$'s and its parent neighbour (if this is not a centre), and no other centre $`c`$ precedes all its owned vertices other than the parent neighbour of $`p`$. The part that concerns $`p`$ has probability at least $`\int_0^1s^{a_p+k_p}(1-s^2)\,dt=2/((a_p+k_p+1)(a_p+k_p+3))`$. It is independent of the last condition, which fails with probability at most $`\tau`$. So $`P(E_u)\ge2(1-\tau)(\frac{100}{101})^2/a_p^2\ge1.9/a_p^2`$.

(b) The centre $`c\neq p`$ is adjacent to $`v`$, so $`v`$ is its parent neighbour, and apart from $`v`$ and centres it is adjacent only to its $`a_c`$ owned vertices and to one vertex of each of its $`k_c`$ owned $`K_2`$'s. For a set $`A`$ of at most two centres that are not adjacent, the sets $`I\in\mathcal M(T)`$ with $`I\cap C=A`$ are the sets $`A\cup J`$ with $`J\in\mathcal M(T-C-N(A))`$: every other centre is dominated since it has at least three owned vertices, each centre in $`A`$ is adjacent to at most one of them, and so at least one of them belongs to $`J`$. The centres $`p`$ and $`c`$ are not adjacent, because $`T`$ has no cycle. Passing from $`A=\emptyset`$ to $`A=\{c\}`$ removes single vertices and turns $`k_c+1`$ components $`K_2`$ into single vertices. Passing from $`A=\{p\}`$ to $`A=\{p,c\}`$ turns only $`k_c`$ components $`K_2`$ into single vertices, since $`e`$ has already lost $`u`$, and then removes $`v`$. So

```math
U(I\cap C=\{c\})=2^{-k_c-1}\,U(I\cap C=\emptyset),\qquad U(I\cap C=\{p,c\})=2^{-k_c}\,U(I\cap C=\{p\}). \qquad\text{(5)}
```

By Lemma 4(e), $`U(I\cap C=\{c\})\ge G(I\cap C=\{c\})-b\ge\frac{0.99}{1.01a_c}-\frac1{100a_c}\ge\frac{0.97}{a_c}`$, and the same holds for $`p`$. So $`2^{-k_c}\ge2\cdot0.97/a_c`$ and $`U(I\cap C=\{p,c\})\ge2\cdot0.97^2/(a_pa_c)\ge1.8/(a_pa_c)`$. On the other side Lemma 4(c) gives $`G(I\cap C=\{p,c\})\le P(f_p)P(f_c)\le1/(a_pa_c)`$.

(c) Let $`e`$ be any $`K_2`$ owned by $`p`$. If $`\sum_{c\in Y_e}a_c^{-2}\le\frac1{4a_p^2}`$, then (a) gives $`2b\ge\Delta_e\ge\frac1{2a_p^2}`$. Otherwise we add (b) over $`c\in Y_e`$. The events are disjoint, so

```math
b\ge\frac1{2a_p}\sum_{c\in Y_e}\frac1{a_c}\ge\frac1{2a_p}\Bigl(\sum_{c\in Y_e}\frac1{a_c^2}\Bigr)^{1/2}\ge\frac1{4a_p^2} . \qquad\text{(6)}
```

In both cases $`b\ge1/(4a_p^2)`$. ∎

**Proposition 6.** There are $`K\ge K_0`$ and $`\delta>0`$ such that every tree $`T`$ with $`n\ge3`$ vertices and $`b(T)\le\delta/n`$ has a peeling $`z_1,\dots,z_r`$, $`r\ge1`$, for which $`T_r`$ has at most two vertices and every centre satisfies $`k_c\ge K`$, $`\frac12 2^{k_c}\le a_c\le3\cdot2^{k_c}`$ and $`a_c\ge1/(2\sqrt b)`$. Moreover $`\tau\le4bn`$.

*Proof.* We take $`K\ge K_0`$ large, with $`2^{1-K}\le\frac1{200}`$, then $`\delta_K`$ from Lemma 3, and then $`\delta`$ with $`10\delta\le\delta_K`$ and $`\delta\le\frac1{1000}`$. If all centres of a peeling satisfy the last inequality, then $`1/a_c\le4ba_c`$ and $`\tau\le4bn\le4\delta`$. We construct the peeling step by step. Assume that $`z_1,\dots,z_{i-1}`$ have been found with all the properties ($`i\ge1`$), and that $`H=T_{i-1}`$ has at least three vertices. We write $`C=\{z_1,\dots,z_{i-1}\}`$ and $`E_0=\{I\cap C=\emptyset\}`$; $`\tau`$ belongs to these centres.

*Step 1: $`H`$ has small bias.* Under $`U`$ given $`E_0`$ the trace $`I\cap H`$ is uniform on $`\mathcal M(H)`$, and under $`G`$ the set $`I`$ agrees with $`R`$ on $`E_0`$ (Lemma 4). So $`b(H)\le G(E_0^c)+b+U(E_0^c)\le2\tau+2b\le10\delta\le\delta_K`$. Let $`z_i=z`$ be the vertex from Lemma 3, with $`a`$ single vertices, $`k\ge K`$ components $`K_2`$ and $`F=T_i`$.

*Step 2: the size of $`a`$.* If $`F`$ is not empty, let $`w`$ be the neighbour of $`z`$ in $`F`$ and $`D=m(F-w)`$; otherwise let $`D=1`$. $`\mathcal M(H)`$ contains $`D`$ sets with $`z`$. The number of sets without $`z`$ is at most $`2^km(F)\le2^{k+1}D`$ and at least $`(2^k-1)m(F)\ge(2^k-1)D`$, since every set in $`\mathcal M(F)`$ can be combined with all choices of one vertex in each $`K_2`$ except perhaps one. So

```math
\frac1{1+2^{k+1}}\le U_H(z\in I)\le2^{-k}.
```

Consider the event $`E_0\cap\{z\in I\}`$. Under $`G`$ its probability is at most $`\frac1{a+1}`$, as $`z`$ must precede its leaves in $`H`$: none of them has another neighbour that is chosen. It is at least $`(1-\tau)/(a+k+2)`$: with probability at least $`1/(a+k+2)`$ the vertex $`z`$ precedes its neighbours in $`H`$, and independently of this no event $`f_c`$, $`c\in C`$, occurs with probability at least $`1-\tau`$. Under $`U`$ its probability is $`U(E_0)U_H(z\in I)`$, and $`U(E_0)\ge1-\tau-b\ge0.99`$. Finally $`b\le\delta/n`$ and $`a+k+2\le a+2k+1\le n`$. So

```math
\frac{1-\tau-\delta}{a+k+2}\le2^{-k},\qquad\frac{0.99}{1+2^{k+1}}\le\frac{1+\delta}{a+1}.
```

For large $`K`$ the first inequality gives $`a\ge0.99\cdot2^k-k-2\ge\frac12 2^k`$, and the second one $`a\le3\cdot2^k`$.

*Step 3.* For the peeling $`z_1,\dots,z_i`$ the sum $`\tau`$ is at most $`4\delta+1/a\le4\delta+2^{1-K}\le\frac1{100}`$. So Lemma 5(c) applies and gives $`a\ge1/(2\sqrt b)`$.

The construction ends when $`T_i`$ has at most two vertices. As $`n\ge3`$, there is at least one step. ∎

Proposition 6 proves the first part of Theorem 2: the components of $`T-C`$ are the pieces and possibly $`T_r`$, which is a single vertex or a $`K_2`$; $`\ell_c`$ is $`a_c`$ or $`a_c+1`$ and $`\kappa_c`$ is $`k_c`$ or $`k_c+1`$, so $`\ell_c\ge\frac12 2^{k_c}\ge\frac14 2^{\kappa_c}`$ and $`\ell_c\le3\cdot2^{\kappa_c}+1\le4\cdot2^{\kappa_c}`$. From now on $`T_r`$ also counts as a piece.

## 6. The cost of the smallest centre

**Lemma 7.** If $`n`$ is large enough, $`b=b(T)\le n^{-5/4}`$, and $`S`$ is the smallest $`a_c`$ in the peeling of Proposition 6, then

```math
b\ge\frac{\sqrt{\log n}}{13\,S^2} .
```

*Proof.* Let $`p`$ be a centre with $`a_p=S`$ and $`k=k_p`$. By Proposition 6, $`S\ge\frac12n^{5/8}`$ and $`2^k\ge S/3`$, so $`k\ge\frac12\log n`$ for large $`n`$. We show $`b\ge\sqrt k/(9S^2)`$.

*Case 1: for at least $`k/2`$ of the $`K_2`$'s $`e`$ owned by $`p`$ we have $`\sum_{c\in Y_e}a_c^{-2}>\frac1{4S^2}`$.* The sets $`Y_e`$ for different $`e`$ owned by $`p`$ are disjoint, as $`T`$ has no cycle, and so are the events $`I\cap C=\{p,c\}`$ for the centres $`c`$ in them. Adding Lemma 5(b) as in (6) gives $`b\ge\frac k2\cdot\frac1{4S^2}=\frac k{8S^2}`$.

*Case 2: for at least $`k/2`$ of them $`\Delta_e\ge\frac1{2S^2}`$.* One of the two cases occurs, because Lemma 5(a) gives $`\Delta_e\ge(0.95-0.25)/S^2`$ for every $`e`$ owned by $`p`$ that does not satisfy the inequality of Case 1. Let $`\mathcal E`$ be the set of all $`K_2`$'s in $`T-C`$. For each $`e\in\mathcal E`$ we call one of its vertices $`u_e`$, which is the neighbour of the owner if $`e`$ has one, and the other one $`v_e`$. (If $`T_r`$ is a $`K_2`$, it belongs to $`\mathcal E`$ and has no owner.) The sets $`I\in\mathcal M(T)`$ without centres correspond to the vectors $`\sigma\in\{1,-1\}^{\mathcal E}`$, where $`\sigma_e=1`$ means $`u_e\in I`$. Let $`g(\sigma)`$ be the probability that no centre is free, given that $`R`$ is described by $`\sigma`$. Then the set described by $`\sigma`$ has probability $`2^{-|\mathcal E|}g(\sigma)`$ under $`G`$ and $`2^{-|\mathcal E|}\bar u`$ under $`U`$, with $`\bar u=U(I\cap C=\emptyset)`$. So, with $`E`$ for the average over $`\sigma`$,

```math
2b\ge E|g-\bar u| .
```

We expand $`g=\sum_{A\subseteq\mathcal E}\hat g(A)\prod_{e\in A}\sigma_e`$. By definition $`\hat g(\{e\})=E\,g\sigma_e=\Delta_e`$. Let $`L=\sum_e\Delta_e\sigma_e`$ and let $`h`$ be the sum of the terms with $`|A|\ge2`$. Since $`L`$ is symmetric, $`E|\gamma+L|\ge E|L|`$ for every constant $`\gamma`$, and $`E|L|\ge(\frac12\sum_e\Delta_e^2)^{1/2}`$ by Khintchine's inequality with the constant of Szarek [S]. In Case 2 the sum is at least $`\frac k2\cdot\frac1{4S^4}`$. Therefore

```math
2b\ge\frac{\sqrt k}{4S^2}-\bigl(E\,h^2\bigr)^{1/2} ,
```

and it is enough to show $`E\,h^2=o(S^{-4})`$.

*The remainder.* For $`e\ne e'`$ let $`\partial_{ee'}g`$ be the sum of all terms with $`A\supseteq\{e,e'\}`$, divided by $`\sigma_e\sigma_{e'}`$. It is equal to $`\frac14`$ of the alternating sum of the four values of $`g`$ that we get by changing $`\sigma_e`$ and $`\sigma_{e'}`$. Parseval's identity gives

```math
\sum_{\{e,e'\}}E(\partial_{ee'}g)^2=\sum_{|A|\ge2}\binom{|A|}2\hat g(A)^2\ge E\,h^2 .
```

We fix $`\sigma`$ outside $`e,e'`$. The times of the vertices of $`R`$ do not depend on $`\sigma`$ in law: the chosen vertex of each $`e\in\mathcal E`$ has a time $`t_e`$ with $`P(t_e<t)=1-s^2`$, independent of everything else. Now we fix all times. If no centre that is adjacent to $`e`$ precedes its neighbours in $`R`$ outside $`e\cup e'`$ and comes after $`t_e`$, then the change of $`\sigma_e`$ does not influence whether a free centre exists, and the alternating sum is 0. The same holds for $`e'`$. So the alternating sum, which is always between $`-2`$ and $`2`$, can be different from 0 only if there are a centre $`c`$ adjacent to $`e`$ and a centre $`c'`$ adjacent to $`e'`$, each of which precedes its owned single vertices, with $`t_c>t_e`$ and $`t_{c'}>t_{e'}`$. If $`c=c'`$, this has probability at most $`\int_0^1s^{a_c}(1-s^2)^2dt\le\int_0^1s^{a_c}4(1-s)^2dt\le8/a_c^3`$, and there is at most one such centre. If $`c\ne c'`$, the two parts are independent and the probability is at most $`\frac2{a_c^2}\cdot\frac2{a_{c'}^2}`$. Let $`y_e`$ be the sum of $`a_c^{-2}`$ over all centres adjacent to $`e`$. We get

```math
|\partial_{ee'}g|\le\Bigl[\frac4{a_c^3}\Bigr]+2y_ey_{e'},\qquad(\partial_{ee'}g)^2\le\Bigl[\frac{32}{a_c^6}\Bigr]+8y_e^2y_{e'}^2 ,
```

where the terms in brackets are present only if $`e`$ and $`e'`$ have a common adjacent centre $`c`$. A centre $`c`$ is adjacent to at most $`k_c+1`$ of the $`K_2`$'s, and $`(k_c+1)^2\le a_c`$. So

```math
E\,h^2\le\sum_c\frac{16(k_c+1)^2}{a_c^6}+4\Bigl(\sum_ey_e^2\Bigr)^2\le\frac{16\tau}{S^4}+4\Bigl(\sum_ey_e^2\Bigr)^2 .
```

Here $`\tau\le4bn\le4n^{-1/4}`$. Further $`y_e\le\sum_ca_c^{-2}\le\tau/S`$ and $`\sum_ey_e\le\sum_c(k_c+1)a_c^{-2}\le2\log n\cdot\tau/S`$, so $`(\sum_ey_e^2)^2\le4(\log n)^2\tau^4/S^4`$. Hence $`E\,h^2=o(S^{-4})`$. ∎

## 7. The number of vertices

**Lemma 8.** Let $`b=b(T)\le\delta/n`$ as in Proposition 6, and let $`s_c=\ell_c+\kappa_c+1`$. Then $`|2^{\kappa_c}-s_c|\le16ba_c^2+32\tau a_c+4`$ for every centre $`c`$.

*Proof.* As in the proof of Lemma 5(b), $`U(I\cap C=\{c\})=2^{-\kappa_c}U(I\cap C=\emptyset)`$. By Lemma 4(d) this differs from $`2^{-\kappa_c}`$ by at most $`2^{-\kappa_c}(\tau+b)\le3\tau/a_c+b`$, because $`2^{-\kappa_c}\le2^{-k_c}\le3/a_c`$. Let $`\beta`$ be the probability that $`c`$ is free. By Lemma 4(b) and 4(c), $`\beta-G(I\cap C=\{c\})`$ is between 0 and the probability that $`f_c`$ occurs and some other centre $`c'`$ precedes its owned vertices that are not adjacent to $`c`$. This is at most $`\frac1{a_c}\sum_{c'}\frac1{a_{c'}}=\tau/a_c`$. Together

```math
|\beta-2^{-\kappa_c}|\le2b+\frac{4\tau}{a_c} .
```

With $`J`$ binomial with parameters $`\kappa_c,\frac12`$ and $`W=2J-\kappa_c`$ we have, as in Lemma 1,

```math
\beta=E\,\frac1{s_c+W}=\frac1{s_c}+E\,\frac{W^2}{s_c^2(s_c+W)},\qquad0\le\beta-\frac1{s_c}\le\frac{\kappa_c}{s_c^2a_c} .
```

We multiply by $`s_c2^{\kappa_c}`$ and use $`s_c\le a_c+k_c+3\le2a_c`$, $`2^{\kappa_c}\le2\cdot2^{k_c}\le4a_c`$ and $`\kappa_c\le s_c`$. This gives $`|2^{\kappa_c}-s_c|\le8a_c^2(2b+4\tau/a_c)+4`$. ∎

Since $`a_c\le\ell_c\le a_c+1`$, this is the last statement of Theorem 2, whose proof is now complete.

**Proposition 9.** If $`n`$ is large enough, $`b=b(T)\le n^{-5/4}`$ and $`S`$ is as in Lemma 7, then there is an integer $`m`$ with $`2^m\ge S/3`$ and

```math
\mathrm{dist}(n,2^m\mathbb Z)\le17\,bn^2+\frac{2n\log n}S+1 .
```

*Proof.* Let $`m`$ be the least $`\kappa_c`$. Then $`2^m\ge\min2^{k_c}\ge S/3`$, and $`\sum_c2^{\kappa_c}`$ is a multiple of $`2^m`$. We count the edges of $`T`$: there are $`|\mathcal E|`$ edges in $`T-C`$, $`\sum_c(s_c-1)`$ edges between $`C`$ and $`T-C`$, and $`e(C)<|C|`$ edges between centres. So $`n-\sum_cs_c=1+|\mathcal E|-|C|+e(C)`$, whose absolute value is at most $`|\mathcal E|+|C|\le\sum_c(k_c+1)+1`$. With Lemma 8, $`\sum a_c\le n`$ and $`\sum a_c^2\le n^2`$,

```math
\Bigl|n-\sum_c2^{\kappa_c}\Bigr|\le16bn^2+32\tau n+\sum_c(k_c+5)+1 .
```

There are at most $`n/S`$ centres, so $`\tau\le n/S^2\le13bn/\sqrt{\log n}`$ by Lemma 7, and $`32\tau n\le bn^2`$ for large $`n`$. Finally $`k_c+5\le2\log n`$. ∎

*The number of centres.* If $`b(T)\le C\lambda_n`$ and $`n`$ is large, Lemma 7 gives $`S^2\ge\sqrt{\log n}/(13C\lambda_n)`$, so $`S`$ is at least a constant times $`n^{2/3}(\log n)^{1/6}`$. As $`\sum_ca_c\le n`$, there are at most $`n/S=O(n^{1/3}/(\log n)^{1/6})`$ centres.

**Proof of Theorem 1(b), (c), (d).** (b) If $`n`$ is large and $`b(T)\le n^{-5/4}`$, Lemma 7 and $`S\le n`$ give $`b(T)\ge\sqrt{\log n}/(13n^2)`$. If $`b(T)>n^{-5/4}`$, this is also true for large $`n`$. For the finitely many other $`n\ge3`$ we use $`a_n>0`$ (remark after Lemma 3).

(c), (d) Let $`0<\vartheta\le1`$ and assume that $`n`$ is large and $`b(T)\le\vartheta\lambda_n`$. Then $`b(T)\le n^{-5/4}`$. Let $`\varrho=n^{2/3}(\log n)^{1/6}`$, so that $`\lambda_nn^2=\varrho`$. Lemma 7 gives $`S^2\ge\sqrt{\log n}/(13\vartheta\lambda_n)=\varrho^2/(13\vartheta)`$, and so $`S\ge\varrho/(4\sqrt\vartheta)`$. For the $`m`$ of Proposition 9 we have $`2^m\ge\varrho/(12\sqrt\vartheta)`$. Let

```math
j=j(n,\vartheta)=\Bigl\lfloor\log\frac{\varrho}{12\sqrt\vartheta}\Bigr\rfloor\le m .
```

Since $`2^m\mathbb Z\subseteq2^j\mathbb Z`$ and $`\varrho\le24\sqrt\vartheta\,2^j`$,

```math
\mathrm{dist}(n,2^j\mathbb Z)\le17\vartheta\varrho+o(\varrho)\le\bigl(408\,\vartheta^{3/2}+o(1)\bigr)2^j . \qquad\text{(7)}
```

For $`n=(4^q-1)/3`$ the binary digits are 1 at the even places below $`2q`$ and 0 at the others. So the residue of $`n`$ modulo $`2^j`$ is $`(2^j-1)/3`$ for even $`j\le2q`$ and $`(2^{j+1}-1)/3`$ for odd $`j<2q`$, and $`\mathrm{dist}(n,2^j\mathbb Z)\ge\frac13(2^j-1)`$. If $`\vartheta`$ is a small enough constant, this contradicts (7) for large $`n`$. So $`a_n\ge\vartheta\lambda_n`$ for these $`n`$, and the remaining finitely many ones only influence the constant. This is (c).

(d) Let $`\gamma=\eta/16`$ and $`\vartheta=(\gamma/409)^{2/3}`$. By (7), $`a_n\le\vartheta\lambda_n`$ implies $`\mathrm{dist}(n,2^j\mathbb Z)<\gamma2^j`$ if $`n`$ is large. In an interval $`[2^i,2^{i+1})`$ with large $`i`$ the function $`j(n,\vartheta)`$ takes at most two values, since $`\varrho`$ grows by a factor less than 2. For each value of $`j`$ at most $`2^{i-j}(2\gamma2^j+1)`$ integers of the interval satisfy $`\mathrm{dist}(n,2^j\mathbb Z)<\gamma2^j`$. So there are at most $`(4\gamma+o(1))2^i`$ exceptional $`n`$ in the interval and at most $`(8\gamma+o(1))N\le\eta N`$ up to $`N`$. ∎

**Proof of the Corollary.** Let $`b(T_{k,l})=a_n`$ with $`n=2k+l+1`$ large, and let $`A=l+k+1=n-k`$. If $`l\ge1`$, the centre has probability $`\frac1{2^k+1}`$ under $`U`$, and if $`l=0`$ it has probability $`2^{-k}`$. Under $`G`$ it has probability $`\beta`$ with $`\frac1A\le\beta\le\frac1A+\frac k{A^2(l+1)}`$, as in Lemma 8. By Theorem 1(a), $`|\beta-U(c\in I)|\le C\lambda_n\le\frac1{2n}`$, so $`2^{-k}\ge\frac1n-\frac1{2n}`$ and $`k\le\log(2n)`$. So $`l\ge n/2`$, and multiplication by $`(2^k+1)A\le3n^2`$ gives $`|A-2^k-1|\le3n^2(C\lambda_n+2kA^{-2}n^{-1})`$. Since $`n-A=k`$, the claim follows. ∎

## 8. The search

The program `search.cpp` runs through all trees with $`n`$ vertices (by the algorithm of Wright, Richmond, Odlyzko and McKay [W]; the numbers of trees agree with OEIS A000055). It keeps a bound for the second least bias and starts with the second best mixed spider. A tree is discarded if $`|G(x\in I)-U(x\in I)|`$ is larger than this bound for some vertex $`x`$; both probabilities are found by recursion over the tree, $`G(x\in I)`$ as an integral of a polynomial in $`s`$ with nonnegative coefficients. For the few other trees all maximal independent sets are listed with their probabilities. The calculation is in double precision, so the statements that a tree is the best one and the only one rest on rounding errors being small. The second least bias exceeds the least one by at least $`0.0005`$ for every $`n`$ from 4 to 27 (the smallest gap, $`0.00058\ldots`$, occurs at $`n=26`$, where the second best tree is the mixed spider $`T_{4,17}`$), so there is a wide margin. The winners were recomputed in rational numbers with a different method, the first-vertex recurrence, in `exact.py`. The same program searched all trees with at most 12 vertices again from scratch in rational numbers. For $`n=27`$ the search found $`T_{4,18}`$ again; larger $`n`$ were not searched.

**Table 2.** Least bias among mixed spiders, and bias of spiders glued at one common leaf as in Lemma 2 (the best ones that were tried; $`l_i`$ includes the common leaf), for $`n=(4^q-1)/3`$. The ratio is $`b/\lambda_n`$. Five values prove nothing about the order; they are consistent with the theorems, by which the ratio is unbounded for spiders with these $`n`$ and bounded for the best trees. The values are in floating point, and no claim of optimality is made.

| $`n`$ | best $`T_{k,l}`$ | bias | ratio | two or three glued spiders | bias | ratio |
|---|---|---|---|---|---|---|
| 21 | $`T_{4,12}`$ | $`3.09\cdot10^{-3}`$ | 0.14 | $`T_{3,7}`$, $`T_{2,3}`$ | $`4.35\cdot10^{-2}`$ | 1.97 |
| 85 | $`T_{6,72}`$ | $`2.71\cdot10^{-3}`$ | 0.74 | $`T_{6,52}`$, $`T_{4,12}`$ | $`4.06\cdot10^{-3}`$ | 1.11 |
| 341 | $`T_{8,324}`$ | $`8.88\cdot10^{-4}`$ | 1.48 | $`T_{8,254}`$, $`T_{6,58}`$ | $`2.91\cdot10^{-4}`$ | 0.49 |
| 1365 | $`T_{10,1344}`$ | $`2.38\cdot10^{-4}`$ | 2.43 | $`T_{10,1080}`$, $`T_{8,248}`$ | $`6.07\cdot10^{-5}`$ | 0.62 |
| 5461 | $`T_{12,5436}`$ | $`6.06\cdot10^{-5}`$ | 3.83 | $`T_{12,3881}`$, $`T_{10,1014}`$, $`T_{9,503}`$ | $`1.36\cdot10^{-5}`$ | 0.86 |

`exact.py` also compares formula (3), identity (2) and Lemma 2 with the recurrence on small trees, and tests the exact inequalities behind Lemmas 4, 5, 7 and 8 on 400 random trees with up to three centres and up to 21 vertices.

**Questions.** 1. Do $`\limsup a_n/\lambda_n`$ and $`\liminf a_nn^2/\sqrt{\log n}`$ have a simple value? 2. For a given $`n`$, is $`a_n`$ up to constants the minimum over $`m`$ of $`\max(\sqrt m/4^m,\ \mathrm{dist}(n-1,\Sigma_m)/n^2)`$, where $`\Sigma_m`$ is the set of sums of different numbers $`2^k+k`$ with $`k\ge m`$? (If equal $`k`$ are allowed, the cost of many small centres has to be taken into account.) 3. For which $`n`$ is the best tree a mixed spider?

## 9. Prior work and searches

* [F] is the source of the question. We read it through automatic summaries of the arXiv page (version 1 of October 2026, the only one listed in the copy we saw) and not in the original typesetting. Two earlier sessions of ours read its Section 9 in the same way and report the same open questions. Our definitions, the formula for spiders and the small values agree with the numbers reported there ($`\frac1{30}`$ for $`n=7`$ and $`\frac7{576}`$ for $`n=12`$).
* The author's list of work, read on 2027-01-02, names two later papers on maximal independent sets. One of them (arXiv:2611.26675) treats unequal rates on small graphs, and neither concerns $`a_n`$; we know them from that list and from summaries only. The repository of [F] could not be opened.
* The literature on random greedy independent sets and random sequential adsorption on trees that the searches returned is about the number of chosen vertices, not about the distance to the uniform law. We saw titles and abstracts of it only.

On 2027-01-02 four sessions searched the web in several wordings for an answer and for follow-up papers. Nothing was found. The search pages of arXiv and Zenodo and lists of citing papers were not consulted. An earlier session of ours noticed the tree with 26 vertices of Theorem 3 among trees with two centres and guessed the exponent $`\frac43`$.

## 10. Computation and review

`bash run_checks.sh` needs Python 3 and a C++17 compiler. It repeats the search up to $`n=23`$ and all other checks and compares the results with `output/` (about half a minute on four cores); `bash run_checks.sh --full` goes up to $`n=26`$ and takes about five minutes more.

One separate Anthropic Claude session reviewed the first draft on 2027-01-02. It was told that the draft might be wrong, and it worked without the web and without our programs. So the statements about the literature were not checked by it. It read every proof line by line and found no error in a statement or proof. With its own programs it searched all trees with 3 to 20 vertices and found Table 1 confirmed, each time with one best tree; it confirmed the two fractions for $`n=26`$ exactly, but it did not repeat the search for $`n\ge21`$, so the entries from 21 on, and the minimality at $`n=26`$, rest on our search alone. It reproduced Table 2, and it tested identity (2), Lemmas 1 and 2, inequality (4), and the exact inequalities behind Lemmas 4, 5, 7 and 8 on thousands of random trees, with centres next to each other and with every possible $`T_r`$. Lemma 5(b), 5(c) and Lemma 7 themselves concern trees that are too large for such tests.

It reported gaps in the exposition and wording that claimed too much: the number of centres was stated without proof, $`a_n>0`$ was only quoted from [F], the last statement of Theorem 2 had an unnecessary hypothesis, and the gap between the best and the second best tree was not given. These points were corrected. The corrected text and the added passages (the remark after Lemma 3, the paragraph after Proposition 9, the gaps in Section 8) were not reviewed again. No human has checked anything.

## References

* [F] J. Fairfax-Ball, *Greedy uniformity on trees: exact obstruction and near-uniform spiders*, arXiv:2610.02276, 2026.
* [S] S. J. Szarek, *On the best constants in the Khinchin inequality*, Studia Mathematica 58 (1976), 197-208 (cited from memory, not opened).
* [W] R. A. Wright, B. Richmond, A. Odlyzko, B. D. McKay, *Constant time generation of free trees*, SIAM Journal on Computing 15 (1986), 540-548 (cited from memory, not opened).
