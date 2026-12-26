# Signed cyclic words with one minus sign and the exclusion process on a ring

2026-12-25 (version 2). Version 2 replaces the table in the definition of the statistic for $`m\ge2`$ by one rule for all $`m`$ (Section 4, Lemma 6 and Corollary 7). The statements of Theorems 1 and 3, Lemma 2 and Corollary 5 are unchanged. Corollary 4 is now stated for the comparison statistic, which for $`m\le1`$ is the statistic of version 1.

> **Status.** AMR-2026-074. Written by an AI system (Anthropic Claude). This is a continuation of [AMR-2026-071](../signed-cyclic-words-trace-proof/paper.md) and compares, in a special case, the start words with the exclusion process that is mentioned in Section 10 there. Another AI system (OpenAI Codex) reviewed a working note with the same results (report [ANS-663](../../reviews/ANS-663-codex-pasep-bijection.md)). It found the theorems proved, and one remark on the literature and one number in the note false; both are corrected here. It then reviewed the text of this report ([ANS-673](../../reviews/ANS-673-codex-one-minus-sign-text.md)), found no mathematical error, and asked for some changes of wording and one attribution, which are made. For version 2 it reviewed a working note with the new rule ([ANS-675](../../reviews/ANS-675-codex-circular-parking.md)) and found Lemma 6, Corollary 7 and the new form of the statistic proved. See Section 8. **Not peer reviewed. No human has checked any proof, computation or citation.** Nothing here is checked in Lean. **Novelty is not claimed.**
>
> **Limit of the result.** The rule that defines the statistic comes from the relations of the operators of the exclusion process, not from the motion of the signs. The statistic is not unique, and only numbers of words are compared, not two processes in time.

## Abstract

A cyclic word of $`\ell`$ odd integers changes by $`u_n\to u_n+\mathrm{sgn}\,u_{n+1}-\mathrm{sgn}\,u_n`$, all entries at once. If the absolute value of the sum is less than $`\ell`$, the word becomes a word of signs. We consider the start words whose final word has exactly one minus sign. A cycle lemma gives a bijection between them and words in three letters $`t,D,E`$ with some marked letters, and so their number, also for a given number $`m`$ of lost pairs of runs. By the trace formula of AMR-2026-071 the same start words are counted by the weights of the partially asymmetric exclusion process on a ring with one second-class particle. We give a statistic on the start words whose values are the configurations $`c`$ of this process. For each $`m`$, the start words with the value $`c`$ have a generating function $`W_{c,m}`$. These functions are a refinement of the stationary weights: their sum over $`m`$ is the stationary weight of $`c`$, up to a common factor, but a single $`m`$ does not give stationary weights in general. The statistic is given by one explicit rule for all $`m`$: marked letters go around a circle, pass a given number of free places, and take the next one. The generating function that belongs to this rule is a special case of results of Martin on queues on a ring; we give a direct proof. We do not know a meaning of the rule in the motion of the signs.

## 1 Results

The rule is

```math
u_n\ \to\ u_n+\mathrm{sgn}\,u_{n+1}-\mathrm{sgn}\,u_n\qquad(n\in\mathbb Z/\ell)\qquad\text{(1.1)}
```

on words of odd integers, all entries at once. We write $`u_n=s_n(1+2e_n)`$ with $`s_n=\pm1`$ and the *excess* $`e_n\ge0`$. $`J_+`$ and $`J_-`$ are the sums of the $`e_n`$ over the places with $`s_n=+1`$ and $`s_n=-1`$. The sum $`\sigma=\sum u_n`$ does not change. If $`|\sigma|\lt\ell`$, the word becomes a word of signs, the *final word*, which has both signs. More exactly, the letters of the final word are the final signs of the tokens that move around the cycle; see Section 1 of [71] and Lemma 2.1 of [67]. The final words of the rotations of a start word are the rotations of its final word. If the signs of the start word change $`2\rho+2m`$ times around the cycle and those of the final word $`2\rho`$ times, the start word *loses $`m`$ pairs* of runs. A *run* is a maximal sequence of neighbouring places with equal signs.

Let $`\ell\ge3`$ and $`L=\ell-2`$. We consider the final word $`w=-+^{\ell-1}`$ with exactly one sign $`-`$. Then $`\sigma=\ell-2`$. If the start word has $`d+1`$ signs $`-`$, it follows that $`J_+=J_-+d`$ and $`0\le d\le L`$.

**The bijection.** Let $`\Omega_m(d,j)`$ be the set of the words with $`j`$ letters $`t`$, $`d`$ letters $`D`$ and $`L-d`$ letters $`E`$, in which $`m`$ letters $`D`$ and $`m`$ letters $`E`$ are marked, such that for $`i=1,\dots,m`$ the $`i`$-th marked $`D`$ stands before the $`i`$-th marked $`E`$.

**Theorem 1.** *The start words with the final word $`w`$, with $`d+1`$ signs $`-`$, with $`J_-=j`$ and with $`m`$ lost pairs are in bijection with $`\Omega_m(d,j)`$. Their number is*

```math
\frac1{m+1}\binom dm\binom{L-d}m\cdot\binom Ld\binom{j+L}L .
```

The bijection is described in Section 2. The proof does not use the trace formula. With $`\sum_m\frac1{m+1}\binom dm\binom{L-d}m=\frac1{d+1}\binom{L+1}d`$ we get again the total number $`\frac1{L+1}\binom{L+1}d\binom{L+1}{d+1}\binom{j+L}L`$, which is Proposition 4.2 of [67].

**The weights.** On a module with the basis $`\varepsilon_0,\varepsilon_1,\dots`$ let

```math
A\varepsilon_n=\varepsilon_{n+1},\quad B\varepsilon_n=(1-t^n)\varepsilon_{n-1},\quad T\varepsilon_n=t^n\varepsilon_n,\qquad E=1+A,\quad D=1+uB .
```

A *configuration* is a word $`c=c_1\dots c_L`$ in the letters $`D,E`$. We read its letters as successive steps, so its operator is $`\mathrm{Op}(c)=c_L\cdots c_2c_1`$, with $`c_1`$ on the right. Let

```math
W_c=\sum_{m\ge0}u^mW_{c,m}(t)=\frac{\mathrm{tr}\big(\mathrm{Op}(c)\,T\big)}{(1-t)^L}.\qquad\text{(1.2)}
```

By Theorem A of [71], with $`t=pq`$, the generating function $`\sum u^mp^{J_+}q^{J_-}`$ of the start words with the final word $`w`$ is

```math
\Gamma(w)=\frac1{(1-t)^L}\,\mathrm{tr}\big((E+pD)^L\,T\big)=\sum_cp^{d(c)}\,W_c,\qquad\text{(1.3)}
```

where $`d(c)`$ is the number of letters $`D`$ in $`c`$. For $`u=1`$ we have

```math
DE-tED=(1-t)(D+E),\qquad DT-tTD=(1-t)T,\qquad TE-tET=(1-t)T .
```

These are the relations of the matrix product for the partially asymmetric exclusion process with first-class particles $`D`$, holes $`E`$ and second-class particles $`T`$ (Prolhac, Evans and Mallick, arXiv:0812.3293), where $`t`$ is the asymmetry. So for $`u=1`$, for a number $`0\le t\lt1`$ and up to a common factor for fixed $`L`$ and $`d`$, $`W_c=\sum_mW_{c,m}`$ is the stationary weight of the configuration $`c_L\dots c_1T`$ on a ring with one second-class particle. The single $`W_{c,m}`$ are not stationary weights in general. For example, for $`L=2`$, $`d=1`$, $`t=0`$ the part $`m=0`$ is the same for $`DE`$ and $`ED`$, but $`W_{DE}=1`$ and $`W_{ED}=2`$.

**Theorem 3.** *There is a map from the start words with the final word $`w=-+^{\ell-1}`$ to the configurations with the following property. For each configuration $`c`$ and each $`m\ge0`$, the start words that lose $`m`$ pairs and have the value $`c`$ have the generating function $`\sum t^{J_-}=W_{c,m}(t)`$. The value $`c`$ has $`d`$ letters $`D`$ if the start word has $`d+1`$ signs $`-`$.*

The map is defined in Section 4, by one rule for all $`m`$. **The rule comes from the relations of the operators and not from the motion of the signs, and it is not the only map with this property.** For $`m\le1`$, and so for all start words with $`\ell\le5`$, there is also a map that compares two gaps. For $`\ell=4`$ it is written out in Corollary 4.

[67] is AMR-2026-067 and [71] is AMR-2026-071.

## 2 The bijection

*Proof of Theorem 1.* A start word with $`\sigma=\ell-2`$ has a final word with exactly one sign $`-`$. The $`\ell`$ rotations of this final word are different, so a start word with $`\sigma=\ell-2`$ has no rotational symmetry, and exactly one of its rotations has the final word $`w`$. So we have to count cyclic words with $`\sigma=\ell-2`$, that is, words up to rotation.

*Encoding.* The final word has one run of each sign. So a cyclic word that loses $`m`$ pairs has runs $`R_1,S_1,\dots,R_{m+1},S_{m+1}`$ in the cyclic order, where the $`R_i`$ have the sign $`-`$ and the $`S_i`$ the sign $`+`$. We choose the run that is called $`R_1`$. From the places of $`R_1,\dots,R_{m+1}`$, in this order, we form the *lower sequence*: a place with the excess $`e`$ gives $`e`$ letters $`t`$, and between two successive places we put a letter $`D`$, which is marked if the places belong to different runs. It has $`j`$ letters $`t`$ and $`d`$ letters $`D`$, of which $`m`$ are marked. In the same way the places of $`S_1,\dots,S_{m+1}`$ give the *upper sequence*, with letters $`x`$ for the units of excess, and letters $`E`$ between the places, which are marked if the places belong to different runs. It has $`J_+=j+d`$ letters $`x`$ and $`L-d`$ letters $`E`$, of which $`m`$ are marked. Now we replace the letters $`x`$ of the upper sequence, in their order, by the letters of the lower sequence.

The result is a word in $`j`$ letters $`t`$, $`d`$ letters $`D`$ and $`L-d`$ letters $`E`$, with $`m`$ marks of each kind. Conversely, let such a word be given. If we delete the letters $`E`$, we get the lower sequence. If we replace the letters $`t,D`$ by $`x`$, we get the upper sequence. The letters $`D`$ and $`E`$ separate the places, and the marked ones separate the runs. So we get back the cyclic word and the run $`R_1`$. Hence each word with $`m`$ marks of each kind, without a condition on their order, comes from exactly one cyclic word with a choice of $`R_1`$.

*The order of the marks.* Let $`R_i`$ have $`a_i`$ places and the total excess $`E_i`$, and $`S_i`$ the total excess $`F_i`$. The $`i`$-th marked $`D`$ is the letter with the number $`\sum_{k\le i}(E_k+a_k)`$ of the lower sequence. Before the $`i`$-th marked $`E`$ there are $`\sum_{k\le i}F_k`$ letters of the lower sequence. So the $`i`$-th marked $`D`$ stands before the $`i`$-th marked $`E`$ if and only if $`\sum_{k\le i}\delta_k\ge0`$, where $`\delta_k=F_k-E_k-a_k`$. We have

```math
\sum_{k=1}^{m+1}\delta_k=J_+-J_--(d+1)=-1 .
```

*The cycle lemma.* If integers $`\delta_1,\dots,\delta_{m+1}`$ have the sum $`-1`$, there is exactly one rotation for which the sums of the first $`i`$ terms are $`\ge0`$ for $`i=1,\dots,m`$. Indeed, let $`\Delta_i=\delta_1+\dots+\delta_i`$, $`0\le i\le m`$. If we begin after $`\delta_i`$, the $`m`$ partial sums are $`\Delta_k-\Delta_i`$ for $`i\lt k\le m`$ and $`\Delta_k-\Delta_i-1`$ for $`0\le k\lt i`$. They are all $`\ge0`$ if and only if $`\Delta_i`$ is the minimum of the $`\Delta_k`$ and $`i`$ is the first index where it is attained.

So exactly one choice of $`R_1`$ gives an element of $`\Omega_m(d,j)`$. This is the bijection. There are $`\binom dm\binom{L-d}m\cdot\frac{(j+L)!}{j!\,d!\,(L-d)!}`$ words with marks, and we divide by $`m+1`$. $`\square`$

**Example.** Let $`\ell=7`$, let the signs be $`-++--++`$ and the excesses $`1,3,0,0,2,0,2`$. Then $`L=5`$, $`d=2`$, $`j=3`$ and $`J_+=5`$. The runs are $`R_1=(1)`$, $`S_1=(3,0)`$, $`R_2=(0,2)`$, $`S_2=(0,2)`$, given by the excesses of their places, and $`m=1`$. We write marked letters with a star. The lower sequence is $`t\,D^*D\,t\,t`$ and the upper one $`x\,x\,x\,E\,E^*E\,x\,x`$. The word is $`t\,D^*D\,E\,E^*E\,t\,t`$, and $`D^*`$ stands before $`E^*`$. The other choice of $`R_1`$ does not have this property.

## 3 The weights

Let $`\pi`$ be a word with $`m`$ letters $`D`$ and $`m`$ letters $`E`$. We read $`E`$ as a step up and $`D`$ as a step down and begin at the height $`0`$. Let $`b_1,\dots,b_m`$ be the heights before the steps down. We write $`[k]=(1-t^k)/(1-t)`$ and $`[k]!=[1][2]\cdots[k]`$, and $`C_m=\frac1{m+1}\binom{2m}m`$.

**Lemma 2.** *There is a polynomial $`N_\pi(t)`$ with coefficients in $`\mathbb Z_{\ge0}`$ such that*

```math
\sum_{n\ge0}t^n\prod_{i=1}^m[n+b_i]=\frac{N_\pi(t)}{(1-t)(1-t^2)\cdots(1-t^{m+1})}.
```

*Moreover $`N_\pi(1)=m!`$ and $`\sum_\pi N_\pi(t)=C_m\,[m+1]!`$, where the sum is over all $`\binom{2m}m`$ words $`\pi`$.*

For example $`N_{DE}=t`$ and $`N_{ED}=1`$. For $`m=2`$:

| $`\pi`$ | $`DDEE`$ | $`DEDE`$ | $`DEED`$ | $`EDDE`$ | $`EDED`$ | $`EEDD`$ |
|---|---|---|---|---|---|---|
| $`N_\pi`$ | $`t^2+t^3`$ | $`t+t^3`$ | $`t+t^2`$ | $`t+t^2`$ | $`1+t^2`$ | $`1+t`$ |

*Proof.* For $`m=0`$ we have $`N_\pi=1`$. Let $`m\ge1`$. For integers $`M`$ and $`0\le r\le k+1`$ one checks

```math
[M+r]\,[k+1]=[r]\,[M+k+1]+t^r\,[k+1-r]\,[M].
```

With $`M=n+i-k`$ and $`r=b-i+k`$ this gives, for $`n,i\ge0`$,

```math
[n+b]{n+i\brack k}=[r]{n+i+1\brack k+1}+t^r\,[k+1-r]{n+i\brack k+1}.\qquad\text{(3.1)}
```

We begin with $`1={n\brack0}`$, that is $`k=i=0`$, and multiply by the factors $`[n+b]`$, $`b\in\lbrace b_1,\dots,b_m\rbrace`$, in this order: first the $`b\ge1`$, increasing, then the $`b\le0`$, decreasing. Since the path is closed, it passes down from each height between $`0`$ and its maximum. So the values $`b\ge1`$ that occur are $`1,2,\dots`$ up to the maximum, without a gap. In the same way the values $`b\le0`$ that occur are $`0,-1,\dots`$ without a gap. We claim that at each step $`0\le r\le k+1`$ and $`0\le i\le k`$ for all terms with a coefficient other than $`0`$. The bounds for $`i`$ are kept by (3.1).

*First part.* After the value $`b'`$ has been used, all terms have $`i\ge b'`$; at the beginning this holds with $`b'=0`$. Indeed, let $`b=b'+1`$ be used for the first time. A term with $`i=b-1`$ has $`r=k+1`$, so only the first term of (3.1) remains, and there $`i`$ becomes $`b`$. Hence always $`1\le b\le i+1`$, and with $`i\le k`$ we get $`0\le r\le k+1`$.

*Second part.* Let $`c=k-i\ge0`$. After the value $`b'\le0`$ has been used, all terms have $`c\ge1-b'`$. Indeed, let $`b=0`$, or $`b=b'-1`$, be used for the first time. Before that, $`c\ge-b`$. A term with $`c=-b`$ has $`r=b+c=0`$, so only the second term of (3.1) remains, and there $`c`$ increases by $`1`$. Hence always $`r=b+c\ge0`$, and $`r\le k+1`$ because of $`b\le0\le i`$.

So all coefficients are polynomials with coefficients $`\ge0`$, and after $`m`$ steps

```math
\prod_{i=1}^m[n+b_i]=\sum_{i=0}^mC_{m,i}(t){n+i\brack m},\qquad N_\pi(t)=\sum_{i=0}^mt^{m-i}C_{m,i}(t),
```

because $`\sum_{n\ge0}t^n{n+i\brack m}=t^{m-i}/\prod_{k=1}^{m+1}(1-t^k)`$ for $`0\le i\le m`$. For $`t=1`$ the two factors in (3.1) have the sum $`k+1`$. So $`N_\pi(1)=1\cdot2\cdots m`$.

*The sum over $`\pi`$.* If the path that begins at the height $`n\ge0`$ goes below $`0`$, one of the factors is $`[0]=0`$. So the coefficient of $`u^m`$ in $`\mathrm{tr}(\mathrm{Op}(\pi)T)`$, where all letters act by $`A`$ or $`uB`$, is $`(1-t)^m\sum_nt^n\prod_i[n+b_i]`$. We take $`\ell=2m+2`$, so $`L=2m`$, and the start words with $`d=m`$ and $`m`$ lost pairs. By (1.3) their generating function is

```math
\sum_\pi W_{\pi,m}=\frac1{(1-t)^m}\sum_\pi\frac{N_\pi(t)}{\prod_{k=1}^{m+1}(1-t^k)}.
```

By Theorem 1 it is $`\sum_jt^jC_m\binom{j+2m}{2m}=C_m/(1-t)^{2m+1}`$. We compare. $`\square`$

A second proof of Lemma 2 is given in Section 4, after Corollary 7.

*Relation to $`q`$-hit numbers.* Let $`b_{(1)}\le\dots\le b_{(m)}`$ be the heights in increasing order and $`\lambda_{m+1-i}=i-b_{(i)}`$. The heights form an interval that contains $`0`$ or $`1`$, so $`\lambda`$ is a partition with $`m\ge\lambda_1\ge\dots\ge\lambda_m\ge0`$. In the convention of Nadeau and Tewari (arXiv:2208.04128, Section 4.2, equation (4.4)), who follow Garsia and Remmel, the $`q`$-hit numbers $`H_h(\lambda,t)`$ of the board $`\lambda`$ are defined by

```math
\sum_{n\ge0}z^n\prod_{i=1}^m[n+b_{(i)}]=\frac{\sum_{h=0}^mH_h(\lambda,t)\,z^h}{\prod_{k=0}^m(1-zt^k)}.
```

With $`z=t`$ we get $`N_\pi(t)=\sum_ht^hH_h(\lambda,t)`$. So $`N_\pi`$ is a special value of the generating polynomial of the $`q`$-hit numbers, and that its coefficients are not negative follows also from the known positivity of these numbers. In general $`N_\pi`$ is not a single $`q`$-hit number up to a power of $`t`$. For $`\pi=DEDE`$ we have $`\lambda=(2,1)`$, $`H_1=1`$, $`H_2=t`$ and $`N_\pi=t+t^3`$.

## 4 The statistic

A *ballot word* is a word with $`m`$ letters $`D`$ and $`m`$ letters $`E`$ in which the $`i`$-th $`D`$ stands before the $`i`$-th $`E`$ for all $`i`$. There are $`C_m`$ of them.

**The parking rule.** Let $`c`$ be a circular word with $`m`$ letters $`D`$, numbered $`D_1,\dots,D_m`$, and $`m+1`$ letters $`E`$, and let $`x=(x_1,\dots,x_m)\in\mathbb Z_{\ge0}^m`$. For $`i=1,\dots,m`$, one after the other, $`D_i`$ goes to the left around the circle, passes $`x_i`$ of the letters $`E`$ that are still there, and removes the next one. It may go around several times. We write $`T(c,x)`$ for the letter $`E`$ that remains at the end, and $`\pi(c,x)`$ for the word with $`m`$ letters $`D`$ and $`m`$ letters $`E`$ that we read to the right, beginning after $`T(c,x)`$.

For a letter $`T`$ of $`c`$ among the $`E`$ let $`\pi`$ be the word read after $`T`$, with the heights $`b_i`$ as in Section 3, and

```math
V(c,T)=\sum_{n\ge0}t^n\prod_{i=1}^m[n+b_i].
```

If the path that begins at $`n`$ goes below $`0`$, it has a factor $`[0]`$, and its product is $`0`$.

**Lemma 6.** *For each letter $`T`$ of $`c`$ among the $`E`$ we have, as power series,*

```math
\sum_{x:\,T(c,x)=T}t^{x_1+\dots+x_m}=(1-t)\,V(c,T).
```

*Proof.* We compare $`V`$ for different words.

(a) Let a letter $`E\ne T`$ stand directly before a letter $`D`$, at the height $`h`$. Let $`c'`$ be the word with these two letters exchanged and $`c''`$ the word without them. The factor of this $`D`$ is $`[h+1]`$ in $`c`$ and $`[h]`$ in $`c'`$, and all other factors are equal. With $`[h+1]=t[h]+1`$ we get $`V(c,T)=t\,V(c',T)+V(c'',T)`$.

(b) Let $`D`$ stand directly after $`T`$, and let $`c'`$ be the word in which this $`D`$ stands directly before $`T`$ instead. The word after $`T`$ is $`D\rho`$ in $`c`$ and $`\rho D`$ in $`c'`$, and $`\rho`$ has one more letter $`E`$ than letters $`D`$. Let $`f(a)`$ be the product of the factors of $`\rho`$ if $`\rho`$ begins at the height $`a`$. Then

```math
V(c,T)=\sum_{n\ge1}t^n\,[n]\,f(n-1)=t\sum_{a\ge0}t^a\,[a+1]\,f(a)=t\,V(c',T),
```

because $`\rho`$ ends at the height $`a+1`$.

(c) If two neighbouring letters $`D`$ are exchanged, $`V`$ does not change.

Now let one letter $`D`$ go to the left once around the circle. It passes all $`r=m+1`$ letters $`E`$, of which $`T`$ is one, and at the end the word is the same as before. Let $`E_{(k)}`$, $`0\le k\lt r`$, be the letter $`E`$ that it meets after it has passed $`k`$ of them. By (a), (b) and (c)

```math
V(c,T)=t^r\,V(c,T)+\sum_{0\le k\lt r,\ E_{(k)}\ne T}t^k\,V(c-D-E_{(k)},T),
```

where $`c-D-E_{(k)}`$ is the word without these two letters. We divide by $`1-t^r`$ and get the same sum over all $`k\ge0`$ with $`E_{(k\bmod r)}\ne T`$. We do this for $`D_1,\dots,D_m`$, one after the other. At the end only $`T`$ remains, with $`V=\sum_nt^n=1/(1-t)`$, and the sum is over all $`x`$ for which $`T`$ is never removed. $`\square`$

The proof works for every order of the letters $`D`$. For a fixed $`x`$ the letter $`T(c,x)`$ can depend on the order, but the generating function in the lemma does not.

**Corollary 7.** *(a) For the word $`\pi`$ that is read after $`T`$&#8203;*

```math
N_\pi(t)=\sum_{\substack{x:\,T(c,x)=T\\0\le x_i\le m+1-i}}t^{x_1+\dots+x_m}.
```

*(b) The $`m+1`$ words $`\pi`$ that belong to the $`m+1`$ letters $`E`$ of $`c`$ are different, exactly one of them is a ballot word, and the sum of their $`N_\pi`$ is $`[m+1]!`$.*

*Proof.* When $`D_i`$ goes, $`m+2-i`$ letters $`E`$ are there, and only the residue of $`x_i`$ modulo $`m+2-i`$ matters. So the sum in Lemma 6 is the sum in (a) times $`\prod_{k=2}^{m+1}(1-t^k)^{-1}`$, and $`V(c,T)`$ is the sum in (a) divided by $`\prod_{k=1}^{m+1}(1-t^k)`$. This is the equation that defines $`N_\pi`$ in Lemma 2. For (b): $`m`$ and $`m+1`$ have no common divisor, so $`c`$ has no rotational symmetry, and the words are different. The word $`\pi E`$ consists of $`m+1`$ blocks $`D^{a_i}E`$ with $`a_i\ge0`$, and $`\sum(a_i-1)=-1`$. It is a ballot word followed by $`E`$ if and only if $`\sum_{k\le i}(a_k-1)\ge0`$ for $`i=1,\dots,m`$. By the cycle lemma of Section 2 this holds for exactly one of the $`m+1`$ choices of $`T`$. The sum over all $`T`$ is the sum over the whole box, $`\prod_{i=1}^m[m+2-i]=[m+1]!`$. $`\square`$

This gives a second proof of Lemma 2, which does not use Theorem A of [71]: the coefficients in (a) are not negative; for $`t=1`$ there are $`m(m-1)\cdots1`$ choices that never remove $`T`$; and by (b) the $`\binom{2m}m`$ words $`\pi`$ form $`C_m`$ classes with the sum $`[m+1]!`$ each. For $`m=2`$ the two classes are $`DDEE,EDDE,EEDD`$ and $`DEDE,DEED,EDED`$; compare the table in Section 3.

*Origin.* Lemma 6 and Corollary 7 (a) are special cases of results of Martin (arXiv:1810.10650). His Algorithm 1 for two types assigns arrivals, in an arbitrary order, to services on a ring; if $`r`$ services are free, the $`j`$-th of them is taken with the probability $`t^{j-1}/[r]`$. With arrivals at the letters $`D`$, services at the letters $`E`$ and the direction reversed this is the parking rule with the labels of Corollary 7, and $`N_\pi(t)/[m+1]!`$ is the probability that $`T`$ is the unused service. The proof in Section 4.2 there is for fixed sets of arrivals and services. This connection is from the report [ANS-675](../../reviews/ANS-675-codex-circular-parking.md). The proof above is a direct one.

**The statistic.** Let a word in $`\Omega_m(d,j)`$ be given, and let $`\pi_0`$ be the word of its marked letters; it is a ballot word. Let $`x_i`$ be the number of letters $`t`$ directly before the $`i`$-th marked $`D`$, that is, between it and the preceding letter $`D`$ or $`E`$ or the beginning of the word. Let $`c=E\pi_0`$, as a circular word, with the letters $`D`$ numbered from left to right. We replace the marked letters, in their order, by the letters of $`\pi(c,x)`$, and delete the letters $`t`$ and the marks. The result is the value of the statistic on the start word that belongs to the given word by Theorem 1.

*Proof of Theorem 3.* The number of letters $`D`$ remains $`d`$. Fix a configuration $`c_0`$ and $`2m`$ positions in it that carry a word $`\pi`$ with $`m`$ letters of each kind. We look for the words of the sets $`\Omega_m(d,j)`$, $`j\ge0`$, with these marked positions and the value $`c_0`$. By Corollary 7 (b) exactly one rotation of the circular word $`E\pi`$ that begins with $`E`$ has the form $`E\pi_0`$ with a ballot word $`\pi_0`$. So $`\pi_0`$, all letters $`D,E`$ of the word with their marks, and the letter $`T`$ of $`c=E\pi_0`$ after which $`\pi`$ is read are determined. A word in $`\Omega_m(d,j)`$ has $`L+1`$ *gaps*: the numbers of letters $`t`$ before, between and after its letters $`D,E`$. The $`x_i`$ are $`m`$ different ones of them. The value is $`c_0`$ if and only if $`T(c,x)=T`$, and the other $`L+1-m`$ gaps are free. By Lemma 6 the generating function of these words is

```math
\frac{(1-t)\,V(c,T)}{(1-t)^{L+1-m}}=\frac{(1-t)^m\sum_{n\ge0}t^n\prod_i[n+b_i]}{(1-t)^L}.
```

On the other side, the coefficient of $`u^m`$ in $`\mathrm{tr}(\mathrm{Op}(c_0)T)`$, now with the operator $`T`$, is a sum over the choices of $`m`$ letters $`D`$ of $`c_0`$ that act as $`uB`$ and $`m`$ letters $`E`$ that act as $`A`$. If these letters form the word $`\pi`$, the choice contributes $`(1-t)^m\sum_nt^n\prod_i[n+b_i]`$, as in the proof of Lemma 2. After division by $`(1-t)^L`$ this is the same function. We sum over the positions. $`\square`$

In the example of Section 2 we have $`x_1=1`$ and $`c=E\,D\,E`$. The letter $`D`$ passes the first $`E`$ and removes the other one. So $`T`$ is the first $`E`$, $`\pi=DE`$, and the value of the statistic is $`DDEEE`$. For an example with $`m=2`$ let $`\ell=6`$ and let the signs be $`-+-+-+`$ with the excesses $`0,0,0,0,2,4`$. The word is $`t\,t\,D^*D^*E^*E^*`$, so $`x=(2,0)`$ and $`c=E\,D_1D_2\,E'E''`$. $`D_1`$ passes $`E`$ and $`E''`$ and removes $`E'`$, then $`D_2`$ removes $`E`$. So $`T=E''`$, and the value is $`EDDE`$.

**The choice of the gaps.** The gaps directly before the marked letters $`D`$ are not the only possible choice. Suppose that for each word in $`D,E`$ with marks an ordered list of $`m`$ different gaps is chosen, which depends only on the letters $`D,E`$, their order and their marks, but not on the numbers of letters $`t`$. Then the proof works with the lengths of these gaps as $`x_1,\dots,x_m`$, for example with the first $`m`$ gaps.

**What the theorem does not give.** The rule is the same for all $`m`$ and uses no table. It comes from the relations of the operators: (a) corresponds to $`BA=tAB+(1-t)`$ and (b) to $`BT=tTB`$. It does not come from the motion of the signs: we do not know what the way of a letter $`D`$ around the circle or the letter $`T`$ means for the rule (1.1). The statistic is also not unique: other gaps, or for $`m\le1`$ the comparison statistic below, give other maps with the property of Theorem 3. The $`m+1`$ letters $`E`$ of $`c`$ correspond to the ends of the $`m+1`$ runs of signs $`+`$, since the encoding omits the last separator; the rule chooses one of them.

**The comparison statistic for $`m\le1`$.** In version 1 the statistic was defined in another way. For $`m\le1`$ this is still useful, because it gives a simple rule for $`\ell=4`$. For $`m=0`$ it is the same as above. For $`m=1`$ let $`x_1,x_2`$ be the first two gaps. We replace the marked letters by $`DE`$ if $`x_1\lt x_2`$ and by $`ED`$ if $`x_1\ge x_2`$. This statistic, too, has the property of Theorem 3 for $`m\le1`$. Indeed

```math
\sum_{x_1\lt x_2}t^{x_1+x_2}=\frac t{(1-t)(1-t^2)},\qquad\sum_{x_1\ge x_2}t^{x_1+x_2}=\frac1{(1-t)(1-t^2)},
```

and with $`N_{DE}=t`$ and $`N_{ED}=1`$ these are the sums $`V`$ for $`\pi=DE`$ and $`\pi=ED`$. The other $`L-1`$ gaps are free, and the proof goes on as before. For $`m\ge2`$ version 1 used a table that was chosen only so that the numbers agree; it is not needed any more.

**Corollary 4.** *Let $`\ell=4`$. For the start words with the final word $`-+++`$ and exactly two signs $`-`$ the comparison statistic is given as follows.*

- *Let the signs $`-`$ be neighbours, with the excesses $`e_1,e_2,f_1,f_2`$ in the cyclic order $`--++`$. The value is $`DE`$ if $`f_1\gt e_1`$, and $`ED`$ otherwise.*
- *Let the signs alternate. There is exactly one way to begin at a sign $`-`$ such that the excesses $`e_1,f_1,e_2,f_2`$ in the order $`-+-+`$ satisfy $`f_1\gt e_1`$. The value is $`DE`$ if $`f_1\gt2e_1+1`$, and $`ED`$ otherwise.*

*Proof.* In the first case $`m=0`$, the lower sequence is $`t^{e_1}D\,t^{e_2}`$, and in the word the letter $`E`$ comes after $`f_1`$ letters of the lower sequence. So $`D`$ stands before $`E`$ if and only if $`f_1\gt e_1`$. In the second case $`m=1`$ and $`(f_1-e_1)+(f_2-e_2)=1`$, so exactly one of the two differences is positive. The word is $`t^{e_1}D^*\,t^{f_1-e_1-1}E^*\,t^{f_2}`$, and $`x_1\lt x_2`$ means $`e_1\lt f_1-e_1-1`$. $`\square`$

With one or three signs $`-`$ the only configurations are $`EE`$ and $`DD`$. The corollary is not true for the statistic defined by the parking rule. In the first case the two statistics are equal. In the second case $`x_1=e_1`$ and $`c=E\,D\,E`$, so the value of the parking statistic is $`DE`$ if $`e_1`$ is odd, and $`ED`$ if $`e_1`$ is even.

**Corollary 5.** *For $`u=1`$ and $`0\le d\le L`$&#8203;*

```math
\sum_{c:\,d(c)=d}\mathrm{tr}\big(\mathrm{Op}(c)\,T\big)=\frac1{1-t}\cdot\frac1{L+1}\binom{L+1}d\binom{L+1}{d+1}.
```

*Proof.* By (1.3) and the total number after Theorem 1 the left side is $`(1-t)^L\sum_jt^j\frac1{L+1}\binom{L+1}d\binom{L+1}{d+1}\binom{j+L}L`$. $`\square`$

So the sum of these traces depends on $`t`$ only by the factor $`1/(1-t)`$. For the weights of (1.2), which contain the factor $`(1-t)^{-L}`$, the sum over $`c`$ with $`d(c)=d`$ at $`u=1`$ is $`(1-t)^{-L-1}\frac1{L+1}\binom{L+1}d\binom{L+1}{d+1}`$.

The corollary is a special case of a known result. Martin (arXiv:1810.10650, Section 4.1) writes the weights of queues on a ring as entries of these matrices, up to transposition (Lemma 4.1), and shows that for given sets of arrivals and services the sum of the weights is $`1/(1-t^k)`$, where $`k`$ is the difference of the numbers of services and arrivals (Lemma 4.2). For $`k=1`$ there are $`\binom{L+1}d\binom{L+1}{d+1}`$ pairs of sets with $`d`$ arrivals on a ring with $`L+1`$ places, and the division by $`L+1`$ fixes the place of the second-class particle. The report [ANS-673](../../reviews/ANS-673-codex-one-minus-sign-text.md) named this source. For the totally asymmetric process, $`t=0`$, the Narayana number is a known result of Derrida and others, quoted by Woelki (arXiv:1311.2388).

## 5 Computations (not part of the proofs)

The program is `programs/check_words.py`, its output `data/logs/check_words.txt`. The final words are found by the rule (1.1) itself.

1. *Lemma 2.* For all words $`\pi`$ with $`m\le5`$: the coefficients of $`N_\pi`$ are not negative, $`N_\pi(1)=m!`$, the sum over $`\pi`$, and $`N_\pi=\sum t^hH_h`$, where the $`H_h`$ are computed from their definition. The series up to $`t^{14}`$ for $`m\le4`$.
2. *Lemma 6* for all words $`\pi`$, up to $`t^{12}`$ for $`m=1,2`$, $`t^{10}`$ for $`m=3`$ and $`t^7`$ for $`m=4`$, also with the letters $`D`$ in the reversed order. As a control the letters $`D`$ go to the right instead of to the left; then the series is right only for $`0`$ of $`2`$, $`2`$ of $`6`$, $`0`$ of $`20`$ and $`8`$ of $`70`$ words. *Corollary 7* for all words with $`m\le6`$.
3. *Theorems 1 and 3.* All start words with the final word $`-+^{\ell-1}`$ in the ranges of the table; for $`\ell=8`$ only those with $`d=3`$. A case is a triple $`(d,j,m)`$.

| $`\ell`$ | $`J_-\le`$ | start words | cases | cases with $`m=1`$ | $`m=2`$ | $`m=3`$ | control fails |
|---|---|---|---|---|---|---|---|
| 3 | 6 | 56 | 14 | 0 | 0 | 0 | 0 |
| 4 | 7 | 600 | 32 | 8 | 0 | 0 | 8 |
| 5 | 5 | 1764 | 36 | 12 | 0 | 0 | 12 |
| 6 | 4 | 5292 | 45 | 15 | 5 | 0 | 20 |
| 7 | 2 | 3696 | 36 | 12 | 6 | 0 | 18 |
| 8, $`d=3`$ | 4 | 57750 | 20 | 5 | 5 | 5 | 15 |
| sum | | 69158 | 183 | 52 | 16 | 5 | 73 |

In all cases there is exactly one good choice of $`R_1`$, the words are different, and their number is that of Theorem 1. The values of the statistic have the numbers of Theorem 3, where the weights are computed from the trace. This holds for the gaps directly before the marked letters $`D`$ and also for the first $`m`$ gaps. In the control the letters $`D`$ go to the right. A case counts as failed if the number is wrong for at least one configuration. The control fails in all $`73`$ cases with $`m\gt0`$.

4. *Corollary 4* against the definition of the comparison statistic, and the rule with the parity of $`e_1`$ against the parking rule, for all $`1092`$ start words with $`J_-\le11`$. The numbers of the value $`DE`$ are $`1,4,8,14,21,30,40,52,65,80,96,114`$ for both statistics, as the weights say.
5. *Corollary 5* up to $`t^8`$ for $`L\le6`$.

## 6 Open questions

- *A meaning in the motion of the signs.* Can the parking rule, or another rule with the property of Theorem 3, be read from the motion of the signs under (1.1)?
- *Histories.* Is there a weight-preserving correspondence between the start words and the periodic histories of the height behind the trace, and not only the configurations?
- *Other final words.* If the final word has two or more signs of each kind, it is not determined by $`\sigma`$ up to rotation. The proof of Theorem 1 does not apply, and nothing is claimed here.

## 7 Relation to known results

We searched on 2026-12-25 by web search and DataCite. We did not find the correspondence of Theorem 3 or the count of Theorem 1 for the rule (1.1). The searches were short, so this says little. The papers marked (r) were read in the relevant part.

- The cycle lemma is classical.
- The matrices for the exclusion process with two types of particles on a ring are in Prolhac, Evans and Mallick (r). Martin (r) explains them by queues, and Corollary 5 follows from Lemmas 4.1 and 4.2 there. Lemma 6 and Corollary 7 (a) are special cases of Algorithm 1 and its proof there, see Section 4. There are combinatorial models with tableaux for the exclusion process with open boundaries, for example by Brak, Corteel, Essam, Parviainen and Rechnitzer, and by Corteel and Williams; we did not compare them with our map.
- For the $`q`$-hit numbers see Section 3. The definition in Nadeau and Tewari (r) was read; the original paper of Garsia and Remmel was not.
- Nadeau and Tewari (r, Remark 2.1) have a *cyclic sum rule*: the sum of the remixed Eulerian numbers over a class of rotations is $`[r]!`$. It is similar to Corollary 7 (b), but the classes are different, and we do not know a direct derivation of one from the other.
- We do not know an equivalence of the rule (1.1) with an exclusion process. Theorem 3 compares only numbers of start words with a refinement of the stationary weights.

## 8 Provenance

The statements, proofs and programs are by Claude. A working note with Theorems 1 and 3, Lemma 2 and Corollary 4 and their proofs was reviewed by Codex in [ANS-663](../../reviews/ANS-663-codex-pasep-bijection.md). In the note and the report Lemma 2 is called Lemma 3, and Theorem 3 is called Theorem 2. This was not a blind review: the reviewer had the proofs. The verdict is that these results are proved, that the statistic is explicit for $`m\le1`$, and that for $`m\ge2`$ it depends on a chosen table; this was the statistic of version 1. The report asks for these corrections, which are made here:

- The note said that the $`N_\pi`$ are, up to a power of $`t`$, single $`q`$-hit numbers. This is false. The correct statement at the end of Section 3 and the example $`DEDE`$ are from the report.
- The note said that there are $`126`$ cases with $`m\gt0`$. The correct number is $`58`$; a column of running totals had been added up.
- In the proof of Corollary 4 a statement about the lower sequence had been made about the word.
- The case $`m=0`$ of Lemma 2 is treated separately, and the notation $`\mathrm{Op}(c)`$ makes the order of the operators explicit.

From the report we also took the inverse of the encoding in Section 2, the short proof of the cycle lemma, and the proof of $`N_\pi(1)=m!`$.

**Independent computations of the reviewer.** According to the report, a separately written program confirmed Theorems 1 and 3 for the same $`11408`$ start words and $`163`$ cases, including the inverse of the encoding, Lemma 2 for $`m\le5`$, and Corollary 4 for $`J_-\le11`$.

**Review of the text.** After these corrections Codex reviewed the text of this report, with the README and the program ([ANS-673](../../reviews/ANS-673-codex-one-minus-sign-text.md)). It found the proofs, also those of Corollary 5 and of the example in Section 2, the remark on $`q`$-hit numbers and the statements on the exclusion process correct. It ran `check_words.py` with the same output, and confirmed all numbers of Section 5 with a separately written program. It also checked the stationary equations of the process for $`L\le5`$ and $`t=0,1/3,2/3`$. These changes were asked for and are made:

- The single $`W_{c,m}`$ are called a refinement of the stationary weights, in the abstract, in Section 1 and in the README. The example with $`L=2`$ is from the report.
- After Corollary 5 it is said which weights are summed, and the corollary is attributed to Martin. Before, the text said only that it may be known.
- The condition $`0\le t\lt1`$ for the process and the place in the paper of Nadeau and Tewari are given.
- The README now has the condition under which a start word becomes a word of signs.

**Version 2.** A working note with the parking rule was reviewed by Codex in [ANS-675](../../reviews/ANS-675-codex-circular-parking.md), again not blind. In the note and the report Lemma 6 is called Lemma A, Corollary 7 is Corollary B, and Theorem 3 with the parking rule is Theorem C. The verdict is that all three are proved, with every order of the letters $`D`$, and that the numbers in the table of Section 5 are right; they were computed again with separately written programs, also $`N_\pi`$ for $`m\le6`$. The report asks for these changes, which are made here:

- The condition on the choice of the gaps is stated precisely.
- Corollary 4 is stated only for the comparison statistic.
- Lemma 6 and Corollary 7 (a) are attributed to Martin. The note had only said that his queues are similar.

**What has not been reviewed:** the changes after ANS-673 and ANS-675, that is, the English text of Section 4 in version 2, in particular the paragraphs on the origin and on the comparison statistic, the second proof of the sum in Lemma 2, the sentence on the parity of $`e_1`$, and the program in its present form. The mathematical content of Lemma 6, Corollary 7 and the proof of Theorem 3 is that of the reviewed note.

## References

- AMR-2026-067, *Cyclic words of odd integers under a sign-driven rule: stopping time and numbers of start words*, version 3 (2026), [paper](../signed-cyclic-words/paper.md).
- AMR-2026-071, *Signed cyclic words: a direct proof of the trace formula, and permutations with an alternating part* (2026), [paper](../signed-cyclic-words-trace-proof/paper.md).
- R. Brak, S. Corteel, J. Essam, R. Parviainen, A. Rechnitzer, *A combinatorial derivation of the PASEP stationary state*, Electron. J. Combin. 13 (2006), R108.
- J. B. Martin, *Stationary distributions of the multi-type ASEP*, arXiv:1810.10650.
- P. Nadeau, V. Tewari, *Remixed Eulerian numbers*, arXiv:2208.04128.
- S. Prolhac, M. R. Evans, K. Mallick, *Matrix product solution of the multispecies partially asymmetric exclusion process*, arXiv:0812.3293.
- M. Woelki, *The parallel TASEP, fixed particle number and weighted Motzkin paths*, arXiv:1311.2388.
