# Normalized crossing energies in the magnetic Neumann ball

2026-12-27 (version 1)

> **Status.** AMR-2026-331, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof for positive fields up to and including 17 is computer-assisted. The large-field proof is analytic. Nothing in Lean. A separate OpenAI Codex session ([ANS-1811](../../reviews/ANS-1811-codex-review-AMR-2026-331.md)), the same kind of system as the author, reviewed an earlier draft of version 1. The opening CORRECT applies to the theorem with repairs. The final verdict on the draft was GAP. The author corrected the uniform density estimate and proved a quadratic lower bound on the full half-line of oscillator parameters used in the proof. A separate OpenAI Codex overlap reviewer checked both repairs and independently verified all 380 witnesses and 306 cells. The publication edits were not reviewed again. [Fournais and Persson’s expansion](https://arxiv.org/pdf/0911.4838#page=30) already puts the ratio above its limit at large fields. Its remainder bound is too large to determine the sign of adjacent differences. [Hérau and Raymond’s isolated minimum hypothesis](https://arxiv.org/pdf/2203.06048#page=3) fails by rotational symmetry at the equator. No human has checked anything. There is no formal proof or claim of novelty.

## Abstract

Léna and Sundqvist [1, §1.5] ask whether their strict increase of normalized crossing energies in the disk extends to the three-dimensional ball. **The sequence in the ball is neither increasing nor decreasing.** Its first five terms increase strictly. All sufficiently late ground-state transitions are single transverse crossings between consecutive sectors, and their normalized energies decrease strictly to the de Gennes constant from above. The finite part uses exact polynomial inequalities. The tail follows from a uniform expansion of sector energies and a concavity estimate for the slopes.

## 1. The question and the result

Use the unit ball in $`\mathbb R^3`$, field $`b>0`$ along the third axis and the Neumann realization of $`(-i\nabla+bA)^2`$ with $`A=(-x_2,x_1,0)/2`$. Write $`E_m(b)`$ for the lowest eigenvalue with angular factor $`e^{-im\phi}`$, $`m\in\mathbb Z`$, and $`\lambda(b)=\min_m E_m(b)`$. A sector is active if it attains this minimum. We count fields where the minimizing sectors on the left and right differ, in increasing order, using the energy $`\lambda(b)/b`$ at each such field. This is the axial analogue of the disk sequence in [1, §§1.1–1.3, (7), Theorem 1.3]. In the disk the ordering of active sectors is itself a theorem [1, Theorem 1.1]. In the ball we prove the ordering through field 17 and again for all sufficiently large fields. We leave the intervening order open.

**Theorem.** Write $`\beta_m`$ for a transition from $`m`$ to $`m+1`$ in the ranges specified below, and $`\eta_m=\lambda(\beta_m)/\beta_m`$. The complete list for $`0<b\le17`$ has the following strict bounds, with exact decimal endpoints.

| $`m`$ | $`\beta_m`$ | $`\eta_m`$ |
|---:|---:|---:|
| 0 | (5.45, 5.46) | (0.497, 0.501) |
| 1 | (8.54, 8.55) | (0.551, 0.554) |
| 2 | (11.39, 11.41) | (0.574, 0.577) |
| 3 | (14.11, 14.13) | (0.587, 0.590) |
| 4 | (16.74, 16.76) | (0.596, 0.598) |

For every sufficiently large integer $`m`$ there is exactly one such active transition, and these exhaust the high-field transitions. With $`\Lambda_*>0`$ defined in §4,

```math
\beta_{m+1}-\beta_m=2+o(1),\qquad
\eta_m=\Theta_0+\Lambda_* \beta_m^{-1/3}+O(\beta_m^{-1/2}),\qquad
\eta_{m+1}-\eta_m\sim-\tfrac23\Lambda_*\beta_m^{-4/3}.
```

Here $`\Theta_0`$ is the minimum Neumann half-line oscillator energy defined in §4. In particular the fifth value exceeds even the limit, since $`\Theta_0<0.591`$ (§3). The first two values rule out decrease. The error bound for a single ratio exceeds the scale of the consecutive differences. Section 5 compares the ratios using a smooth approximation with a smaller error.

## 2. Sectors and comparison

With cylindrical radius $`s`$ and height $`z`$, the form after angular integration with normalized angular factor is

```math
\int_{s>0,\ s^2+z^2<1}
\left(|u_s|^2+|u_z|^2+(m/s-bs/2)^2|u|^2\right)s\,ds\,dz .
```

Use the amplitudes giving full functions in $`H^1`$ of the ball. The embedding into sector $`L^2`$ is compact. A ground amplitude can be taken nonnegative by the modulus inequality and is positive in the connected interior by the strong maximum principle. A real ground amplitude must have constant sign there by applying the same argument to its modulus. This gives simplicity by orthogonality. The fixed-domain perturbation $`-mb+b^2s^2/4`$ is bounded and analytic, so the branches are analytic. For $`m>0`$ we have $`E_{-m}=E_m+2mb`$. For $`m\ge0`$ the potential difference for the next sector is $`(2m+1)/s^2-b`$. The ground amplitude in sector $`m+1`$ is admissible in sector $`m`$ because it already has finite integral of $`|u|^2/s^2`$ against $`s\,ds\,dz`$. Since $`s<1`$ almost everywhere, testing with that amplitude gives $`E_{m+1}>E_m`$ if $`b\le2m+1`$. Thus only finitely many sectors compete on bounded field intervals. Distinct nonnegative branches differ at zero by the same comparison. Analyticity gives finitely many intersections of each competing pair on each bounded closed field interval. Thus any intermediate list of changes is finite.

Put $`t(b)=b^2/4`$ and $`f_m(t(b))=E_m(b)+mb`$. Taking infima of affine Rayleigh quotients gives concavity in $`t`$ with slopes in $`[0,1]`$. Also $`E_m(b)-b^2/4`$ is concave in $`b`$ by taking infima of concave quadratics.

## 3. Exact certificates for the first five transitions

Set $`X=s^2,\ Y=z^2,\ W=1-X-Y`$. For $`m\ge0`$ take a polynomial $`P>0`$ on the closed triangle $`X,Y,W\ge0`$ with

```math
(m+2X\partial_X+2Y\partial_Y)P=0\quad (W=0).
```

Then $`(x_1-ix_2)^m P`$ is smooth across the axis and satisfies the Neumann condition since $`A`$ is tangential. Direct differentiation gives the same prefactor times $`Q`$ upon applying the operator, where

```math
Q=(-4X\partial_{XX}-4(m+1)\partial_X-4Y\partial_{YY}-2\partial_Y+tX-mb)P .
```

Pair with the sector ground state. Self-adjointness expresses $`E_m`$ as an average of $`Q/P`$ with positive interior weight $`u s^m P`$ against meridian measure. Homogenize both polynomials to degree $`N+1`$ for $`N=\deg P`$ or any degree bound, multiplying terms of degree $`d`$ by $`(X+Y+W)^{N+1-d}`$. If all denominator coefficients are positive, the ratio lies between the extreme corresponding coefficient ratios, by a weighted average valid also on the edges.

**Computer-assisted proof.** Each record in `programs/witnesses.txt` gives $`m,100b,N`$ and integer coefficients in lexicographic order of $`(i,j)`$ for $`i+j<N`$ multiplying

```math
X^iY^j(2+(m+2i+2j)W).
```

Put $`d=m+2i+2j`$. On the sphere the radial derivative of $`(x_1-ix_2)^m X^i Y^j(2+dW)`$ vanishes because the first three factors have total degree $`d`$ and the last factor has value $`2`$ and radial derivative $`-2d`$. The checker expands in ordinary powers, tests the boundary by substitution, forms $`40000Q`$, and homogenizes by repeatedly multiplying by $`X+Y+W`$ and adding the next degree. It verifies positivity and rounds the bounds outwards to multiples of $`10^{-9}`$. Call the results $`L_m,U_m`$ and write $`l_m=L_m+mb,\ u_m=U_m+mb`$. The 380 samples cover $`m=0,\ldots,9`$ at $`b=j/2,\ 0\le j\le35`$ and both indicated sectors at both endpoints of each bracket. Sectors above 9 are excluded through 17 by §2.

For $`0\le m\le8`$ put $`D_m=E_{m+1}-E_m`$. On $`[s,s+1/2]`$ with $`s=j/2,\ 0\le j<34`$, take

```math
H=\frac{u_{m+1}(s)-l_{m+1}(s-1/2)}{t(s)-t(s-1/2)},\qquad
G=\frac{l_m(s+1)-u_m(s+1/2)}{t(s+1)-t(s+1/2)}
```

using $`H=1`$ at zero. Left and right secants bound $`f'_{m+1}`$ above and $`f'_m`$ below by concavity. Thus $`D_m'\le d=-1+\max\{s(H-G),(s+1/2)(H-G)\}/2`$. The checker proves the following inequalities.

- On 270 cells with $`j<16+6m`$, $`d<-1/20`$.
- On the other 36, $`U_{m+1}(s)-L_m(s)+\max(0,d)/2<-1/2`$, bounding the gap throughout.
- For $`5\le m\le8`$, $`L_{m+1}(17)-U_m(17)>1/2`$.
- For each row with endpoints $`a,c`$, $`L_{m+1}(a)-U_m(a)>1/1000`$ and $`L_m(c)-U_{m+1}(c)>1/1000`$.

Each bracket lies in the strictly decreasing part of its gap. Consequently each of the first five gaps changes sign once, from positive to negative, and the other four stay positive. Chaining the signs proves activity and excludes any other ground crossing in this range.

With $`r=\lfloor 2a\rfloor/2`$ use the tighter secants

```math
H_*=\frac{u_m(a)-l_m(r)}{t(a)-t(r)},\qquad
G_*=\frac{l_m(r+1/2)-u_m(c)}{t(r+1/2)-t(c)} .
```

Each row has $`r<a<c<r+1/2`$. Concavity gives $`G_*\le f_m'(t(b))\le H_*`$ for $`a\le b\le c`$. The checker proves $`aG_*/2>m`$, so $`0<E_m'\le cH_*/2-m`$ on the bracket. It verifies strict containment in the last column of the interval

```math
\left[\frac{L_m(a)}c,\ \frac{U_m(a)+(c-a)(cH_*/2-m)}a\right]
```

which encloses the crossing ratio by integration and $`L_m(a)>0`$ (also implied by the checked lower inequality). All checks use integer or rational arithmetic. The generation method plays no role in the inference.

**Comparison with the limit.** For the Neumann half-line oscillator with potential $`(x-3/4)^2`$ use the form trial $`e^{-2x}P(x)`$ with ascending coefficients $`(100,201,189,114,52,-53,7)`$. Integrating with moments $`j!/4^{j+1}`$ gives

```math
\int_0^\infty e^{-4x}\left[(P'-2P)^2+
((x-3/4)^2-591/1000)P^2\right]dx=-31120809/26214400.
```

Minimizing over the shift gives $`\Theta_0<591/1000`$.

## 4. A uniform expansion at fixed scaled angular momentum

**Analytic inputs.** We use [2, Corollary 2.2, (2.1)–(2.2)] for normalized eigenfunctions with energy at most $`\Theta_0 b+C b^{2/3}`$ for fixed $`C>0`$. Moments of order $`k`$ of boundary distance and boundary distance to the equator (angular distance upon radial projection near the sphere) are respectively $`O(b^{-k/2})`$ and $`O(b^{-k/4})`$ for the density $`|\psi|^2+b^{-1}|(-i\nabla+bA)\psi|^2`$. We use these estimates for arbitrarily large fixed integers $`k`$.

Let $`\mu(\xi)`$ be the first Neumann eigenvalue of $`G(\xi)=-\partial_x^2+(x+\xi)^2`$ on the half-line. It has a unique nondegenerate minimum $`\Theta_0=\mu(\xi_0)`$, $`\xi_0<0`$ (opposite shift sign to [1]). Put $`\delta=\mu''(\xi_0)/2>0`$. The normalized ground state $`u`$ there and the reduced inverse applied to rapidly decreasing smooth data are rapidly decreasing with all derivatives [2, Lemmas A.2–A.3]. Define

```math
M(q)=-\partial_y^2+\delta(q+y^2/2)^2\quad\text{on }\mathbb R,\qquad
\Lambda(q)=\lambda_1(M(q)).
```

Taking $`y=(4/\delta)^{1/6}\rho`$ reduces this to a positive multiple of the family with potential $`(\rho^2+\zeta)^2`$ and $`\zeta=2q(\delta/4)^{1/3}`$. Thus $`\Lambda`$ has a unique nondegenerate minimum $`\Lambda_*=\Lambda(q_0)>0`$ [2, Lemma A.7].

**Sector lemma.** Put $`h=b^{-1/6}`$, $`q=h^2(m-b/2-\xi_0\sqrt b)`$. On each fixed compact interval about $`q_0`$ there are smooth coefficients giving uniformly

```math
E_m(b)/b=\Theta_0+h^2 F(h,q)+O(h^9),\qquad
F(h,q)=\Lambda(q)+\sum_{j=3}^8 h^{j-2}e_j(q).
```

Every active sector satisfies $`q\to q_0`$. We prove this lemma to control the error below the scale $`h^8`$ of the eventual differences.

### Construction

In spherical coordinates set $`r=1-h^3 x,\ \theta=\pi/2+h^2y,\ R=r\cos(h^2y)`$. Absorb the constant Jacobian factor into the amplitude. The density is $`r^2\cos(h^2y)`$ and the sector operator divided by $`b`$ is

```math
-\partial_x^2+\frac{2h^3}r\partial_x
-\frac{h^2}{r^2}(\partial_y^2-h^2\tan(h^2y)\partial_y)
+\left(\frac{1-R^2}{2h^3R}+\frac{\xi_0+hq}R\right)^2 .
```

At $`x=0`$ impose Neumann data. Write the Taylor coefficients as $`T_j`$. With $`a=x+\xi_0,\ v=q+y^2/2`$ the first three are $`T_0=G(\xi_0),\ T_1=2av,\ T_2=-\partial_y^2+v^2`$. Indeed $`1-R^2=1-r^2+r^2\sin^2(h^2y)`$, so the signed factor is $`a+hv+O(h^3)`$ at fixed coordinates. Higher coefficients are polynomial differential operators.

Project in flat $`x`$ measure onto $`u`$ by $`\Pi`$ and denote by $`S`$ the inverse of $`T_0-\Theta_0`$ on the complement, zero on the ground space. Write $`\psi_j=u v_j(y)+w_j`$, $`\Pi w_j=0`$, $`w_0=0`$, $`e_0=\Theta_0`$. We solve through order eight

```math
(T_0-\Theta_0)\psi_k=-\sum_{j=1}^k(T_j-e_j)\psi_{k-j}.
```

At each step apply $`-S`$ to the sum to obtain $`w_k`$, keeping as yet free amplitudes symbolic. Since $`\langle u,au\rangle=\mu'(\xi_0)/2=0`$, the first projection gives $`e_1=0`$ and $`w_1=-2S(au)vv_0`$. The second projection gives the operator

```math
-\partial_y^2+(1-4\langle au,Sau\rangle)v^2=M(q),
```

where the coefficient of $`v^2`$ equals $`\delta`$. Indeed, for the positive normalized eigenfunction, differentiating the eigenvalue equation at the minimum gives $`(T_0-\Theta_0)u_\xi=-2au`$ with $`u_\xi\perp u`$, so $`u_\xi=-2S(au)`$. Differentiating $`\mu'`$ gives $`\mu''(\xi_0)=2+4\langle au,u_\xi\rangle`$. Take $`e_2=\Lambda(q)`$ and $`v_0`$ the positive normalized ground state of $`M(q)`$.

At order $`k\ge3`$ projection kills the term involving $`v_{k-1}`$. The only dependence of $`w_{k-1}`$ on $`v_{k-2}`$ is $`-S T_1(u v_{k-2})`$. Combining it with the direct second-order term gives

```math
(M(q)-\Lambda(q))v_{k-2}=e_k v_0+g_k
```

with all of $`g_k`$ known. Solvability requires $`e_k=-\langle v_0,g_k\rangle`$. Invert on $`v_0^\perp`$ with $`v_{k-2}\perp v_0`$. This determines through $`v_6`$. Set $`v_7=v_8=0`$ and evaluate all remaining complement terms. All coefficients are real and every normal profile has Neumann data.

The full-line family has a common domain, simple ground state and a uniform gap on compact parameter intervals by compact resolvent, simplicity and continuity. Polynomial perturbations of degree at most two are relatively bounded with respect to the quartic oscillator with relative bound zero, as follows by bounding the squared norm of $`y^2 u`$ by a constant times the form plus the squared norm and using Cauchy–Schwarz. Simple-eigenvalue perturbation gives smooth dependence of the ground projection and reduced inverse. For rapid decay of solutions to $`(M-\Lambda)w=f`$ with rapidly decreasing data, test against $`p^2w`$ with $`p=\langle y\rangle^k`$ smoothly truncated at large radius. Integration by parts bounds

```math
\|(pw)'\|^2+c\|y^2pw\|^2
\le C\|pw\|^2+\|pf\|\|pw\|+\|p'w\|^2
```

uniformly using the quartic lower bound and cutoffs with $`|p'|\le C_k\langle y\rangle^{k-1}`$. Starting with $`k=0`$ and increasing by two yields all weights by passage to the limit. The equation supplies higher derivatives. The same induction after parameter differentiation uses the gap for the initial norm and lower derivatives for the right side. Together with [2, Lemma A.3] this gives uniform rapid decay for the finite sums of products in the recursion.

Cut off $`\sum_{j=0}^8 h^j\psi_j`$ by smooth factors equal to one for $`h^3x,|h^2y|\le1/4`$ and supported where both are below $`1/2`$, constant in the normal variable near zero. Commutators cost less than any power of $`h`$ by decay. On this support Taylor remainders in the operator coefficients are $`O(h^9(1+x+|y|)^C)`$ for some fixed $`C`$. Indeed the identity for $`1-R^2`$ removes the division by $`h^3`$ using $`\sin w/w`$, and all inverse metric factors have bounded denominators away from zero along the Taylor segment. The norm tends to one and the residual in the scaled operator is $`O(h^9)`$. The spectral theorem locates an eigenvalue to that accuracy.

### Identifying the eigenvalue and all competing sectors

Rounding $`b/2+\xi_0\sqrt b+b^{1/3}q_0`$ to the nearest integer gives $`\lambda/b\le\Theta_0+h^2(\Lambda_*+o(1))`$. Take any normalized sector eigenvector with eigenvalue $`E/b\le\Theta_0+C h^2`$ in scaled units. The moment bounds allow a smooth cutoff to

```math
0\le x\le 2h^{-1/10},\qquad |y|\le 2h^{-3/5}
```

equal to one within half those limits. Indeed $`x`$ and $`h^{1/2}y`$ have bounded moments of every fixed order near the boundary, and the region away from it has arbitrarily small polynomial mass and scaled kinetic energy. On either tail the corresponding scaled variable is at least $`h^{-1/10}`$ in absolute value, giving a bound $`O(h^{k/10})`$ by the moment of order $`k`$. The cutoff derivatives in the scaled form are bounded on their supports. The product rule and arbitrarily large $`k`$ thus give errors $`O(h^L)`$ in norm and scaled form for every fixed $`L`$.

Let $`w`$ be the cut-off amplitude extended by zero to the flat half-plane $`x\ge0`$. Put $`\alpha=h^3(m-b/2)`$, $`T=x+hy^2/2`$ and let $`V`$ denote the signed factor in the square. Then

```math
RV=\alpha+\frac{1-R^2}{2h^3},\qquad
\frac{1-R^2}{2h^3}
=x-\tfrac12 h^3x^2+\tfrac12hr^2y^2
   \left(\frac{\sin(h^2y)}{h^2y}\right)^2 .
```

Here the sinc factor has its continuous value at zero. The expression for $`(1-R^2)/(2h^3)`$ lies between zero and $`T`$. The moments give $`\|Tw\|=O(1)`$, and the scaled energy gives $`\|Vw\|=O(1)`$ since the density is uniformly comparable to one. Thus $`|\alpha|\,\|w\|=O(1)`$ and $`\alpha=O(1)`$.

On the cutoff $`h^3x=O(h^{29/10})`$ and $`h^4y^2=O(h^{14/5})`$. Consequently

```math
r^{-2}-1=O(h^{29/10}),\qquad
r^2\cos(h^2y)-1=O(h^{14/5}).
```

By $`1-(\sin t/t)^2=O(t^2)`$, the error in replacing $`(1-R^2)/(2h^3)`$ by $`T`$ is at most $`C(h^3x^2+hy^2(h^3x+h^4y^2))`$. Also $`R^{-1}-1=O(h^3T)`$. Since $`T=O(h^{-1/5})`$, we obtain the uniform estimate

```math
V=T+\alpha+O(h^3(1+T)^2)=T+\alpha+O(h^{13/5}).
```

Removing the density and replacing $`r^{-2}`$ by one costs $`O(h^{14/5})`$ in the bounded scaled form, since all three terms are nonnegative. Replacing the squared potential costs at most $`\|(V-T-\alpha)w\|(2\|Vw\|+\|(V-T-\alpha)w\|)=O(h^{13/5})`$. Hence in flat measure $`\|w\|^2=1+o(h^2)`$ and

```math
E/b=\|w_x\|^2+\|(x+\alpha+hy^2/2)w\|^2+h^2\|w_y\|^2+o(h^2).
```

**Uniform fiber bound.** Choose a fixed $`K>|\xi_0|`$ large enough that $`\alpha\ge-K`$. The parameter $`\xi=\alpha+hy^2/2=\xi_0+h(q+y^2/2)`$ is bounded below by $`-K`$ but reaches $`\alpha+h^{-1/5}/2`$ at $`y=h^{-3/5}`$. For some $`c>0`$ we have

```math
\mu(\xi)\ge\Theta_0+c(\xi-\xi_0)^2\qquad(-K\le\xi<\infty).
```

Indeed $`(\mu(\xi)-\Theta_0)/(\xi-\xi_0)^2`$ extends continuously at $`\xi_0`$ with value $`\delta>0`$ and is positive elsewhere by uniqueness. For $`\xi\ge0`$ we have $`(x+\xi)^2\ge\xi^2`$ on the half-line, so for large $`\xi`$ the quotient is bounded below by $`(\xi^2-\Theta_0)/(\xi+|\xi_0|)^2\to1`$. Taking a positive minimum on the remaining compact interval proves the bound.

For each $`y`$, the first two terms of the flat form integrated in $`x`$ dominate $`\mu(\xi)\|w(\cdot,y)\|_2^2`$. Integrate in $`y`$, subtract $`\Theta_0\|w\|^2`$ and divide by $`h^2`$. Since $`E/b\le\Theta_0+Ch^2`$ and $`\|w\|^2=1+o(h^2)`$, this yields

```math
\|w_y\|^2+c\|(q+y^2/2)w\|^2\le C'.
```

It follows that $`q`$ stays bounded. Large positive $`q`$ violates the potential bound. For $`q\to-\infty`$, write $`q=-L`$. The set $`|q+y^2/2|\le A`$ has length $`2(\sqrt{2(L+A)}-\sqrt{2(L-A)})\to0`$ for fixed $`A`$ and $`L>A`$. Its complement carries at most $`C'/(cA^2)`$ mass, so for large fixed $`A`$ the set carries at least half the mass. This contradicts $`\sup_y\|w(\cdot,y)\|_2^2\le2\|w\|\|w_y\|`$ by integration of the derivative of that squared norm.

Pass to a subsequence with $`q\to Q`$. The bound on $`(q+y^2/2)w`$ now controls $`y^2w`$, and the flat potential bound then controls $`xw`$. These give tightness, and the first derivatives are bounded. Local compactness gives strong $`L^2`$ convergence along a further subsequence. Since $`h(q+y^2/2)w=O(h)`$ in norm, the $`G(\xi_0)`$ form tends to $`\Theta_0`$. Its gap forces a limit $`u(x)v(y)`$ with $`\|v\|=1`$. Apply the fiber bound by $`\mu`$ before subtracting $`\Theta_0`$ and dividing by $`h^2`$. On bounded $`y`$ sets Taylor expansion of $`\mu(\xi_0+h(q+y^2/2))`$ is uniform, and the excess is nonnegative everywhere. Weak lower semicontinuity and then exhaustion give

```math
\liminf (E/b-\Theta_0)/h^2\ \ge\
\|v'\|^2+\delta\|(Q+y^2/2)v\|^2\ge\Lambda(Q).
```

For active sectors the rounded trial forces $`Q=q_0`$. If the constructed eigenvalue ever failed to be the sector ground energy along a sequence in the compact interval with $`h\to0`$, take it and the lower eigenvalue with orthogonal eigenvectors. Both have limiting scaled correction at most $`\Lambda(Q)`$. Taking a common subsequence preserves orthogonality because the cutoff loses $`o(1)`$ in norm and the density tends uniformly to one there. Equality in the limiting form bound makes the two limiting tangential factors orthonormal ground states of the same $`M(Q)`$, impossible by simplicity. This proves the uniform sector lemma.

## 5. Crossings at large field

Let $`A_0=\Lambda''(q_0)>0`$. By the implicit function theorem $`F_q(h,p(h))=0`$ for a smooth $`p(0)=q_0`$, with uniform strict convexity nearby. Define

```math
B(b)=b/2+\xi_0\sqrt b+b^{1/3}p(h),\qquad
J(b)=b[\Theta_0+h^2 F(h,p(h))].
```

Then $`B'=1/2+o(1),\ B''=o(1),\ J''=o(1)`$ by differentiation. For an active sector comparison with the nearest integer to $`B`$ gives $`h^2(q-p)^2=O(h^6)`$ by §4 and strict convexity. Hence $`m-B=O(1)`$. For all bounded offsets, Taylor expansion with $`q-p=h^2(m-B)`$ gives

```math
E_m(b)=J(b)+\tfrac12 A_0(m-B(b))^2+O(h).
```

When $`B\in[m+1/4,m+3/4]`$ only $`m,m+1`$ can win. At the two ends the unique winners are respectively $`m,m+1`$, and between successive windows the nearest integer wins uniquely. Indeed the excluded bounded offsets have a uniformly positive excess in the squared distance over the nearest integer.

To exclude repeated transitions fix $`d>0`$. The last concavity in §2 gives

```math
D_m'(b)\le
\frac{E_{m+1}(b)-E_{m+1}(b-d)}d
-\frac{E_m(b+d)-E_m(b)}d+\frac d2.
```

All three fields have bounded offsets throughout a window. The contribution from $`J`$ tends to zero by its second derivative. Inserting $`B(b\pm d)=B(b)\pm d/2+o(1)`$ yields $`-A_0/2+A_0 d/4+d/2+o(1)`$ as upper bound. Choose $`0<d<2A_0/(A_0+2)`$. This proves uniqueness and transversality for every late window since $`B`$ increases to infinity.

At such a crossing put $`s=h^2(m+1/2-b/2-\xi_0\sqrt b)`$. The centered divided difference

```math
H(h,s)=\int_{-1/2}^{1/2} F_q(h,s+h^2 t)\,dt
```

is smooth with $`H(0,q_0)=0,\ H_s(0,q_0)=A_0`$. Its local zero $`\sigma(h)`$ differs from $`p(h)`$ by $`O(h^4)`$ by symmetry and Taylor expansion. Since $`s\to q_0`$ and the sector difference divided by $`b`$ is $`h^4 H+O(h^9)`$, equality gives $`s=\sigma(h)+O(h^5)`$. Thus $`B(\beta_m)=m+1/2+O(h^2)`$, proving the spacing by the mean value theorem. Moreover $`F_q=O(h^2)`$ on the segment joining $`s-h^2/2`$ and $`\sigma(h)-h^2/2`$. Consequently at $`h=\beta_m^{-1/6}`$,

```math
\eta_m=Z(h)+O(h^9),\qquad
Z(h)=\Theta_0+h^2 F(h,\sigma(h)-h^2/2).
```

Smoothness gives $`Z'(h)=2h\Lambda_*+O(h^2)`$. The derivative of $`Z(b^{-1/6})`$ is therefore $`-\Lambda_* b^{-4/3}/3+O(b^{-3/2})`$. Using the spacing and subtracting the two value estimates proves the theorem, since $`h^9=b^{-3/2}=o(b^{-4/3})`$. Only the smooth approximants were differentiated in this comparison.

## 6. Scope and sources

The first decrease, the full order of intermediate active sectors and an effective starting field for the asymptotic conclusions remain undetermined here. The theorem concerns the ground-state envelope. We have not classified inactive intersections or proved a single maximum. The exact checks in §3 use the saved witnesses. We did not rerun the optional search or check its convergence. The localization and model results cited in §4 are external inputs whose proofs have not been independently verified here.

1. C. Léna and M. Sundqvist, [*Monotonicity and the de Gennes bound for the magnetic Neumann Laplacian in the disk*](https://arxiv.org/pdf/2609.08774), §§1.1–1.3, Theorem 1.3, (7), §1.5.
2. S. Fournais and M. Persson, [*Strong diamagnetism for the ball in three dimensions*](https://arxiv.org/pdf/0911.4838), §1.4, Corollary 2.2, Appendix A. Numbering follows the arXiv text.

## Changes

2026-12-27 (version 1). The draft underestimated the density error and assumed a compact range for the fiber parameter. At $`x=0,\ y=h^{-3/5}`$ the density defect is $`1-\cos(h^{7/5})\sim h^{14/5}/2`$, and the fiber parameter is $`\alpha+h^{-1/5}/2`$. Section 4 now uses the uniform density error $`O(h^{14/5})`$, keeps $`O(h^{29/10})`$ for $`r^{-2}-1`$, and proves quadratic growth above the minimum on $`[-K,\infty)`$. These estimates close the gap in the compactness argument. The first five normalized crossing energies increase strictly, and the tail decreases strictly to $`\Theta_0`$ from above. The intermediate transitions remain unclassified.
