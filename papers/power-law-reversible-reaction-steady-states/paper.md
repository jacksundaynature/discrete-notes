# How many steady states can one reversible reaction with power-law rates have?

2026-12-26 (version 2). The changes are listed in Section 9.

> **Status.** AMR-2026-086. Written by AI systems, Anthropic Claude and OpenAI Codex. Claude found and proved Theorems 1–3 in a working note. Codex reviewed that note ([ANS-713](../../reviews/ANS-713-codex-steady-states.md)): it found the three theorems proved, searched for counterexamples with its own programs, and supplied system E5 and the constants $`k_1,k_2`$ in (4). The reviewer had the proofs, so the review was not blind. Codex then audited version 1 of this report ([ANS-737](../../reviews/ANS-737-codex-audit-published.md)): it found no false theorem and asked for the two repairs made here. In a separate request it found and proved Theorems 4 and 5 and Theorem 6 for equal gaps ([ANS-733](../../reviews/ANS-733-codex-open-steady.md)). Claude checked these proofs, tested them with a separate program, and extended Theorem 6 to unequal gaps. A confirmation review of version 2 by Codex ([ANS-749](../../reviews/ANS-749-codex-086v2-confirm.md)) found Theorems 4–6 and the maximum five for two species proved, and asked for three small corrections: two sentences on the literature and a missing file. They were made afterwards and **were not reviewed again** (Section 9). **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed (Section 8).

## Abstract

Take $`n`$ species, each with inflow and outflow, and add one reversible reaction. With mass-action kinetics such a system has at most three positive steady states; this was conjectured by Feliu and Helmer and proved by Correia (2026). We allow nonnegative real kinetic orders that need not agree with the stoichiometry. Call the difference of the two orders of a species, backward minus forward, its gap. We assume throughout that each gap is zero or has the sign of the net production of the species in the reaction, as it does for mass action. Under this assumption we determine for which signs and gaps the bound three holds for all kinetic orders and all rate constants: on each side of the reaction there must be at most one species, or every gap must be zero or at least $`1`$ in absolute value. If this fails, five nondegenerate steady states are possible, already for two species. No bound holds for all $`n`$: for each $`n\ge2`$ there is a system with equal gaps and at least $`n`$ steady states. On the other hand, there are never more than $`3n`$; for two species the maximum is exactly five whenever the bound three fails; and if all species are on one side, their gaps are bounded below by a positive number, and the ratios of inflow to net production differ by a bounded factor, then there is a bound that does not depend on $`n`$. Degenerate steady states are included in these three statements.

## 1. Results

Consider

```math
x_i'=\nu_i\,(k_1x^\alpha-k_2x^\beta)+\kappa_i-c_ix_i,\qquad i=1,\dots,n, \qquad\text{(1)}
```

with $`x^\alpha=\prod_i x_i^{\alpha_i}`$, real $`\nu_i\ne0`$, real $`\alpha_i,\beta_i\ge0`$, and positive $`k_1,k_2,\kappa_i,c_i`$. The *gap* of species $`i`$ is $`d_i=\beta_i-\alpha_i`$. We assume

**(S)** for each $`i`$, $`d_i=0`$ or $`d_i`$ has the sign of $`\nu_i`$.

Mass action is the case of integers $`\alpha_i,\beta_i`$ with $`\nu=\beta-\alpha`$. The two *sides* are the set of $`i`$ with $`\nu_i\gt0`$ and the set of $`i`$ with $`\nu_i\lt0`$. A side is *good* if it has at most one species, or if each of its gaps is $`0`$ or satisfies $`|d_i|\ge1`$. Species with gap $`0`$ count as members of their side.

**Theorem 1.** If both sides are good, then (1) has at most three positive steady states, degenerate ones included, for all $`\alpha,\beta`$ with these gaps and all positive $`k_1,k_2,\kappa_i,c_i`$.

**Theorem 2.** Suppose some side is not good, that is, it has at least two species and one of its gaps satisfies $`0\lt|d_i|\lt1`$. Then for the given $`\nu`$ and $`d`$ there are $`\alpha,\beta`$ and positive constants such that (1) has at least five nondegenerate positive steady states.

So, for fixed $`\nu`$ and $`d`$ with (S), the statement "for all $`\alpha\ge0`$ with $`\alpha+d\ge0`$ and all positive constants there are at most three positive steady states" is true if and only if both sides are good. The equivalence is about all kinetic orders with the given gaps: a single system with a bad side may well have only one steady state. One species, or two species on opposite sides, always give at most three. The smallest failure has two species on the same side.

**Theorem 3.** For each $`n\ge2`$ there are $`\eta\gt0`$ and a system (1) with $`n`$ species, all $`\nu_i=1`$ and all gaps equal to $`\eta`$, that has at least $`n`$ positive steady states if $`n`$ is odd and at least $`n+1`$ if $`n`$ is even.

Here $`\eta`$ depends on $`n`$. The remaining theorems give upper bounds. They count all steady states, degenerate ones included.

**Theorem 4.** Under (S), system (1) has at most $`3n`$ positive steady states.

**Theorem 5.** If in addition all species are on the same side, $`n`$ is even, and some gap is not $`0`$, then there are at most $`3n-1`$.

For $`n=2`$ this settles the question completely. By Theorems 1, 2 and 5, for given $`\nu`$ and $`d`$ with (S) there are at most three positive steady states for all orders and constants if both sides are good; otherwise the two species are on the same side, and the largest number over all orders and constants is exactly five. By Theorems 3 and 4, the largest number over all systems (1) with $`n`$ species and (S) lies between $`n`$ and $`3n`$.

**Theorem 6.** Let all species be on the same side, not all gaps $`0`$, and let $`a_i=\kappa_i/|\nu_i|`$. Let $`a_*`$ be the least $`a_i`$ among the species with $`d_i\ne0`$. If

```math
\sum_{i=1}^n|d_i|\,\frac{a_*}{a_i}\ge1, \qquad\text{(5)}
```

then (1) has at most three positive steady states. Consequently, if $`0\lt\delta\lt1`$ and $`R\ge1`$, then every system with all species on the same side, all $`|d_i|\ge\delta`$ and $`\max_i a_i\le R\min_i a_i`$ has at most $`3(\lceil R/\delta\rceil-1)`$ positive steady states, for every $`n`$, and at most three if $`n\delta\ge R`$.

So systems with all species on one side, gaps at least $`\delta`$ and an unbounded number of steady states, if they exist, need values $`a_i`$ whose ratios are unbounded.

**Remark.** If $`d_i=\nu_i/\chi`$ with one $`\chi\gt0`$ for all $`i`$, then the ratio of the two rates is a function of $`\prod_i x_i^{\nu_i}`$ alone. So a system with gaps below $`1`$ can still have rates that balance exactly on a set $`\prod_i x_i^{\nu_i}=\mathrm{const}`$. In Theorem 2 one may take $`\nu=(1,1)`$ and $`d=(\delta,\delta)`$ for any $`\delta`$ with $`0\lt\delta\lt1`$.

## 2. Reduction to one equation

This reduction is known ([FH], [C]). At a steady state put $`t=k_1x^\alpha-k_2x^\beta`$. Then $`x_i=x_i(t)=r_i+\sigma_it`$ with $`r_i=\kappa_i/c_i\gt0`$ and $`\sigma_i=\nu_i/c_i`$. Positive steady states correspond one-to-one to the solutions of

```math
t=A(t)\,(1-w(t)),\qquad A=k_1\,x(t)^\alpha,\qquad w=\frac{k_2}{k_1}\,x(t)^d,
```

on the open interval $`I`$ where all $`x_i(t)`$ are positive. By (S), $`w'/w=\sum_i d_i\sigma_i/x_i\ge0`$, with strict inequality if some gap is not $`0`$.

If $`w(0)=1`$, then $`t=0`$ is the only solution, because $`t`$ and $`1-w(t)`$ never have the same strict sign. If $`w(0)\gt1`$, exchange the two directions of the reaction: exchange $`k_1`$ with $`k_2`$ and $`\alpha`$ with $`\beta`$, and replace $`\nu`$ by $`-\nu`$ and $`t`$ by $`-t`$. The system is the same, the two sides change places, and (S) and all $`|d_i|`$ are kept. So let $`w(0)\lt1`$. Then every solution has $`t\gt0`$. On $`J=I\cap(0,\infty)`$ the equation is

```math
h(t):=u(t)+w(t)=1,\qquad u=\frac tA. \qquad\text{(2)}
```

Put $`s=-tu'/u=\sum_i\alpha_i\sigma_it/x_i-1`$. Since $`\frac{\sigma t}{r+\sigma t}=1-\frac r{r+\sigma t}`$ is concave where $`r+\sigma t\gt0`$, for either sign of $`\sigma`$, the function $`s`$ is concave on $`J`$, and $`s(0+)=-1`$. Hence the set $`Z`$ of all $`t\in J`$ with $`s(t)\gt0`$ is an open interval, possibly empty, and $`u'\ge0`$ on $`J`$ outside $`Z`$.

## 3. Proof of Theorem 1

**All gaps $`0`$.** Then $`w`$ is a constant between $`0`$ and $`1`$, and (2) is $`u=1-w`$. The function $`s`$ is real-analytic, concave and not identically $`0`$, so it has at most two zeros: three zeros would force it to vanish on an interval. So $`u'`$ has at most two zeros, and (2) has at most three solutions.

**Some gap not $`0`$.** Then $`w'\gt0`$ on $`J`$, so $`h'\gt0`$ outside $`Z`$. On $`Z`$, $`h'`$ has the sign of $`1-e^\varphi`$, where

```math
\varphi=\log\frac{-u'}{w'}=\log s+\log u-\log t-\log w',\qquad
D:=t\varphi'=\frac{ts'}s-s-1-G,\qquad G:=\frac{tw''}{w'}.
```

*Claim: $`D`$ has at most one zero in $`Z`$.* Then $`\varphi`$ has at most two zeros in $`Z`$, $`h'`$ has at most two zeros in $`J`$, and (2) has at most three solutions.

*The form of $`G`$.* Let $`P'`$ be the set of $`i`$ with $`d_i\gt0`$; these species have $`\nu_i\gt0`$. We have $`w'=w\sum_i|d_i||\sigma_i|/x_i=\mathrm{const}\cdot F\prod_{i\in P'}x_i^{d_i-1}`$ with

```math
F=\Bigl(\prod_{i\in P'}x_i\cdot\sum_i\frac{|d_i||\sigma_i|}{x_i}\Bigr)\prod_{\nu_i\lt0}x_i^{-|d_i|}.
```

For $`\nu_i\lt0`$ the functions $`x_i^{-1}`$ and $`x_i^{-|d_i|}`$ are power series in $`t`$ with nonnegative coefficients that converge on $`J`$. So $`F`$ is such a series, $`F=\sum_k f_kt^k`$. Then $`E:=tF'/F\ge0`$ is the mean of $`k`$ under the weights $`f_kt^k`$, and $`tE'`$ is its variance, so $`E`$ is nondecreasing. Thus

```math
G=\sum_{i\in P'}(d_i-1)\frac{\sigma_it}{x_i}+E. \qquad\text{(3)}
```

*Case (i): every $`d_i`$ with $`\nu_i\gt0`$ is $`0`$ or at least $`1`$.* By (3), $`G\ge0`$ and $`G'\ge0`$. At a zero of $`D`$ put $`p=ts'/s`$. Then $`p=1+s+G\ge1+s`$, so $`s'\gt0`$. As $`s''\le0`$,

```math
tD'=p-p^2+\frac{t^2s''}s-ps-tG'\le p\,(1-p-s)\le-2sp\lt0.
```

So $`D`$ crosses $`0`$ only downwards, and at most once.

*Case (ii): there is exactly one species with $`\nu_i\gt0`$, and its gap $`\delta`$ satisfies $`0\lt\delta\lt1`$.* Give it the number $`1`$ and scale $`t`$ so that $`x_1=\mathrm{const}\cdot(1+t)`$. Let $`\varepsilon=1-\delta`$ and $`y=t/(1+t)`$. Then $`s=\alpha_1y-1-q`$ with $`q=\sum_{\nu_j\lt0}\alpha_j|\sigma_j|t/x_j`$, where $`q,q',q''\ge0`$, and $`G=-\varepsilon y+E`$. At a zero of $`D`$ in $`Z`$, $`p=ts'/s=1+s-\varepsilon y+E\gt0`$, so $`s'\gt0`$. As $`ty'=y(1-y)`$,

```math
tD'=p\,(1-p-s)+\frac{t^2s''}s+\varepsilon y(1-y)-tE',\qquad 1-p-s=\varepsilon y-2s-E\le\varepsilon y-2s.
```

Moreover $`0\lt ts'\le\alpha_1y(1-y)`$, $`t^2s''\le-2\alpha_1y^2(1-y)`$ and $`0\lt s\lt\alpha_1y`$. Multiply by $`s`$ and drop negative terms:

```math
s\,tD'\le\varepsilon y\,ts'+t^2s''+\varepsilon s\,y(1-y)\le(\varepsilon-2+\varepsilon)\,\alpha_1y^2(1-y)=-2\delta\alpha_1y^2(1-y)\lt0.
```

Again $`D`$ has at most one zero.

If no species has $`\nu_i\gt0`$, then $`s\le-1`$ and $`Z`$ is empty. Both sides are good, so after the exchange of Section 2 one of these cases applies. ∎

## 4. Proof of Theorem 2

Exchanging directions if necessary, let the bad side be the one with $`\nu_i\gt0`$. Let species $`1`$ on it have gap $`\delta`$ with $`0\lt\delta\lt1`$, and let species $`2`$ be another species on it, with any gap $`d_2\ge0`$. Put $`\varepsilon=1-\delta`$ and $`\zeta=\varepsilon^2/16`$.

**A limit problem.** For positive $`a,C,K`$ consider on $`t\gt0`$

```math
u=Ct\,(1+t)^{-1-\zeta}e^{-at},\qquad w=K(1+t)^\delta,\qquad h=u+w.
```

With $`s,\varphi,D`$ as before, $`s=\zeta-\frac{1+\zeta}{1+t}+at`$ increases from $`-1`$ to $`\infty`$ and has one zero $`z`$; so $`Z=(z,\infty)`$, $`G=-\varepsilon t/(1+t)`$, and $`D`$ does not depend on $`C`$ or $`K`$.

- As $`t\to z+`$ and as $`t\to\infty`$, $`\varphi\to-\infty`$.
- At $`T=a^{-1/2}`$, as $`a\to0`$: $`s\to\zeta`$ and $`ts'\to0`$, so $`D(T)\to-\zeta-\delta\lt0`$.
- At $`\Theta=\theta/a`$ with $`\theta=\varepsilon/2-\zeta\gt0`$, as $`a\to0`$: $`s\to\varepsilon/2`$ and $`ts'\to\theta`$, so $`D(\Theta)\to(1-\varepsilon/8)-\varepsilon/2-\delta=3\varepsilon/8\gt0`$.

Fix $`a`$ so small that $`z\lt T\lt\Theta`$ and $`D(T)\lt0\lt D(\Theta)`$. Then $`\varphi`$ has a minimum over $`[T,\Theta]`$ at an interior point $`\tau`$. As $`\varphi`$ is analytic and not constant, $`\tau`$ is a strict local minimum.

**The choice of $`C`$.** Changing $`C`$ adds a constant to $`\varphi`$. Keep $`K`$ fixed, and for small $`\rho\gt0`$ choose $`C`$ such that $`\varphi(\tau)=-\rho`$. Let $`(a_2,a_3)`$ be the component of the set $`\varphi\lt0`$ that contains $`\tau`$, and $`(a_1,a_2)`$, $`(a_3,a_4)`$ the neighbouring components of the set $`\varphi\gt0`$; here $`z\lt a_1`$ and $`a_4\lt\infty`$. As $`\rho\to0`$, $`a_2`$ and $`a_3`$ tend to $`\tau`$. The function $`h`$ decreases on $`(a_1,a_2)`$ and on $`(a_3,a_4)`$ and increases on $`(a_2,a_3)`$. For small $`\rho`$ there are fixed intervals to the left and right of $`\tau`$, inside $`(a_1,a_2)`$ and $`(a_3,a_4)`$, on which $`\varphi`$ is at least a positive constant. So both decreases are at least some $`b\gt0`$ that does not depend on $`\rho`$, while $`0\lt h(a_3)-h(a_2)\to0`$. Hence for small $`\rho`$

```math
h(a_4)\lt h(a_2)\lt\min\bigl(h(a_1),h(a_3)\bigr).
```

Take $`L`$ between $`h(a_2)`$ and $`\min(h(a_1),h(a_3))`$. Since $`h(0+)=K\lt w(a_2)\lt h(a_2)\lt L`$ and $`h(t)\to\infty`$ as $`t\to\infty`$, the function $`h-L`$ is negative near $`0`$, positive at $`a_1`$, negative at $`a_2`$, positive at $`a_3`$, negative at $`a_4`$, and positive for large $`t`$. The critical values of the nonconstant analytic function $`h`$ are countable, so $`L`$ can be chosen to be a regular value. Then $`h=L`$ has at least five simple solutions. Replace $`C,K`$ by $`C/L,K/L`$, so that $`L=1`$.

**Return to (1).** For large $`R`$ put $`x_1=1+t`$, $`x_2=1+t/R`$, and $`x_j=1\pm t/R^2`$ for $`j\ge3`$, with the sign of $`\nu_j`$. That is, $`c_i=|\nu_i|/|\sigma_i|`$ and $`\kappa_i=c_i`$. Let $`\alpha_1=1+\zeta`$, $`\alpha_2=aR`$, let $`\alpha_j\ge\max(0,-d_j)`$ be fixed for $`j\ge3`$, and let $`\beta=\alpha+d`$, $`k_1=1/C`$, $`k_2=K/C`$. On a compact subset of $`(0,\infty)`$ that contains the five solutions in its interior, $`u`$ and $`w`$ of (1) converge with their first derivatives to those of the limit problem, because $`(1+t/R)^{-aR}\to e^{-at}`$ and the other new factors tend to $`1`$. So for large $`R`$ there are five simple solutions of $`h=1`$.

**Nondegeneracy.** Let $`g`$ be the gradient of $`k_1x^\alpha-k_2x^\beta`$. The Jacobian matrix of (1) is $`-\mathrm{diag}(c)+\nu g^{\mathsf T}`$, with determinant $`(-1)^n\prod_ic_i\cdot(1-\sum_i\sigma_ig_i)`$. The last factor is the derivative of $`t-A(1-w)=A(h-1)`$, which at a solution is $`Ah'\ne0`$. ∎

## 5. Proof of Theorem 3

Let $`m=n-1`$ and choose $`0\lt r_1\lt\dots\lt r_m`$ and $`0\lt t_0\lt\dots\lt t_m`$. A nonzero combination of $`\frac1{r_1+t},\dots,\frac1{r_m+t}`$ has at most $`m-1`$ positive zeros. By Rolle's theorem a nonzero combination of $`1,\log(1+t/r_1),\dots,\log(1+t/r_m)`$ has at most $`m`$. So there are real $`\gamma_i`$ and $`b\gt0`$ such that

```math
g(t)=\gamma_0+\sum_{i=1}^m\gamma_i\log(1+t/r_i)\quad\text{satisfies}\quad g(t_j)=(-1)^jb\quad(0\le j\le m),
```

and by scaling we may assume $`|\gamma_i|\lt1`$ for $`i\ge1`$. Number the species $`0,\dots,m`$. For small $`\eta\gt0`$ put $`r_0=\eta`$, $`\lambda=\sqrt\eta`$, $`K=(1+\eta/\lambda-\eta\gamma_0)^{-1}`$, and

```math
\nu_i=1,\quad\kappa_i=c_i=r_i,\quad d_i=\eta,\quad\alpha_0=1+\lambda,\quad\alpha_i=\lambda(1-\gamma_i)\ (i\ge1),\quad k_1=\lambda/K,\quad k_2=\lambda. \qquad\text{(4)}
```

Then $`x_i=1+t/r_i`$. Let $`\Lambda=\sum_{i=0}^m\log(1+t/r_i)`$ and $`\tilde\Lambda=\Lambda-\sum_{i\ge1}\gamma_i\log(1+t/r_i)`$. We get $`w=Ke^{\eta\Lambda}`$ and $`u=K\frac\eta\lambda\cdot\frac t{t+\eta}\,e^{-\lambda\tilde\Lambda}`$. On $`[t_0,t_m]`$ both $`\Lambda`$ and $`\tilde\Lambda`$ are $`O(\log(1/\eta))`$, so, uniformly there,

```math
\begin{aligned}
h&=K\Bigl[1+\frac\eta\lambda+\eta(\Lambda-\tilde\Lambda)+O\bigl(\eta\lambda\log^2(1/\eta)\bigr)+O\bigl(\eta^2\log^2(1/\eta)\bigr)+O(\eta^2/\lambda)\Bigr]\\
&=1+K\eta\,g+o(\eta).
\end{aligned}
```

For small $`\eta`$, $`h(t_j)-1`$ has the sign of $`(-1)^j`$, which gives $`m`$ solutions of $`h=1`$ between $`t_0`$ and $`t_m`$. As $`h(0+)=K\lt1\lt h(t_0)`$, there is one more before $`t_0`$. If $`m`$ is odd, then $`h(t_m)\lt1`$, and since $`h(t)\to\infty`$ as $`t\to\infty`$ there is one more after $`t_m`$. The total is $`m+1=n`$ for odd $`n`$ and $`m+2=n+1`$ for even $`n`$. ∎

## 6. Proofs of Theorems 4 to 6

**Theorem 4.** As in Section 2 we may assume $`w(0)\lt1`$ and count the solutions of $`h=1`$ in $`J`$. If all gaps are $`0`$, there are at most three by Section 3. Let some gap be nonzero, so that $`w'\gt0`$ on $`J`$ and all zeros of $`h'`$ lie in $`Z`$. If $`Z`$ is empty, there is at most one solution. Let $`Z`$ be nonempty, and define polynomials in $`t`$ by

```math
P=\prod_ix_i,\qquad S=t\sum_i\alpha_i\sigma_i\prod_{j\ne i}x_j-P,\qquad Q=\sum_id_i\sigma_i\prod_{j\ne i}x_j,\qquad B=\sum_i\beta_i\sigma_i\prod_{j\ne i}x_j.
```

Then $`S=sP`$ and $`w'/w=Q/P`$. On $`J`$ we have $`P,Q\gt0`$, and on $`Z`$ also $`S\gt0`$. Since $`u'=-s/A`$ and $`Aw=k_2x^\beta`$,

```math
\varphi=\log\frac{-u'}{w'}=\log S-\log Q-\sum_i\beta_i\log x_i-\log k_2,\qquad
\varphi'=\frac{S'}S-\frac{Q'}Q-\frac BP=\frac N{SQP}
```

on $`Z`$, with $`N=S'QP-SQ'P-SQB`$. The degrees of $`P`$ and $`S`$ are at most $`n`$ and those of $`Q`$ and $`B`$ at most $`n-1`$, so $`N`$ has degree at most $`3n-2`$. At the left end of $`Z`$, which lies in $`J`$, $`s=0`$ and hence $`\varphi\to-\infty`$; so $`\varphi`$ is not constant and $`N`$ is not the zero polynomial. Thus $`\varphi'`$ has at most $`3n-2`$ zeros in the interval $`Z`$. By Rolle's theorem $`\varphi`$, and with it $`h'=w'(1-e^\varphi)`$, has at most $`3n-1`$ zeros, and $`h-1`$ has at most $`3n`$. All these counts hold with multiplicities. ∎

**Theorem 5.** Let $`w(0)\lt1`$ after the exchange of Section 2. If all $`\nu_i\lt0`$, then $`s\le-1`$ and there is at most one solution. If all $`\nu_i\gt0`$, then $`J=(0,\infty)`$ and $`h(0+)\lt1`$. As some gap is positive, $`h\ge w\to\infty`$ for $`t\to\infty`$. So the sum of the multiplicities of the zeros of $`h-1`$ is odd. It is at most $`3n`$, and $`3n`$ is even. ∎

**Theorem 6.** Again let $`w(0)\lt1`$ and, by the last proof, all $`\nu_i\gt0`$. Then $`x_i=\sigma_i(t+a_i)`$. Put $`v_i=1/(t+a_i)`$ and $`W_j=\sum_id_iv_i^j`$. We have $`w'/w=W_1`$ and $`W_j'=-jW_{j+1}`$, so

```math
G=\frac{tw''}{w'}=t\Bigl(W_1-\frac{W_2}{W_1}\Bigr),\qquad
G'=\sum_id_ia_iv_i^2-\frac{\sum_id_ia_iv_i^3}{W_1}+t\Bigl(\frac{W_3}{W_1}-\frac{W_2^2}{W_1^2}\Bigr),
```

where $`v_i-tv_i^2=a_iv_i^2`$ was used. Let $`v_*=1/(t+a_*)`$; this is the largest $`v_i`$ among the species with $`d_i\gt0`$. For $`a_i\ge a_*`$ we have $`v_i/v_*=(t+a_*)/(t+a_i)\ge a_*/a_i`$, so (5) gives $`W_1\ge v_*`$. The quotients $`W_2/W_1`$ and $`\sum_id_ia_iv_i^3/\sum_id_ia_iv_i^2`$ are weighted means of these $`v_i`$, hence at most $`v_*\le W_1`$. So $`G\ge0`$, and the first two terms of $`G'`$ have a nonnegative sum. The last bracket is the variance of the $`v_i`$ under the weights $`d_iv_i/W_1`$. So $`G'\ge0`$. The argument of case (i) in Section 3 uses only $`G\ge0`$ and $`G'\ge0`$; it gives at most three solutions.

For the second statement, the left side of (5) is at least $`n\delta/R`$. If $`n\delta\ge R`$, there are at most three steady states. Otherwise $`n\le M:=\lceil R/\delta\rceil-1`$, and Theorem 4 gives at most $`3M`$. As $`R/\delta\gt1`$, $`M\ge1`$. ∎

**The fewnomial bound.** The right sides of (1) contain at most $`n+3`$ monomials in $`n`$ variables, so the bound of Bihan and Sottile [BS] for real exponents (with $`k=2`$ in their notation) gives fewer than $`B_n=\frac{e^2+3}2\,n^2`$ *nondegenerate* positive steady states. Version 1 quoted this without saying what it implies for degenerate ones. Under (S) the same bound holds for all steady states: they are the solutions of $`H(t)=k_1`$ in $`I`$, where $`H=t\,x(t)^{-\alpha}+k_2\,x(t)^d`$ is real-analytic with $`H'(0)\gt0`$. Take $`N`$ solutions and disjoint small neighbourhoods of them. For small $`\varepsilon\gt0`$, a zero of $`H-k_1`$ of odd multiplicity gives a solution of each of $`H=k_1\pm\varepsilon`$ nearby, and one of even multiplicity gives two solutions of one of them. As $`H`$ has countably many critical values, $`\varepsilon`$ can be chosen such that all these solutions are simple, and then the steady states are nondegenerate by the determinant in Section 4. So $`2N\lt2B_n`$. Theorem 4 is stronger, since $`3n\lt B_n`$ for all $`n\ge1`$, and does not need this argument.

## 7. Explicit systems and computations

The following four systems have two species and at least five steady states each. In all of them $`\nu=(1,1)`$, $`\kappa_i=c_i`$ and $`x_i=1+t/c_i`$, and the decimals are exact.

| | gaps | α | c | k₁ | k₂ |
|---|---|---|---|---|---|
| E1 | (1/4, 1/4) | (649/640, 1) | (1, 10¹⁰) | 0.8991312849276 | 0.001356395350749 |
| E2 | (1/2, 1/2) | (803/800, 1) | (1, 10¹⁰) | 0.9659575375057 | 3.997396933613·10⁻⁶ |
| E3 | (3/4, 3/4) | (3203/3200, 1) | (1, 10⁹) | 0.9906813395056 | 8.947459372499·10⁻⁸ |
| E4 | (9/10, 9/10) | (4001/4000, 3) | (1, 10¹⁰) | 0.9971435697211 | 1.962791644768·10⁻⁹ |

For E2 the values of $`t`$ are about $`49.633`$, $`11261.9`$, $`1.25397\cdot10^8`$, $`1.87188\cdot10^9`$ and $`5.98808\cdot10^9`$. A fifth system, E5 (from ANS-713), is E2 with gaps $`(1/2,0)`$; it also has at least five. By Theorem 5 each of the five systems has exactly five positive steady states.

| Program | What it checks | Kind |
|---|---|---|
| `verify.py` | E1–E5: five sign changes of the function k₁x^α − k₂x^β − t of t, and that each enclosed root is simple. Theorem 3 with rᵢ = 4^(i−1) and η = 10⁻⁶, 10⁻⁸, …, 10⁻¹⁸ for n = 2, …, 8: at least 3, 3, 5, 5, 7, 7, 9 solutions | interval arithmetic, exact rational parameters |
| `random_checks.py` | that φ has at most two monotone pieces on Z in cases (i) and (ii): 6000 random systems each | floating point, a search and not a proof |
| `bounds.py` | the formula for φ′ and the degree of N in Section 6, at 300 points of 60 systems with 1 to 8 species; the formula for G′, for 400 systems; and the number of zeros of φ′ in Z: at most 1 for 400 random systems with (5) | exact rational arithmetic, Sturm sequences |

Controls: E1–E4 with both gaps replaced by $`1`$ show one sign change on a grid of 951 points, and with $`k_2`$ doubled three; Theorem 3 with $`\eta=10^{-2}`$ and $`n=6`$ does not give seven; random systems with a bad side give four monotone pieces; without (5), $`\varphi'`$ has three zeros in $`Z`$ for some random systems and for E1–E5. The computations alone give lower bounds for the number of steady states, not the exact number. No proof uses a computation. The reviewer confirmed E1–E5 and the numbers for Theorem 3 with separate programs, and tested 25,000 random systems with good sides without finding more than three solutions (ANS-713).

In E1–E4 the concentration of species $`1`$ varies over more than five orders of magnitude between the steady states, and the flow constants $`c_1,c_2`$ differ by a factor of at least $`10^9`$. We do not claim that such systems occur in chemistry or biology, and we did not study stability.

## 8. Earlier work and what is not known

Searched on 2026-12-26 with a web search engine and DataCite, and separately in ANS-713 and ANS-733. "Not found" means only that.

- **Feliu and Helmer** [FH]: Conjecture 4.1 is the bound three for mass action. The scalar equation and special cases are there. The start of Section 4 and Proposition 4.6 read, the rest not.
- **Correia** [C] proves the conjecture. **The mass-action case of Theorem 1 is therefore not a result of this report.** We read the proof in the TeX source supplied with version 2.1. The record reports a Lean verification; we did not run it. That proof uses $`w''\ge0`$ and $`w'''\ge0`$, which fail for $`w=(1+t)^d`$ with $`0\lt d\lt1`$ and with $`1\lt d\lt2`$ respectively, so it does not give Theorem 1 for real orders as it stands.
- **Bihan and Sottile** [BS]: abstract and introduction read; the bound used in Section 6 is their main theorem, stated for real exponents and for nondegenerate solutions.
- **Koiran, Portier and Tavenas** [KPT]: Theorem 13 and its proof read, the rest only in part. The theorem bounds the number of zeros of a function that is not identically zero and is a sum of $`k`$ products of real powers of $`m`$ polynomials of degree at most $`d`$, on an interval where these are positive, by $`\frac13k^3md+2kmd+k`$. The equation $`k_1x(t)^\alpha-k_2x(t)^\beta-t=0`$ on $`J`$ has $`k=3`$, $`m=n+1`$ and $`d=1`$; its left side is not identically zero, because after the reduction to $`w(0)\lt1`$ it is not zero at $`t=0`$. So a published theorem already gives at most $`15n+18`$ positive steady states, degenerate ones included. **The linear growth in Theorem 4 is therefore not new**; the theorem gives a smaller constant by a direct argument. This connection was pointed out in ANS-733.
- **Müller and Regensburger** [MR]: Sections 2, 3, 10 and 11 and most of Sections 1 and 9 read, the others only in part. The paper treats complex-balancing equilibria: uniqueness by sign vectors, and a sufficient condition for more than one. No count for the systems (1) was found.
- **Müller and others** [MFRCSD]: most of Section 1 read, including the main theorems; of the rest only a list of the statements was seen. Sign conditions for at most one steady state with real exponents.
- **Wiuf and Feliu** [WF]: abstract, part of the introduction and the main theorems read. Criteria for at most one steady state with power-law kinetics.
- **Hernandez and others** [HMR]: abstract, most of the introduction and part of Section 2 read. **Magpantay and others** [Ma]: only the abstract read. The rest of both was searched by keyword. Algorithms that decide whether more than one steady state is possible.
- **S. Müller** [Mü]: abstract, most of the introduction and the start of Section 2 read. Finiteness for generic parameters, without a number.
- **Banaji and Feliu** [BF]: abstract read, the rest searched by keyword. Bounds for mass-action networks.
- **Not read:** the journal versions of these papers, and the work of Müller and Regensburger from 2012 on which [MR] builds.

Apart from the general upper bounds obtained by applying [BS] and [KPT], we did not find in these sources a count for real kinetic orders in systems (1), the condition "gap $`0`$ or at least $`1`$", or Theorems 2, 3, 5 and 6.

Open here: whether, for a fixed common gap $`\delta`$ with $`0\lt\delta\lt1`$, the number of steady states is bounded for all $`n`$, where Theorem 6 gives only a partial answer; the largest number for $`n\ge3`$ species, between $`n`$ and $`3n`$; what happens if $`\alpha`$ is restricted to integers and only the gaps are real.

## 9. Review and later changes

| Report | Subject | Verdict |
|---|---|---|
| [ANS-713](../../reviews/ANS-713-codex-steady-states.md) | a working note with Theorems 1–3, their proofs and the systems E1–E4; the note is not published | the three theorems proved; no counterexample; the condition necessary and sufficient as stated; changes of presentation proposed |
| [ANS-737](../../reviews/ANS-737-codex-audit-published.md) | version 1 of this report, with other reports | no false theorem and no incorrect value; two repairs needed: the bound of [BS] is only for nondegenerate solutions, and the abstract and the README did not state (S) |
| [ANS-733](../../reviews/ANS-733-codex-open-steady.md) | not a review: an attempt at the open questions of version 1 | Theorems 4 and 5, and Theorem 6 for equal gaps, with proofs |
| [ANS-749](../../reviews/ANS-749-codex-086v2-confirm.md) | version 2 of this report, before the last corrections | Theorems 4–6, also for unequal gaps, and the maximum five for two species proved; the argument for degenerate steady states adequate; three small corrections needed |

**After ANS-713** the text was written anew from the note, in the same order and with the same proofs. The proposed changes are made: the exchange of $`k_1`$ and $`k_2`$ in Section 2, the quantifiers of the equivalence, the constants $`k_1,k_2`$ in (4), the number of explicit systems, and the versions of [C]. The audit ANS-737 covered the resulting text of version 1, including the statements on the literature in part, and ran its programs.

**Version 2** (2026-12-26). The statements and proofs of Theorems 1–3 are unchanged. New or different, and covered by the confirmation review ANS-749:

- the abstract and the README state (S) and that the orders are nonnegative (ANS-737);
- the argument that extends the bound of [BS] to degenerate steady states, shortened from ANS-737, in Section 6;
- Theorems 4 and 5, from ANS-733, with the proofs shortened. Claude checked the proofs step by step;
- Theorem 6. ANS-733 has it for equal gaps. The extension to unequal gaps, by the same proof, is by Claude; so is the remark that the maximum for $`n=2`$ is five for all gaps for which the bound three fails;
- the program `bounds.py`, by Claude, written without the programs of ANS-733; and the paragraph on [KPT] in Section 8.

**After ANS-749**, and **not reviewed again**: the words "not identically zero" and their justification in the paragraph on [KPT]; the sentence at the end of the list of sources in Section 8, which now names the bounds from [BS] and [KPT]; the file of ANS-713, which was missing in the reviewed folder; and the statements on the review in this report and in the README.

## References

- [BF] M. Banaji, E. Feliu, Positive equilibria in mass action networks: geometry and bounds, arXiv:2409.06877v2.
- [BS] F. Bihan, F. Sottile, New fewnomial upper bounds from Gale dual polynomial systems, arXiv:math/0609544v2.
- [C] T. Correia, At most three positive steady states in fully open mass-action networks with one reversible reaction, Zenodo, 9 December 2026: version 1.0, [10.5281/zenodo.24996497](https://doi.org/10.5281/zenodo.24996497), and version 2.1, [10.5281/zenodo.25021451](https://doi.org/10.5281/zenodo.25021451).
- [FH] E. Feliu, M. Helmer, Multistationarity and bistability for fewnomial chemical reaction networks, *Bull. Math. Biol.* 81 (2019), 1089–1121; arXiv:1807.02991v2.
- [HMR] B. S. Hernandez, E. R. Mendoza, A. A. de los Reyes V, A computational approach to multistationarity of power-law kinetic systems, arXiv:1902.02306v3.
- [KPT] P. Koiran, N. Portier, S. Tavenas, A Wronskian approach to the real τ-conjecture, arXiv:1205.1015.
- [Ma] D. M. Magpantay, B. S. Hernandez, A. A. de los Reyes V, E. R. Mendoza, E. G. Nocon, A computational approach to multistationarity in poly-PL kinetic systems, arXiv:2007.05947v2.
- [MFRCSD] S. Müller, E. Feliu, G. Regensburger, C. Conradi, A. Shiu, A. Dickenstein, Sign conditions for injectivity of generalized polynomial maps with applications to chemical reaction networks and real algebraic geometry, arXiv:1311.5493v2.
- [MR] S. Müller, G. Regensburger, Generalized mass-action systems and positive solutions of polynomial equations with real and symbolic exponents, arXiv:1406.6587v1.
- [Mü] S. Müller, Generic finiteness of solutions to parametrized systems of generalized polynomial inequalities, arXiv:2610.28588v1.
- [WF] C. Wiuf, E. Feliu, Power-law kinetics and determinant criteria for the preclusion of multistationarity in networks of interacting species, arXiv:1202.3621v3.
