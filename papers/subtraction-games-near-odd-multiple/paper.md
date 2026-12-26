# Subtraction games {a, b, c} with b near an odd multiple of a: explicit preperiods for large c

2026-12-24 (version 2)
Rendering note: all formulas are displayed correctly only in the [version on the site](https://jacksundaynature.github.io/discrete/papers/subtraction-games-near-odd-multiple/).
> **Status.** AMR-2026-046. Written by an AI system (Anthropic Claude), and reviewed by another AI system (OpenAI Codex). Report ANS-546 was about an earlier note in Japanese with Theorem 1, except its case $`c\equiv0`$; it found the theorem proved after a correction of the range of Lemma 3 (Lemma 1 of that note). Report ANS-553 was about this English text; it found every mathematical point that it was asked about proved, including the case $`c\equiv0`$ of Theorem 1 for every $`\delta`$, and asked for no change. It does not discuss the proofs of Propositions 2 and 3 in Section 9; for $`\delta=1`$ an earlier version of them was reviewed in report ANS-536. **ANS-553 did not run the programs again**: the attempt stopped before any program had started. After it only this status note, a sentence in Section 10 and one in Section 13 were changed here; these changes **have not been reviewed**. Version 2 only adds a sentence at the end of Section 1 and a reference to the sequel AMR-2026-048; this was not reviewed. Nothing here is checked in Lean. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed; Section 11 says what was read and searched, and which parts are known.

## Abstract

Let $`b=(2N-1)a\pm\delta`$ with $`N\ge2`$ and $`1\le\delta\lt a`$. We consider the subtraction game with the moves $`a,b,c`$ for large $`c`$. For about a proportion $`\frac12(1-\frac{\delta-1}a)`$ of the residues of $`c`$ modulo $`a+b`$ we prove that the least period of the Grundy sequence is $`a+c`$, and we give the least preperiod explicitly. It is $`T(b+c)`$ plus a term that does not depend on $`c`$, where the integer $`T`$ is about $`N`$ times the distance of the residue from an odd multiple of $`a`$, divided by $`\delta`$. There are two exceptional formulas, both for $`T=1`$. For $`\delta=1`$, together with known results on pure periodicity, this gives the least period and the least preperiod for every residue. The proof is by hand: it follows the change of an explicit word from one block of length $`a+c`$ to the next.

## 1 Results

The Grundy sequence of the moves $`a,b,c`$ is $`g(n)=\mathop{\mathrm{mex}}\nolimits\lbrace g(n-a),g(n-b),g(n-c)\rbrace`$ for $`n\ge0`$, where terms with a negative argument are left out. Let $`\ell`$ be its least preperiod and $`p`$ its least period. Throughout,

```math
a\ge2,\quad N\ge2,\quad \sigma=\pm1,\quad 1\le\delta\lt a,\quad b=(2N-1)a+\sigma\delta,\quad h=a+b=2Na+\sigma\delta,\quad q=b-a .
```

We do not assume that $`a`$ and $`\delta`$ are coprime. For $`\sigma`$, $`N`$, $`\delta`$ and an integer $`0\le I\le N-1`$ write

```math
c\equiv r\pmod h,\qquad r=(2I+1)a+\sigma e. \qquad\text{(1)}
```

We assume one of the following.

- **(C)** $`\delta\le e\le a`$ and $`r\ne b`$. The last condition excludes only $`I=N-1`$, $`e=\delta`$. Here $`0\le r\lt h`$.
- **(Z)** $`\sigma=+1`$, $`I=N-1`$ and $`e=a+\delta`$. Then $`r=h`$, so this is the class $`c\equiv0`$.

Let $`Q=\lceil e/\delta\rceil-1`$ and $`\rho=(Q+1)\delta-e`$, so $`0\le\rho\lt\delta`$ and $`e\equiv-\rho`$ modulo $`\delta`$. Let

```math
T=\begin{cases}NQ+N-2-I,& I\le N-3,\\ \max(0,\,NQ-1),& I\ge N-2.\end{cases}\qquad\text{(2)}
```

**Theorem 1.** *Assume (C) or (Z), and $`c\ge(T+6)h`$. Then $`p=a+c`$. If $`T=0`$, then $`\ell=0`$. If $`T\ge1`$, then, except in the cases E1 and E2 below,*

```math
\ell=T(b+c)-r+\kappa,
```

| $`\kappa`$ | $`I\le N-3`$ | $`I=N-2`$ | $`I=N-1`$ |
|---|---|---|---|
| $`\sigma=+1`$ | $`-2a-\rho`$ | $`b-3a-\rho`$ | $`b-a-\rho`$ |
| $`\sigma=-1`$ | $`-3a+\delta`$ | $`b-4a+\delta`$ | $`b-2a+\delta`$ |

*The exceptions have $`T=1`$, $`\sigma=-1`$, $`I=0`$ and $`e>a-\delta`$, that is $`r=a-e\lt\delta`$:*

- ***E1**, if $`N\ge3`$ or $`2\delta\le a`$: $`\ell=c+h+\delta-r`$;*
- ***E2**, if $`N=2`$ and $`2\delta>a`$: $`\ell=c+h+a-\delta-r`$.*

We have $`T=0`$ only for $`I=N-2`$, $`e=\delta`$, that is for $`r=b-2a`$. In the case E1, $`T=1`$ means $`N=3`$, $`e=\delta`$, or $`N=2`$, $`\delta\lt e\le2\delta`$. In the case (Z) we have $`Q=\lceil a/\delta\rceil\ge2`$ and $`T\ge3`$. The bound for $`c`$ is what the proof needs; we do not say that it is the best possible.

**Example.** For $`a=3`$, $`b=7`$, $`c=70`$ we have $`N=2`$, $`\sigma=-1`$, $`\delta=2`$, $`I=0`$, $`e=3`$, $`Q=1`$, $`T=1`$. This is E2, and $`\ell=70+10+1-0=81`$, $`p=73`$.

The next two statements are contained in Manabe's classification of the purely periodic three-move games [M, Table 1], at least if $`\gcd(a,b,c)=1`$, and so is the case $`T=0`$ of Theorem 1. We include short proofs.

**Proposition 2.** *If $`c>b`$ and $`c\equiv a`$ or $`c\equiv b`$ modulo $`h`$, then $`\ell=0`$ and $`p=h`$.*

**Proposition 3.** *Let $`\delta=1`$ and $`c\ge b+2h`$. Let $`r\ne a`$ be the residue of $`c`$ in $`[0,h)`$, and assume $`r=2Ia+y`$ with $`1\le y\le a`$ if $`\sigma=+1`$, and $`r=(2I+1)a+y`$ with $`0\le y\lt a`$ if $`\sigma=-1`$, where $`0\le I\le N-1`$. Then $`\ell=0`$ and $`p=b+c`$.*

**Corollary 4.** *Let $`b=(2N-1)a\pm1`$ with $`a,N\ge2`$. Then every residue of $`c`$ modulo $`a+b`$ belongs to exactly one of Theorem 1, Proposition 2 and Proposition 3. So for all large $`c`$ the numbers $`p`$ and $`\ell`$ are given by these statements. In Theorem 1 we have $`Q=e-1`$ and $`\rho=0`$, and the only exception with $`T=1`$ is $`\lbrace2,5,c\rbrace`$ with $`7\mid c`$, where $`\ell=c+8`$.*

*Proof.* For $`\sigma=+1`$ the residues $`1,\dots,h-1`$ are $`2Ia+y`$ and $`(2I+1)a+y`$ with $`1\le y\le a`$. The first ones are $`a`$ and those of Proposition 3, the second ones are those of (C) and $`b`$; the residue $`0`$ is (Z). For $`\sigma=-1`$ the residues $`0,\dots,h-1`$ are $`(2I+1)a-e`$ with $`1\le e\le a`$, which are those of (C) and $`b`$, and $`(2I+1)a+y`$ with $`0\le y\lt a`$, without $`2Na-1=h`$. An exception needs $`e=a`$. By the remark above, $`T=1`$ then gives $`N=3`$, $`a=1`$, or $`N=2`$, $`a=2`$. $`\square`$

For $`\delta\ge2`$ let $`r`$ be the residue in $`[0,h)`$, $`r\ne a,b`$. Theorem 1 and [M, Table 1] leave the following residues open: for $`\sigma=+1`$ those with $`r\bmod2a`$ in $`(0,\delta)`$ or $`(a,a+\delta)`$, and for $`\sigma=-1`$ those with $`r\bmod2a`$ in $`(a-\delta,a)`$ or $`(2a-\delta,2a)`$, and those with $`r>h-\delta`$. For them [M] shows $`\ell>0`$ if $`\gcd(a,b,c)=1`$. For large $`c`$, the least period for the residues with $`r\bmod2a`$ in $`(a,a+\delta)`$ ($`\sigma=+1`$) and in $`(a-\delta,a)`$ ($`\sigma=-1`$, except those with $`r>h-\delta`$) is given in the sequel [II].

## 2 Units and rows

Let $`U=0^a1^a`$ and $`W=0^{a-\delta}2^\delta1^{a-\delta}`$. The *long row* and the *short row* are

```math
\sigma=+1:\ \ 2^\delta U^N\ \text{ and }\ 2^\delta U^{N-1};\qquad\qquad \sigma=-1:\ \ U^{N-1}W\ \text{ and }\ U^{N-2}W .
```

Their lengths are $`h`$ and $`q`$. The Grundy sequence $`g_0`$ of $`\lbrace a,b\rbrace`$ is a sequence of long rows; it is $`U^N2^\delta U^N2^\delta\cdots`$ for $`\sigma=+1`$ and starts with a full row for $`\sigma=-1`$. This is well known, and it can be checked from the rule in the same way as Lemma 2.

For a two-sided infinite word $`w`$ consider the condition

```math
w(m)=\mathop{\mathrm{mex}}\nolimits\lbrace w(m-a),\,w(m-b),\,w(m+a)\rbrace\quad\text{for all }m. \qquad\text{(S)}
```

If $`g`$ is equal to $`w`$ on a long interval and $`w`$ has the period $`a+c`$, then $`w(m+a)=w(m-c)`$, and (S) is the rule for $`g`$.

**Lemma 1.** *Let $`w`$ be a two-sided infinite sequence of units $`2^{m_k}0^a1^a`$ ($`\sigma=+1`$) or $`0^{a-m_k}2^{m_k}1^{a-m_k}`$ ($`\sigma=-1`$) with $`0\le m_k\le\delta`$, and for $`\sigma=-1`$ also $`m_k+m_{k+1}\le a`$. Then (S) holds if and only if $`w(m-b)\ne w(m)`$ for all $`m`$.*

*Proof.* The values $`w(m-a),w(m+a)`$ are $`1`$ or $`2`$ and $`1`$ if $`w(m)=0`$; they are $`0`$ and one of $`0,2`$ if $`w(m)=1`$; and they are $`1`$ and $`0`$ if $`w(m)=2`$. So the mex is $`w(m)`$ if and only if $`w(m-b)\neq w(m)`$. For $`w(m)=2`$ and $`\sigma=-1`$ this uses $`m_k+m_{k+1}\le a`$ for the unit and for both its neighbours. $`\square`$

**Lemma 2.** *Assume $`\sigma=+1`$ or $`N\ge3`$ or $`2\delta\le a`$. Then every two-sided infinite sequence of long and short rows satisfies (S).*

*Proof.* Lemma 1 applies, because for $`N\ge3`$ no two neighbouring units are $`W`$. We number the units of a row by $`0,1,\dots`$, and give the letters of a unit the coordinates $`1,2,\dots`$, starting with the first $`0`$. For $`\sigma=+1`$ the letters $`2^\delta`$ before unit $`0`$ have the coordinates $`1-\delta,\dots,0`$. Let $`m`$ be in unit $`k`$ of the row $`R`$, with coordinate $`y`$, and let $`R'`$ be the row before $`R`$.

*Let $`k\le N-2`$.* Then $`m-q`$ is in unit $`k`$ of $`R'`$ if $`R'`$ is short, and in unit $`k+1`$ if $`R'`$ is long, with the same coordinate $`y`$. So $`m-b`$ has the coordinate $`y-a`$ there. If $`w(m)=0`$, this is one of the last $`a`$ places before that unit, where no $`0`$ occurs. If $`w(m)=1`$, the coordinate is in $`[1,a]`$, where no $`1`$ occurs. If $`w(m)=2`$ and $`\sigma=+1`$, then $`k=0`$; the letter is $`1`$ if $`R'`$ is short and $`0`$ if $`R'`$ is long. If $`w(m)=2`$ and $`\sigma=-1`$, the place is among the last $`\delta`$ places before a unit. These have the letter $`1`$, because the unit before is $`U`$, or it is $`W`$ and $`a-\delta\ge\delta`$.

*Let $`k=N-1`$.* Then $`R`$ is long, and $`m-b`$ has the coordinate $`y-a-\sigma\delta`$ in unit $`0`$ of $`R`$ itself. For $`\sigma=+1`$ and $`w(m)=0`$ this is among the last $`a`$ places of $`R'`$, where the letter is $`1`$; if $`w(m)=1`$ it is in $`[1-\delta,a-\delta]`$, where the letter is $`2`$ or $`0`$. For $`\sigma=-1`$ the unit $`k`$ is $`W`$. If $`w(m)=0`$, the place is among the last $`a-\delta`$ places of $`R'`$, with the letter $`1`$. If $`w(m)`$ is $`2`$ or $`1`$, the coordinate is in $`[1,a]`$, with the letter $`0`$. $`\square`$

For $`\sigma=-1`$, $`N=2`$, $`2\delta>a`$ the lemma is false for two rows $`W`$ in succession. This is the reason for the exception E2.

## 3 The states

We define words $`X_0,X_1,\dots,X_T`$. In Sections 5 to 8 it is shown that $`X_t`$ is the form of $`g`$ near the place $`(t+1)c`$, up to exceptions for $`t=0`$. A word is a function on the integers. The place $`0`$ is the *anchor*. To the left of the anchor there are long rows, with one change described below for $`\sigma=-1`$, $`I=N-1`$. From the anchor on there are short rows with units $`k=0,1,2,\dots`$ that carry *exponents* $`E_k`$, then a tail, then long rows.

**Units.** Unit $`k`$ is *marked* if $`k\equiv0`$ ($`\sigma=+1`$) or $`k\equiv N-2`$ ($`\sigma=-1`$) modulo $`N-1`$. Put $`\mu_k=\delta`$ for marked units and $`\mu_k=0`$ for the others. Coordinate $`y`$ of unit $`k`$ is the place $`B(k)+y-1`$, where

```math
B(k)=2ak+\delta\Bigl(\Bigl\lfloor\frac k{N-1}\Bigr\rfloor+1\Bigr)\ (\sigma=+1),\qquad B(k)=2ak-\delta\Bigl\lfloor\frac k{N-1}\Bigr\rfloor\ (\sigma=-1).
```

Write $`x^-=\min(0,x)`$ and $`G_k=\mu_k+E_k`$. The letters are at the following coordinates, where an interval whose end is smaller than its beginning is empty.

| | $`0`$ | $`1`$ | $`2`$ | $`3`$ |
|---|---|---|---|---|
| $`\sigma=+1`$ | $`[1+E_k,\,a+E_k^-]`$ | $`[a+1+E_k,\,2a+E_k^-]`$ | $`[1-\mu_k+E_{k-1}^-,\,E_k]`$ | $`[a+1,\,a+E_k]`$ |
| $`\sigma=-1`$ | $`[1-E_{k-1}^-,\,a-G_k]`$ | $`[a+1-E_{k-1}^-,\,2a-\mu_k-E_k]`$ | $`[a-G_k+1,\,a-E_{k-1}^-]`$ | $`[2a-\mu_k-E_k+1,\,2a-\mu_k]`$ |

So a unit with exponent $`0`$ after a unit with exponent $`0`$ is $`U`$, or $`2^\delta U`$ or $`W`$ if it is marked. A negative exponent moves the letters $`0^a1^a`$ of the unit by $`|E_k|`$, to the left for $`\sigma=+1`$ and to the right for $`\sigma=-1`$. We use the same numbering for the rows to the left: the last long row before the anchor has the units $`-N,\dots,-1`$ with exponent $`0`$. For $`\sigma=-1`$ the unit $`-1`$ is $`W`$, and it is marked.

**Window and tail.** Let $`Z_t=Z_0+t(N-1)`$. The *window* of $`X_t`$ consists of the $`N-1`$ units $`Z_t+s-1`$, $`1\le s\le N-1`$. Their exponents are the numbers $`e_s=e_s(t)`$ below. A unit $`k\ge0`$ to the left of the window has the exponent $`x^-`$, where $`x`$ is its exponent in the window that contained it, or $`0`$ if there was none. The unit $`K=Z_t+N-1`$ after the window is the *tail*. It has the letters $`0,1,2`$ of a unit with $`E_K=\tau`$, but no $`3`$, and it is cut off:

- for $`\sigma=+1`$ it is only the interval of the letter $`2`$, that is $`[1-\mu_K+E^-_{K-1},\tau]`$;
- for $`\sigma=-1`$ it has the intervals of $`0`$, $`2`$ and $`1`$ with $`\mu_K`$ replaced by $`0`$; its last coordinate is $`2a-\tau`$.

After the tail come the words $`U^i`$ for $`\sigma=+1`$ and $`U^iW`$ for $`\sigma=-1`$, and then long rows. Let $`o\in[0,N-2]`$ be the residue of $`Z_t`$ modulo $`N-1`$, which does not depend on $`t`$, and $`s^{\ast}=N-1-o`$, so $`1\le s^{\ast}\le N-1`$. For a statement $`P`$ let $`[P]`$ be $`1`$ if $`P`$ is true and $`0`$ otherwise. The numbers $`\tau=\tau_t`$, $`i=i_t`$ and $`e_s(t)`$ are

| | $`\tau_t`$ | $`i_t`$ | $`e_s(t)`$ | marked $`s`$ in the window |
|---|---|---|---|---|
| $`\sigma=+1`$ | $`\tau_0-\delta\lfloor t/N\rfloor`$ | $`1+(t\bmod N)`$ | $`\tau+\delta[s\ge i]-\delta[s>s^{\ast}]`$ | $`s^{\ast}+1`$, and $`1`$ if $`o=0`$ |
| $`\sigma=-1`$ | $`\tau_0-\delta\lfloor t/N\rfloor`$ | $`t\bmod N`$ | $`\tau+\delta[s>i]-\delta[s\ge s^{\ast}]`$ | $`s^{\ast}`$ |

with the initial values

| | $`I\le N-3`$ | $`I=N-2`$ | $`I=N-1`$ |
|---|---|---|---|
| $`\sigma=+1`$ | $`Z_0=I+1`$, $`\tau_0=e-\delta`$ | $`Z_0=N-1`$, $`\tau_0=e-2\delta`$ | $`Z_0=0`$, $`\tau_0=e-2\delta`$ |
| $`\sigma=-1`$ | $`Z_0=I`$, $`\tau_0=e-\delta`$ | $`Z_0=N-2`$, $`\tau_0=e-\delta`$ | $`Z_0=-1`$, $`\tau_0=e-\delta`$ |

If $`Z_0=-1`$, the window of $`X_0`$ begins with the last unit $`W`$ of the last long row. So $`s^{\ast}=N-2-I`$ ($`\sigma=+1`$) or $`N-1-I`$ ($`\sigma=-1`$) for $`I\le N-3`$, and for $`I\ge N-2`$ we have $`s^{\ast}=N-1`$ if $`\sigma=+1`$ and $`s^{\ast}=1`$ if $`\sigma=-1`$.

## 4 The exponents

In this section $`T\ge1`$.

**Lemma 3.** *For $`0\le t\le T`$ all $`e_s(t)`$ and $`\tau_t`$ are at least $`-\rho`$, and the only negative value among them is $`-\rho`$. For $`t\lt T`$ some $`e_s(t)`$ is positive. For $`t=T`$ all $`e_s(T)`$ are $`-\rho`$. For $`t=T-1`$ exactly one $`e_s(t)`$ is not $`-\rho`$, and it is $`\delta-\rho`$; here $`s=s^{\ast}`$ if $`\sigma=+1`$, and if $`\sigma=-1`$, then $`s=s^{\ast}-1`$ for $`s^{\ast}\ge2`$ and $`s=N-1`$ for $`s^{\ast}=1`$.*

*Proof.* All these numbers are $`\equiv e\equiv-\rho`$ modulo $`\delta`$, so a number that is at least $`-\rho`$ is $`-\rho`$ or at least $`\delta-\rho>0`$. From the table, $`e_s(t)`$ and $`\tau_t`$ do not increase with $`t`$. The $`e_s`$ are all equal to $`-\rho`$ for the first time when $`\tau=-\rho`$, $`i=s^{\ast}+1`$ ($`\sigma=+1`$), when $`\tau=-\rho`$, $`i=s^{\ast}-1`$ ($`\sigma=-1`$, $`s^{\ast}\ge2`$), or when $`\tau=\delta-\rho`$, $`i=N-1`$ ($`\sigma=-1`$, $`s^{\ast}=1`$). We have $`\tau_0=Q\delta-\rho`$, or $`(Q-1)\delta-\rho`$ for $`\sigma=+1`$, $`I\ge N-2`$. Counting the steps gives $`t=NQ+s^{\ast}`$ for $`\sigma=+1`$, $`I\le N-3`$; $`t=N(Q-1)+N-1`$ for $`\sigma=+1`$, $`I\ge N-2`$, and for $`\sigma=-1`$, $`s^{\ast}=1`$; and $`t=NQ+s^{\ast}-1`$ for $`\sigma=-1`$, $`s^{\ast}\ge2`$. This is $`T`$ in each case. In the last step $`i`$ grows by $`1`$ without a change of $`\tau`$, and only the exponent with $`s=i_{T-1}`$ ($`\sigma=+1`$) or $`s=i_T`$ ($`\sigma=-1`$) changes. $`\square`$

For $`T=0`$ the statement about $`\tau`$ can fail: for $`a=N=2`$, $`\sigma=+1`$, $`\delta=e=1`$, $`I=0`$ we have $`\rho=0`$ and $`\tau_0=-1`$. The case $`T=0`$ is treated in Section 8 without the states.

**The unit before the window.** From the table, for $`t\ge1`$,

```math
e_{N-1}(t-1)=\tau_t,\ \text{ or }\ \tau_{t-1}+\delta[N-1\ge i_{t-1}]\ \text{ if }\sigma=+1,\ o=0;\qquad e_{s-1}(t-1)=e_s(t)\ \text{ if } s\ge2 \text{ is not marked.} \qquad\text{(3)}
```

**Lemma 4.** *Let $`0\le t\le T`$, and let $`k\ge\min(0,Z_0)`$ be a unit in the window of $`X_t`$ or to the left of it.*

*(i) If $`E_{k-N+1}\lt0`$, then $`E_k\lt0`$.*

*(ii) If $`E_k\lt0`$ and $`k`$ is not marked, then $`E_{k-1}\lt0`$ and $`E_{k-N}\lt0`$.*

*So the units with negative exponents form runs, and each run begins with a marked unit.*

*Proof.* (i) The unit $`k-N+1`$ has the same $`s`$ in the window before; the $`e_s`$ do not increase, and $`-\rho`$ is the least value. (ii) Let $`k`$ have the number $`s`$ in the window of $`X_{t'}`$. Let $`s\ge2`$. For fixed $`t'`$ we have $`e_s-e_{s-1}=\delta[s=i]`$ or $`\delta[s=i+1]`$, because $`s`$ is not marked. This is not negative, so $`e_{s-1}(t')=-\rho`$. By (3) also $`e_{s-1}(t'-1)=e_s(t')=-\rho`$. Let $`s=1`$. Then $`o>0`$ for $`\sigma=+1`$ and $`s^{\ast}\ge2`$ for $`\sigma=-1`$, and $`e_1(t')=\tau+\delta[i\le1]`$ or $`\tau+\delta[i=0]`$. So $`\tau_{t'}=-\rho`$ and $`i_{t'}`$ is not the first value, hence $`\tau_{t'-1}=\tau_{t'}`$. The units $`k-1`$ and $`k-N`$ have the number $`N-1`$ in the windows of $`X_{t'-1}`$ and $`X_{t'-2}`$, and by (3) their exponents are $`\tau_{t'}`$ and $`\tau_{t'-1}`$.

It remains to see that these windows exist. The exponents for $`t'=0`$ are at least $`e-\delta\ge0`$, by the table. If $`s=1`$ and $`t'=1`$, then $`\tau_0=\tau_1=-\rho\lt0`$. But $`\tau_0=e-\delta\ge0`$, since for $`\sigma=+1`$ the condition $`o>0`$ implies $`I\le N-3`$. So $`t'\ge2`$ if $`s=1`$. $`\square`$

**Remark.** No unit of the first short row has a negative exponent, except that for $`Z_0=-1`$ the marked unit $`N-2`$ can have one. For the units that are in the window of $`X_0`$ have exponents $`\ge0`$ there, and the next window begins with the unit $`Z_0+N-1`$.

**Lemma 5.** *Assume that E2 does not hold, that is, not all of $`\sigma=-1`$, $`I=0`$, $`e>a-\delta`$, $`N=2`$, $`2\delta>a`$. Let $`0\le t\le T`$. For all units of $`X_t`$ up to and including the tail (with $`E_K=\tau`$, and $`\mu_K=0`$ if $`\sigma=-1`$) we have*

```math
\sigma=+1:\ \ \mu_k+E_k-E^-_{k-1}\le a;\qquad \sigma=-1:\ \ G_k-E^-_{k-1}\le a\ \text{ and }\ G_k+\mu_{k-1}-E^-_{k-2}\le a, \qquad\text{(H)}
```

*with these exceptions, both for $`t=0`$ and $`k=0`$: in the case (Z) the inequality for $`\sigma=+1`$ fails, and for $`\sigma=-1`$, $`I=0`$, $`e>a-\delta`$ the last inequality fails.*

*Proof.* We use $`\delta\le a`$, $`e\le a`$ in the case (C), and $`\tau_0\le e-\delta`$.

**$`\sigma=+1`$.** *Marked, $`s=s^{\ast}+1`$ in the window.* Then $`o>0`$, so $`I\le N-3`$, and $`E_k\le\tau\le e-\delta\le a-\delta`$. If $`E_{k-1}=-\rho`$, then $`\tau=-\rho`$, so $`E_k=-\rho`$ and the left side is $`\delta`$. *Marked, $`s=1`$.* Then $`o=0`$, $`I\ge N-2`$ and $`E_k=\tau+\delta[i=1]`$. In the case (C) this is at most $`e-\delta\le a-\delta`$. In the case (Z) it is $`a`$ for $`t=0`$, which is the exception; for $`1\le t\lt N`$ we have $`i\ge2`$ and $`E_k=\tau_0=a-\delta`$, and for $`t\ge N`$ we have $`\tau\le a-2\delta`$. If $`E_{k-1}\lt0`$, then by (3) $`\tau_{t-1}=-\rho`$ and $`i_{t-1}=N=s^{\ast}+1`$, so $`t-1\ge T`$, a contradiction. *Not marked, in the window.* $`E_k\le\tau+\delta`$, which is at most $`e`$ for $`I\le N-3`$ and at most $`e-\delta`$ for $`I\ge N-2`$, so at most $`a`$. If $`E_{k-1}\lt0`$, then $`E_k\le\delta-\rho`$: for $`s\ge2`$ because $`e_s-e_{s-1}\le\delta`$, for $`s=1`$ because $`\tau=-\rho`$ by (3). The left side is then at most $`\delta`$. *Tail.* If it is marked, then $`o=0`$ and $`\delta+\tau\le e-\delta\le a`$; otherwise $`\tau\le a`$. If $`E_{K-1}=-\rho`$, then the table gives $`\tau=-\rho`$ for $`s^{\ast}=N-1`$, and $`\tau\le\delta-\rho`$ for $`s^{\ast}\lt N-1`$; so the left side is at most $`\delta`$. *Left of the window.* Here $`E_k\le0`$, and the left side is at most $`\delta`$, unless $`k`$ is marked, $`E_k=0`$ and $`E_{k-1}\lt0`$. By Lemma 4 (ii) the run that contains $`k-1`$ begins at the marked unit $`k-N+1`$. By Lemma 4 (i) then $`E_k\lt0`$, a contradiction.

**$`\sigma=-1`$, first inequality.** In the window $`G_k=\tau+\delta[s>i]-\delta[s>s^{\ast}]\le\tau+\delta\le e`$, and in the tail $`G_K=\tau`$. If $`E_{k-1}\lt0`$, then $`G_k\le\delta-\rho`$: if $`k`$ is not marked and $`s\ge2`$, because $`e_s-e_{s-1}\le\delta`$; if $`s=s^{\ast}\ge2`$, because then $`\tau=-\rho`$; if $`s=1`$, because $`\tau=-\rho`$ by (3); in the tail, because $`-\rho=e_{N-1}(t)\ge\tau-\delta`$. Left of the window we argue as for $`\sigma=+1`$.

**$`\sigma=-1`$, second inequality, $`N\ge3`$.** At most one of the units $`k-1,k`$ is marked.

*In the window or tail, $`k-1`$ marked.* If $`s=s^{\ast}+1`$ (the tail counts as $`s=N`$), then $`G_k\le\tau`$. The left side is at most $`\tau+\delta\le e`$, or, if $`E_{k-2}\lt0`$, at most $`\delta`$ because then $`\tau=-\rho`$. If $`s=1`$, then $`o=0`$, $`s^{\ast}=N-1\ge2`$ and $`G_k=\tau+\delta[i=0]`$. For $`t=0`$ the left side is $`\tau_0+2\delta=e+\delta`$; here $`Z_0=0`$ and $`I=0`$, and this is the exception if $`e+\delta>a`$. For $`t\ge1`$ we have $`i\ge1`$ or $`\tau\le e-2\delta`$, so $`G_k+\delta\le e`$. If $`E_{k-2}\lt0`$, that is $`e_{N-2}(t-1)=-\rho`$, then $`\tau_{t-1}=-\rho`$ and $`i_{t-1}\ge N-2=s^{\ast}-1`$, so $`t-1\ge T`$, a contradiction.

*In the window or tail, $`k-1`$ not marked.* If $`E_{k-2}\ge0`$, we are done by $`G_k\le e`$. Let $`E_{k-2}\lt0`$. We show $`G_k\le\delta-\rho`$. For $`s\ge3`$: if $`s-2\ge s^{\ast}`$, then $`-\rho=\tau+\delta[s-2>i]-\delta`$, so $`\tau\le\delta-\rho`$, and $`\tau=\delta-\rho`$ or $`s>i`$; in both cases $`G_k=\tau+\delta[s>i]-\delta\le\delta-\rho`$. If $`s-2\lt s^{\ast}`$, then $`\tau=-\rho`$ and $`G_k\le\tau+\delta`$. In the tail, where $`G_K=\tau`$, the same two cases give $`\tau\le\delta-\rho`$. For $`s=2`$ we have $`e_{N-1}(t-1)=\tau=-\rho`$. For $`s=1`$ we have $`s^{\ast}\le N-2`$ and $`e_{N-2}(t-1)=\tau_{t-1}-\delta[i_{t-1}\ge N-2]`$. This is $`\tau_t-\delta`$ if $`i_t=N-1`$, and $`\tau_t`$ otherwise. In the first case $`\tau_t=\delta-\rho`$ and $`G_k=\tau_t`$; in the second case $`\tau_t=-\rho`$.

*Left of the window.* The left side is at most $`\delta`$, unless $`E_{k-2}\lt0`$, one of $`k-1`$, $`k`$ is marked, and $`E_k=0`$. The unit $`k-2`$ is not marked if $`k-1`$ or $`k`$ is, except for $`N=3`$ and $`k`$ marked, and the run that contains it begins at the marked unit $`k-N`$ or $`k-N+1`$. This run contains $`k-N+1`$, so $`E_k\lt0`$ by Lemma 4 (i), a contradiction.

**$`\sigma=-1`$, second inequality, $`N=2`$.** All units $`k\ge-1`$ are marked, $`s^{\ast}=1`$, and $`T=2Q-1`$. If $`E_{k-2}\lt0`$ and $`k`$ is not the tail, then $`E_k\lt0`$ by Lemma 4 (i), and the left side is $`2\delta`$; we shall see that this does not occur if $`2\delta>a`$. If $`E_{K-2}\lt0`$, then $`t-1\ge T`$ by Lemma 3, a contradiction. So let $`E_{k-2}\ge0`$; the left side is $`2\delta+E_k`$, or $`\tau+\delta\le e`$ in the tail, and for $`k=-1`$ it is $`\delta+E_{-1}\le e`$.

If $`2\delta\le a`$: left of the window $`E_k\le0`$. In the window for $`t\ge1`$ we have $`E_k=\tau-\delta[i=1]\le e-2\delta`$. For $`t=0`$, $`I=0`$ and $`k=0`$ the left side is $`\tau_0+2\delta=e+\delta`$.

If $`2\delta>a`$, then $`e\lt2\delta`$. As $`e=\delta`$ is excluded for $`I=1`$ by $`r\ne b`$ and gives $`T=0`$ for $`I=0`$, we have $`Q=1`$ and $`T=1`$. For $`I=0`$ and $`e\le a-\delta`$ we would have $`e\lt\delta`$. So $`I=1`$. Then $`Z_0=-1`$, the only window unit with $`k\ge0`$ is $`k=0`$ for $`t=1`$, and $`E_0=e-2\delta=-\rho`$. The left side is $`2\delta-\rho=e`$. No other exponent is negative, so $`E_{k-2}\ge0`$ up to the tail $`k=1`$. $`\square`$

## 5 One turn

**Lemma 6.** *Let $`T\ge1`$, and assume that E2 does not hold. For $`0\le t\lt T`$&#8203;*

```math
X_{t+1}(m)=\mathop{\mathrm{mex}}\nolimits\lbrace X_{t+1}(m-a),\,X_{t+1}(m-b),\,X_t(m+a)\rbrace\quad\text{for all }m, \qquad\text{(R)}
```

*where for $`t=0`$ in the exceptional cases of Lemma 5 the word $`X_0`$ is replaced by the word $`\widetilde X_0`$ of Lemma 10 or 11.*

*Proof.* We write $`X=X_t`$, $`X'=X_{t+1}`$, and $`E,G`$ and $`E',G'`$ for their exponents. For a place $`m`$ we call the three values in (R), in this order, *own*, *up* and *in*. We show:

| $`X'(m)`$ | own | up | in |
|---|---|---|---|
| $`0`$ | $`\ne0`$ | $`\ne0`$ | $`\ne0`$ |
| $`1`$ | $`0`$ | $`\ne1`$ | $`\ne1`$ |
| $`2`$ | $`\ne2`$ | $`\ne2`$, and one of own, up is $`1`$ | $`0`$ |
| $`3`$ | $`2`$ | $`0`$ | $`1`$ |

This implies (R). Note that $`m-b=m-q-a`$, and that $`N-1`$ successive units contain one marked unit and have the length $`q`$. So if $`m`$ has the coordinate $`y`$ in unit $`k`$, then $`m-b`$ has the coordinate $`y-a`$ in unit $`k-N+1`$. This is also true for $`k-N+1\lt0`$ with the numbering of the last long row. The only difference is that for $`\sigma=+1`$, $`k=0`$ there is no mark between the units $`-N`$ and $`-N+1`$. For $`Z_0=-1`$ and $`k=-1`$ the place $`m-b`$ has the coordinate $`y-a+\delta`$ in unit $`-N`$. We call these two places the *first row* and check them separately.

**(1) Units $`k`$ to the left of the window of $`X'`$.** Their exponent in $`X'`$ is $`E'_k=E_k^-`$, where $`E_k`$ is the exponent in $`X`$.

*$`\sigma=+1`$.* Let $`X'(m)=0`$, so $`1+E'_k\le y\le a+E'_k`$. The place $`m-a`$ is after the $`0`$'s of unit $`k-1`$: their last place is $`a+E'_{k-1}`$, and $`E'_k+\mu_k\ge E'_{k-1}`$ by Lemma 4 (ii) and $`\rho\lt\delta`$. So own is $`1`$ or $`2`$. Up is before the $`0`$'s of unit $`k-N+1`$, because $`E'_k\le E'_{k-N+1}`$ by Lemma 4 (i), and after those of unit $`k-N`$, because $`E'_k+\mu_k\ge E'_{k-N}`$ by Lemma 4 (ii). In is a letter $`1`$ or $`3`$ of the same unit of $`X`$. Let $`X'(m)=1`$. Then own is $`0`$. Up is at $`[1+E'_k,a+E'_k]`$ in unit $`k-N+1`$; this contains no $`1`$ by the same two inequalities. In is in the first half of the next unit (or tail) of $`X`$ and is $`2`$ or $`0`$; if that unit is negative and not marked, then $`k`$ is negative by Lemma 4 (ii). Let $`X'(m)=2`$. Then own is a letter $`1`$ of unit $`k-1`$, by (H) for $`X'`$. Up is $`0`$ or $`1`$; it is not $`2`$, because $`E'_{k-N}\lt0`$ implies $`E'_{k-1}\lt0`$, so that (H) can be used again. In is at the coordinate $`y+a`$ of unit $`k`$ of $`X`$, and $`E_k+1\le y+a\le a+E_k^-`$. The first inequality is (H) for $`X`$. So in is $`0`$.

*$`\sigma=-1`$.* Let $`X'(m)=0`$. The $`0`$'s of a negative unit that is not marked end at $`a+\rho`$, but by Lemma 4 (ii) the $`0`$'s of this unit, and of the unit $`k-N+1`$, begin at $`1+\rho`$. So own and up are not in the $`0`$'s of these units. They are after the $`0`$'s of the units $`k-1`$ and $`k-N`$, because $`G'_{k-N}\ge G'_{k-1}`$ by Lemma 4 (i). In is $`1`$ or $`3`$. Let $`X'(m)=1`$. Then own is $`0`$; up is $`0`$ or $`2`$ by $`E'_{k-1}\le E'_{k-N}\le G'_k`$ (Lemma 4 (i) and (ii)); in is in $`[1-E'_k,a-E'_k]`$ of the next unit of $`X`$ and is $`0`$ or $`2`$. Let $`X'(m)=2`$. Then own is a letter $`1`$ of unit $`k-1`$, by the second inequality (H) for $`X'`$. Up is a letter $`1`$ of unit $`k-N`$ or, if $`E'_{k-1}\lt E'_{k-N}`$, possibly a $`0`$ of unit $`k-N+1`$. In has a coordinate in $`[1-E'_k,\mu_k-E^-_{k-1}]`$ in the next unit of $`X`$, and is $`0`$ by the second inequality (H) for $`X`$ and the unit $`k+1`$.

*The first row.* For $`\sigma=+1`$, $`k=0`$ the exponent $`E'_0`$ is $`0`$ by the remark after Lemma 4, and up is $`1`$, $`0`$, $`0`$ for $`X'(m)=0,1,2`$. For $`\sigma=-1`$, $`k=-1`$ we also have $`E'_{-1}=0`$, and up is $`1`$, $`0`$, $`0`$, as in the last part of the proof of Lemma 2.

*Exceptions for $`t=0`$.* The table asks only that in is not $`0`$, not $`1`$, equal to $`0`$ or equal to $`1`$. So an exchange of letters $`2`$ and $`3`$ in $`X_0`$ matters only where in is not as required, and this can happen only where (H) for $`X_0`$ was used, for letters $`2`$ to the left of the window. In the case (Z) these are the $`2`$'s in the mark of unit $`0`$. Here own is $`1`$, up is $`0`$, and in is one of the last $`\delta`$ letters of the first half of unit $`0`$, which are $`3`$ in $`\widetilde X_0`$ (Lemma 11). The mex is $`2`$. In the case $`\sigma=-1`$, $`I=0`$, $`e>a-\delta`$ these are the $`2`$'s of unit $`-1`$. Own is $`1`$, up is $`0`$, and in is a letter of unit $`0`$ with coordinate in $`[1,\delta]`$. This is $`0`$ up to the coordinate $`r=a-e`$, and $`3`$ in $`\widetilde X_0`$ from $`r+1`$ to $`\delta`$ (Lemma 10). The mex is $`2`$ again. In both cases the unchanged letter $`2`$ would give $`3`$.

**(2) The window of $`X'`$.** The first unit of this window is the tail of $`X`$, so in is now a letter after the tail of $`X`$, or a $`1`$ of the tail. Let $`m`$ be in the unit with number $`s`$ and coordinate $`y`$, and let $`E=E'_k=e_s(t+1)`$. The unit $`k-N+1`$ is left of the window, and if $`E\ge0`$, then its exponent is $`0`$ by Lemma 4 (i).

*$`\sigma=+1`$.* The $`s`$-th word $`0^a1^a`$ after the tail of $`X`$ is shifted against unit $`k`$ by $`\tau_t+\delta[s>i_t]-\delta[s>s^{\ast}]`$: the first two terms are the letters $`2`$ of $`X`$ and the third one those of $`X'`$ that lie between. By the table in Section 3 this number is $`e_s(t+1)=E`$, also if $`i_t=N`$. So in, as a function of the coordinate $`y+a`$, is $`0`$ on $`[1+E,a+E]`$ and $`1`$ on $`[a+1+E,2a+E]`$, and between these words there are only letters $`2`$.

Let $`E\ge0`$. For $`X'(m)=2`$ we have $`y\le E`$. By (H) for $`X'`$, $`y+a\ge1+E`$, so in is $`0`$. Own is $`3`$ or $`1`$, and it is $`1`$ if $`E'_{k-1}\lt0`$. Up is $`1`$, or possibly $`0`$ if $`E'_{k-1}\lt0`$, by (H) and Lemma 4 (i). For $`X'(m)=0`$, that is $`E\lt y\le a`$, in is $`1`$ and own and up are not $`0`$. For $`X'(m)=3`$ own is $`2`$, up is a $`0`$ and in is $`1`$. For $`X'(m)=1`$ own and up are $`0`$, and in is $`0`$ or $`2`$.

Let $`E=-\rho\lt0`$. For $`X'(m)=0`$ in is $`1`$. Own and up are after the $`0`$'s of the units $`k-1`$, $`k-N`$, by Lemma 4 (ii) or, if $`k`$ is marked, by $`\rho\lt\delta`$; and up is before those of unit $`k-N+1`$. For $`X'(m)=1`$ own is $`0`$, up is $`0`$ or $`2`$ by Lemma 4 (ii) (or $`\rho\lt\delta`$), and in is $`2`$ or $`0`$. For $`X'(m)=2`$ the unit is marked, in is $`0`$ by (H), own is $`1`$ or $`3`$, and up is $`1`$, or $`0`$ if own is $`1`$.

*$`\sigma=-1`$.* Let $`G=G'_k`$ and $`\varepsilon=E'_{k-1}`$ if $`s\ge2`$, $`\varepsilon=E'^-_{k-1}`$ if $`s=1`$. We count the tail of $`X`$ as the first word $`0^{\cdot}2^{\cdot}1^{\cdot}`$. In the coordinates of unit $`k`$ the $`s`$-th word begins at $`1-\varepsilon`$, its $`0`$'s end at $`a-\kappa_s`$, its $`1`$'s are at $`[a+1-\varepsilon,2a-\kappa_s]`$, and between them there are letters $`2`$, where $`\kappa_s=\tau_t+\delta[s\ge i_t+2]-\delta[s>s^{\ast}]`$. By the table in Section 3, $`\kappa_s=G`$, and the beginning is as stated because $`\kappa_{s-1}-\mu_{k-1}=E'_{k-1}`$.

For $`X'(m)=0`$ in is $`1`$, and own and up are not $`0`$ as in (1). For $`X'(m)=2`$ in is a letter $`0`$ of the next word, by the second inequality (H) for $`X'`$ and the unit $`k+1`$ (which can be the tail). Own is $`1`$ or $`3`$ and up is not $`2`$, by the second inequality (H) for the unit $`k`$. If up is not $`1`$, then the unit $`k-N`$ is not negative, $`k-1`$ is negative, and own is $`1`$. For $`X'(m)=1`$ own is $`0`$, up is $`0`$ or $`2`$, and in is $`0`$ or $`2`$. For $`X'(m)=3`$ own is $`2`$; up is $`0`$ by the first inequality (H) and Lemma 4 (i); in is $`1`$.

**(3) The tail of $`X'`$ and the words $`U`$ after it.** Let $`\tau'=\tau_{t+1}`$, $`i'=i_{t+1}`$, $`K'=Z_{t+1}+N-1`$. After its tail $`X'`$ is equal to $`X`$: both are sequences of $`U`$ with the same shift, with letters $`2`$ inserted at the same places. If $`m`$ has the coordinate $`y`$ in unit $`K'`$, extended to all $`y`$, then in the second half of the tail and later own and in are values of $`X'`$ at $`m-a`$ and $`m+a`$. They are $`1,1`$ if $`X'(m)=0`$, where own can also be a $`2`$ of the tail; $`0`$ and one of $`0,2`$ if $`X'(m)=1`$; and $`1,0`$ if $`X'(m)=2`$. So only up $`\ne X'(m)`$ is to be shown. The letters $`2`$ of the tail itself, and for $`\sigma=-1`$ its $`0`$'s, are treated as in (2), with $`s=N`$.

Let $`m`$ be in the $`j`$-th block of length $`2a`$, $`j\ge0`$, so its coordinate in unit $`K'`$ is $`2aj+y`$, and let $`j\le N-2`$. Then $`m-b`$ is in unit $`Z_{t+1}+j`$, which has the number $`s=j+1`$ in the window, or near it. Its coordinate there is $`z=y-a-\sigma\theta`$ with $`\theta=\delta[j+1>s^{\ast}]`$. Let $`E_s`$ now denote the exponents of the window of $`X'`$, and let $`E_0`$ and $`\mu`$ also be used for the unit before it. From the table,

```math
\begin{aligned}
\sigma=+1:&\quad E_{j+1}=\tau'+\delta[j+1\ge i']-\theta, & E_j-\mu_{j+1}&=\tau'+\delta[j\ge i']-\theta,\\
\sigma=-1:&\quad G_{j+1}=\tau'+\delta[j\ge i']-\theta, & E_j&=\tau'+\delta[j>i']-\theta,
\end{aligned}\qquad\text{(F)}
```

where the second column is for $`j\ge1`$. For $`j=0`$ and $`E_0=e_{N-1}(t)`$ it is also true by (3), if we do not have $`\sigma=+1`$, $`o=0`$; in that case $`\mu_1=\delta`$ and $`E_0^--\mu_1\le-\delta\lt-\rho\le\tau'`$, which is all that is needed below.

*$`\sigma=+1`$, $`j\lt i'`$.* The $`0`$'s and $`1`$'s of $`X'`$ are at $`y\in[1+\tau',a+\tau']`$ and $`y\in[a+1+\tau',2a+\tau']`$. If $`X'(m)=0`$, then $`z\in[1+\tau'-\theta-a,\tau'-\theta]`$. The $`0`$'s of unit $`j+1`$ begin at $`E_{j+1}+1>\tau'-\theta`$. Those of unit $`j`$ end, in the coordinate $`z`$, at $`E_j^--\mu_{j+1}-a\le\tau'-\theta-a`$. So up is not $`0`$. If $`X'(m)=1`$, everything is moved by $`a`$, and up is not $`1`$ by the same two inequalities. *The block $`2^\delta`$.* It is at $`j=i'`$, $`y\in[1+\tau',\delta+\tau']`$. In unit $`j`$ the place $`m-b`$ has a coordinate in $`[a+1+E_j-\delta,a+E_j]`$, where the letters are $`3`$ or $`0`$.

*$`\sigma=-1`$, $`1\le j\le i'`$.* The $`0`$'s and $`1`$'s are at $`[1-\tau',a-\tau']`$ and $`[a+1-\tau',2a-\tau']`$. By (F), $`\tau'-\theta=E_j`$. If $`X'(m)=0`$, then $`z\in[1-a-E_j,-E_j]`$. The $`0`$'s of unit $`j+1`$ begin at $`1-E_j^->-E_j`$, and those of unit $`j`$ end at $`-a-E_j`$. If $`X'(m)=1`$, then $`z\in[1-E_j,a-E_j]`$; the $`1`$'s of unit $`j`$ end at $`-E_j`$, and those of unit $`j+1`$ begin at $`a+1-E_j^-`$. *The word $`W`$.* It is at $`j=i'+1`$, with $`0`$'s at $`[1-\tau',a-\tau'-\delta]`$, $`2`$'s at $`[a-\tau'-\delta+1,a-\tau']`$ and $`1`$'s at $`[a+1-\tau',2a-\tau'-\delta]`$. Now $`E_j=\tau'+\delta-\theta=G_{j+1}`$. For $`X'(m)=0`$ or $`1`$ the coordinate $`z`$ is in $`[1-a+\delta-E_j,-E_j]`$ or $`[1+\delta-E_j,a-E_j]`$, and the argument is the same. For $`X'(m)=2`$ we have $`z\in[1-E_j,\delta-E_j]`$, where the letters are $`3`$ (unit $`j`$, $`z\le0`$) or $`0`$ (unit $`j+1`$, up to $`a-G_{j+1}=a-E_j`$).

*The $`1`$'s of the tail, $`\sigma=-1`$, $`j=0`$.* Here $`z\in[1-E^-_{K'-1},a-\tau']`$ in the first unit of the window, where the letters $`0`$ and $`2`$ are at $`[1-E_0^-,a-E_0^-]`$. This contains the interval for $`z`$, because $`E_0=\tau'`$ and the exponents do not increase. So up is not $`1`$.

**(4) After the block $`2^\delta`$ or the word $`W`$.** The words $`U`$ are now shifted by $`\tau'+\delta`$ instead of $`\tau'`$, and $`j\ge i'`$ ($`\sigma=+1`$) or $`j\ge i'+2`$ ($`\sigma=-1`$). As long as $`j\le N-2`$, the terms $`\delta[\cdot]`$ in (F) are $`\delta`$, and the inequalities in (3) hold with $`\tau'+\delta`$ in place of $`\tau'`$. Let $`j\ge N-1`$ in (3) or (4). Then $`m-b`$ is in the block $`j-N+1`$ of the tail of $`X'`$ or after it, and its coordinate there is $`y-a-\sigma\delta`$. For $`j=N-1`$ this is the formula above with $`\theta=\delta`$, and the statements (F) that are used remain true, with $`\tau'`$ as the exponent of the tail.

- In (3) we have $`j\lt i'=N`$, $`j=N-1`$ for $`\sigma=+1`$. If $`X'(m)=0`$ or $`1`$, then $`m-b`$ has a coordinate in $`[1+\tau'-\delta-a,\tau'-\delta]`$ or $`[1+\tau'-\delta,a+\tau'-\delta]`$, where the letters are not $`0`$, not $`1`$, respectively. The block $`2^\delta`$ is then at $`j=N`$, and up is $`0`$.
- For $`\sigma=-1`$ the word $`W`$ can be at $`j=i'+1=N`$. The coordinates in the block $`1`$ after the tail are at most $`-\tau'`$, in $`[1-\tau',\delta-\tau']`$ and in $`[1+\delta-\tau',a-\tau']`$ for $`X'(m)=0,2,1`$, with the letters $`1`$, $`0`$, $`0`$ for up.
- In (4), if $`X'(m)=0`$, the coordinate is in $`[1+\tau'-a,\tau']`$ ($`\sigma=+1`$) or $`[1-a-\tau',-\tau']`$ ($`\sigma=-1`$). It is before the $`0`$'s of its block and after those of the block before. If $`X'(m)=1`$, it is in $`[1+\tau',a+\tau']`$ or $`[1-\tau',a-\tau']`$, where the letters are $`0`$ or $`2`$.

If $`m-b`$ is also after the first inserted block, then $`m-b`$ and $`m`$ are in long rows of $`X'`$, and up $`\ne X'(m)`$ is a property of $`g_0`$. $`\square`$

**Lemma 7.** *Let the long rows at the right end of $`X_t`$ begin at the place $`\Phi_t`$, for $`\sigma=+1`$ with the block $`2^\delta`$. Then $`\Phi_t\equiv r+a`$ modulo $`h`$ and $`\Phi_t\lt(t+2)h`$.*

*Proof.* We have $`\Phi_t=B(K)+\tau+2ai`$ for $`\sigma=+1`$ and $`\Phi_t=B(K)+(2a-\tau)+2ai+(2a-\delta)`$ for $`\sigma=-1`$, with $`K=Z_t+N-1`$. If $`t`$ grows by $`1`$, then $`B(K)`$ grows by $`q`$. If $`i`$ grows by $`1`$, then $`\Phi_t`$ grows by $`q+2a=h`$. If $`i`$ goes back by $`N-1`$ and $`\tau`$ by $`\delta`$, the change is $`q-\sigma\delta-2a(N-1)=0`$. For $`t=0`$ we get $`h+(2I+2)a+\sigma e`$ if $`I\le N-2`$, and $`2Na+\sigma e`$ if $`I=N-1`$. Both are $`\equiv r+a`$ and less than $`2h`$. $`\square`$

**Lemma 8.** *Let $`T\ge1`$, and assume that E2 does not hold. Then $`X_T`$ satisfies (S).*

*Proof.* By Lemma 3 the exponents of the window of $`X_T`$ and of the units to the left are $`0`$ or $`-\rho`$, so $`X_T`$ has no letter $`3`$; the tail has none in any case, also if $`\tau_T=\delta-\rho>0`$. So $`X_T`$ consists of units as in Lemma 1, where $`m_k=\mu_k+E_k-E_{k-1}^-`$ is one of $`0,\rho,\delta-\rho,\delta`$: the value $`\delta+\rho`$ would need a marked unit with $`E_k=0`$ after a negative unit, which is impossible as in the proof of Lemma 5. For $`\sigma=-1`$ we have $`m_k+m_{k-1}=G_k+\mu_{k-1}-E^-_{k-2}\le a`$ by (H), up to the tail. The tail is followed by at least one $`U`$, because $`i_T=s^{\ast}-1\ge1`$ or $`i_T=N-1\ge1`$, and then by $`W`$ and long rows, where every $`W`$ is between two words $`U`$. By (R) for $`t=T-1`$ we have $`X_T(m-b)\ne X_T(m)`$. Now Lemma 1 gives the claim. $`\square`$

## 6 The first turn

Let $`T\ge1`$. For $`n\lt c`$ we have $`g(n)=g_0(n)`$. Put

```math
A_0=c-r-\delta[\sigma=+1]+h[I=N-1],\qquad A_t=A_0+t(a+c).
```

At the place $`A_0`$ a row of $`g_0`$ begins, if we continue $`g_0`$ beyond $`c`$, because $`c\equiv r`$. In the class (1) the place $`c`$ has the coordinate $`a+\sigma e+1`$ in the unit with number $`I`$ of a long row that begins at $`c-r-\delta[\sigma=+1]`$. For $`n\ge c`$ the new move adds the letter $`g(n-c)=g_0(n-c)`$; we call it *in*. It is $`0`$ for the first $`a`$ places $`n\ge c`$, then $`1`$ for $`a`$ places, and so on.

**Lemma 9.** *Assume (C), $`T\ge1`$, and not ($`\sigma=-1`$, $`I=0`$, $`e>a-\delta`$). Then after the first turn $`g`$ has the form $`X_0`$: $`g(A_0+m)=X_0(m)`$ for $`-3h\le m\lt a+c-h`$.*

*Proof.* The table of Section 3 can be continued to $`t=-1`$ by $`\tau_{-1}=\tau_0`$ and $`i_{-1}=i_0-1`$, and we claim that for $`n\ge c`$ the letter in is $`X_{-1}(m+a)`$ for $`n=A_0+m`$, where $`X_{-1}`$ has its tail at the unit $`Z_0`$. Then parts (2), (3) and (4) of the proof of Lemma 6 apply, with (H) for $`X_0`$ only.

*$`\sigma=+1`$.* The $`0`$'s and $`1`$'s of in are at the coordinates $`[a+e+1,2a+e]`$ and $`[2a+e+1,3a+e]`$ of unit $`I`$, and so on, with $`2^\delta`$ after $`N`$ words $`U`$. For $`I\le N-3`$ the next unit $`I+1`$ is the first one of the window, so the shift for $`s=1`$ in part (2) is $`e=\tau_0+\delta`$, as required for $`i_{-1}=0`$. For $`I=N-2`$ the short row ends after unit $`I`$, and for $`I=N-1`$ the long row ends. In both cases the first window unit is marked, the shift is $`e-\delta=\tau_0+\delta`$, and the mark lies at places where in is $`0`$. The letters $`1`$ of unit $`I`$ at places $`n\ge c`$ remain: own, up and in are $`0`$. All places of the first window unit and of its mark are $`\ge c`$, since $`e\le a`$.

*$`\sigma=-1`$.* Unit $`I`$ is the first one of the window, and $`c`$ has the coordinate $`a-e+1`$ in it. So the $`0`$'s of in begin at $`a-\kappa_1+1`$ with $`\kappa_1=\tau_0+\delta=e`$, as required for $`i_{-1}=-1`$. After $`N-1`$ words $`U`$ comes $`W`$, as in $`X_{-1}`$. The places $`n\lt c`$ of unit $`I`$ are its $`0`$'s, in agreement with $`X_0`$.

The unit before the window now has the exponent $`0`$ instead of $`\tau_0`$. In part (3) this is needed only for $`j=0`$, and there $`0\le\tau_0`$ is sufficient if $`\sigma=-1`$ or $`o>0`$, which is true since $`\tau_0=e-\delta`$.

The range of $`m`$: to the left nothing changes, and $`n-c\lt c`$ for $`n\lt A_0+a+c-h`$, because $`A_0-c+a\le3a\lt h`$. $`\square`$

**Lemma 10.** *Let $`\sigma=-1`$, $`I=0`$, $`e>a-\delta`$, and $`N\ge3`$ or $`2\delta\le a`$. Then after the first turn $`g`$ has the form $`\widetilde X_0`$, in the sense of Lemma 9, where $`\widetilde X_0`$ is $`X_0`$ with the letters $`2`$ and $`3`$ exchanged at the following places. Let $`u=\delta-r=e+\delta-a`$. In each block of letters $`2`$ and each block of letters $`3`$ of the units $`0,\dots,N-2`$, in the block of letters $`2`$ of the tail, and in the block of letters $`2`$ of the word $`W`$ after the tail, the first $`u`$ letters are exchanged, or the whole block if it is shorter.*

*Proof.* Here $`T\ge1`$, $`1\le u\le\delta`$, $`r=a-e`$, $`\tau_0=e-\delta`$. The units $`0,\dots,N-2`$ have $`G_k=e`$, so their $`0`$'s are at $`[1,r]`$. The place $`c`$ has the coordinate $`r+1`$ in unit $`0`$.

*The $`2`$'s of unit $`k`$, $`y\in[r+1,a]`$.* Up is $`1`$, in is $`0`$. For $`k=0`$ own is a letter of $`W`$, namely $`2`$ for $`y\le\delta`$ and $`1`$ for $`y>\delta`$. So the result is $`3`$ for $`y\le\delta`$ and $`2`$ for $`y>\delta`$. For $`k\ge1`$ own is a letter of the block of $`3`$'s of unit $`k-1`$ with the coordinate $`y+a`$; by the next step it is $`2`$ for $`y\le\delta`$ and $`3`$ otherwise, and the result is the same. *The $`3`$'s of unit $`k`$, from $`y=a+r+1`$ on.* Up is $`0`$, in is $`1`$, own is $`3`$ for $`y-a\le\delta`$ and $`2`$ otherwise. So the result is $`2`$ for the first $`u`$ places and $`3`$ after them. In the marked unit $`N-2`$ the block has the length $`e-\delta`$. *The $`1`$'s:* own is $`0`$, up is $`0`$ or $`2`$, in is not $`1`$.

*The tail.* The place $`m-a`$ for a letter $`2`$ is in the block of $`3`$'s of unit $`N-2`$, which has the same length $`\tau_0`$. Up is $`1`$ since $`\tau_0\le a-\delta`$, and in is $`0`$. So the exchange is the same. For its $`1`$'s up has a coordinate in $`[1,a-\tau_0]`$ of unit $`0`$ and is not $`1`$.

*The word $`W`$ after the tail.* For its letters $`2`$ own is $`1`$ and in is $`0`$. Up has the coordinates $`a+r+1,\dots,a+r+\delta`$ in unit $`0`$. These are the first $`\delta`$ letters of the block of $`3`$'s, and, if this block is shorter than $`\delta`$, some $`0`$'s of unit $`1`$ after it. The first $`u`$ letters of the block are $`2`$, and the length of the block is at least $`u`$: it is $`e`$ for $`N\ge3`$, and $`e-\delta`$ for $`N=2`$, and $`u\le e-\delta`$ means $`2\delta\le a`$. So the result is $`3`$ for the first $`u`$ places and $`2`$ for the others. For the $`0`$'s and $`1`$'s of $`W`$ up has the coordinates $`[a+1-\tau_0,a+r]`$ in unit $`0`$, with letters $`2,3,1`$, and the $`a-\delta`$ coordinates from $`a+r+\delta+1`$ on, with letters $`3`$ or $`0`$.

After this the letters $`2`$, $`3`$ matter no longer, and part (4) of the proof of Lemma 6 applies. $`\square`$

**Lemma 11.** *In the case (Z), after the first turn $`g`$ has the form $`\widetilde X_0`$, in the sense of Lemma 9, where $`\widetilde X_0`$ is $`X_0`$ with the letters $`2`$ and $`3`$ exchanged at the last $`\delta`$ places of each block of $`2`$'s and each block of $`3`$'s of the units $`0,\dots,N-2`$, at the last $`\delta`$ places of the $`2`$'s of the tail, and in the block $`2^\delta`$ after the tail and $`U`$. So from $`c`$ on the word is*

```math
\bigl(2^{a-\delta}3^{\delta}\,3^{a-\delta}2^{\delta}\bigr)^{N-1}\;2^{a-\delta}3^\delta\,0^a1^a\;3^\delta\,U^N2^\delta U^N2^\delta\cdots
```

*Proof.* Here $`A_0=c-\delta`$, $`Z_0=0`$, $`\tau_0=a-\delta`$, $`i_0=1`$ and $`s^{\ast}=N-1`$, so all window exponents are $`a`$. Before $`c`$ there are the letters $`2^\delta`$, and before them $`1^a`$. Let $`n=c+2ak+y-1`$.

*$`0\le k\le N-2`$, $`1\le y\le a`$.* In is $`0`$ and up is $`1`$. For $`k=0`$ own is $`1`$ for $`y\le a-\delta`$ and $`2`$ after that, so the result is $`2`$, then $`3`$. For $`k\ge1`$ own is $`3`$, then $`2`$, with the same result. *$`a\lt y\le2a`$.* In is $`1`$, up is $`0`$ and own is $`2`$, then $`3`$; the result is $`3`$, then $`2`$.

*$`k=N-1`$, $`y\le a`$.* As before, $`2^{a-\delta}3^\delta`$. *$`a\lt y\le2a`$.* In is $`1`$, own is $`2`$ or $`3`$, and up is one of the $`2`$'s before $`c`$ or one of the first $`a-\delta`$ letters from $`c`$ on, so it is $`2`$. The result is $`0^a`$. *The next $`a`$ places.* Own is $`0`$; in is $`2^\delta0^{a-\delta}`$; up is one of the last $`\delta`$ letters of the first $`2^{a-\delta}3^\delta`$, or one of the $`a-\delta`$ letters $`3`$ after them. The result is $`1^a`$. *The next $`\delta`$ places.* Own is $`1`$, in is $`0`$, and up is one of the last $`\delta`$ letters $`2`$ of unit $`0`$. The result is $`3^\delta`$. *The $`0^a`$ after them.* Own is $`1`$ or $`3`$, in is $`1`$, and up is one of the letters $`2^{a-\delta}3^\delta`$ of the unit $`1`$ or of the tail. *The $`1^a`$ after them.* Own is $`0`$; up is a letter $`3`$ or $`2`$ of unit $`1`$, or $`0`$ if $`N=2`$; in is $`0`$ or $`2`$.

From here on the comparison with the word above is the same as in part (4) of the proof of Lemma 6, which does not use $`e\le a`$. $`\square`$

## 7 The case E2

Let $`N=2`$, $`\sigma=-1`$, $`2\delta>a`$. So $`b=3a-\delta`$, $`q=2a-\delta`$, a long row is $`UW`$ and a short row would be $`W`$. Let $`I=0`$, $`\delta\le e\le a`$, $`\tau=e-\delta`$ and $`r=a-e`$, so $`0\le\tau\le a-\delta`$ and $`r+\tau=a-\delta`$. Put

```math
W^{\ast}=0^{a-\delta}3^{2\delta-a}2^{a-\delta}1^{a-\delta},\qquad V=0^{a-\tau}2^{\tau}1^{a-\tau},\qquad S_\tau=\cdots UW\;UW\;\,W^{\ast}\,V\,W\;\,UW\;UW\cdots .
```

For $`\tau=0`$ we have $`V=U`$, and $`S_0`$ is a sequence of long rows with one word $`W^{\ast}`$ inserted.

**Lemma 12.** *(i) $`S_\tau`$ satisfies (S). (ii) If $`e>\delta`$, then after the first turn $`g`$ has the form*

```math
\widetilde X_0=\cdots UW\;UW\ \big|\ 0^r3^{\delta-r}2^{a-\delta}1^r2^\tau\ \big|\ 0^{a-\tau}3^\tau1^{a-\tau}\ \big|\ 0^{a-\delta}3^\tau2^{\delta-\tau}1^{a-\delta}\ \big|\ UW\;UW\cdots,
```

*in the sense of Lemma 9, with the anchor at the first bar. (iii) (R) holds for the input $`X_t=\widetilde X_0`$ and the output $`X_{t+1}=S_\tau`$, with the anchor of $`S_\tau`$ at the beginning of $`W^{\ast}`$.*

*Proof.* (i) and (iii). The table gives the letters own, up for $`S_\tau`$, and in, first for $`S_\tau`$ and then, if it is different, for $`\widetilde X_0`$. The coordinates $`y`$ are those of the word in the first column.

| word | $`y`$ | letter | own | up | in for $`S_\tau`$ | in for $`\widetilde X_0`$ |
|---|---|---|---|---|---|---|
| $`W`$ before $`W^{\ast}`$ | $`(a-\delta,a]`$ | 2 | 1 | 0 | 0 or 3 | 0 or 3 |
| | $`(a,2a-\delta]`$ | 1 | 0 | 0 | 2 | 2 |
| $`W^{\ast}`$ | $`[1,a-\delta]`$ | 0 | 2 | 1 | 1 | 1 or 2 |
| | $`(a-\delta,\delta]`$ | 3 | 2 | 1 | 0 | 0 |
| | $`(\delta,a]`$ | 2 | 1 | 1 | 0 | 0 |
| | $`(a,2a-\delta]`$ | 1 | 0 | 0 | 0 or 2 | 0 or 3 |
| $`V`$ | $`[1,a-\tau]`$ | 0 | 3, 2 or 1 | 2 or 1 | 1 | 1 |
| | $`(a-\tau,a]`$ | 2 | 1 | 1 | 0 | 0 |
| | $`(a,2a-\tau]`$ | 1 | 0 | 0, 3 or 2 | 0 or 2 | 0, 3 or 2 |
| $`W`$ after $`V`$ | $`[1,a-\delta]`$ | 0 | 2 or 1 | 2 or 1 | 1 | 1 |
| | $`(a-\delta,a]`$ | 2 | 1 | 1 or 0 | 0 | 0 |
| | $`(a,2a-\delta]`$ | 1 | 0 | 0 | 0 | 0 |
| $`U`$ after this $`W`$ | $`[1,a]`$ | 0 | 2 or 1 | 2 or 1 | 1 | 1 |
| | $`(a,2a]`$ | 1 | 0 | 0 or 2 | 0 or 2 | 0 or 2 |

Here $`m-b`$ has the coordinate $`y+a`$ in $`U`$ or $`y-a`$ in $`W`$, for $`m`$ in $`W^{\ast}`$; $`y+a-\delta`$ in $`W`$ or $`y-a`$ in $`W^{\ast}`$, for $`m`$ in $`V`$; $`y+a-\tau`$ in $`W^{\ast}`$ or $`y-a+\delta-\tau`$ in $`V`$, for $`m`$ in the $`W`$ after $`V`$; and $`y+a-\tau`$ in $`V`$ or $`y-a`$ in $`W`$, for $`m`$ in the $`U`$ after this. The inequalities used are $`\tau\le a-\delta\lt\delta`$. In each row the mex is the letter. All other places have $`m-a`$, $`m-b`$ and $`m+a`$ in regular long rows, or they are $`0`$'s and $`1`$'s for which the same holds as in Lemma 2.

(ii) The place $`c`$ has the coordinate $`r+1`$ in the first block. As in the proof of Lemma 10, for $`y\in[r+1,a]`$ up is $`1`$, in is $`0`$, and own is $`2`$ for $`y\le\delta`$ and $`1`$ for $`y>\delta`$. The result is $`3^{\delta-r}2^{a-\delta}`$. Then come $`1^r`$ and $`\tau`$ places with up $`0`$ and in $`1`$, where own is one of the letters $`3`$ at $`y-a\in[r+1,a-\delta]`$. The result is $`2^\tau`$. In the second block, at the places $`(a-\tau,a]`$, own is one of these letters $`2`$, up is $`1`$, in is $`0`$, and the result is $`3^\tau`$. In the third block, at the places $`a-\delta+j`$, $`1\le j\le\delta`$, own is $`1`$, in is $`0`$, and up is $`2`$ for $`j\le\tau`$, and $`0`$ for $`j>\tau`$. The result is $`3^\tau2^{\delta-\tau}`$. The $`0`$'s and $`1`$'s and all later places are as in Lemma 10. $`\square`$

The long rows of $`\widetilde X_0`$ and $`S_\tau`$ at the right end begin at $`\Phi=6a-2\delta-\tau=h+r+a`$, so Lemma 7 also holds for these words. By (2), $`T=0`$ for $`e=\delta`$ and $`T=1`$ for $`e>\delta`$, since $`e\le a\lt2\delta`$. We put $`X_1=S_\tau`$ if $`e>\delta`$.

## 8 Proof of Theorem 1

**The form of $`g`$ for $`T\ge1`$.** Let $`c\ge(T+6)h`$, and $`X_t=X_T`$ for $`t>T`$. We write $`X_0`$ also for the word $`\widetilde X_0`$ in the exceptional cases. We show by induction on $`t`$ that

```math
g(A_t+m)=X_t(m)\qquad\text{for }-3h\le m\lt a+c-h. \qquad\text{(G)}
```

For $`t=0`$ this is Lemma 9, 10, 11 or 12 (ii). Let (G) be true for $`t`$. We have $`A_{t+1}+m=A_t+(a+c+m)`$. By Lemma 7, with $`T`$ in place of $`t`$ if $`t>T`$, the word $`X_t`$ consists of long rows from $`\Phi_t\lt(T+2)h\le a+c-3h`$ on, and $`\Phi_t\equiv r+a\equiv a+c`$, so a row begins at the place $`a+c`$ of $`X_t`$ if the rows are continued. Hence $`g(A_{t+1}+m)=X_{t+1}(m)`$ for $`-3h\le m\lt-h`$, because to the left of the place $`-2a>-h`$ the word $`X_{t+1}`$ consists of long rows and one of them begins at $`-h`$. For $`-h\le m\lt a+c-h`$ we use induction on $`m`$. The rule for $`g`$ at $`n=A_{t+1}+m`$ uses $`g(n-a)`$, $`g(n-b)`$, which are known, and $`g(n-c)=g(A_t+a+m)`$. If $`m\lt c-h`$, this is $`X_t(m+a)`$ by (G) for $`t`$. If $`c-h\le m\lt a+c-h`$, it is $`g(A_{t+1}+m-c)`$ with $`-h\le m-c\lt a-h\lt-2a`$, which is a letter of the long rows between the two disturbed parts, and so again equal to $`X_t(m+a)`$. Now (R), or (S) if $`t\ge T`$, gives $`g(n)=X_{t+1}(m)`$; see Lemmas 6, 8 and 12.

So $`g(n+a+c)=g(n)`$ for all $`n\ge A_T-3h`$.

**The least preperiod for $`T\ge1`$.** For $`n\ge A_{T-1}-3h`$ we have $`g(n)\ne g(n+a+c)`$ only if $`n=A_{T-1}+m`$ and $`X_{T-1}(m)\ne X_T(m)`$. So $`\ell=A_{T-1}+m_0+1`$, where $`m_0`$ is the last place where these words differ.

*The general case.* This is the case where $`X_{T-1}`$ is not one of the exceptional words. Let $`u`$ be the unit of $`X_{T-1}`$ with the exponent $`\delta-\rho>0`$ of Lemma 3. In $`X_T`$ its exponent is $`0`$. All other exponents in the window of $`X_{T-1}`$ are $`-\rho`$, in both words. The last $`3`$ of unit $`u`$ is a $`1`$ in $`X_T`$. We show that after it both words are equal. For $`\sigma=+1`$ unit $`u`$ has $`s=s^{\ast}`$ and is the last one of its row. In $`X_{T-1}`$ we have $`\tau=-\rho`$, $`i=s^{\ast}`$, in $`X_T`$ we have $`\tau=-\rho`$, $`i=s^{\ast}+1`$. After unit $`u`$ the words are

```math
2^{\delta-\rho}\,U^{N-1-s^{\ast}}U^{s^{\ast}}\,2^\delta U^N2^\delta\cdots\quad\text{and}\quad 2^{\delta-\rho}\,U^{N-1-s^{\ast}}\bigl(U^{s^{\ast}}2^\delta U^{N-1-s^{\ast}}\bigr)U^{s^{\ast}+1}\,2^\delta\cdots,
```

where the brackets contain the window of $`X_T`$. They are equal. For $`\sigma=-1`$ let $`V'=0^{a-\delta+\rho}2^{\delta-\rho}1^{a-\delta+\rho}`$. After unit $`u`$ both words are $`V'U^{N-2}W\,U^{N-1}W\cdots`$. In $`X_{T-1}`$, if $`s^{\ast}\ge2`$, then $`V'`$ is the unit $`s^{\ast}`$, and $`U^{N-2}`$ consists of $`N-1-s^{\ast}`$ units of the window, the tail and $`U^i`$ with $`i=s^{\ast}-2`$; if $`s^{\ast}=1`$, then $`V'`$ is the tail and $`i=N-2`$. In $`X_T`$ the unit $`u`$ and $`V'`$ and the next units are followed by a window with exponents $`-\rho`$. If $`s^{\ast}\ge2`$, the word is $`V'U^{N-1-s^{\ast}}(U^{s^{\ast}-1}W\,U^{N-1-s^{\ast}})\,U\,U^{s^{\ast}-1}W\cdots`$. If $`s^{\ast}=1`$, it is $`(V'U^{N-2})\,W\,U^{N-1}W\cdots`$, where the $`W`$ after the bracket is the tail with $`\tau=\delta-\rho`$. Again both words are equal. So $`m_0`$ is the last place of the $`3`$'s of unit $`u`$.

For $`\sigma=+1`$ the row that ends with unit $`u`$ is the $`\mathcal K`$-th short row, where $`\mathcal K(N-1)=Z_{T-1}+s^{\ast}`$. So $`\mathcal K=T+1`$ if $`I=N-2`$, and $`\mathcal K=T`$ otherwise. The last $`3`$ has the coordinate $`a+\delta-\rho`$, and the row ends at $`2a`$. Hence $`m_0+1=\mathcal Kq-a+\delta-\rho`$. For $`\sigma=-1`$ the $`3`$'s are at the end of unit $`u`$, and the next unit is marked, has the length $`2a-\delta`$ and ends the $`\mathcal K`$-th short row, where $`\mathcal K(N-1)=Z_{T-1}+s^{\ast}`$ if $`s^{\ast}\ge2`$, and $`\mathcal K(N-1)=Z_{T-1}+N`$ if $`s^{\ast}=1`$. Again $`\mathcal K=T+1`$ if $`I=N-2`$ and $`\mathcal K=T`$ otherwise, and $`m_0+1=\mathcal Kq-2a+\delta`$. With $`A_{T-1}=A_0+(T-1)(a+c)`$ and $`q=b-a`$ this gives the table in Theorem 1. For example, for $`\sigma=+1`$ and $`I\le N-3`$,

```math
\ell=c-r-\delta+(T-1)(a+c)+T(b-a)-a+\delta-\rho=T(b+c)-r-2a-\rho .
```

*Case (Z).* Here $`T\ge3`$, so $`X_{T-1}`$ is not exceptional, and the general case applies with $`r=h`$.

*Case E1.* If $`T\ge2`$, the general case applies. If $`T=1`$, we compare $`\widetilde X_0`$ with $`X_1=X_T`$. By the general argument $`X_0`$ and $`X_1`$ are equal after unit $`u`$, so the last difference is the last letter $`3`$ in the word $`W`$ after the tail. The tail begins at the place $`q`$ and has the length $`2a-\tau_0`$, so $`m_0+1=q+2a-\tau_0+(a-\delta)+u=h+\delta`$, with $`u=e+\delta-a`$ as in Lemma 10. With $`A_0=c-r`$ we get $`\ell=c+h+\delta-r`$.

*Case E2, $`T=1`$.* In the third block of $`\widetilde X_0`$ and in the $`W`$ after $`V`$ in $`S_\tau`$ the last difference is the last letter of $`3^\tau`$. So $`m_0+1=(2a-\delta)+(2a-\tau)+(a-\delta)+\tau=5a-2\delta=h+a-\delta`$, and $`\ell=c+h+a-\delta-r`$.

**The case $`T=0`$.** Here $`r=b-2a=q-a`$. Let $`w`$ be the word with the period $`a+c`$ that consists, from the place $`0`$ on, of $`M=(a+c-q)/h`$ long rows $`U^N2^\delta`$ or $`U^{N-1}W`$, and then one short row $`U^{N-1}2^\delta`$ or $`U^{N-2}W`$; for $`\sigma=-1`$, $`N=2`$, $`2\delta>a`$ we take $`W^{\ast}`$ instead of the short row $`W`$. On $`[0,c)`$ the word $`w`$ is equal to $`g_0`$, because the first $`q-a`$ letters of the last row are those of a long row. By Lemma 2, or by Lemma 12 (i) with $`\tau=0`$, the word $`w`$ satisfies (S); for the last lemma we note that between two words $`W^{\ast}`$ there are at least $`5`$ long rows. Since $`w(n+a)=w(n-c)`$, the word $`w`$ satisfies the rule for $`g`$ for $`n\ge c`$. So $`g=w`$ for $`n\ge0`$, and $`\ell=0`$.

**The least period.** It remains to show that the periodic part, a cyclic word of length $`a+c`$, is not invariant under a proper rotation. In the case E2 it contains exactly one block of letters $`3`$, and this is clear. In the other cases the cyclic word consists of units as in Lemma 1. We consider its blocks of letters $`2`$, and for two consecutive ones the number of blocks of letters $`0`$ between them, which we call the *gap*. In the long rows the gap is $`N`$. In $`X_T`$ every marked unit has a block of $`\delta-\rho`$ or $`\delta`$ letters $`2`$, which is not empty since $`\rho\lt\delta`$. A run of negative units splits $`2^\delta`$ into $`2^{\delta-\rho}`$ at its beginning and $`2^\rho`$ after its end. So all gaps from the first mark after the anchor (for $`\sigma=-1`$, $`Z_0=-1`$ from the unit $`-1`$) up to the last short row are at most $`N-1`$, and there is at least one of them. After the last short row, that is from the block $`2^\delta`$ in the first word displayed above, or from the $`W`$ after $`V'U^{N-2}`$, all gaps are $`N`$. So on the circle the gaps smaller than $`N`$ are consecutive, and so are the gaps equal to $`N`$; there are some of these because $`c\ge(T+6)h`$. There is exactly one place where a gap $`N`$ is followed by a smaller one. A rotation that maps the word to itself fixes this place, so it is trivial. The same argument holds for $`T=0`$, with one short row. Hence $`p=a+c`$. $`\square`$

## 9 Proof of Propositions 2 and 3

**Proposition 2.** For $`n\ge c`$, $`g_0(n-c)`$ is equal to $`g_0(n-a)`$ or $`g_0(n-b)`$. So $`g_0`$, continued with the period $`h`$, satisfies the rule for $`g`$. Its least period is $`h`$, because it has one block of letters $`2`$ in each period. $`\square`$

**Proposition 3.** Let $`v(n)=g(c+n)`$ and $`u=g_0`$, extended with the period $`h`$. For $`0\le n\lt c`$ we have $`v(n)=\mathop{\mathrm{mex}}\nolimits\lbrace v(n-a),v(n-b),u(n)\rbrace`$, in particular $`v(n)\ne u(n)`$, and for $`n\lt0`$ we have $`v(n)=u(n+r)`$.

*First step: $`v(b+j)=u(j)`$ for $`0\le j\lt c-b`$.* Let $`o`$ be the first place $`o\ge b`$ with $`u(o)=2`$; so $`o=b+a-1`$ for $`\sigma=+1`$ and $`o=b`$ for $`\sigma=-1`$. We have $`u(o-b)=0`$, so $`v(o-b)\ge1`$. The place $`o-h`$ is $`-1`$ or $`-a`$, and $`v(o-h)`$ is $`u(r-1)`$ or $`u(r-a)`$. This is $`0`$ by the assumption on $`r`$. Hence $`v(o-a)\ge1`$, and $`v(o)=\mathop{\mathrm{mex}}\nolimits\lbrace v(o-a),v(o-b),2\rbrace=0`$. Now let $`o\lt n\le o+h`$. We use $`v\ne u`$ on $`[o-b,n)`$.

- *$`\sigma=+1`$.* After $`o`$ the letters of $`u`$ are $`U^N2`$. In the first block $`0^a`$ we have $`v(n-a)\ne1`$ and $`v(n-b)\ne1`$, because $`u`$ is $`1`$ at these places or, for $`n-a=o`$, $`v=0`$. So $`v(n)=1`$. In each later block $`0^a`$ we have $`v(n-a)=0`$, by the step before, and $`v(n-b)\ne1`$, so $`v(n)=1`$. In each block $`1^a`$ but the last one $`v(n-a)\ge1`$, $`v(n-b)\ge1`$, so $`v(n)=0`$. In the last block $`1^a`$ we have $`v(n-a)=1`$, and $`v(n-b)`$ is $`v(o)=0`$ at the first place and $`1`$ at the others. So $`v(n)`$ is $`2`$, then $`0`$. At $`n=o+h`$ we have $`v(n-a)=2`$, $`v(n-b)=1`$, $`u(n)=2`$, so $`v(n)=0`$.
- *$`\sigma=-1`$.* After $`o`$ the letters of $`u`$ are $`1^{a-1}U^{N-1}0^{a-1}2`$. In the first block $`v(n-a)\ge1`$ and $`v(n-b)\ge1`$, so $`v(n)=0`$. In the blocks of $`0`$ we have $`v(n-a)=0`$ and $`v(n-b)\ne1`$, so $`v(n)=1`$. In the blocks $`1^a`$ we have $`v(n-a)\ge1`$ and $`v(n-b)\ge1`$, so $`v(n)=0`$, except at the last place $`n=o+b`$ of the last one. There $`v(n-a)=1`$ and $`v(n-b)=v(o)=0`$, so $`v(n)=2`$. At $`n=o+h`$ again $`v(n-a)=2`$, $`v(n-b)=1`$ and $`v(n)=0`$.

So the argument can be repeated from $`o+h`$, and reading the letters shows $`v(n)=u(n-b)`$ for $`o\le n\lt c`$. For $`\sigma=+1`$ and $`b\le n\lt o`$ we have $`u(n)=1`$ and $`u(n-a)=u(n-b)=0`$, so $`v(n)=0=u(n-b)`$.

*Second step: $`g(n+b+c)=g(n)`$ for all $`n\ge0`$.* For $`n\lt c-b`$ this is the first step. Let $`c-b\le n\lt c`$. By induction the options of $`n+b+c`$ by the moves $`a`$ and $`b`$ have the values $`g(n-a)`$, $`g(n-b)`$, whose mex is $`g(n)`$; note that $`n\ge2h`$. The option by the move $`c`$ is $`g(n+b)`$, and this is different from $`g(n)`$, because $`n`$ is an option of $`n+b`$. So the mex remains $`g(n)`$. For $`n\ge c`$ all three options agree by induction.

*The least period.* Let $`p'`$ be a period of $`g`$ that divides $`b+c`$ and is smaller. Then $`p'\le(b+c)/2`$. On $`[0,c)`$ the word $`g`$ has the periods $`h`$ and $`p'`$, and $`c\ge(b+c)/2+h`$. By the theorem of Fine and Wilf $`\gcd(p',h)`$ is a period there. As $`\delta=1`$, the letter $`2`$ occurs once in each period $`h`$. So $`h\mid p'\mid b+c`$ and $`c\equiv-b\equiv a`$, which was excluded. $`\square`$

## 10 Checks

These computations are not used in the proofs. The programs are in `programs/`, the outputs in `data/logs/`. The first two were also run with inputs that were made wrong on purpose.

- **Words** (`check_words.py`): all classes of Theorem 1 with $`h\le34,44,48,52,54,56,58,58,58`$ for $`\delta=1,\dots,9`$. These are 1,748 classes with $`\gcd(a,\delta)=1`$ and 755 with $`\gcd(a,\delta)>1`$. The program writes the words from the table in Section 3. For all of them the first word agrees with the sequence computed from the mex rule, (R) holds for all 7,005 turns, and (S) holds for the last word. The statements of Lemmas 3, 4, 5 and 7, (F), the last difference of $`X_{T-1}`$ and $`X_T`$, and the statement about the gaps in Section 8 were tested separately. No failure. The wrong inputs all fail: the anchor moved by $`1`$ (2,503 cases), the word of two turns later (4,743), the first word without the exchange of Lemmas 10 and 11 (303 and 100), the exponent $`-\rho`$ replaced by $`-\rho-1`$ (2,397), a wrong phase (7,005).
- **Theorem 1** (`check_theorem.py`) against $`\ell`$ and $`p`$ from a direct computation of $`g`$, mostly at the smallest $`c`$ that is allowed: all 1,605 classes of type (C) with $`h\le44`$ and $`\gcd(a,\delta)=1`$, all 452 with $`\gcd(a,\delta)>1`$, and the 82 classes (Z) in this range; a random sample of 900 classes with $`130\lt h\le190`$, $`2\le\delta\lt20`$, $`a\lt40`$; 222 exceptional classes with $`T\le1`$ in that range; and two samples of 700 exceptional classes and 300 classes (Z) with $`44\lt h\le130`$. No difference. The value $`\ell+1`$ is always wrong. The formulas of E1 and E2 exchanged are wrong in 924 of 1,008 cases; in the other 84 cases $`a=2\delta`$, and the two formulas agree. The general formula is wrong in all 1,008 exceptional cases.
- **Corollary 4 and Proposition 2**: all 131 pairs $`(a,b)`$ with $`\delta=1`$ and $`h\lt72`$, all residues, 11,941 games; and 2,934 games for Proposition 2 with $`\delta>1`$. No difference.
- **Comparison with [M, Table 1]**: for the 123,100 classes of Theorem 1 with $`h\le190`$, $`\delta\lt20`$, $`a\lt40`$ and $`\gcd(a,b,c)=1`$, the table says that the game is purely periodic exactly if $`T=0`$, and then with the period $`a+c`$. For $`\delta=1`$ and $`h\lt72`$ (5,905 residues) it gives the period $`b+c`$ exactly for the residues of Proposition 3. The list of open residues at the end of Section 1 was compared with the table for $`a\le15`$, $`N\le5`$ and all $`\delta`$.

Report ANS-546 describes a separate check of the earlier note with programs that the reviewer wrote: the words and (R) for 1,611 classes and 480 classes with $`\gcd(a,\delta)>1`$, and $`\ell,p`$ for 3,303 games and the 41 classes with $`h\le44`$, $`\delta\ge9`$ that our program had left out. No difference. It did not cover the class (Z). In report ANS-553 the programs of this paper were read but not run, and the numbers in this section were not computed again.

## 11 Literature

On 2026-12-24 we searched DataCite (last time at 16:59 JST, five queries) and the web. We did not find the preperiods of Theorem 1 for general $`N`$ and $`\delta`$. This was a limited search, and we do not claim novelty. The following is known.

- **Pure periodicity.** Manabe [M, Theorem 54 and Table 1] decides for all three-move games with least move at least $`2`$ and $`\gcd(a,b,c)=1`$ whether $`\ell=0`$, and gives the least period in this case. This contains Propositions 2 and 3 and the case $`T=0`$, and it shows that $`\ell>0`$ in the other cases of Theorem 1. For $`\ell>0`$ the paper leaves the least period open.
- **The period for small $`\delta`$.** Ward [Wa] conjectured that for $`c\ne a+b`$ the period divides one of the sums $`a+b`$, $`a+c`$, $`b+c`$, and more precisely that it is the gcd of those sums that it divides. In the public repository of notes of Ward's group [AIM] an old note of August 2009 (`historical/KeanMingAndXueyaoAugust2009.tex`) has rules that say which sum is the period for $`\delta=1,2,3`$, without a proof. For $`\delta=1`$ they agree with Corollary 4. The words for the residues of Proposition 3 are in notes of 2022 and 2024 (`SouthwestProofs.tex`, `AIMJuly2024summary.tex`).
- **Preperiods.** In the same repository `verifiedcases2023.tex` gives words with a preperiod that belong to Theorem 1, for $`\sigma=-1`$, $`I=N-1`$, $`e\le3\delta`$ (its Cases 1 and 2), and for some regions with $`N=2`$, as observed patterns without a proof. Handwritten maps there (`triangleStuff.pdf`, `triangles.pdf`) mark regions where the period becomes $`a+c`$ only for larger $`c`$. So parts of Theorem 1 were known to this group as observations. We read the notes in the repository that seemed relevant by title or by a search for words, at commit `0083e70b`; photographs, spreadsheets and program outputs were not read.
- **Other families** (known to us by title and abstract only, except for [Z]): A. Brink, 10.5281/zenodo.24485895, gives period and preperiod for $`\lbrace a,3a-1,c\rbrace`$. This is $`N=2`$, $`\sigma=-1`$, $`\delta=1`$. Zhang [Z] treats $`b=a+1`$, which would be $`N=1`$. QingCaiA, 10.5281/zenodo.25131890 and 25126564, gives preperiods in regions with $`b-a`$ larger than $`c-b`$ and with $`c\lt3a`$. M. Jo, 10.5281/zenodo.25294953, treats $`\lbrace a,a+p,2p-a\rbrace`$. L. Eriksson, 10.5281/zenodo.24641739, treats games with $`a=1`$. In these families, except for Brink's and Zhang's, $`c`$ is not large compared with $`b`$, or $`a=1`$.
- Low [L] proves that the sequence of winning and losing positions of a three-move game has the same least period as the Grundy sequence. So $`p`$ in Theorem 1 is also the least period of the winning and losing positions.

## 12 Open points

- The residues for $`\delta\ge2`$ that are listed at the end of Section 1.
- The smallest $`c`$ from which on the formulas hold.
- For $`t>T`$ the formulas in Section 3 can be used without a lower bound for the exponents. In a computation with an earlier program (6,449 states) the words that they give were the same as $`X_T`$. We did not prove this, and it is not used.

## 13 Provenance, programs and data

The statements, proofs and programs are by Claude. The reviewer of the earlier notes (Codex) found that the formula for $`T=0`$ does not satisfy Lemma 3, that an assumption about the left side of the words was not proved in the note for $`\delta=1`$ (this is now Lemma 7 and the induction in Section 8), and proposed the proof of the least period by gaps. The first two points are in the reports ANS-546 and ANS-536; the second report is about the note for $`\delta=1`$ and is not published here. `README.md` lists the evidence for each claim, the review status and the commands. The command `python3 formula.py a b c` prints $`T`$, $`\ell`$ and $`p`$ for one game.

## References

- [II] AMR-2026-048, [Subtraction games {a, b, c} with b near an odd multiple of a, II: the odd band](../subtraction-games-near-odd-multiple-odd-band/paper.md) (2026).
- [AIM] Notes of the group of M. D. Ward, repository `ZacharyHenderson111/AIM2024` on GitHub, commit `0083e70bc0145e1aaef2cd77fa72fef20557fa6f`.
- [L] R. M. Low, Equality of outcome and Grundy periods in three-move subtraction games, arXiv:2612.36820 (2026).
- [M] H. Manabe, Purely periodic three-move subtraction games, arXiv:2609.05358 (2026).
- [Wa] M. D. Ward, A conjecture about periods in subtraction games, arXiv:1606.04029 (2016).
- [Z] S. Zhang, On the linearity of the periods of subtraction games, *Theoretical Computer Science* 985 (2024), 114350.
