# The minimum of the equal weights Colless index of binary trees

2026-12-24 (version 1)

> **Status.** AMR-2026-023. Written by an AI system (Anthropic Claude), which also found the statements and proofs. A second AI system (OpenAI Codex, report [ANS-409](../../reviews/ANS-409-codex-i2-minimum.md)) reviewed an earlier version of the proofs item by item, found Theorems A, B and C correct, and corrected one explanatory sentence, one citation and some conventions. A second report by the same system ([ANS-424](../../reviews/ANS-424-codex-i2-paper.md)) reviewed this English text and the correspondence of its theorems with the Lean declarations, and ran both Python programs again with the same output. It found the three theorems correct and asked for local corrections (the explanation of the number of trees, a citation, the description of what the programs check). A third report ([ANS-437](../../reviews/ANS-437-codex-i2-mid.md)) reviewed the proof of Theorem D and its corollary, and the four Lean declarations for them; it found them correct and asked for a narrower description of what the program checks. All these corrections are included. Section 8 was written from the reviewed proof and from text proposed in ANS-437. The confirmation report [ANS-457](../../reviews/ANS-457-codex-treebal-v3-confirm.md) checked the final wording and the stated failures for $`\theta<1`$ and $`2<\theta<3`$, and reran all three Python programs with standard outputs identical to the saved data. Lean was not rerun in that confirmation. Theorems A (without the number of optimal trees), B, C and D are also proved in Lean 4 (Section 6); the second system read the Lean statements but did not run Lean. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 9 lists what was searched.

## Abstract

The equal weights Colless index $`I_2`$ measures how unbalanced a rooted binary tree is: each inner vertex contributes the difference between the numbers of leaves on its two sides, divided by the largest value this difference can have. The survey [FHKKW] records the least value of $`I_2`$ for trees with $`n`$ leaves as open for general $`n`$; when $`n`$ is a power of two it is zero and only the fully balanced tree attains it. We determine the least value for every $`n`$, together with all trees that attain it and their number. The optimal tree is the "greedy from the bottom" (GFB) tree, except at vertices with $`2^k+1`$ leaves, where one leaf must be split off, and at vertices with $`2^k+2`$ leaves, where there is a second choice. We then replace the weight $`1/(n-2)`$ of a vertex with $`n`$ leaves by other functions of $`n`$. The GFB tree is optimal for all weights $`1/(n-\theta)`$ with $`\theta\le1`$ and for all their positive mixtures. For the weights $`n^{-\alpha}`$ it is optimal for every number of leaves exactly when $`0\le\alpha\le1`$. For $`1<\theta<2`$ the weight $`1/(n-\theta)`$ has exactly one optimal tree for each $`n`$: it splits off one leaf at vertices with $`2^k+1`$ leaves and has the GFB split at all others. The same tree is optimal for all $`1\le\theta\le2`$ and for positive mixtures of these weights.

## 1 The problem and the results

Throughout, a *tree* is an unordered, unlabelled rooted binary tree shape: every inner vertex has exactly two children, and trees are counted up to isomorphisms that preserve the root. For an inner vertex $`v`$ let $`a_v\ge b_v`$ be the numbers of leaves below its two children, and $`n_v=a_v+b_v`$. We say that $`v`$ has the *split* $`(a_v,b_v)`$. For a tree $`T`$ with $`n\ge3`$ leaves

```math
I_2(T)=\frac1{n-2}\sum_{v:\,n_v>2}\frac{a_v-b_v}{n_v-2}.
```

The index goes back to Mooers and Heard. The survey of Fischer, Herbst, Kersting, Kühn and Wicke [FHKKW, Section 9.9] lists three open problems: the least value of $`I_2`$ for given $`n`$, the trees that attain it, and their number. The answer was known when $`n`$ is a power of two: the minimum is 0, attained only by the fully balanced tree [FHKKW, Proposition 37; Proposition 14.4 in the book version].

**The GFB split.** Write $`n=2^k+r`$ with $`0\le r<2^k`$. The *GFB split* of $`n\ge2`$ is

```math
\begin{cases}
(2^{k-1}+r,\ 2^{k-1}) & \text{if } r\le2^{k-1},\\
(2^k,\ r) & \text{if } r\ge2^{k-1}.
\end{cases}
```

For $`r=2^{k-1}`$ both lines say $`(2^k,2^{k-1})`$. The *GFB tree* is the tree in which every inner vertex has the GFB split. It is the tree obtained by repeatedly joining two smallest trees, starting from $`n`$ single leaves [CFHRW, Proposition 5].

Let $`m(n)=(n-2)\min I_2(T)`$ over the trees with $`n\ge3`$ leaves, and put $`m(1)=m(2)=0`$.

**Theorem A (proof; parts 1 and 2 also in Lean).**

1. *A tree with $`n\ge3`$ leaves minimizes $`I_2`$ if and only if each of its inner vertices has one of the following splits, where $`s`$ is the number of leaves below the vertex:*
   - *$`(2^k,1)`$ if $`s=2^k+1`$ with $`k\ge2`$;*
   - *$`(2^k,2)`$ or the GFB split $`(2^{k-1}+2,2^{k-1})`$ if $`s=2^k+2`$ with $`k\ge3`$;*
   - *the GFB split for every other $`s`$.*
2. *$`m(2^k)=0`$ for $`k\ge0`$, and $`m(2^k+1)=1`$ for $`k\ge1`$. If $`2\le r`$ and $`2^{j-1}\le r<2^j\le2^k`$, then*

```math
m(2^k+r)=m(r)+\frac{2^j-r}{2^j+r-2}+\sum_{i=j+1}^{k}\frac{r}{2^i+r-2}.
```

3. *The number of trees that attain the minimum is $`k-1`$ if $`n\equiv2^k+2\pmod{2^{k+1}}`$ for some $`k\ge3`$, and 1 otherwise.*

Part 2 removes the leading binary digit of $`n`$, so $`m(n)`$ is an explicit finite sum. For example $`m(2^k+2)=1-2^{1-k}`$. The condition in part 3 says that the two lowest digits 1 of $`n`$ in base 2 stand for $`2^k`$ and $`2^1`$.

| $`n`$ | $`m(n)`$ | $`\min I_2`$ | root splits of optimal trees | number of optimal trees |
|---:|:---:|:---:|:---|---:|
| 3 | 1 | 1 | (2, 1) | 1 |
| 4 | 0 | 0 | (2, 2) | 1 |
| 5 | 1 | 1/3 | (4, 1) | 1 |
| 6 | 1/2 | 1/8 | (4, 2) | 1 |
| 7 | 6/5 | 6/25 | (4, 3) | 1 |
| 8 | 0 | 0 | (4, 4) | 1 |
| 9 | 1 | 1/7 | (8, 1) | 1 |
| 10 | 3/4 | 3/32 | (8, 2), (6, 4) | 2 |
| 11 | 23/15 | 23/135 | (7, 4) | 1 |
| 12 | 2/5 | 1/25 | (8, 4) | 1 |
| 13 | 14/11 | 14/121 | (8, 5) | 1 |
| 14 | 2/3 | 1/18 | (8, 6) | 1 |
| 15 | 83/65 | 83/845 | (8, 7) | 1 |
| 16 | 0 | 0 | (8, 8) | 1 |
| 17 | 1 | 1/15 | (16, 1) | 1 |
| 18 | 7/8 | 7/128 | (16, 2), (10, 8) | 3 |

For $`n=5`$ the GFB tree has root split $`(3,2)`$ and the sum $`\frac13+1=\frac43`$; the tree with root split $`(4,1)`$ has the sum 1.

**Other weights.** For a function $`w`$ on the integers $`n\ge3`$ put

```math
C_w(T)=\sum_{v:\,n_v>2}(a_v-b_v)\,w(n_v).
```

Vertices with $`n_v=2`$ have $`a_v=b_v`$ and never matter. The weight $`w=1`$ gives the Colless index, and $`w(n)=1/(n-2)`$ gives $`(n-2)I_2`$.

**Theorem B (proof; also in Lean).** *Let $`\kappa\ge0`$, let $`\mu`$ be a positive measure on $`(-\infty,1]`$, and suppose that*

```math
w(n)=\kappa+\int_{(-\infty,1]}\frac{d\mu(\theta)}{n-\theta}
```

*is finite for $`n\ge3`$. The total mass of $`\mu`$ may be infinite. Then for every $`n`$ the GFB tree minimizes $`C_w`$ among the trees with $`n`$ leaves. If $`\mu((-\infty,1))>0`$, it is the only minimizer.*

For the weight $`1/(n-1)`$, that is, a unit mass at $`\theta=1`$, there are other minimizers: they are the trees in which every inner vertex has the GFB split or, for $`2^k+1`$ leaves with $`k\ge2`$, the split $`(2^k,1)`$.

**Theorem C (proof; also in Lean).** *Let $`\alpha`$ be a real number and $`w(n)=n^{-\alpha}`$. The GFB tree minimizes $`C_w`$ for every number of leaves if and only if $`0\le\alpha\le1`$. For $`0<\alpha\le1`$ it is the only minimizer.*

The weight of $`I_2`$ is the case $`\theta=2`$, just outside the range of Theorem B. Departures from the GFB tree come from the mandatory splits $`(2^k,1)`$ at vertices with $`2^k+1`$ leaves, $`k\ge2`$, and from the optional splits $`(2^k,2)`$ at vertices with $`2^k+2`$ leaves, $`k\ge3`$; both can occur anywhere in the tree. Between the two ranges only the first departure remains:

**Theorem D (proof; also in Lean).** *Let $`1<\theta<2`$ and $`w(n)=1/(n-\theta)`$. For every $`n\ge1`$ there is exactly one tree with $`n`$ leaves that minimizes $`C_w`$. It has the split $`(2^k,1)`$ at every vertex with $`2^k+1`$ leaves, $`k\ge2`$, and the GFB split at every other vertex.*

We call this tree $`D_n`$. Section 8 contains the proof and a corollary for mixtures over $`1\le\theta\le2`$.

## 2 The main inequality

In Sections 2 to 4 we fix a real number $`\theta`$ with $`\theta=2`$ or $`\theta\le1`$. The case $`1<\theta<2`$ is treated in Section 8. Put

```math
h(a,b)=\frac{|a-b|}{a+b-\theta}\quad(a,b\ge1,\ (a,b)\ne(1,1)),\qquad h(1,1)=0.
```

**Types.** A number that is not a power of two has exactly one of three types, and a *representative split* $`(A,P)`$ in which $`P`$ is a power of two and $`A+P`$ is the number.

- *Type U, only for $`\theta=2`$&#8203;*: $`2^p+1`$ with $`p\ge1`$. The representative split is $`(1,2^p)`$. The number 3 belongs to this type.
- *Type H*: not of type U, and equal to $`A+P`$ with $`P=2^p`$ and $`P/2\le A<P`$.
- *Type L*: not of type U, and equal to $`2P+r`$ with $`P=2^{p-1}`$ and $`1\le r<P`$. Here $`A=P+r`$, so $`P<A<2P`$.

For $`\theta=2`$, the numbers $`A`$ in type H and $`r`$ in type L are at least 2. For types H and L the representative split is the GFB split. The representative split of $`2^{p+1}`$ is $`(2^p,2^p)`$.

Define $`f`$ by $`f(2^k)=0`$ and $`f(a)=f(A)+h(A,P)`$ if $`a`$ is not a power of two and has representative split $`(A,P)`$. For $`\theta=2`$ we have $`h(x,1)=1`$ for all $`x\ge2`$, so $`f(2^k+1)=1`$ for $`k\ge1`$.

**Proposition 1.** *For all $`a,b\ge1`$,*

```math
F(a,b):=f(a)+f(b)+h(a,b)-f(a+b)\ \ge\ 0.
\qquad\text{(1)}
```

*Equality holds exactly in these cases, up to exchanging $`a`$ and $`b`$:*
- *$`(a,b)`$ is the representative split of $`a+b`$;*
- *$`\theta=2`$, $`a`$ is a power of two and $`b=2`$;*
- *$`\theta=1`$, $`a`$ is a power of two and $`b=1`$.*

**The digit formula.** Let $`r\ge1`$, and $`r\ge2`$ if $`\theta=2`$. Let $`J=2^j`$ with $`J/2\le r<J\le2^k`$. Then

```math
f(2^k+r)=f(r)+S_k(r),\qquad S_k(r)=h(J,r)+\sum_{K=2J,4J,\dots,2^k}\frac{r}{K+r-\theta}.
\qquad\text{(2)}
```

For $`k=j`$ this is the definition for type H. For $`k>j`$ the number $`2^k+r`$ has type L, and $`h(2^{k-1}+r,2^{k-1})=r/(2^k+r-\theta)`$. The formula remains true for $`r=J`$: then $`h(J,J)=0`$, and the term for $`K=2J`$ is $`J/(3J-\theta)=h(2J,J)`$. We use this at the ends of dyadic intervals.

The idea of the proof of (1) is to cut $`a`$ and $`b`$ into their representative parts and to reassemble the parts in another way. This costs one explicit inequality between rational functions in each case, and everything else is covered by induction.

## 3 Lemmas

**(M)** *Let $`A\ge1`$. Then $`h(A,x)`$ is nondecreasing in $`x\ge A`$.* Indeed the derivative of $`(x-A)/(x+A-\theta)`$ has the sign of $`2A-\theta\ge0`$. For $`\theta=2`$ and $`A=x=1`$ use $`h(1,1)=0`$.

**(S)** *If $`1\le b<2^k`$, then $`F(2^k,b)\ge0`$. Equality holds exactly if $`2^k\le2b`$, or $`b=\theta`$, or $`\theta=2`$ and $`b=1`$.*

*Proof.* For $`\theta=2`$, $`b=1`$ both $`f(2^k+1)`$ and $`h(2^k,1)`$ are 1. Otherwise we compare $`h(2^k,b)`$ with $`S_k(b)`$, where $`J=2^j`$ and $`J/2\le b<J`$. They are equal for $`k=j`$. When $`k-1\ge j`$ is replaced by $`k`$, put $`D=2^{k-1}`$; then

```math
h(2D,b)-h(D,b)-\frac b{2D+b-\theta}=\frac{(D-b)(b-\theta)}{(2D+b-\theta)(D+b-\theta)}\ge0,
```

because $`b\ge\theta`$ in all remaining cases. This is 0 only for $`b=\theta`$. $`\square`$

**(X) The exchange lemma.** *Let $`1\le b<P`$ and $`T=A+P+b`$, and put*

```math
E=h(A,P)+h(A+P,b)-h(A,b)-h(A+b,P).
```

- *(i) If $`A\le b`$, then $`E>0`$.*
- *(ii) If $`b<A<P\le2A`$ and $`b\ge\theta`$, then $`E>0`$.*
- *(iii) If $`P<A\le2P-1`$, then*

```math
E=\frac{(P-b)\,(2Pb-\theta T+\theta^2)}{(A+P-\theta)(A+b-\theta)(T-\theta)}.
```

  *This is positive if $`\theta\le0`$, and if $`0<\theta\le1`$ and $`b\ge2`$. If $`\theta=2`$ and $`b\ge3`$, it is nonnegative, and it is 0 only for $`b=3`$, $`A=2P-1`$.*

*Proof.* Since $`b<P`$,

```math
h(A+P,b)-h(A+b,P)=\frac{(A+P-b)-|A+b-P|}{T-\theta}=\frac{\min\{2(P-b),2A\}}{T-\theta}>0.
```

(i) By (M), $`h(A,P)\ge h(A,b)`$.

(ii) Suppose first that $`P\le A+b`$. Then

```math
E=\frac{P-A}{A+P-\theta}+\frac{2(P-b)}{A+P+b-\theta}-\frac{A-b}{A+b-\theta}.
```

For fixed $`A`$ and $`b`$ this increases strictly with $`P`$, and its value at $`P=A`$ is $`\frac{(A-b)(b-\theta)}{(2A+b-\theta)(A+b-\theta)}\ge0`$. So $`E>0`$.

Now let $`P>A+b`$. Then $`E=\varphi(P)`$ with

```math
\varphi(P)=\frac{P-A}{A+P-\theta}+\frac{2A}{A+P+b-\theta}-h(A,b),
```

and $`\varphi(A+b)>0`$ by the first part. Put $`x=A+P-\theta\le3A-\theta`$. Then $`\varphi'(P)\ge0`$ is equivalent to $`(1+b/x)^2\ge2A/(2A-\theta)`$. For $`\theta\le0`$ this is clear. For $`\theta>0`$ we have

```math
\Bigl(1+\frac bx\Bigr)^2\ge1+\frac{2b}{3A-\theta}\ge1+\frac{\theta}{2A-\theta}=\frac{2A}{2A-\theta}.
```

The middle inequality follows from $`b\ge\theta`$ and $`2(2A-\theta)\ge3A-\theta`$, that is, $`A\ge\theta`$, which holds because $`A>b\ge\theta`$. So $`E>0`$.

(iii) Here $`P<A+b`$, so the difference at the root is $`2(P-b)/(T-\theta)`$, and $`h(A,P)-h(A,b)=-\frac{(2A-\theta)(P-b)}{(A+P-\theta)(A+b-\theta)}`$. The formula follows from $`2(A+P-\theta)(A+b-\theta)-(2A-\theta)(T-\theta)=2Pb-\theta T+\theta^2`$. For $`\theta\le0`$ this factor is positive. For $`0<\theta\le1`$ and $`b\ge2`$ it is at least its value at $`\theta=1`$, which is $`2Pb-T+1\ge(2P-1)b-3P+2\ge P>0`$. For $`\theta=2`$ it equals $`2\bigl((P-1)(b-1)+1-A\bigr)\ge2(2P-1-A)\ge0`$. $`\square`$

The next three lemmas treat $`b=1`$ and $`b=2`$, where (X)(iii) is not available. (G1) and (G2) use (1) for smaller sums; they will be applied inside the induction of Section 4.

**(G)** *Let $`\theta=2`$, let $`a\ge3`$ not be a power of two, and $`p=\lfloor\log_2a\rfloor`$. Then*

```math
g(a):=1+f(a)-f(a+1)>\frac2{a+2^p-1}.
```

*Proof.* By induction on $`a`$. If $`a=2^p+1`$, then $`f(a)=1`$ and $`f(a+1)=1-2^{1-p}`$ (by (2) for $`p\ge2`$, and $`f(4)=0`$ for $`p=1`$). So $`g(a)=1+2^{1-p}`$, which is larger than $`2/2^{p+1}`$.

Let $`a=2^p+r`$ with $`r\ge2`$, and $`J/2\le r<J=2^j`$, so $`J\ge4`$. By (2) for $`r`$ and $`r+1`$ (note $`r+1\le J`$),

```math
g(a)=g(r)+\frac{2J-2}{(J+r-2)(J+r-1)}-\sum_{K=2J,4J,\dots,2^p}\frac{K-2}{(K+r-1)(K+r-2)}.
```

Here $`g(r)=1+f(r)-f(r+1)`$ also when $`r`$ is a power of two. When $`p`$ is replaced by $`p+1`$, put $`K=2^{p+1}`$. The left side of the claim decreases by $`\frac{K-2}{(K+r-1)(K+r-2)}`$, and the right side by $`\frac{2K}{(K+r-1)(2K+r-1)}`$. The first is not larger than the second, because $`(K-2)(2K+r-1)\le2K(K+r-2)`$ is equivalent to $`0\le Kr+K+2r-2`$. So it suffices to treat $`2^p=J`$.

- If $`r=J/2`$, then $`f(r)=0`$ and $`f(r+1)=1`$, so $`g(r)=0`$. The claim is $`(J-1)(2J+r-1)>(J+r-2)(J+r-1)`$. The difference of the two sides is $`J^2/4+J-1>0`$.
- If $`r`$ is not a power of two, then $`g(r)>\frac2{r+J/2-1}>\frac2{2J+r-1}`$ by induction, and the remaining term is positive. $`\square`$

**(G1)** *Let $`0<\theta\le1`$ and let $`a`$ have type L. If (1) holds for all smaller sums than $`a+1`$, then $`F(a,1)>0`$.*

*Proof.* Let $`a=2^p+r`$, $`J/2\le r<J=2^j`$; type L means $`J\le2^{p-1}`$. By assumption $`f(r+1)-f(r)\le h(r,1)=\frac{r-1}{r+1-\theta}`$. By (2),

```math
S_p(r+1)-S_p(r)=-\frac{2J-\theta}{(J+r+1-\theta)(J+r-\theta)}+\sum_{K=2J,\dots,2^p}\frac{K-\theta}{(K+r+1-\theta)(K+r-\theta)}
<\sum_{K=2J,\dots,2^p}\frac1K=\frac1J-\frac1{2^p}.
```

On the other hand, with $`r'=r+1-\theta\le J`$,

```math
h(a,1)-h(r,1)=(2-\theta)\Bigl(\frac1{r'}-\frac1{2^p+r'}\Bigr)=\frac{(2-\theta)\,2^p}{r'(2^p+r')}\ge\frac{2^p}{J(2^p+J)}=\frac1J-\frac1{2^p+J}\ge\frac1J-\frac1{2^p}.
```

Adding these gives $`f(a+1)-f(a)<h(a,1)`$. $`\square`$

**(G2)** *Let $`\theta=2`$ and let $`a`$ have type L. If (1) holds for all smaller sums than $`a+2`$, then $`F(a,2)>0`$.*

*Proof.* Let $`a=2^p+r`$ with $`2\le r<2^{p-1}`$ and $`J/2\le r<J`$. We have $`h(a,2)=1-2/a`$.

*Case $`r+2\le J`$.* By assumption $`f(r+2)-f(r)\le1-2/r`$. By (2),

```math
S_p(r+2)-S_p(r)=-\frac{4J-4}{(J+r)(J+r-2)}+\sum_{K=2J,\dots,2^p}\frac{2K-4}{(K+r)(K+r-2)}
<\sum_{K=2J,\dots,2^p}\frac2K=\frac2J-\frac2{2^p}<\frac2r-\frac2a.
```

Adding these gives $`f(a+2)-f(a)<1-2/a`$.

*Case $`r=J-1`$.* Then $`J\ge4`$ and $`2J\le2^p`$. Here (2) gives

```math
S_p(J+1)-S_p(J-1)=\frac{J-1}{3J-1}-\frac13-\frac1{2J-3}+\sum_{K=4J,\dots,2^p}\frac{2(K-2)}{(K+J-1)(K+J-3)}<\sum_{K=4J,\dots,2^p}\frac2K<\frac1J .
```

(The sum may be empty; the first three terms add up to a negative number.) Moreover $`f(J+1)=1`$, and $`f(J-1)\ge f(3)=1`$, since $`J-1`$ is reduced to 3 by splits of type H. So $`f(a+2)-f(a)<\frac1J\le\frac14<1-\frac2a`$, because $`a\ge11`$. $`\square`$

## 4 Proof of Proposition 1

The equalities in the list hold. For a representative split this is the definition of $`f`$. The other two are contained in (S), together with $`f(3)=1=h(2,1)`$ for $`\theta=2`$ and $`f(2)=0=h(1,1)`$ for $`\theta=1`$, which are the cases where the power of two is 1. It remains to show $`F(a,b)\ge0`$, with strict inequality in all other cases.

We use induction on $`n=a+b`$. For given $`n`$ we first treat the case that one part is a power of two. We write $`U(n,s)`$ for the statement $`F(n-2^s,2^s)\ge0`$ and prove it in the order of *decreasing* $`s`$. After that we treat pairs without a power of two.

### 4.1 One part is a power of two

Let $`b=2^s`$ and $`x=n-b`$. If $`x\le b`$ or $`x`$ is a power of two, use (S), or $`F(b,b)=0`$. So let $`x>b`$ not be a power of two, with representative split $`(A,P)`$.

- *$`b>P`$.* This happens only for type L with $`b=2P`$. Then $`n=4P+r`$ with $`r<P`$, and $`(x,2P)`$ is the representative split of $`n`$. Equality holds.
- *$`b=P`$.* For type U we have $`n=2P+1`$, $`f(n)=1`$ and $`F=h(P+1,P)>0`$. For type H, $`n=2P+A`$ with $`A<P`$, and $`(x,P)`$ is the representative split of $`n`$; equality holds. For type L, $`3P<n<4P`$, so $`f(n)=f(A)+h(A,2P)`$ and

```math
F=h(A,P)+\frac{A-(2P-A)}{n-\theta}>0.
\qquad\text{(3)}
```

- *$`b<P`$.* If $`\theta=2`$ and $`b=1`$, use (G). If $`\theta=2`$, $`b=2`$ and $`x`$ has type L, use (G2). If $`0<\theta\le1`$, $`b=1`$ and $`x`$ has type L, use (G1). In all other cases $`U(n,\log_2P)`$, which is already proved because $`P>b`$, and the induction hypothesis for $`A+b<n`$ give

```math
f(n)\le f(A+b)+h(A+b,P)\le f(A)+f(b)+h(A,b)+h(A+b,P)=f(x)+f(b)+h(x,b)-E
\qquad\text{(4)}
```

  with $`E`$ from (X). Part (i) applies to type U, parts (i) and (ii) to type H, and part (iii) to type L. Since $`b`$ is a power of two, $`b\ne3`$, and so $`E>0`$.

### 4.2 No part is a power of two

Let $`a\ge b`$, and let $`(A,P)`$ be the representative split of $`a`$.

**The case $`b<P`$.** Here $`b\ge3`$, and (4) holds with $`x=a`$. If $`E>0`$, we are done. $`E=0`$ occurs only for $`\theta=2`$, $`b=3`$, $`A=2P-1`$. Then the first inequality in (4) is strict: it compares $`n`$ with its split $`(2P+2,P)`$, the number $`2P+2`$ has type L (because $`P>b=3`$), and we are in the case (3).

**The case $`b>P`$** ($`b=P`$ is impossible). The possible types are:

| $`a`$ | range of $`b`$ | type of $`b`$ and case |
|---|---|---|
| type U, $`a=P+1`$ | $`b=a`$ | U: see below |
| type H, $`P\cdot\frac32\le a<2P`$ | $`P<b\le a`$ | U: C5; H: C2; L: C3 |
| type L, $`2P<a<3P`$ | $`2P<b\le a`$ | U: C5; L: C2 |
| type L, $`2P<a<3P`$ | $`P<b<2P`$ | U: C6; H: C2; L: C4 |

If $`a=b=2^p+1`$ and $`\theta=2`$, then $`f(n)=f(2^{p+1}+2)=1-2^{-p}`$, so $`F(a,b)=2-f(n)>0`$.

**C5** ($`\theta=2`$, $`b=2^p+1`$ and $`2^p+1<a<2^{p+1}`$). Then $`n-2=a+2^p-1`$. By $`U(n,p)`$ and (G),

```math
f(n)\le f(a+1)+\frac{a+1-2^p}{n-2}<1+f(a)+\frac{a-1-2^p}{n-2}=f(a)+f(b)+h(a,b).
```

**C6** ($`\theta=2`$, $`a=A+P`$, $`b=P+1`$, $`P<A<2P`$). By $`U(n,\log_22P)`$ and the induction hypothesis for $`A+1`$,

```math
f(n)\le f(A+1)+h(A+1,2P)\le f(A)+1+\frac{2P-A-1}{n-2}<{}f(A)+h(A,P)+1+\frac{A-1}{n-2}=f(a)+f(b)+h(a,b).
```

**C2** ($`b=B+P`$ with the same $`P`$; then $`A\ge B`$). By $`U(n,\log_22P)`$ and the induction hypothesis for $`A+B`$, $`f(n)\le f(A)+f(B)+h(A,B)+h(A+B,2P)`$. So $`F(a,b)\ge E_2`$ with

```math
E_2=h(A,P)+h(B,P)+h(a,b)-h(A,B)-h(A+B,2P),\qquad n=A+B+2P.
```

- *$`A\ge B>P`$.* Since $`h(A,P)-h(A,B)=\frac{(B-P)(2A-\theta)}{(A+P-\theta)(A+B-\theta)}`$,

```math
E_2=(B-P)\Bigl[\frac1{B+P-\theta}+\frac{2A-\theta}{(A+P-\theta)(A+B-\theta)}-\frac2{n-\theta}\Bigr]>0:
```

  the first term is larger than $`1/(n-\theta)`$, and the second is at least $`1/(n-\theta)`$ because $`2A\ge A+B`$ and $`A+P<n`$.
- *$`A>P>B`$.* Put $`u=A-P`$, $`v=P-B`$, $`K=2P-\theta`$. Then

```math
h(A,P)+h(B,P)-h(A,B)=\frac{uv}{K+u-v}\Bigl(\frac1{K-v}-\frac1{K+u}\Bigr)\ge0,\qquad h(a,b)-h(A+B,2P)=\frac{2\min(u,v)}{n-\theta}>0.
```

- *$`P>A\ge B`$.* Both numbers have type H, so $`B\ge P/2`$, $`A,B\le P-1`$ and $`P\ge2`$. As before,

```math
E_2=(P-A)\Bigl[\frac1{A+P-\theta}+\frac{2B-\theta}{(P+B-\theta)(A+B-\theta)}-\frac2{n-\theta}\Bigr].
```

  The first term is larger than $`1/(n-\theta)`$. The second is at least $`1/(n-\theta)`$, because $`2B\ge P`$ gives

```math
(2B-\theta)(n-\theta)-(P+B-\theta)(A+B-\theta)\ge2P(P-\theta)-B(A+B-\theta)\ge2P(P-\theta)-(P-1)(2P-2-\theta)=P(4-\theta)-2-\theta\ge0.
```

  (If $`A+B=\theta`$, then $`A=B=1`$, $`\theta=2`$, which is excluded, since then $`a`$ has type U.)

**C3** ($`P=2Q`$, $`a=2Q+A`$, $`b=Q+B`$ with $`Q\le A<2Q`$ and $`Q<B<2Q`$). Put $`u=2Q-A`$ and $`v=B-Q`$, so $`0<u\le Q`$, $`0<v<Q`$ and $`Q\ge2`$. Then $`n=6Q+v-u`$ and $`A+B=3Q+v-u`$. If $`\theta=2`$, then $`v\ge2`$ because $`b`$ does not have type U; hence $`A+B\ge2Q+2`$, and $`A+B`$ does not have type U either. By induction $`f(A)+f(B)\ge f(A+B)-h(A,B)`$.

- *$`v\le u`$.* Put $`C=2Q+v-u=A+B-Q`$, so $`Q<C\le2Q`$. Then $`f(A+B)=f(C)+h(C,Q)`$, and

```math
f(n)\le f(C+2Q)+h(C+2Q,2Q)\le f(C)+h(C,2Q)+h(C+2Q,2Q).
```

  Hence $`F(a,b)`$ is at least

```math
\bigl[h(A,2Q)-h(C,2Q)\bigr]+h(B,Q)+\bigl[h(C,Q)-h(A,B)\bigr]-\frac{2v}{n-\theta}.
```

  The first bracket is $`\frac{v(4Q-\theta)}{(4Q-u-\theta)(4Q-u+v-\theta)}\ge\frac v{n-\theta}`$, since $`v\le u`$ and $`4Q-u<n`$. Next, $`h(B,Q)=\frac v{2Q+v-\theta}>\frac v{n-\theta}`$. The last bracket is $`\frac{2\min(v,Q-u)}{A+B-\theta}\ge0`$. So the sum is positive.
- *$`v\ge u`$.* Put $`C=Q+v-u=A+B-2Q`$, so $`Q\le C<2Q`$. Then $`f(A+B)=f(C)+h(C,2Q)`$, and

```math
f(n)\le f(C+Q)+h(C+Q,4Q)\le f(C)+h(C,Q)+h(C+Q,4Q).
```

  Hence $`F(a,b)`$ is at least

```math
h(A,2Q)+\bigl[h(B,Q)-h(C,Q)\bigr]+\bigl[h(C,2Q)-h(A,B)\bigr]-\frac{2u}{n-\theta}.
```

  Here $`h(A,2Q)=\frac u{4Q-u-\theta}>\frac u{n-\theta}`$. The first bracket is $`\frac{u(2Q-\theta)}{(2Q+v-\theta)(2Q+v-u-\theta)}`$. It is at least $`\frac u{n-\theta}`$, because

```math
(2Q-\theta)(n-\theta)-(2Q+v-\theta)(2Q+v-u-\theta)=4Q(2Q-\theta)-v(2Q+v-u-\theta)\ge Q(5Q-3\theta)>0.
```

  The second bracket is $`\frac{2\min(u,Q-v)}{A+B-\theta}\ge0`$. So the sum is positive.

**C4** ($`a=4Q+r`$, $`b=2Q+r'`$ with $`0<r<2Q`$, $`0<r'<Q`$, $`Q\ge2`$). Here $`A=2Q+r`$, $`P=2Q`$ and $`n=6Q+r+r'`$.

- *$`r\ge Q`$.* Then $`f(a)=f(r)+h(r,2Q)+h(2Q+r,2Q)`$ and $`f(n)\le f(r+b)+h(r+b,4Q)\le f(r)+f(b)+h(r,b)+h(r+b,4Q)`$. The terms at the root give $`h(a,b)-h(r+b,4Q)=\frac{2\min(r,\,2Q-r')}{n-\theta}>0`$. It remains to show $`h(r,2Q)+h(2Q+r,2Q)\ge h(r,b)`$. By (M) and $`b<3Q`$ we may replace $`b`$ by $`3Q`$. After clearing denominators we need

```math
N(\theta):=r(2Q+r-\theta)(3Q+r-\theta)-Q(2r-\theta)(4Q+r-\theta)\ge0.
```

  With $`t=r-Q\ge0`$ we have $`N(\theta)=t\theta^2-2t(r+2Q)\theta+r(2Q^2+5Qt+t^2)`$ and $`N'(\theta)=2t(\theta-r-2Q)\le0`$ for $`\theta\le2`$. So

```math
N(\theta)\ge N(2)=2Q^3+Qt(7Q-12)+t^2(6Q-4)+t^3+4t>0.
```

  All coefficients are positive because $`Q\ge2`$.
- *$`r<Q`$.* Then $`f(a)=f(Q+r)+h(Q+r,Q)+h(A,2Q)`$, $`f(b)=f(Q+r')+h(Q+r',Q)`$, and

```math
f(n)\le f(2Q+r+r')+h(2Q+r+r',4Q)\le f(Q+r)+f(Q+r')+h(Q+r,Q+r')+h(2Q+r+r',4Q).
```

  The terms at the root differ by $`\frac{2r}{n-\theta}>0`$, we have $`h(A,2Q)>0`$, and

```math
\frac r{2Q+r-\theta}+\frac{r'}{2Q+r'-\theta}\ge\frac{|r-r'|}{2Q+r+r'-\theta}.
```

  So $`F(a,b)>0`$.

This completes the induction. $`\square`$

## 5 Proofs of the theorems

Write $`C_\theta(T)=\sum_{n_v>2}(a_v-b_v)/(n_v-\theta)`$.

**Corollary 2.** *Let $`\theta=2`$ or $`\theta\le1`$. Every tree $`T`$ with $`n`$ leaves satisfies $`C_\theta(T)\ge f(n)`$. Equality holds if and only if the split of every inner vertex is one of the equality cases of Proposition 1.*

*Proof.* Add (1) over all inner vertices. All terms $`f`$ except $`f(n)`$ and the values $`f(1)=0`$ at the leaves cancel. $`\square`$

**Theorem A.** Take $`\theta=2`$. Then $`f=m`$, and part 2 is the formula (2). The equality cases are the representative splits and $`(2^k,2)`$. For a number $`s`$ of leaves that is neither $`2^k+1`$ nor $`2^k+2`$, the representative split is the GFB split. For $`s=2^k+1`$ it is $`(2^k,1)`$, which differs from the GFB split when $`k\ge2`$. For $`s=2^k+2`$ it is the GFB split, and $`(2^k,2)`$ is a different split exactly when $`k\ge3`$. This proves part 1.

*Part 3.* Let $`c(n)`$ be the number of optimal trees. In every optimal split one part is a power of two, and that part has only one optimal tree. The parts are different unless $`n`$ is a power of two, so no symmetry has to be considered. Hence $`c(n)=c(A)`$ if $`n`$ has only one optimal split and it is $`(A,P)`$. So $`c(2^k)=c(2^k+1)=1`$, $`c(6)=c(2)=1`$, and $`c(2^k+2)=1+c(2^{k-1}+2)`$ for $`k\ge3`$. This gives $`c(2^k+2)=k-1`$ for $`k\ge2`$. For $`3\le r<2^k`$ choose $`j\le k`$ with $`2^{j-1}\le r<2^j`$. For $`i=k,k-1,\ldots,j+1`$ the only optimal split of $`2^i+r`$ is $`(2^{i-1}+r,2^{i-1})`$, and the only optimal split of $`2^j+r`$ is $`(2^j,r)`$. Indeed none of these numbers is of the form $`2^l+1`$ or $`2^l+2`$, because $`r\ge3`$ remains after the leading binary digit is removed. Hence $`c(2^k+r)=c(r)`$. Repeating this, we arrive at $`c=k-1`$ if the last two digits 1 of $`n`$ stand for $`2^k`$ and $`2`$ with $`k\ge3`$, and at $`c=1`$ otherwise. $`\square`$

**Theorem B.** Let $`G`$ be the GFB tree and $`T`$ any tree with $`n`$ leaves. For $`\theta\le1`$ there is no type U, so all representative splits are GFB splits. By Corollary 2, $`C_\theta(G)\le C_\theta(T)`$, and for $`\theta<1`$ equality holds only for $`T=G`$. For $`\theta=1`$ the only other equality case is $`(2^k,1)`$, which gives the remark after Theorem B.

Let $`C(T)=\sum_v(a_v-b_v)`$ be the Colless index. Multiplying $`C_\theta(G)\le C_\theta(T)`$ by $`-\theta`$ and letting $`\theta\to-\infty`$ gives $`C(G)\le C(T)`$. (This is known, see [CFHRW, Proposition 6].)

The total mass of $`\mu`$ need not be finite, but $`\int\frac{d\mu(\theta)}{3-\theta}\le w(3)<\infty`$ and $`0\le C_\theta(T)\le\frac{C(T)}{3-\theta}`$. So $`\int C_\theta(T)\,d\mu(\theta)`$ is finite for every tree, and

```math
C_w(T)-C_w(G)=\kappa\bigl(C(T)-C(G)\bigr)+\int\bigl(C_\theta(T)-C_\theta(G)\bigr)\,d\mu(\theta)\ge0.
```

If $`T\ne G`$, the integrand is positive for every $`\theta<1`$. So the integral is positive if $`\mu((-\infty,1))>0`$. $`\square`$

**Theorem C.** For $`\alpha=0`$ the weight is constant, and for $`\alpha=1`$ it is $`1/(n-\theta)`$ with $`\theta=0`$. For $`0<\alpha<1`$ the substitution $`c=nt`$ gives

```math
n^{-\alpha}=\frac{\sin\pi\alpha}{\pi}\int_0^\infty\frac{c^{-\alpha}}{n+c}\,dc,
```

which is a representation as in Theorem B with $`\kappa=0`$ and a measure of infinite total mass on $`(-\infty,0)`$. This proves optimality for $`0\le\alpha\le1`$, and uniqueness for $`0<\alpha\le1`$.

Let $`\alpha<0`$ and $`n=6`$. The GFB tree has root split $`(4,2)`$ and $`C_w=2\cdot6^{-\alpha}`$. The tree with root split $`(3,3)`$ has $`C_w=2\cdot3^{-\alpha}`$, which is smaller.

Let $`\alpha>1`$ and $`n=2^k+1`$. For the GFB tree $`C_w=\sum_{i=1}^k(2^i+1)^{-\alpha}\ge3^{-\alpha}`$. The tree with root split $`(2^k,1)`$ and a fully balanced part has $`C_w=(2^k-1)(2^k+1)^{-\alpha}`$, which tends to 0 as $`k\to\infty`$. So the GFB tree is not optimal for large $`k`$. $`\square`$

**A remark on other weights.** All weights in Theorem B are nonincreasing, and $`n\,w(n)`$ is nondecreasing if $`\mu`$ lives on $`(-\infty,0]`$. These two properties alone are not sufficient. The weight $`w(n)=\max\lbrace \frac1n,\frac16\rbrace`$ has both. For $`n=13`$ the GFB tree has $`C_w=\frac13+\frac15+\frac36=\frac{31}{30}`$. The tree with root split $`(7,6)`$, whose parts have the splits $`(4,3)`$ and $`(4,2)`$, with GFB splits below, has $`C_w=\frac13+\frac16+\frac26+\frac16=1`$.

## 6 The Lean proof

The folder `lean/` contains a proof in Lean 4 with Mathlib. It uses no `sorry` and no `native_decide`. The command `#print axioms` lists only `propext`, `Classical.choice` and `Quot.sound` for each theorem in the following table.

| Statement here | Lean | Remark |
|---|---|---|
| Proposition 1 | `TreeBal.main`, `TreeBal.Good.eq` | for $`\theta=2`$ and all real $`\theta\le1`$ |
| Corollary 2 | `le_cost`, `cost_eq_iff`, `exists_good` | on the inductive type `BT` of binary trees |
| Theorem A, part 1 | `thmA`, `good_succ`, `good_other`, `GFB_unique` | `I2` is defined as in Section 1 |
| Theorem A, part 2 | `thmA`, `f_pow`, `f_U`, `f_formula` | |
| Theorem A, part 3 | not formalized | proved in Section 5 and checked for small $`n`$ |
| Theorem B | `thmB` | for weights $`\kappa+\int c(\omega)/(n-\varphi(\omega))\,d\nu(\omega)`$ on any measure space, with $`\kappa\ge0`$, with $`c\ge0`$ and $`\varphi\le1`$ almost everywhere, and with $`c(\omega)/(n-\varphi(\omega))`$ integrable for every $`n\ge3`$; equality forces GFB splits unless $`\varphi=1`$ or $`c=0`$ almost everywhere |
| Theorem C | `thmC`, `thmC_unique` | |
| Proposition 3 | `TreeBalMid.main`, `TreeBalMid.Good.eq`, `Good_unique` | for all real $`1<\theta<2`$ |
| Theorem D | `thmD`, `exists_good`, `good_iff` | uniqueness is up to exchanging children (`Iso`); `good_iff` describes the splits |
| Corollary 4 | `corD` | for finite measures concentrated on $`[1,2]`$ |

The trees in Lean are ordered, that is, the two children of a vertex are distinguished, while the trees in this paper are unordered shapes. Neither `thmB` nor `thmC_unique` asserts equality of ordered trees; their equality conclusion is that every split is a GFB split (`All GFB t`). Together with `GFB_unique`, induction on the number of leaves shows that all such trees represent one unordered shape. Conversely, every unordered shape can be ordered, and the costs and the conditions on the splits do not change when two children are exchanged. So the Lean statements give the uniqueness claims of Theorems B and C. This last step from ordered trees to shapes, and the number of optimal shapes in Theorem A, are not formalized. For Theorem D the step is formalized: `thmD` and `corD` conclude that two optimal trees are related by `Iso`, which means equality up to exchanging children at inner vertices. The Lean proof follows Sections 2 to 5; only the lemmas (G1) and (G2) are arranged a little differently.

Theorem D has its own files, `MidReal`, `MidFun`, `MidMain`, `MidTree`, in the namespace `TreeBalMid`. They do not import the other files and repeat the definitions of trees and costs. In `corD` the endpoints $`\theta=1,2`$ are obtained by continuity in $`\theta`$ and not from Theorems A and B.

The order of the files is `TBReal`, `TBFun`, `TBMain`, `TBTree`, `TBRpow`, and `MidReal`, `MidFun`, `MidMain`, `MidTree`. They were compiled with Lean 4.33.1 and the Mathlib commit named in `README.md`.

## 7 Computations

No proof above depends on a computation. All cost and margin comparisons use exact rational arithmetic. `verify_middle.py` converts its reported minimum margins to floating point only for display.

| Claim | Label | Program | Range | Second program |
|---|---|---|---|---|
| Theorem A: values, sets of root splits, numbers of trees | computation | `verify_minimum.py`, recursion over all splits | $`3\le n\le520`$ | written by the reviewer, $`n\le768`$ |
| Theorem A: minimum and number of optimal trees, from a list of all shapes | computation | `verify_minimum.py` | $`3\le n\le17`$ (24,631 shapes for $`n=17`$) | written by the reviewer, same range |
| Theorem B for $`\theta=1,\frac9{10},\frac12,0,-1,-7,-100,-10^5`$ | computation | `verify_minimum.py` | $`n\le300`$ | written by the reviewer, $`n\le300`$ for $`\theta=1`$ and $`n\le320`$ for the others |
| Final comparison margins of the cases of Sections 3 and 4 that the program implements, including the permitted equalities, for $`\theta=2`$ and the eight values above | computation | `verify_cases.py` | $`1\le b\le a\le250`$ | written by the reviewer, $`3\le b\le a\le300`$ |
| Theorem D for $`\theta=\frac{101}{100},\frac32,\frac{19}{10}`$: sets of root splits | computation | `verify_minimum.py` | $`n\le300`$ | written by the reviewer, $`n\le320`$ |
| Theorem D for $`\theta=1+10^{-6},\frac{101}{100},\frac54,\frac32,\frac74,\frac{199}{100},2-10^{-6}`$: values and sets of root splits | computation | `verify_middle.py`, recursion over all splits | $`3\le n\le400`$ | none; the reviewer ran the same program |
| 20,147 comparison margins of the cases of Section 8 that the program implements, for each of these seven values; none is $`\le0`$ | computation | `verify_middle.py` | $`1\le b\le a\le200`$ | none; the reviewer ran the same program |

Controls. `verify_minimum.py` rejects the claim that the split $`(8,2)`$ is not optimal for $`n=10`$, and the claim that the GFB split is always optimal; for $`n\le40`$ the latter fails exactly at $`n=5,9,17,33`$. `verify_cases.py` reports failures for $`\theta=\frac32`$, where the lemmas (S) and (X) do not apply in the form of Section 3. `verify_middle.py` applies the rule of Theorem D to $`\theta=\frac9{10}`$ and $`\theta=\frac{21}{10}`$ for $`n\le40`$; both fail, first at $`n=5`$ and $`n=10`$. The reviewer confirmed these two failures with a separate program that lists all shapes. The checks of margins do not cover every intermediate estimate of the proofs.

A reader can check small cases by hand from the table in Section 1.

## 8 Weights between the two ranges

Let $`1<\theta<2`$. We prove Theorem D by the method of Sections 2 to 4.

**Types.** We use the types of Section 2, but type U is now used for all $`\theta`$ in $`(1,2)`$: every number $`2^p+1`$ with $`p\ge1`$ has type U and the representative split $`(1,2^p)`$. So the number $`r`$ in type L and the number $`A`$ in type H are at least 2. Define $`f`$ by the representative splits as before. Then

```math
f(2^p+1)=h(2^p,1)=\frac{2^p-1}{2^p+1-\theta}<1,
```

and this increases with $`p`$.

**Proposition 3.** *Let $`1<\theta<2`$. Then $`F(a,b)\ge0`$ for all $`a,b\ge1`$, and equality holds only if $`(a,b)`$ is, up to order, the representative split of $`a+b`$.*

*What carries over.* The digit formula (2) holds for $`r\ge2`$, and (M) holds.

- (S): for $`b\ge2`$ the increments $`\frac{(D-b)(b-\theta)}{(2D+b-\theta)(D+b-\theta)}`$ are positive, so $`F(2^k,b)\ge0`$ with equality only for $`2^k\le2b`$. For $`b=1`$, $`(2^k,1)`$ is the representative split.
- (X)(i) and (ii) hold for $`b\ge2`$, since then $`b>\theta`$.
- (X)(iii) holds with $`E>0`$ for $`b\ge3`$. The factor $`2Pb-\theta T+\theta^2`$ decreases strictly in $`\theta`$ on $`(1,2)`$, because $`T>2\theta`$, and it is nonnegative at $`\theta=2`$.
- (3) and the cases C2, C3 and C4 use only $`\theta\le2`$ and the fact that no type U occurs in them. As for $`\theta=2`$, the remainders are then at least 2. In C2 with $`P>A`$ this gives $`P\ge4`$. In C3 the number $`A+B`$ satisfies $`2Q+2\le A+B<4Q`$, so it is not of type U.

It remains to replace (G) and (G2) and to treat type U.

**(G′)** *Let $`a=P+r`$ with $`P=2^p`$ and $`1\le r<P`$. Then*

```math
f(a+1)-f(a)<{}h(P,1)-\frac2{a+P+1-\theta}.
```

*Proof.* By induction on $`a`$. Let $`r=1`$, so $`f(a)=h(P,1)`$. If $`P=2`$, then $`f(4)=0`$ and the claim is $`\frac2{6-\theta}<\frac2{3-\theta}`$. If $`P\ge4`$, then $`f(P+2)\le h(P,2)<h(P,1)`$ by (S), and

```math
h(P,1)\ge\frac3{5-\theta}>\frac2{10-\theta}\ge\frac2{2P+2-\theta}.
```

Let $`r\ge2`$ and $`J/2\le r<J=2^j\le P`$. By (2) for $`r`$ and $`r+1`$,

```math
f(a+1)-f(a)=f(r+1)-f(r)-\frac{2J-\theta}{(J+r-\theta)(J+r+1-\theta)}+\sum_{K=2J,4J,\dots,P}\frac{K-\theta}{(K+r-\theta)(K+r+1-\theta)}.
```

When $`P`$ is replaced by $`K=2P`$, the left side of the claim increases by $`\frac{K-\theta}{(K+r-\theta)(K+r+1-\theta)}`$. The right side increases by at least $`\frac{2K}{(K+r+1-\theta)(2K+r+1-\theta)}`$, because $`h(K,1)\ge h(P,1)`$. The second number is larger, because

```math
2K(K+r-\theta)-(K-\theta)(2K+r+1-\theta)=Kr+K(\theta-1)+\theta(r+1-\theta)>0.
```

So it suffices to treat $`P=J`$. Put $`Q=J/2`$.

- If $`r=Q`$, then $`f(r+1)-f(r)=h(Q,1)\le h(J,1)`$. It remains to see that $`\frac2{5Q+1-\theta}<\frac{4Q-\theta}{(3Q-\theta)(3Q+1-\theta)}`$. After multiplication by the denominators the difference of the two sides is $`2Q^2-2Q+3Q\theta+\theta-\theta^2>0`$.
- If $`r>Q`$, then by induction $`f(r+1)-f(r)<h(Q,1)-\frac2{r+Q+1-\theta}<h(J,1)-\frac2{2J+r+1-\theta}`$, and the remaining term is negative. $`\square`$

*The split $`(a,1)`$.* If $`a=P+r`$ is not a power of two, then $`h(a,1)>h(P,1)`$. So (G′) gives $`F(a,1)>0`$.

**(G2′)** *Let $`a`$ have type L. If $`F\ge0`$ for all smaller sums than $`a+2`$, then $`F(a,2)>0`$.*

*Proof.* Let $`a=2^p+r`$ with $`2\le r<2^{p-1}`$ and $`J/2\le r<J`$. For $`x\ge2`$ we have $`h(x,2)=1-\frac{4-\theta}{x+2-\theta}`$.

*Case $`r+2\le J`$.* By assumption $`f(r+2)-f(r)\le h(r,2)`$. By (2),

```math
S_p(r+2)-S_p(r)=-\frac{2(2J-\theta)}{(J+r-\theta)(J+r+2-\theta)}+\sum_{K=2J,\dots,2^p}\frac{2(K-\theta)}{(K+r-\theta)(K+r+2-\theta)}<\sum_{K=2J,\dots,2^p}\frac2K=\frac2J-\frac2{2^p}.
```

On the other hand, with $`x=r+2-\theta\le J`$,

```math
h(a,2)-h(r,2)=\frac{(4-\theta)\,2^p}{x(2^p+x)}\ge2\Bigl(\frac1J-\frac1{2^p+J}\Bigr)\ge\frac2J-\frac2{2^p}.
```

Adding these gives $`f(a+2)-f(a)<h(a,2)`$.

*Case $`r=J-1`$.* Then $`J\ge4`$, $`2J\le2^p`$ and $`a\ge11`$. In $`S_p(J+1)-S_p(J-1)`$ the terms with $`K\le2J`$ add up to

```math
h(2J,J+1)-h(J,J-1)-\frac{J-1}{3J-1-\theta}<0,\qquad\text{because}\quad h(2J,J+1)=\frac{J-1}{3J+1-\theta}.
```

The other terms add up to less than $`\sum_{K\ge4J}\frac2K=\frac1J\le\frac14`$, where $`K`$ runs through powers of two. Moreover $`f(J+1)<1`$. For $`J\ge8`$ the representative split of $`J-1`$ is $`(J/2-1,J/2)`$, so $`f(J-1)\ge f(J/2-1)`$; repeating this we get $`f(J-1)\ge f(3)=\frac1{3-\theta}>\frac12`$. Hence

```math
f(a+2)-f(a)<1-\frac12+\frac14=\frac34<1-\frac{4-\theta}{a+2-\theta}=h(a,2).
```

The last inequality holds because $`\frac{4-\theta}{a+2-\theta}\le\frac{4-\theta}{13-\theta}<\frac14`$ for $`\theta>1`$. $`\square`$

*Proof of Proposition 3.* For representative splits, equality is the definition of $`f`$. For all other pairs we show $`F(a,b)>0`$ by the induction of Section 4, in the same order and with the same division into cases. The changes are these.

*One part is a power of two* (Section 4.1). For $`b=1`$ use (G′), and for $`b=2`$ and type L use (G2′). If $`x=P+1`$ has type U and $`b=P`$, then

```math
F(P+1,P)=h(P,1)+h(P+1,P)-h(2P,1)=\frac{(P-1)(\theta-1)}{(P+1-\theta)(2P+1-\theta)}>0.
```

This is a place where $`\theta>1`$ is needed. If $`x`$ has type U and $`2\le b<P`$, use (X)(i) with $`A=1`$.

*Two equal parts of type U* (Section 4.2). By (S),

```math
f(2P+2)\le h(2P,2)=\frac{2(P-1)}{2P+2-\theta}<\frac{2(P-1)}{P+1-\theta}=2f(P+1).
```

*The case $`b<P`$ in Section 4.2.* Here $`b\ge3`$ and $`E>0`$ always, so (4) suffices.

*C5* ($`b=P+1`$, $`a=P+r`$, $`2\le r<P`$). By $`U(n,p)`$ and (G′), where $`a+P+1=n`$,

```math
f(n)\le f(a+1)+\frac{r+1}{n-\theta}<{}f(a)+h(P,1)+\frac{r-1}{n-\theta}=f(a)+f(b)+h(a,b).
```

*C6* ($`a=A+P`$, $`b=P+1`$, $`P<A<2P`$; then $`P\ge4`$). By $`U(n,\log_22P)`$ and the induction hypothesis for $`A+1`$, $`f(n)\le f(A)+h(A,1)+h(A+1,2P)`$. So

```math
F(a,b)\ge h(A,P)-\bigl(h(A,1)-h(P,1)\bigr)+\frac{2(A-P)}{n-\theta}.
```

Here

```math
h(A,1)-h(P,1)=\frac{(2-\theta)(A-P)}{(A+1-\theta)(P+1-\theta)}<\frac{A-P}{A+P-\theta}=h(A,P),
```

because $`2-\theta<1`$ and $`(A+1-\theta)(P+1-\theta)>3(A-1)\ge2A-1>A+P-\theta`$. So $`F(a,b)>0`$. $`\square`$

*Proof of Theorem D.* Add (1) over all inner vertices, as in Corollary 2. This gives $`C_\theta(T)\ge f(n)`$, with equality if and only if every inner vertex has its representative split. There is exactly one such tree for every $`n`$. The representative split is $`(2^k,1)`$ for $`2^k+1`$ leaves and the GFB split otherwise; for 3 leaves the two agree. $`\square`$

**Corollary 4 (proof; also in Lean).** *Let $`\mu`$ be a finite positive measure on $`[1,2]`$ and*

```math
w(n)=\int_{[1,2]}\frac{d\mu(\theta)}{n-\theta}\qquad(n\ge3).
```

*Then $`D_n`$ minimizes $`C_w`$ for every $`n`$. If $`\mu((1,2))>0`$, it is the only minimizer.*

*Proof.* The tree $`D_n`$ is optimal for $`\theta=1`$ by the remark after Theorem B, for $`\theta=2`$ by Theorem A, and for $`1<\theta<2`$ by Theorem D. For $`s\ge3`$ and $`1\le\theta\le2`$ we have $`0<\frac1{s-\theta}\le1`$, so all integrals are finite, and

```math
C_w(T)-C_w(D_n)=\int_{[1,2]}\bigl(C_\theta(T)-C_\theta(D_n)\bigr)\,d\mu(\theta)\ge0.
```

If $`T\ne D_n`$, the integrand is positive for every $`\theta`$ in $`(1,2)`$. $`\square`$

**The two ends.** Let $`C_\theta(a,b)`$ be the value for the tree with root split $`(a,b)`$ and the splits of Theorem D below the root. Then

```math
C_\theta(3,2)-C_\theta(4,1)=\frac{\theta-1}{(3-\theta)(5-\theta)},\qquad C_\theta(8,2)-C_\theta(6,4)=\frac{2(2-\theta)}{(10-\theta)(6-\theta)}.
```

So the GFB split $`(3,2)`$ becomes optimal at $`\theta=1`$, and the split $`(8,2)`$ becomes optimal at $`\theta=2`$. The rule of Theorem D fails on both sides of $`[1,2]`$: for $`\theta<1`$ the tree with root split $`(4,1)`$ is not optimal, and for $`2<\theta<3`$ the tree with root split $`(6,4)`$ is not.

**What is not known to us.** We do not know a simple description of all weights for which the GFB tree is optimal. For each $`n`$ they form a convex cone, since $`C_w`$ is linear in $`w`$.

## 9 Earlier work and searches

- [FHKKW] states the three problems of Theorem A as open. The authors' web site on tree balance had the same statement for $`I_2`$ when we read it on 2026-12-24.
- [CFS, Theorem 4.1] proves that the GFB tree is the only minimizer of $`\sum_vf(n_v)`$ for strictly increasing and strictly concave $`f`$. The index $`I_2`$ is not of this form: it depends on both parts of a split. According to [BR, Appendix A.10], it cannot be expressed by the numbers $`n_v`$ alone.
- [CFHRW] determines the least Colless index and all trees that attain it, and proves that the GFB tree is one of them (Proposition 6). An earlier version of a part of this is [CR].
- [BR] studies the mean and variance of $`I_2`$ and other indices in random models. We found no statement about the minimum of $`I_2`$ there.

On 2026-12-24 we searched the web, the catalogue of DataCite, the listing of arXiv abstracts with the word "Colless", and the repositories on GitHub, with combinations of "equal weights Colless", "I2 index", "minimum", "minimal trees", "greedy from the bottom" and "GFB". The reviewer searched the web, pages of OEIS, and the issues and pull requests of two repositories with AI-produced mathematics. The catalogue of DataCite was searched again on the same day, after the proof of Theorem D, with the word "Colless" combined with "minimum", "minimal", "weight" and "optimal", and with "greedy from the bottom". We did not find Theorem A, B, C or D in these places. The searches were not exhaustive. The book version of [FHKKW] was not read; its proposition number is taken from the authors' web site.

## 10 Provenance

- Statements, proofs, first programs, and the Lean proof: Claude.
- Review (report ANS-409): Codex. Taken over from it: the corrected description after Theorem C; the conventions on trees and on $`m(1)=m(2)=0`$; the separate treatment of $`h(1,1)`$ in (M); the exact formula in the second case of (G2); the shorter argument for $`N(\theta)>0`$ in C4; the justification of Theorem B for measures of infinite total mass; the weight $`\max\lbrace \frac1n,\frac16\rbrace`$; the two comparisons in Section 8; and corrections to the references.
- Review of the proof of Theorem D (report ANS-437): Codex. The statement and the proof in Section 8 are by Claude. Taken over from the report: parts of the wording of Section 8, the explicit reason for $`f(J-1)\ge f(3)`$ in (G2′), the remark on $`A+B`$ in C3, and the description of what `verify_middle.py` checks. The confirmation report ANS-457 (Codex) supplied the description of the arithmetic at the beginning of Section 7.
- A second AI session wrote a separate program for the recursion. It agrees with Theorem A for $`n\le300`$, and with Theorem B for $`\theta=1,\frac12,0,-3`$ and $`n\le130`$.
- This text and the three programs in `programs/`: Claude, after the review ANS-409.

## References

- [BR] Bauman and Rosenberg, Basis statistics for phylogenetic tree shape: tree balance formulas beyond expectations, arXiv:2610.40894 (2026).
- [CFHRW] T. M. Coronado, M. Fischer, L. Herbst, F. Rosselló, K. Wicke, On the minimum value of the Colless index and the bifurcating trees that achieve it, arXiv:1907.05064.
- [CFS] Cleary, Fischer and St. John, The GFB tree and tree imbalance indices, *Bulletin of Mathematical Biology* (2025), arXiv:2502.12854.
- [CR] T. M. Coronado, F. Rosselló, The minimum value of the Colless index, arXiv:1903.11670.
- [FHKKW] M. Fischer, L. Herbst, S. Kersting, L. Kühn, K. Wicke, Tree balance indices: a comprehensive survey, arXiv:2109.12281; book: Springer, 2023, ISBN 978-3-031-39799-8. Web site: <https://treebalance.wordpress.com>.

## Changes

- Version 1 (2026-12-24): first public version. It contains the corrections from ANS-409, ANS-424, ANS-437 and ANS-457. In the text reviewed in ANS-424, Theorem D was a conjecture.
