# Counting Einstein metrics on three full flags under a coefficient bound

2026-12-27 (version 1)

> **Status.** AMR-2026-367, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is computer-assisted under the stated binary64 assumptions. Nothing in Lean. A separate OpenAI Codex session ([ANS-1999](../../reviews/ANS-1999-codex-review-AMR-2026-367.md)), the same kind of system as the author, reviewed an earlier draft and returned GAP. Another OpenAI Codex session checked the sources and overlap with earlier work and reviewed the revisions. The referee found a false cut identity. The overlap reviewer verified the corrected expansion and the independent compactness argument, then checked the saved boxes without rerunning the cover. The added attribution received no further referee review. No human has checked anything. There is no formal proof or claim of novelty.

## Result

**Theorem (proved with computation).** For maximal tori and Einstein constant one, the following counts are exact under the triple inequalities (C) of Section 2. The same counts hold if we restrict to metrics whose largest coefficient is at most 112 times their smallest. The labelled column counts invariant solutions for the displayed group in the region defined below. Each such solution is simple. The last column counts the resulting classes up to arbitrary isometries.

| Type | Full flag | Positive labelled solutions | Isometry classes |
|---|---|---:|---:|
| A4 | $`SU(5)/T^4`$ | 396 | 12 |
| B3 | $`SO(7)/T^3`$ | 48 | 5 |
| C3 | $`Sp(3)/T^3`$ | 64 | 4 |

Bettiol and Friedman report these counts in Table 3 and conjecture immediately after Theorem E that the isometry counts are exhaustive [1, pp. 4, 24–25]. They credit Grama and Martins for $`A_4`$, Wang, Li and Zhao for $`B_3`$, and Gao and Wang for $`C_3`$ [2–4]. Grama and Martins state lower bounds. Wang, Li and Zhao’s abstract reports all 48 positive solutions up to scale and five isometry classes. We have not verified the completeness arguments in [3,4]. The individual root certificates described in [1, §6.1] give lower bounds. Here we certify an upper bound in the explicit region (C). We bound the coordinates away from zero, then cover the normalized domain with a search that uses the triple inequalities of Section 2. We impose no stabilizer hypothesis. All certified roots have coefficient ratio below ten. Any further positive solution would have a triple with ratio above 112. Unrestricted completeness remains open here for these three spaces and for $`SU(6)/T^5`$ and $`SO(8)/T^4`$.

## 1. Equations and scale

We use [1, (1.2), Table 2, §6 and Remark 6.1]. Write the metric as $`x_i`$ times minus the Killing form on plane $`i`$. The torus rotates these planes with different characters up to sign, so the positive $`x_i`$ parametrize every invariant metric. Put $`w_i=1/x_i`$. Write $`T`$ for an unordered triple of root lines whose representatives admit signs making their sum equal to zero, and $`l_T`$ for its structure constant. Each plane has dimension two and Killing coefficient one. Combining the two orders of the other indices in (1.2) gives four times the Ricci eigenvalue on plane $`i`$ as

```math
E_i(w)=2w_i-\sum_{T=\{i,j,k\}} l_T F(w_i,w_j,w_k),
\qquad F(x,u,v)=x(u/v+v/u)-uv/x .
```

Thus we solve $`E_i(w)=4`$. Here are the complete data, with indices starting at zero.

* A4 uses the ten edges of the complete graph on five vertices in lexicographic order, for roots $`e_i-e_j`$ with $`i<j`$. Each triangle has weight $`1/5`$.
* B3 and C3 use the three differences in lexicographic order, then the three sums in that order, then $`z_0,z_1,z_2`$, with $`z_i=e_i`$ in B and $`2e_i`$ in C. Use all four edge triangles with an even number of sums. In B each has weight $`1/5`$ and we add each $`\{e_i\pm e_j,z_i,z_j\}`$ with weight $`1/5`$. In C each edge triangle has weight $`1/8`$ and we add $`\{e_i-e_j,e_i+e_j,z_h\}`$ for $`h=i,j`$ with weight $`1/4`$.

No repeated plane occurs, since twice a root is never a root and the zero weight belongs to the isotropy algebra. With three edges every vertex must occur twice, so the edges form a triangle. Following signs around it, each difference preserves the sign of the next initial coefficient and each sum reverses it. Thus the number of sums must be even. In B the only other cancellation joins one edge to its two axes, for either edge sign as in [1, Remark 6.1]. In C a doubled coordinate requires both edges on the same pair with opposite coefficients at the other endpoint. These are precisely the listed triples, with weights from [1, Table 2]. In A each edge has three incident triangles. In B and C each edge lies in two edge triangles. Each edge has one further triple in B and two in C. Each axis belongs to four triples in B or two in C. Summing the weights gives $`3/5`$ in A, $`3/5,4/5`$ in B and $`3/4,1/2`$ in C.

At a smallest coordinate $`a\le b\le c`$ in a triple, $`F(a,b,c)\le a`$ since $`ac/b\le bc/a`$ and $`ab/c\le a`$. At a largest coordinate $`F(c,a,b)>0`$. Thus any common value is positive. This also shows that scaling to Einstein constant one is possible and unique. Set $`y=w/\max_i w_i`$. We seek

```math
\max_i y_i=1,\qquad E_i(y)=q,\qquad 0<q\le 2,\qquad w=4y/q .
```

The upper bound comes from the maximum equation. We also need a subset estimate. If a nonempty index set $`H`$ meets no triple in exactly one member, summing its equations gives

```math
q\,\#H\le 2\sum_{i\in H} y_i.
```

Indeed a triple with two included indices contributes twice the monomial having the excluded index in the denominator to the sum of the $`F`$ terms. A full triple contributes all three monomials. This estimate uses the whole subset. For example, in A4 give the vertices positions 1, 2, 0, 3, 4 in that order. Taking $`w_{ij}=5`$ divided by their absolute position difference gives an exact solution by direct substitution, included in the terminal boxes by `tests.py`. Here $`4>2\min_i w_i`$. At a single small index some $`F`$ terms can be negative.

## 2. Cut identity, compactness and search restriction

### The weighted cut

In each triple order the values as $`a\le b\le c`$. We first verify an upper bound on weighted triple contributions and explain its limitation.

Take the set $`H`$ of all indices with value at most $`h`$. Sum the equations on this set with weights $`1/\sqrt{y_i}`$. To bound the triple terms in the sum of the $`F`$'s write $`P_a=bc/a`$ and cyclically, so $`F(a,b,c)=P_b+P_c-P_a`$.

Write $`D=P_a-P_b\ge0`$. A single included member contributes $`(P_c-D)/\sqrt a\le\sqrt a`$ since $`P_c=ab/c\le a`$. For two included members the contribution is

```math
(a^{-1/2}+b^{-1/2})P_c-(a^{-1/2}-b^{-1/2})D\le 2\sqrt h .
```

For three included members put $`t=\sqrt{a/b},\ s=\sqrt{b/c}`$. Then $`0<t,s\le1`$ and $`(a,b,c)=c(t^2s^2,s^2,1)`$. In particular

```math
(P_a,P_b,P_c)/c=(t^{-2},t^2,t^2s^4).
```

Add $`F(c,a,b)/\sqrt c=(P_a+P_b-P_c)/\sqrt c`$ to the two-member expression and divide the total by $`\sqrt c`$. This gives

```math
\underbrace{t^2+t^{-2}-(t^{-1}-1)(t^{-2}-t^2)/s}_{A(t,s)}
+\underbrace{(t+t^2)s^3-t^2s^4}_{B(t,s)} .
```

The coefficient subtracted with $`1/s`$ is nonnegative, so $`A(t,s)\le A(t,1)\le2`$. Indeed

```math
2-A(t,1)=(t^{-1}-1)(t^{-2}-t^2)-(t^2+t^{-2}-2)
=\frac{(1-t)^3(1+t)}{t^3}\ge0 .
```

Also $`\partial_s B=s^2(3t+3t^2-4t^2s)\ge s^2t(3-t)>0`$, giving $`B(t,s)\le B(t,1)=t\le1`$. The contribution before division is at most $`3\sqrt c\le3\sqrt h`$, including ties. In all cases the upper bound is the number of included members times $`\sqrt h`$.

The sign matters. The weighted sum of the triple contributions including the factors $`l_T`$ equals

```math
2\sum_{i\in H}\sqrt{y_i}-q\sum_{i\in H}1/\sqrt{y_i}.
```

Positivity of $`q`$ gives no positive lower bound on this expression. For instance the full triple alone at $`(a,b,c)=(1/16,1/4,1)`$ gives $`-203/64`$ before its weight. We use a different argument for compactness.

### A uniform bound on the normalized coordinates

**Lemma (with finite combinatorial check).** Every normalized solution satisfies $`q\ge1/1280`$ and $`\min_i y_i>2^{-60}`$.

**Proof.** Order the indices by increasing value, breaking ties arbitrarily. To every triple with ordered values $`a,b,c`$ assign the nonnegative number $`l_T D`$ at its first index. Write $`W_i`$ for the total assigned at index $`i`$ and $`I_i`$ for the sum received there by counting each assignment at both later indices of its triple. Indeed

```math
F(a,b,c)=P_c-D,\qquad F(b,a,c)=P_c+D,\qquad
F(c,a,b)=D+2P_b-P_c .
```

Since $`P_c\le a`$ and $`P_b\le c`$, these equations give
$`q\ge(2-2\sum_{T\ni i}l_T)y_i+W_i-I_i\ge(2/5)y_i+W_i-I_i`$.
For the index of rank $`r`$ starting at one, $`I_i`$ is at most the sum of the earlier assignments, each counted at most once here. Induction gives

```math
\tfrac25 y_i+W_i\le q+\sum_{j<r}2^{j-1}q=2^{r-1}q .
```

At the maximum this gives $`1\le(5/2)2^9 q`$. Since an assigning index has rank at most eight and $`l_T\ge1/8`$, we also have $`D\le1024q`$.

Put $`z_i=\min(y_i/q,1/2)`$. For any three indices of a triple,

```math
z_i\ge 2^{-11}z_j z_k.
```

Indeed if $`y_i\ge\min(y_j,y_k)/2`$ this follows from truncation. Otherwise $`y_i=a<b/2`$, whence $`D=(bc/a)(1-a^2/b^2)\ge(3/4)bc/a`$ and $`bc/a<2048q`$. This proves the inequality also in that case.

Start with the indices having $`y_i\ge q/2`$ and repeatedly adjoin the third index of any triple with two present. The subset estimate of Section 1 applied to the missing indices proves that this generates every index. Assign cost one to a starting index. A derivation from two previous indices costs the sum of their costs. A derivation of cost $`d`$ gives $`z_i\ge 2^{-d-11(d-1)}`$ by the product inequality.

**Finite check.** In A, B, C the maximum shortest cost over generating sets and target indices is respectively 4, 5, 5. The following finite enumeration is implemented by `check_closure` in `tests.py`. Enumerate the $`2^n-1`$ nonempty starting sets as bit masks, with $`n=10,9,9`$. Set all absent costs to 6. For each triple in turn lower each cost to the minimum of itself and the sum of the other two. Repeat passes to stability, which follows by integral descent. Every cost below six has a derivation by construction. Induction on a derivation tree shows that any derivation costing at most five gives at most that cost at stability. Whenever any six remains, the program checks that the indices below six already form a proper set closed under adjoining thirds. Such a starting set cannot generate. Thus $`y_i\ge q 2^{-49}>2^{-60}`$, as asserted.

### Scope of the endpoint estimate

The region certified in this paper consists of the solutions satisfying, for every triple and all three choices of distinguished member,

```math
F(x,u,v)\le 2x+112\max(u,v). \qquad (C)
```

Here the arguments are normalized reciprocal coefficients. In particular the region contains all solutions with $`\max x_i/\min x_i\le112`$ in the metric coefficients. In fact the same ratio bound on each triple separately suffices. Reciprocation and common rescaling preserve the largest-to-smallest ratio. In the ordered notation $`F(a,b,c)\le a`$, $`F(b,a,c)\le b+bc/a`$ and $`F(c,a,b)\le2c+D`$ since $`2P_b\le2c`$. If $`c/a\le112`$, then $`bc/a\le112b`$, which gives all three estimates. In general the lemma bounds $`D`$ by a multiple of $`q`$. Consequently any solution missed by this cover must have a triple with $`D>112b`$ and hence $`b<1024q/112`$. The compactness argument gives no proof of (C) on the whole positive solution set.

## 3. Finite cover

In `programs/cover.cpp` each call keeps a rectangular enclosure with intervals $`[a_i,b_i]`$ and a common range for $`q`$. One pivot stays equal to one. We use closed inequalities so that every tie is covered.

* In A send a maximum to edge 01, then a largest adjacent edge to 02 by the remaining permutations. Sort 03 above 04. The search uses $`y_1\ge y_2\ge y_3`$ and $`y_1\ge y_4`$.
* In B and C a signed permutation sends a maximum to difference 01 or to $`z_0`$. In the first case interchange 0 and 1 to put $`z_0\ge z_1`$ and flip sign 2 to put difference 02 above sum 02. In the second case order $`z_1\ge z_2`$ and choose signs 1 and 2 to put both differences involving 0 above the corresponding sums.

All these permutations come from the Weyl group. Start every other interval at $`[2^{-64},1]`$. Intersect the ordered pairs with their required bounds. The following rules preserve every solution in the box satisfying (C).

### Scalar bounds

For fixed $`x`$ and neighbors in $`[u,U],[v,V]`$, the maximum of $`F`$ occurs at a corner by separate convexity. A lower bound is $`2x-UV/x`$. When $`x>V`$ and $`u\ge V`$ another lower bound is

```math
\frac{(x-V)(x+V)}{x}\frac uV + \frac{xv}{U},
```

by combining the terms involving the first neighbor linearly. Also use the exchanged version. An upper bound may be raised to $`-256`$ and a lower bound lowered to $`256`$. At either endpoint use the smaller of the corner upper bound and $`2x+112\max(U,V)`$ to bound $`F`$ from above for solutions.

For fixed neighbors the equation as a function of $`x=y_i`$ is convex. Bound its derivative below and above by

```math
d=2-\sum l_T\left(\max(U/v+v/U,V/u+u/V)+UV/a_i^2\right),
\qquad h=2-\sum l_T(2+uv/b_i^2).
```

Use upper estimates on $`F`$ to give lower estimates $`L_a,L_b`$ for the equation at the two ends. We impose (C) only at the sought solution. Its use at an endpoint requires justification. At the left, propagate a capped term by slope 2 for $`F`$, which is at most the derivative allowance used in $`d`$. At the right, whenever the cap was selected, replace $`2+uv/b_i^2`$ by 2 for that term in $`h`$ to give $`h'`$. Indeed the cap is affine and gives a bound directly at the unknown solution. For uncapped terms integrate the derivative bounds from the respective endpoint. With $`W=b_i-a_i`$ we obtain

```math
q\ge \max\{L_a+\min(0,d)W,\ L_b-\max(0,h')W\}.
```

Use lower estimates on $`F`$ to give upper estimates $`U_a,U_b`$ for the equation. Convexity gives $`q\le\max(U_a,U_b)`$. Intersect all these bounds. If $`d<0`$, a left excess $`L_a-q_{\max}>0`$ requires moving the lower endpoint right by at least that excess divided by $`-d`$. A right deficit $`q_{\min}-U_b>0`$ gives the analogous move to the left. Empty intervals discard the box. The bit mask starts with indices having $`b_i\ge q_{\min}/2`$ and repeatedly adds the third member of a triple with two marked members. If any unmarked indices remain, they form a nonempty set with no single-member intersection with a triple. All their upper endpoints are below $`q_{\min}/2`$, contradicting the subset estimate in Section 1.

### Simultaneous refinement

When the relative widths are small the program uses a Taylor step. Let $`m_i`$ be the midpoint and $`r_i`$ the half-width divided by $`m_i`$. Use $`y_i=m_i(1+t_i)`$ with $`t_p=0`$ at pivot $`p`$. Reuse its column for $`t'_p=q-1\in[-1,1]`$. Other entries of $`t'`$ equal $`t_i`$. Write $`f=E(m)-\mathbf1`$ and let $`J`$ be the linearization in $`t'`$ of $`E(y)-q\mathbf1`$. For $`P=l_T m_jm_k/m_i`$, after the linear part the term has remainder

```math
P\frac{(t_j-t_i)(t_k-t_i)}{1+t_i}.
```

Accumulate $`P(r_j+r_i)(r_k+r_i)/(1-r_i)`$ in all three affected rows to get absolute error vector $`e`$. After this set $`r_p=1`$. For **any** computed matrix $`B`$, each zero satisfies the componentwise bound

```math
\lvert t'+Bf\rvert\le \lvert I-BJ\rvert r+\lvert B\rvert e .
```

Intersect with the resulting intervals. This step can be skipped when elimination is unreliable. Bisect at one common stored midpoint, retaining both closed children, or emit the whole surviving box with hexadecimal endpoints. Width tests affect only this choice. The counters include every visited node, even immediate discards. Aborts invalidate a run.

## 4. Arithmetic of the cover

The proof assumes IEEE binary64 round to nearest, separate operations as in the script, and correctly rounded basic arithmetic. We give details because cancellation in the equations makes an unpadded comparison unsafe. Put $`u_0=2^{-53}`$, $`\epsilon=2^{-38}`$ and $`p_0=2^{-27}`$. The elementary bound used below is that a product of at most $`k\le 500`$ rounding factors or their inverses differs from one by at most $`2ku_0`$. Positive sums inherit the largest relative error plus the rounding of the sum. For signed sums apply the absolute error bound to the sum of magnitudes.

1. In the corner formula the positive group is multiplied by $`1+\epsilon`$ and the subtracted group by $`1-\epsilon`$. Each path before the final subtraction uses fewer than ten operations. The same reasoning applies to the lower formula with the opposite bias, including the positive factored difference in the ordered case. The final subtraction is covered either by the bias on the two groups or the endpoint padding. Taking extrema and clipping preserves the directions. In the derivative sums write each bound as $`2-S`$ with $`S\ge0`$. Each path including accumulation has fewer than 32 roundings. Adjusting by $`\epsilon(4-(2-S))`$ in the outward direction covers $`64u_0(2+S)`$ and the adjustment rounding. The extra slope sum is nonnegative with fewer than 32 roundings per path and is inflated separately. Hence the adjusted right slope also bounds the sum with selected terms replaced by 2 in the derivative of $`F`$. Either branch at a rounded cap comparison is valid.
2. For the lower endpoints the retained $`F`$ estimates lie between $`-256`$ and $`115`$. At most four terms enter with total weight at most $`0.8`$. The absolute error from weight rounding and accumulation is below $`32u_0(2+256)`$. For upper endpoints the $`F`$ estimates can be arbitrarily negative within the search scale but are bounded above by 256. The sum of magnitudes including the initial term is therefore at most $`420+\lvert U\rvert`$ for exact accumulation $`U`$ of the computed estimates with exact weights. The error is below $`32u_0(420+\lvert U\rvert)`$. These errors fit inside the absolute lower and relative-plus-absolute upper pads. In the lower extrapolations a slope product above 512 makes that candidate negative even with rounding, hence irrelevant against the nonnegative lower bound on $`q`$. Otherwise the width, multiplication and addition cost less than $`16u_0(512+260)`$, covered by the final pad. In a feasible endpoint move the exact distance from the padded bounds is at most one. Subtraction, division and translation cost less than $`16u_0`$ in absolute value there. The move is shortened by $`p_0`$.
3. For the Taylor step, the narrowness test gives true relative radii below $`0.13`$. The stored midpoint differs from the exact one by at most $`2u_0`$ relatively. The computed radius can understate the required relative radius about that stored point by at most $`8u_0`$. Work at this stored point. Each weighted monomial is at most 8 in the computation and there are at most twelve per row. For the residual and each matrix entry the absolute error is below $`64u_0\cdot 100`$ by counting the paths from products through at most twelve additions. For the error sum the same bound covers operation rounding alone. On $`[0,0.14]^3`$ the sum of absolute partial derivatives of $`(s+t)(s+v)/(1-s)`$ is below 2. Thus radius uncertainty adds at most $`16u_0\cdot 100`$ per row. The pivot is fixed exactly during expansion.
4. Treat the stored preconditioner as exact. Write $`M=1+\sum_j\lvert B_{ij}\rvert`$ for a row. Each defect entry and the shift have dot-product rounding error below $`32u_0\cdot101M`$ in addition to input errors. Each absolute defect entry is bounded by $`102M`$ and the pre-padding radius by $`1200M`$. Summing the input, dot-product, radius and final translation errors gives less than $`10^6 u_0 M`$ in normalized coordinates. Explicitly, one may charge $`10\cdot(64+32)u_0\cdot 101M`$ for the defect products, $`10\cdot 8u_0\cdot102M`$ for their widths, $`200u_0\cdot101M`$ for the shift and remainder, and $`100u_0\cdot 1500M`$ for accumulation and endpoint operations. The radius increment $`2^{-29}M`$ covers this even allowing $`32u_0`$ relative error in its computation. Inversion accuracy is immaterial.
5. The floor bounds ratios by $`2^{64}`$ and squared inverse factors by $`2^{128}`$. The smallest positive coordinate difference is at least $`2^{-116}`$. Products in the scalar estimates are in the normal range unless zero. In the matrix step the pivot threshold and elimination on matrices initially bounded by 101 keep entries finite (even a factor $`2^{36}`$ per stage for ten stages suffices by partial pivoting). Subnormal rounding there contributes less than $`2^{-1000}`$ per operation in absolute error and the returned matrix is screened for finite entries. The proof only needs the stored matrix. Subsequent subnormal absolute errors are absorbed by the stated pads.

## 5. Rational certificates and the count

In the code, `prune` implements the scalar tests, `refine` the Taylor step, `visit` the two-child recursion, and `run` the root lists and chambers.

The five completed searches give the following **computed** totals. A terminal box may be empty, and several boxes may cover the same solution.

| Type | Pivot | Visited nodes | Terminal boxes |
|---|---:|---:|---:|
| A4 | 0 | 93,047,623 | 74 |
| B3 | 0 | 18,821,091 | 0 |
| B3 | 6 | 29,323,427 | 43 |
| C3 | 0 | 23,773,357 | 37 |
| C3 | 6 | 8,685,511 | 0 |

The checker `isolate.py` regenerates the triples by signed root addition. It reads each binary endpoint exactly and encloses each coordinate of $`w`$ by dividing four times its interval by the positive $`q`$ interval. Numerical Newton iteration proposes centers with denominator $`10^{10}`$. The following are rational checks.

Let $`c`$ be a proposed center, $`f=E(c)-4\mathbf1`$, $`J=E'(c)`$, and $`B`$ a rational approximate inverse. Put $`r=10^{-3}, s=10^{-8}`$. On the closed sup-norm cube of radius $`r`$, bound the change in each Jacobian row in one-norm by $`\delta_i`$. For each weighted $`c_j c_k/c_i`$ add to each affected row the weight times the sum of the increases in

```math
c_j c_k/c_i^2,\quad c_j/c_i,\quad c_k/c_i
```

when all numerators increase their factors by $`r`$ and denominators decrease theirs by $`r`$. Monotonicity puts the extremes at opposite corners. Along the segment between them each magnitude is convex, being a product of positive increasing affine and reciprocal affine factors in the direction of increase. Thus the increase bounds the decrease. These are the three absolute derivatives of the monomial. All centers have coordinates between 1 and 16. The checker also verifies that the largest center coordinate plus $`s`$ is less than ten times the smallest minus $`10s`$, so every solution obtained in a small cube satisfies (C). The checker verifies

```math
\lVert Bf\rVert_\infty<s/2,\qquad
\max_i\left(\sum_j\lvert(I-BJ)_{ij}\rvert+\sum_j\lvert B_{ij}\rvert\delta_j\right)<1/2 .
```

Consequently $`BJ`$ is invertible and $`z\mapsto z-B(E(z)-4\mathbf1)`$ contracts on the large cube and maps the small cube of radius $`s`$ into itself. There is exactly one zero in the large cube, it lies in the small cube, and its derivative is nonsingular by the same norm bound. Every converted terminal box lies wholly in such a large cube. The program permutes centers to their lexicographically least Weyl images before certification, which simply permutes cubes and equations.

For each center, unequal entries are separated by more than $`2s`$. A permutation fixing the center fixes the unique zero in the small cube. Unequal images have disjoint small cubes. Hence the number of distinct permuted centers equals the number of labelled solutions in the orbit. The signed permutations in B and C induce 24 actions on lines, since simultaneous sign reversal is trivial. The 120 permutations in A act faithfully. The orbit sizes in certificate order are

* A4 — 60, 60, 60, 60, 60, 15, 20, 30, 5, 15, 10, 1.
* B3 — 24, 12, 6, 3, 3.
* C3 — 24, 12, 24, 4.

The volume at the prescribed scale is a fixed positive factor divided by $`\prod_i w_i`$, since each plane has dimension two. Within each type the intervals $`[\prod_i(c_i-s),\prod_i(c_i+s)]`$ are pairwise disjoint by rational comparison. Thus the listed orbits are pairwise nonisometric. Weyl group elements are represented by elements normalizing the torus. Right translation by such an element permutes the root planes after translation back to the origin and preserves the Killing form. Thus it gives an isometry between the corresponding metrics. This proves both counts in the stated region.

**Corollary (C3, under (C)).** Interchange two axes with either sign on each of the two images and fix the third axis. With equal signs exactly four labelled solutions are fixed, two in the second and two in the fourth C orbit above. With opposite signs none are fixed. Indeed the action sends a pair to the permuted pair, interchanging its sum and difference when exactly one of its signs changes. It permutes the doubled axes directly. Applying this rule to all 64 certified centers gives the stated fixed sets in `tests.py`. The small-cube separation and uniqueness argument transfers the test to the exact solutions.

## 6. Homogeneous presentations

We show that every homogeneous metric can be presented using the group in the table. This identifies the remaining question as the existence of further invariant solutions outside the certified region that give new classes. We use standard compact Lie theory, the Bruhat decomposition and Borel's description of flag cohomology. Central quotients preserve a full flag. Using the simply connected cover shows that our spaces are simply connected. Their Euler characteristic is positive by the even-dimensional cells.

Let $`L`$ be the connected isometry group of an arbitrary homogeneous metric, and $`K`$ the stabilizer of a point. The identity component acts transitively since its orbits are open by dimension. The group $`L`$ is compact and $`K`$ connected by simple connectivity of the flag. A dense one-parameter subgroup of a maximal torus has a generating vector field with a zero by the Euler characteristic. Thus $`K`$ contains a maximal torus. The connected center acts trivially by transitivity, so $`L`$ is semisimple.

Pass to the simply connected cover. Its lifted isotropy is connected by the same homotopy sequence. It contains a product of maximal tori, and therefore splits over the simple factors by the root decomposition. Each factor contributes a positive-dimensional quotient by effectiveness at Lie algebra level. The rational third homotopy group of our flag has rank one by the torus fibration and the standard formula $`\pi_3(G)=\mathbb Z`$ for a compact simply connected simple group. Each simple factor of the cover contributes rank one to the third homotopy of the quotient if its isotropy is toral and zero otherwise. Indeed a nonzero simple subgroup maps nontrivially on rational third homotopy by restriction of the Cartan three-form (integrate it on a root three-sphere), and compact Lie groups have vanishing second homotopy. Hence exactly one factor contributes a full flag.

The rational cohomology ring of our flag is generated in degree two with a one-dimensional kernel of the multiplication map from the symmetric square of degree two to degree four. This follows from the coinvariant presentation, since the original root system is irreducible with a single quadratic invariant. The full flag factor already supplies this relation, a positive definite quadratic tensor on its degree-two generators. For the original flag that relation has full rank. Thus by Künneth the other factors have zero second Betti number. Generation in degree two then excludes them by positive top cohomology.

The remaining simple factor has rank the second Betti number, and its number of positive roots is half the dimension. By the classification these data give A4 in rank four with ten positive roots and B3 or C3 in rank three with nine. In the latter case use the primitive integral quadratic relation. The character lattice of the simply connected cover identifies with integral degree-two cohomology by the torus fibration. The primitive relation spans the rational invariant line since degree-four cohomology is torsion free by the cells. In C3 the weight lattice has basis $`e_1,e_2,e_3`$ and the relation $`\sum e_i^2`$ reduces to a square modulo two. In B3 take $`e_1,e_2,h=(e_1+e_2+e_3)/2`$. The primitive relation is

```math
\tfrac12\sum e_i^2=e_1^2+e_2^2+e_1e_2+2h^2-2h(e_1+e_2),
```

which has a mixed term modulo two and cannot be a square. This distinguishes the two types intrinsically. Identifying the simply connected groups and conjugating maximal tori now transports the metric to an invariant one on the given flag. This proves that every homogeneous Einstein metric has an invariant representative in this presentation. The counts obtained above apply to the classes admitting a representative satisfying (C).

## 7. Scope and reproducibility

The cover uses binary64 with explicit error allowances. The final isolations, volume comparisons and box inclusions use rational arithmetic. Reproduce the counts with `./run_checks.sh`. Each line of `output/roots.txt` giving a center begins with its type and orbit size followed by the integer coordinates in units of $`10^{-10}`$. In each type the controls reject a shifted center and an isolation system missing a triangle while using the original boxes. The latter checks consistency between the two stages. A separate rational control compares the full three-member contribution in Section 2 at $`c=1`$ with its formula for all $`t=i/60,s=j/60`$ with $`1\le i,j\le60`$.

We used the definitions, conjecture, numerical discussion and relevant tables in [1]. We did not audit the authors' continuation runs, read all of the older references, or check the real indefinite and complex counts. The proof uses the homogeneous Ricci formula and structure constants as published. We checked positive metrics subject to the search condition. We did not run a second exhaustive search, verify the compiler or hardware, or reprove the standard Lie theory and topology used in Section 6. No claim of exhaustive literature coverage is made.

## References

[1] R. G. Bettiol and H. Friedman, [Counting Homogeneous Einstein Metrics](https://arxiv.org/pdf/2509.09830), arXiv:2509.09830v1, 2025, pp. 2, 4, 22–25. The five-space conjecture follows Theorem E.

[2] L. Grama and R. M. Martins, *A numerical treatment to the problem of the quantity of Einstein metrics on flag manifolds*, 2016, Theorem A and the paragraph after Theorem B. [Preprint](https://arxiv.org/pdf/1601.06972)

[3] Y. Wang, T. Li and G. Zhao, *New homogeneous Einstein metrics on SO(7)/T*, Chinese Annals of Mathematics, Series B **39** (2018), 97–110. [Publisher](https://doi.org/10.1007/s11401-018-1054-8)

[4] Y.-Y. Gao and Y. Wang, *The invariant Einstein metrics on the full flag manifold Sp(3)/T*, Journal of Lanzhou University of Technology **49** (2023), no. 1. [Author’s bibliography, item 3](https://maths.hainnu.edu.cn/2025/0917/c1058a158567/pagem.htm)

## Changes

Version 1, 2026-12-27. The draft's three-member cut used $`t,t^{-1}`$ in place of $`t^2,t^{-2}`$ in the first group. At $`t=s=1/2`$ it gave $`-27/64`$ instead of $`-203/64`$. Section 2 corrects the expansion and proves its upper bound, including equality cases. The subsequent argument also treated the weighted sum of the $`F`$ terms as positive, omitting the linear part and reversing the sign in the equation. We withdrew the claimed $`D\le112a`$ estimate and the gap argument. The ordered equations and the finite generation check now establish compactness independently. The search uses the cap as an explicit hypothesis. The signed swaps in C3 are counted in that region. We also clarified the number of triples incident to a B3 edge. We added rational checks of the cut identity and coefficient ratios, enumerated the generating sets and integrated checksum verification into the replay. We prove completeness under (C) for A4, B3 and C3, giving 12, 5 and 4 classes respectively. Unrestricted completeness remains open here in all five cases of Theorem E.
