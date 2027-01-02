# The expansions of 1 do not determine a Cantor real base

2027-01-02 (version 1)

> **Status.** AMR-2027-005, version 1. This report was first published on 2027-01-02 as AMR-2026-433; only its number was changed. Written by AI systems: Anthropic Claude obtained the results and wrote the proofs, the programs and this text. One review was made by a separate Anthropic Claude session ([CLA-006](../../reviews/CLA-006-claude-review-AMR-2027-005.md), a summary; Section 9); it is a system of the same family as the author, so this is not an independent check in the usual sense. **Not peer reviewed. No human has checked any proof, computation or citation.**
>
> **What is known and what is new.** For periodic ("alternate") bases, existence is a theorem of Charlier, Kreczman, Masáková and Pelantová [CKMP] and uniqueness in general is a theorem of Šťovíček and Pelantová [SP]. Both papers say that the non-periodic case is open. We found no earlier statement or proof of Theorems 1–4 for non-periodic bases. Corollary 5 (b) contains the two known theorems with a different proof. Section 8 says what was searched and what could not be read.
>
> **What rests on what.** All theorems have written proofs in the text. The computations of Section 7 are checks; no proof depends on them. Nothing here was formalized in a proof assistant.

## Abstract

A Cantor real base is a sequence of real numbers greater than 1 that are used one after the other as bases of a numeration system. For a periodic sequence it is known that the base is determined by the greedy expansions of 1 in the base and its shifts, and that every list of words satisfying the Parry condition occurs. We study both questions without periodicity. Uniqueness fails in general: there is a one-parameter family of different Cantor real bases, with all elements between 1 and 2, whose shifts all have the same greedy and the same quasi-greedy expansions of 1. In a family of examples we give an exact criterion, which is that of Seidel and Stern for continued fractions. Uniqueness holds among bases that expand uniformly, in particular if for some fixed $`K`$ the first $`K`$ digits of every expansion of 1 have a sum of at least 2; this covers the periodic case and replaces the determinants of the known proof by an averaging argument. Existence always holds for one-sided sequences. For two-sided sequences it can fail, only because the product of the bases to the left may converge.

## 1. Results

**Setting.** Let $`J=\mathbb Z`$ or $`J=\{0,1,2,\dots\}`$. We consider sequences $`b=(b_\ell)_{\ell\in J}`$ of real numbers with
```math
b_\ell>1\ (\ell\in J),\qquad \prod_{\ell\ge0}b_\ell=\infty. \qquad\text{(1)}
```
For $`J=\{0,1,\dots\}`$ these are the Cantor real bases of [CC] and [SP]. For $`J=\mathbb Z`$ the definition of [CKMP] also requires
```math
\prod_{\ell<0}b_\ell=\infty. \qquad\text{(2)}
```
We say *two-sided Cantor real base* if $`J=\mathbb Z`$ and both (1) and (2) hold. (The elements are numbered in the opposite direction in [CKMP]: $`b_\ell`$ is $`\beta_{-\ell-1}`$ there.)

A word is a sequence $`w=w_1w_2\cdots`$ of non-negative integers, $`w^{(j)}=w_{j+1}w_{j+2}\cdots`$, and words are compared lexicographically. We write $`0^\omega`$ for $`000\cdots`$ and say that $`w`$ is *finite* if it ends in $`0^\omega`$. For $`\ell\in J`$ the *greedy expansion of 1* at $`\ell`$ is the greatest word $`t_\ell`$ with
```math
\sum_{j\ge1}\frac{t_{\ell,j}}{b_\ell b_{\ell+1}\cdots b_{\ell+j-1}}=1,
```
and the *quasi-greedy expansion* $`d_\ell`$ is the greatest word with this property that is not finite. They are the expansions $`\mathbf t_{-\ell}`$, $`\mathbf d_{-\ell}`$ of [CKMP].

**Theorem 1.** There is a family $`(b^\lambda)_{\lambda\in[0,1]}`$ of pairwise different two-sided Cantor real bases with all elements in $`(1,2)`$ such that for every $`\ell\in\mathbb Z`$ neither the greedy expansion $`t_\ell`$ nor the quasi-greedy expansion $`d_\ell`$ of 1 depends on $`\lambda`$.

An explicit list of expansions is the following. Let $`N_k=(4^k-1)/3`$, so $`N_0=0,N_1=1,N_2=5,N_3=21,\dots`$. For $`N_k\le\ell<N_{k+1}`$ let
```math
t_\ell=1\,0^{N_{k+2}-\ell-2}\,1\,0^\omega,
```
and $`t_\ell=110^\omega`$ for $`\ell<0`$. The two ends of the family have $`b_0=1.249027252139\ldots`$ and $`b_0=1.764924505544\ldots`$.

This is the case $`L_k=4^k`$ of the next theorem. Let $`L_0,L_1,\dots`$ be positive integers, $`N_0=0`$, $`N_{k+1}=N_k+L_k`$, and let $`A(L)`$ be the list of words $`t_\ell`$ given by the same formulas. Put
```math
c_{2j}=\prod_{i=0}^{j-1}\frac{L_{2i}}{L_{2i+1}},\qquad c_{2j+1}=\frac1{L_0}\prod_{i=1}^{j}\frac{L_{2i-1}}{L_{2i}}\qquad(j\ge0).
```

**Theorem 2.** There is always a two-sided Cantor real base with the greedy expansions $`A(L)`$. It is unique if and only if $`\sum_kc_k=\infty`$. If $`\sum_kc_k<\infty`$, the set of these bases is a one-parameter family as in Theorem 1.

For a positive statement we call $`b`$ *uniformly expanding* if there are $`K\ge1`$ and $`q>1`$ with $`b_\ell b_{\ell+1}\cdots b_{\ell+K-1}\ge q`$ for all $`\ell\ge0`$. For example, this holds if $`\inf_\ell b_\ell>1`$.

**Theorem 3.** Let $`b,b'`$ be sequences with (1) over the same $`J`$, both uniformly expanding. If $`t_\ell=t'_\ell`$ for all $`\ell\in J`$, or $`d_\ell=d'_\ell`$ for all $`\ell\in J`$, then $`b=b'`$.

Now let a list $`A=(a_\ell)_{\ell\in J}`$ of words be given. The *Parry condition* (P) is, as in [CKMP, Theorem 19],

* (P0) $`a_\ell>10^\omega`$ for all $`\ell`$;
* (P1) for all $`\ell`$ and $`j\ge1`$: $`a_\ell^{(j)}<a_{\ell+j}`$ if $`a_\ell`$ is finite, and $`a_\ell^{(j)}\le a_{\ell+j}`$ if it is not.

We say that $`b`$ *realizes* $`A`$ if $`t_\ell=a_\ell`$ for every $`\ell`$ with $`a_\ell`$ finite and $`d_\ell=a_\ell`$ for every other $`\ell`$. Every list that is realized by some $`b`$ satisfies (P). For two-sided Cantor real bases this follows from [CKMP, Corollary 3]: there $`t_\ell^{(j)}<d_{\ell+j}`$ and $`d_\ell^{(j)}\le d_{\ell+j}`$, and clearly $`d_{\ell+j}\le t_{\ell+j}`$. In general one may change the elements $`b_\ell`$ with $`\ell<m`$ to 2 (or add them) for any given $`m`$; this does not change the expansions at the positions $`\ge m`$.

**Theorem 4.** (a) For every list $`A`$ with (P) there is a sequence $`b`$ with (1) that realizes $`A`$. So for one-sided Cantor real bases, (P) is necessary and sufficient.

(b) For $`J=\mathbb Z`$ there is a list with (P) that is realized by exactly one $`b`$ with (1), and this $`b`$ does not satisfy (2). So not every list with (P) is realized by a two-sided Cantor real base. An example is $`a_\ell=20^\omega`$ for $`\ell\ge0`$ and $`a_{-n}=1\,0^{2n-1}\,1\,0^\omega`$ for $`n\ge1`$.

**Corollary 5.** Let $`A`$ satisfy (P).

(a) If there is a $`K`$ with $`a_{\ell,1}+\dots+a_{\ell,K}\ge2`$ for all $`\ell\in J`$, then exactly one $`b`$ with (1) realizes $`A`$, and for $`J=\mathbb Z`$ it also satisfies (2).

(b) If $`A`$ is periodic, $`a_{\ell+p}=a_\ell`$, then exactly one Cantor real base realizes $`A`$, and it is periodic with period $`p`$.

Part (b) contains the existence part of [CKMP, Theorem 19] and [SP, Theorem 22]. The latter says that two bases of period $`p`$ with the same quasi-greedy expansions are equal; here the second base need not be periodic.

**Idea.** In terms of $`x_\ell=1/(b_0\cdots b_{\ell-1})`$ the conditions are linear: $`x_\ell=\sum_ja_{\ell,j}x_{\ell+j}`$. So the bases that realize a list are the normalized positive solutions of an infinite linear system, and there is no reason for the solution to be unique. Dividing by a fixed solution turns the system into the equation for harmonic functions of a Markov chain on $`J`$ that only jumps to the right. Theorem 3 says that such a function is constant if the jumps are not too long; in Theorem 1 the chain has two different ways to go to infinity.

## 2. Reformulation

To $`b`$ with (1) we attach $`x=(x_\ell)_{\ell\in J}`$ with $`x_0=1`$ and $`b_\ell=x_\ell/x_{\ell+1}`$. Then (1) says that $`x`$ is strictly decreasing with $`x_\ell\to0`$ for $`\ell\to\infty`$, and (2) says that $`x_\ell\to\infty`$ for $`\ell\to-\infty`$. A word $`w`$ has the value 1 at $`\ell`$ if and only if $`\sum_jw_jx_{\ell+j}=x_\ell`$. For a list $`A`$ we consider the system
```math
x_\ell=\sum_{j\ge1}a_{\ell,j}\,x_{\ell+j}\qquad(\ell\in J). \qquad\text{(S)}
```

**Lemma 1.** Let $`A`$ satisfy (P).

(i) Let $`M\in J`$ and let $`y_s\ge0`$ ($`s\in J`$, $`s\le M`$) satisfy $`y_s\ge\sum_{j=1}^{M-s}a_{s,j}y_{s+j}`$ for $`s<M`$. If $`s\le M`$ and $`w`$ is a word with $`w^{(j)}\le a_{s+j}`$ for all $`j\ge0`$, then $`\sum_{j=1}^{M-s}w_jy_{s+j}\le y_s`$.

(ii) If $`x`$ is a positive solution of (S), then $`\sum_{j>i}a_{\ell,j}x_{\ell+j}\le x_{\ell+i}`$ for all $`\ell\in J`$, $`i\ge1`$. The inequality is strict if $`a_\ell`$ is finite.

*Proof.* (i) We use induction on $`M-s`$. For $`s=M`$ the sum is empty. Let $`s<M`$. If $`w`$ and $`a_s`$ agree in the first $`M-s`$ digits, the claim is the hypothesis on $`y_s`$. Otherwise let $`r\le M-s`$ be the first position where they differ. Then $`w_r\le a_{s,r}-1`$, and by induction, applied to $`w^{(r)}`$ at $`s+r`$,
```math
\sum_{j=1}^{M-s}w_jy_{s+j}\le\sum_{j<{}r}a_{s,j}y_{s+j}+(a_{s,r}-1)y_{s+r}+y_{s+r}\le y_s .
```

(ii) Apply (i) to $`x`$, $`w=a_\ell^{(i)}`$, $`s=\ell+i`$ and let $`M\to\infty`$; the hypothesis on $`w`$ is (P1). Now let $`a_\ell`$ be finite with last nonzero digit at position $`e`$. We show strictness by induction on $`e-i`$. For $`i\ge e`$ the sum is 0. Let $`i<e`$ and $`s=\ell+i`$. By (P1) $`a_\ell^{(i)}<a_s`$; let $`r`$ be the first position where they differ. Then $`a_{\ell,i+r}\le a_{s,r}-1`$, and by induction
```math
\sum_{j>i}a_{\ell,j}x_{\ell+j}<\sum_{j<{}r}a_{s,j}x_{s+j}+(a_{s,r}-1)x_{s+r}+x_{s+r}\le x_s.
```
∎

**Lemma 2.** Let $`A`$ satisfy (P). Then $`b\mapsto x`$ is a bijection from the set of sequences with (1) that realize $`A`$ onto the set of positive solutions of (S) with $`x_0=1`$.

*Proof.* If $`b`$ realizes $`A`$, then $`x`$ is a positive solution. Conversely let $`x`$ be a positive solution with $`x_0=1`$. By (P0) the first digit of $`a_\ell`$ is at least 1 and the sum of all digits is at least 2 (possibly infinite). So $`x_\ell>x_{\ell+1}`$. Let $`c=\lim_{\ell\to\infty}x_\ell`$. Then $`x_\ell\ge2c`$ for all $`\ell`$ by (S), hence $`c\ge2c`$ and $`c=0`$. So $`b_\ell=x_\ell/x_{\ell+1}`$ satisfies (1). It remains to show that $`b`$ realizes $`A`$. By (S), $`a_\ell`$ has the value 1 at $`\ell`$. Let $`u>a_\ell`$ and let $`r`$ be the first position where they differ, so $`u_r\ge a_{\ell,r}+1`$. By Lemma 1 (ii)
```math
\sum_ju_jx_{\ell+j}\ \ge\ \sum_{j\le r}a_{\ell,j}x_{\ell+j}+x_{\ell+r}+\sum_{j>r}u_jx_{\ell+j}\ \ge\ x_\ell+\sum_{j>r}u_jx_{\ell+j}.
```
If $`a_\ell`$ is finite, the last inequality is strict, so $`u`$ does not have the value 1, and $`a_\ell=t_\ell`$. If $`a_\ell`$ is not finite and $`u`$ is not finite, the right side is greater than $`x_\ell`$, so again $`u`$ does not have the value 1, and $`a_\ell=d_\ell`$. ∎

(For lists of words that are all finite or all not finite, the second half of this proof is [CKMP, Corollaries 6 and 7].)

**Lemma 3.** If $`b,b'`$ satisfy (1) and $`t_\ell=t'_\ell`$ for all $`\ell\in J`$, then $`d_\ell=d'_\ell`$ for all $`\ell\in J`$.

*Proof.* If $`t_\ell`$ is not finite, then $`d_\ell=t_\ell`$. If its last nonzero digit is at position $`e`$, then $`d_\ell=t_{\ell,1}\cdots t_{\ell,e-1}(t_{\ell,e}-1)d_{\ell+e}`$ [CKMP, Section 2]. By repeated use of these rules, the words $`t_\ell`$ determine all digits of the words $`d_\ell`$. ∎

## 3. Proof of Theorems 1 and 2

*The list and the system.* The list $`A(L)`$ satisfies (P): (P0) is clear, and a proper suffix of one of the words is $`10^\omega`$, or it is $`0^\omega`$, or it begins with 0, so it is smaller than every word of the list. By Lemma 2 the sequences $`b`$ with (1) and greedy expansions $`A(L)`$ correspond to the positive solutions of
```math
x_\ell=x_{\ell+1}+x_{N_{k+2}}\quad(N_k\le\ell<{}N_{k+1}),\qquad x_\ell=x_{\ell+1}+x_{\ell+2}\quad(\ell<0),\qquad x_0=1. \qquad\text{(3)}
```
Put $`y_k=x_{N_k}`$. Adding the first equations over one block gives
```math
y_k=y_{k+1}+L_k\,y_{k+2}\qquad(k\ge0). \qquad\text{(4)}
```
Conversely a positive solution $`y`$ of (4) with $`y_0=1`$ gives exactly one solution of (3), namely $`x_\ell=y_{k+1}+(N_{k+1}-\ell)y_{k+2}`$ for $`N_k\le\ell\le N_{k+1}`$ and the values for $`\ell<0`$ from the second equation. So the bases correspond to the positive solutions of (4) with $`y_0=1`$. All of them have $`b_\ell\in(1,2)`$: in (3) the last term is smaller than $`x_{\ell+1}`$, because $`N_{k+2}>N_{k+1}\ge\ell+1`$ and $`x`$ is strictly decreasing. They also satisfy (2), since $`x_\ell\ge2x_{\ell+2}`$ for $`\ell<0`$.

*Scaling.* Let $`s_0=s_1=1`$, $`s_{k+2}=s_k/L_k`$. Then $`s_{k+1}/s_k=c_k`$. With $`y_k=s_kz_k`$, (4) becomes
```math
z_k=c_kz_{k+1}+z_{k+2}\qquad(k\ge0). \qquad\text{(5)}
```
Let $`z`$ be a positive solution. Then $`z_{k+2}<z_k`$, so the limits $`\alpha=\lim_jz_{2j}`$ and $`\beta=\lim_jz_{2j+1}`$ exist and are $`\ge0`$.

*The case $`\sum c_k<\infty`$.* We claim that for all $`\alpha,\beta\ge0`$, not both 0, there is exactly one solution of (5) with these limits, that it is positive, and that it depends linearly on $`(\alpha,\beta)`$. For $`n\ge0`$ let $`z^{n}`$ be the solution of (5) for $`k<n`$ with $`\{z^n_n,z^n_{n+1}\}=\{\alpha,\beta\}`$, where $`\alpha`$ stands at the even and $`\beta`$ at the odd index. Put $`\gamma=\max(\alpha,\beta)`$. By backward induction
```math
\max(z^n_k,z^n_{k+1})\le\gamma\prod_{i=k}^{n-1}(1+c_i)\le C\gamma,\qquad C=\prod_{i\ge0}(1+c_i)<\infty .
```
The difference $`z^{n+1}-z^n`$ solves (5) for $`k<n`$. At the two indices $`n,n+1`$ its values are $`c_nz^{n+1}_{n+1}\in[0,c_n\gamma]`$ and 0, because $`z^{n+1}_n=c_nz^{n+1}_{n+1}+z^{n+1}_{n+2}`$ and $`z^{n+1}_{n+2}=z^n_n`$. So $`0\le z^{n+1}_k-z^n_k\le C\gamma c_n`$, and $`z_k=\lim_nz^n_k`$ exists, solves (5) and is linear in $`(\alpha,\beta)`$. Summing over $`n`$ from $`n_0`$ and using $`z^{n}_k\in\{\alpha,\beta\}`$ for $`k\in\{n,n+1\}`$, we get $`|z_{k}-z^{k}_{k}|\le C\gamma\sum_{n\ge k}c_n\to0`$, so $`z`$ has the limits $`\alpha,\beta`$. We have $`z_k\ge z^n_k>0`$ for $`k<n-1`$, since $`c_i>0`$ and $`\alpha,\beta`$ are not both 0. Uniqueness: if $`u`$ is the difference of two solutions with the same limits, then $`u_k\to0`$, and for $`k<n`$ as above $`|u_k|\le C\max(|u_n|,|u_{n+1}|)\to0`$ for $`n\to\infty`$.

The last argument, applied to $`z`$ and the zero solution, shows that no positive solution has $`\alpha=\beta=0`$. So the positive solutions of (5) form a two-dimensional cone with two different extreme rays $`(\alpha,\beta)=(1,0)`$ and $`(0,1)`$. Let $`y^{(1)},y^{(0)}`$ be the corresponding solutions of (4) with $`y_0=1`$. The normalized positive solutions are exactly $`\lambda y^{(1)}+(1-\lambda)y^{(0)}`$, $`\lambda\in[0,1]`$, and they are different for different $`\lambda`$. A sequence $`b`$ determines its $`x`$, so the bases are different. By Lemma 2 they have the same greedy expansions, and by Lemma 3 the same quasi-greedy expansions.

*The case $`\sum c_k=\infty`$.* Let $`z`$ be a positive solution of (5). If $`\alpha`$ and $`\beta`$ were both positive, then $`z_k\ge\min(\alpha,\beta)>0`$ for all $`k`$ and
```math
\min(\alpha,\beta)\sum_{k\le n}c_k\le\sum_{k\le n}c_kz_{k+1}=\sum_{k\le n}(z_k-z_{k+2})\le z_0+z_1,
```
a contradiction. So $`\alpha\beta=0`$ and hence $`z_kz_{k+1}\to0`$. Let $`z'`$ be a second positive solution. Then $`z+z'`$ is a positive solution too, so $`(z_k+z'_k)(z_{k+1}+z'_{k+1})\to0`$, and $`W_k=z_kz'_{k+1}-z_{k+1}z'_k\to0`$. By (5) $`W_k=z_{k+2}z'_{k+1}-z_{k+1}z'_{k+2}=-W_{k+1}`$. So $`|W_k|`$ is constant, $`W_k=0`$ for all $`k`$, and $`z,z'`$ are proportional. So (4) has at most one positive solution with $`y_0=1`$.

*Existence.* In the first case we have found solutions. In the second case existence follows from Theorem 4 (a), proved in Section 5 without use of this section. This proves Theorem 2.

*Theorem 1.* For $`L_k=4^k`$ we have $`c_{2j}=c_{2j+1}=4^{-j}`$ and $`\sum_kc_k=8/3`$. ∎

**Remark 1.** For a positive solution of (4), $`\rho_k=y_k/y_{k+1}`$ satisfies $`\rho_k=1+L_k/\rho_{k+1}`$. So $`b_0`$ is, for $`L_0=1`$, a value of the formal continued fraction
```math
1+\cfrac{L_0}{1+\cfrac{L_1}{1+\cfrac{L_2}{1+\cdots}}},
```
which is equivalent to $`c_0+1/(c_1+1/(c_2+\cdots))`$. By the theorem of Seidel and Stern [LW] it converges if and only if $`\sum c_k=\infty`$. If it diverges, its convergents of even and of odd order have two different limits. These are the two ends of the family of Theorem 1.

**Remark 2.** In $`A(L)`$ the second digit 1 of $`t_\ell`$ stands at a distance of at most $`L_k+L_{k+1}`$ for $`\ell`$ in block $`k`$. Take $`L_k=(k+1)^a`$ with an integer $`a\ge1`$. Then $`c_{2j}`$ and $`c_{2j+1}`$ are of the order $`j^{-a/2}`$, so the base is unique for $`a=1,2`$ and not unique for $`a\ge3`$. For $`a=3`$ the distance is $`O(\ell^{3/4})`$. With $`L_k=\lceil(k+1)^a\rceil`$ and real $`a>2`$ one gets $`O(\ell^{\theta})`$ for every $`\theta>2/3`$. By Corollary 5 (a) uniqueness holds if the distance is bounded. We do not know whether uniqueness can fail when it tends to infinity arbitrarily slowly.

## 4. Proof of Theorem 3

By Lemma 3 we may assume that $`d_\ell=d'_\ell`$ for all $`\ell`$. Let $`A`$ be this list; it satisfies (P) and both sequences realize it. Let $`x,x'`$ be the solutions of (S) that belong to $`b,b'`$, and $`h=x+x'`$. This is a positive solution of (S). If $`x_\ell\ge qx_{\ell+K}`$ and $`x'_\ell\ge q'x'_{\ell+K'}`$ for all $`\ell\ge0`$, then, as $`x`$ and $`x'`$ are decreasing, $`h_\ell\ge q_0h_{\ell+K_0}`$ with $`K_0=KK'`$ and $`q_0=\min(q,q')>1`$. Hence
```math
h_\ell\ge q_0^{\lfloor m/K_0\rfloor}h_{\ell+m}\qquad(\ell,m\ge0). \qquad\text{(6)}
```

For $`\ell\ge0`$ let $`r_\ell=x_\ell/h_\ell\in(0,1)`$ and $`p(\ell,j)=a_{\ell,j}h_{\ell+j}/h_\ell`$. Then
```math
\sum_{j\ge1}p(\ell,j)=1,\qquad r_\ell=\sum_{j\ge1}p(\ell,j)\,r_{\ell+j}. \qquad\text{(7)}
```
From Lemma 1 (ii) for $`h`$ we get two estimates:
```math
\sum_{j>i}p(\ell,j)\le\frac{h_{\ell+i}}{h_\ell}\quad(i\ge1),\qquad p(\ell,1)\ge\tfrac12. \qquad\text{(8)}
```
For the second one, the case $`i=1`$ gives $`h_\ell\le(a_{\ell,1}+1)h_{\ell+1}`$, so $`p(\ell,1)\ge a_{\ell,1}/(a_{\ell,1}+1)\ge1/2`$.

Let $`I=\inf_{\ell\ge0}r_\ell`$. By (7) $`r_\ell\ge\inf_{s>\ell}r_s`$, so $`\inf_{s\ge\ell}r_s=I`$ for every $`\ell`$.

*Long stretches near the infimum.* Let $`n\ge1`$ and $`\eta>0`$. For every $`\ell_0`$ there is an $`i\ge\ell_0`$ with $`r_s\le I+\eta`$ for $`i\le s\le i+n`$. Indeed, choose $`i\ge\ell_0`$ with $`r_i\le I+2^{-n}\eta`$. If $`r_s\le I+\varepsilon`$, then by (7) $`I+\varepsilon\ge p(s,1)r_{s+1}+(1-p(s,1))I`$, so $`r_{s+1}\le I+2\varepsilon`$ by (8).

*Such a stretch is hardly ever jumped over.* We claim that for $`0\le\ell\le i`$
```math
r_\ell\le I+\eta+\sum_{s=\ell}^{i-1}\frac{h_{i+n}}{h_s}.
```
This is true for $`\ell=i`$. Let $`\ell<i`$, and let $`R`$ be the bound for $`\ell+1`$. By induction $`r_s\le R`$ for $`\ell<s\le i+n`$. In (7) the terms with $`\ell+j\le i+n`$ contribute at most $`R`$, and the others at most $`\sum_{j>i+n-\ell}p(\ell,j)\le h_{i+n}/h_\ell`$ by (8), as $`r\le1`$. This proves the claim.

By (6) the sum is at most $`\delta_n=\sum_{m>n}q_0^{-\lfloor m/K_0\rfloor}`$, which does not depend on $`\ell,i`$ and tends to 0. Since $`i`$ can be chosen beyond any given $`\ell`$, we get $`r_\ell\le I+\eta+\delta_n`$ for all $`\ell\ge0`$, $`\eta>0`$, $`n\ge1`$. So $`r_\ell=I`$ for all $`\ell\ge0`$. Since $`x_0=x'_0=1`$, $`I=1/2`$ and $`x_\ell=x'_\ell`$ for $`\ell\ge0`$. For $`\ell<0`$, (S) determines $`x_\ell`$ from the values to the right. So $`x=x'`$ and $`b=b'`$. ∎

## 5. Proof of Theorem 4

(a) For $`M\ge1`$ define $`g_M=1`$ and $`g_\ell=\sum_{j=1}^{M-\ell}a_{\ell,j}g_{\ell+j}`$ for $`\ell\in J`$, $`\ell<M`$. By (P0) $`g_\ell\ge g_{\ell+1}>0`$. Put $`x^M_\ell=g_\ell/g_0`$. Lemma 1 (i) with $`w=a_\ell^{(i)}`$ and $`s=\ell+i`$ gives
```math
0\le x^M_\ell-\sum_{j=1}^{i}a_{\ell,j}x^M_{\ell+j}\le x^M_{\ell+i}\qquad(i\ge1,\ \ell+i\le M). \qquad\text{(9)}
```
We have $`x^M_\ell\le1`$ for $`\ell\ge0`$, and (9) with $`i=1`$ bounds $`x^M_\ell`$ for each $`\ell<0`$ independently of $`M`$. So for a sequence of values $`M\to\infty`$ all limits $`x_\ell=\lim x^M_\ell`$ exist. They satisfy $`x_0=1`$, $`x_\ell\ge x_{\ell+1}`$ and
```math
0\le x_\ell-\sum_{j=1}^{i}a_{\ell,j}x_{\ell+j}\le x_{\ell+i}\qquad(\ell\in J,\ i\ge1). \qquad\text{(10)}
```
For $`i=1`$ this gives $`x_{\ell+1}\ge x_\ell/(a_{\ell,1}+1)`$, so all $`x_\ell`$ are positive. Let $`c=\lim_{\ell\to\infty}x_\ell`$. By (P0) the digits of $`a_\ell`$ have a sum of at least 2, so (10) with large $`i`$ gives $`x_\ell\ge2c`$ for all $`\ell`$. Hence $`c=0`$. Now $`i\to\infty`$ in (10) gives (S), and Lemma 2 gives $`b`$. The necessity of (P) was explained in Section 1.

(b) The list satisfies (P): the proper suffixes of its words are $`0^\omega`$, $`10^\omega`$ or begin with 0. Let $`x`$ be a positive solution of (S) with $`x_0=1`$. Then $`x_\ell=2x_{\ell+1}`$ for $`\ell\ge0`$, so $`x_\ell=2^{-\ell}`$. For $`n\ge1`$ the second digit 1 of $`a_{-n}`$ stands at the position $`2n+1`$, so
```math
x_{-n}=x_{-n+1}+x_{n+1}=x_{-n+1}+2^{-n-1}.
```
So the solution is unique and $`x_{-n}=3/2-2^{-n-1}<3/2`$. This means $`\prod_{\ell<0}b_\ell=3/2`$, and (2) fails. ∎

**Remark 3.** The list in (b) contains the words $`t_\ell`$. If one prefers a list of quasi-greedy expansions, as in the definition of the Parry condition in [SP], one can take the words $`d_\ell`$ that belong to the same $`b`$. A base that realizes them has the same $`x_\ell`$: $`d_\ell=1^\omega`$ for $`\ell\ge0`$ gives $`x_\ell=2x_{\ell+1}`$, and for $`n\ge1`$, $`d_{-n}=1\,0^{2n}\,1^\omega`$ gives $`x_{-n}=x_{-n+1}+\sum_{s\ge n+2}x_s=x_{-n+1}+2^{-n-1}`$.

## 6. Proof of Corollary 5

(a) By Theorem 4 (a) there is a $`b`$ with (1) that realizes $`A`$. Let $`x`$ belong to any such $`b`$. Since $`x`$ is decreasing, (S) gives $`x_\ell\ge(a_{\ell,1}+\dots+a_{\ell,K})x_{\ell+K}\ge2x_{\ell+K}`$ for all $`\ell\in J`$. So $`b`$ is uniformly expanding, and $`x_\ell\to\infty`$ for $`\ell\to-\infty`$ if $`J=\mathbb Z`$. If $`b`$ and $`b'`$ both realize $`A`$, then $`x`$ and $`x'`$ solve the same system (S), and the proof of Theorem 3 from the definition of $`h`$ on applies to the list $`A`$. So $`b=b'`$.

(b) The sum of all digits of $`a_\ell`$ is at least 2 by (P0), so for each $`\ell`$ some number of first digits has a sum of at least 2. By periodicity one $`K`$ works for all $`\ell`$. Let $`b`$ be the unique sequence of (a). The shifted sequence $`(b_{\ell+p})`$ satisfies (1) and realizes the same list, so it is equal to $`b`$. ∎

## 7. Computations

The programs use the Python standard library and exact rational arithmetic, except where floating-point numbers are mentioned.

`programs/example.py` treats Theorems 1 and 2. For $`L_k=4^k`$ it computes $`c_k`$ and the two values of $`b_0`$, and for four solutions of the family it runs the greedy algorithm at the positions $`0\le\ell<341`$ and finds the prescribed expansions. (The solutions are cut off at block 40; the equations at these positions hold exactly.) It also tabulates, with floating-point numbers, how well $`x_{N_1}/x_0`$ is determined by the first $`n`$ blocks: for $`L_k=1,k+1,(k+1)^2`$ the range shrinks to 0, in the last case only like $`1/n`$; for $`(k+1)^3`$ and $`4^k`$ it does not.

`programs/lists.py` generates 240 random non-periodic lists of finite words with (P) and checks the inequality of Lemma 1 for the truncated solutions, the greedy expansions of 1, and that the base is numerically determined, as in Corollary 5 (a). For 100 random periodic lists with $`p\le4`$ it finds a base that is periodic up to $`10^{-12}`$, as in Corollary 5 (b). It also checks the example of Theorem 4 (b).

`run_checks.sh` runs both programs in a few seconds and compares with `output/`. The programs test finite parts of infinite objects and do not replace the proofs. They do not test words that are not finite, quasi-greedy expansions, or the positions $`\ell<0`$ of Theorem 1; the reviewer's own programs, which are not included here, did this in part (Section 9).

## 8. Prior work and searches

* [CKMP] asks the question. In its Section 8 (1) it says: "In the case of non-alternate bases, both the existence and uniqueness proofs are missing." We read this, the introduction and the definition of the base on the arXiv page (version 2 of 19 August 2026), and the other statements that we cite (Corollary 3, Section 2, Corollaries 6 and 7, Theorem 19) through an automatic summary.
* [SP] proves uniqueness for alternate bases by showing that Jacobian matrices with "cyclically monotone rows" have positive determinant. Its Section 5 says that the question "has not been addressed yet in the case of non-periodic bases". We read the abstract, the introduction, Theorem 22 and Section 5 on the arXiv page (version 2 of 17 December 2026), not the proofs.
* [CKMP] uses a theorem of Furstenberg on products of non-negative matrices for existence. Uniqueness theorems of this kind, for positive harmonic functions or invariant measures under a condition of uniform positivity, are classical, and so is their failure without it. We do not claim that the method of Section 4 is new, only its application.

On 2027-01-02 we searched the web for the statements in several wordings (also for non-uniqueness, multiple bases, invariant measures and the titles of both papers) and GitHub code. We found no statement or proof for non-periodic bases. The search pages of arXiv and Zenodo could not be read by our tools, and lists of citing papers were not consulted. The proofs are short, so an independent proof may exist that we did not find.

## 9. Review

One separate Anthropic Claude session reviewed the first draft on 2027-01-02 ([CLA-006](../../reviews/CLA-006-claude-review-AMR-2027-005.md), a summary). It had no access to the session that wrote the proofs or to the web, and was told that the draft might be wrong. So the statements about the literature were not checked by it.

It went through every proof line by line and found no error in a theorem, lemma, corollary or remark. Before it read our programs it wrote its own. For Theorem 1 these confirmed the greedy expansions at $`-12\le\ell<85`$ and the quasi-greedy digits up to position 1365 at $`-12\le\ell<21`$ for four solutions, and, with error bounds from Section 3, the two different values of $`b_0`$. They compared the criterion of Theorem 2 with the numerical behaviour for ten sequences $`L`$, among them irregular ones, and checked Lemmas 1 and 2 on 1500 random lists with finite and eventually periodic words, and Theorem 4 (b) with Remark 3 for $`n\le60`$.

It reported one missing sentence in Section 3 (that the limits are not both 0), a gap in the citation for the necessity of (P) for mixed lists, and points of wording and description. These were corrected. The corrected text was not reviewed again. No human has checked anything.

## References

* [CC] É. Charlier, C. Cisternino, Expansions in Cantor real bases, Monatsh. Math. 195 (2021) 585–610, arXiv:2102.07722.
* [CKMP] É. Charlier, S. Kreczman, Z. Masáková, E. Pelantová, Parry condition, existence and uniqueness of alternate bases, arXiv:2603.17819v2 (2026).
* [LW] L. Lorentzen, H. Waadeland, Continued fractions with applications, North-Holland, 1992.
* [SP] P. Šťovíček, E. Pelantová, Matrices with cyclically monotone rows and periodic Cantor numeration systems, arXiv:2604.22344v2 (2026).

[CC] and [LW] were not opened; they are cited through the other papers and from memory. No proof depends on [LW].

## Changes

- Version 1 (2027-01-02): first version.
