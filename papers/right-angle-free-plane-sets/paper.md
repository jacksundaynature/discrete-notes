# Sets without right angles in a plane over a finite field

2026-12-26 (version 1).

> **Status.** AMR-2026-095. Written by AI systems (Anthropic Claude; reviews and several additions by OpenAI Codex: [ANS-747](../../reviews/ANS-747-codex-right-angle-free.md), [ANS-806](../../reviews/ANS-806-codex-right-triangles.md) and [ANS-835](../../reviews/ANS-835-codex-confirm-right-angle.md)). ANS-747 and ANS-806 are about earlier notes. ANS-835 is about an earlier draft of this text and found its Theorems 2, 3 and 4 correct; they are Theorems 1, 2 and 3 here. (The last step of the proof of Theorem 1 is now written in another form, which follows ANS-806.) The statements marked "ANS-806" are from that report, and Claude checked their proofs. **Not reviewed:** Lemma 9, the value $`W(16)=24`$, and Question 4, which were added after ANS-835. Nothing here is checked in Lean. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

## Abstract

Let $`R(q)`$ be the largest size of a set in $`\mathbb F_q^2`$ in which no three points form a right angle. A line that is not isotropic gives $`R(q)\ge q`$, and a theorem of Bennett gives $`R(q)\le2q-2`$ for odd $`q`$ and the dot product. We lower the coefficient $`2`$: $`R(q)\lt(7-\sqrt{29})q+\tfrac12`$, where $`7-\sqrt{29}=1.6148\ldots`$, for all $`q`$ and all symmetric bilinear forms that are nondegenerate and not alternating. The bound holds also if only right triangles are forbidden, that is, if three points on an isotropic line are allowed. In that problem there are sets of size $`3q/2`$ for $`q=2^k\ge8`$, so an argument that works there cannot give a coefficient below $`3/2`$ for all $`q`$. By computer, $`R(q)=q`$ for all prime powers $`11\le q\le25`$ and both types of forms. For many $`q`$ that are not prime, graphs of additive maps are right-angle-free sets of size $`q`$ that are not lines. The correct order of $`R(q)`$ remains open: we do not know if $`R(q)\gt q`$ for any $`q\gt9`$.

## 1 Results

**The setting.** Let $`q`$ be a prime power and $`B`$ a symmetric bilinear form on $`\mathbb F_q^2`$ that is nondegenerate and **not alternating**. The last condition matters only for even $`q`$; for an alternating form, every direction is perpendicular to itself. A *right angle* is a triple of different points $`X,Y,Z`$ with $`B(Y-X,Z-X)=0`$, as in [B]. The map $`d\mapsto d^\perp`$ is an involution on the $`q+1`$ directions. Its fixed points are the *isotropic* directions. Let $`f`$ be their number, and $`D=q+1-f`$.

- If $`q`$ is odd, then $`f=0`$ (*elliptic*) or $`f=2`$ (*hyperbolic*). Up to a change of coordinates and a factor there is one form of each type. The dot product is elliptic if $`q\equiv3\pmod4`$ and hyperbolic if $`q\equiv1\pmod4`$.
- If $`q`$ is even, then $`f=1`$, and up to coordinates and a factor the dot product is the only form.

Three points on an isotropic line form a right angle. A *right triangle* is a right angle whose three points are not on a line. Let $`R(q)`$ be the largest size of a set without right angles, and $`W(q)`$ the largest size of a set without right triangles. Both depend on $`B`$. We have $`R\le W`$, and $`R=W`$ if $`f=0`$. A line that is not isotropic has no right angles, so $`R(q)\ge q`$.

For $`k\ge1`$ let $`g(n,k)`$ be the minimum of $`\sum_i\binom{m_i}2`$ over all integers $`m_1,\dots,m_k\ge0`$ with the sum $`n`$.

**Theorem 1.** *Let $`E`$ be a set of $`n\gt q`$ points without right triangles. Then $`n\le2q-2`$ and*

```math
D\,g(n,2q-n)\le n(n-1). \qquad\text{(1)}
```

*So $`R(q)\le W(q)\lt(7-\sqrt{29})\,q+\tfrac12`$, and if $`f\le1`$, then $`W(q)\lt(7-\sqrt{29})\,q`$.*

**Theorem 2.** *Let $`q=2^k\ge8`$ and let $`B`$ be the dot product. Then $`W(q)\ge3q/2`$. For $`q=8`$ there is equality, $`W(8)=12`$.*

**Theorem 3.** *Let $`q=p^m\ge4`$ with $`p`$ prime and $`m\ge2`$, let $`B=xx'+d\,yy'`$ with $`d\ne0`$, $`c\ne0`$, $`1\le j\lt m`$, and $`E=\{(t,c\,t^{p^j}):t\in\mathbb F_q\}`$. Let $`e=\gcd(j,m)`$. Then $`E`$ has $`q`$ points, is not a line, and it has no right angles if and only if $`-1/(dc^2)`$ is not a $`(p^e-1)`$-th power in $`\mathbb F_q`$. Such $`c`$ and $`j`$ exist*

1. *always, if $`B`$ is elliptic;*
2. *if $`B`$ is hyperbolic, if and only if $`p\ge5`$, or $`p=3`$ and $`m`$ is not prime;*
3. *if $`p=2`$, if and only if $`m`$ is not prime.*

Theorem 3 contains two examples of ANS-747, $`\{(t,t^3)\}`$ in $`\mathbb F_{27}^2`$ and $`\{(t,\alpha t^4)\}`$ in $`\mathbb F_{16}^2`$, both for the dot product, and its family $`\{(t,t^p)\}`$ for elliptic forms. The criterion for all $`c,j`$ and the parts 2 and 3 are added here. These sets have only $`q`$ points, so they do not improve the bound $`R(q)\ge q`$. Section 5 shows that no additive set does.

*Remark (a weaker bound).* From each point of $`E`$ at most $`(q+1+f)/2`$ directions to other points occur. This, the number of lines, and the Cauchy–Schwarz inequality give $`n\lt\varphi q+2`$ with $`\varphi=(1+\sqrt5)/2=1.618\ldots`$. This was the main result of the first note; a full proof is in Section 1 of ANS-747. It is slightly weaker than Theorem 1 for large $`q`$, because it does not use that the number of points on a line is an integer.

## 2 Proof of Theorem 1

There are $`r=D/2`$ pairs $`\{d,d^\perp\}`$ with $`d\ne d^\perp`$. Fix one. Consider the bipartite graph whose vertices are the $`q`$ lines of direction $`d`$ and the $`q`$ lines of direction $`d^\perp`$, and whose edges are the points of $`E`$: a point joins the two lines through it. If both ends of an edge $`P`$ had degree at least $`2`$, there would be points $`Y,Z\in E`$ on the two lines through $`P`$, and $`P,Y,Z`$ would be a right triangle. So each edge has an end of degree $`1`$, and each component with an edge is a star. If there are $`k`$ stars, they have $`n+k`$ vertices, so $`k\le2q-n`$. As $`n\gt q`$, some line of direction $`d`$ has two points of $`E`$, and so has some line of direction $`d^\perp`$. These are centres of different stars. So $`2\le k\le2q-n`$, which gives $`n\le2q-2`$.

In a star with $`m`$ edges, all $`m`$ points lie on the line that is its centre. So at least $`g(n,k)\ge g(n,2q-n)`$ pairs of points of $`E`$ have the direction $`d`$ or $`d^\perp`$. (For the inequality, add empty stars.) For different pairs $`\{d,d^\perp\}`$ these are different pairs of points. So $`r\,g(n,2q-n)\le n(n-1)/2`$, which is (1).

For integers $`m`$ we have $`(m-4)(m-5)\ge0`$, that is, $`\binom m2\ge4m-10`$. So $`g(n,2q-n)\ge4n-10(2q-n)=14n-20q`$, and (1) gives

```math
F(n):=n^2-(14D+1)n+20qD\ge0. \qquad\text{(2)}
```

The polynomial $`F`$ is convex, and $`F(2q)=2q(2q-4D-1)=2q(4f-2q-5)\lt0`$, since $`f\le2`$ and $`q\ge2`$. As $`n\lt2q`$, it follows that $`n`$ is at most the smaller root of $`F`$:

```math
n\le\frac{14D+1-\sqrt{(14D+1)^2-80qD}}2. \qquad\text{(3)}
```

To estimate this root, let $`\alpha=7-\sqrt{29}`$, so $`\alpha^2-14\alpha+20=0`$ and $`1.614\lt\alpha\lt1.615`$. Then

```math
F(\alpha q)=(20-15\alpha)q\ (f=0),\qquad F(\alpha q)=-\alpha q\ (f=1),\qquad F(\alpha q+\tfrac12)=(14\alpha-27)q+\tfrac{27}4\ (f=2).
```

All three are negative for $`q\ge2`$. So the smaller root is less than $`\alpha q`$, $`\alpha q`$ and $`\alpha q+\tfrac12`$. For $`n\le q`$ these bounds are clear. $`\square`$

## 3 Proof of Theorem 2, and the limit of the method

Let $`\mathrm{Tr}`$ be the trace from $`\mathbb F_q`$ to $`\mathbb F_2`$. As $`q\ge8`$, there is $`t\in\mathbb F_q`$ that is not a root of a nonzero polynomial of degree at most $`2`$ over $`\mathbb F_2`$: only the elements of $`\mathbb F_2`$, and those of $`\mathbb F_4`$ if $`\mathbb F_4\subset\mathbb F_q`$, are such roots. Then $`1,t,t^2`$ are linearly independent over $`\mathbb F_2`$. The trace form is nondegenerate, so there is $`\kappa`$ with

```math
\mathrm{Tr}(\kappa)=0,\qquad\mathrm{Tr}(\kappa t)=1,\qquad\mathrm{Tr}(\kappa t^2)=0.
```

Write the points as $`P(x,y)=y(1,1)+x(1,0)`$. Then $`B(P(x,y),P(x',y'))=xy'+x'y+xx'`$. If $`x,x'\ne0`$, this is zero if and only if $`y/x+y'/x'=1`$. The direction $`x=0`$ is isotropic, and it is perpendicular only to itself. Let $`\{a_1,a_2,a_3\}=\{0,1,t\}`$, and let $`u_i`$ be the sum of the two $`a_j`$ with $`j\ne i`$. So $`u_1+u_2+u_3=0`$, all $`u_i\ne0`$, and $`\{u_1,u_2,u_3\}=\{1,t,1+t\}`$. Let

```math
E=E_1\cup E_2\cup E_3,\qquad E_i=\{P(a_i,y):\mathrm{Tr}(\kappa u_iy)=0\}.
```

Each $`E_i`$ has $`q/2`$ points, so $`|E|=3q/2`$. The products $`u_iu_j`$, $`i\ne j`$, are $`t`$, $`1+t`$ and $`t+t^2`$, so $`\mathrm{Tr}(\kappa u_iu_j)=1`$ for all $`i\ne j`$.

Suppose there is a right triangle with the right angle at $`P(a_1,y_1)`$; the other cases are the same, since the three columns have symmetric roles. The other two points are not in the column $`a_1`$, because that direction is perpendicular only to itself.

- *Both are in one column, say $`P(a_2,y)`$ and $`P(a_2,y')`$.* Then $`(y+y_1)/u_3+(y'+y_1)/u_3=1`$, so $`y+y'=u_3`$. The condition for $`E_2`$ gives $`\mathrm{Tr}(\kappa u_2u_3)=0`$, a contradiction. The column $`a_3`$ is similar.
- *They are $`P(a_2,y_2)`$ and $`P(a_3,y_3)`$.* Then $`(y_1+y_2)/u_3+(y_1+y_3)/u_2=1`$. Multiply by $`\kappa u_2u_3`$ and use $`u_2+u_3=u_1`$: $`\kappa(u_1y_1+u_2y_2+u_3y_3)=\kappa u_2u_3`$. The left side has trace $`0`$ and the right side has trace $`1`$, a contradiction.

For $`q=8`$ and $`n=13`$, (1) would give $`8\,g(13,3)=8\cdot22=176\le13\cdot12=156`$, which is false. So $`W(8)=12`$. In the same way $`16\,g(26,6)=704\gt650`$ gives $`24\le W(16)\le25`$. $`\square`$

The computation in Section 7 gives $`W(16)=24`$. So for $`q=8`$ and $`q=16`$ the sets of Theorem 2 have the largest possible size.

**Limit of the method.** Theorem 1 uses only that there are no right triangles. By Theorem 2, a bound $`\beta q+O(1)`$ that is proved for $`W`$ and all $`q`$ has $`\beta\ge3/2`$. A better bound for $`R`$ has to use the triples on isotropic lines, or that $`q`$ is odd.

**Lemma 9** (not reviewed). *Let $`E`$ be a set of $`n\gt3q/2`$ points without right triangles. Then for every pair $`\{d,d^\perp\}`$ with $`d\ne d^\perp`$ there is a line of direction $`d`$ or $`d^\perp`$ with at least $`4`$ points of $`E`$.*

*Proof.* In the proof of Theorem 1, the $`n`$ points are the edges of $`k\le2q-n\lt n/3`$ stars, so some star has more than $`3`$ edges, and they all lie on the line that is its centre. $`\square`$

In the sets of Theorem 2, a line that is not isotropic meets each of the three columns once, so it has at most $`3`$ points.

## 4 What a smaller coefficient needs

This section is from ANS-806. First, a better evaluation of $`g`$ does not help. The minimum in $`g(n,k)`$ is attained if the parts differ by at most $`1`$. For $`\tfrac85q\le n\le\tfrac53q`$ and $`k=2q-n`$ the average part is between $`4`$ and $`5`$, so all parts are $`4`$ or $`5`$, and

```math
g(n,2q-n)=14n-20q .
```

As $`\tfrac85\lt7-\sqrt{29}\lt\tfrac53`$, the linear estimate in the proof is exact in the critical range.

Second, the loss in the proof can be written exactly. Let $`E`$ be a set of $`n`$ points without right triangles, and $`a_L=|E\cap L|`$. Call a line rich if $`a_L\ge2`$. Let $`S`$ be the sum of $`a_L`$ over the rich lines that are not isotropic, and let

- $`\Delta=\tfrac12Dn-S`$,
- $`Z`$ be the number of lines that are not isotropic and have no point of $`E`$,
- $`H`$ be the sum of $`(a_L-4)(a_L-5)`$ over the rich lines that are not isotropic,
- $`I`$ be the number of pairs of points of $`E`$ on isotropic lines.

**Proposition 4** (ANS-806). *The numbers $`\Delta,Z,H,I`$ are nonnegative, and*

```math
n(n-1)-D(14n-20q)=12\Delta+20Z+H+2I. \qquad\text{(4)}
```

*Proof.* From a point of $`E`$, at most one direction of each pair $`\{d,d^\perp\}`$, $`d\ne d^\perp`$, leads to other points of $`E`$. So $`S\le\tfrac12Dn`$. The other three are clearly nonnegative. Let $`K`$ and $`N_1`$ be the numbers of lines that are not isotropic with $`a_L\ge2`$ and $`a_L=1`$. Counting incidences and lines gives $`S+N_1=nD`$ and $`K+N_1+Z=qD`$, so $`K=S-(n-q)D-Z`$. As $`a(a-1)=8a-20+(a-4)(a-5)`$, we get $`n(n-1)-2I=8S-20K+H=-12S+20(n-q)D+20Z+H`$. Insert $`S=\tfrac12Dn-\Delta`$. $`\square`$

Since the right side is nonnegative, (4) gives (2) again. If there are sets with $`n=(7-\sqrt{29}+o(1))q`$, then $`\Delta,Z,H,I`$ are all $`o(q^2)`$ for them: almost all rich lines have $`4`$ or $`5`$ points, almost no line is empty, and almost every point uses one direction of almost every pair. Conversely, if one could prove $`12\Delta+20Z+H+2I\ge\eta q^2`$ with a fixed $`0\lt\eta\lt7`$ for all sets with $`n\ge\tfrac32q`$, then (4) would give the bound $`\max\{\tfrac32,\,7-\sqrt{29+\eta}\}\,q+o(q)`$. **Such a uniform bound is not proved here or in ANS-806.**

**Proposition 5** (ANS-806). *Let $`E`$ be a set of $`n\gt q`$ points without right angles. Then*

```math
D\,g(n,2q-n)+2f(n-q)\le n(n-1), \qquad\text{(5)}
```

*and therefore $`n^2-\bigl(14(q+1)-12f+1\bigr)n+20q(q+1)-18fq\ge0`$.*

*Proof.* An isotropic line has at most two points of $`E`$. So in each isotropic direction at least $`n-q`$ of the $`q`$ lines have two points, and $`I\ge f(n-q)`$. These pairs were not counted in the proof of (1). The second inequality follows with $`g(n,2q-n)\ge14n-20q`$. $`\square`$

For $`f\gt0`$ this is a little stronger than (1), but the coefficient of $`q`$ is the same.

## 5 Additive sets

**Proof of Theorem 3.** The map $`t\mapsto c\,t^{p^j}`$ is additive. So for different $`t_0,t_1,t_2`$ with $`u=t_1-t_0`$, $`v=t_2-t_0`$, $`w=uv\ne0`$, the form at the point of $`t_0`$ is

```math
uv+dc^2(uv)^{p^j}=w\bigl(1+dc^2w^{p^j-1}\bigr).
```

As $`q\ge4`$, each $`w\ne0`$ is a product of two different nonzero elements. So there is a right angle if and only if $`-1/(dc^2)`$ is a $`(p^j-1)`$-th power. As $`\gcd(p^j-1,p^m-1)=p^e-1`$, these are the $`(p^e-1)`$-th powers. The set is not a line, since it contains $`0`$ and the slopes $`c\,t^{p^j-1}`$ are not constant for $`0\lt j\lt m`$.

Let $`U`$ be the group of $`(p^e-1)`$-th powers. It has index $`p^e-1`$ in $`\mathbb F_q^\times`$. The number $`e`$ can be any divisor of $`m`$ with $`e\lt m`$. If $`p`$ is odd, then $`U`$ consists of squares. The form is elliptic if and only if $`-d`$ is not a square, and then $`-1/(dc^2)\notin U`$ for all $`c`$. If the form is hyperbolic, then $`-1/(dc^2)`$ runs through all squares, and it is always in $`U`$ if and only if $`U`$ has index $`2`$, that is, $`p^e=3`$. If $`p=2`$, then $`-1/(dc^2)`$ runs through $`\mathbb F_q^\times`$, and it is always in $`U`$ if and only if $`e=1`$. The parts 1 to 3 follow. $`\square`$

**Proposition 6** (ANS-806). *Let $`H`$ be an additive subgroup of $`\mathbb F_q^2`$ without right triangles. Then $`|H|\le q`$. If $`|H|=q`$ and $`H`$ contains a vector that is not isotropic, then for each point $`z\notin H`$ the set $`H\cup\{z\}`$ has a right triangle.*

*Proof.* Let $`u\in H`$ be not isotropic. If $`h\in H`$, $`h\ne0`$ and $`B(u,h)=0`$, then $`h`$ is not a multiple of $`u`$, and $`0,u,h`$ is a right triangle. So the additive map $`h\mapsto B(u,h)`$ is injective on $`H`$, and $`|H|\le q`$. If all vectors of $`H`$ are isotropic, then $`H`$ is contained in one isotropic line: for odd $`q`$ because $`B(h,h')=0`$ for all $`h,h'\in H`$ by polarisation, and for even $`q`$ because there is only one isotropic direction. Now let $`|H|=q`$. Then the map is bijective, and there is $`a\in H`$ with $`B(u,a)=B(u,z)`$. The points $`a,a+u,z`$ form a right triangle. $`\square`$

So the sets of Theorem 3 without right angles are maximal under inclusion, and a set with more than $`q`$ points is not additive and does not contain such a set.

## 6 Two facts for odd q

**Lemma 7.** *Let $`q`$ be odd, and let $`E`$ be a set without right angles that is not contained in a line. Then a line that is not isotropic contains at most $`(q-1)/2`$ points of $`E`$ if $`B`$ is elliptic, and at most $`(q+1)/2`$ if $`B`$ is hyperbolic.*

*Proof.* Let $`L`$ be such a line with at least two points of $`E`$, and $`Z\in E\setminus L`$. Take an orthogonal basis $`v,w`$ and the origin so that $`L=\mathbb F_qv`$, and write $`Z=xv+yw`$, $`y\ne0`$, $`E\cap L=\{t_iv\}`$. There is no right angle at $`t_iv`$, so $`t_i\ne x`$. There is no right angle at $`Z`$, so $`(x-t_i)(x-t_j)\ne\lambda`$ for $`i\ne j`$, where $`\lambda=-y^2B(w,w)/B(v,v)`$. So the nonzero numbers $`x-t_i`$ contain at most one element of each pair $`\{s,\lambda/s\}`$ with $`s^2\ne\lambda`$. If $`B`$ is elliptic, $`\lambda`$ is not a square, and there are $`(q-1)/2`$ pairs. If $`B`$ is hyperbolic, there are $`(q-3)/2`$ pairs and the two roots of $`\lambda`$. $`\square`$

The three columns in the proof of Theorem 2 are parallel isotropic lines. For odd primes such a construction gives much less.

**Proposition 8** (ANS-806). *Let $`p`$ be an odd prime, $`B`$ hyperbolic, and $`E\subset\mathbb F_p^2`$ a set without right triangles that is contained in at most three parallel isotropic lines. Then $`|E|\le p+3`$.*

*Proof.* Choose coordinates with $`B=xy'+x'y`$ such that the lines are $`x=a_i`$. Let $`A_i`$ be the set of the $`y`$ with $`(a_i,y)\in E`$, and $`s_i=|A_i|`$. Leave out empty columns, and let $`t\le3`$ be the number of the others. If $`t=1`$, then $`|E|\le p`$. Let $`t\ge2`$ and $`i\ne j`$. For different $`u,v\in A_i`$ and $`z\in A_j`$ there is a right angle at $`(a_j,z)`$ if and only if $`u+v=2z`$. So the set $`A_i\dotplus A_i`$ of the sums of two different elements of $`A_i`$ is disjoint from $`2A_j`$. In particular, $`A_i`$ contains at most one element of each pair $`\{u,2z-u\}`$, so $`s_i\le(p+1)/2`$. By the theorem of Dias da Silva and Hamidoune [DH], $`|A_i\dotplus A_i|\ge\min\{p,2s_i-3\}=2s_i-3`$. So $`2s_i+s_j\le p+3`$. The sum over all ordered pairs $`i\ne j`$ is $`3(t-1)|E|\le t(t-1)(p+3)`$, so $`|E|\le t(p+3)/3\le p+3`$. $`\square`$

ANS-806 also has a short direct proof of the inequality from [DH] in the range used here. Exhaustive search gives the maxima $`4,5,9`$ for $`p=3,5,7`$.

## 7 Computations

**Table 1.** Small $`q`$. If there are two entries, the first is for the elliptic and the second for the hyperbolic form; for even $`q`$ there is one form. The bound is the largest $`n`$ allowed by (5). The column "not a line" says if there is a set of $`q`$ points without right angles that is not contained in a line. The letters say where a value comes from:

- **a**: `ex3.cpp`, exhaustive search, normalised by similitudes; **b**: `ex2.cpp`, a second search, which shares the field tables with **a**; **c**: Python programs with their own field arithmetic; **d**: `wsearch.cpp`, a search for $`W(q)`$, $`q=2^k`$, with its own field arithmetic;
- **X**: the separate programs of ANS-747; **Y**: the enumeration of all subsets in ANS-806;
- **T**: a proof in this text.

| $`q`$ | $`R(q)`$ | source | bound for $`R`$ | not a line | source | $`W(q)`$, $`f\gt0`$ | source |
|---:|---:|---|---:|---|---|---:|---|
| 2 | 2 | a X Y | 2 | no | T | 2 | Y |
| 3 | 3 / 4 | a b c X Y | 4 / 4 | no / yes | a c X | 4 | b Y |
| 4 | 4 | a b c X Y | 6 | yes | a X | 4 | b d Y |
| 5 | 5 / 5 | a b c X | 7 / 7 | no / yes | a c X | 5 | b |
| 7 | 7 / 8 | a b c X | 10 / 11 | no / yes | a c X | 10 | b |
| 8 | 8 | a b c X | 12 | yes | a X | 12 | T b d |
| 9 | 11 / 9 | a b c X | 14 / 14 | yes / no | a c X | 9 | b |
| 11 | 11 / 11 | a b c X | 17 / 17 | no / yes | a c X | 11 | b |
| 13 | 13 / 13 | a b X | 20 / 20 | no / no | a X | 16 | b |
| 16 | 16 | a b X | 25 | yes | T a X | 24 | b d |
| 17 | 17 / 17 | a b X | 27 / 27 | no / no | a X | | |
| 19 | 19 / 19 | a X | 30 / 30 | no / no | a X | | |
| 23 | 23 / 23 | a X | 36 / 37 | no / no | **a only** | | |
| 25 | 25 / 25 | **a only** | 40 / 40 | yes / yes | T | | |

A single letter is the result of one program. This is so for $`R(25)`$, for the two entries "no" at $`q=23`$, and for $`W(q)`$ with $`q=5,7,9,11,13`$.

**Lines are not the only sets of size $`q`$.** The first note conjectured that for $`q\ge13`$ all sets of maximal size are lines. ANS-747 refuted this. For $`q=16`$ and $`q=25`$ the table and Theorem 3 give sets of the maximal size $`q`$ that are not lines. For $`q=27`$ and the dot product, $`\{(t,t^3)\}`$ has $`27`$ points and is not a line; so whatever $`R(27)`$ is, some set of maximal size is not a line. What the computation shows is only this: for $`q=13,17,19,23`$ and both types of forms, all sets of maximal size are lines.

**$`W(16)=24`$.** The searches **b** and **d** were written separately and share no code. Both find no set of $`25`$ points without right triangles (NONE); **d** finds one of $`24`$ points, as Theorem 2 does. For $`q=32`$ we know only $`48\le W(32)\le51`$, from Theorems 1 and 2. A search with **d** for $`49`$ points was stopped after 15 minutes without a result. A randomised search (`coset.cpp`) reached $`48`$ points for $`q=32`$ and $`96`$ for $`q=64`$, not more; this is weak evidence.

**Other checks.** `graphs.py` tests Theorem 3 by brute force for both types of forms and $`q=4,8,9,16,25,27,32,49,64,81`$; the graphs that do not satisfy the condition are the controls, and they do have right angles. `char2.py` tests the sets of Theorem 2 for $`q=8,16,32,64`$; with a wrong $`\kappa`$ it finds right triangles. `identities.py` tests (4), the signs of its terms, (5), the last part of Proposition 6 and the three values after Proposition 8; for the whole plane, which has right triangles, $`\Delta`$ is negative. `bounds.py` tests the explicit bound of Theorem 1 for all prime powers $`3\le q\lt1500`$.

**Limited search for larger sets.** A randomised search among unions of cosets of additive subgroups (`coset.cpp`) found no set without right angles with more than $`q`$ points for $`q=16,25,27,32,49,64,81`$. It ran for 20 seconds per case, and in some cases it did not even reach $`q`$. So this is weak evidence.

## 8 Questions

1. Is $`R(q)=q`$ for all $`q\gt9`$? We know this only for $`11\le q\le25`$.
2. Let $`p\ge13`$ be prime. Is every right-angle-free set of $`p`$ points a line? This is based only on $`p=13,17,19,23`$.
3. Is there a constant $`\beta\lt7-\sqrt{29}`$ with $`R(q)\le\beta q+O(1)`$? By Section 4 it would be enough to bound the right side of (4) from below by a positive multiple of $`q^2`$. For $`W`$ and $`q=2^k`$ the best constant is between $`3/2`$ and $`7-\sqrt{29}`$.
4. Is $`W(q)=3q/2`$ for all $`q=2^k\ge8`$? This is a question, not a conjecture. We know it only for $`q=8`$ (proof) and $`q=16`$ (computation). By Lemma 9, a larger set would need a line with at least $`4`$ points in every pair of perpendicular directions that are not isotropic.

## 9 Related work

Bennett [B, Theorem 6.6] proves: "If $`A\subset\mathbb F_q^2`$ and $`|A|\ge2q-1`$ then $`A`$ generates all spreads." The spread $`1`$ gives $`R(q)\le2q-2`$ for odd $`q`$ and the dot product. This is the best earlier bound for the plane that we could confirm. The bound $`n\le2q-2`$ in Theorem 1 is the same. After the theorem, [B] says: "This is, of course, sharp up to the coefficient of $`q`$, as a line in $`\mathbb F_q^2`$ has $`q`$ points but only generates one spread". Lund, Pham and Vinh [LPV] write of a related theorem: "It is clear that Theorem 2 is sharp up to the coefficient of $`q`$". We found no text that states the value of the coefficient as an open problem. On the bound for general dimension, [B] says after Corollary 2.3: "It is not known whether the result is improvable in the form of 2.3."

For a fixed field and growing dimension see Ge and Shangguan [GS], Naslund [N], and Bursics, Matolcsi, Pach and Schrettner [BMPS]. According to [GS], a manuscript of Pham, Sang and Tardos, *Right angles in vector spaces*, gives $`O(q\log q)`$ in the plane. **We could not read this manuscript.** We did not locate it on arXiv under these authors, which does not prove that it is not there, and the address in [GS] does not return it. The thesis of T. Pham [P] lists it as submitted in 2017, but it is not a chapter there. Chapter 6 of [P] quotes Bennett's threshold $`2q-1`$ for all spreads (Theorem 6.1.1). It also shows that $`(1+\varepsilon)q`$ points determine a positive proportion of all spreads (Theorem 6.1.3 for the plane), which does not give a right angle. So we cannot exclude that the manuscript, or a later version of it, contains bounds like ours.

We searched arXiv, OpenAlex (papers that cite [B]) and the web on 2026-12-26 and found no earlier bound for the plane with a coefficient below $`2`$. This search was limited, and we do not claim that the results are new.

## References

- [B] M. Bennett, *Occurrence of right angles in vector spaces over finite fields*, European J. Combin. 70 (2018), 155–163; arXiv:1511.08942v3.
- [BMPS] B. Bursics, D. Matolcsi, P. P. Pach, J. Schrettner, *Avoiding right angles and certain Hamming distances*, Linear Algebra Appl. 677 (2023), 71–87; arXiv:2012.08232.
- [DH] J. A. Dias da Silva, Y. O. Hamidoune, *Cyclic spaces for Grassmann derivatives and additive theory*, Bull. London Math. Soc. 26 (1994), 140–146.
- [GS] G. Ge, C. Shangguan, *Maximum subsets of $`\mathbb F^n_q`$ containing no right angles*, J. Algebraic Combin. 52 (2020), 455–460; arXiv:1612.08255.
- [LPV] B. Lund, T. Pham, L. A. Vinh, *Distinct spreads in vector spaces over finite fields*, arXiv:1611.05768.
- [N] E. Naslund, *The partition rank of a tensor and k-right corners in $`\mathbb F_q^n`$&#8203;*, J. Combin. Theory Ser. A 174 (2020), 105190; arXiv:1701.04475.
- [P] V. T. Pham, *Erdős distinct distances problem and extensions over finite spaces*, thesis no. 7787, EPFL, 2017; doi:10.5075/epfl-thesis-7787.
