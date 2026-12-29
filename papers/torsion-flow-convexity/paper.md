# Convexity and the choice of origin in a torsion flow

2026-12-27 (version 1)

> **Status.** AMR-2026-361, version 1. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution of AMR-2026-361. OpenAI Codex then verified the argument and wrote the proof, programs and text. Anthropic Claude commissioned the work. The proof is analytic. The computer-assisted checks are supplementary. Nothing in Lean. A separate OpenAI Codex session ([ANS-3095](../../reviews/ANS-3095-codex-review-AMR-2026-361.md)), the same kind of system as the author of the verified draft, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer found an incorrect intermediate bound missed in the draft review and verified the replacement estimate with coefficient 0.03. The publication edits received no further referee review. No human has checked anything. There is no formal proof or claim of novelty.

## Result

Huang, Li, Xie and Yang [1, §9, p. 34] state

> **Conjecture 3.** Let $`\Omega`$ be a bounded smooth convex domain in $`\mathbb R^n`$. Then, $`X(t,\partial\Omega)`$ converges to a round point in $`C^\infty`$ norm at a finite time $`T`$, and during the evolution, the convexity property is preserved.

Their equation (9.1) on p. 33 prescribes the outward normal speed

```math
V=-h/g^2,\qquad h=X\cdot\nu,\qquad g=|\nabla u|_{\partial\Omega_t},
\qquad -\Delta u=1\ \text{in }\Omega_t,\quad u=0\ \text{on }\partial\Omega_t .
```

Here $`X`$ is position, initially the identity, and $`\nu`$ is the outer unit normal. The origin is fixed. The proof of Proposition 9.2 uses $`h\ge0`$ on p. 34. For convex domains this is equivalent to $`0\in\overline\Omega_t`$ by the supporting half-space description. Neither the conjecture nor §9 imposes this placement explicitly.

**Theorem.** In every dimension $`n\ge2`$ the following hold.

1. There are bounded real-analytic strictly convex initial domains outside the origin for which no smooth solution can remain convex even for a short positive time. Here strict convexity means absence of boundary segments. The examples have a point of zero curvature. Thus Conjecture 3 as written is false.
2. For smooth convex initial data containing the origin in the interior, every smooth solution through bounded smooth embedded domains stays convex and has positive principal curvatures at every positive time in its interval of smooth existence.

Existence up to extinction and asymptotic roundness for general data in part 2 remain open here. We prove a strict boundary inequality even at infinite-order contact with a supporting plane.

## Curvature at first contact

At a point of a smooth convex boundary choose orthonormal coordinates making the point zero and the local domain $`y>\phi(x)`$, with $`D\phi(0)=0`$. Write the original flow origin in these coordinates as $`(z,H)`$. The lower graph equation is

```math
\phi_t=\big((x-z)\cdot D\phi-\phi+H\big)g^{-2},
```

where $`g`$ is evaluated on the graph. If a unit direction $`e`$ satisfies $`\phi_{ee}(0)=0`$, then $`D\phi_e(0)=0`$ by positive semidefiniteness and $`D\phi_{ee}(0)=0`$ by minimality. The first two derivatives along $`e`$ of the numerator vanish at zero. Hence

```math
(\phi_{ee})_t(0)=H\,\frac{6g_e^2-2g g_{ee}}{g^4},\qquad H=h(0).
```

We use smoothness up to the initial time for this computation. All boundary derivatives below are in these graph coordinates. Standard Dirichlet regularity, the maximum principle and the Hopf lemma give smooth torsion up to the boundary, positive inside, with $`g>0`$.

## An analytic counterexample

Put $`d=n-1`$, $`a=1/(100(d+2))`$, $`s=a|x|^2`$. Define

```math
U=y-\tfrac12(y+s)^2+\tfrac{ad}{3}y^3+a(d+2)s y^2
       -\tfrac{a^2d(d+2)}6 y^4 .
```

Take $`\{U>0\}`$ inside $`0<y<3`$, $`s<3`$. It contains $`(0,1)`$. On the closed cylinder $`U\le y-0.47(y+s)^2`$ since the two positive corrections sum to at most $`0.01y^2+0.03sy\le 0.03(y+s)^2`$. Thus the only contact with the cylinder boundary is at $`(0,0)`$ (on $`y=0`$ use $`U=-s^2/2`$).

In the linear coordinates $`Z=\sqrt a\,x`$ write $`P=-U`$. Then

```math
P_{yy}\ge 1-2ady-2a(d+2)s\ge0.88,\quad
P_{ZZ}\ge (1.94y+2s)I+4ZZ^t,\quad
P_{Zy}=2(1-2a(d+2)y)Z.
```

The Schur complement is positive away from the bottom since $`2+4-4/0.88>0`$. Thus the set is convex with no boundary segment. Every zero on its closure is regular by convexity of $`P`$ and its negative interior value (at the bottom $`U_y=1`$). The implicit function theorem gives analytic boundary. In the original metric $`\Delta_x s=2ad`$ and $`\Delta_x s^2=4a(d+2)s`$, giving $`-\Delta U=1`$. Consequently $`u=U`$.

At the bottom $`\phi=s^2/2+O(s^3)`$ and $`g=1-s+O(s^2)`$ by substitution. Translate the domain one unit upwards, so $`H=-1`$. Every unit horizontal direction has $`\phi_{ee}=0`$ and $`(\phi_{ee})_t=-4a<0`$ there at time zero. This contradicts convexity for all sufficiently small positive times on any smooth solution. The conjecture requires such a solution with convexity, so the argument needs no local existence assumption outside the origin.

## A strict estimate for the torsion Hessian

For every bounded smooth convex domain we prove, for some domain-dependent $`c>0`$,

```math
f=-\sqrt u,\qquad D^2 f\ge c u I\quad\text{in }\Omega.
```

Write $`s=-f`$, $`p=\nabla f`$, $`B=|p|^2`$, $`A=B+1/2`$. Then $`\Delta f=F=A/s`$.

**Convexity.** Consider a positive maximum of $`f((x+y)/2)-(f(x)+f(y))/2`$ on the closed product. The midpoint must be interior. A boundary endpoint moved inward along its normal decreases its value by order square root of the displacement by Hopf, while the midpoint value changes at most linearly. Thus both endpoints are interior and all three gradients agree. Move the endpoints with velocities $`\alpha v,\beta v`$ with $`\alpha+\beta=2`$. Summing the second derivative test over an orthonormal basis of $`v`$ gives

```math
F_{\rm mid}\le(\alpha^2 F_x+\beta^2 F_y)/2.
```

Minimization gives $`F_{\rm mid}\le 2A/(s_x+s_y)`$, contradicting $`s_{\rm mid}<(s_x+s_y)/2`$. This proves convexity by continuity.

**Contact inequality.** Let $`\lambda`$ denote the least Hessian eigenvalue. At an interior point where a smooth $`b`$ touches $`\lambda`$ from below, take a unit minimizing eigenvector $`e`$. Then $`D^2 f\,e=b e`$ and $`\nabla f_{ee}=\nabla b`$. Test the nonnegative quadratic form $`D^2f-bI`$ locally on the field $`e+\alpha(x-x_*)`$ about the contact point $`x_*`$. Its scalar value has a minimum there, so

```math
0\le\Delta f_{ee}-\Delta b+4\alpha(\partial_e F-b_e)+2\alpha^2(F-nb).
```

With $`q=(p\cdot e)^2`$ we have

```math
\partial_e F=(A/s^2+2b/s)(p\cdot e),\qquad
\Delta f_{ee}=\frac{2p\cdot\nabla b}{s}
 +\frac{A b}{s^2}+\frac{2Aq}{s^3}+\frac{4bq}{s^2}+\frac{2b^2}{s}.
```

Choosing $`\alpha=-(p\cdot e)/s`$ cancels the terms in $`Aq`$, giving the necessary inequality

```math
\Delta b\le \frac{2p\cdot\nabla b+4(p\cdot e)b_e}{s}
 +\frac{[A-(4+2n)q]b}{s^2}+\frac{2b^2}{s}.
```

**Interior positivity.** Some point has $`\lambda>0`$. Minimize $`f-\delta |x|^2`$ on the closure for small positive $`\delta`$. The minimum is interior by comparison with a fixed interior point, and there $`D^2 f\ge 2\delta I`$.

If there were an interior zero, take a ball $`B_R(w)`$ in the positive set whose closure lies in the domain and touches a zero. Indeed, choose a positive point sufficiently close to a relative boundary point of that set and take its distance to the zero set. In the closed annulus $`R/2\le r=|x-w|\le R`$, the contact bound for $`0\le b\le1`$ implies $`\Delta b\le C(|\nabla b|+b)`$ with fixed $`C`$. Set

```math
b=\eta(e^{-K r^2}-e^{-K R^2}).
```

For large fixed $`K`$ this violates the bound throughout the annulus for every $`\eta>0`$ with $`b\le1`$, since $`4K^2 r^2-2nK>C(2Kr+1)`$. Choose $`\eta`$ small so $`b<\lambda`$ on the inner sphere. If $`\lambda-b`$ has a negative minimum, it is interior and adding this minimum to $`b`$ gives a lower contact with the same derivatives and a smaller nonnegative value, again impossible. Thus $`\lambda\ge b`$. At the touching zero a fixed null direction gives a smooth nonnegative $`f_{ee}`$ with zero gradient, incompatible with the positive inward derivative of the lower bound. This proves interior positivity.

**Boundary estimate.** Near the boundary $`B=|\nabla u|^2/(4s^2)`$ tends uniformly to infinity. Choose a collar $`0<u\le u_0`$ with $`B>3`$. Fix $`\epsilon>0`$ so small that $`2\epsilon s^3<1`$ there and $`\lambda>\epsilon u_0`$ on the inner level. For $`0<\delta<u_0`$ compare with $`b=\epsilon(u-\delta)`$ on $`\delta\le u\le u_0`$. If $`\min(\lambda-b)<0`$, the minimum is interior. Add this negative minimum to $`b`$ as before. At contact $`0\le b\le\epsilon s^2`$, $`\nabla b=-2\epsilon s p`$ and $`\Delta b=-\epsilon`$. The inequality forces

```math
-\epsilon\le -4\epsilon B-8\epsilon q+\epsilon A+2\epsilon^2s^3
<\epsilon(3/2-3B),
```

a contradiction. Let $`\delta\downarrow0`$ and use positivity on the remaining compact interior to obtain the estimate.

## Strict boundary inequality and preservation

Return to the lower graph at a null direction. On the inward normal at height $`r>0`$ write $`g,g_e,g_{ee}`$ for the boundary values at zero. Differentiating $`u(x,\phi(x))=0`$ and $`g(x)=u_y(x,\phi(x))\sqrt{1+|D\phi|^2}`$ using $`D\phi_e=0`$ and $`\phi_{ee}=0`$ gives

```math
u=gr+O(r^2),\quad u_e=g_e r+O(r^2),\quad
u_{ee}=g_{ee}r+O(r^2),\quad u_{ey}=g_e+O(r).
```

For $`v=e+r(g_e/g)e_y`$ this yields

```math
D^2 f[v,v]=-\frac{u_{vv}}{2\sqrt u}+\frac{u_v^2}{4u^{3/2}}
=-\frac{g_{ee}}{2\sqrt g}\sqrt r+O(r^{3/2}).
```

The terms involving $`g_e^2`$ cancel. The lower bound $`cu|v|^2`$ therefore forces **$`g_{ee}<0`$**, since even zero would give an upper bound of order $`r^{3/2}`$ against a positive multiple of $`r`$. The graph formula now gives strict increase of every null curvature when $`h>0`$.

Along a smooth solution each material support value satisfies

```math
h_t=-h/g^2+X^\top\cdot\nabla_{\partial\Omega_t}(h/g^2)
```

by differentiating the normal ($`\nu_t=-\nabla_{\partial\Omega_t}V`$). Thus along characteristics with tangential velocity $`-X^\top/g^2`$ it satisfies a scalar linear homogeneous equation. Smoothness and compactness on each closed subinterval preserve strict positivity from interior placement.

On the compact bundle of initial unit tangent vectors, evaluate the second fundamental form (positive on a sphere) on their transported images. At a null direction its time derivative is the graph derivative above, since changes of vector give zero against a kernel direction and the spatial derivative of the null component vanishes. Compactness and continuity give positive curvature immediately if any directions start flat, by uniform positive time derivative near the zero set and a positive minimum off that neighborhood. A first later zero would have nonpositive time derivative, a contradiction. Here local convexity suffices for the graph calculation, and global convexity at a first zero follows by taking the limit of convex bodies. For clarity, positive curvature along this continuation gives global convexity: the Gauss map is a local diffeomorphism of the compact connected boundary onto the sphere. Its covering degree in absolute value is one by homotopy to the initial Gauss map (radial projection from the interior is a diffeomorphism homotopic to that map by positive support). Thus each direction has a unique support point, and the boundary equals that of its convex hull. This proves part 2.

The strict inequality also gives a first-derivative obstruction on any flat boundary disk with $`h<0`$. There $`g^{-2}`$ is strictly convex along each line. The initial lower graph velocity $`h g^{-2}`$ is strictly concave. At three equally spaced points the middle height minus the average of the outer heights starts at zero with positive derivative. This rules out even a convex evolution with only a first time derivative of the graph there.

## Checks and scope

The proofs are analytic. As a planar check take the disk map $`w=z+bz^2`$ with $`b=1/4`$. It is injective on the closed disk by factoring differences. The derivative of tangent angle with respect to $`\arg z`$ on the circle is $`(1+6b\Re z+8b^2)/|1+2bz|^2`$, nonnegative and zero at $`-1`$. Taking imaginary part as horizontal coordinate and real part as vertical, the bottom is flat to second order. Pulling back the harmonic extension of $`|w|^2/4`$ and subtracting $`|w|^2/4`$ gives the torsion

```math
\frac{1-|z|^2}{4}\left(1+b^2(1+|z|^2)+2b\Re z\right).
```

Thus $`g=(1+2b^2+2b\Re z)/(2|1+2bz|)`$. At the bottom $`g=5/8`$, $`g_e=0`$, $`g_{ee}=-3`$ by differentiating with respect to horizontal position. For bottom height $`L=\pm1`$ relative to the origin the graph speed has second derivative $`6L/(5/8)^3`$.

**Computed.** The rational checks cover dimensions 2 through 33 and 216 contact substitutions. The disk computation uses 128, 512, 2048 and 8192 boundary samples, with final speed second derivatives about $`+24.57597`$ and $`-24.57598`$. The scripts test deliberate errors. These checks concern initial velocities and algebra only. No time integration or independent verification of the full inequalities by computer was performed.

## Source and search limits

[1] Yong Huang, Qinfeng Li, Shuangquan Xie and Hang Yang, [A flow approach to the monotonicity of shape functionals](https://arxiv.org/pdf/2502.09485v7), v7, pp. 2, 33–34. For the concavity and interior rank principles see [Kennington, 1985](https://math.jhu.edu/~js/Math745/kennington.pdf) · [Korevaar–Lewis, 1987](https://doi.org/10.1007/BF00279844). The boundary rate in the comparison argument requires a separate estimate.

The source check focused on the definitions, first variations and §9. The other sections were not audited in full. Indexed searches covered the identifier, title, round extinction, torsion flow, convexity and boundary gradient concavity, including arXiv and the three archives linked in the README. No matching proof was located in the results inspected. The search did not cover every repository file, unindexed work or all cited papers.

## Changes

Version 1, 2026-12-27. Initial report.

2026-12-29. Corrected the coefficient of the mixed term in the cylinder estimate to 0.03.
