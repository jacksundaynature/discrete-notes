# Colonization times: a product bound for complete graphs with pendant leaves

2026-12-24 (version 1)
Rendering note: all formulas are displayed correctly only in the [version on the site](https://jacksundaynature.github.io/discrete/papers/colonization-complete-graphs-leaves/).
> **Status.** AMR-2026-038. Written by an AI system (Anthropic Claude); a second AI system (OpenAI Codex) reviewed the proof and contributed to it. **Not peer reviewed. No human has checked any proof, computation or citation.**
>
> - *Reviewed:* the proof was reviewed in parts, in notes written in Japanese: Sections 2 to 5 ([ANS-493](../../reviews/ANS-493-codex-colon-15-16.md)), Section 6 ([ANS-505](../../reviews/ANS-505-codex-colon-17.md)), Sections 7 to 10 ([ANS-509](../../reviews/ANS-509-codex-colon-K.md)). A fourth report ([ANS-511](../../reviews/ANS-511-codex-colon-proof.md)) reviewed the merged proof, Corollary 1.2, and the programs of Section 11.2. All were found proved, after the corrections listed in Section 13.
> - *Contribution of Codex to the proof:* the proof uses finite computations. The rounding argument that the author had first submitted for them was not a proof (ANS-509 calls it a gap). Codex closed the gap with its own programs in outward-rounded interval arithmetic. These certificates are the basis of the computed part (Section 11.1); the author's later programs are a second computation (Section 11.2).
> - *This English text* was written from the merged proof and compared with it in a fifth report ([ANS-515](../../reviews/ANS-515-codex-colon-038.md)), which found it correct and ran all programs again. After that report only this status note, the version line above it, the last entry of Section 13, the version number in [C] and the corresponding lines of the README were changed.

## Abstract

One vertex of a connected graph with $`n`$ vertices is occupied. In each step a uniformly random vertex is chosen, and if it is occupied, it occupies a uniformly random neighbour. Kopfová and Tkadlec asked which undirected graph takes the longest time to be filled. In an earlier report we stated a product inequality (II) for the growth rates along every occupation order, which implies that the star is the slowest graph. Here we prove (II) for every complete graph $`K_m`$, $`m\ge3`$, with any numbers of pendant leaves at its vertices. The earlier report had this only when at most one vertex of $`K_m`$ has more than $`m-1`$ leaves. The proof reduces the inequality for all orders to an inequality for a single vertex of $`K_m`$, which is proved by hand up to a finite computation in interval arithmetic.

## 1. Results

Let $`G`$ be a connected graph with $`n\ge2`$ vertices and $`N=n-1`$. For a set $`S`$ of occupied vertices let

```math
A(S)=\sum_{v\in S}\frac{o_S(v)}{d(v)},
```

where $`o_S(v)`$ is the number of neighbours of $`v`$ outside $`S`$. An *admissible order* is an order $`v_1,\dots,v_n`$ of the vertices in which each $`v_k`$ with $`k\ge2`$ has an earlier neighbour. Put $`A_k=A(\lbrace v_1,\dots,v_k\rbrace)`$ for $`1\le k\le N`$; the vertex $`v_{k+1}`$ is *born at stage* $`k`$. Let $`T(G,v)`$ be the mean number of steps until all vertices are occupied, starting from $`v`$, and let $`\tau(G,v)`$ be the completion time of the continuous-time process in which every vertex acts at rate one. As in [C, Section 2], consider the statements

- **(I)** for every admissible order, $`\displaystyle\sum_{k=1}^N\frac1{A_k}\le NH_N`$;
- **(II)** for every admissible order and every set $`\mathcal J`$ of $`j`$ stages, $`\displaystyle\prod_{k\in\mathcal J}A_k\ge\frac{j!}{N^j}`$.

It is conjectured in [C] that they hold for every connected graph. By [C, Lemma 2.2], (II) implies (I) and the stochastic bound in Corollary 1.2 below.

**Theorem 1.1.** *Let $`m\ge3`$, and let $`G`$ be the complete graph $`K_m`$ with $`c_i\ge0`$ pendant leaves at its $`i`$-th vertex, $`1\le i\le m`$. Then (II) holds for $`G`$.*

There is no condition on the numbers $`c_i`$. In [C, Corollary 8.3] this was proved when at most one $`c_i`$ is larger than $`m-1`$.

As in [C], cut $`G`$ at its bridges. For every component $`B`$ of what remains, the *piece* of $`B`$ is $`B`$ together with one pendant leaf for every bridge at a vertex of $`B`$.

**Corollary 1.2.** *Let $`G`$ be a connected graph with $`n\ge2`$ vertices in which every piece has diameter at most two or is a complete graph $`K_m`$, $`m\ge3`$, with pendant leaves. Then (II) and (I) hold for $`G`$. For every vertex $`v`$, $`\tau(G,v)\le_{\rm st}\max(E_1,\dots,E_N)`$ with independent exponential variables $`E_i`$ of mean $`N`$, and $`T(G,v)\le n(n-1)H_{n-1}`$.*

The right sides are the values for the star $`K_{1,N}`$. The stochastic order is a statement about the continuous-time process; for the number of discrete steps we get only the bound for the mean. We do not discuss equality.

*Proof of Corollary 1.2 from Theorem 1.1.* This is the proof of [C, Corollary 8.4]. We show (II) by induction on $`n`$. If every bridge of $`G`$ has a leaf as an endpoint, then $`G`$ is one of its pieces by [C, Lemma 3.3(a)], and (II) holds by [C, Corollary 4.2] or by Theorem 1.1. Otherwise take a bridge without a leaf. The two graphs $`G_1^+`$, $`G_2^+`$ of [C, Section 3] have fewer vertices, and their pieces are pieces of $`G`$ or single edges, by [C, Lemma 3.3(b)]. So (II) holds for both, and [C, Proposition 3.2] gives (II) for $`G`$. The other claims follow from [C, Lemma 2.2], by averaging over the orders. $`\square`$

**What is used from [C].** Besides the lemmas quoted in this proof, Theorem 1.1 uses two results for the graphs in question:

- [C, Proposition 8.1]: the inequality in (II) holds for $`j\le m-1`$.
- [C, Corollary 8.3]: (II) holds if at most one $`c_i`$ is larger than $`m-1`$. For $`m\le10`$ this includes a finite computation with rigorous rounding.

**Notation and conventions.** The vertices of $`K_m`$ are called *cores*. Put $`M=m-1\ge2`$. For a given order we number the cores $`1,\dots,m`$ in the order in which they are occupied. So $`c_1,\dots,c_m`$ need not be monotone. Put $`d_i=M+c_i`$ and $`N=M+\sum c_i`$. If the order starts with a leaf, its second vertex is the neighbour of this leaf; exchanging the two changes no rate, because the first rate is $`1`$ in both orders and all later occupied sets agree. So we assume that the order starts with a core. A core is *heavy* if $`c_i\ge M+1`$. By the two quoted results we may assume

```math
j\ge M+1,\qquad\text{and at least two cores are heavy.} \tag{1.1}
```

Put $`x=j/N\in(0,1]`$, $`\ln^+t=\max(\ln t,0)`$ (with value $`0`$ at $`t=0`$), and $`\varphi(v)=\ln^+(x/v)`$ for $`v>0`$. The function $`\varphi`$ is nonincreasing and convex. Put $`S_e=\sum_{q\le e}1/d_q`$ and $`u_e=(m-e)S_e`$. The *cost* of a stage with rate $`A`$ is $`\varphi(A)`$.

**Plan.** Section 2 replaces (II) by an upper bound for the total cost, uniformly over the orders. Sections 3 and 4 have two tools: an estimate for a remainder integral, and a way to move costs between cores ("claims"). Section 5 treats the orders whose last core has the largest degree. Section 6 reduces the other orders to an inequality for one core, which is proved in Sections 7 to 10. Section 11 describes the computations.

## 2. A bound that covers all orders

**Lemma 2.1.** *If $`\sum_{k=1}^N\varphi(A_k)\le j\ln j-\ln j!`$, then $`\prod_{k\in\mathcal J}A_k\ge j!/N^j`$ for every set $`\mathcal J`$ of $`j`$ stages.*

*Proof.* $`j\ln j-j\ln N-\ln\prod_{\mathcal J}A_k=\sum_{\mathcal J}\ln(x/A_k)\le\sum_k\varphi(A_k)`$. $`\square`$

Let $`n_i`$ be the number of leaves at core $`i`$ that are not yet occupied at the moment when the last core becomes occupied. So $`0\le n_i\le c_i`$ and $`n_m=c_m`$. Put $`X_e=\sum_{q\le e}n_q/d_q`$.

**Proposition 2.2.** *$`\sum_k\varphi(A_k)\le B`$, where*

```math
B=\sum_{e<{}m}\varphi(u_e+X_e)+\sum_{i<{}m}\ \sum_{r=n_i+1}^{c_i}\varphi\Bigl(\frac r{d_i}+U_i\Bigr)+B_{\rm fin},\qquad B_{\rm fin}=\sum_{i\le m}\ \sum_{r=1}^{n_i}\varphi\Bigl(\frac r{d_i}+Z_i\Bigr),
```

```math
U_i=\min_{i\le e<{}m}\Bigl(u_e+\sum_{q\le e,\,q\ne i}\frac{n_q}{d_q}\Bigr),
```

*and $`Z_i`$ is the sum of $`n_q/d_q`$ over the cores $`q`$ that come after $`i`$ when the cores are arranged by increasing degree. The arrangement of cores of equal degree is free.*

*Proof.* When $`e<m`$ cores are occupied and $`r_q\ge n_q`$ leaves at core $`q`$ are not, the rate is $`u_e+\sum_{q\le e}r_q/d_q`$. The stages at which a core is born give the first sum. When a leaf at core $`i`$ is born and $`r>n_i`$ leaves at $`i`$ are unoccupied, then $`e\ge i`$, and the rate is at least $`r/d_i+U_i`$. When all cores are occupied, the rate is $`\sum r_q/d_q`$. In this final phase exchange two leaves that are born one after the other, the first at $`i`$ and the second at $`q`$. Only the rate between them changes, from $`A-1/d_i`$ to $`A-1/d_q`$, and it decreases if $`d_i>d_q`$. So the cost of the final phase is largest when the leaves are taken in the order of increasing degree of their cores. Then the rates are $`r/d_i+Z_i`$. $`\square`$

Put

```math
g(t)=\lfloor t\rfloor\ln t-\ln\lfloor t\rfloor!=\sum_{r\ge1}\ln^+(t/r).
```

This function is continuous and nondecreasing, and $`g'(t)=\lfloor t\rfloor/t`$ if $`t>0`$ is not an integer. By Lemma 2.1 and Proposition 2.2 it is enough to prove

```math
B\le g(j). \tag{2.1}
```

## 3. The remainder integral

For $`0<y\le j`$ let

```math
R(y,j)=(j-y)-(g(j)-g(y))=\int_y^j\frac{\lbrace t\rbrace}t\,dt,
```

where $`\lbrace t\rbrace`$ is the fractional part. Since $`\lbrace t\rbrace/t\le1`$,

```math
R(y,j)\le Z+R(y+Z,j)\qquad(0\le Z\le j-y). \tag{3.1}
```

**Lemma 3.1.** *Let $`j\ge1`$ be an integer. If $`1\le y\le j`$, then $`R(y,j)\le\frac12\ln\frac jy+\frac{0.0481}{\lfloor y\rfloor}+\frac1{12j}`$. If $`0<y<1`$, then $`R(y,j)\le\frac12\ln(2\pi j)-y+\frac1{12j}\le\frac12\ln\frac jy+0.0724+\frac1{12j}`$.*

*Proof.* By Stirling's formula $`g(j)\ge j-\frac12\ln(2\pi j)-\frac1{12j}`$. For $`k=\lfloor y\rfloor\ge1`$ it gives $`g(y)\le k\ln y-k\ln k+k-\frac12\ln(2\pi k)-\frac1{12k+1}`$. The function $`(y-k)-(k+\frac12)\ln(y/k)`$ is smallest at $`y=k+\frac12`$. Its value there is at least $`-\frac1{8k}`$, by $`\ln(1+z)\le\frac{z(2+z)}{2(1+z)}`$. Hence

```math
g(y)\le y-\tfrac12\ln(2\pi y)+\frac1{8k}-\frac1{12k+1},\qquad\frac1{8k}-\frac1{12k+1}=\frac{4k+1}{8k(12k+1)}\le\frac5{104k}<\frac{0.0481}k .
```

For $`y<1`$ we have $`g(y)=0`$ and $`\frac12\ln(2\pi y)-y\le\frac12\ln\pi-\frac12<0.0724`$. $`\square`$

## 4. Claims

For $`q<m`$ let $`V_q=\min_{q\le e<m}(u_e+X_e)=U_q+n_q/d_q`$. Let $`e_q`$ be the largest $`e`$ at which the minimum is attained, $`b_q=m-e_q\ge1`$, and

```math
a_q=d_qV_q-n_q=b_q+\sum_{s\le e_q,\ s\ne q}(b_q+n_s)\frac{d_q}{d_s}\ \ge1. \tag{4.1}
```

Put $`\mu_q=xd_q/M`$, $`\kappa(a)=\frac12\ln\bigl(1+\frac1{4a}\bigr)`$ and $`\kappa_1=\kappa(M)`$. The leaves at $`q`$ that are born before the final phase cost at most $`\sum_{r>n_q}\varphi((r+a_q)/d_q)`$. The core stage with $`e=q`$ costs $`\varphi(u_q+X_q)\le\varphi(V_q)`$; we call $`\varphi(V_q)`$ the *core cost* of $`q`$.

A core $`i<m`$ *claims* the amount

```math
\Bigl(x-(b_i+n_s)\frac{d_i}{d_s}\Bigr)^+\quad\text{from every core } s\le e_i,\ s\ne i.
```

The amount is added to the account of $`i`$ and subtracted from the account of $`s`$. In Section 6 one core $`f`$ will make no claims.

**Lemma 4.1.** *Each amount claimed from $`q`$ is at most $`x\bigl(1-(1+n_q)/\mu_q\bigr)^+`$. At most $`M-1`$ cores claim a positive amount from $`q`$, and at most $`a_q-1`$.*

*Proof.* The first statement follows from $`b_i\ge1`$ and $`d_i\ge M`$. The claimants are among the cores $`1,\dots,m-1`$ other than $`q`$. If the amount claimed by $`i`$ is positive, then $`d_i<xd_q\le d_q`$. If there are $`F`$ such cores $`i\le e_q`$, then (4.1) gives $`a_q\ge b_q+F`$. There are at most $`b_q-1`$ cores $`i`$ with $`e_q<i<m`$. $`\square`$

**Lemma 4.2.** *If $`q`$ makes claims, then $`a_q-xM`$ plus the sum of the claims of $`q`$ is at least $`\max(1-x,\ a_q-xM)`$.*

*Proof.* Since $`M=b_q+(e_q-1)`$,

```math
a_q-xM=b_q(1-x)+\sum_{s\le e_q,\ s\ne q}\Bigl((b_q+n_s)\frac{d_q}{d_s}-x\Bigr),
```

and the claims cancel the negative terms of the sum. $`\square`$

For a core $`q<m`$ with $`n_q=0`$ that makes claims, let $`\mathrm{net}_q`$ be $`xc_q`$, minus the cost of the leaves at $`q`$, minus the core cost of $`q`$, plus the claims of $`q`$, minus the claims from $`q`$. Call $`q`$ *free* if $`a_q\ge xd_q`$ and $`\mu_q\le1`$.

**Lemma 4.3.** *Let $`q<m`$ with $`n_q=0`$ make claims.*

1. *If $`q`$ is free, then $`\mathrm{net}_q\ge xc_q`$.*
2. *If $`q`$ is not free, then $`\mathrm{net}_q\ge1-x+\frac12\ln^+\mu_q-\kappa_1[\mu_q>1]`$. If moreover $`a_q\ge M`$, then $`\mu_q>1`$ and $`\mathrm{net}_q\ge M(1-x)+\frac12\ln\mu_q-\kappa_1`$.*

*Proof.* If $`q`$ is free, its costs are zero and nothing is claimed from it. Let $`q`$ not be free, and write $`a,d,\mu`$ for $`a_q,d_q,\mu_q`$. For $`s>0`$ put $`\Phi_0(s)=\int_0^s\ln^+(xd/t)\,dt`$. So $`\Phi_0(s)=s(1+\ln(xd/s))`$ for $`s\le xd`$, and $`\Phi_0(s)=xd`$ for $`s\ge xd`$. Since $`\varphi`$ is convex, the leaves cost at most $`xd-\Phi_0(a+\frac12)`$. If $`a<xd`$ and $`\ell=\ln(xd/a)`$, then $`\Phi_0(a+\frac12)-\Phi_0(a)\ge\max(0,\frac12\ell-\kappa(a))`$, because $`\ln`$ is concave. So

```math
xc_q-(\text{cost of the leaves})\ge a+a\ell+\max\bigl(0,\tfrac12\ell-\kappa(a)\bigr)-xM\qquad(a<{}xd).
```

The core cost is at most $`\ell`$. Each amount claimed from $`q`$ is at most $`x(1-1/\mu)^+\le\ln^+\mu`$. If $`\mu\le1`$, nothing is claimed from $`q`$.

*Case $`a<M`$, $`a<xd`$, $`\mu>1`$.* Here $`\ell=\ln\mu+\ln(M/a)`$, and the claims from $`q`$ are at most $`(a-1)\ln\mu`$. With Lemma 4.2,

```math
\mathrm{net}_q\ge(1-x)+\tfrac12\ln\mu+(a-\tfrac12)\ln\tfrac Ma-\kappa(a).
```

The sum of the last two terms is a concave function of $`a\in[1,M]`$. It is $`\frac12\ln\frac{4M}5>0`$ at $`a=1`$ and $`-\kappa_1`$ at $`a=M`$.

*Case $`a<M`$, $`a<xd`$, $`\mu\le1`$.* Then $`\mathrm{net}_q\ge(1-x)+(a-1)\ell\ge1-x`$.

*Case $`M\le a<xd`$.* Then $`\mu>1`$. The claims from $`q`$ are at most $`(M-1)\ln\mu`$, and $`\ln\mu=\ell+\ln(a/M)`$. With $`a-M\ge M\ln(a/M)`$ we get $`\mathrm{net}_q\ge M(1-x)+\frac12\ell+\ln\frac aM-\kappa_1\ge M(1-x)+\frac12\ln\mu-\kappa_1`$.

*Case $`a\ge xd`$.* Since $`q`$ is not free, $`\mu>1`$, so $`a>M`$. The costs are zero, $`xc_q=M(1-x)+M(\mu-1)`$, and the claims from $`q`$ are at most $`(M-1)(1-1/\mu)`$. Hence $`\mathrm{net}_q\ge M(1-x)+\ln\mu`$. $`\square`$

**Lemma 4.4.** *Let $`x\le0.21`$, and let $`q`$ be as in Lemma 4.3 and not free. Then $`\mathrm{net}_q\ge\frac12\ln(1+xc_q)+0.4735-x`$.*

*Proof.* *Case $`a<M`$.* Then $`a<xd`$, since otherwise $`\mu<1`$ and $`q`$ is free. Put $`v=xd/a>1`$. As $`\mu\le v`$, the claims from $`q`$ are at most $`0.21(a-1)\ln v`$. Moreover $`\kappa(a)\le\frac12\ln\frac54<0.1116`$ and $`0.79a-0.29\ge\frac a2`$. So

```math
\mathrm{net}_q\ge\max(1-x,\,a-xM)+\tfrac a2\ln v-0.1116 .
```

Put $`t=(a-xM-(1-x))^+`$. Then $`1+xc_q=1+(v-1)a+a-xM\le2+t+(v-1)a`$, and with Bernoulli's inequality

```math
\tfrac12\ln(1+xc_q)\le\tfrac12\ln2+\tfrac12\ln\bigl(1+\tfrac t2\bigr)+\tfrac12\ln\bigl(1+\tfrac{a(v-1)}2\bigr)\le\tfrac12\ln2+t+\tfrac a2\ln v .
```

The difference is at least $`(1-x)-\frac12\ln2-0.1116\ge0.4735-x`$.

*Case $`a\ge M`$.* Then $`\mu>1`$ and $`1+xc_q\le(1+M)\mu`$. By Lemma 4.3 the difference is at least $`M(1-x)-\frac12\ln(1+M)-\kappa_1`$. This minus $`(0.4735-x)`$ decreases with $`x`$; at $`x=0.21`$ it increases with $`M`$, and it is positive for $`M=2`$. $`\square`$

## 5. The last core has the largest degree

**Proposition 5.1.** *Assume (1.1). If $`d_m\ge d_i`$ for all $`i`$, or if $`n_i=0`$ for all $`i<m`$, then $`B\le g(j)`$.*

*Proof.* Put $`y=xd_m`$. First, $`B_{\rm fin}\le g(y)`$. This is clear if $`n_i=0`$ for all $`i<m`$. If $`d_m`$ is the largest degree, then the rate changes by at least $`1/d_m`$ at each stage of the final phase, so the $`r`$-th smallest of these rates is at least $`r/d_m`$.

If we replace $`n_i`$ by $`0`$ for all $`i<m`$ in the other two sums of $`B`$, their terms do not decrease, and there are more of them. So we may bound these sums with $`n_i=0`$ for $`i<m`$. Since $`j-y=x\sum_{q<m}c_q`$ and the claims cancel, it is enough to show, with all cores $`q<m`$ making claims,

```math
\sum_{q<{}m}\mathrm{net}_q\ge R(y,j).
```

Let $`Z`$ be the sum of $`xc_q`$ over the free cores $`q<m`$, and $`y'=y+Z`$. Let $`\mathcal K`$ be the set of the cores $`q<m`$ that are not free, and $`k=|\mathcal K|`$. By Lemma 4.3(1) and (3.1) it is enough to show

```math
\sum_{q\in\mathcal K}\mathrm{net}_q\ge R(y',j). \tag{5.1}
```

If $`k=0`$, then $`y'=j`$. Let $`k\ge1`$. Let $`d'`$ be $`d_m`$ plus the sum of $`c_q`$ over the free cores $`q<m`$. Then $`y'=xd'\ge xM`$ and $`j/y'=1+\sum_{\mathcal K}c_q/d'`$.

Put $`h(x)=(1-x)-\frac12\ln\frac1x`$. This function is concave, $`h(1)=0`$, $`h(0.21)>0.0096`$ and $`h(\frac12)>h(0.21)`$. So $`h\ge0`$ on $`[0.21,1]`$ and $`h\ge0.0096`$ on $`[0.21,\frac12]`$. If $`x\ge0.21`$ and $`q\in\mathcal K`$, then

```math
\mathrm{net}_q\ge\tfrac12\ln\frac{d_q}M+h(x)-\kappa_1[\mu_q>1]. \tag{5.2}
```

For $`\mu_q>1`$ this is Lemma 4.3(2) with $`\ln\mu_q=\ln\frac{d_q}M-\ln\frac1x`$. For $`\mu_q\le1`$ use $`\frac{d_q}M\le\frac1x`$.

*A product.* If $`\mathcal K`$ contains a heavy core, then

```math
\Pi:=\frac{\prod_{\mathcal K}(1+c_q/M)}{1+\sum_{\mathcal K}c_q/d'}\ \ge\ \frac{(2M+1)^2}{M(3M+2)}. \tag{5.3}
```

Indeed $`\Pi`$ is nondecreasing in each $`c_q`$, $`q\in\mathcal K`$, and in $`d'`$, since $`M+c_q\le d'+\sum_{\mathcal K}c_s`$. There is a second heavy core. If it is in $`\mathcal K`$, we decrease two of the $`c_q`$ to $`M+1`$, the others to $`0`$, and $`d'`$ to $`M`$. If it is not, then $`d'\ge2M+1`$, and we decrease one $`c_q`$ to $`M+1`$, the others to $`0`$, and $`d'`$ to $`2M+1`$. Both give the right side of (5.3).

Put $`s(M)=\frac12\ln\frac{(2M+1)^2}{M(3M+2)}-M\kappa_1`$. Here $`M\kappa_1\le\frac18`$ and $`\frac{(2M+1)^2}{M(3M+2)}=\frac43(1+w)`$ with $`w=\frac{M+3/4}{M(3M+2)}\ge\frac1{3M+2}`$. With $`\ln(1+w)\ge\frac w{1+w}`$ this gives $`s(M)\ge0.0188+\frac1{6(M+1)}`$.

*Case I: $`x\ge\frac12`$.* Every heavy core $`q<m`$ has $`\mu_q>1`$ and lies in $`\mathcal K`$, and there is one. By (5.2) and (5.3) the left side of (5.1) is at least $`\frac12\ln\frac j{y'}+s(M)`$. Since $`N\ge3M+2`$, we have $`j\ge\frac{3M+2}2`$, and $`\lfloor y'\rfloor\ge\lfloor\frac M2\rfloor\ge1`$. By Lemma 3.1 it is enough that $`s(M)\ge\frac{0.0481}{\lfloor M/2\rfloor}+\frac1{6(3M+2)}`$. For $`M=2,3`$ this is checked directly. For $`M\ge4`$ we have $`\lfloor\frac M2\rfloor\ge\frac M3`$. The function $`\frac{0.1443}M+\frac1{18M}-\frac1{6(M+1)}`$ decreases with $`M`$, and it is less than $`0.0188`$ for $`M=4`$.

*Case II: $`0.21\le x<\frac12`$, and $`\mathcal K`$ contains a heavy core.* The left side of (5.1) is at least $`\frac12\ln\frac j{y'}+\frac12\ln\Pi-k\kappa_1+0.0096k`$. We use (5.3) and note that the bound is linear in $`k\in[0,M]`$. For $`k=0`$ use $`\frac12\ln\frac43>0.0724+\frac1{36}`$. For $`k=M`$ we get $`s(M)+0.0096M`$. If $`y'<1`$, then $`0.21M<1`$, so $`M\le4`$, and for $`M=2,3,4`$ this is larger than $`0.0724+\frac1{12(M+1)}`$. If $`y'\ge1`$, it has to be compared with $`0.0481+\frac1{12(M+1)}`$. For $`M\le4`$ this follows from the previous comparison. For $`M\ge5`$ the difference of $`0.0188+\frac1{6(M+1)}+0.0096M`$ and this number increases with $`M`$, and it is positive for $`M=5`$.

*Case III: $`0.21\le x<\frac12`$, and $`\mathcal K`$ contains no heavy core.* A heavy core $`q<m`$ is free, so $`d'\ge2M+1`$ and $`y'>1`$. For $`q\in\mathcal K`$ we have $`c_q\le M`$, so $`\mu_q<1`$ and $`\mathrm{net}_q\ge1-x>\frac12`$. Also $`\ln\frac j{y'}\le\sum_{\mathcal K}\ln(1+c_q/d')\le k\ln\frac32`$. Now use $`\frac12-\frac12\ln\frac32>0.0481+\frac1{36}`$.

*Case IV: $`x<0.21`$.* Put $`z=j-y'=\sum_{\mathcal K}xc_q`$. By Lemma 4.4 the left side of (5.1) is at least $`\frac12\ln(1+z)+k(0.4735-x)`$.

- If $`y'\ge1`$, then $`\frac j{y'}\le1+z`$, and $`0.4735-0.21>0.0481+\frac1{36}`$.
- If $`y'<1`$ and $`k\ge2`$, then $`z>M\ge2`$. The function $`\frac12\ln(2\pi(z+t))-t`$ decreases for $`t\ge0`$, and $`2x\le xM\le y'<1`$. So $`R(y',j)\le\frac12\ln(2\pi(z+1))-2x+\frac1{36}\le\frac12\ln(1+z)+0.947-2x`$. The left side is at least $`\frac12\ln(1+z)+2(0.4735-x)`$.
- If $`y'<1`$ and $`\mathcal K=\lbrace q\rbrace`$, put $`Y=xd_q=xM+z`$. Since $`z=j-y'>M`$, we have $`Y>M`$. The other cores $`s<m`$ are free, so $`xd_s\le y'<1`$ and $`d_q/d_s>M`$. Hence $`a_q\ge M`$ by (4.1): $`a_q=b_q=M`$ if $`e_q=1`$, and $`a_q\ge1+M`$ otherwise. By Lemma 4.3, $`\mathrm{net}_q\ge M(1-x)+\frac12\ln\frac YM-\kappa_1`$. Using $`y'\ge xM`$, $`j\le1+Y`$ and $`\frac{(1+Y)M}Y\le M+1`$, we see that (5.1) follows from $`M-\frac12\ln(2\pi(M+1))-\kappa_1-\frac1{36}\ge0`$. The left side increases with $`M`$, and it is positive for $`M=2`$. $`\square`$

## 6. The other orders: reduction to one core

Assume (1.1), and let $`d_m`$ not be the largest degree. Let $`f<m`$ be a core of the largest degree. In Proposition 2.2 we arrange the cores of equal degree so that $`f`$ comes last. So $`Z_f=0`$. Put $`y=xd_f`$. As in Section 5, $`B_{\rm fin}\le g(y)`$.

*The case $`y\le M`$.* Here $`S_e\ge e/d_f`$ and $`e(m-e)\ge M`$ give $`u_e\ge M/d_f\ge x`$ for $`1\le e<m`$. All costs before the final phase are zero, and $`B=B_{\rm fin}\le g(y)\le g(j)`$.

From now on let $`y>M`$. All cores $`q<m`$ except $`f`$ make claims; $`f`$ makes none, but others may claim from $`f`$. By (4.1), $`a_f\ge b_fe_f\ge M`$. Define $`C_q`$ as follows.

- For $`q<m`$, $`q\ne f`$: $`C_q`$ is $`xc_q`$, minus the cost of all leaves at $`q`$ (also those in the final phase), minus the core cost, plus the claims of $`q`$, minus the claims from $`q`$.
- $`C_m`$ is $`xc_m`$ minus the cost of the leaves at $`m`$.
- $`C_f`$ is $`g(y)`$, minus the cost of all leaves at $`f`$, minus the core cost, minus the claims from $`f`$.

Since $`j-y=x\sum_{q\ne f}c_q`$, we have $`\sum_qC_q\le g(y)+(j-y)-B`$. So (2.1) follows from

```math
\sum_{q=1}^mC_q\ge R(y,j). \tag{6.1}
```

Let $`\mathcal K`$ be the set of the cores $`q\ne f`$ with $`n_q>0`$. It contains $`m`$ if $`c_m>0`$. Arrange $`\mathcal K`$ by decreasing degree as $`l_1,l_2,\dots`$, consistently with Proposition 2.2, and put

```math
\zeta_1=\frac{n_f+\frac12}y,\qquad\zeta_{i+1}=\zeta_i+\frac{n_{l_i}}{xd_{l_i}},
```

```math
P(z)=\sum_{r=1}^{M-1}\ln^+\frac1{z+(r-\frac12)/y}-(M-1)x\Bigl(1-z-\frac{M-1}y\Bigr)^+\qquad(z>0).
```

Since $`\ln\frac1s\ge1-s`$, we have $`P\ge0`$. The idea is that $`f`$ has a surplus $`P(\zeta_1)`$, and that each core in $`\mathcal K`$ uses only a difference $`P(\zeta_i)-P(\zeta_{i+1})`$ of it.

**Lemma 6.1.** $`C_f\ge P(\zeta_1)`$.

*Proof.* We have $`g(y)=\sum_{r\ge1}\ln^+(y/r)`$, and $`c_f+M=d_f\ge y`$. The leaves at $`f`$ in the final phase cost $`\sum_{r\le n_f}\ln^+(y/r)`$, and the others at most $`\sum_{r>n_f}\ln^+(y/(r+M))`$, because $`a_f\ge M`$. What remains of $`g(y)`$ is at least $`\sum_{r=n_f+1}^{n_f+M}\ln^+(y/r)`$. The core cost is at most $`\ln^+(y/(n_f+M))`$, which is the last term. There are at most $`M-1`$ claims from $`f`$, each at most $`x\bigl(1-(1+n_f)M/y\bigr)^+`$, and $`(1+n_f)M\ge n_f+M-\frac12`$. $`\square`$

**Lemma 6.2.** *Let $`l\in\mathcal K`$, $`c=c_l`$, $`n=n_l`$, $`u=xd_l`$, let $`\zeta`$ be the number $`\zeta_i`$ that belongs to $`l=l_i`$, and $`\Phi(s)=\int_0^s\ln^+(u/t)\,dt`$. Then $`C_m\ge xc_m-[\Phi(u\zeta+c_m)-\Phi(u\zeta)]`$ if $`l=m`$. If $`l<m`$, then with $`a=\min(a_l,M)`$ and $`w=\max(1-x,\ a-xM)`$&#8203;*

```math
C_l\ge\Phi(n+a-\tfrac12)-a+w-(a-1)x\Bigl(1-\frac{(1+n)M}u\Bigr)^+-\bigl[\Phi(u\zeta+n)-\Phi(u\zeta)\bigr].
```

*Proof.* Put $`\alpha=d_lZ_l`$. Since $`\varphi`$ is convex, the leaves at $`l`$ in the final phase cost at most $`\Phi(\alpha+\frac12+n)-\Phi(\alpha+\frac12)`$. Here $`u\zeta=\alpha+\frac{d_l}{2d_f}\le\alpha+\frac12`$, and $`\Phi`$ is concave, so the cost is at most $`\Phi(u\zeta+n)-\Phi(u\zeta)`$. This proves the statement for $`l=m`$. Let $`l<m`$. The other leaves cost at most $`u-\Phi(n+a_l+\frac12)`$, and the core cost is at most $`\ln^+\frac u{n+a_l}\le\Phi(n+a_l+\frac12)-\Phi(n+a_l-\frac12)`$, both by convexity. So $`xc=u-xM`$ minus these costs is at least $`\Phi(n+a_l-\frac12)-xM`$. If $`a_l<M`$, use Lemma 4.2, and at most $`a_l-1`$ claims from $`l`$. If $`a_l\ge M`$, use that $`\Phi`$ is nondecreasing, that the claims of $`l`$ are not negative, and that there are at most $`M-1`$ claims from $`l`$; here $`a=M`$ and $`w=M(1-x)`$. The size of the claims is bounded in Lemma 4.1. $`\square`$

Put

```math
\eta=\frac{0.0481}M+\frac1{12(M+1)},\qquad\theta(c)=\min\Bigl(\frac{xc}3,\ \frac12\ln\bigl(1+\frac c{d_f}\bigr)+\eta\Bigr).
```

The number $`\eta`$ decreases with $`M`$, and $`\eta<0.0519`$.

**Proposition 6.3.** *Let $`l=l_i\in\mathcal K`$. Then $`C_l\ge\theta(c_l)+P(\zeta_{i+1})-P(\zeta_i)`$.*

The proof is in Sections 7 to 10.

*Proof of (6.1), and of Theorem 1.1, from Proposition 6.3.* Add Lemma 6.1 and Proposition 6.3 for all $`l\in\mathcal K`$. The differences of $`P`$ telescope, and $`P\ge0`$, so

```math
\sum_qC_q\ge\sum_{q\in\mathcal K}\theta(c_q)+\sum_{q\notin\mathcal K\cup\lbrace f\rbrace}C_q .
```

Consider the following cores $`q\ne f`$: those in $`\mathcal K`$ with $`\theta(c_q)=xc_q/3`$; the free cores outside $`\mathcal K`$, for which $`C_q\ge xc_q`$ by Lemma 4.3(1); and $`m`$, if $`c_m=0`$. Let $`Z`$ be the sum of $`xc_q`$ over these cores. Together they contribute at least $`Z/3`$. Let $`\mathcal H`$ be the set of the other cores $`q\ne f`$. For $`t\ge y>M`$ we have $`\lbrace t\rbrace/t\le\frac1{M+1}\le\frac13`$, so $`R(y,j)\le\frac Z3+R(y+Z,j)`$. If $`\mathcal H`$ is empty, then $`y+Z=j`$ and we are done. Otherwise

```math
\frac j{y+Z}\le1+\sum_{\mathcal H}\frac{c_q}{d_f}\le\prod_{\mathcal H}\Bigl(1+\frac{c_q}{d_f}\Bigr),\qquad R(y+Z,j)\le\sum_{\mathcal H}\frac12\ln\Bigl(1+\frac{c_q}{d_f}\Bigr)+\eta
```

by Lemma 3.1 with $`\lfloor y+Z\rfloor\ge M`$ and $`j\ge M+1`$. So it is enough that every $`q\in\mathcal H`$ contributes at least $`\frac12\ln(1+c_q/d_f)`$, and that the surplus is at least $`\eta`$ in total. A core in $`\mathcal H\cap\mathcal K`$ has the surplus $`\eta`$ alone. A core $`q\in\mathcal H\setminus\mathcal K`$ satisfies $`q<m`$ and $`n_q=0`$, and it is not free, so Lemma 4.3(2) applies.

- If $`x\le\frac12`$, then $`C_q\ge\frac12-\kappa_1>\frac12\ln2+\eta`$ for $`q\in\mathcal H\setminus\mathcal K`$.
- Let $`x>\frac12`$. As in (5.2), $`C_q\ge\frac12\ln(1+c_q/M)-\kappa_1[\mu_q>1]`$ for $`q\in\mathcal H\setminus\mathcal K`$. If $`c_q=0`$, then $`\mu_q\le1`$ and $`C_q\ge0`$. If $`c_q\ge1`$, then $`d_f\ge2M+1`$ gives $`\frac{1+c_q/M}{1+c_q/d_f}\ge1+\frac1{2M}>e^{2\kappa_1}`$. It remains to find the surplus $`\eta`$. By (1.1) there is a heavy core $`h\ne f`$. If $`h\in\mathcal K`$, then $`\frac{xc_h}3\ge\frac12>\frac12\ln2+\eta`$, so $`\theta(c_h)`$ is the second term of the minimum and $`h\in\mathcal H`$ has the surplus $`\eta`$. If $`h\notin\mathcal K`$, then $`\mu_h>1`$, so $`h`$ is not free and $`h\in\mathcal H`$. As $`d_f\ge d_h`$, its surplus is at least $`\frac12\ln\frac{(M+c_h)^2}{M(M+2c_h)}-\kappa_1\ge\frac12\ln\frac{(2M+1)^2}{M(3M+2)}-\kappa_1`$. This is $`\frac12\ln\frac{25}{16}-\kappa_1`$ for $`M=2`$ and at least $`\frac12\ln\frac43-\kappa_1`$ for $`M\ge3`$, and both are larger than $`\eta`$. $`\square`$

## 7. The inequality for one core

### 7.1 The statement

Fix $`l\in\mathcal K`$ and write

```math
c=c_l\ge1,\quad D=d_l=M+c,\quad u=xD,\quad y=xd_f>M,\quad d_f\ge\max(D,2M+1),\quad A=\frac{M-1}y<1 .
```

So $`u\le y`$. Put $`\psi(s)=s(1-\ln s)`$ for $`0<s\le1`$, $`\psi(0)=0`$, and $`\psi(s)=1`$ for $`s\ge1`$. Then $`\Phi(s)=u\,\psi(s/u)`$, that is, $`\Phi(s)=s(1+\ln(u/s))`$ for $`s\le u`$ and $`\Phi(s)=u`$ for $`s\ge u`$. We often use $`\Phi(s)\ge\min(s,u)`$. Let

```math
\Lambda(n)=\sup_{\zeta\ge1/(2y)}\Bigl\lbrace\bigl[\Phi(u\zeta+n)-\Phi(u\zeta)\bigr]-\bigl[P(\zeta)-P(\zeta+\tfrac nu)\bigr]\Bigr\rbrace,
```

```math
L(n,a)=\Phi(n+a-\tfrac12)-a+w-(a-1)x\,r_n,\qquad r_n=\Bigl(1-\frac{(1+n)M}u\Bigr)^+,\qquad w=\max(1-x,\ a-xM).
```

We show, for all integers $`1\le n\le c`$ and real $`1\le a\le M`$,

```math
L(n,a)-\Lambda(n)\ge\theta(c). \tag{7.1}
```

For $`l<m`$ this gives Proposition 6.3, by Lemma 6.2 and since $`\zeta_i\ge\frac1{2y}`$. For $`l=m`$ it is enough to use (7.1) with $`n=c`$ and $`a=M`$, because $`L(c,M)\le u-xM=xc`$.

*The case $`u\le1`$.* Here we do not need (7.1). Since $`n_l\ge1`$, all rates at which a leaf at $`l`$ is born, and $`V_l`$, are at least $`\frac1{d_l}\ge x`$, so the costs are zero. Nothing is claimed from $`l`$, because $`xd_l\le1\le(b_i+n_l)d_i`$. So $`C_l\ge xc\ge\theta(c)`$. The function $`P`$ is nonincreasing: where the last term of $`P`$ is not zero, all $`M-1`$ logarithms are positive and have derivative less than $`-1`$. This proves Proposition 6.3 for $`l`$. **From now on $`u>1`$.**

### 7.2 Three values of $`a`$

Put $`a^\ast=1+x(M-1)`$. Then $`w=1-x`$ for $`a\le a^\ast`$ and $`w=a-xM`$ for $`a\ge a^\ast`$. On each of the two intervals $`L(n,a)`$ is concave in $`a`$. So it is enough to prove (7.1) for $`a=1,a^\ast,M`$:

```math
L(n,1)=\Phi(n+\tfrac12)-x,\qquad L(n,a^\ast)=\Phi(n+\tfrac12+x(M-1))-xM-(M-1)x^2r_n,\qquad L(n,M)=\Phi(n+M-\tfrac12)-xM-(M-1)x\,r_n .
```

### 7.3 Upper bounds for $`\Lambda(n)`$

Replace the sum in $`P`$ by an integral:

```math
P^{c}(z)=y\int_0^A\ln^+\frac1{z+s}\,ds-(M-1)x(1-z-A)^+ .
```

**Lemma 7.1.** *For $`z\ge\frac1{2y}`$, $`\ 0\le P^{c}(z)-P(z)\le\frac{\ln\pi-1}2+\frac1{8(y-1/2)}`$.*

*Proof.* With $`t=y(z+s)`$ the difference is a sum of midpoint errors for the convex function $`\ln^+(y/t)`$ on the unit intervals with centres $`yz+r-\frac12\ge r`$. So it is not negative. For the function $`\ln(y/t)`$ the error decreases with the centre. Hence the errors of the intervals that do not contain $`y`$ add up to at most the sum over the centres $`1,2,3,\dots`$, which is $`\frac{\ln\pi-1}2`$ by Stirling's formula. Consider the interval that contains $`y`$. If its centre is at least $`y`$, its error is an integral of $`\ln(y/t)`$ over a length of at most $`\frac12`$ ending at $`y`$, and is at most $`\frac1{8(y-1/2)}`$. If its centre is less than $`y`$, its error is at most the error for $`\ln(y/t)`$, which is counted in the sum, plus $`\frac1{8y}`$. $`\square`$

For $`M\ge5`$ we have $`y>5`$, and the bound is at most $`\varepsilon=0.1002`$. Put $`\omega=\min(\frac nu,1)`$.

**Lemma 7.2.** *Let $`M\ge5`$.*

- **(J1)** *If $`u\le M-1`$, then $`\Lambda(n)\le\min\bigl(xn,\frac{ux^2}2\bigr)+\varepsilon`$.*
- **(J2)** *$`\Lambda(n)\le\Phi(M-1+n)-\Phi(M-1)+(M-1)x\,\omega+\varepsilon`$.*
- **(J3)** *If $`u\ge M-1`$, then $`\Lambda(n)\le(M-1)\chi(\omega)+(u-M+1)\psi(\omega)+\varepsilon`$, where $`\chi(\omega)=x\omega-\frac{\omega^2}2`$ for $`\omega\le x`$ and $`\chi(\omega)=\frac{x^2}2`$ for $`\omega\ge x`$.*

*For $`M\le4`$, (J2) holds with the bound of Lemma 7.1 in place of $`\varepsilon`$.*

*Proof.* By Lemma 7.1, $`\Lambda(n)`$ is at most $`\varepsilon`$ plus the supremum of the same expression with $`P^{c}`$ in place of $`P`$. That expression is the integral over an interval of length $`\frac nu`$, starting at $`\zeta`$, of the density

```math
u\ln\tfrac1t-y\ln\bigl(1+\tfrac At\bigr)+(M-1)x\ \ (t<1-A),\qquad(u-y)\ln\tfrac1t\le0\ \ (1-A\le t<1),\qquad0\ \ (t\ge1).
```

*(J1), (J3).* The function $`\ln(1+A/t)/A`$ decreases with $`A`$, and $`A<1-t`$. So $`y\ln(1+\frac At)\ge(M-1)\frac{\ln(1/t)}{1-t}`$. Let $`u'=\min(u,M-1)`$. Since $`\frac{\ln(1/t)}{1-t}\ge1\ge x`$, we may replace $`M-1`$ by $`u'`$ in $`(M-1)\bigl(\frac{\ln(1/t)}{1-t}-x\bigr)`$, and the density is at most

```math
u'\Bigl(x-\frac{t\ln(1/t)}{1-t}\Bigr)+(u-u')\ln\tfrac1t\ \le\ u'(x-t)+(u-u')\ln\tfrac1t .
```

The integral of the positive part of the right side is largest for the interval $`[0,\omega]`$. This gives (J3), and for $`u\le M-1`$ it gives $`u\chi(\omega)`$, which is at most $`xn`$ and at most $`\frac{ux^2}2`$.

*(J2).* The function $`k(s)=\ln^+\frac1{\zeta+s}-\ln^+\frac1{\zeta+n/u+s}`$ is nonnegative and nonincreasing. Since $`y\ge u`$, $`y\int_0^{(M-1)/y}k\ge u\int_0^{(M-1)/u}k`$. After inserting this, the terms with $`\Phi`$ combine to $`\Phi(u\zeta+M-1+n)-\Phi(u\zeta+M-1)`$, which is largest for $`\zeta=0`$. The remaining term is at most $`(M-1)x\omega`$. $`\square`$

## 8. The case $`M\ge5`$, $`c\le\frac34M`$

Here $`(1+n)M\ge2M>D\ge u`$, so $`r_n=0`$. Put $`k=c-n\ge0`$ and $`q=M+n`$, so $`D=q+k`$.

**Lemma 8.1.** *Let $`a\in\lbrace1,a^\ast,M\rbrace`$. The number $`E=L(n,a)-xn`$ satisfies at least one of the following.*

- **(a)** *$`E\ge\frac12`$.*
- **(b)** *$`E\ge xk`$.*
- **(c)** *$`k=0`$, $`x\ge\frac34`$ and $`E\ge-\frac{0.25}{11.5}`$.*

*Proof.* *Let $`a=M`$.* Then $`E=\Phi(q-\frac12)-xq`$. If $`u\le q-\frac12`$, then $`E=xk`$. Otherwise $`x\in[x_0,1]`$ with $`x_0=(q-\frac12)/D`$, and on this interval $`E`$ is concave in $`x`$. At $`x_0`$ it is $`x_0k`$. At $`x=1`$ it is $`(q-\frac12)\ln(1+e)-\frac12`$ with $`e=\frac{k+1/2}{q-1/2}`$, and $`\ln(1+e)\ge\frac{2e}{2+e}`$ gives the lower bound $`\frac{k+1/2}{1+e/2}-\frac12`$. If $`k\ge1`$, then $`e<\frac34`$. So the value at $`1`$ is at least $`\frac{1.5}{1.375}-\frac12>\frac12`$, and $`x_0k\ge\frac{5.5}{8.75}>\frac12`$. If $`k=0`$, the value at $`x_0`$ is $`0`$, the value at $`1`$ is at least $`-\frac{0.25}{2q-1/2}\ge-\frac{0.25}{11.5}`$, and $`x_0>\frac34`$.

*Let $`a=a^\ast`$.* Put $`s=n+\frac12+x(M-1)`$. Then $`E=\Phi(s)-xq`$. If $`s\ge u`$, then $`E=xk`$. The condition $`s\le u`$ means $`x\ge x_0=\frac{n+1/2}{c+1}`$. Since $`s`$ and $`u`$ are linear in $`x`$ and $`s\ln(u/s)`$ is concave in $`(s,u)`$, $`E`$ is concave on $`[x_0,1]`$. At $`x=1`$ it has the same value as for $`a=M`$. At $`x_0`$ it is $`\frac{k(n+1/2)}{n+k+1}`$. This is at least $`\frac12`$ if $`k\ge1`$. If $`k=0`$, it is $`0`$, and $`x_0\ge\frac34`$.

*Let $`a=1`$.* Then $`E=\Phi(n+\frac12)-x(n+1)`$. If $`u\le n+\frac12`$, then $`E=xk+x(M-1)`$. Otherwise $`E`$ is concave in $`x`$ on $`[x_0,1]`$ with $`x_0=(n+\frac12)/D`$. At $`x_0`$ it is $`(n+\frac12)\frac{D-n-1}D\ge1.5\cdot\frac4{8.75}>\frac12`$. At $`1`$ it is $`(n+\frac12)\ln\frac D{n+1/2}-\frac12`$. Since $`D\ge M+n`$ and $`M\ge\max(5,\frac43n)`$, this is larger than $`\frac12`$; consider $`n=1`$ and $`n\ge2`$ separately. $`\square`$

**Lemma 8.2.** *$`\Lambda(n)\le n(x-0.11)^++e_2`$ with $`e_2=\frac uy\cdot\frac1{8(y-1/2)}`$.*

*Proof.* Put $`p=yz`$ and $`\Gamma(p)=\Phi(up/y)+P(p/y)`$. Then $`\Lambda(n)`$ is the supremum of the increase of $`\Gamma`$ over intervals of length $`\frac{ny}u`$ in $`[\frac12,\infty)`$. For $`p<y`$,

```math
\Gamma'(p)=\frac uy\ln\frac yp-H'(p)+[p+M-1<{}y]\,\frac{(M-1)x}y,\qquad H'(p)=\sum_{r\le M-1,\ p+r-\frac12<{}y}\frac1{p+r-\frac12},
```

and $`\Gamma`$ is constant for $`p\ge y`$.

**Part (i): $`p+M-1<y`$.** Put $`H(p)=\sum_{r=1}^{M-1}\frac1{p+r-1/2}`$ and $`\rho=d_f/D`$. The increase per leaf, $`\frac yu\Gamma'(p)`$, is $`x-F`$ with

```math
F=x-\ln x+\rho H(p)-\frac{M-1}D-\ln\frac{d_f}p\ \ge\ F_1:=1+\frac{d_fH(p)-(M-1)}D-\ln\frac{d_f}p .
```

We show $`F_1\ge0.11`$. Each term of $`H(p)`$ is larger than $`\frac1{d_f}`$, so $`d_fH(p)>M-1`$, and $`F_1`$ decreases with $`D`$; we may insert an upper bound for $`D`$. In $`d_f`$ the function $`F_1`$ is convex. If $`(2M+1)H(p)\ge D`$, it is smallest at $`d_f=2M+1`$. If not, its minimum is $`2-\frac{M-1}D+\ln\frac{pH(p)}D`$. As $`pH(p)`$ increases with $`p`$, this is at least its value at the point $`p^\ast`$ with $`(2M+1)H(p^\ast)=D`$. So it is enough to show for $`\frac12\le p\le p^\ast`$ that

```math
F_2(p):=1+\frac{(2M+1)H(p)-(M-1)}D-\ln\frac{2M+1}p\ \ge\ 0.11 . \tag{8.1}
```

*For $`5\le M\le100`$&#8203;* this is a computation, with $`D=\lfloor\frac{7M}4\rfloor`$. On an interval $`[p_1,p_2]`$ one uses $`H(p_2)`$ and $`\ln\frac{2M+1}{p_1}`$; see Section 11.

*For $`M>100`$&#8203;* take $`D=\frac{7M}4`$. Then $`\frac{2M+1}D\ge\frac87`$ and $`\frac{M-1}D\le\frac47`$. The trapezoidal rule gives $`H(p)\ge\ln\frac{p+M-1}p-g_1(p)`$ with the decreasing function $`g_1(p)=\ln(1+\frac1{2p})-\frac1{2p+1}`$. With $`v=p/M`$,

```math
F_2(p)\ge\frac87\ln(1+v)+\frac17\ln\frac1v+\frac37-\ln2-\frac87g_1(p)-0.0165 ,
```

where $`0.0165`$ bounds the terms $`\frac87\cdot\frac1{M-1/2}+\frac1{2M}`$. The sum of the first two terms is smallest at $`v=\frac17`$. For $`p\ge2`$ this minimum, $`\frac87\ln\frac87+\frac17\ln7`$, is large enough. For $`p\le1`$ and for $`1\le p\le2`$ the term $`\frac17\ln\frac1v`$ alone is large enough.

**Part (ii): $`y-M+1\le p<y`$.** Here $`\Gamma'(p)=\frac uy\bigl[\ln\frac yp-\rho H'(p)\bigr]`$, and $`\rho\ge\frac{2M+1}{1.75M}>\frac87`$. We claim that

```math
\int\Bigl[\ln\frac yp-\frac87H'(p)\Bigr]dp\le\alpha:=\frac1{8(y-\frac12)}\qquad\text{over every interval in }[y-M+1,y]. \tag{8.2}
```

For $`q\ge1.5`$ we have $`\ln\frac{q+1/2}{q-1/2}\le\frac{1.04}q`$, because $`q`$ times the left side decreases and is $`1.5\ln2`$ at $`q=1.5`$. Since $`y-M+1>1`$, all centres $`q=p+r-\frac12`$ that occur are larger than $`1.5`$. Write $`y-p=k+\beta`$ with an integer $`k\ge0`$ and $`0\le\beta<1`$.

- If $`\beta\le\frac12`$, then $`H'(p)`$ has $`k`$ terms, and the bracket is at most $`\ln\frac y{y-\beta}`$. The integral over this half of a unit interval, or over a part of it, is at most $`\alpha`$.
- If $`\beta>\frac12`$, then $`H'(p)`$ has $`k+1`$ terms, each larger than $`\frac1y`$, and the bracket is at most $`-\ln\frac{y+1-\beta}y-(\frac87-1.04)H'(p)<0`$. The integral over the whole half interval is at most $`-\frac1{8y}+\frac1{48y^2}-\frac{8/7-1.04}{2y}`$, and this is less than $`-\alpha`$ since $`y>5`$.

An interval that meets $`r`$ halves of the first kind contains the $`r-1`$ halves of the second kind between them. So the integral is at most $`r\alpha-(r-1)\alpha=\alpha`$.

*Conclusion.* The part of an interval in (i) contributes at most $`n(x-0.11)^+`$, the part in (ii) at most $`\frac uy\alpha=e_2`$, and the part with $`p\ge y`$ nothing. $`\square`$

*Proof of (7.1) for $`M\ge5`$, $`c\le\frac34M`$.* Since $`d_f\ge2M+1\ge11`$, $`\frac12\ln(1+\frac c{d_f})\le\min\bigl(\frac c{22},\frac12\ln1.375\bigr)`$. Also $`\frac uy=\frac D{d_f}\le0.875`$, so $`e_2\le\frac{0.875}{36}`$.

Let $`x>0.11`$. Then $`L(n,a)-\Lambda(n)\ge E+0.11n-e_2`$. In case (a) of Lemma 8.1 use $`\frac12\ge\frac12\ln1.375+\eta+e_2`$. In case (b), $`E+0.11n\ge0.11c\ge\frac c{22}+\eta+e_2`$. In case (c), $`n=c`$ and $`y\ge\frac34\cdot11=8.25`$, and $`0.11c-\frac{0.25}{11.5}\ge\frac c{22}+\eta+e_2`$; for $`c=1`$ use here $`\frac uy\le\frac6{11}`$.

Let $`x\le0.11`$. If $`u\le n+a-\frac12`$, then $`\Phi(n+a-\frac12)=u`$ and $`L(n,a)\ge xc`$. This is always so for $`a=M`$, as $`u\le0.1925M`$. Otherwise $`a\in\lbrace1,a^\ast\rbrace`$, and $`\Phi(s)\ge s`$ gives $`L(n,a)\ge n+\frac12-x\ge1.39\ge\frac12\ln1.375+\eta+e_2`$. In the first case $`\Lambda(n)\le e_2\le\frac{1.75M}{36d_f}\le\frac23xc`$, because $`x>M/d_f`$. So $`L(n,a)-\Lambda(n)\ge\frac{xc}3`$. $`\square`$

## 9. The case $`M\ge5`$, $`c>\frac34M`$

Here $`D>\frac74M`$. Since $`\eta`$ decreases with $`M`$ and $`c\le d_f`$, $`\theta(c)+\varepsilon`$ is at most

```math
\theta_0=\tfrac12\ln2+\eta(5)+\varepsilon<0.4703,\qquad\text{and if }c\le M\text{ at most}\qquad\theta_1=\tfrac12\ln\tfrac32+\eta(5)+\varepsilon<0.3265 ,
```

since $`\frac c{d_f}<\frac12`$ for $`c\le M`$. Let $`\Lambda^\circ`$ be the bound for $`\Lambda(n)`$ from Lemma 7.2 without $`\varepsilon`$, and $`W=L(n,a)-\Lambda^\circ`$. We show $`W\ge\theta_0`$, or $`W\ge\theta_1`$ if $`c\le M`$; it is also enough that $`W-\varepsilon\ge\frac{xc}3`$. Where concavity in $`n`$ is used, the bounds are regarded as functions of a real variable $`n`$.

### 9.1 $`u\le M-1`$

Here $`r_n=0`$ and $`x=\frac uD<\frac47`$. We use (J1).

- *If $`\Phi(n+a-\frac12)=u`$&#8203;*, which always holds for $`a=M`$, then $`L(n,a)\ge xc`$. Since $`c\ge\frac37D`$, $`\frac23xc-\frac{ux^2}2\ge\bigl(\frac27-\frac8{49}\bigr)u>\varepsilon`$.
- *Otherwise* $`a\in\lbrace1,a^\ast\rbrace`$, and $`\Phi(s)\ge s`$ gives $`W\ge n+\frac12-x(n+1)`$. This bound increases with $`n`$, and for $`n\ge2`$ it is at least $`2.5-\frac{12}7>\theta_0`$.
- *$`n=1`$, $`a=1`$:* $`W\ge1.5\bigl(1+\ln\frac u{1.5}\bigr)-\frac{2u}D`$. This increases with $`u`$ for $`u\le M-1<\frac47D`$, so it is at least $`1.5-\frac3D\ge1.5-\frac3{8.75}`$.
- *$`n=1`$, $`a=a^\ast`$:* with $`s=1.5+x(M-1)`$, $`W\ge1.5-2x+s\ln\frac us`$. For $`x\le0.51`$ this is at least $`0.48`$. For $`x>0.51`$ we have $`u-s=x(D-M+1)-1.5\ge0.51\cdot4.75-1.5`$ and $`\frac su\ge\frac{M-1}D\ge x>0.51`$, and we use $`s\ln\frac us\ge(u-s)\frac su`$.

### 9.2 $`u>M-1`$, $`c>M`$

Put $`\gamma=\frac MD\le\frac M{2M+1}<\frac12`$. We use (J2), $`\ (M-1)x\omega\le(M-1)\frac nD`$, and $`\Phi(M)-\Phi(M-1)\le\ln\frac u{M-1}`$.

**$`a=M`$.** Here $`\Phi(n+M-\frac12)\ge\Phi(n+M-1)`$ and $`xr_n+x\omega\le Y:=\min(x,1-\gamma)`$: if $`r_n>0`$, then $`xr_n+x\frac nu=x-\frac{M+(M-1)n}D`$, and if $`r_n=0`$, use $`n\le c`$. So

```math
W\ge F(x):=\Phi(M-1)-xM-(M-1)Y,\qquad\Phi(M-1)=(M-1)\Bigl(1+\ln\frac{xD}{M-1}\Bigr).
```

$`F`$ is concave on $`[\frac{M-1}D,1-\gamma]`$ and on $`[1-\gamma,1]`$. The values at the endpoints are as follows.

- At $`x=\frac{M-1}D`$: $`(M-1)\bigl(1-\frac{2M-1}D\bigr)\ge\frac{2(M-1)}{2M+1}\ge\frac8{11}`$.
- At $`x=1-\gamma`$: the value decreases with $`\gamma`$. For $`D=2M+1`$ it is at least $`1-\frac2M+\frac1{2M+1}\ge\frac35+\frac1{11}`$, by $`\ln\frac{M+1}{M-1}\ge\frac2M`$.
- At $`x=1`$: $`(M-1)\bigl(\ln\frac1\gamma+\gamma\bigr)+(M-1)\ln\frac M{M-1}-M\ge(M-1)\bigl(\ln2-\frac12\bigr)+\frac{M-1}{M-1/2}-1\ge0.6613`$.

All are larger than $`\theta_0`$.

**$`a=1`$.** The bound for $`W`$ is concave in $`n\in[1,u]`$ and constant for $`n\ge u`$. At $`n=u`$ it is $`\Phi(M-1)-xM`$. This is concave in $`x`$, with the values $`(M-1)(1-\gamma)`$ at $`x=\frac{M-1}D`$ and $`(M-1)\ln\frac D{M-1}-1`$ at $`x=1`$. At $`n=1`$ it is at least $`1.5-1.5\ln1.5+\frac12\ln u+\ln(M-1)-x-\gamma`$, with $`u\ge4`$. All are larger than $`\theta_0`$.

**$`a=a^\ast`$, $`\frac12+x(M-1)>M-1`$.** Then $`\Phi(n+a^\ast-\frac12)\ge\Phi(n+M-1)`$, and $`W\ge F(x)`$ as for $`a=M`$.

**$`a=a^\ast`$, $`\frac12+x(M-1)\le M-1`$.** The difference $`\Phi(n+\frac12+x(M-1))-\Phi(n+M-1)`$ is concave in $`n\le u`$, and so is $`-r_n`$. So the bound for $`W`$ is concave in $`n\in[1,\min(c,u)]`$, and it is constant for $`n\ge u`$. We check the ends.

- *$`n=u\le c`$.* Then $`r_n=0`$ and the bound is $`\Phi(M-1)-xM-(M-1)x`$. Since $`x\le\frac cD=1-\gamma`$, this is $`F(x)`$.
- *$`n=c<u`$.* Then $`r_n=0`$. If $`\Phi(D-1)=\Phi(c+\frac12+x(M-1))`$, then $`W\ge F(x)`$. The two can differ only if $`c+\frac12+x(M-1)`$ is smaller than $`D-1`$ and than $`u`$, that is, if $`(M-1)(1-x)>\frac12>(c+1)(1-x)`$. This is impossible for $`c>M`$.
- *$`n=1`$.* Put $`s=1.5+x(M-1)`$. Then, since $`(M-1)x^2r_1=(M-1)x(x-2\gamma)^+`$,

```math
W\ge1.5-x-\gamma+\bigl(\tfrac12+x(M-1)\bigr)\ln\frac us+\ln\frac{M-1}s-(M-1)x(x-2\gamma)^+ .
```

  Here $`s\le M+\frac12`$, so $`\ln\frac{M-1}s\ge-\ln\frac{5.5}4`$.
  - $`x\ge\frac12`$: $`\frac us\ge\frac D{M+2}`$, and $`\ln\frac D{M+2}+\frac{2M}D`$ increases with $`D\ge2M+1`$. So $`\ln\frac us-(x-2\gamma)^+\ge\ln\frac{11}7-\frac1{11}>\frac14`$. The resulting bound increases with $`x`$, and at $`x=\frac12`$ it is larger than $`\theta_0`$.
  - $`x<\frac12`$ and $`r_1>0`$: then $`\gamma<\frac14`$ and $`u>2M`$, so $`\frac us\ge\frac{4M}{M+2}\ge\frac{20}7`$, and $`\ln\frac{20}7>\frac12\ge x-2\gamma`$.
  - $`x<\frac12`$ and $`r_1=0`$: here $`\frac us\ge\frac{M-1}s\ge\frac4{3.5}`$, and $`W\ge1.5+\ln\frac4{3.5}-1`$.

### 9.3 $`u>M-1`$, $`\frac34M<c\le M`$, $`x\ge0.59`$

Since $`(1+n)M\ge2M\ge D`$, $`r_n=0`$. We use (J2) and compare with $`\theta_1`$.

**$`a=M`$.** From $`x\omega\le\frac cD`$ we get

```math
W\ge F_3:=(M-1)\Bigl[\ln\frac{xD}{M-1}+\frac MD-x\Bigr]-x .
```

$`F_3`$ increases with $`D>M`$ and is concave in $`x`$. For $`M=5,6,7,8`$ the smallest $`D`$ is $`9,11,13,15`$. For $`M\ge9`$ we use $`D\ge\frac74M`$ and $`(M-1)\ln\frac M{M-1}\ge\frac{16}{17}`$; then the bracket $`\ln(1.75x)+\frac47-x`$ is positive at $`x=0.59`$ and at $`x=1`$, and $`M=9`$ is the worst case. In all cases $`F_3\ge\theta_1+0.002`$ at $`x=0.59`$ and at $`x=1`$.

**$`a=1`$.** As in Section 9.2. At $`n=u`$ the bound is $`\Phi(M-1)-xM\ge F_3`$. At $`n=1`$ use $`\frac{M-1}D<\frac47`$.

**$`a=a^\ast`$.** If $`\frac12+x(M-1)>M-1`$, then $`W\ge F_3`$ as for $`a=M`$. Otherwise we check $`n=1`$ and $`n=c`$; note that $`c<u`$, since $`x\ge0.59>\frac cD`$.

- *$`n=c`$.* The bound is $`F_3`$ minus $`\Phi(D-1)-\Phi(c+\frac12+x(M-1))`$. This loss is positive only if $`(M-1)(1-x)>\frac12>(c+1)(1-x)`$. With $`\delta=\frac12-(1-x)(c+1)`$ it is at most $`\frac{\delta^2}{2(u-\delta)}`$. The condition requires $`c+1<M-1`$. As $`c\ge\frac{3M+1}4`$, this gives $`M\ge10`$, $`u>9`$ and $`\delta<\frac18`$, so the loss is at most $`0.002`$.
- *$`n=1`$.* As in Section 9.2, $`W\ge1.5-\ln\frac{5.5}4-x-\frac47+\bigl(\frac12+x(M-1)\bigr)\ln\frac us`$ with $`\frac us\ge\frac{8.75}{4+1.5/0.59}`$. The bound increases with $`x`$ and with $`M`$, and it is larger than $`\theta_1`$ for $`x=0.59`$, $`M=5`$.

### 9.4 $`u>M-1`$, $`\frac34M<c\le M`$, $`x<0.59`$

Again $`r_n=0`$. Here $`u\le1.18M`$ and $`x>\frac{M-1}D\ge0.4`$. We use (J3) and compare with $`\theta_1`$. Put $`h=u-M+1`$.

**$`a=M`$.** If $`\Phi(n+M-\frac12)=u`$, then $`\psi(\omega)\le1`$ and $`\chi(\omega)\le\frac{x^2}2`$ give

```math
W\ge F_4:=(M-1)\Bigl(1-x-\frac{x^2}2\Bigr)-x .
```

Otherwise $`\Phi(n+M-\frac12)\ge u-\frac{(h-n-1/2)^2}{2(n+M-1/2)}`$. For $`M=5`$ we have $`h\le1.9`$, and the loss is at most $`\frac{0.16}{11}`$. For $`M\ge6`$ we have $`h\le0.18M+1`$, and the loss is at most $`0.0162M`$. The function $`F_4`$ decreases with $`x`$, and at $`x=0.59`$ both $`F_4`$ and $`F_4-0.0162M`$ increase with $`M`$. So it is enough to check $`x=0.59`$ with $`M=5`$ and $`M=6`$.

**$`a=1`$.** Since $`\Phi(n+\frac12)\ge u\psi(\omega)`$, $`W\ge(M-1)(\psi(\omega)-\chi(\omega))-x`$. For $`\omega\le\frac12`$ use $`\chi(\omega)\le x\omega`$. The function $`\psi(\omega)-x\omega`$ increases there, so we may put $`\omega=\frac1u`$ and use $`\frac{M-1}u\ge\frac{0.8}{1.18}`$ and $`u\ge4`$. For $`\omega\ge\frac12`$ use $`\psi(\frac12)-\frac{x^2}2`$.

**$`a=a^\ast`$.** Put $`g_2=\frac{M-1}D`$ and $`\sigma=\omega+g_2+\frac1{2u}`$. Then $`\Phi(n+a^\ast-\frac12)\ge u\psi(\sigma)`$, $`\psi(\sigma)\ge\psi(\omega)`$, and

```math
W\ge(M-1)\bigl[\psi(\sigma)-x-\chi(\omega)\bigr]-x .
```

If $`\sigma\ge1`$, this is at least $`F_4`$. For $`\sigma<1`$ the function $`\psi(\sigma)-\chi(\omega)`$ of $`\omega`$ is concave for $`\omega\le x`$, because its second derivative is $`1-\frac1\sigma`$, and it is increasing for $`\omega\ge x`$. So it is enough to consider $`\sigma=1`$, $`\omega=x`$ and $`\omega=\frac1u`$.

- *$`\omega=x`$.* Then $`\sigma\ge x+g_2\ge0.8`$. From $`\sigma<1`$ we get $`x<0.6-\frac1{11.8}`$ for $`M=5`$ and $`x<\frac7{12}`$ for $`M\ge6`$. The bound with $`\psi(0.8)`$ and $`\chi(x)=\frac{x^2}2`$ is larger than $`\theta_1`$.
- *$`\omega=\frac1u`$, $`M\ge6`$.* Here $`g_2\ge\frac5{12}`$ and $`\frac{1.5}u\le0.3`$. As $`\psi`$ is concave, $`\psi\bigl(\frac5{12}+\frac{1.5}u\bigr)-\frac xu\ge\psi\bigl(\frac5{12}\bigr)`$. So $`W\ge(M-1)\bigl[\psi(\frac5{12})-x\bigr]-x`$, and it is enough to check $`M=6`$, $`x=0.59`$.
- *$`\omega=\frac1u`$, $`M=5`$.* Then $`D\in\lbrace9,10\rbrace`$. The bound decreases with $`x`$, and it is checked at $`x=0.59`$. $`\square`$

## 10. The cases $`M=2,3,4`$

### 10.1 $`u\ge14`$

By Lemma 7.1, (J2) holds with $`\varepsilon'=0.0724+\frac1{108}`$. With this bound define $`W`$ as in Section 9 and compare it with $`\frac12\ln2+\eta(2)+\varepsilon'`$.

- $`a=M`$: since $`xr_n+x\omega\le x`$, $`W\ge\Phi(M-1)-(2M-1)x`$. This is smallest for $`u=14`$, $`x=1`$.
- $`a=1`$: the bound is concave in $`n\in[1,u]`$ and constant for $`n\ge u`$. At $`n=u`$ it is $`\Phi(M-1)-xM`$, which is at least the bound for $`a=M`$. At $`n=1`$ it is at least $`1.5-1.5\ln1.5+\frac12\ln u-1-\frac{M-1}u`$.
- $`a=a^\ast`$: for fixed $`u,n`$ the bound is a concave function of $`x\in[0,1]`$. At $`x=0`$ it equals the bound for $`a=1`$, and at $`x=1`$ the bound for $`a=M`$.

### 10.2 $`1\le u\le14`$

This part is a computation in four variables.

**The variables.** Let $`s=\frac1y`$. We consider all real $`(u,s,\zeta,n)`$ with

```math
1\le u\le14,\quad0\le s\le\frac1M,\quad us\le1,\quad\frac s2\le\zeta\le1,\quad1\le n\le u .
```

For $`n>u`$ nothing in $`L`$ and in the braces of $`\Lambda`$ depends on $`n`$, and the range of $`x`$ below becomes smaller, so $`n=u`$ covers this case. For $`\zeta>1`$ the values are the same as for $`\zeta=1`$.

**Elimination of $`x`$.** Put

```math
\mathcal V_a(x)=L(n,a)-\bigl[\Phi(u\zeta+n)-\Phi(u\zeta)\bigr]+P(\zeta)-P(\zeta+\tfrac nu).
```

For fixed $`(u,s,\zeta,n)`$ we have $`0\le x\le X:=\min\bigl(1,\frac u{M+n},\frac1{(2M+1)s}\bigr)`$, because $`D\ge M+n`$ and $`d_f\ge2M+1`$. The terms $`\Phi(u\zeta+n)`$, $`\Phi(u\zeta)`$, $`r_n`$ and the logarithms in $`P`$ do not depend on $`x`$. So $`\mathcal V_1`$ and $`\mathcal V_M`$ are linear in $`x`$, and $`\mathcal V_{a^\ast}`$ is concave. As $`xc=u-xM`$ and $`\frac c{d_f}=(u-xM)s`$, $`\theta(c)`$ is the minimum of the linear function $`\frac{u-xM}3`$ and the concave function $`\frac12\ln(1+(u-xM)s)+\eta`$. The latter is at most its tangent at $`x=X`$. So it is enough to find one of these two linear functions, $`\ell`$, with $`\mathcal V_a(0)\ge\ell(0)`$ and $`\mathcal V_a(X)\ge\ell(X)`$ for $`a=1,a^\ast,M`$. The number $`X`$ may be replaced by a larger one. Moreover $`\mathcal V_{a^\ast}(0)=\mathcal V_1(0)\le\mathcal V_M(0)`$.

**Bounds on a box.** Let $`u,s,\zeta,n`$ vary in intervals. The following facts reduce the lower bound to values at corners.

- Let $`\mathcal G=\Phi(n+a-\frac12)-[\Phi(u\zeta+n)-\Phi(u\zeta)]`$. It is nondecreasing in $`u`$: with $`v=\zeta+\frac nu`$, the derivative is $`\min\bigl(\frac{n+a-1/2}u,1\bigr)-\frac nu+\zeta\ln\frac v\zeta\ge0`$ if $`v<1`$, and $`\min\bigl(\frac{n+a-1/2}u,1\bigr)-1+\psi(\zeta)\ge0`$ if $`v\ge1`$, since then $`\frac nu\ge1-\zeta`$ and $`\psi(\zeta)\ge\zeta`$. It is nondecreasing in $`\zeta`$, because $`\Phi`$ is concave. It is monotone in $`n`$, because the sign of $`\ln^+\frac u{n+a-1/2}-\ln^+\frac u{u\zeta+n}`$ is determined by $`u\zeta-a+\frac12`$. So the smaller of the values at the two ends of the interval for $`n`$, with the lower ends for $`u`$ and $`\zeta`$, is a lower bound.
- With $`p_r=\zeta+(r-\frac12)s`$, the difference $`\ln^+\frac1{p_r}-\ln^+\frac1{p_r+n/u}`$ is nonincreasing in $`p_r`$ and nondecreasing in $`\frac nu`$, because $`\ln^+\frac1t`$ is nonincreasing and convex.
- $`(1-\zeta-A)^+-(1-\zeta-\frac nu-A)^+\le\min\bigl(\frac nu,(1-\zeta-A)^+\bigr)`$. The number $`r_n`$ is nonincreasing in $`n`$ and nondecreasing in $`u`$. Both functions in $`\theta(c)`$ are nondecreasing in $`u`$ and in $`s`$.

**Result.** Starting from a grid, every box for which the lower bound is not proved to be positive is divided into two. For $`M=2,3,4`$ all boxes are settled after finitely many steps (Section 11). This proves (7.1) for $`M\le4`$, and with Sections 8 and 9 it proves Proposition 6.3 and Theorem 1.1. $`\square`$

## 11. The computations

Three parts of the proof are computations: (8.1) for $`5\le M\le100`$, Section 10.2, and the comparisons of explicit constants in Sections 3 to 10. All of them are done in interval arithmetic with outward rounding, so every number that decides is a proved lower bound. Like every computer proof they rely on the correctness of the software and the hardware. [C, Corollary 8.3] uses a further finite computation for $`m\le10`$, which is described there.

### 11.1 The certificates by Codex

These certificates were made by the reviewer and are the basis of the proof. They are in `programs/codex_intervals/`. The programs for report ANS-509 use 128-bit intervals (GMP and MPFR through the Python package gmpy2). They use no logarithm or evaluation function of the author, and they start from another grid; the analytic reductions and the use of corners are those of Sections 8 and 10.

| $`M`$ (Section 10.2) | boxes evaluated | boxes accepted | smallest accepted lower bound |
|---|---|---|---|
| 2 | 41,382 | 24,401 | more than $`1.2677\cdot10^{-6}`$ |
| 3 | 25,201 | 16,427 | more than $`2.7087\cdot10^{-5}`$ |
| 4 | 24,921 | 16,084 | more than $`1.3980\cdot10^{-5}`$ |

The last column shows where the subdivision stopped. It is not the smallest margin in (7.1).

- (8.1): all $`M`$ from $`5`$ to $`100`$ are certified, with 9,754 evaluations. The smallest accepted lower bound for $`F_2`$ is larger than $`0.11000578`$ (for $`M=78`$).
- Constants of Sections 7 to 10: all 65 comparisons hold, with margins of at least $`2.2222\cdot10^{-5}`$. (The comparisons are read from the author's list `consts18.py`; for this publication the path to that file in `const_interval.py` was made relative.)
- Constants of Sections 3 to 5: 27 comparisons, in rational interval arithmetic, from report ANS-493. The five comparisons in Section 6 were verified in report ANS-505 by elementary estimates.

### 11.2 A second set of programs

The programs directly in `programs/` were written by Claude after ANS-509. Report ANS-511 found them rigorous and ran them again with identical output. They use double precision. After each operation $`+,-,\times,\div`$ the result is moved outwards to the next floating-point number, which is rigorous because these operations are correctly rounded in IEEE 754. Logarithms are computed from the series of $`\mathrm{artanh}`$ with an explicit bound for the remainder, without a library logarithm.

| Program | Statement | Result | Controls |
|---|---|---|---|
| `cert_boxes.py` | Section 10.2 | all boxes accepted; 47,427, 31,378 and 30,465 boxes evaluated for $`M=2,3,4`$ | not completed if $`\theta`$ is increased by $`0.15`$ ($`M=2`$), with one logarithm in $`P`$ fewer ($`M=3`$), or without the logarithms in $`P`$ ($`M=2`$) |
| `cert_slope.py` | (8.1), $`5\le M\le100`$ | all 96 values of $`M`$ | with $`D=\lfloor1.9M\rfloor`$ none, with $`0.2`$ in place of $`0.11`$ only 8 values |
| `consts.py` | constants of Sections 3 to 10 | 89 comparisons, all lower ends positive, the smallest $`2.2\cdot10^{-5}`$ | |
| `iv_test.py` | the interval operations, against rational numbers | no failure in 4,000 tests of each of six operations | without outward rounding all six fail |

### 11.3 A test of the theorem

This is not part of the proof. `final_check.py` computes the rates directly from the occupied sets, in double precision, for 20,000 random orders on graphs with $`3\le m\le12`$ and at least two heavy cores, and checks (II) for all $`j`$. There was no violation. With $`0.8N`$ in place of $`N`$, 1,806 of the orders violate the inequality.

## 12. Earlier work and searches

The question is from [KT]; the earlier results on it, and the literature on related protocols, are described in [C, Section 11]. On 2026-12-24 we made two more web searches, for colonization times of complete graphs with pendant leaves and for extremal graphs of the asynchronous push protocol. We did not find Theorem 1.1. The searches were not exhaustive, and we do not claim novelty.

**What remains open.** Statements (I) and (II) are open for general connected graphs, and so is the question which graph is the slowest for $`9\le n\le300{,}000`$ vertices; see [C].

## 13. Provenance

- Claude: the bound in Section 2, the claims, the surplus function $`P`$ and the reduction to one core, the proofs in Sections 3 to 10, the programs described in Sections 11.2 and 11.3, and this text.
- Codex, report ANS-493: the review of Sections 2 to 5 in two notes. It found the results proved, and certified the constants in rational arithmetic. It corrected a statement about $`g'`$ at the integers.
- Codex, report ANS-505: the review of Section 6 in a note, where Proposition 6.3 was still a conjecture. It found the reduction proved after two corrections, which are in the text: Lemma 4.3(1) is an inequality, not an equality (with a counterexample to the equality), and $`f`$ has to be left out of the sum over the cores outside $`\mathcal K`$. It also asked to state how cores of equal degree are arranged.
- Codex, report ANS-509: the review of Sections 7 to 10 in a note. It found the reductions and the case distinctions correct. The note estimated the rounding errors of its double-precision programs by counting operations, and the report found this insufficient as a proof. The certificates in Section 11.1, which closed the gap, are from this report.
- Codex, report ANS-511: the review of the merged proof, of Corollary 1.2 and of the programs in Section 11.2. No change was needed.
- Codex, report ANS-515: the comparison of this English text with the merged proof, including the explanations added in Sections 7 to 9, and a new run of all programs. No error was found.

## References

- [C] AMR-2026-024, *Colonization times: the star is the slowest tree, the slowest graph of diameter two, and the slowest large graph*, version 4, 2026, [papers/colonization-times](../colonization-times/paper.md).
- [KT] L. Kopfová, J. Tkadlec, Colonization times in Moran process on graphs, *PLOS Computational Biology* 21(5) (2025), e1012868; arXiv:2410.09476.
