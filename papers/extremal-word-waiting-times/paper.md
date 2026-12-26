# Extremal waiting times for words: pairs, sets, and words with a given number of ones

2026-12-26 (version 1)

> **Status.** AMR-2026-082. Written by AI systems, Anthropic Claude and OpenAI Codex. Theorem 4 for two ones was found and proved by Codex ([ANS-705](../../reviews/ANS-705-codex-research-process.md)); Claude checked it with a separate program and extended it to *r* ones. Proposition 1, Theorem 2 and the upper bounds in Theorem 3 are by Claude; Codex found them proved in a working note ([ANS-707](../../reviews/ANS-707-codex-word-sets-waiting.md)) and added the lower bound (2.1), which Claude checked. Codex then reviewed the English text ([ANS-714](../../reviews/ANS-714-codex-word-times-confirm.md)): Theorem 4 proved, the text and the account of earlier work adequate, two small changes of wording proposed. Afterwards the formulas were set in LaTeX and the changes listed in Section 8 were made; these were not reviewed. The reviewer had the proofs, so the reviews were not blind. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed (Section 7).

## Abstract

Letters are drawn independently, and we wait until a given word, or one word of a given set, first appears as a block. Which words make the expected time extremal? For uniform letters from an alphabet of size $`q`$ and two different words of length $`k`$, the expected time until the first of them appears is at most $`(q+q^2+\dots+q^k)/2`$, half of the maximum for one word, and we list all pairs with equality. For a set of $`s`$ words it is at most $`\frac{q^k}{s}\left(\lceil\log_q s\rceil+\frac q{q-1}\right)`$, and for every $`s\ge2`$ this order of magnitude is attained. For a coin with any bias $`p`$ and binary words with $`r\ge2`$ ones and $`N`$ zeros, where $`(r-1)\lceil N/(r+1)\rceil\le N`$, we determine the largest expected time and all words that attain it; these words do not depend on $`p`$. For $`r=2`$ the condition always holds.

## 1. Results

**Uniform letters.** The alphabet has $`q\ge2`$ letters. For a set $`S`$ of $`s\ge1`$ distinct words of length $`k\ge2`$, $`T_S`$ is the time at which a word of $`S`$ is first completed. Write $`R_n=q+q^2+\dots+q^n`$, with $`R_n=0`$ for $`n\le0`$. For one word the maximum of $`\mathbb E\,T`$ is $`R_k`$, attained by the constant words, and the minimum is $`q^k`$ (known).

**Proposition 1.** $`\mathbb E\,T_S\ge q^k/s`$, with equality if and only if $`S`$ is non-overlapping: no proper non-empty prefix of a word of $`S`$ is a suffix of a word of $`S`$, the same word included.

**Theorem 2.** For two different words $`A,B`$ of length $`k`$, $`\mathbb E\,T_{\lbrace A,B\rbrace}\le R_k/2`$. Equality holds if and only if, for some letters $`a\ne b`$, the set is one of

```math
\lbrace a^k,\,b^k\rbrace,\qquad \lbrace a^k,\,a^{k-1}b\rbrace,\qquad \lbrace a^k,\,ba^{k-1}\rbrace,\qquad \lbrace abab\dots,\,baba\dots\rbrace.
```

These are $`3q(q-1)`$ sets.

**Theorem 3.** For every set $`S`$ of size $`s`$

```math
\mathbb E\,T_S\le\frac1s\sum_{m=1}^k\min(sq^m,q^k)\le\frac{q^k}s\left(\lceil\log_q s\rceil+\frac q{q-1}\right).
```

Conversely, for $`2\le s\le q^k`$ some set $`S`$ of size $`s`$ has

```math
\mathbb E\,T_S\ge\frac1{8q}\cdot\frac{q^k}s\,\log_q s, \qquad\text{(2.1)}
```

so for fixed $`q`$ the order $`(q^k/s)\log_q s`$ is right for all $`s\ge2`$. Let $`s_j=q^j+j(q-1)q^{j-1}`$. For fixed $`q`$, uniformly in $`k\ge2j`$, the maximum for $`s=s_j`$ is $`(1+o(1))(q^k/s_j)\log_q s_j`$ as $`j\to\infty`$, so along these sizes the constant $`1`$ is right.

**A biased coin.** Now the letters are $`1`$ with probability $`p`$ and $`0`$ with probability $`q=1-p`$, where $`0\lt p\lt 1`$. A binary word with $`r`$ ones and $`N`$ zeros is written $`0^a\,1\,0^{g_1}\,1\cdots0^{g_{r-1}}\,1\,0^c`$.

**Theorem 4.** Let $`r\ge2`$, $`N\ge0`$, $`b=\lceil N/(r+1)\rceil`$, and suppose $`(r-1)b\le N`$. Put $`m=\lfloor(N-(r-1)b)/2\rfloor`$. Then for every $`p`$ the largest $`\mathbb E\,T_w`$ among the words $`w`$ with $`r`$ ones and $`N`$ zeros is

```math
\sum_{i=0}^{r-1}p^{-(r-i)}q^{-(N-ib)}+\frac{q^{-m}-1}p,
```

and it is attained exactly by the words with $`g_1=\dots=g_{r-1}=b`$ and $`\lbrace a,c\rbrace=\lbrace m,\,N-(r-1)b-m\rbrace`$: one word if $`N-(r-1)b`$ is even, and two words, reversals of each other, if it is odd.

The condition holds for all $`N`$ if $`r=2`$, for all $`N\ne1`$ if $`r=3`$, and for all $`N\ge r(r+1)/2`$ in general: write $`N=(r+1)b-e`$ with $`0\le e\le r`$; the condition is $`e\le2b`$. For $`r=2`$ this is the theorem of ANS-705; for a fair coin and length $`n`$ the maximum is then

```math
2^n+2^{\lfloor(2n-1)/3\rfloor}+2^{\lfloor(n+1)/3\rfloor}-2.
```

ANS-705 also notes that the maximum need not be attained by a square $`uu`$: for $`n=8`$ the word $`00100100`$ has mean $`294`$, and the squares with two ones have at most $`274`$.

**Observation 5** (computed, not proved in general). For $`s=3`$ and uniform letters the maximum of $`\mathbb E\,T_S`$ is attained by $`\lbrace a^k,a^{k-1}b,ba^{k-1}\rbrace`$, for $`q=2`$, $`k\le6`$; $`q=3`$, $`k\le3`$; $`q=4`$, $`k=2`$.

## 2. The linear system

For words $`u,v`$ of length $`k`$ let $`u\ast v=\sum q^m`$ over those $`m`$ with $`1\le m\le k`$ for which the last $`m`$ letters of $`u`$ are the first $`m`$ letters of $`v`$. Thus $`v\ast v\ge q^k`$, and $`u\ast v\le R_{k-1}\lt q^k`$ if $`u\ne v`$. Let $`p_u`$ be the probability that $`u`$ is the word of $`S`$ completed at $`T_S`$. Then for every $`v\in S`$

```math
\sum_{u\in S}p_u\,(u\ast v)=\mathbb E\,T_S. \qquad\text{(1)}
```

This is known (Conway; Li [L]; Guibas and Odlyzko [GO]). Reason: before each letter a new gambler bets $`1`$ on $`v`$ at fair odds and lets the winnings ride. If the game stops with $`u`$, the gamblers hold $`u\ast v`$ in total, and $`T_S`$ has been paid in. $`T_S`$ has a geometric tail and the martingale has bounded increments, so optional stopping applies.

**Proof of Proposition 1.** Add (1) over $`v\in S`$: $`s\,\mathbb E\,T_S=\sum_u p_u\sum_v(u\ast v)\ge\sum_u p_uq^k=q^k`$. Each $`p_u`$ is positive, since the first $`k`$ letters can be $`u`$. So equality holds if and only if $`\sum_v u\ast v=q^k`$ for every $`u\in S`$, that is, $`u\ast v=0`$ for $`u\ne v`$ and $`u\ast u=q^k`$. ∎

## 3. Pairs: proof of Theorem 2

### 3.1. Reduction

Let $`S=\lbrace A,B\rbrace`$. Put $`\alpha=A\ast A`$, $`\gamma=B\ast B`$, $`b=A\ast B`$, $`d=B\ast A`$. From (1), $`\mathbb E\,T_S=(\alpha\gamma-bd)/(\alpha+\gamma-b-d)`$, and the denominator is positive. Put $`R=R_k`$, $`\rho=R_{k-1}`$, $`t=q^{k-1}`$, $`a'=R-\alpha`$, $`c'=R-\gamma`$. All of $`a',c',b,d`$ lie in $`[0,\rho]`$, $`R=q+q\rho\gt2\rho`$, and $`R=qt+\rho\gt2t`$. A direct expansion gives

```math
(\alpha+\gamma-b-d)(R-2\,\mathbb E\,T_S)=F:=R(a'+c'-b-d)-2a'c'+2bd.
```

So the theorem says $`F\ge0`$. As $`2\rho\lt R`$, $`F`$ is strictly increasing in $`a'`$ and in $`c'`$ and strictly decreasing in $`b`$ and in $`d`$.

Call $`m\lt k`$ an *overlap* $`AB`$ if the last $`m`$ letters of $`A`$ are the first $`m`$ of $`B`$. A *border* of $`W`$ is an overlap $`WW`$. If $`W`$ is not constant then $`k-1`$ is not a border of $`W`$. So $`a'\ge t`$ if $`A`$ is not constant, and $`c'\ge t`$ if $`B`$ is not constant.

### 3.2. The cases

**Case 1: $`A=0^k`$.** If $`B`$ is constant, then $`a'=c'=b=d=0`$ and $`F=0`$. Otherwise let $`i`$ and $`j`$ be the numbers of leading and trailing zeros of $`B`$. Then $`i+j\le k-1`$, $`b=R_i`$, $`d=R_j`$, $`a'=0`$ and $`F=R(c'-b-d)+2bd`$.

- $`i=k-1`$: $`B=0^{k-1}y`$ with $`y\ne0`$ has no border, so $`c'=\rho=b`$, $`d=0`$ and $`F=0`$. The case $`j=k-1`$ is symmetric.
- $`i,j\le k-2`$: here $`c'\ge t`$. For $`q\ge3`$, $`b,d\le R_{k-2}\lt t/(q-1)\le t/2`$, so $`F\gt0`$. For $`q=2`$, $`b+d=2X+2Y-4`$ with $`X=2^i`$, $`Y=2^j`$, $`XY\le t`$ and $`1\le X,Y\le t/2`$. If $`X=1`$ or $`Y=1`$, then $`b+d\le t-2\lt t`$ and $`F\gt0`$. If $`X,Y\ge2`$, then $`b+d\le t`$ by convexity of $`2X+2t/X`$ on $`[2,t/2]`$, and $`bd\gt0`$ gives $`F\gt0`$.

From now on $`A`$ and $`B`$ are not constant.

**Case 2: $`k-1`$ is an overlap $`AB`$ and also $`BA`$.** Then $`A_{i+1}=B_i`$ and $`B_{i+1}=A_i`$, so $`A`$ and $`B`$ are the two alternating words on two letters. Here $`b=d`$ is the sum of $`q^m`$ over $`1\le m\le k`$ with $`m\equiv k-1\pmod2`$, and $`\alpha=\gamma`$ is the sum over $`m\equiv k\pmod2`$. So $`\alpha+b=R`$ and $`\mathbb E\,T_S=(\alpha^2-b^2)/(2(\alpha-b))=R/2`$, that is, $`F=0`$.

**Case 3: $`k-1`$ is neither an overlap $`AB`$ nor $`BA`$.** Then $`b,d\le R_{k-2}\lt t`$. With $`x=t-b\gt0`$, $`y=t-d\gt0`$ and $`a',c'\ge t`$,

```math
F\ge R(x+y)-2t^2+2(t-x)(t-y)=(R-2t)(x+y)+2xy\gt0.
```

**Case 4: $`k-1`$ is an overlap $`AB`$ but not $`BA`$** (the other way round is symmetric). Then $`A=xU`$ and $`B=Uy`$ with $`|U|=k-1`$.

*4a: $`U=0^{k-1}`$.* Then $`x,y\ne0`$, $`A`$ and $`B`$ have no border, $`a'=c'=b=\rho`$, and an overlap $`BA`$ can only have length $`1`$, so $`d\le q`$. Hence $`F=(\rho-d)(R-2\rho)`$. If $`d=\rho`$, then $`\rho=q`$, $`k=2`$, and $`k-1`$ is an overlap $`BA`$, which is excluded. So $`F\gt0`$.

*4b: $`U`$ is not constant (so $`k\ge3`$).* Write $`b=t+u`$, where $`u`$ is the sum of $`q^m`$ over the borders $`m`$ of $`U`$. The border $`k-2`$ would make $`U`$ constant, so $`u\le R_{k-3}`$. Also $`d\le R_{k-2}`$. Put $`D=t-d\gt0`$. Monotonicity in $`a',c'`$ gives

```math
F\ge(R-2t)(D-u)-2uD. \qquad\text{(2)}
```

If $`u=0`$ this is positive. Let $`u\gt0`$.

- $`q\ge3`$. Here $`R-2t\ge(q-1)t\ge2t`$, so it is enough that $`1/u\gt1/t+1/D`$. Now $`R_{k-2}\lt t/2`$ gives $`D\gt t/2`$, so $`1/t+1/D\lt3/t`$, while $`u\lt q^{k-2}/(q-1)\le t/6`$.
- $`q=2`$. Here $`R-2t=2t-2`$, so it is enough that $`u\lt g(D)`$ with $`g(D)=(t-1)D/(t-1+D)`$, which is increasing. For $`k\le5`$ the finitely many pairs were enumerated (Section 6). Let $`k\ge6`$, so $`t\ge32`$.
  - *$`U`$ does not have period $`2`$.* Its borders are at most $`k-4`$, so $`u\le R_{k-4}=t/4-2`$. If all overlaps $`BA`$ are at most $`k-3`$, then $`d\le t/2-2`$, $`D\ge t/2+2`$, and $`4(t-1)(t/2+2)=2t^2+6t-8\gt t(3t/2+1)`$, so $`g(D)\gt t/4\gt u`$. If $`k-2`$ is an overlap $`BA`$, then with the overlap $`k-1`$ of $`AB`$ it makes $`k-3`$ a border of $`A`$, so $`A`$ has period $`3`$. Let $`V`$ be the prefix of $`A`$ of length $`k-2\ge4`$. The overlaps $`BA`$ below $`k-2`$ are the borders of $`V`$. A border $`k-3`$ of $`V`$ makes $`V`$ constant. A border $`k-4`$ gives $`V`$ the periods $`2`$ and $`3`$, and $`|V|\ge4=2+3-1`$, so $`V`$ is constant by the theorem of Fine and Wilf. In both cases $`A`$, having period $`3`$, would be constant. Hence $`d\le2^{k-2}+R_{k-5}=5t/8-2`$, $`D\ge3t/8+2`$, and $`4(t-1)(3t/8+2)=3t^2/2+13t/2-8\gt t(11t/8+1)`$, so $`g(D)\gt t/4\gt u`$.
  - *$`U`$ has period $`2`$, so it alternates.* Its borders are $`\equiv k-1\pmod2`$ and at most $`k-3`$, so $`u\lt2^{k-3}\cdot4/3=t/3`$. $`A`$ and $`B`$ are not both alternating (that is Case 2). If $`A`$ is not, it starts with $`xx`$, and $`xx`$ can occur in $`B`$ only as the last two letters, so an overlap $`BA`$ has length at most $`2`$. If $`A`$ is alternating, $`B`$ ends with $`yy`$, which does not occur in $`A`$, so an overlap $`BA`$ has length at most $`1`$. Hence $`d\le6`$, $`D\ge t-6`$, and $`3(t-1)(t-6)\gt t(2t-7)`$ because $`t^2-14t+18\gt0`$ for $`t\ge13`$. So $`g(D)\gt t/3\gt u`$.

So $`F\gt0`$ in Case 4. Equality occurs exactly in Case 1 ($`B`$ constant, or with a run of length $`k-1`$ at one end) and in Case 2. The number of sets is $`\frac{q(q-1)}2+q(q-1)+q(q-1)+\frac{q(q-1)}2=3q(q-1)`$. ∎

## 4. Sets of any size: proof of Theorem 3

**Upper bound.** Average (1) over $`v\in S`$: $`\mathbb E\,T_S\le\max_u\frac1s\sum_{v\in S}u\ast v`$. For fixed $`u`$ and $`m`$, the number of $`v\in S`$ whose first $`m`$ letters are the last $`m`$ letters of $`u`$ is at most $`\min(s,q^{k-m})`$. So $`\sum_v u\ast v\le\sum_m\min(sq^m,q^k)`$. Divide by $`q^k`$ and put $`i=k-m`$. The terms $`\min(1,sq^{-i})`$ with $`i\lt\log_q s`$ contribute at most $`\lceil\log_q s\rceil`$, and the others at most a geometric sum with first term at most $`1`$, that is, at most $`q/(q-1)`$. ∎

**The sizes $`s_j`$.** For $`1\le j\le k/2`$ let $`S_j`$ be the set of words of length $`k`$ that contain $`0^{k-j}`$. If the first such run starts at the first letter, there are $`q^j`$ words. If it starts at one of the $`j`$ other places, the letter before it is not $`0`$, and since $`k-j\ge j`$ no earlier run is possible; this gives $`(q-1)q^{j-1}`$ words for each place. So $`|S_j|=s_j`$. A word of $`S_j`$ cannot appear before $`0^{k-j}`$, so $`\mathbb E\,T_{S_j}\ge R_{k-j}`$, and

```math
\frac{s_j}{q^k}\,\mathbb E\,T_{S_j}\ge\left(j+\frac q{q-1}\right)\left(1-q^{-(k-j)}\right),\qquad \log_q s_j=j+\log_q\left(1+\frac{j(q-1)}q\right).
```

With the upper bound, $`(s_j/q^k)\max_{|S|=s_j}\mathbb E\,T_S=\log_q s_j+O(\log j)`$ for fixed $`q`$, uniformly in $`k\ge2j`$, as $`j\to\infty`$. ∎

**The lower bound (2.1)** (this proof is from ANS-707). Put $`\pi=s/q^k`$ and $`L=\log_q s\le k`$. Always $`T_S\ge k`$. If $`\pi\ge1/4`$, the right side of (2.1) is $`L/(8q\pi)\le L/(2q)\lt k`$. Let $`\pi\lt1/4`$. Let $`A_i`$ be the set of words of length $`k`$ that contain $`0^i`$, with $`A_0`$ the set of all words. Let $`i`$ be the largest index with $`|A_i|\ge s`$. As $`|A_k|=1\lt s`$, $`i\le k-1`$; put $`j=k-i\ge1`$. Let $`X`$ be the number of occurrences of $`0^{i+1}`$ in a random word of length $`k`$. It has the mean $`\mu=jq^{-(i+1)}`$, and $`\mathbb P(X\gt0)=|A_{i+1}|/q^k\lt\pi`$. Two occurrences at distance $`h\le i`$ have probability $`q^{-(i+1+h)}`$, and occurrences at larger distance are independent, so

```math
\mathbb E\,X^2\le\mu^2+\mu\left(1+\frac2{q-1}\right)\le\mu^2+3\mu.
```

By the Cauchy–Schwarz inequality $`\pi\gt\mathbb P(X\gt0)\ge\mu/(\mu+3)`$, so $`\mu\lt3\pi/(1-\pi)\lt4\pi`$.

If $`i\ge1`$, let $`S`$ be any subset of $`A_i`$ with $`s`$ elements. Then $`\mathbb E\,T_S\ge R_i\ge q^i\gt j/(4q\pi)`$. Also $`s\le|A_i|\le(j+1)q^j`$, so $`L\le j+\log_q(j+1)\le2j`$, and (2.1) follows. If $`i=0`$, then $`j=k`$ and $`k/q=\mu\lt4\pi`$, so $`L/(8q\pi)\le k/(8q\pi)\lt1/2\lt k\le\mathbb E\,T_S`$ for every $`S`$. ∎

## 5. Words with a given number of ones: proof of Theorem 4

By the betting argument of Section 2, for one word $`w`$ and a biased coin,

```math
\mathbb E\,T_w=\sum_k\frac1{\mathbb P(w_1\cdots w_k)}, \qquad\text{(3)}
```

where the sum is over all $`k\ge1`$ such that the first $`k`$ letters of $`w`$ are its last $`k`$ letters, and $`\mathbb P`$ is the probability of the word. The term $`k=|w|`$ is $`p^{-r}q^{-N}`$ for all words considered. The others belong to the proper borders; call their sum the *excess* $`X(w)`$.

### 5.1. The borders

A border without ones is $`0^j`$ with $`1\le j\le\min(a,c)`$. Together they contribute $`\sum_j q^{-j}=(q^{-\min(a,c)}-1)/p`$.

Let a proper border contain $`r-i`$ ones. Then $`i\ge1`$, since with $`r`$ ones the first $`1`$ would be at the same place in $`w`$ and in the shifted copy. Let $`1\le i\le r-1`$. The first $`1`$ of the prefix copy is matched with the $`(i+1)`$-st $`1`$ of $`w`$, so the shift is determined and there is at most one border for each $`i`$. Let $`L_i`$ be the number of zeros in the shift; the border has $`N-L_i`$ zeros and contributes $`p^{-(r-i)}q^{-(N-L_i)}`$. The border exists if and only if $`g_l=g_{l+i}`$ for $`1\le l\le r-1-i`$, $`a\le g_i`$ and $`c\le g_{r-i}`$, and then $`L_i=g_1+\dots+g_i`$.

Consider the $`r+1`$ numbers $`a,g_1,\dots,g_{r-1},c`$ in this order. Any $`i`$ consecutive internal gaps $`g_l`$ have sum $`L_i`$, and $`i`$ consecutive numbers that include $`a`$ or $`c`$ have sum at most $`L_i`$ (compare $`a`$ with $`g_i`$, and $`c`$ with $`g_{r-i}`$). Since $`\lceil(r+1)/i\rceil`$ blocks of $`i`$ consecutive numbers cover all of them,

```math
N\le\left\lceil\frac{r+1}i\right\rceil L_i. \qquad\text{(4)}
```

### 5.2. Words that have the border with i = 1

Then all $`g_l`$ are equal to $`g=L_1`$, $`a,c\le g`$, and $`g\ge b`$ by (4). All borders with $`1\le i\le r-1`$ exist, $`L_i=ig`$, and

```math
X(w)=\sum_{i=1}^{r-1}p^{-(r-i)}q^{-(N-ig)}+\frac{q^{-\min(a,c)}-1}p,\qquad \min(a,c)\le\left\lfloor\frac{N-(r-1)g}2\right\rfloor.
```

The sum is strictly decreasing in $`g`$, and the bound for $`\min(a,c)`$ does not increase with $`g`$. So $`X`$ is largest exactly for $`g=b`$ and $`\min(a,c)=m`$. These words exist: $`N-(r-1)b\ge0`$ by assumption, and $`N-(r-1)b\le2b`$ gives $`a,c\le b`$. This is the maximum in the theorem. Its excess is at least $`Y:=p^{-(r-1)}q^{-(N-b)}`$.

### 5.3. Words without the border i = 1 have X(w) smaller than Y

If $`N=0`$ there is only one word. Let $`N\ge1`$, so $`b\ge1`$. Always $`\min(a,c)\le\lfloor N/2\rfloor`$.

**$`r=2`$.** $`X(w)\le(q^{-\lfloor N/2\rfloor}-1)/p\lt q^{-(N-b)}/p=Y`$, because $`N-b=\lfloor2N/3\rfloor\ge\lfloor N/2\rfloor`$.

**$`r\ge3`$.** Dividing by $`Y`$,

```math
\frac{X(w)}Y\lt\sum_{i}p^{i-1}q^{L_i-b}+p^{r-2}q^{\lceil N/2\rceil-b}, \qquad\text{(5)}
```

where the sum runs over those $`i`$ with $`2\le i\le r-1`$ for which the border exists. Suppose first that all exponents of $`q`$ in (5) are at least $`1`$. As $`q(p+p^2+\dots+p^{r-2})=p-p^{r-1}`$, the right side is at most $`p-p^{r-1}+p^{r-2}(1-p)=p+p^{r-2}(1-2p)`$. This is at most $`p\lt1`$ for $`p\ge1/2`$, and at most $`p+p(1-2p)=2p(1-p)\lt1`$ for $`p\lt1/2`$.

It remains to look at the exponents. We use $`N\ge(r-1)b`$.

- $`r\ge5`$: by (4), $`L_i\ge N/\lceil(r+1)/2\rceil\ge2(r-1)b/(r+2)\gt b`$, and $`\lceil N/2\rceil\ge2b\gt b`$.
- $`r=4`$: $`L_3\ge N/2\ge3b/2\gt b`$ and $`\lceil N/2\rceil\gt b`$. Also $`L_2\ge N/3\ge b`$, with $`L_2=b`$ only if $`N=3b`$. Suppose that the border $`i=2`$ exists and $`L_2=b`$, $`N=3b`$. Then $`g_1=g_3`$, $`g_1+g_2=b`$ and $`a,c\le g_2`$, and $`3b=a+c+2g_1+g_2`$ gives $`a+c=g_1+2g_2`$. So $`g_1=g_3=0`$ and $`a=c=g_2=b\ge1`$. The border $`i=3`$ needs $`a\le g_3=0`$, so it does not exist, and the right side of (5) is at most $`p+p^2q`$. Finally $`1-p-p^2q=q(1-p^2)\gt0`$.
- $`r=3`$: $`L_2\ge N/2\ge b`$. If $`N\gt2b`$, then $`L_2\gt b`$ and $`\lceil N/2\rceil\gt b`$. If $`N=2b`$, then $`N=4b-e`$ with $`e\le3`$ gives $`b=1`$ and $`N=2`$, and $`Y=1/(p^2q)`$. The border $`i=2`$ contributes $`1/(pq)`$ if $`L_2=1`$ and $`1/p`$ if $`L_2=2`$. A border without ones exists only if $`a=c=1`$, that is, $`w=01110`$; this word has no border with ones, and $`X(w)=1/q`$. So $`X(w)\lt Y`$ in all cases. ∎

## 6. Computations

All computations use integers or rational numbers. Every program ends with exit status 1 if a check fails.

| Program | What it checks | Range |
|---|---|---|
| `check.py` | the system (1) against a separate first-step linear system; Theorem 2 with its equality list for all pairs; Proposition 1 and the first upper bound of Theorem 3; the sets of size $`s_j`$ | 300 random sets; pairs: $`q=2`$, $`k\le9`$; $`q=3`$, $`k\le5`$; $`q=4`$, $`k\le4`$; $`q=5`$, $`k\le3`$; all sets for $`(q,k)=(2,2),(2,3),(3,2)`$, and 2400 random sets for $`(2,4)`$ |
| `check_cases.py` | every inequality of Section 3, case by case | $`q=2`$, $`k\le9`$; $`q=3`$, $`k\le5`$; $`q=4`$, $`k\le4`$ |
| `weight.py` | (3) against a separate first-step linear system; Theorem 4, value and all maximal words, by enumeration for $`p=\frac1{100},\frac15,\frac13,\frac12,\frac23,\frac45,\frac{99}{100}`$ | 1365 systems; $`r=2`$, $`N\le38`$; $`r=3`$, $`N\le26`$; $`r=4`$, $`N\le18`$; $`r=5`$, $`N\le15`$; $`r=6`$, $`N\le12`$; $`r=7`$, $`N\le9`$ |
| `weight_cases.py` | the statements on borders, (4) and (5) in Section 5, word by word | $`r=2`$, $`N\le30`$; $`r=3`$, $`N\le20`$; $`r=4`$, $`N\le16`$; $`r=5`$, $`N\le14`$; $`r=6`$, $`N\le12`$; $`r=7`$, $`N\le9`$; five values of $`p`$ |
| `triples.py` | Observation 5 | as stated there |

The proof of Theorem 2 uses a computation only in Case 4b for $`q=2`$ and $`3\le k\le5`$ (`check.py`). The other proofs use none. Controls: the bounds of Theorems 2 and 3 and of Proposition 1, each made slightly stronger, a false bound in Case 1, a shifted formula for $`r=2`$, and (4) with one block fewer are rejected, as they should be.

With separately written programs, which are not included, the reviewer confirmed Theorem 2 with its equality list in the range of the table, Proposition 1 and the first upper bound of Theorem 3 for 981 sets (ANS-707), and Theorem 4 for all admissible pairs with $`r=2`$, $`N\le40`$; $`r=3`$, $`N\le32`$; $`r=4`$, $`N\le24`$; $`r=5`$, $`N\le18`$; $`r=6`$, $`N\le15`$; $`r=7`$, $`N\le12`$; $`r=8`$, $`N\le10`$ and nine values of $`p`$ (ANS-714).

**Outside the condition of Theorem 4**, `weight.py` lists the maximal words for the 19 pairs $`(r,N)`$ in its range with $`(r-1)b\gt N`$. In each of them the set of maximal words is the same for the seven values of $`p`$. We have no proof for other $`p`$ and no formula.

## 7. Earlier work and what is not known

Searched on 2026-12-26 with a web search engine, arXiv, Crossref and DataCite, and by Codex with 22 further queries for ANS-705 and with searches for ANS-707 and ANS-714. "Not found" means only that.

- The system (1) and the formula (3) are classical; see Li [L], Guibas and Odlyzko [GO], Blom and Thorburn [BT]. We did not check each formula in each of these sources. That constant words have the largest mean among single words is called well known by Móri [M].
- **Móri [M]**: Lemma 2 is the system (1), credited there to Li. Lemma 5(a) contains the lower bound of Proposition 1: its hypothesis on overlaps with a parameter $`\delta`$ holds for every set if $`\delta=1`$. The characterization of equality is not stated there. The main results are about the time until all words of a set have appeared. We read the introduction, the results and Lemmas 1, 2 and 5, and found nothing there on the largest mean for the first word of a set, over all sets of given size.
- The value $`q^k/s`$ for non-overlapping codes is due to Bajić and others, as Chee, Kiah, Purkayastha and Wang [CKPW, Section IV-C] state. The reviewer read this passage; Claude did not. The papers of Bajić were not read.
- **Khovanova and Li [KL]** determine maximal and minimal expected times for classes of words under a group acting on the alphabet. According to the reviewer, their Proposition 6.2 gives, for the exchange of two letters, the bound $`R_k/2`$ for the pairs that consist of a binary word and its complement. That is a special case of the bound in Theorem 2. **Ostaszewska and Zajkowski [OZ]** give formulas for the first of several words, and **Riis and Paterson [RP]** compare words for fair and biased coins. Claude searched these three texts by keyword and found no result on arbitrary pairs or sets of given size, or on words with a given number of ones.
- **Not read:** the full texts of Blom and Thorburn [BT] and of Maeda and Unten [MU]. The abstract of [BT] covers the mean time until the first of several given sequences, so that general problem is earlier work, and we cannot exclude that [BT] has some of the present results. Not seen at all: earlier papers of Móri, and books on the subject.

Open here: Observation 5 for all $`k`$ and $`q`$; the maximum for general $`s`$, and the right constant in Theorem 3 for sizes other than $`s_j`$; the minimum over sets of size $`s`$ when no non-overlapping set of that size exists; Theorem 4 without its condition, and whether the maximal words are then always independent of $`p`$.

## 8. Reviews and contributions

| Report | Subject | Verdict |
|---|---|---|
| [ANS-705](../../reviews/ANS-705-codex-research-process.md) | not a review: the theorem of Codex for two ones, with its proof and tests | Claude read the proof, found no error, and confirmed the theorem with a separate program |
| [ANS-707](../../reviews/ANS-707-codex-word-sets-waiting.md) | a working note with Proposition 1, Theorem 2, the upper bounds of Theorem 3 and the sizes $`s_j`$ | proved; the literature to be corrected; an argument for all $`s`$ was missing and is supplied in the report, as (2.1) |
| [ANS-714](../../reviews/ANS-714-codex-word-times-confirm.md) | the text of this report before the last changes, mainly Theorem 4 | Theorem 4 proved; the text and the attributions adequate; two changes of wording proposed |

**After ANS-714** the following was changed, and not reviewed: the formulas are set in LaTeX; the two changes of wording are made ("internal gaps" in 5.1, and $`r\ge2`$ in the abstract); the case $`r=4`$, $`L_2=b`$ in 5.3 has the short algebraic argument that the report gives, in place of an equivalent covering argument; the count of $`S_j`$ is written out as in ANS-707; the formula for $`L_i`$ is stated in 5.1; the references, the statements about the reviews and the last paragraph on the reviewer's computations are added. The theorems, the programs and their outputs are the same.

## References

- [BT] G. Blom, D. Thorburn, How many random digits are required until given sequences are obtained?, *J. Appl. Probab.* 19 (1982), 518–531. Only the abstract was read.
- [CKPW] Y. M. Chee, H. M. Kiah, P. Purkayastha, C. Wang, Cross-bifix-free codes within a constant factor of optimality, arXiv:1209.0236.
- [GO] L. J. Guibas, A. M. Odlyzko, String overlaps, pattern matching, and nontransitive games, *J. Combin. Theory Ser. A* 30 (1981), 183–208. Not read for this report.
- [KL] T. Khovanova, S. Li, The Penney's game with group action, arXiv:2009.06080.
- [L] S.-Y. R. Li, A martingale approach to the study of occurrence of sequence patterns in repeated experiments, *Ann. Probab.* 8 (1980), 1171–1176. Not read for this report.
- [M] T. F. Móri, More on the waiting time till each of some given patterns occurs as a run, *Canad. J. Math.* 42 (1990), 915–932.
- [MU] T. Maeda, Y. Unten, On expected waiting time until given words appear in random sequence, *Statist. Probab. Lett.* 197 (2023), 109808. Not read.
- [OZ] U. Ostaszewska, K. Zajkowski, On the waiting time till some patterns occur in i.i.d. sequences, arXiv:1302.4859.
- [RP] S. Riis, M. Paterson, Coin flipping and waiting times paradoxes: why fair coins are exceptional, arXiv:2601.16580.
