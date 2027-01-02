# Labeled chip-firing on the quarter-plane: the extremal boundary grows like a + ρ√a

2027-01-02 (version 1)

> **Status.** AMR-2027-016, version 1. Written by AI systems: Anthropic Claude obtained the results and wrote the proofs, the programs and this text. One review was made by a separate Anthropic Claude session ([CLA-017](../../reviews/CLA-017-claude-review-AMR-2027-016.md), a summary; Section 9); it is a system of the same family as the author, so this is not an independent check in the usual sense. **Not peer reviewed. No human has checked any proof, computation or citation.**
>
> **What is known and what is new.** Inagaki, Khovanova and Luo [IKL] introduced the boundary $`h(a)`$, gave the recurrence on which everything here rests, and proved $`a+2\le h(a)\le2a+1`$ for $`a\ge1`$. Their paper does not ask for a better estimate; we noticed the gap between the two bounds ourselves. The bounds of Theorem 1, the limit in Theorem 2 and the estimates in Theorem 3 are ours as far as we know. Section 8 says what was searched and what could not be read.
>
> **What rests on what.** All three theorems have written proofs. They start from the recurrence of [IKL]; we read [IKL] only through excerpts (Section 8), and therefore include a short proof of the recurrence. Theorems 2 and 3 also use a known maximum principle for viscosity solutions [CIL, Theorem 8.3], which we cite from general knowledge, because its full statement could not be opened. Theorem 3 needs a few values of explicit functions, which were computed in floating point. The value $`\rho\approx0.949`$ is numerical and not proved. Nothing here was formalized in a proof assistant.

## Abstract

Chips with labels $`1,\dots,N`$ start at the origin of the quarter-plane. A move takes two chips at the same point and sends the one with the smaller label one step to the right and the other one step up. A chip that reaches $`(a,b)`$ has label at least $`b+1`$. Let $`h(a)`$ be the largest $`b`$ for which the label $`b+1`$ can reach $`(a,b)`$. Inagaki, Khovanova and Luo proved $`a+2\le h(a)\le2a+1`$. We show that the lower bound is right to leading order, and that the correction is a square root: $`h(a)=a+\Theta(\sqrt a)`$, with the explicit upper bound $`h(a)<a+\sqrt a+3`$. Moreover $`(h(a)-a)/\sqrt a`$ converges. The limit $`\rho`$ is the farthest point that the support of the solution reaches in the equation $`V_t=\frac12\lfloor V_{xx}\rfloor`$ with a step as initial value, which is the scaling limit of repeated averaging with rounding down. We show $`0.591<\rho<0.965`$, where the last step is a floating-point evaluation of explicit functions; numerically $`\rho\approx0.949`$.

## 1. Results

**The game.** We use the setting of [IKL]. Chips $`1,\dots,N`$ start at $`(0,0)`$. A move chooses two chips at a point $`(a,b)`$ and sends the smaller one to $`(a+1,b)`$ and the larger one to $`(a,b+1)`$. Let $`\mu(a,b)`$ be the smallest label that can reach $`(a,b)`$ in a finite game, for any $`N`$. Then $`\mu(a,b)\ge b+1`$ [IKL, Lemma 16], and

```math
h(a)=\max\{b:\ \mu(a,b)=b+1\}.
```

For $`m\ge1`$ let $`C_m`$ be defined by $`C_m(a,0)=m`$ for $`a\ge0`$, $`C_m(-1,b)=0`$ for $`b\ge1`$, and

```math
C_m(a,b)=\Big\lfloor\tfrac12\big(C_m(a,b-1)+C_m(a-1,b)\big)\Big\rfloor\qquad(a\ge0,\ b\ge1).\qquad(1)
```

**Fact** ([IKL, Lemma 19 and Theorem 21]). $`\mu(a,b)=\min\{m\ge1:C_m(a,b)>0\}`$.

*Proof.* This is the idea of [IKL] as we understand it, in our words. For $`b=0`$ both sides are 1. Fix $`m`$ and call the labels $`1,\dots,m`$ small. In a game let $`D(a,b)`$ be the number of small chips that enter row $`b`$ at a point $`(a',b)`$ with $`a'\le a`$; for $`b=0`$ all chips enter at the origin, so $`D(a,0)=\min(m,N)`$ for $`a\ge0`$. Let $`a\ge0`$, $`b\ge1`$. The small chips that visit $`(a,b-1)`$ have entered row $`b-1`$ at a first coordinate at most $`a`$ and have not gone up at a first coordinate less than $`a`$, so their number is at most $`D(a,b-1)-D(a-1,b)`$. A small chip that goes up from $`(a,b-1)`$ is paired there with a smaller chip that goes right. So at most half of the small visitors go up, and $`D(a,b)-D(a-1,b)\le\frac12(D(a,b-1)-D(a-1,b))`$. By induction $`D\le C_m`$. Hence if $`C_m(a,b)=0`$, no small chip reaches $`(a,b)`$, and $`\mu(a,b)>m`$.

Conversely let $`C_m(a,b)>0`$ and $`N=2^K`$ with $`2^K\ge m`$, $`K\ge a+b`$. Fire the points in the order of their distance from the origin. At each point sort all chips and fire the first with the second, the third with the fourth, and so on. The point $`(a',b')`$ with $`a'+b'=n\le K`$ then receives $`\binom n{a'}2^{K-n}`$ chips, an even number for $`n<K`$. If $`s`$ of the chips at a point are small, exactly $`\lfloor s/2\rfloor`$ small chips go up. So now $`D=C_m`$ at all points with $`a+b\le K`$. Since $`D(a,b)>0`$, a small chip enters row $`b`$ at some $`(a',b)`$ with $`a'\le a`$. The smallest chip at each point goes right, so a small chip reaches $`(a,b)`$. ∎

So $`h(a)`$ is the largest $`b`$ with $`C_{b+1}(a,b)>0`$. From here on only (1) is used. For $`a\ge1`$ it is proved in [IKL, Proposition 29] that $`a+2\le h(a)\le2a+1`$.

Let $`Q(z)=\frac1{\sqrt{2\pi}}\int_z^\infty e^{-s^2/2}\,ds`$ and

```math
c_0=\max_{0<\tau<1}\sqrt\tau\;Q^{-1}(\tau/2)=0.5757\ldots,
```

where the maximum is at $`\tau_0=0.2338\ldots`$.

**Theorem 1.** For every $`a\ge1`$ we have $`h(a)<a+\sqrt a+3`$. There is a constant $`K`$ with $`h(a)\ge a+c_0\sqrt a-K`$ for all $`a`$.

**Theorem 2.** The limit $`\rho=\lim_{a\to\infty}(h(a)-a)/\sqrt a`$ exists. It is

```math
\rho=\sup\{x:\ V(t,x)>0\ \text{for some}\ 0<{}t<2\},
```

where $`V:(0,2)\times\mathbb R\to[0,1]`$ is the unique continuous viscosity solution (Section 4) of

```math
V_t=\tfrac12\lfloor V_{xx}\rfloor\qquad(2)
```

with $`Q(x/\sqrt t)-t/2\le V(t,x)\le Q(x/\sqrt t)`$, $`V(t,x)=0`$ for $`x\ge\sqrt2`$ and $`V(t,x)=1-t/2`$ for $`x\le-\sqrt2`$. Uniformly on compact sets of $`(0,2)\times\mathbb R`$, $`\frac1mC_m(a,b)\to V(t,x)`$ if $`a+b=tm`$ and $`b-a=x\sqrt m`$ up to rounding. Moreover $`V(t,x)+V(t,-x)=1-t/2`$.

**Theorem 3.** $`0.591<\rho<0.965`$.

Let $`g(b)=\min\{a:\mu(a,b)=b+1\}`$, the other form of the boundary in [IKL]. We show at the end of Section 2 that $`g(b)\le a`$ if and only if $`b\le h(a)`$. So $`h(g(b))\ge b>h(g(b)-1)`$, and Theorem 2 gives $`g(b)=b-\rho\sqrt b+o(\sqrt b)`$.

**Idea.** Write $`n=a+b`$ and $`y=b-a`$. Then (1) says that the values on one antidiagonal are the averages, rounded down, of neighbouring values on the one before: a discrete heat flow that starts from a step of height $`m`$. Without rounding, the step would spread over the width $`\sqrt n`$. With rounding, a profile whose second differences are 0 or 1 does not move, so the right end of the flow does not come back, and numerically it stops after a time of order $`m`$ at a place $`y\approx\rho\sqrt m`$. We need the value at $`b=m-1`$, where $`n\approx2m`$. At that time the flow has lost almost all of its height, but Lemma 5 shows that the frozen end still decides.

## 2. Exact solutions and comparison

For a function $`f`$ on points $`(a,b)`$ let $`(Mf)(a,b)=\lfloor\frac12(f(a,b-1)+f(a-1,b))\rfloor`$. The points $`(a,b-1)`$ and $`(a-1,b)`$ are the *parents* of $`(a,b)`$. We call $`f`$ a *solution* (*subsolution*, *supersolution*) at a point if $`f=Mf`$ ($`f\le Mf`$, $`f\ge Mf`$) there. All functions are integer-valued unless we say otherwise.

**Lemma 1.** Let $`R`$ be a set of points on which $`a+b`$ is bounded below. If $`f`$ is a subsolution and $`g`$ a supersolution on $`R`$, and $`f\le g`$ at all parents of points of $`R`$ that do not lie in $`R`$, then $`f\le g`$ on $`R`$.

*Proof.* Induction on $`a+b`$, since $`M`$ is monotone. ∎

**Lemma 2.** (i) If $`B:\mathbb Z\to\mathbb Z`$ has all second differences $`B(y+1)-2B(y)+B(y-1)`$ in $`\{0,1\}`$, then $`f(a,b)=B(b-a)`$ is a solution. (ii) If $`f`$ is a solution and $`L`$ an integer, then $`u(a,b)=L-b-f(a,b)`$ is a solution.

*Proof.* (i) The parents of a point with $`b-a=y`$ have the values $`B(y-1)`$ and $`B(y+1)`$, whose sum is $`2B(y)`$ or $`2B(y)+1`$. (ii) Let $`s`$ be the sum of $`f`$ over the parents. The sum of $`u`$ over the parents is $`2(L-b)+1-s`$. Half of it, rounded down, is $`L-b+\lfloor\frac{1-s}2\rfloor=L-b-\lfloor\frac s2\rfloor`$. ∎

Let $`T(j)=j(j+1)/2`$ for $`j\ge0`$ and $`T(j)=0`$ for $`j<0`$. The second differences of $`T`$ are 0 or 1. Let $`k=k(m)`$ be the least integer with $`T(k)\ge m`$; so $`k=\sqrt{2m}+O(1)`$.

**Lemma 3.** Let $`a\ge0`$ and $`b\ge1`$. If $`b-a\ge k`$, then $`C_m(a,b)=0`$. If $`b\le m`$, then $`0\le C_m(a,b)\le m-b`$, and if also $`b-a\le2-k`$, then $`C_m(a,b)=m-b`$.

*Proof.* By Lemma 2, $`T(k-(b-a))`$ is a solution. On $`b=0`$ it is at least $`T(k)\ge m`$, and on $`a=-1`$ it is at least 0. So it is at least $`C_m`$ by Lemma 1, and it vanishes for $`b-a\ge k`$. Clearly $`C_m\ge0`$. Let $`u(a,b)=m-b-C_m(a,b)`$ for $`0\le b\le m`$. This is a solution with

```math
u(a,0)=0\quad(a\ge0),\qquad u(-1,b)=m-b\quad(1\le b\le m).\qquad(3)
```

These values are not negative, so $`u\ge0`$. The solution $`T(b-a+k-2)`$ is at least 0 on $`b=0`$; for $`a=-1`$ and $`b\ge1`$ we have $`b-a\ge2`$, so it is at least $`T(k)\ge m`$. So $`u\le T(b-a+k-2)`$, which vanishes for $`b-a\le2-k`$. ∎

The function $`u`$ counts what is missing from the maximal value $`m-b`$, and by (3) it follows the same rule as $`C_m`$, with the two sides of the quadrant exchanged. This gives an approximate symmetry.

**Lemma 4.** Let $`a\ge0`$ and $`1\le b\le m`$. Then $`C_m(a,b)+C_m(b-1,a+1)\ge m-b`$. If $`b-a\le k`$, then $`C_m(a,b)+C_m(b-1,a+1)\le m-b+k-1`$.

*Proof.* Let $`C'(a,b)=C_m(b-1,a+1)`$ for $`a\ge-1`$, $`b\ge0`$, $`(a,b)\ne(-1,0)`$. Exchanging the two coordinates exchanges the two parents, so $`C'`$ is a solution for $`a\ge0`$, $`b\ge1`$, and $`C'(a,0)=0`$, $`C'(-1,b)=m`$. Comparing with (3) gives $`u\le C'`$, the first claim.

For the second claim let $`R`$ be the set of points with $`a\ge0`$, $`1\le b\le m`$ and $`b-a\le k-1`$. We show $`C'\le u+k-1`$ on $`R`$, and for $`b-a=k`$. If $`b-a=k`$ and $`1\le b\le m`$, then $`C_m(a,b)=0`$ by Lemma 3 (or by definition if $`a=-1`$), so $`u=m-b`$. The point $`(b-1,a+1)`$ has the difference $`(a+1)-(b-1)=2-k`$ and $`a+1\le m`$, so $`C'(a,b)=m-a-1`$ by Lemma 3, or by definition if $`a=-1`$. Hence $`C'-u=b-a-1=k-1`$. The remaining parents of points of $`R`$ outside $`R`$ have $`b=0`$, where $`C'=u=0`$, or $`a=-1`$ and $`b+1\le k-1`$, where $`C'-u=b\le k-2`$. Since $`u+k-1`$ is a solution, Lemma 1 gives the claim on $`R`$. ∎

**Lemma 5** (one antidiagonal decides). Let $`n_1\ge y_0\ge1`$ be integers. Suppose that

```math
C_m(a,b)\ge\min\big(m-b,\ y_0-(b-a)\big)\qquad\text{for all}\ a\ge0,\ 0\le b\le m\ \text{with}\ a+b=n_1.
```

Then $`C_m(a,b)\ge1`$ for all $`a\ge0`$, $`1\le b\le m-1`$ with $`a+b\ge n_1`$ and $`b-a\le y_0-1`$.

*Proof.* Let $`w(a,b)=\min(m-b,\max(0,y_0-(b-a)))`$ for $`0\le b\le m`$. We claim that $`w`$ is a subsolution for $`1\le b\le m`$. This is clear where $`w=0`$, since $`w\ge0`$. Otherwise $`w=\min(f,g)`$ with $`f=m-b\ge1`$ and $`g=y_0-b+a\ge1`$. At the parent $`(a,b-1)`$ the value of $`w`$ is $`\min(f+1,g+1)=w(a,b)+1`$, and at the parent $`(a-1,b)`$ it is $`\min(f,g-1)\ge w(a,b)-1`$. So the average is at least $`w(a,b)`$.

Let $`R`$ be the set of points with $`a\ge0`$, $`1\le b\le m`$, $`a+b>n_1`$. Its parents outside $`R`$ are of three kinds. On $`a+b=n_1`$, $`a\ge0`$, we have $`w\le C_m`$ by assumption and $`C_m\ge0`$. On $`b=0`$ we have $`w\le m=C_m`$. If $`a=-1`$, then $`b\ge n_1+1\ge y_0+1`$, so $`w=0`$. By Lemma 1, $`w\le C_m`$ on $`R`$. On $`a+b=n_1`$ this holds by assumption. If $`b\le m-1`$ and $`b-a\le y_0-1`$, then $`w\ge1`$. ∎

**Full-line form.** Put $`n=a+b`$ and $`y=b-a`$, so that $`b=(n+y)/2`$ and $`n\equiv y`$ modulo 2. For $`n\ge0`$ let $`v_n(y)=C_m(a,b)`$ if $`a\ge0`$ and $`b\ge1`$, $`v_n(y)=m`$ if $`b\le0`$, and $`v_n(y)=0`$ if $`a<0`$ (these cases exclude each other since $`n\ge0`$). One checks that

```math
v_0(y)=m\ \text{for}\ y\le0,\quad v_0(y)=0\ \text{for}\ y>0,\qquad v_n(y)=\Big\lfloor\tfrac12\big(v_{n-1}(y-1)+v_{n-1}(y+1)\big)\Big\rfloor\quad(n\ge1).
```

So $`v_n`$ is nonincreasing in $`y`$. Let $`S_n`$ be the simple random walk with steps $`\pm1`$, $`S_0=0`$. The function $`mP(S_n\ge y)`$ satisfies the same recurrence without rounding and has the same initial values. Rounding down loses 0 or $`\frac12`$ at each step. By induction on $`n`$,

```math
mP(S_n\ge y)-\tfrac n2\ \le\ v_n(y)\ \le\ mP(S_n\ge y).\qquad(4)
```

**The two forms of the boundary.** First, $`C_m(a,b)\le C_m(a+1,b)`$ for $`a\ge0`$, because $`v_{n+1}(y-1)\ge v_n(y)`$ by the recurrence and monotonicity. Second, $`C_{m+1}(a,b+1)\le C_m(a,b)`$ for $`a,b\ge0`$: as functions of $`(a,b)`$ both sides are solutions for $`a\ge0`$, $`b\ge1`$; for $`b=0`$ we have $`C_{m+1}(a,1)\le m`$ by Lemma 3, and for $`a=-1`$ both are 0. So if $`C_{b+2}(a,b+1)>0`$, then $`C_{b+1}(a,b)>0`$, and $`\mu(a,b)=b+1`$ holds exactly for $`0\le b\le h(a)`$. By the first inequality it holds for a given $`b`$ exactly for $`a\ge g(b)`$. So $`g(b)\le a`$ if and only if $`b\le h(a)`$.

## 3. Proof of Theorem 1

*Upper bound.* Let $`m\ge2`$ and let $`j`$ be the least positive integer with $`j(j+1)\ge m+k-2`$. We claim

```math
C_m(a,b)=0\qquad\text{if}\ a\ge0,\ 1\le b\le m,\ b-a\ge j+1.\qquad(5)
```

For a point $`(b-1,b)`$ with $`1\le b\le m`$ Lemma 4 reads $`2C_m(b-1,b)\le m-b+k-1\le m+k-2`$. So $`C_m\le T(j)`$ at these points. Let $`R`$ be the set of points with $`a\ge0`$, $`b\le m`$ and $`b-a\ge2`$. Its parents outside $`R`$ have $`b-a=1`$ or $`a=-1`$. At the former the solution $`T(j+1-(b-a))`$ has the value $`T(j)\ge C_m`$, and at the latter $`C_m=0`$. So $`C_m\le T(j+1-(b-a))`$ on $`R`$, and (5) follows.

Let $`a\ge1`$, $`d=h(a)-a`$ and $`m=h(a)+1=a+d+1`$. Since $`C_m(a,m-1)>0`$, (5) gives $`d\le j`$. We have $`T(k-1)<m`$, so $`(k-\frac12)^2<2m+\frac14`$ and $`k<\sqrt{2m}+0.57`$ (as $`m\ge2`$). If $`j\ge2`$, then $`(j-1)j<m+k-2`$, so $`(j-\frac12)^2<m+\sqrt{2m}<(\sqrt m+0.71)^2`$ and $`j<\sqrt m+1.21`$; this also holds for $`j=1`$. So $`d<\sqrt{a+d+1}+1.21`$. If $`d\ge1.21`$, we square and get $`d^2-3.42\,d+0.4641<a`$, that is, $`(d-1.71)^2<a+2.46`$. Therefore $`d<1.71+\sqrt{a+2.46}\le\sqrt a+1.71+(\sqrt{3.46}-1)<\sqrt a+3`$. If $`d<1.21`$, there is nothing to show.

*Lower bound.* Let $`\tau_0`$ be as above, $`z_0=Q^{-1}(\tau_0/2)`$, so $`c_0=\sqrt{\tau_0}z_0`$. In this proof $`c,c',\dots`$ are positive constants. For $`m`$ large let $`n_1=\lfloor\tau_0m\rfloor`$ and $`y_0=\lfloor c_0\sqrt m\rfloor-K_1`$ with a constant $`K_1`$ to be chosen. We check the assumption of Lemma 5. Consider a point with $`a+b=n_1`$, $`0\le b\le m`$, and let $`y=b-a`$. If $`b=0`$ or $`y\le2-k`$, then $`C_m=m-b`$. If $`y\ge y_0`$, the right side is not positive. Let $`2-k<y<y_0`$. By the Berry–Esseen theorem $`|P(S_n\ge y)-Q(y/\sqrt n)|\le c/\sqrt n`$, and $`y_0/\sqrt{n_1}\le z_0-c'K_1/\sqrt m+c''/m`$. By (4) and monotonicity in $`y`$, for $`m`$ large in terms of $`K_1`$,

```math
v_{n_1}(y)\ge v_{n_1}(y_*)\ge m\Big(\frac{\tau_0}2+\frac{c'''K_1-c''''}{\sqrt m}\Big)-\frac{\tau_0m}2=(c'''K_1-c'''')\sqrt m,
```

where $`y_*\in\{y_0,y_0+1\}`$ has the parity of $`n_1`$. Since $`y_0-y\le y_0+k\le3\sqrt m`$ for large $`m`$, it suffices to choose $`K_1`$ with $`c'''K_1-c''''\ge3`$. So Lemma 5 applies for $`m\ge m_0`$: $`C_m(a,m-1)\ge1`$ if $`a\ge0`$, $`a+m-1\ge n_1`$ and $`m-1-a\le y_0-1`$. For large $`a`$ put $`m=a+\lfloor c_0\sqrt a\rfloor-K_1`$. Then $`m-1-a\le y_0-1`$ and $`a+m-1\ge n_1`$. So $`\mu(a,m-1)=m`$ and $`h(a)\ge m-1\ge a+c_0\sqrt a-K_1-2`$. Small $`a`$ are covered by enlarging $`K`$. ∎

## 4. The limit equation

**Definition.** Let $`O\subseteq(0,2)\times\mathbb R`$ be open. A continuous function $`V`$ on $`O`$ is a *subsolution* of (2) if for every $`\varphi`$ that is continuously differentiable in $`t`$ and twice in $`x`$, and every local maximum $`(t_0,x_0)`$ of $`V-\varphi`$, we have $`\varphi_t\le\frac12\lfloor\varphi_{xx}\rfloor`$ at $`(t_0,x_0)`$. It is a *supersolution* if at every local minimum of $`V-\varphi`$ we have $`\varphi_t\ge\frac12(\lceil\varphi_{xx}\rceil-1)`$. A *viscosity solution* is both.

Here $`\lfloor\cdot\rfloor`$ and $`\lceil\cdot\rceil-1`$ are the upper and the lower semicontinuous form of the floor function; they differ only at integers. We shall use

```math
\lfloor X\rfloor\le\lceil Y\rceil-1\qquad\text{if}\ X<{}Y,\qquad(6)
```

which holds because $`\lfloor X\rfloor\le X<Y\le\lceil Y\rceil`$ and the outer terms are integers.

**Why this equation.** The next lemma is the discrete reason for (2): a quadratic profile with second derivative strictly between $`k`$ and $`k+1`$ moves with the speed $`k/2`$.

**Lemma 6.** Let $`\kappa\in\mathbb R\setminus\mathbb Z`$, $`k=\lfloor\kappa\rfloor`$ and $`\beta,\gamma\in\mathbb R`$. There is an integer-valued function $`w_n(y)`$ on all $`n,y\in\mathbb Z`$ with $`n\equiv y`$ modulo 2 such that $`w_n(y)=\lfloor\frac12(w_{n-1}(y-1)+w_{n-1}(y+1))\rfloor`$ and

```math
\Big|w_n(y)-\Big(\frac\kappa2y^2+\beta y+\gamma+\frac k2n\Big)\Big|\le3|y|+2.
```

*Proof.* For $`0<\theta<1`$ and $`\beta'\in\mathbb R`$ let $`q:\mathbb Z\to\mathbb Z`$ be defined by $`q(0)=0`$ and $`q(y+1)-q(y)=\lfloor\theta y+\beta'\rfloor`$. Its second differences $`\lfloor\theta y+\beta'\rfloor-\lfloor\theta(y-1)+\beta'\rfloor`$ are 0 or 1, and $`|q(y)-\frac\theta2y^2-\beta'y|\le2|y|`$, since $`\sum_{i=0}^{y-1}(\theta i+\beta')=\frac\theta2y^2+\beta'y-\frac\theta2y`$ for $`y>0`$, and similarly for $`y<0`$.

For an integer $`i`$ the function $`i(y^2+n)`$ is equal to the average of its values at $`(n-1,y\pm1)`$, so it can be added to any solution. If $`k=2i`$ is even, put $`\theta=\kappa-2i`$, $`\beta'=\beta`$ and $`w_n(y)=q(y)+i(y^2+n)+\lfloor\gamma\rfloor`$. This is a solution by Lemma 2 (i). If $`k=2i-1`$ is odd, put $`\theta=2i-\kappa`$, $`\beta'=-\beta`$ and $`w_n(y)=i(y^2+n)-\frac{n+y}2-q(y)+\lfloor\gamma\rfloor`$. This is a solution by Lemma 2 (i) and (ii), and the coefficient of $`n`$ is $`i-\frac12=\frac k2`$. The error is at most $`2|y|+1`$ in the first case and $`2|y|+\frac{|y|}2+1`$ in the second. ∎

**Rescaling.** For $`0<t<2`$ and $`x\in\mathbb R`$ let $`V_m(t,x)=\frac1mv_n(y)`$, where $`n=\lfloor tm\rfloor`$ and $`y`$ is the largest integer with $`y\le x\sqrt m`$ and $`y\equiv n`$ modulo 2.

**Lemma 7.** Every sequence $`m\to\infty`$ has a subsequence along which $`V_m`$ converges uniformly on compact subsets of $`(0,2)\times\mathbb R`$. Every limit $`V`$ is continuous, nonincreasing in $`x`$, and satisfies

```math
Q(x/\sqrt t)-\tfrac t2\le V(t,x)\le Q(x/\sqrt t),\quad V(t,x)=0\ (x\ge\sqrt2),\quad V(t,x)=1-\tfrac t2\ (x\le-\sqrt2),\quad0\le V\le1-\tfrac t2.\qquad(7)
```

*Proof.* The map $`v_{n-1}\mapsto v_n`$ is monotone and commutes with the addition of integers, so it does not increase the supremum distance of two functions. It also commutes with translations. Let $`0<s<2`$ and $`n_0=\lfloor sm\rfloor`$. For $`n\ge n_0`$ and an integer $`i\ge0`$ we get from (4)

```math
0\le v_n(y)-v_n(y+2i)\le\sup_z\big(v_{n_0}(z)-v_{n_0}(z+2i)\big)\le m\sup_zP(z\le S_{n_0}<{}z+2i)+\frac{n_0}2\le\frac{c\,mi}{\sqrt{n_0}}+\frac{n_0}2,
```

and similarly, for an integer $`l\ge0`$,

```math
|v_{n+2l}(y)-v_n(y)|\le\sup_z|v_{n_0+2l}(z)-v_{n_0}(z)|\le m\sup_z|P(S_{n_0+2l}\ge z)-P(S_{n_0}\ge z)|+\frac{n_0}2+l\le\frac{c\,m(\sqrt l+1)}{\sqrt{n_0}}+\frac{n_0}2+l .
```

For the last step one conditions on the last $`2l`$ steps of the walk, whose sum has expected absolute value at most $`\sqrt{2l}`$. Also $`v_{n+1}(y)`$ differs from $`v_n(y-1)`$ and $`v_n(y+1)`$ by at most $`v_n(y-1)-v_n(y+1)+1`$. Dividing by $`m`$, we see that for $`t,t'\in[s,2)`$

```math
|V_m(t,x)-V_m(t',x')|\le2s+c_s\big(|x-x'|+\sqrt{|t-t'|}\big)+\varepsilon_m(s),\qquad\varepsilon_m(s)\to0\ (m\to\infty).\qquad(8)
```

Here the term $`l/m\approx|t-t'|/2`$ is absorbed in the square root. Given $`\sigma>0`$ and points with $`t,t'\ge\sigma`$, we may use (8) with any $`s\le\sigma`$. So the $`V_m`$ are asymptotically equicontinuous on $`[\sigma,2)\times\mathbb R`$, and the theorem of Arzelà and Ascoli, in its version for such sequences of functions that need not be continuous, gives the convergent subsequences and the continuity. The bounds (7) follow from (4), the central limit theorem and Lemma 3, because $`k=\sqrt{2m}+O(1)`$ and $`(m-b)/m=1-\frac t2+O(m^{-1/2})`$ for bounded $`x`$; where $`b\ge1`$ and $`b\le m`$ hold for large $`m`$. ∎

**Lemma 8.** Every limit $`V`$ in Lemma 7 is a viscosity solution of (2) on $`(0,2)\times\mathbb R`$.

*Proof.* Let $`V-\varphi`$ have a local maximum at $`(t_0,x_0)`$, and suppose that $`\varphi_t>\frac12\lfloor\varphi_{xx}\rfloor`$ there. Let $`k=\lfloor\varphi_{xx}(t_0,x_0)\rfloor`$ and choose $`\kappa`$ with $`\varphi_{xx}(t_0,x_0)<\kappa<k+1`$; so $`\lfloor\kappa\rfloor=k`$. We may assume $`\varphi(t_0,x_0)=V(t_0,x_0)`$. Let

```math
\psi(t,x)=V(t_0,x_0)+\tfrac k2(t-t_0)+\varphi_x(t_0,x_0)(x-x_0)+\tfrac\kappa2(x-x_0)^2 .
```

By Taylor's formula and since $`\varphi_t>\frac k2`$ and $`\varphi_{xx}<\kappa`$ at the point, there are $`r,c>0`$ with

```math
V\le\varphi\le\psi-c\big((t_0-t)+(x-x_0)^2\big)\qquad\text{for}\ t_0-r^2\le t\le t_0,\ |x-x_0|\le r .
```

Take $`w`$ from Lemma 6 with this $`\kappa`$, with $`\beta=\varphi_x(t_0,x_0)\sqrt m`$ and $`\gamma=m(V(t_0,x_0)-\frac12cr^2)`$, and shift it: let $`\tilde w_n(y)=w_{n-n_*}(y-y_*)`$, where $`n_*=\lfloor t_0m\rfloor`$ and $`y_*`$ belongs to $`(t_0,x_0)`$ as in the definition of $`V_m`$. In the box the error in Lemma 6 is $`O(r\sqrt m)+O(1)`$, so $`\frac1m\tilde w=\psi-\frac12cr^2+O(m^{-1/2})`$ there, with the same rescaling. On the parabolic boundary of the box, where $`t`$ is close to $`t_0-r^2`$ or $`|x-x_0|`$ is close to $`r`$, we have $`V\le\psi-cr^2+o(1)`$. So for large $`m`$ of the subsequence $`v_n\le\tilde w_n`$ there, and by monotonicity (induction on $`n`$ as in Lemma 1) in the whole box. At $`(n_*,y_*)`$ this gives $`V(t_0,x_0)\le V(t_0,x_0)-\frac12cr^2`$ in the limit, a contradiction.

The proof for a local minimum is the same with reversed signs: if $`\varphi_t<\frac12(\lceil\varphi_{xx}\rceil-1)`$, let $`k=\lceil\varphi_{xx}\rceil-1`$ and choose $`\kappa`$ with $`k<\kappa<\varphi_{xx}`$. ∎

**Lemma 9.** Let $`V`$ and $`U`$ be continuous on $`(0,2)\times\mathbb R`$ and satisfy (7). If $`V`$ is a subsolution and $`U`$ a supersolution of (2), then $`V\le U`$.

*Proof.* Let $`0<s<T'<2`$. At $`t=s`$ we have $`V-U\le\frac s2`$ by (7). We show $`V-U\le\frac s2`$ on $`[s,T')\times\mathbb R`$; then $`s\to0`$ and $`T'\to2`$ give the claim. Suppose that $`V-U>\frac s2`$ somewhere there. By (7) such a point has $`|x|<\sqrt2`$. For small $`\delta,\lambda>0`$ let $`W(t,x)=V(t,x)+\delta x^2-\frac\lambda{T'-t}`$. If $`\delta`$ and $`\lambda`$ are small enough, $`\sup(W-U)>\frac s2+4\delta`$ over $`[s,T')\times[-2,2]`$, while $`W-U\le\frac s2+4\delta`$ for $`t=s`$ and $`W-U\le4\delta`$ for $`\sqrt2\le|x|\le2`$. For $`N>0`$ consider

```math
W(t,x)-U(t,x')-\tfrac N2(x-x')^2\qquad\text{on}\ [s,T')\times[-2,2]^2 .
```

Since $`V`$ and $`U`$ are bounded, it tends to $`-\infty`$ for $`t\to T'`$, so it has a maximum point $`(t_N,x_N,x_N')`$, and $`x_N-x_N'\to0`$ for $`N\to\infty`$. By continuity the limit points of $`(t_N,x_N)`$ are maximum points of $`W-U`$. So for large $`N`$ we have $`t_N>s`$ and $`|x_N|,|x_N'|<2`$. We apply [CIL, Theorem 8.3] to $`W`$ and $`-U`$. Its condition on the time derivatives holds: for the elements $`(\tau,p,X)`$ of the parabolic superjets of $`W`$ and of $`-U`$ the definition gives upper bounds for $`\tau`$ in terms of $`X`$, namely $`\tau\le\frac12\lfloor X-2\delta\rfloor`$ and $`\tau\le-\frac12(\lceil-X\rceil-1)`$. The theorem gives numbers $`\tau,X,Y`$ with $`X\le Y`$ such that, with $`p=N(x_N-x_N')`$,

```math
\Big(\tau+\frac\lambda{(T'-t_N)^2},\ p-2\delta x_N,\ X-2\delta\Big)\in\bar{\mathcal P}^{2,+}V(t_N,x_N),\qquad(\tau,p,Y)\in\bar{\mathcal P}^{2,-}U(t_N,x_N').
```

The inequalities in the definition pass to the closures of the semijets, because $`\lfloor\cdot\rfloor`$ is upper and $`\lceil\cdot\rceil-1`$ lower semicontinuous. So, by (6) and $`X-2\delta<Y`$,

```math
\tau+\frac\lambda{(T'-t_N)^2}\le\tfrac12\lfloor X-2\delta\rfloor\le\tfrac12(\lceil Y\rceil-1)\le\tau ,
```

a contradiction. ∎

## 5. Proof of Theorem 2

By Lemmas 7, 8 and 9 all limits of subsequences of $`V_m`$ agree. So $`V_m`$ converges to a function $`V`$, which is the unique viscosity solution of (2) with (7). In Theorem 2 we listed the conditions of (7) without $`0\le V\le1-\frac t2`$, which the proof of Lemma 9 does not use. The symmetry follows from Lemma 4 after division by $`m`$: for $`|x|<\sqrt2`$ and large $`m`$ it says $`0\le V_m(t,x)+V_m(t,-x)-(1-\frac t2)+o(1)\le O(m^{-1/2})`$, because $`(a,b)\mapsto(b-1,a+1)`$ keeps $`n`$ and sends $`y`$ to $`2-y`$; for $`|x|\ge\sqrt2`$ it is part of (7).

Let $`\rho`$ be defined as in the theorem. By (7), $`V(t,0)\ge\frac12-\frac t2>0`$ for $`t<1`$, and by continuity $`0<\rho\le\sqrt2`$.

*Lower bound.* Let $`0<x_0<\rho`$. Since $`V`$ is nonincreasing in $`x`$, there are $`t_1\in(0,2)`$, $`x_1>x_0`$ and $`\eta>0`$ with $`V(t_1,x)\ge2\eta`$ for all $`x\le x_1`$ and $`V_m(t_1,x)\ge\eta`$ for $`x\le x_1`$ and large $`m`$. Let $`n_1=\lfloor t_1m\rfloor`$ and $`y_0=\lfloor x_0\sqrt m\rfloor`$. We check the assumption of Lemma 5 on $`a+b=n_1`$. If $`b=0`$ or $`b-a\le2-k`$, then $`C_m=m-b`$ by definition or Lemma 3. If $`2-k<b-a<y_0`$, then $`C_m(a,b)\ge\eta m\ge y_0+k\ge y_0-(b-a)`$ for large $`m`$. If $`b-a\ge y_0`$, the right side is not positive. So $`C_m(a,m-1)\ge1`$ if $`a+m-1\ge n_1`$ and $`m-1-a\le y_0-1`$. For large $`a`$ we put $`m=a+\lfloor x_0\sqrt a\rfloor-1`$; then $`m\ge a`$, both conditions hold, and $`h(a)\ge m-1\ge a+x_0\sqrt a-3`$.

*Upper bound.* Let $`x_1\ge0`$ and $`\omega>0`$ with $`V(t,x_1)\le\omega`$ for all $`t\in(0,2)`$. We claim

```math
\limsup_{a\to\infty}\frac{h(a)-a}{\sqrt a}\le x_1+\sqrt{2\omega}.\qquad(9)
```

Let $`\varepsilon>0`$, and let first $`x_1>0`$. For large $`m`$ we have $`C_m(a,b)\le(\omega+\varepsilon)m`$ at all points with $`a\ge0`$, $`1\le b\le m`$ and $`b-a\in\{y_1,y_1+1\}`$, $`y_1=\lceil x_1\sqrt m\rceil`$. Indeed, if $`a+b\le sm`$ with a small $`s`$, this follows from (4) and $`P(S_n\ge x_1\sqrt m)\le s/x_1^2`$; if $`sm\le a+b\le(2-\varepsilon)m`$, from uniform convergence and monotonicity in $`x`$; if $`a+b\ge(2-\varepsilon)m`$, from $`C_m\le m-b\le m-\frac{a+b}2\le\frac\varepsilon2m`$. Let $`j`$ be the least integer with $`T(j)\ge(\omega+\varepsilon)m`$. As in the proof of (5), comparison with $`T(j+y_1+1-(b-a))`$ on the points with $`b-a\ge y_1+2`$ gives $`C_m(a,b)=0`$ for $`b-a\ge y_1+j+1`$, $`b\le m`$. With $`m=h(a)+1`$ and $`b=m-1`$ it follows that $`h(a)-a\le y_1+j\le(x_1+\sqrt{2(\omega+\varepsilon)}+o(1))\sqrt m`$, and $`m=a+O(\sqrt a)`$, because $`h(a)-a\le k(m)=O(\sqrt m)`$ by Lemma 3. This proves (9) for $`x_1>0`$. For $`x_1=0`$ we apply it to small positive $`x_1`$, since $`V(t,\cdot)`$ is nonincreasing.

For $`x_1>\rho`$ we may take $`\omega`$ arbitrarily small. So the upper limit is at most $`\rho`$, and with the lower bound Theorem 2 is proved. ∎

Theorem 1 follows again in the weaker form $`c_0\le\rho\le1`$: by symmetry $`V(t,0)=\frac12-\frac t4\le\frac12`$, and (9) with $`x_1=0`$ gives $`\rho\le1`$.

## 6. Proof of Theorem 3

Let $`E(u)=(1+2u^2)\,\mathrm{erfc}(u)-\frac2{\sqrt\pi}ue^{-u^2}`$, where $`\mathrm{erfc}(u)=2Q(\sqrt2u)`$. We have $`E(0)=1`$, $`0<E\le1`$ for $`u\ge0`$, and $`tE(x/\sqrt{2t})`$ solves $`w_t=\frac12w_{xx}`$ for $`x>0`$ with the boundary values $`w(t,0)=t`$ and $`w(0,x)=0`$. Let

```math
Z(t,x)=Q\Big(\frac x{\sqrt t}\Big)-\frac t4E\Big(\frac x{\sqrt{2t}}\Big),\qquad z(t,x)=Q\Big(\frac x{\sqrt t}\Big)+\frac t4E\Big(\frac x{\sqrt{2t}}\Big)-\frac t2 .
```

Then $`Z_t=\frac12Z_{xx}`$, $`z_t=\frac12z_{xx}-\frac12`$ and $`Z(t,0)=z(t,0)=\frac12-\frac t4=V(t,0)`$.

**Lemma 10.** $`z\le V\le Z`$ for $`0<t<2`$ and $`x\ge0`$.

*Proof.* We have $`Z\ge0`$ for $`0<t<2`$, $`x\ge0`$, by the maximum principle for the heat equation: $`Z`$ is bounded and tends to 0 for $`x\to\infty`$, its boundary values $`\frac12-\frac t4`$ are positive, its initial values for $`x>0`$ are 0, and near the corner $`Z\ge Q-\frac t4\ge-\frac t4`$. Let $`0<s<T'<2`$ and $`\varepsilon,\lambda>0`$. Suppose that $`V-\varphi`$ with $`\varphi=Z+\frac s4+\varepsilon(t-s)+\frac\lambda{T'-t}`$ is positive somewhere on $`[s,T')\times[0,2]`$. It is not positive for $`t=s`$, because $`V\le Q(x/\sqrt t)\le Z+\frac t4`$; for $`x=0`$; and for $`x=2`$, where $`V=0`$. So it has a positive maximum at an interior point. There $`\varphi_t\le\frac12\lfloor\varphi_{xx}\rfloor\le\frac12Z_{xx}=Z_t<\varphi_t`$, a contradiction. Let $`\varepsilon,\lambda,s\to0`$ and $`T'\to2`$.

For $`z\le V`$ we argue in the same way with $`V-\varphi`$, $`\varphi=z-\frac{3s}4-\varepsilon(t-s)-\frac\lambda{T'-t}`$. For $`t=s`$ we have $`V\ge Q-\frac s2\ge z-\frac{3s}4`$; for $`x=0`$ we have $`V=z`$; for $`x=2`$ we have $`V=0`$ and $`z\le Q(2/\sqrt t)-\frac t4\le0`$, because $`Q(u)\le\frac1{2u^2}`$ for $`u>0`$ by Chebyshev's inequality and symmetry. At an interior negative minimum $`\varphi_t\ge\frac12(\lceil\varphi_{xx}\rceil-1)\ge\frac12(z_{xx}-1)=z_t>\varphi_t`$, a contradiction. ∎

*Proof of Theorem 3.* Put $`x=0.06`$, $`r=x/\sqrt t`$ and $`\phi=-Q'`$. Differentiating, one finds

```math
Z_t(t,x)=\frac{x\,\phi(r)}{2t^{3/2}}-\frac12Q(r),\qquad\text{so}\quad Z_t>0\iff r^3\,\frac{\phi(r)}{Q(r)}>x^2 .
```

The function $`\phi/Q`$ is increasing, so $`Z(\cdot,x)`$ first increases and then decreases. Its derivative is positive at $`t=0.143`$ and negative at $`t=0.1431`$. So the maximum lies between, and there $`|Z_t|\le\frac{x\,\phi(0)}{2t^{3/2}}+\frac14<0.5`$. With $`Z(0.143,x)=0.409406`$ (rounded) the maximum is less than $`0.40947`$, and (9) gives $`\rho\le0.06+\sqrt{2\cdot0.40947}<0.965`$. Further, $`z(0.273,\,0.591)=0.00015\ldots>0`$. So $`V(0.273,x)>0`$ for $`x`$ slightly larger than $`0.591`$, and $`\rho>0.591`$. The four values used here (two signs, $`Z(0.143,x)`$ and $`z(0.273,0.591)`$) are floating-point evaluations (`checks.py`), and the margins are far larger than the rounding errors. ∎

## 7. Numerical values and questions

Table 1 gives exact values of $`h(a)`$, computed from (1) with integers. Table 2 gives $`g(m-1)`$, the least $`a`$ with $`C_m(a,m-1)>0`$, for larger $`m`$. So $`h(g(m-1))\ge m-1>h(g(m-1)-1)`$.

*Table 1.*

| $`a`$ | 1 | 10 | 100 | 1000 | 2000 | 5000 | 10000 | 20000 | 50000 |
|---|---|---|---|---|---|---|---|---|---|
| $`h(a)-a`$ | 2 | 4 | 10 | 31 | 43 | 68 | 95 | 135 | 213 |
| $`(h(a)-a)/\sqrt a`$ | 2.000 | 1.265 | 1.000 | 0.980 | 0.962 | 0.962 | 0.950 | 0.955 | 0.953 |

*Table 2.*

| $`m`$ | $`g(m-1)`$ | $`m-1-g(m-1)`$ | ratio to $`\sqrt{g(m-1)}`$ |
|---|---|---|---|
| $`10^4`$ | 9904 | 95 | 0.9546 |
| $`10^6`$ | 999050 | 949 | 0.9495 |
| $`10^7`$ | 9996997 | 3002 | 0.9495 |
| $`4\cdot10^7`$ | 39993996 | 6003 | 0.9492 |

For $`m=10^7`$ the point up to which $`C_m>0`$ moves to $`b-a\approx0.949\sqrt m`$ during $`a+b\le0.23\,m`$ and then does not change until the row $`b=m-1`$ is reached. The profiles $`V_m`$ for $`m=10^6`$ and $`m=10^7`$ differ by at most $`0.002`$ at the points that we printed (`output/front.txt`).

1. Is there a closed expression for $`\rho`$? Is there a proof that the free boundary stops at a finite time $`t<2`$, as the numbers suggest ($`t\approx0.23`$)?
2. Is $`h(a)-a-\rho\sqrt a`$ bounded? For all $`1\le a\le50000`$ the computation gives $`h(a)\ge a+0.949\sqrt a`$. Is $`h(a)\ge a+\rho\sqrt a`$ always?
3. Near the boundary $`\mu(a,b)`$ is only slightly larger than $`b+1`$. What is the shape of the region where $`\mu(a,b)\le b+1+s`$ for large $`s`$?

## 8. Prior work and searches

* [IKL] is the source. The only version listed in the copy of the arXiv page that we saw is version 1 (20 November 2026). We could not open the PDF directly. We read Definition 7, Lemmas 16, 19 and 28, Theorem 21, Proposition 29 and Table 1 through an automatic reader that gives excerpts and paraphrases, twice and with the same result. According to it the paper contains no section of open problems and no asymptotic statement about $`h`$. Two earlier sessions had read the same passages and found the same. For this reason Section 1 contains a proof of the Fact. We also tested it on small cases: it agrees with a direct simulation of consecutive pairing with $`2^{12}`$ chips for $`a+b\le8`$ and with all possible games of up to 6 chips (`checks.py`).
* The array $`\mu(a,b)`$ is sequence A397913 of the OEIS according to [IKL]. We did not open the entry.
* The method of Section 4 (a monotone scheme, compactness, a comparison principle) is that of Barles and Souganidis. We know [CIL] and [BS] from general knowledge. In this session we could confirm the setting of [CIL, Theorem 8.3], but not read its full statement.
* We searched for the equation (2), for averaging with rounding down on a line, for load balancing with rounding, and for papers that cite [IKL] or improve Proposition 29. We found related topics (discrete load balancing, parabolic equations with very singular diffusion, a paper on the asymptotics of the Tchoukaillon array, arXiv:2608.17517), but not equation (2) in this role and no estimate of $`h(a)`$. The literature on load balancing with rounding is large, and we only saw lists of search results.

Nine searches were made by earlier sessions and nine by this one, all on 2027-01-02. Lists of citing papers were not consulted.

## 9. Computation and review

`bash run_checks.sh` needs g++ with C++17 and Python 3, and takes about 20 seconds on four cores. It computes $`h(a)`$ for $`a\le20000`$, tests Lemmas 3 and 4 for all $`m\le300`$, tests Lemmas 5 and 6 and the Fact on small cases with a separate program, evaluates the constants, and computes Table 2 up to $`m=10^7`$. The option `--full` adds $`a\le50000`$ and $`m=4\cdot10^7`$ (about two and a half minutes). Apart from the constants in Theorems 1 and 3 all computations use integers.

One separate Anthropic Claude session reviewed the first draft on 2027-01-02. It was told that the draft might be wrong, and it worked without the web and without our programs. So the statements about the literature were not checked by it. It read every proof and found no error in a theorem, a lemma or a constant. With its own programs it obtained all entries of Tables 1 and 2, checked Theorem 1 (upper bound) and $`h(a)\ge a+0.949\sqrt a`$ for $`a\le50085`$, Lemmas 3, 4 and 5 for all $`m\le60`$, Lemma 6 for about 300 random profiles, the Fact for all games with at most 7 chips, the constants, and the convergence of $`V_m`$ on a grid.

It reported gaps, which were corrected: the maximum in the proof of Theorem 3 was only read off from a grid; the relation between $`g`$ and $`h`$ was used without proof; the status block did not say that [IKL] and [CIL] had been read only in part; some sentences said that the free boundary stops, which is not proved; the constant in (8) was too small; and some details in Lemma 9 and after Theorem 2 were missing. The proof of the Fact in Section 1, the paragraph on $`g`$ and $`h`$ and the argument for the maximum in Theorem 3 were added after the review. The corrected text was not reviewed again. No human has checked anything.

## References

* [BS] G. Barles, P. E. Souganidis, *Convergence of approximation schemes for fully nonlinear second order equations*, Asymptotic Analysis 4 (1991), 271-283 (not read in this session).
* [CIL] M. G. Crandall, H. Ishii, P.-L. Lions, *User's guide to viscosity solutions of second order partial differential equations*, Bulletin of the American Mathematical Society 27 (1992), 1-67, arXiv:math/9207212 (see Section 8).
* [IKL] R. Inagaki, T. Khovanova, A. Luo, *Labeled chip-firing on ordered directed graphs*, arXiv:2611.25137, 2026.
