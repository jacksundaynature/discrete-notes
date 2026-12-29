# Extremal expected products for uniform intervals crossing zero

2026-12-27 (version 1)

> **Status.** AMR-2026-386, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The continuous results are analytic and use a joint mixability theorem. The finite grid certificates are computer-assisted. Nothing in Lean. A separate OpenAI Codex session ([ANS-3184](../../reviews/ANS-3184-codex-review-AMR-2026-386.md)), the same kind of system as the author, reviewed an earlier draft and returned GAP. Another OpenAI Codex session checked the sources and overlap with earlier work and reviewed the revisions. The referee found errors in the cutoff and logarithmic mean and a missing finiteness hypothesis. The overlap reviewer checked the repairs and all 30 grid extrema. The added prior-work citations received no further referee review. No human has checked anything. There is no formal proof or claim of novelty.

## Abstract

For $`d\ge3`$ we determine both extrema of the expected product for arbitrary uniform marginals on intervals containing zero in their interiors. We give optimal couplings even when both parity tests fail. Outside a central box we use curves with one negative coordinate after suitable reflections. A comparison of the costs of changing signs in a separable bound proves optimality. Inside the box we either coordinate signs at common magnitude ranks or minimize a nonnegative product. The latter construction uses a joint mixability theorem. We also give a bounded nonuniform example in which every minimizer needs rows with three negative entries.

## 1. The question

Blier-Wong and Chen [1, (2a–b)] take the infimum $`m_d^\times`$ and supremum $`M_d^\times`$ of $`E\prod_i X_i`$ over all joint laws with prescribed marginal cdfs $`F_i`$. Their Assumption 1 requires absolute continuity, connected support, positive density in its interior and finite absolute moments of order $`d`$. All our intervals satisfy it. Write $`G_i`$ for the cdf of $`|X_i|`$ and $`U`$ for a standard uniform variable. Their bounds (4–5) are $`\pm E\prod_i G_i^{-1}(U)`$, with the usual increasing quantiles.

For $`X_i`$ uniform on $`[-L_i,U_i]`$ with $`L_i,U_i>0`$, equal densities on the two branches give a fair sign below magnitude $`\min(L_i,U_i)`$ and a forced sign towards the longer side above it. At magnitude rank $`u`$ the conditional probability of a positive sign is the a.e. derivative of $`P(X_i\ge0,G_i(|X_i|)\le u)`$ [1, Lemma 3]. By [1, Theorems 1 and 2], attainment of the upper (respectively lower) bound is equivalent to the following condition at almost every rank. The vector of these probabilities lies in the convex hull of positive-sign indicators of sign vectors with an even (respectively odd) number of negatives.

Section 9 of [1, p. 23] asks for the exact extrema and optimal dependence structures when the corresponding tests fail. With just one fair sign, the forced signs are fixed in every term of a convex representation. Either parity would then fix the remaining sign, contradicting fairness.

We solve this problem for all uniform intervals straddling zero. For three uniform marginals on $`[0,1]`$, Gladkov and Zimin [2] give an explicit solution. The signed case requires comparing different sign patterns at different magnitude ranks.

For identical intervals crossing zero in odd dimension, [Bernard, Chen, Rüschendorf and Vanduffel, Proposition 3.3](https://arxiv.org/pdf/2303.17266#page=8) give the maximum when the positive side is longer and the minimum when the negative side is longer.

## 2. Formula and optimizer

**Theorem.** Suppose $`X_i\sim{\rm Unif}[-L_i,U_i]`$ with $`L_i,U_i>0`$ and $`d\ge3`$. Divide by $`D_i=L_i+U_i`$ and optionally reflect each coordinate. Write $`Z_i\sim{\rm Unif}[-a_i,1-a_i]`$ for the resulting variables. Use an even number of reflections for the minimum and an odd number for the maximum. First make every $`a_i\le1/2`$. To correct parity if necessary, flip a largest such $`a_i`$ to $`1-a_i`$. Sort in decreasing order. In both runs
```math
a_1\ge\cdots\ge a_d>0,\qquad a_1+a_2\le1.
```
With the respective lists $`a^{\min},a^{\max}`$ we have
```math
m_d^\times=-\Big(\prod_i D_i\Big)V(a^{\min}),\qquad
M_d^\times=\Big(\prod_i D_i\Big)V(a^{\max}),
\qquad V(a)=\max E[-\prod_i Z_i].
```
The parity rule follows because reflection of one coordinate negates the product and the transformation on couplings is invertible. If the two largest normalized shorter lengths are $`s_1\ge s_2`$, the two largest lengths after a parity correction sum to $`1-s_1+s_2\le1`$. Ties are harmless.

The following prescriptions give the value and an attaining law. Undo the sorting, reflections and scalings to recover the original coordinates.

Put $`A=\sum a_i`$, $`S(t)=\sum_i(a_i-t)_+`$ and $`g(t)=S(t)+2t-1`$.

- If $`A<1`$, use $`b=0`$ and $`R=1-A`$.
- Otherwise take the first zero $`b`$ of $`g`$ on $`[0,\min(a_1,1-a_1)]`$ and set $`R=2b`$.

Write
```math
q_i(t)=\min(a_i,t),\quad y_i(t)=1-S(t)-q_i(t),\quad
n(t)=\#\{i:a_i>t\},\quad W(t)=t\prod_{i=2}^d y_i(t),
\qquad r_i(u)=\max(u/2,u-a_i).
```
Then
```math
V(a)=\int_b^{a_1} n(t)W(t)\,dt+
\begin{cases}
-R^{d+1}C_d & A<1,\\
\displaystyle\int_0^R\prod_i r_i(u)\,du & A\ge1 .
\end{cases}
```
Here $`C_d`$ is given in Section 3. The integrands are piecewise polynomial with possible internal breaks at $`a_i`$ and $`2a_i`$ respectively.

**Construction and marginal check.** Put $`c=\min(a_1,1-a_1)`$. Since $`a_i\le c`$ for $`i\ge2`$,
```math
S(c)=a_1-c,\qquad g(c)=a_1+c-1=\min(2a_1-1,0)\le0.
```
For $`A\ge1`$, continuity and $`g(0)=A-1\ge0`$ give a first zero. If $`A=1`$ then $`b=R=0`$. If $`A>1`$, the left slope there is $`2-\#\{i:a_i\ge b\}\le0`$ because $`g`$ is positive just before the first zero. Thus $`a_2\ge b`$. In all cases the total outer mass is $`\sum_j(a_j-b)_+=S(b)=1-R`$.

For each $`j`$ assign unconditional mass $`dt`$ on $`b<t<a_j`$ to
```math
Z_j=-t,\qquad Z_i=y_i(t)\quad(i\ne j).
```
Call $`j`$ active when $`a_j>t`$. Active positive thresholds coincide, so each such row has product $`-W(t)`$. In coordinate $`i`$ these curves use negative magnitudes from $`b`$ to $`a_i`$ if $`a_i>b`$. They fill the positive interval from $`y_i(b)`$ to $`1-a_i`$ at unit density because $`y_i'(t)=n(t)-{\bf1}_{a_i>t}`$ counts precisely the branches using it positively. Constant portions carry no positive mass in that coordinate.

Since $`y_i(b)=R-q_i(b)\ge0`$, the remaining mass $`R`$ has unit marginal density on $`[-q_i(b),R-q_i(b)]`$. For $`A<1`$ these are all $`[0,R]`$. Use the optimizer of Section 3 multiplied by $`R`$. For $`A\ge1`$ and $`R>0`$ take mass $`du`$ on $`0<u<R`$ with magnitudes $`r_i(u)`$. These are the magnitude quantiles in mass units, since below $`q_i(b)`$ both signs contribute density one and above it only the positive sign does. Conditional on the rank, the signs with $`u<2a_i`$ must be fair, the others positive. There are at least two fair positions since $`u<2b\le2a_2`$. Draw all fair signs except the last independently and set the last to make the product negative. It is fair because at least one other independent fair sign enters its determination. The zero-mass case $`R=0`$ needs no central law. The scaled positive cube contributes $`-R^{d+1}C_d`$ to the objective because its mass is $`R`$ and the product scales by $`R^d`$. This verifies the laws and the displayed objective. Sections 3 and 4 prove optimality.

## 3. The positive cube

The value $`C_d`$ and its cutoff equation are due to [Wang and Wang (2011), Corollary 4.1, equations (17)–(18)](https://sas.uwaterloo.ca/~wang/papers/2011Wang-Wang-JMVA.pdf#page=22). We give a dual proof for use in the signed problem.

Write $`k=d-1`$. Let $`0<\ell<1/(dk)`$ solve
```math
r=1-k\ell,\qquad \log(r/\ell)=d(1-d\ell),\qquad B=\ell r^k.
```
Then the minimum for $`d`$ standard uniform marginals is
```math
C_d=d\int_0^\ell z(1-kz)^k\,dz+(r-\ell)B .
```
Indeed the logarithm minus the right side has derivative $`d^2-1/(\ell r)<0`$ there since $`\ell r`$ increases to $`1/d^2`$. The difference tends to positive infinity at zero and ends at $`2\log k-k+1/k<0`$ since this expression vanishes at $`k=1`$ and has derivative $`-(k-1)^2/k^2`$.

For each coordinate give mass $`dz`$ to the row with that coordinate $`z\in(0,\ell)`$ and all others $`1-kz`$. Each marginal has density one on $`(0,\ell)`$ from its own row and $`k/k=1`$ on $`(r,1)`$ from the others. On the remaining mass $`1-d\ell=r-\ell`$ we need uniforms on $`[\ell,r]`$ with constant product $`B`$.

Let $`T`$ be uniform on $`[\ell,r]`$. The density of $`\log T`$ is $`e^x/(r-\ell)`$ on $`[v,w]=[\log\ell,\log r]`$. Since $`w-v=d(r-\ell)`$ and $`1-r=k\ell`$, integration gives
```math
E\log T=\frac{rw-\ell v}{r-\ell}-1
=w+\frac{\ell(w-v)}{r-\ell}-1
=w-k(r-\ell)=w-\frac{w-v}{d}
=\frac{v+kw}{d}=\frac{\log B}{d}.
```
By Wang and Wang [3, Theorem 3.2, the paragraph following it and (2.2)], $`d`$ copies of a law with increasing density on a bounded interval $`[v,w]`$ admit a constant-sum coupling if their common mean lies in
```math
[v+(w-v)/d,\ w-(w-v)/d].
```
The increasing case follows by reflecting all variables in the decreasing-density theorem. Here the mean attains the **upper endpoint**, so the constant sum is $`dE\log T=\log B`$. Exponentiating each coordinate gives the desired uniforms with product $`B`$. Any such coupling works. Adding the costs of the small-coordinate rows and this remaining mass gives the displayed $`C_d`$.

For a direct lower bound choose $`h(\ell)+kh(r)=B`$ to fix the additive constant in
```math
h'(z)=
\begin{cases}
(1-kz)^k & 0\le z\le\ell,\\
B/z & \ell\le z\le r,\\
z^{k-1}(1-z)/k & r\le z\le1.
\end{cases}
```
The one-sided formulas for the derivative agree. Differentiating shows $`h(z)+kh(1-kz)=z(1-kz)^k`$ for $`0\le z\le\ell`$. Thus $`h(0)=-kh(1)`$ and $`h(1)>0`$ by strict increase. On the middle interval the sum of potentials is $`B`$ for product $`B`$ by affinity in log coordinates.

To prove $`\prod z_i\ge\sum h(z_i)`$ on the cube, minimize the difference. A zero coordinate gives the inequality by the endpoint identity. With all coordinates positive a coordinate at one has strictly positive partial derivative of the difference, excluding a minimum there. At an interior minimum $`P=\prod z_i=z_i h'(z_i)`$ for each $`i`$. The function $`z h'(z)`$ increases strictly up to $`\ell`$, is constant at $`B`$ through $`r`$, then decreases strictly, since $`\ell<1/(dk)`$ and $`r>k/d`$. At $`P=B`$ the middle equality applies. Below $`B`$ the only possibilities are $`z<\ell`$ and $`1-kz`$ with $`P=z(1-kz)^k`$. If $`m`$ entries are small, dividing the product by $`P`$ gives $`(z/(1-kz))^{m-1}=1`$, forcing $`m=1`$. The branch identity again gives equality. Integrating proves the minimum. On $`[0,R]`$ the scaled potential is $`h_R(x)=R^d h(x/R)`$.

## 4. Why changing the signs cannot improve the value

We construct continuous functions with
```math
\sum_i\phi_i(z_i)\ge-\prod_i z_i
```
on the normalized box, tight on the proposed law. The sum has fixed expectation for given marginals. This also characterizes all optimizers as the feasible laws concentrated on the equality set.

**Central intervals.** For $`A<1`$ start with $`\phi_i=-h_R`$ on $`[0,R]`$. Put $`H=h_R(R)>0`$, so $`\phi_i(0)=kH`$ and $`\phi_i(R)=-H`$. For $`A=1`$ start with zero at zero. For $`A>1`$ use on the remaining intervals
```math
P_0(u)=\prod_j r_j(u),\quad
\phi_i(z)=f_i(|z|),\qquad
f_i(x)=\int_0^x\prod_{j\ne i} r_j(r_i^{-1}(s))\,ds
\quad(0\le x\le r_i(R)).
```
Each $`r_i`$ is strictly increasing. Differentiating along the common rank and matching at zero gives $`\sum_i f_i(r_i(u))=P_0(u)`$. In particular $`x f_i'(x)=P_0(r_i^{-1}(x))`$ increases to $`P_0(R)`$.

**Extension.** For $`b\le t\le a_1`$ write $`Y(t)=1-S(t)-t=y_1(t)`$. Starting at the two central endpoints extend by
```math
d\phi_i(-q_i(t))=W(t)\,d\log q_i(t),\qquad
d\phi_i(y_i(t))=W(t)\,d\log y_i(t).
```
A stationary endpoint contributes zero. At zero interpret by limits. On a moving negative side $`W/q_i`$ is a product of the other magnitudes. On a moving positive side some other branch is active so $`W/y_i`$ is again a product of other magnitudes. Both are bounded, and Section 2 shows that the whole domain is covered.

If $`b=a_1`$ there is only the common-rank construction, treated below. Otherwise $`W`$ increases strictly from $`w_0=W(b)`$ to $`w_1=W(a_1)`$ since the positive thresholds are nondecreasing and strictly positive for $`t>b`$. Here $`w_0=P_0(R)`$ for $`A\ge1`$ and $`w_0=0`$ otherwise. We have
```math
\phi_1(-t)+\sum_{i>1}\phi_i(y_i(t))=W(t).
```
Indeed on each smooth piece with $`t>b`$ the differential of the left side is $`W\,d\log W=dW`$, and at $`b`$ this follows from the central identities, using $`q_1(b)=y_1(b)=b`$ when $`A\ge1`$. For $`A<1`$ it uses $`kH-kH=0`$. For an active index $`j`$, $`q_j(s)=q_1(s)=s`$ and $`y_j(s)=y_1(s)`$ throughout $`[b,t]`$. Their central potentials agree on each side since in the common-rank case $`r_j(u)=r_1(u)=u/2`$ up to $`R`$. Thus the branch identity holds with $`j`$ in place of 1.

**Odd numbers of negatives.** Fix a tuple of nonzero coordinates with odd negative set $`J`$ and magnitude product $`P`$. For $`0<P\le P_0(R)`$ when $`A\ge1`$, choose $`u`$ with $`P_0(u)=P`$. Convexity of $`f_i`$ in the log magnitude, proved by the increasing logarithmic derivative above, gives
```math
\phi_i(z_i)\ge f_i(r_i(u))+P\log\frac{|z_i|}{r_i(u)} .
```
On either sign this holds up to its available central endpoint, even if that endpoint falls short of the contact point. It continues beyond by the extension rule since all subsequent logarithmic slopes are at least $`P_0(R)`$. Summing proves the inequality, with equality on the central negative-product construction. This covers all odd tuples if there is no outer mass.

For the remaining case $`w_0<P\le w_1`$, the upper limit follows since among odd choices a largest endpoint product takes just coordinate 1 negative. Indeed the largest ratio $`a_i/(1-a_i)`$ comes first and every other ratio is at most one. Choose $`t`$ with $`W(t)=P`$. At price $`w=W(t)>0`$ put
```math
F_i^+(w)=\phi_i(y_i)-w\log y_i,\quad
F_i^-(w)=\phi_i(-q_i)-w\log q_i,\quad
\Delta_i(w)=F_i^-(w)-F_i^+(w).
```
These are the two minima of $`\phi_i(\pm x)-w\log x`$ over available positive magnitudes of the indicated sign, and their difference. Indeed on the central ranges the logarithmic slopes are at most $`w_0`$ (nonpositive for $`-h_R`$). On each extension the slope before the indicated threshold is at most $`w`$ and afterwards at least $`w`$. A threshold that stops moving has reached the endpoint.

We claim $`\Delta_i\ge\Delta_1`$ for all $`i`$ and $`\Delta_i\ge0`$ for $`i>1`$. At $`w_0`$ in the case $`A>1`$, each negative range is contained in its corresponding positive range in the central box, with identical potential at equal magnitude. The positive endpoint minimizes the price-adjusted potential there, and the two endpoints agree for index 1. Thus $`\Delta_i\ge0=\Delta_1`$. For $`A=1`$ the differences start at zero, and for $`A<1`$ at $`dH`$. These limits follow since $`w\log x\to0`$ at a vanishing threshold, by the bounded ratios above.

Because $`q_i\le t`$ and $`1-S(t)>t`$ for $`t>b`$, on each smooth open piece differentiation cancels the moving-endpoint terms and gives
```math
\Delta_i'(w)=\log(y_i/q_i)=\log\left(\frac{1-S(t)}{q_i}-1\right)\ge\log(Y/t)=\Delta_1'(w).
```
For $`b\le t\le c`$ the convex function $`g`$ is nonpositive at both endpoints, hence $`Y-t=-g(t)\ge0`$. For $`c<t<a_1`$ we necessarily have $`c=1-a_1\ge a_2`$, so only index 1 is active and $`y_i=1-a_1+t-a_i\ge a_i=q_i`$ for $`i>1`$. Thus $`\Delta_i-\Delta_1`$ is nondecreasing for every $`i`$, and $`\Delta_i`$ itself is nondecreasing for $`i>1`$. Continuity at every break proves both claims. Consequently $`\sum_{i\in J}\Delta_i\ge\Delta_1`$ since $`J`$ is nonempty and all terms other than the first are nonnegative. Applying the minima and then the branch equality yields
```math
\sum_i\phi_i(z_i)
\ge w\log P+\sum_i F_i^+(w)+\Delta_1(w)
=w\log P+w-w\log w=P.
```

**Even numbers of negatives.** For $`A\ge1`$ each potential is nonnegative. For $`A<1`$ a negative coordinate contributes at least $`kH`$ and each other coordinate at least $`-H`$. This suffices whenever there is a negative. For all positives, monotonicity above $`R`$ and Section 3 give
```math
\sum_i\phi_i(z_i)\ge-\sum_i h_R(\min(z_i,R))
\ge-\prod_i\min(z_i,R)\ge-\prod_i z_i.
```
Continuity handles zeros. The positive-cube law also attains equality. This completes the proof.

## 5. Examples and limits

For identical $`[-a,1]`$ with $`0<a\le1`$, let $`s=\max(0,(ka-1)/(k-1))`$ and $`c_0=(1-ka)_+`$. In original units the one-negative branches have positive entries $`1-k(a-t)`$ for $`s<t<a`$ and mass $`dt/(1+a)`$ each. The central interval is $`[-s,s]`$ if $`s>0`$ or $`[0,c_0]`$ otherwise. Thus
```math
m_d^\times=\frac{c_0^{d+1}C_d-2s^{d+1}/(d+1)
-d\int_s^a t(1-k(a-t))^k\,dt}{1+a},
\qquad M_d^\times=\frac{1+a^{d+1}}{(d+1)(1+a)} .
```
For the maximum couple equal magnitudes with even sign parity, taking all positive above $`a`$ and uniform even signs below. This attains the arithmetic-geometric mean bound. For $`a<1`$ the lower test fails above $`a`$ because every sign there is forced positive.

- For $`d=3,a=3/4`$ the minimum is $`-81/448`$. The maximum is $`(1+(3/4)^4)/7=337/1792`$.
- For $`d=3,a=1/4`$ the minimum is $`-17/320+C_3/20`$ and the maximum is $`257/1280`$. Each coupling has all coordinates positive with probability at least $`2/5`$ by the union bound. The scaled cube occupies precisely that mass.

For $`a=(1/2,3/8,3/8)`$ at common ranks above $`3/4`$ only the first sign is fair. Both parity tests fail. Reflection of the first variable preserves its law. Here $`b=1/4`$ and the minimum has negative
```math
-m_3^\times=\int_{3/8}^{1/2}t(t+1/8)^2\,dt+
3\int_{1/4}^{3/8}t(2t-1/4)^2\,dt+
\int_0^{1/2}(u/2)^3\,du
=\frac{1835}{49152}=M_3^\times.
```
The three integrals correspond to one branch, three branches and a common magnitude with odd sign parity.

**Scope of the exchange argument.** Suppose the marginals give zero probability to zero and the minimizing plan has a **finite expected product**. Finite absolute moments of order $`d`$ suffice by Hölder. Then at most one positive-product sign pattern has positive mass. If it exists, reflect its even set of negative coordinates, preserving products and carrying the problem to the reflected marginals. In each coordinate the all-positive rows then use the lowest positive values, up to null sets.

For the proof, take two disjoint classes of rows of positive mass and a common amount bounded by both masses. Draw independently from their conditional laws and swap a specified coordinate on a measurable set of pairs. Remove that amount proportionally from each class and add the two resulting laws with the same weight each. Each pair preserves the two entries in every coordinate as a multiset. If improving pairs have positive probability, some bounded box for both rows contains a positive probability of them, by countable exhaustion. Swap only on those pairs in that box. The cost change is bounded and strictly negative on that event, hence strictly improves the finite objective.

For two distinct positive-product patterns swap a coordinate of opposite signs. Both products become negative. For the ordering claim take an all-positive row $`x`$ and a negative-product row $`y`$ with $`x_i>y_i>0`$. Exchanging coordinate $`i`$ decreases their total cost by
```math
(x_i-y_i)\left(\prod_{j\ne i}x_j-\prod_{j\ne i}y_j\right)>0.
```
Thus such pairs have probability zero, giving the asserted ordering.

Finiteness matters. Let $`d=3`$, $`U`$ be uniform on $`(0,1)`$ and $`T=(1-U)^{-2/5}-1`$. Give all three entries magnitude $`T`$. For $`U>1/2`$ choose uniformly among the four sign vectors with an odd number of negatives. Below that threshold choose uniformly among the four with an even number. Each marginal is atomless since $`T`$ is, and all four positive-product patterns have mass $`1/8`$ each. The positive part is bounded while the negative part has infinite expectation because $`T^3`$ grows as $`(1-U)^{-6/5}`$. This plan attains $`-\infty`$ if extended expectations are allowed. To violate the ordering with just one positive-product pattern, use $`(+,+,-)`$ for $`U<1/4`$ and $`(+,+,+)`$ for $`1/4<U<1/2`$, keeping the upper half as before. The all-positive rows now have larger first entries than the first quarter, again at value $`-\infty`$.

**A bounded counterexample to restricting the number of negatives.** Even with all-positive rows forced, three negatives can be essential. Take three copies of a mixture of uniforms on $`[-10,-9]`$, $`[0,1]`$ and $`[-10,1]`$ with weights $`0.20,0.79,0.01`$ respectively. Its density is positive throughout the interior. The union bound gives all-positive mass at least $`1-3(0.21)>0`$. Without triple negatives every product is at least $`-10`$. Taking identical variables gives expectation at most $`-0.20\cdot9^3+0.80<-10`$. Thus every minimizer uses triple negatives. Existence follows by compactness on the bounded closed box with fixed marginals and continuous cost. The uniform proof depends on the shared identity $`q_i+y_i=1-S`$ in comparing sign choices.

## 6. Computational checks and scope

For the cutoff calculation the program uses the identity
```math
g(t)=\max_{0\le j\le d}\left(\sum_{i=1}^j a_i-1-(j-2)t\right).
```
Indeed a maximizing prefix includes precisely the positive terms of $`a_i-t`$, with ties optional. On $`[0,c]`$ the terms for $`j=0,1,2`$ are nonpositive by $`c\le1/2`$, $`c\le1-a_1`$ and $`a_1+a_2\le1`$. Thus $`b`$ is the maximum of zero and the lower bounds $`(\sum_{i=1}^j a_i-1)/(j-2)`$ for $`j\ge3`$, also giving zero for $`A<1`$.

**Numerical and exact checks.** The program integrates each polynomial piece of degree at most $`d`$ by exact interpolation at $`d+1`$ distinct rational nodes. The scalar root uses floating-point logarithms in dimensions 3 through 6. In those dimensions the program compares the integrated logarithmic mean with both the upper endpoint and $`(\log B)/d`$ to tolerance $`10^{-12}`$, and rejects the earlier mean formula. It verifies the strict endpoint example in the final section with exact fractions, checks the three examples of Section 5 and solves both midpoint transport problems for each of the 15 cases in [the output](output/check.txt), with dimensions 3 through 5 and 5 through 16 bins as listed. The finite optima are certified by rational primal and dual reconstruction. For example, the unequal three-variable case at eight bins gives $`\pm589/16384`$. Grid values concern unit-length intervals.

With $`n`$ bins and $`p_i`$ negative bins, midpoint $`j`$ is $`(2j+1-2p_i)/(2n)`$ for $`0\le j<n`$. The solver assigns total weight one to each marginal bin and minimizes the product of the integer numerators, negated for the maximum. Sum the bin prices over any tuple. The program verifies that this sum is at most its signed cost. Multiplication by feasible nonnegative tuple weights and summation then bounds the objective below by the total of all prices. Exact equality certifies optimality. Undo the sign and divide by $`n(2n)^d`$ since total weight is $`n`$.

A grid plan lifts to continuous uniforms by independent uniform jitter within each cell, preserving the expected product. Conversely, rounding to midpoints changes any expected product by at most $`\prod_i(M_i+1/(2n))-\prod_i M_i`$ by expansion, where $`M_i=\max(a_i,1-a_i)`$ before normalization of signs in length-one units. The program compares against this bound with tolerance $`10^{-13}`$. It rejects perturbed roots, omission of the inner integral in the unequal example, an incorrect identical-law maximum, removal of a used grid row and uniform increases in the dual prices. These tests supplement the proof.

**Scope of verification.** We checked the formulation, sign tests and question in [1], the scope of the three-variable result in [2], and the mean condition and increasing-density provision of [3]. We did not read every appendix or check the full proofs in these papers. The existence of the central constant-product law relies on [3]. The program does not sample that law or give certified root enclosures. Discretization checks only the listed grids. We did not repeat the earlier literature search or verify its coverage. General nonuniform marginals remain outside the theorem.

## References

1. C. Blier-Wong and J. Chen, [Sharp bounds for products of dependent random variables](https://arxiv.org/pdf/2604.22667v2#page=23), arXiv:2604.22667v2, especially Sections 2–4 and 9.
2. N. A. Gladkov and A. P. Zimin, [An explicit solution for a multimarginal mass transportation problem](https://arxiv.org/abs/1809.08554), arXiv:1809.08554.
3. B. Wang and R. Wang, [Joint Mixability](https://www.math.uwaterloo.ca/~wang/papers/2015Wang-Wang-MOR.pdf#page=10), Theorem 3.2 and the paragraph immediately below it, with (2.2).

## Changes

Version 1 (2026-12-27). Corrections to the initial draft.

- **Sections 2 and 4.** The claim $`g(c)=0`$ fails for $`a_1<1/2`$. For $`a=(2/5,2/5,2/5)`$ we have $`b=1/5`$ and $`g(c)=-1/5`$. Both the first-zero argument and the convexity comparison use $`g(c)\le0`$.
- **Section 3.** Direct integration corrects the logarithmic mean and places it at the upper endpoint of the joint mixability interval. The constant product $`B`$, the two extremal values and the attaining laws are unchanged.
- **Section 5.** Restricted the exchange claims to finite minimizing expectations and supplied the bounded-pair argument and counterexamples for infinite minima.
- **Section 6.** Added checks for the strict cutoff example and the logarithmic mean. Specified the limits of the source and computational checks.
