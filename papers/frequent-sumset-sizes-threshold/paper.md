# A better threshold for the h most frequent sumset sizes

2026-12-26 (version 1)

> **Status.** AMR-2026-128. Written by AI; not peer reviewed; no human has checked the proofs. The argument is from an OpenAI Codex answer ([ANS-822](../../reviews/ANS-822-codex-hunt-addcomb.md), §3). Claude re-read it line by line, shortened the constant, and wrote a separate program for the checks in Section 6. One review by another OpenAI Codex run ([ANS-909](../../reviews/ANS-909-codex-review-addfreq-128.md)) found Theorems 1 and 2 and both lemmas correct; the changes of attribution and wording made after it were not reviewed again. The reviewer could not complete the search for earlier work. The improvement is in the growth of the bound in $`h`$: the constant is very large, and for small $`h`$ the bound printed in the source is smaller. The optimal exponent is not determined. Novelty is not claimed.

## Abstract

For $`h\ge2`$, $`k\ge3`$ and large $`q`$, the $`h`$ sizes of $`hA`$ that occur most often among the $`k`$-element subsets $`A`$ of $`\{1,\dots,q\}`$ are known explicitly. Awan, Miller, Nguyen, Senger and Wong asked whether their bound, of order $`h^{2k-1}`$, on the $`q`$ from which this holds can be improved. We show that for fixed $`k\ge4`$ it can be taken of order $`h^{2k-4}`$. We also record that for $`k=3`$ the exact threshold is $`h+2`$, which follows shortly from known results. The two ingredients are a count of the sets satisfying two independent short relations, using a reduced basis of the plane they span, and a family of at least $`s^2/36`$ relations of each weight $`s`$.

## 1. The question and the results

Put $`[q]=\{1,\dots,q\}`$,

```math
M_{j,k}=\binom{j+k-1}{k-1}\ (j\ge0),\qquad M_{-1,k}=0,\qquad P_\ell=M_{h,k}-M_{\ell-1,k}\quad(0\le\ell<{}h).
```

$`hA`$ is the set of sums of $`h`$ elements of $`A`$, repetition allowed. Let $`q_0(h,k)`$ be the smallest integer such that for every $`q\ge q_0(h,k)`$ the $`h`$ most frequent values of $`\lvert hA\rvert`$, $`A\in\binom{[q]}{k}`$, are precisely $`P_0,\dots,P_{h-1}`$, that is, each of them occurs more often than every other value. The source [AMNSW], §5.2, Question 1, states $`q_0(h,k)\le 2^kk!\,h(2h+1)^{2k-2}+1`$ and asks: "Can this bound be improved? How fast can $`h`$ grow with $`q`$ while the conclusion still holds?"

**Theorem 1.** For all $`k\ge4`$ and $`h\ge2`$,

```math
q_0(h,k)\le C_k\,h^{2k-4}+1,\qquad C_k=3600\cdot144^{\,k-1}.
```

**Theorem 2.** For all $`h\ge2`$, $`q_0(h,3)=h+2`$.

Theorem 1 is the main result. Theorem 2 follows shortly from known results: [Sh], Corollary 2.7, gives all sizes of $`hA`$ for three-element sets with the witnesses $`\{0,1,s\}`$, and [AMNSW], Remark 5.2, gives the weight of the primitive relation. We include the short proof because we did not find the threshold stated.

So for fixed $`k\ge4`$ the conclusion holds whenever $`q>C_kh^{2k-4}`$, in particular when $`h=o(q^{1/(2k-4)})`$; for $`k=4`$ the exponent is $`1/4`$, against $`1/7`$ in Corollary 4.1 of the source. The constants are not optimised. For $`k=4`$ the bound of Theorem 1 is smaller than the printed one only from about $`h=75`$ on.

A lower bound of smaller order is immediate: $`P_0=M_{h,k}`$ must occur, and $`hA\subseteq[h,hq]`$, so $`q_0(h,k)\ge1+\lceil(M_{h,k}-1)/h\rceil`$, of order $`h^{k-2}`$.

## 2. Relations

For $`d\in\mathbb Z^k`$ with $`\sum d_i=0`$ let $`w(d)=\sum_{d_i>0}d_i=\frac12\lVert d\rVert_1`$. Let $`\mathcal R`$ be the set of primitive such $`d\ne0`$ with $`w(d)\le h`$ and first nonzero entry positive. For $`a\in[q]^k`$ (entries may repeat) let $`r(a)=\#\{d\in\mathcal R: d\cdot a=0\}`$.

**Lemma 1.** If $`r(a)=0`$ then $`\lvert hA\rvert`$, computed on multiplicity vectors, equals $`M_{h,k}`$. If $`r(a)=1`$ with relation $`d`$ and $`s=w(d)`$, it equals $`M_{h,k}-M_{h-s,k}`$.

Here "computed on multiplicity vectors" means the number of distinct values of $`x\cdot a`$ for $`x\in\mathbb Z_{\ge0}^k`$, $`\sum x_i=h`$; for distinct entries this is $`\lvert hA\rvert`$.

*Proof.* Two such $`x`$ with the same value differ by a zero-sum vector orthogonal to $`a`$ of weight at most $`h`$, hence by an integer multiple of an element of $`\mathcal R`$. This gives the first claim. In the second, each set of $`x`$ with a given value is a chain with step $`d`$ (the intermediate points are nonnegative by convexity). The edges of these chains are $`z+d^-\to z+d^+`$ with $`z\ge0`$, $`\sum z_i=h-s`$. Vertices minus edges is the number of chains. $`\square`$

This is the one-relation lemma of the source (Lemma 3.6), going back to O'Bryant.

## 3. Tuples with two relations

**Lemma 2.** Let $`k\ge4`$, $`m=k-1`$, $`q\ge2h^2`$ and $`B_k=50\cdot72^{k-1}`$. Then

```math
\sum_{a\in[q]^k,\ r(a)\ge2} r(a)\ \le\ B_k\,h^{2k-4}q^{k-2}.
```

*Proof.* Put $`H=\sqrt2\,h`$. Every $`d\in\mathcal R`$ has Euclidean length at most $`H`$. If $`r(a)\ge2`$, each relation $`d`$ of $`a`$ lies, together with a second one, in a plane $`W`$ spanned by elements of $`\mathcal R`$ and orthogonal to $`a`$. So it suffices to sum, over all such planes $`W`$, the number of $`a`$ orthogonal to $`W`$ times the number of elements of $`\mathcal R`$ in $`W`$.

Let $`L=W\cap\mathbb Z^k`$, let $`u`$ be a shortest nonzero vector of $`L`$ and $`v`$ a shortest vector of $`L`$ independent of $`u`$, with lengths $`U\le V`$. As $`W`$ contains two independent vectors of $`\mathcal R`$, $`V\le H`$. Comparing $`v`$ with $`v\pm u`$ gives $`\lvert u\cdot v\rvert\le U^2/2`$.

*(a) $`u,v`$ is a basis of $`L`$.* Otherwise some $`\alpha u+\beta v\in L`$ outside $`\mathbb Zu+\mathbb Zv`$ has $`\lvert\alpha\rvert,\lvert\beta\rvert\le\frac12`$. If $`\beta=0`$ it is nonzero and shorter than $`u`$. If $`\beta\ne0`$ it is independent of $`u`$ and, by the triangle inequality and independence, shorter than $`v`$.

*(b) Minors.* Let $`D`$ be the largest absolute value of a $`2\times2`$ minor of the matrix with rows $`u,v`$. The squared area $`U^2V^2-(u\cdot v)^2`$ is at least $`\frac34U^2V^2`$, and equals the sum of the squared minors, which is at most $`\binom k2D^2`$. Each minor is at most the area. Hence

```math
\tfrac{\sqrt3}{2}\,UV\le\sqrt{\tbinom k2}\,D,\qquad D\le UV\le 2h^2\le q.
```

*(c) Counting $`a`$.* Since $`L`$ is saturated, the columns of the matrix with rows $`u,v`$ generate $`\mathbb Z^2`$: otherwise some combination $`\alpha u+\beta v`$, not both coefficients divisible by a prime $`p`$, would vanish modulo $`p`$, and $`(\alpha u+\beta v)/p`$ would be a point of $`L`$ outside $`\mathbb Zu+\mathbb Zv`$. Let $`T`$ be the two pivot columns attaining $`D`$ and $`F`$ the other columns. The equations are $`Ta_P=-Fa_F`$. The map $`a_F\mapsto Fa_F`$ from $`(\mathbb Z/D)^{k-2}`$ to $`\mathbb Z^2/T\mathbb Z^2`$, a group of order $`D`$ annihilated by $`D`$, is onto. So exactly $`D^{k-3}`$ residue classes of $`a_F`$ allow an integral $`a_P`$, which is then unique. Covering $`[q]^{k-2}`$ by $`\lceil q/D\rceil^{k-2}`$ boxes of side $`D`$ and using $`D\le q`$,

```math
\#\{a\in[q]^k: a\perp W\}\le D^{k-3}\lceil q/D\rceil^{k-2}\le\frac{2^{k-2}q^{k-2}}{D}\le\frac{2^{k-1}\sqrt{\binom k2}\,q^{k-2}}{UV}.
```

*(d) Counting relations in $`W`$.* If $`x=iu+jv`$ has length at most $`H`$, then $`\lvert i\rvert\cdot\mathrm{area}(u,v)=\mathrm{area}(x,v)\le HV`$, so $`\lvert i\rvert\le 2H/(\sqrt3U)`$, and likewise $`\lvert j\rvert\le 2H/(\sqrt3 V)`$. Since $`H\ge V\ge U`$, there are at most $`25H^2/(UV)`$ such $`x`$.

*(e) Summing.* The pair $`(u,v)`$ determines $`W`$, so the sum over planes of $`1/(U^2V^2)`$ is at most $`\bigl(\sum_x\lVert x\rVert^{-2}\bigr)^2`$, over nonzero zero-sum $`x`$ with $`\lVert x\rVert\le H`$. Sorting by $`j=\max_{i\le m}\lvert x_i\rvert`$ (the last coordinate is determined),

```math
\sum_x\frac1{\lVert x\rVert^2}\le\sum_{1\le j\le H}\frac{(2j+1)^m-(2j-1)^m}{j^2}\le 2m\,3^{m-1}\sum_{j\le H}j^{m-3}\le 2m\,3^{m-1}H^{m-2}.
```

Multiplying (c), (d) and (e), the sum in the lemma is at most

```math
25\cdot 2^{m}\sqrt{\tbinom{m+1}2}\,(2m\,3^{m-1})^2\,H^{2m-2}\,q^{k-2}.
```

With $`H^{2m-2}=2^{m-1}h^{2k-4}`$ the coefficient is $`50\cdot36^{m}m^2\sqrt{\binom{m+1}2}/9`$. It is at most $`50\cdot72^m`$ because $`\sqrt{\binom{m+1}2}\le m`$ and $`m^3\le 9\cdot2^m`$ for $`m\ge3`$. $`\square`$

## 4. Proof of Theorem 1

Let $`q>C_kh^{2k-4}`$. Then $`q\ge2h^2`$. Let $`f(n)`$ be the number of $`A\in\binom{[q]}{k}`$ with $`\lvert hA\rvert=n`$. Tuples with distinct entries count each set $`k!`$ times.

**Other values.** A tuple with distinct entries and $`r(a)=0`$ gives $`P_0`$. If $`r(a)=1`$ then $`s=w(d)\ge2`$, because weight 1 means two equal entries; by Lemma 1 the size is $`M_{h,k}-M_{h-s,k}=P_{h-s+1}`$. So every unlisted value $`n`$ comes only from tuples with $`r(a)\ge2`$, and by Lemma 2, $`k!\,f(n)\le B_kh^{2k-4}q^{k-2}`$.

**The values $`P_{h-s+1}`$, $`2\le s\le h`$.** Consider

```math
d=(s,\,-i,\,-j,\,i+j-s,\,0,\dots,0),\qquad 1\le i,j\le b=\lfloor s/2\rfloor,\quad\gcd(i,j,s)=1.
```

These are distinct elements of $`\mathcal R`$ of weight $`s`$ with support at least three. There are at least $`s^2/36`$ of them: at most $`\sum_{n\ge2}\lfloor b/n\rfloor^2\le\frac34b^2`$ pairs $`(i,j)`$ have a common factor, and $`b\ge s/3`$. For each, let $`a_2,\dots,a_k`$ run through $`[s\lfloor q/s\rfloor]`$ and put $`a_1=(ia_2+ja_3+(s-i-j)a_4)/s`$. Since $`\gcd(i,j,s)=1`$, exactly a proportion $`1/s`$ of the choices make $`a_1`$ an integer, and then $`a_1`$ lies in the range. As $`q\ge 2s`$, this gives at least $`q^{k-1}/(2^{k-1}s)`$ tuples with $`d\cdot a=0`$.

Discard the tuples with two equal entries (they have a second relation of weight 1) and all other tuples with $`r(a)\ge2`$. The number of pairs $`(a,d)`$ lost is at most the sum in Lemma 2. Each remaining tuple has exactly one relation, so it is counted once, has distinct entries, and has size $`P_{h-s+1}`$. Therefore

```math
k!\,f(P_{h-s+1})\ge\frac{s^2}{36}\cdot\frac{q^{k-1}}{2^{k-1}s}-B_kh^{2k-4}q^{k-2}.
```

This exceeds $`B_kh^{2k-4}q^{k-2}`$ as soon as $`q>72\cdot 2^{k-1}B_kh^{2k-4}/s`$, and $`C_k=72\cdot2^{k-1}B_k`$.

**The value $`P_0`$.** There are at most $`(2h+1)^{k-1}`$ elements in $`\mathcal R`$ and each equation has at most $`q^{k-1}`$ solutions, so $`k!\,f(P_0)\ge q^k-(2h+1)^{k-1}q^{k-1}`$ (tuples with equal entries are excluded automatically). Since $`q>C_kh^{2k-4}`$ and $`h^{k-1}\le h^{2k-4}`$, this exceeds $`q^k/2`$, which exceeds $`B_kh^{2k-4}q^{k-2}`$. $`\square`$

## 5. Proof of Theorem 2

For distinct $`a_1,a_2,a_3`$ the zero-sum vectors orthogonal to $`a`$ form a lattice of rank one, so $`r(a)\le1`$ and every set has one of the sizes $`P_\ell`$. For $`2\le s\le h`$ the set $`\{1,2,s+1\}`$ has the primitive relation $`(s-1,-s,1)`$ of weight $`s`$, and $`\{1,2,h+2\}`$ has none of weight at most $`h`$. So for $`q\ge h+2`$ all $`h`$ listed values occur and no other value does. For $`q=h+1`$ every triple $`a<b<c`$ has a relation of weight $`(c-a)/\gcd(b-a,c-a)\le h`$, so $`P_0`$ does not occur. $`\square`$

The source lists 5 and 6 as possible values of $`q_0(3,3)`$ and $`q_0(4,3)`$, from computation for $`q\le120`$. Theorem 2 confirms both for all $`q`$.

## 6. Checks by computer

`programs/check.py` (standard library, exact integers; output in `programs/check.out`) builds sumsets directly and finds relations by exhaustion. It checks Lemma 1 on all sets for six triples $`(h,k,q)`$; Theorem 2 for $`h\le10`$, $`q\le45`$; the count $`s^2/36`$ for $`s\le600`$; and evaluates the sum of Lemma 2 for $`k=4`$, $`q=40`$, $`h\le5`$, where its ratio to $`h^4q^2`$ is below 6 (far below $`B_4`$; the case $`h=5`$ has $`q<2h^2`$ and so lies outside the hypothesis of the lemma). A deliberately wrong size formula is rejected. The checks do not test Theorem 1 at its threshold, which is out of reach.

Observation only: for $`k=4`$ and $`q\le60`$ the last $`q`$ at which the conclusion fails is $`7,15,23,35`$ for $`h=2,3,4,5`$. Nothing is claimed beyond $`q=60`$. The first two agree with the source's table.

## 7. Earlier work

- [AMNSW] proves the frequency pattern, the one-relation lemma and the bound that Question 1 asks to improve. Its argument bounds the sets with two relations by $`(2h+1)^{2k-2}q^{k-2}/2`$ and uses one relation of each weight.
- Senger [S] treats $`k=4`$. His Theorem 2 gives lower bounds $`\Omega(h^{-5}q^3)`$ and upper bounds $`O(h^{13}q^2)`$ for $`q`$ large in terms of $`h`$.
- Shin [Sh], Corollary 2.7, treats three-element sets (see Section 1). Theorem 11.6 gives the frequencies for fixed $`h,k`$ with exact leading constants as $`q\to\infty`$. The error terms are $`O_{h,k}`$, so no threshold in $`h`$ follows from that statement, and Remark 11.13 there notes that the errors are not uniform enough for a joint regime $`h=h(q)`$. The same theorem gives the limit asked for in the first part of Question 2 of [AMNSW]; we claim nothing about Question 2. Its eventual monotonicity was refuted earlier [T].
- Searched on 2026-12-26 (JST) without finding an improvement of the threshold: DataCite (topic words; creator "He, Zixuan"), the OpenAlex list of works citing [AMNSW], arXiv abstract search for "sumset sizes", and issue search or file lists in several public repositories of AI-assisted mathematics (GitHub rate limits left this incomplete). Semantic Scholar refused the requests.

## References

- [AMNSW] S. A. Awan, S. J. Miller, L. Nguyen, S. Senger, E. Wong, *Gaps in the Most Frequent Sizes of Integer Sumsets*, [arXiv:2611.07303v2](https://arxiv.org/abs/2611.07303v2).
- [S] S. Senger, *Triangular gaps in the most frequent sizes of hA for |A| = 4*, [arXiv:2511.03008](https://arxiv.org/abs/2511.03008).
- [Sh] H. Shin, *Iterated-sumset spectra: the complete exponent law and its rank geometry*, [arXiv:2609.01690v1](https://arxiv.org/abs/2609.01690v1).
- [T] [the-omega-institute/trureturing, issue 36584](https://github.com/the-omega-institute/trureturing/issues/36584).
