# A better threshold for the h most frequent sumset sizes

2026-12-26 (version 2)

> **Status.** AMR-2026-128. Written by AI; not peer reviewed; no human has checked the proofs. The argument is from an OpenAI Codex answer ([ANS-822](../../reviews/ANS-822-codex-hunt-addcomb.md), §3). Claude re-read it line by line, shortened the constant, and wrote separate programs for the checks in Sections 6 and 7. One review by another OpenAI Codex run ([ANS-909](../../reviews/ANS-909-codex-review-addfreq-128.md)) found Theorems 1 and 2 and both lemmas correct; the changes of attribution and wording made after it were not reviewed again. **Section 7 (exact values of $`q_0(h,4)`$ for $`h\le27`$) was added after that review.** A second review, [ANS-948](../../reviews/ANS-948-codex-review-addfreq-128v2.md), checked Lemma 3 and independently reproduced all 26 thresholds using integer bounds for the tail; it found one wrong sentence (the least frequent listed size at $`h=25`$). A third review, [ANS-971](../../reviews/ANS-971-codex-confirm-addfreq-128.md), checked the changes made after that: the corrected sentence, the integer test of the tail (rounding direction and 128-bit arithmetic), and the wording about signs, and found all of them correct; it reproduced all 26 thresholds with a separate program (the unmodified program was run to completion for 23 of the 26 rows within its budget). The reviewers of ANS-909 and ANS-948 could not complete the search for earlier work, so it remains incomplete. The improvement is in the growth of the bound in $`h`$: the constant is very large, and for small $`h`$ the bound printed in the source is smaller. The optimal exponent is not determined. Novelty is not claimed.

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

Section 7 adds exact values of $`q_0(h,4)`$ for $`2\le h\le27`$ by computer.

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

## 7. Exact values for $`k=4`$

The method of this section, a tail bound from an upper bound $`Eq^2`$ for every single unlisted frequency, is that of the review [ANS-909](../../reviews/ANS-909-codex-review-addfreq-128.md), §4, which obtained $`q_0(h,4)`$ for $`h\le5`$. We re-derived the argument and replaced the enumeration by one that reaches larger $`h`$.

**Planes and lines.** Write a four-element set as $`\{a_0,\,a_0+x,\,a_0+x+y,\,a_0+x+y+z\}`$ with $`x,y,z\ge1`$. A zero-sum vector $`d\in\mathbb Z^4`$ is $`d=(-a,\,a-b,\,b-c,\,c)`$, and $`d`$ is orthogonal to the set exactly when $`ax+by+cz=0`$. So the elements of $`\mathcal R`$ that can occur correspond to the primitive planes, up to sign, with $`(a,b,c)`$ having both a strictly positive and a strictly negative entry, and $`\lvert a\rvert+\lvert a-b\rvert+\lvert b-c\rvert+\lvert c\rvert\le 2h`$. Let $`R`$ be their number. A set on two different planes has $`(x,y,z)`$ on their line of intersection, that is, $`(x,y,z)=g\,\lambda`$ with $`g\ge1`$ and $`\lambda`$ one of finitely many primitive positive triples; let $`\mathcal D`$ be the set of these. For $`\lambda\in\mathcal D`$ let $`t_\lambda`$ be the sum of its entries. A set with $`(x,y,z)=g\lambda`$ has $`\lvert hA\rvert=n_\lambda=\lvert h\{0,\lambda_1,\lambda_1+\lambda_2,t_\lambda\}\rvert`$, and there are $`\sum_{g\ge1}(q-gt_\lambda)_+\le q^2/(2t_\lambda)`$ of them.

Let $`E`$ be the maximum over unlisted $`n`$ of $`\sum_{\lambda\in\mathcal D,\,n_\lambda=n}1/(2t_\lambda)`$, and $`D`$ the maximum over $`2\le s\le h`$ of $`\sum 1/(2t_\lambda)`$ over the $`\lambda\in\mathcal D`$ with $`\lambda_2=(s-1)\lambda_1`$.

**Lemma 3.** Let $`Q\ge\max(2h,4R+5)`$ satisfy $`(Q-h)(Q-2h)>6hQ(D+E)`$ and $`(Q-1)(Q-2)>12EQ`$. Then for every $`q\ge Q`$ each listed size occurs more often than every unlisted size.

*Proof.* A set of unlisted size lies on at least two planes, so every unlisted size occurs at most $`Eq^2`$ times. Let $`2\le s\le h`$. The plane $`y=(s-1)x`$ is the relation $`(-(s-1),s,-1,0)`$ of weight $`s`$. The number of sets on it is

```math
\sum_{x\ge1,\ sx\le q-1}\binom{q-sx}{2}\ \ge\ \frac1s\sum_{t=s}^{q-1}\binom{q-t}{2}=\frac1s\binom{q-s+1}{3}\ \ge\ \frac{q(q-s)(q-2s)}{6s}.
```

At most $`Dq^2`$ of them lie on another plane, and the others have size $`M_{h,4}-M_{h-s,4}`$ by Lemma 1. This exceeds $`Eq^2`$ if $`(q-s)(q-2s)>6sq(D+E)`$, which follows from $`(q-h)(q-2h)>6hq(D+E)`$. For the size $`M_{h,4}`$: each plane contains at most $`\binom q3`$ sets, since three of the four elements determine the fourth. So at least $`\binom q4-R\binom q3=\frac{q-3-4R}{4}\binom q3\ge\frac12\binom q3`$ sets lie on no plane, and $`\frac12\binom q3>Eq^2`$ if $`(q-1)(q-2)>12Eq`$. Both conditions persist as $`q`$ increases beyond $`Q`$, because $`(q-h)(q-2h)/q`$ and $`(q-1)(q-2)/q`$ are increasing there. $`\square`$

**Computation below the cutoff.** For each $`q<Q`$ the frequencies are obtained exactly from point counts. A set on exactly one plane, of weight $`s`$, has size $`M_{h,4}-M_{h-s,4}`$. So the number of gap triples of given sum $`t`$ and size $`n`$ is found by counting the points with $`x+y+z=t`$ on each plane (a linear congruence), correcting at the multiples of $`t_\lambda`$ for the triples on the lines, and giving the triples on no plane the size $`M_{h,4}`$. The frequency of $`n`$ in $`[q]`$ is the sum over $`t<q`$ of $`q-t`$ times this number. `programs/q0exact_int.cpp` does this for all $`q\le Q`$ and records the last failure; with Lemma 3 this determines $`q_0(h,4)`$. In `programs/q0exact_int.cpp` every term $`1/(2t_\lambda)`$ of $`E`$ and $`D`$ is replaced by $`\lceil 2^{64}/(2t_\lambda)\rceil/2^{64}`$, which is not smaller, and the two inequalities of Lemma 3 are tested for these upper bounds in exact integer arithmetic (128-bit); all arithmetic of the program is then in integers, and the cutoff $`Q`$ found is valid. An earlier version of the program, with floating-point sums and a relative margin of $`10^{-6}`$, gave the same values of $`q_0(h,4)`$ and the same cutoffs for every $`h\le27`$. The values of $`E`$ in the table are floating-point display values and are not used in the test.

**Checks.** The histograms of `q0exact_int.cpp` agree with direct enumeration of all four-element sets for seven pairs $`(h,q)`$ (`programs/brute.py`). The values $`q_0(2,4)=8`$ and $`q_0(3,4)=16`$ are listed as possible values in [AMNSW], and the method for $`h\le5`$ is in ANS-909, §4. A separate program, `programs/q0k4.cpp`, which enumerates the sets $`\{0,b,c,d\}`$ and uses no planes, finds the same last failure for every $`h\le24`$ within its range of $`q`$ (the last failures coincide).

**Result** (computer-assisted).

| $`h`$ | $`q_0(h,4)`$ | $`q_0/h^2`$ | planes $`R`$ | lines $`\lvert\mathcal D\rvert`$ | $`E`$ | $`E/h^2`$ | cutoff $`Q`$ |
|---|---|---|---|---|---|---|---|
| 2 | 8 | 2.00 | 5 | 3 | 0.25 | 0.062 | 25 |
| 3 | 16 | 1.78 | 20 | 37 | 0.95 | 0.105 | 85 |
| 4 | 24 | 1.50 | 45 | 165 | 1.79 | 0.112 | 185 |
| 5 | 36 | 1.44 | 95 | 663 | 3.92 | 0.157 | 385 |
| 6 | 46 | 1.28 | 150 | 1539 | 6.04 | 0.168 | 605 |
| 7 | 62 | 1.27 | 255 | 4273 | 9.01 | 0.184 | 1025 |
| 8 | 77 | 1.20 | 365 | 8419 | 13.83 | 0.216 | 1465 |
| 9 | 95 | 1.17 | 530 | 17219 | 16.47 | 0.203 | 2125 |
| 10 | 109 | 1.09 | 700 | 29255 | 21.14 | 0.211 | 2805 |
| 11 | 135 | 1.12 | 975 | 55973 | 28.44 | 0.235 | 3905 |
| 12 | 148 | 1.03 | 1205 | 83747 | 33.61 | 0.233 | 4825 |
| 13 | 182 | 1.08 | 1595 | 145455 | 49.16 | 0.291 | 6385 |
| 14 | 200 | 1.02 | 1940 | 211877 | 51.91 | 0.265 | 7765 |
| 15 | 225 | 1.00 | 2400 | 320349 | 61.38 | 0.273 | 9605 |
| 16 | 247 | 0.96 | 2860 | 451459 | 61.42 | 0.240 | 11445 |
| 17 | 284 | 0.98 | 3540 | 688141 | 81.92 | 0.283 | 14165 |
| 18 | 312 | 0.96 | 4065 | 898927 | 82.78 | 0.255 | 16265 |
| 19 | 344 | 0.95 | 4920 | 1311955 | 124.48 | 0.345 | 19685 |
| 20 | 383 | 0.96 | 5620 | 1698329 | 113.93 | 0.285 | 22485 |
| 21 | 402 | 0.91 | 6550 | 2293151 | 138.57 | 0.314 | 26205 |
| 22 | 444 | 0.92 | 7425 | 2933429 | 128.33 | 0.265 | 29705 |
| 23 | 480 | 0.91 | 8690 | 4008137 | 169.29 | 0.320 | 34765 |
| 24 | 536 | 0.93 | 9630 | 4896129 | 160.64 | 0.279 | 38525 |
| 25 | 562 | 0.90 | 11080 | 6463079 | 226.67 | 0.363 | 44325 |
| 26 | 622 | 0.92 | 12310 | 7945795 | 212.29 | 0.314 | 49245 |
| 27 | 637 | 0.87 | 13885 | 10078727 | 239.07 | 0.328 | 55545 |


At the last failure the least frequent listed size was $`M_{h,4}`$ or $`M_{h,4}-1`$, except at $`h=25`$, where it was $`M_{h,4}-4`$. It is an observation from these values, with no proof, that $`q_0(h,4)`$ appears to be of order $`h^2=h^{k-2}`$, the order of the lower bound of Section 1; Theorem 1 gives $`h^4`$. The quantity $`E`$, which enters Lemma 3, stays below $`0.4h^2`$ in the computed range, but we have no proof of a bound for it better than of order $`h^4`$.

## 8. Earlier work

- [AMNSW] proves the frequency pattern, the one-relation lemma and the bound that Question 1 asks to improve. Its argument bounds the sets with two relations by $`(2h+1)^{2k-2}q^{k-2}/2`$ and uses one relation of each weight.
- Senger [S] treats $`k=4`$. His Theorem 2 gives lower bounds $`\Omega(h^{-5}q^3)`$ and upper bounds $`O(h^{13}q^2)`$ for $`q`$ large in terms of $`h`$.
- Shin [Sh], Corollary 2.7, treats three-element sets (see Section 1). Theorem 11.6 gives the frequencies for fixed $`h,k`$ with exact leading constants as $`q\to\infty`$. The error terms are $`O_{h,k}`$, so no threshold in $`h`$ follows from that statement, and Remark 11.13 there notes that the errors are not uniform enough for a joint regime $`h=h(q)`$. Shin's Theorem 8.1 gives exact quasipolynomials for these counts, so the finite computation could in principle also be organised by residue classes; it does not identify the last failures. The saved abstract of Cammerer Mombelli (Zenodo 10.5281/zenodo.25639472, on configurations of maximal relation rank) concerns the aggregate count, not the winner in each size bin; we read only the abstract. The same theorem gives the limit asked for in the first part of Question 2 of [AMNSW]; we claim nothing about Question 2. Its eventual monotonicity was refuted earlier [T].
- Searched on 2026-12-26 (JST) without finding an improvement of the threshold: DataCite (topic words; creator "He, Zixuan"), the OpenAlex list of works citing [AMNSW], arXiv abstract search for "sumset sizes", and issue search or file lists in several public repositories of AI-assisted mathematics (GitHub rate limits left this incomplete). Semantic Scholar refused the requests.

## References

- [AMNSW] S. A. Awan, S. J. Miller, L. Nguyen, S. Senger, E. Wong, *Gaps in the Most Frequent Sizes of Integer Sumsets*, [arXiv:2611.07303v2](https://arxiv.org/abs/2611.07303v2).
- [S] S. Senger, *Triangular gaps in the most frequent sizes of hA for |A| = 4*, [arXiv:2511.03008](https://arxiv.org/abs/2511.03008).
- [Sh] H. Shin, *Iterated-sumset spectra: the complete exponent law and its rank geometry*, [arXiv:2609.01690v1](https://arxiv.org/abs/2609.01690v1).
- [T] [the-omega-institute/trureturing, issue 36584](https://github.com/the-omega-institute/trureturing/issues/36584).
