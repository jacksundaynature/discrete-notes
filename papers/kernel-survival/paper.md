# Maximum survival probability at fixed kernel mass

2026-12-27 (version 1)

> **Status.** AMR-2026-385, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proofs are analytic. The grid computations are numerical illustrations. Nothing in Lean. A separate OpenAI Codex session ([ANS-3179](../../reviews/ANS-3179-codex-review-AMR-2026-385.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee checked the two-type reduction and the optimizer argument. The overlap reviewer independently rebuilt the concave hull and matched the four grid values. No proof repair was required. The publication edits received no further referee review. No human has checked anything. There is no formal proof or claim of novelty.

## Abstract

We answer Question 7.1 of Hladký, Hng and Limbach [1] by a maximum over chords of an explicit two-parameter set in the plane. At every positive mass one can attain the maximum using at most two disjoint complete bipartite components. The reduction assigns each edge between surviving types a two-type branching process using the survival probabilities at its endpoints. We give a finite approximation with uniform error, determine the first logarithmic correction at small mass, and show that at and above a sufficient threshold the optimizers are exactly the kernels of constant degree.

## 1. Question and answer

Hladký, Hng and Limbach [1, §7.3, printed p. 44] ask

> **Question 7.1.** Suppose that $`a>0`$. Among all $`L^\infty`$-kernels with $`\|W\|_1=a`$, find the supremum of $`\mathbf P[|\mathfrak X_W|=\infty]`$.

As in [1, §1.1, p. 4], a kernel on a standard Borel probability space $`(X,\mu)`$ is a symmetric measurable function $`W:X^2\to[0,\infty)`$. Its mass is $`\int W\,d\mu^2`$. Each competing kernel is essentially bounded, with the bound allowed to depend on the kernel. The root has type law $`\mu`$. Individuals reproduce independently, with children of a type-$`x`$ individual forming a Poisson point process of intensity $`W(x,y)\,d\mu(y)`$. We optimize the probability of an infinite tree, allowing reducible kernels. The interval with Lebesgue measure suffices for our constructions.

**Theorem 1 (proved).** Put $`P(t)=1-e^{-t}`$. For $`0<t\le u<\infty`$ set $`p=P(t)`$, $`q=P(u)`$ and

```math
 B(t,u)=\frac{2tu}{tp+uq},\qquad
 S(t,u)=\frac{pq(t+u)}{tp+uq}.
```

Let $`E`$ consist of the origin and all these pairs $`(B,S)`$. The requested supremum is

```math
 M(a)=\max\left\{\theta s_1+(1-\theta)s_2:
 (b_i,s_i)\in E,\quad 0\le\theta\le1,\quad
 \theta b_1+(1-\theta)b_2=a\right\}.
```

Thus one takes a point of cost $`a`$ or interpolates between two points straddling $`a`$. An optimizer exists with at most four type classes. Section 3 gives finite formulas converging uniformly to this answer.

Britton and Trapman [2, Theorem 3.1] optimize the Poissonian random graph with independent vertex weights and product kernel $`xy/\mu`$, where $`\mu`$ there denotes the mean weight. Their optimum uses a single positive weight and possibly zero. Section 5 exhibits a strict improvement over all mixtures of regular components, including that construction. The barely supercritical comparison discussed in [1, §7.3] fixes distance from a kernel's own critical scaling, whereas the constraint here fixes its integral.

## 2. Proof of Theorem 1

### Survival and the two-type construction

Write $`T_W f(x)=\int W(x,y)f(y)\,d\mu(y)`$. We work up to null sets and may truncate at the essential bound, since the root law and all offspring intensities for almost every parent type ignore the affected null sets by Fubini. Starting with $`f_0=1`$, the probabilities of reaching generation $`n`$ satisfy $`f_{n+1}=P(T_W f_n)`$ by Poisson thinning. They decrease to the survival function $`f`$ since every finite generation is almost surely finite. Bounded convergence and monotonicity give

```math
 f=P(T_W f),\qquad \mathbf P[|\mathfrak X_W|=\infty]=\int f\,d\mu.
```

For the general survival equation see [Bollobás, Janson and Riordan, Theorems 6.2 and 3.17](https://arxiv.org/pdf/math/0504589#page=38). Iteration from one dominates every fixed point in $`[0,1]`$, so this is the greatest such solution.

For a positive parameter pair take $`r=t/q`$ and $`d=u/p`$. Give two parts measures $`d/(r+d)`$ and $`r/(r+d)`$, with kernel $`r+d`$ across the parts in both directions and zero elsewhere. The two offspring means are $`r,d`$. The survival equations $`x=P(ry),\ y=P(dx)`$ have solution $`(p,q)`$. The composition $`x\mapsto P(rP(dx))`$ is strictly concave and vanishes at zero, so its ratio to $`x`$ decreases strictly for $`x>0`$. There is only one positive solution, which must be the greatest. The mass and survival are respectively $`2rd/(r+d)=B`$ and $`(dp+rq)/(r+d)=S`$.

The zero kernel realizes the origin. For a finite mixture, place each component of positive weight $`w`$ on an interval of length $`w`$, rescale its coordinates to the unit interval and divide its values by $`w`$. Set interactions between intervals to zero. The offspring means are preserved and both quantities average with the prescribed weights. The resulting kernel is bounded.

### Decomposing an arbitrary kernel

Let $`t_x=T_Wf(x)`$, $`p_x=P(t_x)=f(x)`$ and $`D=\{x:t_x>0\}`$. Off $`D`$ the integral of $`W(x,y)p_y`$ is zero. Thus $`W`$ vanishes across the cut almost everywhere by nonnegativity and symmetry. On $`D^2`$ weight ordered pairs by

```math
 d\rho=W(x,y)p_xp_y\,d\mu(x)d\mu(y).
```

Its first marginal is $`p_xt_x\,d\mu(x)`$ on $`D`$ and its second is identical. To recover the type weights, use

```math
 d\nu=\frac12\left(\frac1{p_xt_x}+\frac1{p_yt_y}\right)d\rho .
```

Then $`\nu(D^2)=\mu(D)`$. Inserting the formulas for $`B,S`$, symmetric in their arguments, gives

```math
 \int B(t_x,t_y)\,d\nu=\int_{D^2} W\,d\mu^2\le a,\qquad
 \int S(t_x,t_y)\,d\nu
 =\frac12\int\left(\frac1{t_x}+\frac1{t_y}\right)d\rho
 =\int f\,d\mu.
```

These nonnegative integrals use Tonelli even near zero. Push forward by $`(B,S)`$ and add the missing weight $`1-\mu(D)`$ at the origin. The resulting probability measure on the plane has the required mean survival and can leave some budget unused.

### Supporting line and attainment

Let $`H`$ be the supremum for at most two points with mean cost at most $`a`$. For $`b<a<d`$ and points $`(b,s),(d,w)`$ the chord inequality reads

```math
 \frac{w-H}{d-a}\le\frac{H-s}{a-b}.
```

All right sides are nonnegative by single-point feasibility, and one equals $`H/a`$. Thus the larger of zero and the supremum of the left sides gives a finite $`\lambda\ge0`$ with $`s\le H+\lambda(b-a)`$ on all of $`E`$, including $`b=a`$. Integration bounds every distribution of mean cost at most $`a`$ by $`H`$.

Take a maximizing sequence of such two-point mixtures. By subsequences let weights, costs and survivals converge, allowing infinite limiting cost. Such a cost forces vanishing weight, so replacing that term by the origin loses no limiting survival and can only save cost. For bounded costs we may treat repeated origins separately. For positive pairs use

```math
 t\le B(t,u),\qquad S(t,u)\le 2P(t)
```

by $`tp+uq\le2u`$ and $`tp+uq\ge uq`$, respectively. Take further subsequences so $`t`$ has finite limit $`t_0`$ and $`u`$ converges in $`[0,\infty]`$. If $`t_0=0`$ use the origin. If $`t_0>0`$ and $`u`$ stays bounded use continuity. For $`t_0>0`$ and $`u\to\infty`$ the limiting point is $`(2t_0,P(t_0))`$. Choose finite $`U>t_0`$ with $`Ue^{-U}<t_0P(t_0)`$. Then $`B(t_0,U)<2t_0`$ and $`S(t_0,U)>P(t_0)`$, since $`S`$ averages the two probabilities with strictly positive weights. This gives a feasible mixture of value at least $`H`$ and hence a maximizer.

The same choice with $`t_0=a/2`$ gives $`H>0`$. If the maximizer had slack, a positive component of positive weight could have both parameters multiplied by $`k>1`$ close to one. Cost is continuous and

```math
 S(kt,ku)=\frac{t+u}{t/P(ku)+u/P(kt)}
```

strictly increases. This contradicts maximality. The maximum uses exactly $`a`$, proving Theorem 1. In particular every feasible lower bound with unused budget also bounds $`M(a)`$ from below.

## 3. Finite evaluation (proved)

Take $`0<\delta<T`$, $`r>1`$ and $`t_i=\delta r^i`$ up to the first $`N`$ with $`t_N\ge T`$. Set $`Q=P(t_N)`$. Let $`G(a)`$ be the best grid mixture under budget $`a`$, including the origin and all $`i\le j`$. One can enumerate affordable singletons and chords crossing $`a`$. Indeed, a maximum for this finite list exists by compactness, and a mixture with three positive weights can be varied in a nonzero direction preserving their sum and cost, choosing the sign to avoid decreasing survival until a weight vanishes. With two weights the objective is linear on the feasible interval. Then

```math
 0\le M(a)-G(a)\le 2\delta+1-Q^2/r^2.
```

Start from Theorem 1 and discard to the origin pairs with $`t<\delta`$, losing at most $`2\delta`$ in total. Cap the remaining parameters at $`t_N`$. Each probability retains at least a factor $`Q`$. From

```math
 2/B=q/t+p/u,\qquad S=(t+u)/(t/q+u/p)
```

the new cost is at most $`B/Q`$. With the old weights $`t,u`$ the harmonic mean retains at least a factor $`Q`$ after changing the probabilities. Reducing $`u`$ alone then shifts weight toward the larger capped probability $`q`$, and when both parameters are capped the probabilities coincide. Thus survival retains at least a factor $`Q`$.

Round each capped argument up to the grid. The arguments grow by factors at most $`r`$ and probabilities increase, so cost grows by at most $`r`$ and survival retains at least $`1/r`$ by the same formulas. Multiply nonzero weights by $`Q/r`$ and send the balance to zero. Hence $`G(a)\ge (Q/r)^2(M(a)-2\delta)`$. Use $`G(a)\le M(a)\le1`$ to conclude. For instance $`\delta=1/n,\ T=n,\ r=1+1/n`$ for integers $`n\ge2`$ give uniform convergence.

## 4. A range of exact regularity (proved)

**Theorem 2.** Define $`v_*`$ by $`\cosh v_*=1+v_*`$, $`v_*>0`$, and $`a_*=v_*/P(v_*)`$. For $`a\ge a_*`$ the value $`M(a)`$ is the unique positive solution of $`s=P(as)`$. A kernel of mass $`a`$ is optimal exactly when $`T_W1=a`$ almost everywhere.

**Proof.** The diagonal curve has coordinates $`A(v)=v/P(v)`$ and $`P(v)`$. The first coordinate increases strictly from 1 to infinity since $`e^v>1+v`$. For $`p=P(v)`$ the tangent has slope $`\lambda`$ and intercept $`c`$ given by

```math
 \lambda=\frac{p^2}{e^v-1-v},\qquad c=p-\lambda v/p,\qquad
 \lambda'=\frac{p e^{-v}[2(e^v-1-v)-(e^v-1)^2]}{(e^v-1-v)^2}.
```

The bracket starts at zero and has derivative $`-2(e^v-1)^2`$. Thus the tangent strictly majorizes the rest of the diagonal by strict decrease of slope. Substitution gives $`c\ge\lambda`$ exactly when $`e^v-1-2v\ge1-e^{-v}`$, equivalently $`\cosh v\ge1+v`$. The difference $`\cosh v-1-v`$ is strictly convex, starts at zero with derivative $`-1`$ and tends to infinity. This proves uniqueness of the positive root and gives $`0<\lambda\le c<1`$ for $`v\ge v_*`$.

Fix such a tangent. For $`x>1`$ put

```math
 K(x)=\frac1{\log(x/(x-1))}=\int_0^1 x^z(x-1)^{1-z}\,dz,\qquad
 F(x)=(1-cx)K(x).
```

We claim $`F''<-2c`$. For $`g_z=x^z(x-1)^{1-z}`$ direct differentiation gives $`g_z''=-z(1-z)g_z/[x^2(x-1)^2]`$, whence $`K''<0`$. Also $`(x-1)g_z=x^2h(1/x)`$ with $`h(s)=(1-s)^{2-z}`$. Its second derivative in $`x`$ is

```math
 2h(s)-2s h'(s)+s^2 h''(s),\qquad s=1/x.
```

This expression equals 2 at $`s=0`$ and has derivative in $`s`$ equal to $`s^2h'''(s)\ge0`$ because $`1\le2-z\le2`$. Differentiation under the integral is justified by continuity of the derivatives on compact rectangles with $`x>1`$. Hence $`((x-1)K)''\ge2`$. Use $`F=(1-c)K-c(x-1)K`$ to obtain the claim.

Set $`x=1/P(t),\ y=1/P(u),\ m=(x+y)/2`$. Then $`K(x)=1/t`$ and $`K(y)=1/u`$. Multiplying $`S\le c+\lambda B`$ by $`2xy/B`$ gives the equivalent inequality $`F(x)+F(y)\le2\lambda xy`$. On the diagonal we already have $`F(m)\le\lambda m^2`$. Strict concavity of $`F(x)+cx^2`$ gives

```math
 F(x)+F(y)\le2F(m)-\frac c2(x-y)^2
 \le2\lambda m^2-\frac{\lambda}{2}(x-y)^2=2\lambda xy,
```

with the first inequality strict for $`x\ne y`$. Thus the only contact is $`t=u=v`$. The origin has strict slack since $`c>0`$.

At $`a=A(v)`$ the diagonal attains the bound. Equality in the integral argument of Section 2 forces $`\mu(D)=1`$ and $`t_x=t_y=v`$ for $`\nu`$-almost every pair. The density of $`\nu`$ relative to $`\rho`$ is strictly positive there, and the marginal of $`\rho`$ has strictly positive density on $`D`$. Thus $`t_x=v`$ almost everywhere, so $`f=p`$ and $`T_W1=v/p=a`$. Conversely a constant degree $`a`$ makes every iterate from one constant, giving the greatest scalar solution $`P(v)`$. Strict concavity gives uniqueness among positive solutions.

## 5. Small mass (proved)

**Theorem 3.** As $`a\downarrow0`$,

```math
 M(a)=P(a/2)+\left(\frac14+o(1)\right)\frac{a^2}{\log(1/a)} .
```

**Proof.** For $`b=B(t,u),\ s=S(t,u)`$ the defining formulas give

```math
 \frac{2s}{b}=\frac{pq}t+\frac{pq}u,\qquad
 s=p+\frac b{2u}p(q-p),\qquad
 t=\frac{bq/2}{1-bp/(2u)}.
```

Weighted arithmetic-geometric mean gives $`P(t)/t=\int_0^1(1-p)^z\,dz\le1-p/2`$. Applying this also to $`u`$ gives $`2s/b\le p+q-pq=1-e^{-t-u}`$. In particular $`M(a)\le a/2`$.

Write $`L=\log(1/b)`$ for small $`b`$. If $`u\le L-2\log L`$, then $`t\le b`$ gives $`b/2-s\ge e^{-b}b^2L^2/2`$, exceeding $`b/2-P(b/2)\sim b^2/8`$. Otherwise $`u\ge(1-o(1))L`$ and $`p\le t\le b`$. The third identity gives $`t\le b/2+O(b^3/L)`$ uniformly since $`bp/(2u)=O(b^2/L)`$. As $`P`$ is 1-Lipschitz, the second identity yields

```math
 s\le P(b/2)+O(b^3/L)+\frac b{2u}\left(b/2+O(b^3/L)\right).
```

Thus for any $`C>1/4`$, $`s\le g(b)=P(b/2)+Cb^2/\log(1/b)`$ on some $`[0,\epsilon]`$, setting $`g(0)=0`$. Shrink $`\epsilon`$ to make $`g`$ concave there. Indeed the second derivative of $`b^2/L`$ is $`2/L+3/L^2+2/L^3`$, so $`g''\to-1/4`$ and $`g'(0+)=1/2`$.

For $`b\ge\epsilon`$ there is a uniform gap $`s/b\le1/2-\eta`$ for some $`\eta>0`$. Otherwise along a sequence $`2s/b\to1`$, the exponential bound forces $`u\to\infty`$. Then $`pq/u\to0`$ and $`p/t\to1`$, implying $`t\to0`$ by strict decrease of $`P(t)/t`$. This contradicts $`b\le2t/q`$ tending to zero. For small $`a`$ the tangent at $`a`$ to $`g`$ has slope greater than $`1/2-\eta`$ and nonnegative intercept by concavity. It therefore covers the distant points too. Theorem 1 gives $`M(a)\le g(a)`$.

For a lower bound now take $`L=\log(1/a),\ u=L+2\log L,\ t=aq/2`$. Then $`q=1-a/L^2`$, $`p=P(a/2)+O(a^2/L^2)`$ and $`b=a/(1+ap/(2u))\le a`$ with $`b/a\to1`$. Since $`u/L\to1`$, $`p/a\to1/2`$ and $`q-p\to1`$, the second identity gives the asserted lower asymptotic. Section 2 permits the slack. Let $`C\downarrow1/4`$ to finish.

**Example.** At $`a=1/5`$ choose $`t=1/10,\ u=10`$. Then $`p>1/11`$ by $`e^t>1+t`$, and $`e^{-10}<1/1100`$ from the terms of degrees 5 and 6 alone in $`e^{10}`$. Hence $`q+tp/u>1`$, so $`b=2t/(q+tp/u)<1/5`$ and $`s>p>1/11`$. Multiplying both cross rectangles by $`a/b`$ fills the budget and increases survival weakly by monotonicity of the iteration.

A regular component of positive survival $`p=P(v)`$ has mass per unit component weight $`v/p`$ by scalar iteration. The ratio $`p^2/v`$ is at most $`4/9`$, since $`-\log(1-p)-9p^2/4`$ has derivative $`1/(1-p)-9p/2`$ with zeros $`1/3,2/3`$. Its possible minima are zero at zero and $`\log3-1>0`$ at $`2/3`$ (the exponential series gives $`e<3`$). Zero survival obeys the same linear bound. Thus averaging regular components gives at most $`4/45<1/11`$ at this mass.

## 6. Numerical checks

These are floating-point checks. All proofs above are analytic. With $`\delta=0.001,\ r=1.01,\ T=10`$ the last index is 926. There are 430,128 unordered pairs with repetition and one origin.

| Budget | Left indices | Right indices | Grid survival |
|---:|---:|---:|---:|
| 0.2 | (462, 871) | (463, 871) | 0.0965145140 |
| 0.5 | (554, 842) | (555, 842) | 0.2308955967 |
| 1 | (626, 807) | (627, 806) | 0.4355365268 |
| 2 | (741, 741) | (741, 742) | 0.7968110151 |

The chord search in `programs/grid.py` starts with the origin and the largest diagonal point. It replaces an endpoint by the point furthest vertically above the line, keeping the budget bracketed, until the maximum excess is at most $`10^{-14}`$. Independently, `programs/verify.py` uses 42-digit decimal arithmetic, iterates the two offspring equations from one for each endpoint (up to 500 steps, target error $`10^{-35}`$ against the specified probabilities), and checks each reconstructed line $`c+\lambda b`$ on the entire grid via $`2(s-c)/b\le2\lambda+10^{-26}`$ and the origin separately. The four values agree to the displayed precision. Lowering each intercept by $`10^{-6}`$ caused rejection in every case. Bisection on $`[1,2]`$ for 110 steps gave $`v_*\approx1.616137514`$ and $`a_*\approx2.016805235`$.

`programs/edges.py` tests all 64 symmetric three-type matrices with entries in $`\{0,8\}`$ and weights $`(0.2,0.3,0.5)`$. It iterates from one until the maximum change falls below $`2\cdot10^{-15}`$ within 1000 steps, treating values above $`10^{-10}`$ as active. The reconstructed active weight, active mass and survival agree within $`10^{-12}`$ with the direct sums. Replacing the two side weights in $`S`$ by equal weights gives a survival error above $`0.01`$ in at least one case. These tests give no interval certification of the rounded digits.

## 7. Scope and references

We leave open the smallest threshold for constant-kernel optimality and whether any mass requires two components. We have not classified optimizers below $`a_*`$.

On 2026-12-29 JST we searched the web including arXiv by the source title, identifier, authors, Question 7.1 and combinations of graphon branching processes, giant component maximization, mean degree, survival probability, symmetric kernels and epidemic final size. We searched by domain and inspected visible pages of [TrureTuring](https://github.com/the-omega-institute/trureturing), its [conjectures list](https://www.trureturing.org/conjectures.html?lang=en), [Conjecture Lab](https://github.com/RyGuy108/conjecture-lab) and the [Luminary Research Archive](https://research.luminaryoddities.org/). We also searched for the source identifier on [OEIS](https://oeis.org/) and among [Left to Solve pull requests](https://github.com/lefttosolve2/open-math-agents/pulls). No matching solution was located in the material inspected. The web tool could not open the filtered archive and pull-request URLs or the PDF screenshot. We used the arXiv PDF text and HTML for the question. Coverage was limited to accessible results and selected sections, with incomplete coverage of repository contents, books, papers and pull requests.

1. Jan Hladký, Eng Keat Hng and Anna Margarethe Limbach, *Graphon branching processes and fractional isomorphism*, [arXiv:2408.02528v3, p. 4](https://arxiv.org/pdf/2408.02528v3#page=4) and [p. 44](https://arxiv.org/pdf/2408.02528v3#page=44).
2. Tom Britton and Pieter Trapman, *Maximizing the size of the giant*, [arXiv:1010.0524, §3](https://arxiv.org/pdf/1010.0524#page=6).

## Changes

Version 1 (2026-12-27). Initial report.
