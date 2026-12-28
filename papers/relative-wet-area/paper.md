# The area of the planar relative wet part

2026-12-27 (version 1)

> **Status.** AMR-2026-288, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proofs are analytic. The symbolic checks of local coefficients, disk examples, beta integrals and contact scales are supplementary. A separate session of OpenAI Codex ([ANS-1601](../../reviews/ANS-1601-codex-review-AMR-2026-288.md)), the same kind of system as the author, reviewed an earlier draft of version 1. The reviewer found a counterexample to Theorem 2 in the draft and a miscount of the negative controls. The corrected fourth coefficient is strictly negative and equals −π/192 for the unit disk. Another separate OpenAI Codex session checked the corrected coefficient, the disk residual, the sample-size shift and the comparison with the classical multiplier. It independently checked disk examples and 84 beta integrals. The full revision, the expanded program and the publication edits were not reviewed again. [Fodor and Papvári, (3.1) and (4.1)](https://arxiv.org/pdf/2509.11702#page=7) give the random-polygon integral used here. [Schütt, Werner and Yalikun, Theorem 1](https://arxiv.org/pdf/2504.15488#page=3) give the leading term for a ball. [Reitzner](https://www.researchgate.net/publication/226047153_The_Floating_Body_and_the_Equiaffine_Inner_Parallel_Curve_of_a_Plane_Convex_Body) treats the classical half-plane case. [Bianchi, Segala and Volčič, Remark 2.2(b)](https://people.dimai.unifi.it/bianchi/lavori/bianchi_segala_volcic_covariogram_c2_JDG_rivista.pdf#page=7) give an earlier directional cubic expansion of the covariogram for coincident bodies. See also [Haddad on planar convolution bodies](https://arxiv.org/abs/2405.00212). [Fodor, Kevei and Vígh, Theorem 1](https://arxiv.org/pdf/2110.12191#page=2) study logarithmic behavior for random hulls in disc-polygons with corners. Both input boundaries in the mixed-contact example here have six continuous derivatives. No human has checked anything. There is no formal proof and no novelty claim.

## 1. Question and results

Fodor and Papvári [1, pp. 3, 20–21] conjecture an expansion of the planar relative wet area in powers of $`\delta^{1/3}`$ and suggest recovering its coefficients from random polygons. We prove the expansion under a strict curvature gap and for coincident bodies, the two regimes of their Theorems 1.1 and 1.3. In the coincident case the fourth coefficient is strictly negative whenever $`k\ge4`$. We derive a geometric correction to the classical integral formula and give a mixed-contact counterexample to the expansion under smoothness and relative convexity alone.

Write $`A`$ for area. For plane convex bodies $`K,L`$ define

```math
\Phi(m)=A(K\setminus(L-m)),\quad T_\delta=\{m:\Phi(m)\le\delta\},\quad
F_\delta=\bigcap_{m\in T_\delta}(L-m),\qquad W(\delta)=A(K\setminus F_\delta).
```

Thus $`F_\delta=K^L_\delta`$ and $`W=A(K^L(\delta))`$ in [1, pp. 2–3]. Assume that a translate of the second body contains the first. The cut parameter is absolute area. A fractional cut $`s`$ means $`\delta=sA(K)`$. Relative convexity means $`F_0=K`$. The random hull $`K_n^L`$ is the intersection of all translates containing the independent uniform sample of size $`n`$ in $`K`$. We count corners as vertices, meaning points with distinct supporting normals. We use $`k\ge2`$ integral and $`C^{k+2}_+`$ boundaries, meaning $`C^{k+2}`$ with strictly positive curvature. The display in [1, Section 5] pairs $`f_k`$ with exponent $`(k-1)/3`$. We index by exponent, writing $`f_j`$ at $`j/3`$ and taking the proposed error to be $`O(\delta^{k/3})`$.

Put $`u=(\cos\theta,\sin\theta)`$, $`v=Ju=u'`$ with $`J`$ the positive quarter-turn. Write $`h_M`$ for support, $`x_M=h_Mu+h_M'v`$ for the boundary point of normal $`u`$, and $`\rho_M=h_M+h_M''=1/\kappa_M`$ for curvature radius. A prime denotes angular differentiation here. Subscripts $`s,ss`$ on curvature denote counterclockwise arc-length derivatives on the indicated body, as in [1]. All angular integrals run over one turn.

**Theorem 1 (strict gap).** Suppose $`d=\kappa_K-\kappa_L>0`$ at each pair of boundary points with the same outer normal. This includes $`\max\kappa_L<1<\min\kappa_K`$ in [1, (1.1)]. Then

```math
W(\delta)=\sum_{\substack{2\le j\le k\\j\ {\rm even}}} f_j\delta^{j/3}
         +O(\delta^{(k+1)/3}).
```

Set

```math
c=(3/(2d))^{1/3},\qquad b=dc^2/2,\qquad
E_M=\frac{\kappa_{M,ss}+3\kappa_M^3}{24}
       -\frac{5\kappa_{M,s}^2}{72\kappa_M},\qquad e=E_K-E_L .
```

Then, through the orders available,

```math
f_2=\int\rho_K b\,d\theta,\qquad f_3=0,\qquad
f_4=\int\left(\frac{\rho_K e c^4}{5}
                    +\frac{(b')^2-b^2}{2}\right)d\theta .
```

In particular $`k\ge4`$ suffices for the fourth coefficient.

**Theorem 2 (coincidence).** For $`K=L`$ let $`P`$ have radial function $`1/w_L(Ju)`$, where $`w_L(u)=h_L(u)+h_L(-u)`$. Then $`W`$ has an integer-power expansion through degree $`k`$ with error $`O(\delta^{k+1})`$, beginning with

```math
W(\delta)=\delta\int \rho_L h_P\,d\theta-\delta^2 A(P)+O(\delta^3).
```

For $`e_0=(\cos\alpha,\sin\alpha)`$ set $`w=w_L(Je_0)`$ and $`S=\kappa_L(Je_0)+\kappa_L(-Je_0)`$. For $`k\ge4`$,

```math
[\delta^4]W=-\frac1{24}\int\frac{S}{w^5}\,d\alpha<0 .
```

Section 4 gives all even coefficients through degree $`k`$. Both Theorems 1 and 2 give asymptotic expansions to all orders for smooth bodies.

**Theorem 3 (random comparison).** In both cases the expected vertex count has the local integral representation in Section 5 with density $`G=4\delta W'+D`$. Chord segments and level curvature determine the correction $`D`$. The classical multiplier fails even for disks.

**Theorem 4 (mixed contact).** There are $`C^6_+`$ bodies with $`K`$ relatively convex for which $`W(\delta)\sim B\delta^{2/3}`$, $`B>0`$, and $`W(\delta)-B\delta^{2/3}\ge c_0\delta\log(1/\delta)`$ for all sufficiently small positive $`\delta`$, with $`c_0>0`$. This addresses a reading of Section 5 without the two regimes of Section 1.

## 2. The support and the chord

For a twice differentiable function $`g`$ with continuous positive $`g+g''`$, the curve $`gu+g'v`$ has velocity $`(g+g'')v`$. Its projection on $`u(\alpha)`$ increases and then decreases on the two semicircles ending and starting at $`\alpha`$, since the derivative has sign $`\sin(\alpha-\theta)`$. Its convex hull has support $`g`$ and this curve as boundary. For small cuts the set of admissible shifts is compact by continuity of the loss and containment in the bounded difference set of the two bodies. The support inequalities for $`F_\delta`$ are exactly $`y\cdot u\le h_L(u)-h_{T_\delta}(u)`$ for every $`u`$. Thus if

```math
q=h_{T_\delta}-h_L+h_K,\qquad \rho_K-q-q''>0,
```

then $`h_{F_\delta}=h_K-q`$. Integrating one half the determinant of position and velocity and integrating by parts gives $`A=\tfrac12\int(h^2-(h')^2)\,d\theta`$. Consequently

```math
W=\int\rho_K q\,d\theta-\frac12\int(q^2-(q')^2)\,d\theta . \qquad (1)
```

For a body $`M`$ use coordinates $`x_M+\xi v-yu`$, writing the local boundary as $`y=H_M(\theta,\xi)`$ with interior at greater depth. Let $`s_M,z_M`$ be the tangential midpoint coordinate and depth of the chord of length $`2a`$ parallel to $`v`$ near this support point. Denote the area between chord and outer arc by $`B_M`$. The endpoints have coordinates $`(s_M\pm a,z_M)`$. Differentiating the integral of $`z_M-H_M`$ between them gives

```math
B_{M,a}=2a z_{M,a},\qquad
B_M=2a z_M-2\int_0^a z_M(\theta,t)\,dt . \qquad (2)
```

Here and below local intervals can be chosen uniformly by compactness. The inverse normal map is $`C^{k+1}`$ by positive curvature. Thus the implicit graph is jointly $`C^{k+1}`$ and separately $`C^{k+2}`$ in the space coordinate. Its slope is jointly $`C^{k+1}`$ as well, being a ratio of directional derivatives of a local $`C^{k+2}`$ defining function evaluated on that graph with denominator bounded away from zero. Solve

```math
\frac12\int_{-1}^1 H_{M,\xi}(\theta,s_M+at)\,dt=0 .
```

The derivative in the center at zero is $`\kappa_M>0`$. The implicit function theorem gives an even $`C^{k+1}`$ center in signed $`a`$. The mean of the endpoint depths gives the same regularity and parity for $`z_M`$. Both vanish at zero, so division by $`a^2`$ leaves jointly $`C^{k-1}`$ functions by Taylor's integral remainder.

In the graph, $`H''=\kappa(1+(H')^2)^{3/2}`$ with derivatives here in $`\xi`$. Using $`ds/d\xi=\sqrt{1+(H')^2}`$ gives quadratic, cubic and quartic coefficients $`\kappa/2,\kappa_s/6,(\kappa_{ss}+3\kappa^3)/24`$. The divided difference first gives $`s_M=S a^2+\cdots`$, $`S=-\kappa_s/(6\kappa)`$. In the endpoint mean the shift adds $`(\kappa S^2+\kappa_s S)/2`$ at degree four. Hence

```math
z_M=\kappa_M a^2/2+E_M a^4+O(a^6)
```

when $`k\ge4`$. For the last remainder one may use $`s_M=S a^2+O(a^4)`$ and the graph through degree five with bounded sixth derivative. All lower regularity uses below follow from the divided functions.

## 3. Proof of Theorem 1

Since $`\rho_L-\rho_K>0`$, Section 2 makes $`h_L-h_K`$ the support of a body $`M`$. Then $`L=K+M`$ and the support inequalities give $`T_0=M`$ and $`F_0=K`$. At $`m=x_M(u)`$ the only common boundary point of $`K,L-m`$ is $`x_K(u)`$. Any contact would give a supporting normal of $`M`$ at $`m`$, uniquely $`u`$. Separation off fixed contact neighborhoods is uniform by compactness.

At each angle choose the small positive $`a`$ satisfying

```math
B_K-B_L=\delta,\qquad q_*=z_K-z_L .
```

By (2) the left side is asymptotic to $`2da^3/3`$ with derivative asymptotic to $`2da^2`$, uniformly. The solution exists and is unique locally. Align the endpoints by taking

```math
m=x_L-x_K+q_*u+(s_L-s_K)v .
```

The depth of the first graph minus that of the translated second graph has uniformly positive second derivative near contact, also after this small displacement. It vanishes at the two endpoints, is negative between them and positive to either side locally. The separation just proved excludes further cuts. The cap area is exactly the difference of the two segments, with transverse endpoints.

A direct extremal argument shows that this translate is active. Above the common chord line, every translate with the same normal projection of its shift has exactly $`B_L`$ area, while $`K`$ has $`B_K`$. Increasing that projection strictly decreases the available area above the fixed line, even if the tangential shift changes. The loss would exceed $`\delta`$. Hence $`h_{T_\delta}=h_L-h_K+q_*`$, so $`q=q_*`$. At fixed $`\delta`$ the derivative of this support equals $`m\cdot v`$ by differentiating the supporting equality with the maximizer held fixed in the supporting inequality. Thus

```math
q'=s_L-s_K,\qquad \partial_\delta q=1/(2a), \qquad (3)
```

the second equality following from (2).

Put $`\epsilon=\delta^{1/3}`$. Equation (2) makes $`(B_K-B_L)/a^3`$ even and $`C^{k-1}`$ with positive value at zero. Inverting $`a`$ times its cube root gives $`a=\epsilon C(\theta,\epsilon)`$ with $`C`$ positive, even and $`C^{k-1}`$ (equivalently solve for $`C`$ after division). Therefore $`q=\epsilon^2 Q`$ and $`q'=\epsilon^2 S_*`$ for even, jointly $`C^{k-1}`$ functions, using the centers in (3) for the second assertion. In particular $`q''=O(\epsilon^2)`$ even at $`k=2`$. This verifies the positivity needed in (1). Taylor expansion of $`W/\epsilon^2`$ through degree $`k-2`$ with bounded error of order $`\epsilon^{k-1}`$ proves the claimed parity and remainder.

For a recursion, each successive even center coefficient has multiplier $`\kappa_M`$ in the divided difference. Take the endpoint mean and write $`Z_{2i}=[a^{2i}](z_K-z_L)`$. Solve, as a truncated series,

```math
1=\sum_{i\ge1}\frac{4i}{2i+1} Z_{2i}\epsilon^{2i-2} C^{2i+1}.
```

The initial solution is $`c`$ and each subsequent unknown has multiplier $`2dc^2`$. In particular $`\delta=2da^3/3+8ea^5/5+\cdots`$ gives $`a=c\epsilon-4ec^3\epsilon^3/(5d)+\cdots`$ and $`q=b\epsilon^2+ec^4\epsilon^4/5+\cdots`$. Equations (1) and (3) now give the formulas in Theorem 1. The tangential motion of the contact contributes the squared derivative term.

## 4. Proof of Theorem 2

For a unit vector $`e_0`$ let $`\ell(y)`$ be chord length on a line parallel to it at transverse coordinate $`y`$. Slicing gives, for small $`r>0`$,

```math
\Phi(re_0)=\int\min(r,\ell(y))\,dy
=r w_L(Je_0)-\int_0^r\big(z_L(Je_0,t/2)+z_L(-Je_0,t/2)\big)\,dt .
```

Indeed the derivative is the length of the interval where $`\ell>r`$. Its endpoint losses are the displayed depths, since the upper and lower endpoints of the fibers give a strictly concave length function by strict convexity. Monotonicity along rays and uniform positive initial slope give the whole small sublevel set.

After division by $`r`$, substitute $`t=r s`$ in the depth integral. Section 2 then gives a positive, jointly $`C^{k+1}`$, even extension $`U(e_0,r)`$ of $`\Phi(re_0)/r`$ from the positive side. At $`\delta=0`$ the left side of $`R U(e_0,\delta R)=1`$ has derivative $`w>0`$ in $`R`$. The implicit function theorem and uniqueness give $`r=\delta R(e_0,\delta)`$ with an even jointly $`C^{k+1}`$ factor satisfying $`R(e_0,0)=1/w_L(Je_0)`$. This is the radial function of the polar of $`J(L-L)`$. Since $`w+w''=\rho_L(Je_0)+\rho_L(-Je_0)`$, the determinant of velocity and acceleration of $`e_0/w`$ is $`(w+w'')/w^3>0`$. The scaled radial curve remains positively curved by uniform $`C^2`$ convergence. Its outward angle increases once around the circle (it differs from the radial angle by a periodic angle in $`(-\pi/2,\pi/2)`$). Inverting that angle gives the support $`h_{T_\delta}=\delta p(\theta,\delta)`$ with even $`C^k`$ factor and $`p(\theta,0)=h_P`$. The curvature radius of $`T_\delta`$ is uniformly $`O(\delta)`$, so $`\rho_L-\rho_T>0`$ for small cuts. In (1) the quadratic integral is the area of $`T_\delta`$, which we can also integrate in polar coordinates. Thus

```math
W=\delta\int\rho_L p\,d\theta-\frac{\delta^2}{2}\int R(e_0,\delta)^2\,d\alpha .
```

Expand $`p`$ through degree $`k-1`$ and $`R^2`$ through degree $`k-2`$. Their uniform Taylor errors are $`O(\delta^k)`$ and $`O(\delta^{k-1})`$, respectively, giving the stated remainder even at $`k=2`$. Since both factors are even in the cut parameter, the first integral contributes only odd degrees after multiplication by $`\delta`$. The second gives, for $`1\le 2m\le k`$ with $`m`$ a positive integer,

```math
[\delta^{2m}]W=-\frac12\int [\delta^{2m-2}]\big(R(e_0,\delta)^2\big)\,d\alpha .
```

Here brackets extract Taylor coefficients. At degree two the polar area formula gives $`-A(P)`$. To compute degree four, take $`k\ge4`$. The two depths in the slicing identity sum to $`St^2/8+O(t^4)`$ by Section 2. Integration and inversion give, uniformly in angle,

```math
\delta=wr-\frac{S}{24}r^3+O(r^5),\qquad
R=\frac1w+\frac{S}{24w^4}\delta^2+O(\delta^4).
```

Thus $`[\delta^2]R^2=S/(12w^5)`$, proving the fourth-coefficient formula and its strict sign. Higher coefficients follow by expanding the same implicit equation and the inverse normal angle in succession.

For the unit disk, slicing gives $`\frac{d}{dr}\Phi(re_0)=2\sqrt{1-r^2/4}`$. Thus $`\delta=2r-r^3/12+O(r^5)`$ and $`r=\delta/2+\delta^3/192+O(\delta^5)`$. Since $`\max_{|m|\le r}|x+m|=|x|+r`$, the floating radius is $`1-r`$, giving

```math
W=\pi(2r-r^2)=\pi\delta-\frac{\pi}{4}\delta^2
       +\frac{\pi}{96}\delta^3-\frac{\pi}{192}\delta^4+O(\delta^5).
```

For any invertible linear map of determinant modulus $`D_0`$ applied to both bodies, the new wet area is $`D_0 W(\delta/D_0)`$ by change of variables. This also gives the equal-ellipse example.

## 5. Proof of Theorem 3

Write $`A_0=A(K)`$. On $`\partial T_\delta`$ in normal direction $`u`$, let $`2a`$ be the common chord length and $`B_K,B_L`$ the segment areas on its $`u`$ side. For equal bodies these segments can be large. Write $`\rho_T,\rho_F`$ for the radii of $`T_\delta,F_\delta`$. Define

```math
G=2\int\frac{B_L\rho_T}{a}\,d\theta,\qquad
D=2\int\frac{B_K\rho_T-\delta\rho_L}{a}\,d\theta .
```

Then for some $`0<\eta<A_0`$ and $`\lambda=1-\eta/A_0`$,

```math
G=4\delta W'(\delta)+D,\qquad
\mathbb E V_n=\frac{\binom n2}{A_0^2}
\int_0^\eta(1-\delta/A_0)^{n-2}G(\delta)\,d\delta+O(n^2\lambda^{n-2}), \qquad (4)
```

where $`V_n=f_0(K_n^L)`$.

**Geometry of the level.** In the strict case the shifts in Section 3 exhaust each small positive level. The convex hull of $`T_\delta`$ has the support found there, with positive radius, and every boundary point is attained. Along rays from an interior point of $`T_0`$, membership of each $`y\in K`$ in $`L-m`$ persists over an initial interval by convexity. This fills the hull. The loss increases strictly on such a ray whenever it lies between zero and $`A_0`$. Indeed at a point of $`\partial(L-m)`$ inside $`K`$ the ray velocity has strictly positive projection on the outer normal since the initial translate contained $`K`$ strictly. Moving farther loses positive area there. In the equal case Section 4 gives precisely two transverse crossings at chord lengths $`r`$, one near each transverse extreme.

In both cases the gradient of the loss is the integral of the outer normal along the arc of $`\partial(L-m)`$ inside $`K`$. A shift velocity $`w`$ gives signed strip loss $`w\cdot n`$ per unit length per unit time, with quadratic area error at the two transverse ends by local graph coordinates. Integration gives the clockwise quarter-turn of the oriented endpoint difference, of length $`2a`$ and pointing along $`u`$ as loss increases. Thus the arc is on the $`u`$ side, and $`B_K-B_L=\delta`$ by closing both arcs with the chord. The normal speed of the level is $`1/(2a)`$. Differentiating the support area formula yields $`W'=\int \rho_F/(2a)\,d\theta`$ with $`\rho_F=\rho_L-\rho_T`$, proving the first equality in (4).

**Counting.** For the sample $`Y_i`$ the feasible translations form $`T=\bigcap_i(L-Y_i)`$ with interior almost surely, since a containing translate contains all interior sample points strictly. Two distinct translates overlapping in their interiors have precisely two transverse boundary crossings. Slicing parallel to the displacement gives a strictly concave chord length, zero at the extremes and larger than the displacement somewhere, so the derivatives at its two roots for this displacement are nonzero. The arc of one boundary inside the other has normals in an open semicircle by taking the scalar product of the displacement toward the other center with the outward normal. Each constraint contributes at most one arc, since intervals of normals shorter than a semicircle intersect in an interval when nonempty. Triple crossings have probability zero by conditioning on a pair. An isolated active point would require tangency or a triple crossing. For $`n\ge2`$ the arc count equals the crossing count along the closed boundary.

Each such arc makes its sample a hull corner by providing an interval of supporting normals. Conversely at a hull boundary point $`y`$ some translate is tight by compactness. With only one tight normal, every strictly inward direction admits a small step by uniform slack away from that normal in the compact family of support inequalities. Such a point is smooth. Two distinct tight normals give two points of $`\partial(L-y)`$ in $`T`$. Unless $`y`$ is a sample, the same interval argument gives a nontrivial arc of that boundary in $`T`$. Indeed all translates in this argument overlap in their interiors since $`T`$ has interior and $`T\subset L-y`$. The arc would lie in $`\partial T`$, impossible for finitely many distinct translates with pairwise at most two crossings. The hull has interior since the midpoint of two distinct sample points lies uniformly inside all containing translates by compactness and strict convexity. This proves the vertex count. Removing an active constraint permits an outward perturbation at an interior point of its arc and thus excludes its sample from the hull of the others. A redundant constraint puts its sample in that hull. Exchangeability gives

```math
\mathbb E A(K\setminus K_n^L)/A_0=\mathbb E V_{n+1}/(n+1). \qquad (5)
```

For an unordered label pair change variables to $`(Y_i,Y_j)=(X_1-m,X_2-m)`$ with ordered points on $`\partial L`$. The absolute Jacobian in translation and arc-length coordinates is $`|\det(n_1,n_2)|`$, by subtracting output blocks. Splitting into inverse charts counts each transverse preimage, hence each feasible crossing. Tangent pairs lie on the null exceptional set of coincident points or extreme differences on $`\partial(L-L)`$. Each other sample contributes probability $`1-\Phi(m)/A_0`$. For $`\Phi\ge\eta`$ the error in (4) follows from finite perimeter and bounded translation domain $`L-K`$. On the zero level the inside arc has zero length.

For small positive loss the arc $`I`$ of $`\partial L`$ inside $`K+m`$ is short under separation. For equal bodies its normals satisfy $`n\cdot m>0`$ by strict convexity since $`X-m\in L`$. Thus the turn is at most $`\pi`$ in both cases. On ordered arc parameters $`s<t`$ the determinant of unit tangents is nonnegative. Twice the integral on this triangle is $`2\int_I\det(X-X_{\rm start},dX)=4B_L`$ by closing with the chord. Finally $`dm=\rho_T\,d\theta\,d\delta/(2a)`$ by normal speed, proving (4).


**Reading the coefficients.** Each term $`g_\beta\delta^\beta`$ of $`G`$ contributes up to exponential error

```math
\frac{g_\beta}{2}A_0^{\beta-1}\Gamma(1+\beta)
             \frac{\Gamma(n+1)}{\Gamma(n+\beta)} . \qquad (6)
```

Indeed extend the term to $`A_0`$ and integrate the beta integral. An $`O(\delta^\gamma)`$ error gives $`O(n^{1-\gamma})`$. The ratio in (6) starts at $`n^{1-\beta}`$ and falls in integer steps by Stirling expansion. Equivalently scale with $`t=n\delta/A_0`$ and truncate at $`t=n^{1/4}`$ with exponentially small tail in $`n^{1/4}`$ by $`(1-t/n)^{n-2}\le e^{-t/2}`$ for $`n\ge4`$. On the first interval expand $`(n-2)\log(1-t/n)+t`$ and its exponential through degree $`N`$ in $`1/n`$. The logarithmic tail is bounded by $`C_N(t^{N+1}+t^{N+2})n^{-N-1}`$ by the geometric series and the exponent stays bounded. Taylor's remainder costs at most $`n^{-N-1}`$ times a fixed polynomial against $`t^\beta e^{-t}`$. Subtract lower orders successively and divide by the nonzero leading factor. Via (5) either random expansion can be used. With the extra chord data,

```math
[\delta^\beta]W=\frac{g_\beta-[\delta^\beta]D}{4\beta}. \qquad (7)
```

In the strict case the constant-radius terms of $`G,D`$ have $`\epsilon^2`$ times even $`C^{k-1}`$ factors by (2)–(3). The remaining terms use $`\rho_T=\rho_L-\rho_K+q+q''`$ and have $`\epsilon^4`$ times even $`C^{k-2}`$ factors. This suffices through degree $`k`$ with error $`O(\epsilon^{k+1})`$. For equal bodies use $`\rho_T d\theta=\delta\sqrt{R^2+R_\alpha^2}\,d\alpha`$, $`\alpha=\arg e_0`$. The two length-$`r`$ chords of Section 4 supply the crossing points, whose separation tends uniformly to a positive length. The segment integral depends smoothly on their local boundary parameters. Thus $`G/\delta`$ is one-sided $`C^k`$. For $`D`$ use $`B_K=B_L+\delta`$ and change angle in $`\rho_L d\theta`$. The normal of the radial curve uses one derivative of $`R`$ and its angular Jacobian two, so $`D/\delta`$ is at least $`C^{k-1}`$. Equations (1), (3) and the scaled area formula of Section 4 permit Taylor expansion of the derivatives in (4) through the stated orders.

In the strict case $`\kappa_K(\rho_L-\rho_K)=d\rho_L`$ cancels the leading term of $`D`$ before inversion. For $`k\ge4`$, (2)–(3) give

```math
D_4=[\delta^{4/3}]D=2\int\left\{\frac23\kappa_K c^2(b+b'')
 +\frac85 c^4\big(E_K(\rho_L-\rho_K)-e\rho_L\big)\right\}d\theta .
```

Writing $`z_i`$ for the actual successive vertex coefficients starting at $`n^{1/3}`$ gives

```math
f_2=\frac{3 A_0^{1/3}z_1}{4\Gamma(5/3)},\quad z_2=0,\quad
f_4=\frac3{16}\left(\frac{2z_3}{A_0^{1/3}\Gamma(7/3)}-D_4\right).
```

For equal bodies (6) gives only integer inverse powers through the available orders. In particular the leading missed fraction is $`\tilde z_1/n`$ by (5), since the limiting vertex count is positive and finite. The $`n^{-2/3}`$ leading power in [1, v1, Corollary 1.4] conflicts with Theorem 1.3 and (5). We use the density directly.

**Two disks.** For radii 1 and 2 let $`t`$ be the half-angle on the smaller disk, $`\alpha=\arcsin(\sin t/2)`$ and $`l=2\cos\alpha-\cos t`$ the center distance. Then $`a=\sin t`$, $`B_K=t-\sin(2t)/2`$, $`B_L=4\alpha-2\sin(2\alpha)`$. With $`y=(3\delta)^{1/3}`$, Taylor expansion gives

```math
\begin{aligned}
l&=1+t^2/4+5t^4/192+O(t^6),\qquad
y^2=t^2+t^4/60+O(t^6),\\
W/(2\pi)&=(1-(2-l)^2)/2=y^2/4-3y^4/320+O(y^6),\\
G/(2\pi)&=2 B_L l/\sin t=2y^2/3-y^4/60+O(y^6).
\end{aligned}
```

Direct substitution into the classical formula suggested for comparison in [1, p. 21] with unit area would give the missed fraction $`(4/3)n\int_0^1(1-\delta)^{n-1}W(\delta)\,d\delta`$. At unit area, inserting $`n+1`$ into (4) and dividing by $`n+1`$ in (5) gives the expected missed fraction $`(n/2)\int_0^\eta(1-\delta)^{n-1}G(\delta)\,d\delta`$ up to exponentially small error. The tail of the proposed integral is also exponentially small since $`W`$ is bounded. By (6) a first discrepancy at either displayed order would survive integration, so direct substitution requires $`G`$ to agree with $`8W/3`$ through these orders. The predicted fourth coefficient in the variable $`y`$ per $`2\pi`$ is $`-1/40`$, whereas the value is $`-1/60`$. Scaling both disks to normalize area preserves the mismatch, as (4) scales $`G`$ like $`W`$. The map $`{\rm diag}(5/8,3/4)`$ gives noncircular examples satisfying (1.1), since the extreme radii for the smaller ellipse are $`25/48,9/10`$ by the ellipse parametrization and those for the larger are doubled. The wet area scales by the determinant rule in Section 4. The vertex count is invariant under simultaneous invertible linear maps since the intersection of translates and the uniform sampling law transform with the map.

## 6. Proof of Theorem 4

Let $`K`$ be the unit disk. Set $`j=8`$ and put

```math
R(\theta)=(-\cos 2\theta)_+^j,\qquad X'=Rv,\qquad L=K+M ,
```

where $`M`$ is the convex hull of $`X`$. The integral closes by half-turn periodicity of $`R`$ and we center $`X`$ so opposite points sum to zero. The projection argument of Section 2 with nonnegative speed proves that $`X(\theta)`$ supports $`M`$ at $`u(\theta)`$. The support is differentiable since $`X'\cdot u=0`$, so each face is a singleton. Two different tangent lines on a curved open arc ensure nonempty interior. Each flat interval of the parametrization gives a corner. The curve $`X+u`$ has speed $`1+R`$ of class $`C^7`$ and positive curvature, giving more than the required regularity. Support inequalities give $`T_0=M`$, $`F_0=K`$. Put

```math
d=R/(1+R),\qquad b=(9d/32)^{1/3},\qquad B=\int b\,d\theta .
```

**Leading limit.** For a shift $`p`$ let $`H_p(\phi)=p\cdot u(\phi)-h_M(\phi)`$. The loss set is the union of disk caps $`y\cdot u(\phi)>1-H_p(\phi)`$. A cap of small height $`t`$ has area at least a constant times $`t^{3/2}`$ by slicing. Thus for admissible shifts $`\max H_p\le C\delta^{2/3}`$, and the floating body contains the disk of radius $`1-C\delta^{2/3}`$. Write $`\tau(\theta)`$ for one minus its radial function. A point removed on that ray has depth at most $`H_p(\phi)`$ for some cutting normal within $`O(\delta^{1/3})`$ of the ray, by the cosine inequality.

Where $`R(\theta)>0`$, the shift $`X(\theta)+tu`$ has loss

```math
\frac{4\sqrt2}{3\sqrt d}t^{3/2}(1+o(1)).
```

Indeed $`X(\theta)`$ has unique normal there, giving isolated contact by support addition. The graph difference is $`d\xi^2/2+o(\xi^2)`$, so integration after scaling by $`\sqrt{2t/d}`$ gives the formula locally uniformly. These shifts give $`\liminf\tau/\delta^{2/3}\ge b`$. Conversely along any sequence of admissible cuts on this ray, the shifts converge to $`X(\theta)`$, since every limit belongs to $`M`$ and supports it there by the cutting-normal bound. A maximizing direction $`\psi`$ for $`H_p`$ therefore tends to $`\theta`$ by uniqueness of the normal. At the maximum, differentiation gives $`p=X(\psi)+t u(\psi)`$, $`t=\max H_p`$. The same uniform loss estimate bounds every removed depth by $`(b(\theta)+o(1))\delta^{2/3}`$.

At a direction inside a zero interval move the corresponding corner to zero, adjusting shifts accordingly. Then $`h_M=0`$ on that interval. If $`H_p(\phi)>0`$ nearby, on an interval of fixed length to one side it stays at least half this large, by choosing the sign of the angle increment so the tangential sine contribution is nonnegative. The radial strips on those rays cost at least $`c_\theta H_p(\phi)`$ in area. Thus $`\tau=O_\theta(\delta)`$ there. Except at the four endpoints this gives $`\tau/\delta^{2/3}\to b`$. The global bound and dominated convergence in $`W=\int(\tau-\tau^2/2)\,d\theta`$ give the leading limit.

**Uniform lower estimate on the curved arcs.** Where $`R>0`$ put $`s=\min(1,{\rm dist}(\theta,\{R=0\}))`$. Then $`d\asymp s^j`$, meaning bounded above and below by positive multiples. For $`0<t<c s^{j+2}`$ we claim uniformly

```math
\Phi(X(\theta)+tu)=\frac{4\sqrt2}{3\sqrt d}t^{3/2}
                 \left(1+O\left(\frac{t}{ds^2}\right)\right). \qquad (8)
```

In fact the support slack at offset $`\xi`$, $`|\xi|\le\pi`$, is

```math
h_M(\theta+\xi)-X(\theta)\cdot u(\theta+\xi)
=\int_0^{|\xi|}R(\theta+\mathrm{sgn}(\xi)r)\sin(|\xi|-r)\,dr .
```

For $`|\xi|\le s/2`$ it is at least $`c_1s^j\xi^2`$. Beyond, integrate over $`[s/8,s/4]`$ where the sine is at least a constant times $`s`$ to get $`c_2s^{j+2}`$. All cutting normals thus lie within $`O(\sqrt{t/d})`$ of $`\theta`$. Each disk cap adds at most $`O(\sqrt t)`$ angular spread since its height is at most $`t`$. With $`c`$ small the whole cut lies in a graph chart of tangential size a small multiple of $`s`$.

There the depth difference $`H_K-H_L`$ before the normal shift is

```math
d x^2/2+\gamma x^3+O(s^{j-2}x^4),\qquad |\gamma|\le C s^{j-1}.
```

To see the uniformity, at normal offset $`\psi`$ the tangential coordinate for $`L`$ is $`\int_0^\psi(1+R(\theta+r))\cos r\,dr`$, and for the disk it is $`\sin\psi`$. Their inverses differ by $`O(s^j|x|)`$ by the lower derivative bound. Their first and second inverse derivatives differ by $`O(s^j),O(s^{j-1})`$ by the inverse derivative formulas, since $`R^{(i)}=O(s^{j-i})`$ for $`0\le i\le2`$ here. The slopes are the tangents of the inverse angles. Differentiating $`H_L''=\sec^3\psi/(1+R(\theta+\psi))`$ up to twice and comparing with the disk gives the stated cubic and fourth derivative bounds. The cut is the positive part of $`t-(H_K-H_L)`$ integrated in this chart. On setting $`x=\sqrt{2t/d}\,y`$ the scaled height divided by $`t`$ is $`1-y^2-\beta y^3+O(\sigma^2)`$ on a bounded interval containing the cut, where $`\sigma=\sqrt{t/d}/s`$ and $`|\beta|\le C\sigma`$. Outside strips of width $`O(\sigma)`$ at $`\pm1`$ the sign agrees with that of $`1-y^2`$. Those strips cost $`O(\sigma^2)`$ and the cubic integrates to zero on the symmetric interval. This proves (8).

Let $`s_0=C_0\delta^{1/(j+3)}`$. For $`s\ge s_0`$ take

```math
t=b\delta^{2/3}\big(1-C_1\delta^{2/3}s^{-2-2j/3}\big).
```

Choose $`C_1`$ to dominate the relative error in (8) at the leading height, then $`C_0`$ large to keep the correction small and the height in range. This gives loss at most $`\delta`$ and radial depth at least $`t`$. Omitting smaller $`s`$, reducing the height and accounting for the radial square together cost at most a constant times

```math
\delta^{2/3}s_0^{1+j/3}
+\delta^{4/3}\int_{s_0}^1 s^{-2-j/3}\,ds+\delta^{4/3}=O(\delta).
```

**Extra area on a zero arc.** Move the corner for $`[-\alpha,\alpha]`$, $`\alpha=\pi/4`$, to zero. Its support vanishes on the arc and is positive elsewhere. The slack integral gives $`h_M(\alpha+x)\ge c_3 x^{j+2}`$ for small $`x>0`$ by integrating over the middle third. For $`s_0\le s\le s_1`$, $`s_1`$ fixed and small, choose

```math
p=H(2s u(\alpha)+v(\alpha)),\qquad H=\lambda_0\delta/s^2 .
```

On the arc the projection divided by $`H`$ at $`\alpha-y`$ is $`2s\cos y-\sin y`$, positive only for $`y<2s`$. Just outside at $`\alpha+x`$ a cut requires $`c_3x^{j+2}\le H(2s+x)`$. This fails for $`x\ge s`$ with $`\lambda_0`$ small since $`\delta\le s^{j+3}`$. Near the other endpoint the projection is negative and on the remaining compact exterior the support is bounded below while $`H\to0`$ uniformly. The disk caps therefore have heights at most $`3sH`$ over an angular interval of length at most $`3s+C\sqrt{sH}=O(s)`$. Their union costs at most $`C's^2H\le\delta`$ on choosing $`\lambda_0`$ sufficiently small. At $`\alpha-s`$ the radial loss is at least $`H(2s\cos s-\sin s)\ge c_4\lambda_0\delta/s`$. Its integral adds a positive multiple of $`\delta\log(1/\delta)`$ up to $`O(\delta)`$ on directions disjoint from the preceding lower estimate. Absorbing the linear error proves Theorem 4, which contradicts even a bounded remainder after division of the residual by $`\delta`$.

## 7. Checks and scope

**Computed.** The exact checks in [check.py](programs/check.py) use arc-length endpoints for the chord coefficients, a parabolic arc for the pair Jacobian, a trigonometric support perturbation for area, and circle angles and equal-disk overlap for the disk expansions. They also compare the beta integral for sample sizes 2 through 13 and exponents 1 through 7 and the cutoff exponents for integers 8 through 32. For equal unit disks the overlap test now retains all terms through degree four, including the contribution from the squared radius. Eight deliberately incorrect controls must be rejected, including a zero fourth coefficient for the equal disks. The [saved output](output/check.txt) is supplementary. The proofs above are analytic.

**Scope.** Formula (7) requires geometry in addition to the scalar random coefficients. Recovery from those lists alone, a classification of curvature contact sets, and the separate higher-dimensional comparison in [1, p. 3] remain outside these results. We checked the definitions, hypotheses, exponent displays and concluding question in the arXiv text. The earlier search summarized in the [README](README.md) included indexed journal text. We did not repeat the full search for this revision, check the complete journal proofs, audit all random coefficients in [1], or read every related work in full. The report date is the version label.

## References

1. F. Fodor and D. I. Papvári, *On generalized disc-polygons in plane convex bodies with a higher degree of smoothness*, [arXiv:2509.11702v1](https://arxiv.org/pdf/2509.11702v1), especially [Section 5](https://arxiv.org/pdf/2509.11702v1#page=20). [Journal version](https://doi.org/10.1007/s00025-026-02760-y).

## Changes

- 2026-12-27 (version 1). Corrected Theorem 2 and Section 4. The scaled radial factor is even and varies with the cut. The area term uses the full series of its square. The fourth coefficient is strictly negative and equals $`-\pi/192`$ for the unit disk.
- Extended the equal-disk overlap check through degree four. With the actual area minus its cubic approximation, the cross term in $`-\pi\delta^2/4`$ leaves $`-\pi r^4/12`$ in the residual. Adding $`\pi\delta^4/192`$ cancels it because $`\delta^4=16r^4+O(r^6)`$. The previous program had seven negative controls, misreported as six. The new test rejects a zero fourth coefficient, bringing the count to eight. Updated the transcript and README.
- Made the sample-size shift in the comparison of the two disk integrals explicit.
