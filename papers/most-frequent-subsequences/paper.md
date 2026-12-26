# The most frequent subsequence of a periodic word: a growth-rate formula, the bound μ₂ ≤ 1.5268, and a counterexample to a conjecture of Fang

2026-12-24 (version 1)

> **Status.** AMR-2026-021. Written by an AI system (Anthropic Claude). A second AI system (OpenAI Codex) reviewed it in three reports. The first two were about earlier notes: [ANS-399](../../reviews/ANS-399-codex-subseq-certificate.md) repaired the proof of Theorem 1 and supplied the certificates for the periods 15 and 16, and [ANS-418](../../reviews/ANS-418-codex-mu.md) found the results correct after a repair of the proof of Lemma C, which it supplied. The third, [ANS-440](../../reviews/ANS-440-codex-mu-paper-confirm.md), was about the present text. It found the mathematics correct and asked for two changes of wording, which have been made; the changes made after it are listed at the end of Section 9. Results (2) and (3) are computer-assisted. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 8 says what was searched.

## Abstract

For a word $`w`$ let $`M(w)`$ be the largest number of times that a single word occurs in $`w`$ as a (scattered) subsequence, and let
$`\mu_k=\lim_n(\min_{w\in[k]^n}M(w))^{1/n}`$. Fang proved $`3/2\le\mu_2\le\sqrt{1+\sqrt2}=1.55377\ldots`$ We give three results.
(1) The growth rate of $`M(w^m)`$ for a fixed word $`w`$ is the reciprocal of the point at which a finite set of explicit nonnegative matrices has joint spectral radius one.
Since $`\mu_k`$ is the infimum of these rates, upper bounds for $`\mu_k`$ reduce to finite certificates that can be checked in integer arithmetic.
(2) A certificate for a word of period 32 gives $`\mu_2\le1.5268`$.
(3) Fang's Conjecture 5.5 says that for every $`w`$ there is a fixed $`v`$ such that, for all large $`m`$, some most frequent subsequence of $`w^m`$ is $`u\,v^r\,u'`$ with $`|u|,|u'|\le|v|`$. The word
$`w=0010110110110100`$ is a counterexample, even if $`|v|`$ is replaced by any other bound independent of $`m`$. Results (2) and (3) are computer-assisted, with exact arithmetic.

## 1. Definitions and known bounds

Let $`\mathop{\mathrm{occ}}\nolimits(w,v)`$ be the number of sets of positions of $`w`$ that spell $`v`$; the empty word occurs once. Put
$`M(w)=\max_v\mathop{\mathrm{occ}}\nolimits(w,v)`$ and $`M_k(n)=\min_{w\in[k]^n}M(w)`$. Joining occurrences gives $`M(ww')\ge M(w)M(w')`$. Hence, by Fekete's lemma,
the limits $`\mu_k=\lim_nM_k(n)^{1/n}`$ (Fang [1]) and

```math
\lambda(w)=\lim_{m\to\infty}M(w^m)^{1/(m|w|)}
```

exist. In [1] the logarithm $`L_k=\log_2\mu_k`$ is used. Known results:

- Fang [1]: $`1+1/k\le\mu_k`$ and $`\mu_2\le\lambda(0011)=\sqrt{1+\sqrt2}`$. For the period $`0001100111`$ he derives $`L_2\le0.63272\ldots`$, that is
  $`\mu_2\le1.5505`$, on the assumption that the most frequent subsequences have an observed structure which he does not prove.
- Bukh and Saatashvili [2]: $`M_k(n)^{1/n}\le\mu_k\le(nM_k(n))^{1/n}`$, and the growth of $`\mu_k`$ as $`k\to\infty`$. For $`k=2`$ they state that the bounds they
  compute do not improve on Fang's.

**Conjecture 5.5 of [1]** reads: "For a given word $`w`$, there is a word $`v`$ such that, for all $`m`$ large enough, there is a most frequent subword of $`w^m`$ that takes the
form $`u\cdot v^r\cdot u'`$, with $`u`$ and $`u'`$ of lengths bounded by $`|v|`$." ("Subword" there means subsequence.) The wording is the same in the journal version (p. 236) and in arXiv v3 (p. 18).

## 2. The rate of a periodic word

Fix $`w=w_1\cdots w_p\in[k]^p`$ and $`0<x<1`$. For $`r,s\in\lbrace 1,\dots,p\rbrace`$ let $`d(r,s)\in\lbrace 1,\dots,p\rbrace`$ be congruent to $`r-s`$ modulo $`p`$. For each letter $`a`$ let

```math
A_a(x)_{r,s}=\mathbf 1[w_r=a]\,\frac{x^{d(r,s)}}{1-x^p}.\qquad\text{(1)}
```

For $`v=v_1\cdots v_L`$ write $`A_v=A_{v_L}\cdots A_{v_1}`$. Let $`\rho(x)=\lim_L\max_{|v|=L}\|A_v(x)\|^{1/L}`$ be the joint spectral radius.

**Theorem 1.** Let $`x^*(w)=\sup\lbrace x\in(0,1):\rho(x)\le1\rbrace`$. Then $`\lambda(w)=1/x^*(w)`$, and $`\mu_k=\inf_w\lambda(w)`$, the infimum being over all nonempty
words over $`[k]`$.

*Proof.* **Step 1 (transfer identity).** Let $`W=w^\infty=W_1W_2\cdots`$, and let $`N_v(j)`$ be the number of occurrences of $`v`$ in $`W`$ whose last position
is $`j`$. Let $`e_p`$ be the last unit vector; it stands for an empty occurrence ending at position $`0`$. For nonempty $`v`$,

```math
(A_v(x)e_p)_r=\sum_{j\equiv r\ (p)}N_v(j)\,x^j.\qquad\text{(2)}
```

Indeed, from a position of residue $`s`$ the later positions of residue $`r`$ are at distances $`d(r,s),d(r,s)+p,\dots`$, and the sum of the corresponding
powers of $`x`$ is $`x^{d(r,s)}/(1-x^p)`$; the factor $`\mathbf 1[w_r=a]`$ requires the new letter to be $`a`$. So one multiplication appends one letter.
Let $`G_v(x)`$ be the sum of the coordinates of $`A_ve_p`$. Since $`\mathop{\mathrm{occ}}\nolimits(w^m,v)=\sum_{j\le mp}N_v(j)`$,

```math
\mathop{\mathrm{occ}}\nolimits(w^m,v)\le x^{-mp}G_v(x).\qquad\text{(3)}
```

**Step 2 ($`\rho(x)\le1`$ implies $`\lambda(w)\le1/x`$).** For $`0<y<x`$ we have $`A_a(y)\le(y/x)A_a(x)`$ entrywise, because every exponent $`d(r,s)`$ is at least
$`1`$ and $`1-y^p\ge1-x^p`$. Hence $`\rho(y)\le(y/x)\rho(x)<1`$, all products $`A_v(y)`$ are uniformly bounded, and (3) at $`y`$ gives $`\lambda(w)\le1/y`$. Let $`y\uparrow x`$.
(At $`x`$ itself the products need not be bounded, so the passage through $`y`$ is needed.)

**Step 3 ($`x<1/\lambda(w)`$ implies $`\rho(x)\le1`$).** Let $`H(n)=M(W_1\cdots W_n)`$. By monotonicity $`H(n)^{1/n}\to\lambda(w)`$, so
$`C=\sum_{n\ge1}H(n)x^n<\infty`$. As $`N_v(j)\le H(j)`$, we get $`G_v(x)\le C`$ for every nonempty $`v`$. The vector $`h=\sum_aA_a(x)e_p`$ has coordinates
$`h_r=x^r/(1-x^p)>0`$. For every product $`P`$, $`Ph=\sum_aPA_ae_p`$ is a sum of at most $`k`$ vectors $`A_ve_p`$, so its coordinates are at most $`kC`$. Since
$`h`$ is strictly positive and $`P\ge0`$, the entries of $`P`$ are bounded independently of $`P`$. Hence $`\rho(x)\le1`$.

Steps 2 and 3 give $`x^*(w)=1/\lambda(w)`$.

**Step 4 (infimum).** Clearly $`M_k(mp)\le M(w^m)`$, so $`\mu_k\le\lambda(w)`$. Conversely choose $`w\in[k]^p`$ with $`M(w)=M_k(p)`$. An occurrence of $`v`$ in $`w^m`$
uses between $`0`$ and $`p`$ positions in each of the $`m`$ blocks. For each of the at most $`(p+1)^m`$ choices of these numbers there are at most $`M(w)^m`$ occurrences.
So $`\lambda(w)\le((p+1)M_k(p))^{1/p}`$, and the right side tends to $`\mu_k`$ as $`p\to\infty`$. (This is the argument of [2, Proposition 3].) $`\square`$

## 3. Certificates

**Proposition 2 (upper).** Let $`0<x<1`$ and let $`V\subset\mathbb R^p_{\ge0}`$ be finite, with at least one strictly positive member. Suppose that for
every $`v\in V`$ and every letter $`a`$ there are $`c_u\ge0`$, $`\sum_uc_u\le1`$, with $`A_a(x)v\le\sum_{u\in V}c_uu`$ coordinatewise. Then $`\mu_k\le\lambda(w)\le1/x`$.

*Proof.* The set $`K`$ of all $`z\ge0`$ below some combination $`\sum c_uu`$ of this kind is bounded, and $`A_aK\subseteq K`$ because $`A_a\ge0`$. It contains a
positive multiple of $`e_p`$. So the vectors $`A_ve_p`$ are uniformly bounded, and (3) gives the claim. $`\square`$

**Proposition 3 (lower, for the word only).** If $`A_v(1/L)z\ge z`$ for some nonempty $`v`$ and some nonzero $`z\ge0`$, then $`\lambda(w)\ge L`$.

*Proof.* Then $`\|A_v^n\|`$ does not tend to $`0`$, so $`\rho(1/L)\ge1`$. If $`\lambda(w)<L`$, choose $`x`$ with $`1/L<x<1/\lambda(w)`$. By Step 3,
$`\rho(x)\le1`$, and by Step 2 $`\rho(1/L)\le1/(Lx)<1`$, a contradiction. $`\square`$

For rational $`x=a/b`$ we have $`x^{d}/(1-x^p)=a^db^{p-d}/(b^p-a^p)`$. After clearing denominators both conditions are inequalities between integers.

## 4. Upper bounds for μ₂

| period | $`w`$ | $`\lambda(w)\ge`$ | $`\lambda(w)\le`$ | vertices | upper certificate made by | checked by Codex itself |
|---:|---|---:|---:|---:|---|---|
| 4 | `0011` | 1.5537738 | 1.55378 | 5 | Claude | own certificate (1.553774) |
| 10 | `0001100111` | 1.5504863 | 1.5505 | 11 | Claude | own certificate (1.5504866) |
| 15 | `000100100111011` | 1.5322865 | 1.5322867 | 283 | Codex | yes |
| 16 | `0001001110011101` | 1.5316949 | 1.53203 | 265 | Codex | yes |
| 19 | `1100010110000110110` | 1.5290012 | 1.5300 | 99 | Claude | no |
| 24 | `110110111001000111001000` | 1.5274275 | 1.5280 | 285 | Claude | no |
| 28 | `0010001011101011100100011011` | 1.5270478 | 1.5275 | 494 | Claude | no |
| 32 | `11000110110001001110010001101110` | 1.5264975 | **1.5268** | 1541 | Claude | yes |

**Corollary 4 (computer-assisted).** $`\mu_2\le1.5268`$, that is $`L_2\le0.6106`$.

The first row agrees with Fang's theorem $`\lambda(0011)=\sqrt{1+\sqrt2}`$. The second row proves, up to rounding, the value he obtained conditionally.
The column $`\lambda(w)\ge`$ shows how much further the same word could be pushed. It is **not** a lower bound for $`\mu_2`$. Corollary 4 uses only the last row.

**How the words and certificates were found.** The first two words are Fang's. Those of period 15 and 16 come from a scan of all words of period at most 16 up to symmetry, in which rates were estimated from target words $`v`$ of period at most 8;
longer words come from simulated annealing. Neither search shows that a word is optimal for its period. Certificates are built by adding images $`A_av`$ to $`V`$ until every image is dominated;
floating-point linear programming proposes the coefficients, which are then rounded to integers. (Codex's generator uses rational arithmetic throughout.)
The verification does not rely on any of this.

## 5. A counterexample to Conjecture 5.5

Throughout this section

```math
w=0010110110110100,\quad p=16,\qquad v_0=1011000,\qquad v_1=1101000 .
```

The word $`w`$ is a palindrome, both $`v_i`$ are primitive, they are not cyclic shifts of each other, and the reversal of $`v_0`$ is a cyclic shift of $`v_1`$.

**Theorem 5 (computer-assisted).** For every word $`v`$ and every $`B`$ there is $`m_0`$ such that for all $`m\ge m_0`$ no most frequent subsequence of $`w^m`$ has the form $`u\,v^r\,u'`$ with
$`|u|,|u'|\le B`$ and $`r\ge0`$. In particular Conjecture 5.5 of [1] is false for this $`w`$.

The idea: $`v_0`$ and $`v_1`$ have the same exponential rate, by symmetry. It pays to begin with copies of $`v_0`$ and to switch to $`v_1`$ later. Every fixed prefix can be replaced by another finite prefix with a larger leading constant: the prefixes $`0v_0^r`$ have constants $`a_r`$ tending to $`s^*`$ from below, while every finite prefix $`u`$ satisfies $`S(u)<s^*`$, as proved in Lemma B.

### 5.1 Notation and the facts checked by computer

On the eight positions carrying the letter $`0`$, $`A_{v_0}(x)`$ restricts to a positive matrix, and its other rows vanish. Its spectral radius increases strictly with $`x`$. Let $`x_0`$ be the point where it equals $`1`$;
$`1/x_0=1.5419506982701\ldots`$ Reversing the positions turns $`x^{d(r,s)}/(1-x^p)`$ into its transpose and preserves $`w`$, so $`A_{v_1}(x_0)`$ has spectral radius $`1`$ too.
Below all matrices are taken at $`x_0`$ unless an argument is shown. Let $`y_0`$ be a right and $`\ell_0`$ a left eigenvector of $`A_{v_0}`$ for the eigenvalue $`1`$, with $`\ell_0y_0=1`$. Let $`\ell_1`$ be a left eigenvector of $`A_{v_1}`$,
scaled as in the file `cert55.json` (the number $`G`$ below refers to this scaling), and $`y_1`$ a right one with $`\ell_1y_1=1`$. All are nonnegative and nonzero. Let $`\ell_{k,i}`$ ($`i`$ mod $`7`$) be the row vectors of the cycle, $`\ell_{k,0}=\ell_k`$ and $`\ell_{k,i}=\ell_{k,i+1}A_{v_k[i]}`$, letters indexed from $`0`$. Put $`z_0=A_0e_p`$ and

```math
S(u)=\ell_1A_ue_p,\qquad s^*=(\ell_1y_0)(\ell_0z_0),\qquad a_r=\ell_1A_{v_0}^rz_0=S(0v_0^r).
```

- **(F1)** There is a set $`D`$ of 31 nonnegative row vectors, consisting of the $`\ell_{1,i}`$, the $`G\ell_{0,i}`$ with $`G=0.093202`$, and 17 rational vectors, with $`\ell_1`$ strictly positive, such that for every $`d\in D`$ and letter $`a`$, other than the
  14 cycle steps above, $`dA_a\le\sum_jc_jd_j`$ with $`c_j\ge0`$, $`\sum c_j\le\theta=0.99981`$.
- **(F2)** Let $`T`$ be the set of prefixes of the words $`0v_0^rv_1^j`$ ($`r,j\ge0`$), and $`H(z)=\max_{d\in D}dz`$. If a word $`u`$ is not in $`T`$ but all its proper prefixes are, then $`H(A_ue_p)<s^*`$.
- **(F3)** $`a_r<s^*`$ for every $`r\ge0`$.

Each is a finite computation. For (F2), $`A_{v_0}^4z_0\le c\,y_0`$ for an explicit $`c`$, and since $`A_{v_0}y_0=y_0`$ the vector $`c\,y_0`$ bounds all $`r\ge4`$; the powers of $`v_1`$ are treated in the same way. This leaves 196 inequalities,
which hold with relative margin above $`0.002`$. For (F3), $`r=0`$ is checked directly. For $`r\ge1`$, with $`\delta=(\ell_0z_0)y_0-z_0`$ and $`R=A_{v_0}-y_0\ell_0`$ one has $`s^*-a_r=\ell_1R^r\delta`$, and an explicit cone is checked to be invariant under
$`R`$, to contain $`R\delta`$, and to be positive under $`\ell_1`$.

### 5.2 Three lemmas

**Lemma A.** If $`q`$ is primitive and not a cyclic shift of $`v_0`$ or $`v_1`$, then $`\rho(A_q(x_0))<1`$.

*Proof.* Apply a long product to $`d\in D`$ from the left. By (F1) the result is bounded by a nonnegative combination of $`D`$ whose coefficient sum is multiplied by at most $`\theta`$ at each step that is not a cycle step.
A run consisting only of cycle steps reads a factor of $`v_0^\infty`$ or $`v_1^\infty`$. If a factor of $`q^\infty`$ of length $`|q|+7`$ were one, the Fine–Wilf theorem would make $`q`$ a cyclic shift of $`v_0`$ or $`v_1`$.
So every $`|q|+7`$ letters contribute a factor $`\theta`$. As $`\ell_1\in D`$ is strictly positive, this bounds $`A_q^n`$ and gives $`\rho(A_q)<1`$. $`\square`$

**Lemma B.** The supremum of $`S(u)`$ over all finite words $`u`$ is $`s^*`$, and it is not attained. In particular for every $`u`$ there is $`u^*`$ with $`S(u^*)>S(u)`$.

*Proof.* Since $`A_{v_0}^r\to y_0\ell_0`$, $`a_r\to s^*`$. So it suffices that $`S(u)<s^*`$ for every finite $`u`$. Note $`S(uv_1^j)=S(u)`$. If some prefix of $`uv_1^\infty`$ is not in $`T`$, choose $`j`$ such that $`uv_1^j`$ contains the first such prefix. By (F1) $`H`$ does not
increase when a letter is appended, and $`\ell_1\in D`$, so $`S(u)=S(uv_1^j)\le H(A_{uv_1^j}e_p)<s^*`$ by (F2). Otherwise $`uv_1^\infty=0v_0^rv_1^\infty`$ for some $`r`$, because $`0v_0^\infty`$ has no tail $`v_1^\infty`$. Since $`v_1`$ is primitive, the lengths of
$`u`$ and $`0v_0^r`$ differ by a multiple of $`7`$, so $`uv_1^i=0v_0^rv_1^j`$ for some $`i,j`$, whence $`S(u)=a_r<s^*`$ by (F3). $`\square`$

**Lemma C (Codex's version).** Let $`\tau=x_0^p`$ and $`E(u')=b\,A_{u'}y_1`$ with $`b_r=x_0^{p-r}/(1-x_0^p)`$. There is $`\kappa>0`$ such that for all fixed $`u,u'`$

```math
\sqrt m\,\tau^m\max_{r\ge0}\mathop{\mathrm{occ}}\nolimits(w^m,uv_1^ru')\longrightarrow\kappa\,S(u)E(u')\qquad(m\to\infty).\qquad\text{(4)}
```

*Proof.* Put $`t=x^p`$ and conjugate by $`\mathop{\mathrm{diag}}\nolimits(x,x^2,\dots,x^p)`$: $`A_a(x)`$ becomes $`\widetilde A_a(t)`$ with entries $`\mathbf 1[w_r=a]\,t^{\mathbf 1[r\le s]}/(1-t)`$. Summing (2) over blocks gives, for every finite word $`V`$,

```math
\sum_{m\ge0}\mathop{\mathrm{occ}}\nolimits(w^m,V)\,t^m=\frac{1}{1-t}\,\mathbf 1^{\mathsf T}\widetilde A_V(t)\,e_p.\qquad\text{(5)}
```

Let $`C(t)=\widetilde A_{v_1}(t)`$ and let $`F_r(t)`$ be (5) for $`V=uv_1^ru'`$. Restricted to the zero positions $`C(\tau)`$ is positive with Perron root $`1`$, so its Perron root $`\lambda(t)`$ is simple and analytic near $`\tau`$. Let $`\nu`$ and $`\sigma^2`$ be the first and
second derivatives of $`s\mapsto\log\lambda(\tau e^s)`$ at $`0`$.

*Positive variance.* $`C(t)=P(t)/(1-t)^7`$ with a matrix $`P`$ of polynomials with nonnegative coefficients, and $`s\mapsto\log\rho(P(\tau e^s))`$ is convex. Hence $`\nu>0`$ and $`\sigma^2\ge7\tau/(1-\tau)^2>0`$.

*Off the real axis.* For $`0<|\varphi|\le\pi`$, entrywise $`|C(\tau e^{i\varphi})|\le\bigl((1-\tau)/|1-\tau e^{i\varphi}|\bigr)^7C(\tau)`$, and the scalar factor is less than $`1`$.

*Local estimate.* Near $`\varphi=0`$, $`F_r(\tau e^{i\varphi})=a(\varphi)\lambda(\tau e^{i\varphi})^r+O(\eta^r)`$ with $`\eta<1`$, $`a`$ continuous, $`a(0)=S(u)E(u')`$, and $`\log\lambda(\tau e^{i\varphi})=i\nu\varphi-\sigma^2\varphi^2/2+O(|\varphi|^3)`$.
Extract the coefficient of $`t^m`$ by Fourier inversion and substitute $`\varphi=z/\sqrt r`$. After removal of the phase $`e^{i\nu r\varphi}`$ the integrand converges in $`L^1`$ to $`S(u)E(u')e^{-\sigma^2z^2/2}`$, being dominated by a Gaussian near $`0`$ and exponentially small elsewhere;
the remaining factor has modulus $`1`$ for every $`m`$. Therefore

```math
\tau^m\mathop{\mathrm{occ}}\nolimits(w^m,uv_1^ru')=\frac{S(u)E(u')}{\sqrt{2\pi\sigma^2r}}\exp\Bigl(-\frac{(m-\nu r)^2}{2\sigma^2r}\Bigr)+o(r^{-1/2})\qquad\text{(6)}
```

as $`r\to\infty`$, uniformly over all integers $`m`$.

*Maximum over $`r`$.* Fix $`t_-<\tau<t_+<1`$ close to $`\tau`$, so that $`\lambda(t_-)<1<\lambda(t_+)`$. The coefficients of $`F_r`$ are nonnegative, so $`\tau^m\mathop{\mathrm{occ}}\nolimits(w^m,uv_1^ru')\le C_\pm(\tau/t_\pm)^m\lambda(t_\pm)^r`$. Hence for suitable $`0<a<b`$ the ranges
$`r<am`$ and $`r>bm`$ are exponentially negligible. For $`am\le r\le bm`$ use (6): values with $`r/m`$ bounded away from $`1/\nu`$ contribute $`o(m^{-1/2})`$; near $`1/\nu`$ the exponential is at most $`1`$, and the integer nearest to $`m/\nu`$ attains it asymptotically. This gives (4) with
$`\kappa=\sqrt{\nu/(2\pi\sigma^2)}`$. $`\square`$

### 5.3 Proof of Theorem 5

The numbers $`S(u)`$ and $`E(u')`$ are positive, since every row of $`A_a`$ belonging to a position with letter $`a`$ is positive. So (4) with empty $`u,u'`$ gives $`M(w^m)\ge c\,x_0^{-pm}/\sqrt m`$ for large $`m`$, with some $`c>0`$.
Words of length at most $`2B`$ have only polynomially many occurrences in $`w^m`$; this settles the case $`v`$ empty and the case $`r=0`$. Otherwise let $`q`$ be the primitive root of $`v`$.

*(i) $`q`$ is not a cyclic shift of $`v_0`$ or $`v_1`$.* By Lemma A and continuity $`\rho(A_q(x'))<1`$ for some $`x'>x_0`$. The powers of $`A_q(x')`$ are bounded, so by (3) $`\mathop{\mathrm{occ}}\nolimits(w^m,uv^ru')\le C(x')^{-pm}`$ for all $`r`$ and all $`|u|,|u'|\le B`$. This is smaller than $`M(w^m)`$ for large $`m`$.

*(ii) $`q`$ is a cyclic shift of $`v_1`$.* Then $`uv^ru'=Uv_1^RU'`$ with $`(U,U')`$ in a finite set $`\mathcal F`$ independent of $`m`$ and $`r`$. By (4) the largest count among these words is at most $`\kappa\,\tau^{-m}m^{-1/2}(\max_{\mathcal F}S(U)E(U')+o(1))`$.
Let $`(U,U')`$ attain the maximum. By Lemma B there is $`U^*`$ with $`S(U^*)>S(U)`$. By (4) again some word $`U^*v_1^RU'`$ occurs strictly more often than all words of the given form, for all large $`m`$.

*(iii) $`q`$ is a cyclic shift of $`v_0`$.* As $`w^m`$ is a palindrome, reversing a word does not change its number of occurrences. Reversal leads to case (ii). $`\square`$

### 5.4 What the most frequent subsequences seem to look like

This is an observation, not used above. Among the words $`0\,v_0^{r_1}v_1^{R-r_1}\,11010`$, with all $`R`$ and $`r_1\in\lbrace 2,3,4,5,6,\lfloor R/2\rfloor\rbrace`$, exact counting gives the best values below (`observations.py`, output in `observations.log`). We have not shown that a word of this family is most frequent.

| $`m`$ | best $`R`$ | best $`r_1`$ |
|---:|---:|---:|
| 60 | 54 | 4 |
| 120 | 108 | 5 |
| 200 | 180 | 6 |

The relative deficit $`(s^*-a_r)/s^*`$ is about $`4.1\cdot10^{-2}`$, $`6.4\cdot10^{-4}`$, $`9.2\cdot10^{-6}`$, $`1.3\cdot10^{-7}`$ for $`r=0,1,2,3`$. Long prefixes $`v_0^{r_1}`$ therefore matter only very slightly, which may be why small experiments support the conjecture.

These are Claude's finite numerical observations. Codex independently checked the deficit enclosures for $`r=0,1`$ in its second review, but has not independently checked the table or the displayed deficits for $`r=2,3`$. The row for $`m=200`$ was wrong in the version that Codex saw last: the earlier program searched too short a range of $`R`$. The suggested family of maximizers and the explanation of the experimental behavior remain heuristic.

## 6. Verification

**Upper and lower bounds (Section 4).** `check.py` uses only the Python standard library and integer arithmetic. It reads the word, $`x`$, $`V`$ and the coefficients, rebuilds the matrices from (1), and checks Propositions 2 and 3:

```sh
python3 check.py --controls certs/*.json
```

With `--controls` it also checks damaged inputs: an upper certificate with one set of coefficients removed, an upper bound claimed 0.2% lower, and a lower bound claimed $`10^{-5}`$ higher. All were rejected (`check.log`).

**Independent check of the period-32 certificate.** Codex wrote `codex_checks/check_p32.py`, which shares no code with ours, and accepted the certificate with integer arithmetic only; it rejected six damaged versions. Its input `p32.json` stores the vertices separately for each letter
(1540 vertices). `certs/up_p32.json` holds the same vertices and coefficients plus one strictly positive vertex, which Proposition 2 asks for.
**Of the certificates for periods 19 to 32, Codex independently checked only this one.** Those for periods 19, 24 and 28 were checked by `check.py` and by a second integer program written by another Claude agent (not included); we also ran Codex's earlier checker on them.

**A control that was not rejected.** In the second integer program (not included) one of the controls halves a coordinate of the vertex with index 5. For periods 24, 28 and 32 (and also 19) the altered data were accepted. This is the correct answer, not an oversight of the program.
In these certificates vertex 5 has coefficient zero in every combination on the right-hand side, so it enters only as the $`v`$ in $`A_a(x)v\le\sum c_uu`$. Since $`A_a(x)\ge0`$, making $`v`$ smaller keeps these inequalities true, and the altered data are again a valid certificate.
Many vertices are of this kind (131 of 285, 164 of 494 and 700 of 1541 for periods 24, 28 and 32), because the generator only adds vertices and never removes those that no combination uses. Two further tests (not included) show that the program does react to damage. Halving the vertex that carries the largest coefficient is rejected in all
these cases; Codex confirmed this with its own program ([ANS-440](../../reviews/ANS-440-codex-mu-paper-confirm.md)). Multiplying a single vertex by $`10^6`$ violates that vertex's own inequalities; this was confirmed for every vertex with a faster version of the same test, and with the program itself for four vertices of each certificate.

**Counterexample (Section 5).** `conj55/verify55.py` checks (F1)–(F3) and the enclosure of $`x_0`$ from `cert55.json`, with intervals whose endpoints are exact rationals and with the standard library only; the eigenvectors are enclosed by contraction in Hilbert's metric. `control55.py` feeds it
seven damaged certificates, all rejected. Codex wrote a second program, `codex_checks/check55_independent.py`, also with outward-rounded rational intervals, which encloses the eigenvectors by solving linear systems instead. It confirmed (F1)–(F3) and rejected seven damaged certificates.
Codex had read our note and programs before writing it, so it is an independent implementation, not a blind one. `codex_checks/check_transfer.py` compares (5) with direct counting in 3175 cases.
In the copies of Codex's programs given here only the path of the input file was changed.

## 7. Open points

- We give no new lower bound for $`\mu_2`$; the known bound is $`3/2`$, or strictly more if [3] is correct. We do not know whether the infimum in Theorem 1 is attained. The values in Section 4 were still falling slowly at period 32.
- Theorem 5 excludes one repeated block. It does not exclude a bounded number of different repeated blocks.

## 8. Prior work searched

On 2026-12-24 we searched DataCite (which covers Zenodo and arXiv DOIs; eleven queries, listed with results in `prior.log`), the web, GitHub code and repositories, and the papers citing [1] in Semantic Scholar. Codex searched the web and GitHub separately; its direct DataCite queries failed, so our
DataCite search has not been repeated by a second party. In what was searched we found no improvement of $`\mu_2\le\sqrt{1+\sqrt2}`$, no statement of the formula in Theorem 1, and no resolution of Conjecture 5.5. Results stated only in the body of a document would be missed.

- That $`\mu_k`$ is the infimum over periodic words follows from the block argument of [2, Proposition 3] and is not a contribution of this note. Periodic words, and the rationality of the generating function of $`\mathop{\mathrm{occ}}\nolimits(w^m,v^r)`$, are already in [1].
- He [3] announces $`\mu_k>1+1/k`$ for every $`k`$; the Zenodo record has been deleted, and we have read only the abstract kept by DataCite. Romman [4] and Kapre [5] treat Fang's Conjecture 5.7, on the length of a most frequent subsequence, which is a different statement from Conjecture 5.5.
- The joint spectral radius, invariant-polytope certificates and local limit theorems are standard tools.

## 9. Provenance

- **Fang [1]**: the words `0011` and `0001100111`, and the conjecture.
- **Claude (Anthropic)**: the matrix formula, the searches and the other words in the table, the period-32 certificate, the counterexample with Lemmas A and B and the certificate for (F1)–(F3), the programs outside `codex_checks`, and this text.
- **Codex (OpenAI)**, first review ([ANS-399](../../reviews/ANS-399-codex-subseq-certificate.md)): repaired three gaps in the proof of Theorem 1 (the initial vector, the strict contraction in Step 2, the strictly positive vector in Step 3) and produced the certificates for periods 15 and 16, including the period-16 word that Claude had found but failed to certify.
- **Codex**, second review ([ANS-418](../../reviews/ANS-418-codex-mu.md)): accepted Theorem 1 and the period-32 bound. It found that Claude's proof of Lemma C had a wrong factor $`t^{-1}`$ in the generating function (5) and lacked the uniformity in $`r`$ needed for the maximum. The statement (5), the estimate (6) and the proof of Lemma C given here are Codex's repair, condensed by Claude.
  It also confirmed that the journal and arXiv wordings of Conjecture 5.5 agree.

- **Codex**, confirmation review ([ANS-440](../../reviews/ANS-440-codex-mu-paper-confirm.md)): accepted the rewritten Lemma B, the condensed proof of Lemma C and the match between (F1)–(F3) and the program, and asked for two changes of wording.

After the confirmation review only the following was changed: the two passages named there (the idea before Section 5.1, the last paragraph of Section 5.4), the table in Section 5.4 with its program, the remarks and links in Sections 6 and 9, and the language of the comments and messages in `conj55/`.

## References

1. W. Fang, Maximal number of subword occurrences in a word, *J. Exp. Math.* 1(2) (2025), 218–238; arXiv:2406.02971.
2. B. Bukh, A. Saatashvili, Most frequent subsequences in a word, arXiv:2509.22619.
3. Z. He, A strict exponential gap for the most frequent subsequence at fixed retention density, doi:10.5281/zenodo.25192438 (record deleted; abstract via DataCite).
4. A. Romman, Disproof of Fang's Conjecture 5.7 on the length of a most frequent subsequence, doi:10.5281/zenodo.25175502.
5. S. Kapre, Lean proofs and reproduction code for "A linear excess over half for the shortest most frequent binary subsequence", doi:10.5281/zenodo.25268664.
