# A concavity condition under which greedy-from-the-bottom trees minimize weighted Colless indices

2026-12-24 (version 1)

> **Status.** AMR-2026-030. A sequel to [AMR-2026-023](../equal-weights-colless/paper.md). Written by an AI system (Anthropic Claude), which also found the statement and the proof. A second AI system (OpenAI Codex, report [ANS-473](../../reviews/ANS-473-codex-treebal-weightsE.md)) reviewed the proof item by item in an earlier form, before this text was written, and found the theorem, its uniqueness part, the corollary and the three examples correct; it asked for a narrower description of what the program checks, which is included. A second report by the same system ([ANS-483](../../reviews/ANS-483-codex-treebal-E-paper.md)) compared this English text with the reviewed proof and with the Lean statements, reviewed the additions (the condition for $`n=5`$, the remark on minima, Section 5, Part 2 of the program), and reran the program as it was then, with output identical to the saved output. It found them correct and suggested one more assertion in the program, which is included. The theorem and the corollary are also proved in Lean 4 (Section 6); the second system read the Lean statements but did not run Lean. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 8 lists what was searched.

## Abstract

For a rooted binary tree let each inner vertex $`v`$ with $`a_v\ge b_v`$ leaves on its two sides and $`n_v=a_v+b_v`$ contribute $`(a_v-b_v) w(n_v)`$. The weight $`w=1`$ gives the Colless index. We prove that the "greedy from the bottom" (GFB) tree has the least total among all trees with $`n`$ leaves whenever $`w`$ is nonincreasing and $`(j-1) w(j)`$ is nondecreasing and concave on $`3\le j\le n`$. If $`n\ge5`$ and the concavity is strict, it is the only such tree. This contains the earlier result for positive mixtures of the weights $`1/(j-\theta)`$ with $`\theta\le1`$. None of the three hypotheses can be dropped, but they are not necessary. The proof reduces the theorem to the weights $`1/(\max(m,j)-1)`$.

## 1 The result

A *tree* is an unordered, unlabelled rooted binary tree shape. For an inner vertex $`v`$ let $`a_v\ge b_v`$ be the numbers of leaves below its two children; $`(a_v,b_v)`$ is the *split* of $`v`$, and $`n_v=a_v+b_v`$. For a real function $`w`$ on $`\lbrace3,\dots,n\rbrace`$ and a tree $`T`$ with $`n`$ leaves put

```math
C_w(T)=\sum_{v:\,n_v>2}(a_v-b_v)\,w(n_v).
```

**The GFB split.** Write $`n=2^k+r`$ with $`0\le r<2^k`$. The GFB split of $`n\ge2`$ is $`(2^{k-1}+r, 2^{k-1})`$ if $`r\le2^{k-1}`$ and $`(2^k,r)`$ if $`r\ge2^{k-1}`$; for $`r=2^{k-1}`$ the two agree. In the *GFB tree* every inner vertex has the GFB split. It is the tree obtained by repeatedly joining two smallest trees, starting from $`n`$ single leaves [CFHRW, Proposition 5].

**Theorem E (proof; also in Lean).** *Let $`n\ge3`$, let $`w`$ be a function on $`\lbrace3,\dots,n\rbrace`$, and put $`g(j)=(j-1) w(j)`$. Suppose that $`w`$ is nonincreasing and that $`g`$ is nondecreasing and concave on $`\lbrace3,\dots,n\rbrace`$. Then the GFB tree minimizes $`C_w`$ among the trees with $`n`$ leaves. If $`n\ge5`$ and $`2g(m)>g(m-1)+g(m+1)`$ for $`4\le m\le n-1`$, it is the only minimizer.*

**Corollary (proof; in Lean for the optimality and for the uniqueness with $`n\ge5`$).** *Let $`w\ge0`$ be nonincreasing on $`\lbrace3,4,\dots\rbrace`$, and let $`(j-1) w(j)`$ be concave there. Then the GFB tree minimizes $`C_w`$ for every number of leaves. If the concavity is strict, it is the only minimizer for every $`n`$.*

*Proof of the corollary.* A concave sequence on $`\lbrace3,4,\dots\rbrace`$ with a negative step decreases at least by this amount at every later step and becomes negative. So $`g\ge0`$ is nondecreasing, and Theorem E applies. For $`n=3`$ there is only one tree. For $`n=4`$ the GFB tree has $`C_w=0`$ and the other tree has $`C_w=w(3)+2w(4)\ge0`$. This is 0 only if $`w(3)=w(4)=0`$; then $`g\le0`$ after $`j=4`$ by concavity, so $`g=0`$ everywhere, and the concavity is not strict. $`\square`$

**Relation to the earlier theorem.** Theorem B of AMR-2026-023 states that the GFB tree is optimal for $`w(j)=\kappa+\int d\mu(\theta)/(j-\theta)`$ with $`\kappa\ge0`$ and a positive measure $`\mu`$ on $`(-\infty,1]`$. It is a special case: a constant $`\kappa`$ gives a linear $`g`$, and

```math
\frac{j-1}{j-\theta}=1-\frac{1-\theta}{j-\theta}
```

is nondecreasing and concave in $`j`$ for $`\theta\le1`$, strictly concave for $`\theta<1`$; the hypotheses are preserved by positive mixtures. They are also preserved by taking the minimum of two weights, because a minimum of concave functions is concave. For example $`w(j)=\min\lbrace\frac1{10},\frac1j\rbrace`$ satisfies them. It is not of the form in Theorem B: it is constant for $`3\le j\le10`$, which forces $`\mu=0`$, but it is not constant.

**The hypotheses cannot be dropped.** Each of the following weights violates exactly one of them.

- *Concavity.* $`w(j)=\max\lbrace\frac1j,\frac16\rbrace`$, $`n=13`$. The GFB tree has $`C_w=\frac{31}{30}`$, and a tree with root split $`(7,6)`$ has $`C_w=1`$. This example is from AMR-2026-023, Section 5.
- *$`g`$ nondecreasing.* $`n=5`$ and $`w(3),w(4),w(5)=1,\frac23,\frac14`$, so $`g=2,2,1`$. The GFB tree has root split $`(3,2)`$ and $`C_w=w(5)+w(3)=\frac54`$. The tree with root split $`(4,1)`$ and a balanced part has $`C_w=3w(5)=\frac34`$.
- *$`w`$ nonincreasing.* $`w(j)=\frac{j-2}{j-1}`$, so $`g(j)=j-2`$, and $`n=6`$. The GFB tree has root split $`(4,2)`$ and $`C_w=2w(6)=\frac85`$. The tree with root split $`(3,3)`$ has $`C_w=2w(3)=1`$.

**The hypotheses are not necessary.** For $`n=5`$ there are three trees, with $`C_w`$ equal to $`w(5)+w(3)`$ (the GFB tree), $`3w(5)`$, and $`3w(5)+2w(4)+w(3)`$. So for $`n=5`$ the GFB tree is optimal exactly if $`w(3)\le2w(5)`$ and $`w(4)+w(5)\ge0`$; the weight $`1,10,1`$ is an example that is not monotone. For each $`n`$ the weights for which the GFB tree is optimal form a convex cone. We do not know a simple description of the weights for which it is optimal for every $`n`$.

## 2 Reduction to one family of weights

For $`m\ge3`$ put

```math
q_m(j)=\frac1{\max(m,j)-1}=\min\Bigl\{\mu,\frac1{j-1}\Bigr\},\qquad \mu=\frac1{m-1}.
```

**Lemma 1.** *Let $`n\ge4`$. A weight $`w`$ on $`\lbrace3,\dots,n\rbrace`$ satisfies the hypotheses of Theorem E if and only if it is a combination of $`q_3,\dots,q_n`$ with nonnegative coefficients. The coefficients are*

```math
6\bigl(w(3)-w(4)\bigr)\ \text{for } q_3,\qquad (m-1)\,\delta_m\ \text{for } q_m\ (4\le m\le n-1),\qquad (n-1)\bigl(g(n)-g(n-1)\bigr)\ \text{for } q_n,
```

*where $`\delta_m=2g(m)-g(m-1)-g(m+1)`$.*

*Proof.* On $`\lbrace3,\dots,n\rbrace`$ we have $`q_3(j)=1/(j-1)`$ and $`(n-1) q_n(j)=1`$. Let $`c=3g(3)-2g(4)=6(w(3)-w(4))`$ and $`s=g(n)-g(n-1)`$. Then

```math
g(j)=c+s(j-1)+\sum_{m=4}^{n-1}\delta_m\min(j-1,\,m-1).
```

Indeed both sides have the same second differences and the same last difference $`s`$. At $`j=3`$ the right side is $`c+2\bigl(s+\sum\delta_m\bigr)=c+2\bigl(g(4)-g(3)\bigr)=g(3)`$. Division by $`j-1`$ gives the combination, since $`\min(j-1,m-1)/(j-1)=(m-1) q_m(j)`$. The hypotheses say that $`c`$, $`s`$ and all $`\delta_m`$ are nonnegative. Conversely each $`q_m`$ satisfies the hypotheses, and they are preserved by nonnegative combinations. $`\square`$

Fix $`m\ge3`$ and write $`q=q_m`$. For $`a,b\ge1`$ put $`h(a,b)=|a-b| q(a+b)`$ if $`(a,b)\ne(1,1)`$, and $`h(1,1)=0`$. Let $`f(n)`$ be the value $`C_q`$ of the GFB tree with $`n`$ leaves, so $`f(1)=f(2)=0`$ and $`f(n)=f(A)+f(P)+h(A,P)`$ for the GFB split $`(A,P)`$ of $`n`$. Put

```math
F(a,b)=f(a)+f(b)+h(a,b)-f(a+b).
```

**Proposition 2.** *For all $`m\ge3`$ and $`a,b\ge1`$ we have $`F(a,b)\ge0`$. If $`a+b=n\ge5`$, $`(a,b)`$ is not the GFB split of $`n`$ up to order, and $`m=n-1`$, then $`F(a,b)>0`$.*

*Proof of Theorem E from Proposition 2.* For $`n=3`$ there is only one tree. Let $`n\ge4`$. Adding $`F(a_v,b_v)`$ over the inner vertices of a tree $`T`$ gives $`C_q(T)-f(n)`$, because all other values of $`f`$ cancel. So the GFB tree minimizes $`C_{q_m}`$ for every $`m`$, and by Lemma 1 it minimizes $`C_w`$.

For the uniqueness let $`n\ge5`$ and all $`\delta_m>0`$, and let $`T`$ be different from the GFB tree. Then $`T`$ has a vertex with $`s\ge4`$ leaves whose split $`(a,b)`$ is not the GFB split. If $`s\ge5`$, then $`q_{s-1}`$ has the positive coefficient $`(s-2) \delta_{s-1}`$, and $`F(a,b)>0`$ for $`m=s-1`$. If $`s=4`$, the split is $`(3,1)`$. Then $`q_4`$ has the coefficient $`3\delta_4>0`$, and $`F(3,1)=q_4(3)+2q_4(4)>0`$. All other contributions are nonnegative. $`\square`$

## 3 Lemmas

In Sections 3 and 4 the number $`m\ge3`$ is fixed, except where a value of $`m`$ is named. The weight $`q`$ is positive and nonincreasing.

**(V1)** *$`2q(2D+b)\ge q(D+b)`$ for $`D,b\ge1`$, $`D+b\ge3`$,* because $`2D+b-1\le2(D+b-1)`$.

**(V2)** *For fixed $`A\ge1`$ the function $`(x-A) q(x+A)`$ is nondecreasing in $`x\ge A`$,* because $`(x-A)\mu`$ and $`(x-A)/(x+A-1)`$ are.

**Breakpoints.** The *margins* $`E`$ below are linear combinations of values $`q(j)`$ at a few sizes $`j_1<\dots<j_t`$. As a function of a real number $`\mu\ge0`$, such a margin is piecewise linear with breakpoints $`1/(j_i-1)`$. It is 0 at $`\mu=0`$ and constant for $`\mu\ge1/(j_1-1)`$. So $`E\ge0`$ holds for all $`m`$ if it holds for $`m=j_1,\dots,j_t`$, and likewise $`E>0`$. On a segment between two breakpoints it is enough to look at the two ends.

For $`m=j_1`$ all values are $`q(j)=1/(j-1)`$. This is the case $`\theta=1`$ of AMR-2026-023, and we take the following statements about margins from there, always for $`\theta=1`$:

- from Lemma (X) in its Section 3: $`E>0`$ in part (ii) for $`b\ge1`$, and in part (iii) for $`b\ge2`$;
- from the cases C2, C3 and C4 in its Section 4.2: the margins given there are nonnegative.

**(S)** *If $`1\le b<2^k`$, then $`F(2^k,b)\ge0`$. If moreover $`2b<2^k`$ and $`m=2^k+b-1`$, then $`F(2^k,b)>0`$.*

*Proof.* If $`2b\ge2^k`$, then $`(2^k,b)`$ is the GFB split and $`F=0`$. Let $`2b<2^k`$ and $`D=2^{k-1}`$. The GFB split of $`2D+b`$ is $`(D+b,D)`$, so $`f(2D+b)=f(D+b)+b q(2D+b)`$ and

```math
F(2D,b)-F(D,b)=h(2D,b)-h(D,b)-b\,q(2D+b)=(D-b)\bigl(2q(2D+b)-q(D+b)\bigr)\ge0
```

by (V1). Induction on $`k`$ gives $`F\ge0`$. For $`m=2D+b-1`$ the bracket is $`\frac2m-\frac1{m-1}>0`$. $`\square`$

**(X) The exchange lemma.** *Let $`1\le b<P`$ and $`T=A+P+b`$, and put*

```math
E=h(A,P)+h(A+P,b)-h(A,b)-h(A+b,P).
```

- *(i) If $`A\le b`$, then $`E>0`$.*
- *(ii) If $`b<A<P\le2A`$, then $`E>0`$.*
- *(iii) If $`P<A\le2P-1`$, then $`E>0`$ for $`m\ge A+P`$, and for $`b\ge2`$ also for all other $`m`$.*

*Proof.* The two terms of size $`T`$ give $`h(A+P,b)-h(A+b,P)=\min\lbrace2(P-b),2A\rbrace q(T)>0`$.

(i) $`h(A,P)\ge h(A,b)`$ by (V2).

(ii) The sizes are $`A+b<A+P<T`$. The case $`m=A+b`$ is quoted. For $`m=A+P`$ multiply $`E`$ by $`A+P-1`$ and put $`\beta=b/(T-1)`$, so that $`(A+P-1)/(T-1)=1-\beta`$. If $`P\le A+b`$, we get

```math
(P-A)-(A-b)+2(P-b)(1-\beta)=3P-b-2A-2(P-b)\beta>2(P-A)>0,
```

because $`\beta<\frac12`$. If $`P>A+b`$, we get

```math
(P-A)-(A-b)+2A(1-\beta)=P+b-2A\beta>P,
```

because $`2A<T-1`$. For $`m=T`$ all three values of $`q`$ are equal, and the same computation with $`\beta=0`$ applies.

(iii) The sizes are $`A+b<A+P<T`$, and the difference at the root is $`2(P-b) q(T)`$. For $`m=A+P`$ we get, with the same factor,

```math
(A-P)-(A-b)+2(P-b)(1-\beta)=(P-b)(1-2\beta)>0,
```

because $`2b<T-1`$. For $`m=T`$ the value is $`(P-b) \mu>0`$. So $`E>0`$ for all $`m\ge A+P`$. For $`b\ge2`$ the case $`m=A+b`$ is quoted. $`\square`$

**The digit formula.** Let $`J=2^j\le2^p`$ and $`J/2\le r\le J`$, $`r\ge1`$. Following the GFB splits we get

```math
f(2^p+r)=f(r)+(J-r)\,q(J+r)+r\sum_{K=2J,4J,\dots,2^p}q(K+r).
\qquad\text{(1)}
```

**(G1)** *Let $`a=2^p+r`$ with $`J=2^j\le2^{p-1}`$ and $`J/2\le r<J`$. If $`3\le m\le a+1`$ and $`F(r,1)\ge0`$, then $`F(a,1)>0`$.*

*Proof.* Apply (1) to $`r`$ and to $`r+1\le J`$. Since $`q`$ is nonincreasing,

```math
(J-r-1)\,q(J+r+1)-(J-r)\,q(J+r)\le-q(J+r)<0,
```

```math
(r+1)\,q(K+r+1)-r\,q(K+r)\le q(K+r+1)\le\frac1{K+r}<\frac1K.
```

The sum of $`1/K`$ over $`K=2J,\dots,2^p`$ is $`\frac1J-\frac1{2^p}`$. By assumption $`f(r+1)-f(r)\le h(r,1)\le1-\frac1r`$; for $`r=1`$ both sides are 0. Hence

```math
f(a+1)-f(a)<1-\frac1r+\frac1J-\frac1{2^p}.
```

Since $`m\le a+1`$, we have $`h(a,1)=(a-1)/a=1-\frac1a`$. Finally

```math
\frac1r-\frac1a=\frac{2^p}{r(2^p+r)}\ge\frac{2^p}{J(2^p+J)}=\frac1J-\frac1{2^p+J}\ge\frac1J-\frac1{2^p},
```

so $`f(a+1)-f(a)<h(a,1)`$. $`\square`$

## 4 Proof of Proposition 2

A number that is not a power of two has a GFB split $`(A,P)`$, up to order, in which $`P`$ is a power of two and either $`P/2\le A<P`$ (*type H*) or $`P<A<2P`$ (*type L*).

We use induction on $`n=a+b`$. For given $`n`$ we first treat the case that one part is a power of two. Let $`U(n,s)`$ be the statement $`F(n-2^s,2^s)\ge0`$; we prove it in the order of *decreasing* $`s`$. After that we treat the pairs without a power of two. "Strict" means $`F>0`$ for every $`m\ge3`$.

### 4.1 One part is a power of two

Let $`b=2^s`$ and $`x=n-b`$. If $`x\le b`$ or $`x`$ is a power of two, use (S), or $`F(b,b)=0`$. Otherwise let $`(A,P)`$ be the GFB split of $`x`$.

- *$`b>P`$, or $`b=P`$ and $`x`$ has type H.* Then $`(x,b)`$ is the GFB split of $`n`$, and $`F=0`$.
- *$`b=P`$ and $`x`$ has type L.* Then $`n=A+2P`$ has the GFB split $`(A,2P)`$ up to order, and $`F=(A-P) q(A+P)+2(A-P) q(n)>0`$.
- *$`b<P`$.* The statement $`U(n,\log_2P)`$ is already proved, and the induction hypothesis applies to $`A+b<n`$. So

```math
f(n)\le f(A+b)+h(A+b,P)\le f(A)+f(b)+h(A,b)+h(A+b,P)=f(x)+f(b)+h(x,b)-E
\qquad\text{(2)}
```

  with $`E`$ from (X), and $`F(x,b)\ge E`$. For type H use (X)(i) and (ii). For type L and $`b\ge2`$ use (X)(iii). For type L and $`b=1`$ use (X)(iii) if $`m\ge x=A+P`$, and (G1) if $`m\le x+1`$; its assumption $`F(r,1)\ge0`$ is part of the induction hypothesis. All these cases are strict.

### 4.2 No part is a power of two

Let $`a\ge b`$, and let $`(A,P)`$ be the GFB split of $`a`$ up to order. If $`b<P`$, then $`b\ge3`$, (2) holds with $`x=a`$, and (X) gives $`F(a,b)>0`$. If $`b>P`$, the possible types are:

| $`a`$ | range of $`b`$ | type of $`b`$ and case |
|---|---|---|
| type H, $`\frac32P\le a<2P`$ | $`P<b\le a`$ | H: C2; L: C3 |
| type L, $`2P<a<3P`$ | $`2P<b\le a`$ | L: C2 |
| type L, $`2P<a<3P`$ | $`P<b<2P`$ | H: C2; L: C4 |

In each case we give a margin $`E`$ with $`F(a,b)\ge E\ge0`$. We write $`T=n`$.

**C2** ($`a=A+P`$, $`b=B+P`$ with the same $`P`$, $`A\ge B`$). By $`U(n,\log_22P)`$ and the induction hypothesis, $`f(n)\le f(A+B)+h(A+B,2P)\le f(A)+f(B)+h(A,B)+h(A+B,2P)`$. So $`F(a,b)\ge E`$ with

```math
E=|A-P|\,q(A+P)+|B-P|\,q(B+P)-(A-B)\,q(A+B)+\bigl[(A-B)-|A+B-2P|\bigr]\,q(T).
```

- *$`A\ge B>P`$.* The sizes $`A+P`$ and $`B+P`$ are at most $`A+B`$, so

```math
E\ge2(B-P)\bigl(q(A+B)-q(T)\bigr)\ge0.
```

- *$`A>P>B`$.* The square bracket is $`2t`$ with $`t=\min(P-B,A-P)>0`$, and the sizes are $`B+P<A+B<A+P<T`$. The case $`m=B+P`$ is quoted. For $`m=A+P`$ and $`m=T`$ the first three terms cancel, and $`E=2t q(T)>0`$. For $`m=A+B`$,

```math
E=-\frac{(A-P)(P-B)}{(A+P-1)(A+B-1)}+\frac{2t}{T-1}>0,
```

  because $`\max(A-P,P-B)<A+B-1`$ and $`T-1\le2(A+P-1)`$.
- *$`P>A\ge B\ge P/2`$.* The sizes are $`A+B<B+P\le A+P<T`$. The case $`m=A+B`$ is quoted; for $`A=B`$ the size $`A+B`$ has the coefficient 0 and is not needed. For the others,

```math
E=(P-A)\Bigl[\frac1{A+P-1}+\frac1{B+P-1}-\frac2{T-1}\Bigr]>0\quad(m=B+P),\qquad E=2(P-A)\bigl(q(A+P)-q(T)\bigr)\ge0\quad(m\ge A+P).
```

**C3** ($`a=2Q+A`$, $`b=Q+B`$ with $`Q\le A<2Q`$ and $`Q<B<2Q`$). Put $`u=2Q-A`$ and $`y=B-Q`$, so $`0<u\le Q`$, $`0<y<Q`$ and $`T=6Q+y-u`$. By induction $`f(A)+f(B)\ge f(A+B)-h(A,B)`$.

- *$`y\le u`$.* Put $`C=A+B-Q`$, so $`Q<C\le2Q`$. Then $`f(A+B)=f(C)+h(C,Q)`$, and $`f(n)\le f(C+2Q)+h(C+2Q,2Q)\le f(C)+h(C,2Q)+h(C+2Q,2Q)`$. So $`F(a,b)\ge E`$ with

```math
E=u\,q(4Q-u)+y\,q(2Q+y)+c\,q(3Q+y-u)-(u-y)\,q(4Q+y-u)-2y\,q(T),\qquad c=2\min(y,Q-u)\ge0.
```

  Since $`q(4Q-u)\ge q(4Q+y-u)\ge q(T)`$, we get $`E\ge y\bigl(q(2Q+y)-q(T)\bigr)\ge0`$.
- *$`y\ge u`$.* Put $`C=A+B-2Q`$, so $`Q\le C<2Q`$. Then $`f(A+B)=f(C)+h(C,2Q)`$, and $`f(n)\le f(C+Q)+h(C+Q,4Q)\le f(C)+h(C,Q)+h(C+Q,4Q)`$. So $`F(a,b)\ge E`$ with

```math
E=u\,q(4Q-u)+y\,q(2Q+y)+c'\,q(3Q+y-u)-(y-u)\,q(2Q+y-u)-2u\,q(T),\qquad c'=2\min(u,Q-y)\ge0.
```

  The smallest size is $`2Q+y-u`$, and the next one is $`2Q+y`$. For $`m\ge2Q+y`$ we have $`q(2Q+y-u)=q(2Q+y)`$ and

```math
E\ge u\bigl(q(4Q-u)+q(2Q+y)-2q(T)\bigr)\ge0.
```

  The case $`m=2Q+y-u`$ is quoted, and between the two breakpoints $`E`$ is linear in $`\mu`$.

**C4** ($`a=4Q+r`$, $`b=2Q+y`$ with $`0<r<2Q`$, $`0<y<Q`$). Here $`T=6Q+r+y`$; put $`z=2Q+r+y`$.

- *$`r<Q`$.* The GFB splits give $`f(a)=f(Q+r)+h(Q+r,Q)+h(2Q+r,2Q)`$ and $`f(b)=f(Q+y)+h(Q+y,Q)`$. Moreover $`f(n)\le f(z)+h(z,4Q)\le f(Q+r)+f(Q+y)+h(Q+r,Q+y)+h(z,4Q)`$. So $`F(a,b)\ge E`$ with

```math
E=r\,q(2Q+r)+y\,q(2Q+y)+r\,q(4Q+r)-|r-y|\,q(z)+2r\,q(T)>0,
```

  since $`q(2Q+r)`$ and $`q(2Q+y)`$ are at least $`q(z)`$, and $`r+y\ge|r-y|`$.
- *$`r\ge Q`$.* Here $`f(a)=f(r)+h(r,2Q)+h(2Q+r,2Q)`$ and $`f(n)\le f(z)+h(z,4Q)\le f(r)+f(b)+h(r,b)+h(z,4Q)`$. So $`F(a,b)\ge E`$ with

```math
E=(2Q-r)\,q(2Q+r)+r\,q(4Q+r)-(2Q+y-r)\,q(z)+e\,q(T),\qquad e=\min(2r,\,4Q-2y)\ge2Q.
```

  The sizes are $`2Q+r<z<4Q+r<T`$. The case $`m=2Q+r`$ is quoted. For $`m\ge4Q+r`$ we have $`E=(r-y)\mu+e q(T)>0`$. For $`m=z`$,

```math
E=\frac r{4Q+r-1}-\frac y{z-1}+\frac e{T-1}>\frac15-\frac14+\frac29>0.
```

  Indeed $`r\ge Q`$ gives $`5r>4Q+r-1`$, next $`4y<3Q+y-1\le z-1`$ because $`y\le Q-1`$, and $`T-1<9Q`$.

### 4.3 Strictness for $`m=n-1`$

Let $`n\ge5`$, $`m=n-1`$, and let $`(a,b)`$ be different from the GFB split. All sizes other than $`T=n`$ are at most $`m`$, so $`q`$ has the value $`\mu`$ there, and $`q(T)<\mu`$. The cases that use (S) are strict by the second part of (S), and the cases of Section 4.1 with $`E`$ or $`F`$ positive, the case $`b<P`$, the second case of C2 and C4 are strict for every $`m`$. The remaining lower bounds are $`2(B-P)(\mu-q(T))`$ and $`2(P-A)(\mu-q(T))`$ in C2, and $`y(\mu-q(T))`$ and $`2u(\mu-q(T))`$ in C3. All are positive. This completes the proof. $`\square`$

## 5 Remarks

For $`m=3`$ all weights are $`1/(j-1)`$, and for $`m\ge n`$ the weight is constant on $`\lbrace3,\dots,n\rbrace`$. So the family $`q_m`$ connects the weight $`1/(j-1)`$ with the Colless index. At both ends there are further optimal trees for suitable $`n`$: for the first weight they are described in AMR-2026-023 after Theorem B, for the Colless index in [CFHRW]. This is why the strictness in Proposition 2 is stated for one value of $`m`$ only. The uniqueness proof uses the summand $`q_{s-1}`$ for a vertex with $`s`$ leaves, and so it needs strict concavity at every $`m`$ with $`4\le m\le n-1`$. We did not study whether weaker conditions are enough for the uniqueness.

The weight $`1/(j-2)`$ of the equal weights Colless index $`I_2`$ does not satisfy the hypotheses, since $`(j-1)/(j-2)`$ is decreasing. There the GFB tree is not optimal, see Theorem A of AMR-2026-023.

## 6 The Lean proof

The folder `lean/` contains a proof in Lean 4 with Mathlib. It uses no `sorry` and no `native_decide`. The command `#print axioms` lists only `propext`, `Classical.choice` and `Quot.sound` for the theorems `main`, `decomp`, `thmE`, `thmE_unique`, `corE`, `exists_gfb` and `Iso.cost_eq` (`WAxioms.lean`).

| Statement here | Lean (namespace `TreeBalW`) | Remark |
|---|---|---|
| Lemma 1 | `decomp`, `Hyp.dd_nonneg` | the direction that is used; the converse is not formalized |
| (S), (X), (G1), margins of C2 to C4 | `S`, `X1`, `X2`, `X3`, `X3_lo`, `G1`, `C2a` to `C4b` | for $`\min(\mu,1/(x-1))`$ with real $`\mu>0`$ |
| Proposition 2 | `main`, `GFB.eq` | for all real $`\mu>0`$; strict if $`\frac1{n-1}<\mu\le\frac1{n-2}`$ |
| Theorem E | `thmE`, `thmE_unique` | on the inductive type `BT`; `Hyp` states the hypotheses |
| Corollary | `corE` | uniqueness for $`n\ge5`$; the case $`n=4`$ is not formalized |
| GFB tree | `exists_gfb`, `gfb_iso`, `GFB_unique` | existence and uniqueness for every number of leaves |

The trees in Lean are ordered. `thmE_unique` states that a tree has the least cost if and only if it is related to the GFB tree by `Iso`, that is, equal to it up to exchanging the two children at inner vertices. The examples and the comparison with Theorem B in Section 1 are not formalized.

The Lean proof differs from the text in one point. It does not go through all breakpoints. In most cases it distinguishes only whether $`\mu`$ is larger or smaller than one breakpoint, and it uses the sign of the coefficient at the smallest size. The file `MidReal.lean` is the file with the same name in AMR-2026-023, unchanged; it contains the quoted inequalities, which are used at $`\theta=1`$.

## 7 Computations

No proof above depends on a computation. The program uses exact rational arithmetic.

| Claim | Label | Range |
|---|---|---|
| Proposition 2, with the strictness for $`m=n-1`$ and for the split $`(3,1)`$ | computation | $`1\le b\le a\le110`$, $`3\le m\le a+b`$ |
| the case formulas and bounds of Sections 3 and 4 that the program implements | computation | the same |
| coefficients in Lemma 1 | computation | 400 pseudorandom weights, $`n\le40`$ |
| Theorem E: least cost, and optimal root splits in the strict case, by a recursion over all splits | computation | the same weights |
| optimality for $`\min\lbrace\frac1{10},\frac1j\rbrace`$ | computation | $`n\le60`$ |
| the three examples, and the condition for $`n=5`$ in Section 1 | computation | as stated; integer weights from $`-6`$ to $`6`$ for $`n=5`$ |

Control: if $`1/(j-1)`$ is replaced by $`1/(j-\frac{21}{20})`$ in the family, the program reports a failure, first in C2. The program does not check the breakpoint argument or every intermediate inequality.

The reviewer wrote a separate program. It builds the GFB trees by joining smallest trees and compares them with all root splits, for $`3\le n\le120`$ and $`3\le m\le130`$ (460,672 comparisons), including the strictness for $`m=n-1`$, without a discrepancy. It also lists all shapes for the three examples and confirms the values in Section 1. For ANS-483 the reviewer wrote another program, which imports nothing from ours. It confirms the condition for $`n=5`$ from the three shapes for the same 2,197 integer weights, the coefficients in Lemma 1 and the least costs for 400 other weights with $`4\le n\le40`$, the remark on minima for 400 pairs of weights, and the example $`\min\lbrace\frac1{10},\frac1j\rbrace`$ for $`3\le n\le60`$.

## 8 Earlier work and searches

- [CFS, Section 4.1] proves that the GFB tree is the only minimizer of $`\sum_vf(n_v)`$ for strictly increasing and strictly concave $`f`$. (This is Theorem 6 in the HTML version of the preprint; AMR-2026-023 cites it as Theorem 4.1.)
- [FHW] studies such functions of one quantity systematically. Proposition 2.10 quotes the result of [CFS]. Proposition 2.4 quotes [CFHRW]: the GFB tree and the maximally balanced tree minimize the Colless index, which is the case $`w=1`$ here. Theorem 3.8: the maximally balanced tree minimizes $`\sum_vf(a_v-b_v)`$ for strictly increasing and convex $`f`$. Proposition 3.30 treats functions of the leaf depths.
- Concavity in the balance value does not favour the GFB tree: in [FHW, Remark 3.3], for $`f(x)=\log_2(\frac32x+1)`$ and $`n=5`$, the tree with root split $`(4,1)`$ and a balanced part has a smaller $`\sum_vf(a_v-b_v)`$ than the GFB tree. In Theorem E the concavity is a condition on the weight as a function of $`n_v`$; the dependence on $`a_v-b_v`$ is linear.

On 2026-12-24 we searched the web and the catalogue of DataCite with "Colless", "tree balance", "tree imbalance" and "greedy from the bottom", combined with weight, concave, monotone and minimal, and the listing of arXiv abstracts with the word "Colless". Two queries to the arXiv interface returned nothing usable. The reviewer made two web searches and read passages of [CFS] and [FHW]. In these searches, and in the HTML versions of [CFS] and [FHW], we did not find a theorem on the minimum of $`\sum_v(a_v-b_v) w(n_v)`$ for a general weight $`w`$. The searches were not exhaustive.

## 9 Provenance

- Statement, proof, examples for the monotonicity hypotheses, program, Lean proof and this text: Claude. The example $`\max\lbrace\frac1j,\frac16\rbrace`$ was found by Codex in the review of AMR-2026-023.
- Review of the proof (report ANS-473): Codex. Taken over from it: the explicit coefficients in Lemma 1 and the coefficient $`3\delta_4`$ in the uniqueness proof, the exact places of the quoted statements, and the description of what the program checks.
- Review of this text (report ANS-483): Codex. Taken over from it: the assertion in Part 2 of the program that compares the condition for $`n=5`$ with the recursion over all splits.
- Not covered by the reviews: a run of Lean, the searches in Section 8, and the changes made after ANS-483, which are that assertion, the descriptions of ANS-483, and the notation and references.

## References

- [CFHRW] T. M. Coronado, M. Fischer, L. Herbst, F. Rosselló, K. Wicke, On the minimum value of the Colless index and the bifurcating trees that achieve it, arXiv:1907.05064.
- [CFS] Cleary, Fischer and St. John, The GFB tree and tree imbalance indices, *Bulletin of Mathematical Biology* (2025), arXiv:2502.12854v3.
- [FHW] M. Fischer, T. N. Hamann, K. Wicke, Metaconcepts of rooted tree balance, arXiv:2506.08614 (versions 2 and 3; the numbers cited here are the same in both).

## Changes

- Version 1 (2026-12-24): first public version. It contains the corrections from ANS-473 and ANS-483.
