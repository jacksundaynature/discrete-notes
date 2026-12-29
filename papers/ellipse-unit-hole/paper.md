# Moving a unit hole in an ellipse can increase the second Steklov–Neumann eigenvalue

2026-12-27 (version 1)

> **Status.** AMR-2026-347, version 1. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution of AMR-2026-347. OpenAI Codex then verified the argument and wrote the proof, programs and text. Anthropic Claude commissioned the work. The fixed ellipse proof uses computer-assisted rational bounds. Section 4 gives a separate analytic proof for large ellipses. Nothing in Lean. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) ([ANS-3062](../../reviews/ANS-3062-codex-review-AMR-2026-347.md)) reviewed a draft of version 1 and returned CORRECT. A separate OpenAI Codex session, the same kind of system as the author of the verified draft, checked the sources and overlap with earlier work. The reviewer checked all 20 trial certificates independently. The overlap reviewer repeated the rational calculation. The added table comparison and citations received no further referee review. No human has checked anything. There is no formal proof or claim of novelty.

## 1. Result and question

**Proved.** In the ellipse with horizontal semiaxis $`8`$ and vertical semiaxis $`10`$, moving a unit Neumann hole from $`(0,1)`$ to $`(0,3)`$ **increases** the second positive mixed eigenvalue. Moving the hole from the major axis to a more distant point on the minor axis can increase the first positive pure Steklov eigenvalue. These comparisons disprove both assertions of Conjecture 7.2(1) under global distance ordering. The mixed comparison disproves the conjunction even for motion on a fixed ray. Sections 2–3 give a computer-assisted proof. Section 4 gives a separate analytic proof for families of large ellipses.

Let $`E_{r,R}=\{(x,y):x^2/r^2+y^2/R^2<1\}`$ with $`1<r<R`$, and let $`\Omega_p=E_{r,R}\setminus\overline{B_1(p)}`$ with the closed disk strictly inside. For harmonic functions use the outward normal of the perforated domain. Pure Steklov imposes $`\partial_\nu u=\sigma u`$ on both curves. Mixed Steklov–Neumann imposes $`\partial_\nu u=\mu u`$ on the outer curve and $`\partial_\nu u=0`$ on the hole. In both cases the constant has index zero and we count multiplicities.

Basak and Verma [1, (1.1), (1.2), (5.1), §§7–7.2, pp. 19–22] ask in Conjecture 7.2(1), p. 21, whether $`\sigma_1`$ and $`\mu_2`$ “are decreasing with respect to the distance between centers” of the ellipse and unit ball. Their Tables 3 and 4 allow displacements of 1.9 horizontally and 6.5 vertically for $`E_{3,8.33}`$, fixing the semiaxis convention despite the wording “axis”. The conjecture varies $`r,R`$. Its part (2) concerns $`\mu_1`$.

Tables 3 and 4 of [1, p. 22] already give numerical evidence against global distance ordering. From $`(1.9,0)`$ to $`(0,2.5)`$ their reported $`\sigma_1`$ rises from $`0.0636588`$ to $`0.0651789`$, and their $`\mu_2`$ rises from $`0.214635`$ to $`0.223756`$. The tables give no certified error bounds. Along the positive major axis their tabulated $`\mu_2`$ decreases. Our example on $`E_{8,10}`$ certifies an increase along that axis.

**Certified intervals** for $`E_{8,10}`$ follow. All centers satisfy $`1+|p|\le4<8`$. A dash means no certificate was needed.

| Center | $`\sigma_1`$ | $`\mu_2`$ |
|---|---|---|
| $`(0,0)`$ | $`[0.0908612267109,0.0908612267110]`$ | $`[0.1276852558580,0.1276852558581]`$ |
| $`(0,4/5)`$ | $`[0.0907176951711,0.0907176951712]`$ | $`[0.1276879061154,0.1276879061155]`$ |
| $`(0,1)`$ | $`[0.0906373016369,0.0906373016370]`$ | $`[0.1276893883889,0.1276893883890]`$ |
| $`(0,3/2)`$ | — | $`[0.1276944865083,0.1276944865084]`$ |
| $`(0,3)`$ | — | $`[0.1277205806493,0.1277205806494]`$ |
| $`(1,0)`$ | $`[0.0908530745395,0.0908530745397]`$ | $`[0.1276730718085,0.1276730718087]`$ |

Compare the second row with the last for $`\sigma_1`$. For $`\mu_2`$ the first five rows increase strictly, and the last row lies below the fourth by more than $`0.000021414699`$. These are comparisons at specified points. We leave same-ray monotonicity of $`\sigma_1`$ alone undecided.

## 2. Counting the eigenvalues

Write $`\lambda`$ for either spectrum. On the Steklov portion of the boundary the Dirichlet-to-Neumann map takes a trace to the outer normal derivative of its harmonic extension with homogeneous Neumann data on any remaining boundary. Its form is the Dirichlet energy of that extension, minimized among functions with the prescribed trace. Equivalently use the min–max principle on $`H^1`$ with squared trace norm as mass. The trace is compact into boundary $`L^2`$, and energy plus mass controls $`H^1`$ by Poincaré's inequality with boundary term. Thus the map has discrete spectrum with a complete orthonormal eigenbasis by the compact self-adjoint spectral theorem applied to its shifted inverse. Only constants have zero energy.

We show $`\lambda_3>0.13`$ by imposing three linear constraints. On a circular annulus $`a<|z|<b`$, use angular measure $`d\theta`$ for each trace. For a sine or cosine mode of frequency $`k>0`$ the energy divided by $`\pi`$ is at least
```math
k\{\coth(kL)(A^2+B^2)-2AB/\sinh(kL)\},\qquad L=\log(b/a),
```
where $`A,B`$ are inner and outer amplitudes. Indeed the log-radius substitution gives the integral of $`f'^2+k^2f^2`$ on $`[0,L]`$, minimized by the solution of $`f''=k^2f`$ with these endpoints. Integration by parts gives the formula. Freeing $`A`$ yields $`k\tanh(kL)B^2`$.

**Mixed.** Restrict to the image of $`4<|z|<8`$ under $`(x,y)\mapsto(x,5y/4)`$. This ring misses the hole and has the full outer boundary. Its energy dominates $`4/5`$ of the pulled-back energy and outer mass is at most $`10\int B(\theta)^2\,d\theta`$ for outer trace $`B`$. Set the angular mean and both first harmonics of the outer trace to zero. The quotient is at least $`(4/5)\cdot 2\tanh(2\log 2)/10=12/85`$.

**Pure, for $`|p|\le1`$.** Rotate coordinates so the center is real $`p\in[0,1]`$ and the outer boundary is $`9w+s/w`$, $`|w|=1`$, with $`s=1`$ for the major direction and $`s=-1`$ for the minor direction. Map $`1\le |z|=\rho\le9`$ by
```math
F(z)=z+p+u(\rho)(s\bar z/9-p),\qquad
u(\rho)=\frac{81}{56}\left(1-\frac{100}{(\rho+9)^2}\right).
```
The two boundary values of $`u`$ are 0 and 1. The complex derivatives satisfy
```math
|F_z-1|\le c,\quad |F_{\bar z}|\le u/9+c=9/56,\qquad c=(\rho/9+1)u'/2.
```
The displacement $`F(z)-z`$ extends constantly inside and as $`s\bar z/9`$ outside. Integrating along segments gives Lipschitz constant at most $`18/56<1`$, so the map is injective and onto the plane by contraction for its inverse. It maps the annulus onto the desired region. The ratio of smaller to larger singular value is at least $`1-18/56=19/28`$, since $`|F_{\bar z}|/|F_z|\le9/47`$. In the energy change of variables the smallest matrix eigenvalue is precisely this singular value ratio. Thus physical energy dominates $`19/28`$ times reference energy, and physical mass is at most $`10/9`$ times reference mass by the boundary speeds.

Again set the three lowest outer amplitudes to zero. The constant inner mode costs $`1/\log 9`$ per unit inner mass. Frequency one with zero outer value costs at least 1. At $`k\ge2`$ the smaller eigenvalue of the displayed energy matrix is $`k\tanh(kL/2)\ge 2\tanh(\log 9)=80/41`$. The reference mass weights are 1 and 9. Consequently $`\sigma_3\ge (19/28)(9/10)(80/369)>0.13`$. In both arguments a subspace of dimension four meets the three constraints nontrivially, proving the required bounds.

## 3. Rational certificates for the table

For each certified problem and center we supply two harmonic functions and two rational numbers $`q`$. A trial satisfies the inner condition exactly with parameter $`b=q`$ in the pure case and $`b=0`$ in the mixed case. Let $`V`$ denote its Steklov trace. If the norm of the normal derivative minus $`qV`$ there is at most $`\delta\|V\|_2`$ with $`V\ne0`$, expansion in the eigenbasis places an eigenvalue in $`[q-\delta,q+\delta]`$. Two disjoint intervals inside $`(0,0.13)`$ therefore identify the first two positive eigenvalues with multiplicity by Section 2. No assumption about the order of the reflection sectors is needed.

Use the rotated coordinates above and write $`z`$ relative to the hole. Set $`P_+=\Re`$, $`P_-=\Im`$ and $`e=\pm1`$ respectively. Our function is
```math
v=a_0+C\log|z|+P_e\sum_{k=1}^{32}a_k
\left[(z/9)^k+e\frac{k+b}{k-b}(9z)^{-k}\right],
\qquad C=-ba_0,
```
with $`a_0=0`$ for odd parity. At radius one the normal is minus the radial direction. For each mode the inner flux factor is $`k((k+b)/(k-b)-1)`$, equal to $`b`$ times the trace factor. The constant gives $`-C=ba_0`$.

On the outer curve put $`w=\exp(i\theta)`$, $`z=9w+s/w-p`$, $`H=|9w-s/w|`$ and $`T=(p/w-s/w^2)/9`$. The trace and flux times speed are the projections $`P_e U`$ and $`P_e G`$, obtained by the following rules. Use the complex expression inside the projection including the constant and log terms, replacing $`\log|z|`$ by $`\log9-\sum_{j\ge1}T^j/j`$ in $`U`$. For $`G`$ apply $`w\,d/dw`$ to $`U`$ and add $`C`$ for the omitted $`\log w`$. This follows from the outward normal times speed $`9w-s/w`$ and the chain rule. For a positive frequency the real and imaginary parts give cosine and sine respectively, with the sine sign reversed at negative frequency. The log term occurs only for $`P_+`$.

For a Laurent series let $`\ell`$ denote the sum of absolute coefficients. It bounds the uniform norm and is submultiplicative. The following instructions specify the exact check.

1. Expand $`(9z)^{-k}=81^{-k}w^{-k}\sum_{j\ge0}\binom{j+k-1}{j}T^j`$. Retain $`j<76`$ here and in the logarithm. Approximate $`\log9`$ by $`4\sum_{j=0}^{39}2^{-2j-1}/(2j+1)`$ from the inverse hyperbolic tangent series. Round each resulting trace and flux coefficient down to a multiple of $`10^{-30}`$, giving $`U_*,G_*`$.
2. Put $`t=4/9\ge\ell(T)`$ and $`J=76`$. A joint bound $`D`$ on $`\ell(U-U_*)+\ell(G-G_*)`$ is
```math
|C|\left(4/2^{81}+3t^J/(1-t)\right)
+5\sum_{k=1}^{32}\frac{|a_k|(k+b)}{81^k(k-b)}
(1+k+2J)\binom{J+k-1}{J}t^J
+M10^{-30},
```
where $`M`$ counts stored coefficients before rounding in both polynomials together. The log constant error follows by a geometric tail. Each $`T^j`$ has frequencies from $`-2j`$ to $`-j`$, so differentiation costs at most $`2j+k`$ after shifting by $`-k`$. For the inverse powers the ratios of successive majorants are at most $`(4/9)(108/77)(187/185)<4/5`$ for $`j\ge76`$.
3. Approximate $`H`$ by $`H_*`$ using $`9\sqrt{1-sw^2/9}\sqrt{1-sw^{-2}/9}`$, keeping powers through 20 in each binomial series. Each absolute binomial coefficient is at most one, so the product error is at most $`18(9/8)^2\,9^{-21}<24\,9^{-21}`$ in $`\ell`$.
4. Combine opposite frequencies as cosine amplitudes for real parts and sine amplitudes for imaginary parts. Sum the absolute amplitudes of $`G_*-qH_*U_*`$ after projection and add
```math
(1+10q)D+24q\,9^{-21}\ell(U_*).
```
This gives a uniform bound $`\delta`$ on the speed-weighted residual, since $`8\le H\le10`$. The program verifies $`\delta<10^{-12}`$ and absolute first harmonic of the projected unrounded truncated trace greater than $`1/2+D`$. Hence the squared trace norm is at least $`8\pi/4`$, while the squared residual norm is at most $`2\pi\delta^2/8`$. The inner residual vanishes. Thus the same $`\delta`$ suffices for the eigenvalue test.

**Computed exactly.** All 20 trials pass in [check.py](programs/check.py) with [integer data](programs/data.txt). The [output](output/check.txt) gives the outward-rounded intervals. The checker rejects a shifted eigenvalue, a degree-two truncation, a zero function, an insufficient spectral threshold and a reversed comparison. The difference in $`\mu_2`$ from $`(1,0)`$ to $`(0,3/2)`$ lies strictly between $`0.0000214146996`$ and $`0.0000214147000`$. Its six-significant-figure rounding exceeds the true difference.

## 4. Analytic counterexamples

**Proved.** There exists $`\eta_0>0`$ such that for each $`0<\eta<\eta_0`$ the following hold on $`E_{(1-\eta)R,R}`$ with a unit hole, for all sufficiently large $`R`$ depending on $`\eta`$ and the selected pair.

- For $`0<d_1<d_2<1-\eta`$, $`\sigma_1(0,d_1R)<\sigma_1(d_2R,0)`$ and $`\mu_2(d_1R,0)<\mu_2(0,d_2R)`$.
- For $`0\le y_1<y_2<1`$, $`\mu_2(0,y_1R)<\mu_2(0,y_2R)`$.

Here each argument specifies the center. We prove the statements with $`\eta_0`$ independent of the pair. Scale down by $`R`$ to the solid ellipse $`D=E_{1-\eta,1}`$ with a hole of radius $`\epsilon=1/R`$ at a fixed interior point $`P`$. Eigenvalues on the original domain are $`\epsilon`$ times the scaled ones.

### Splitting on the solid ellipse

Write $`\Lambda_j,u_j`$ for the solid eigenvalues and real eigenfunctions of unit boundary norm. Then
```math
\Lambda_1=1-\eta/4+O(\eta^2),\qquad
\Lambda_2=1+5\eta/4+O(\eta^2),\qquad \Lambda_3=2+O(\eta).
```
Indeed the linear pullback by $`((1-\eta)X,Y)`$ changes both energy and mass by factors $`1+O(\eta)`$ uniformly in the test function. On the disk the positive eigenvalues are the integers, twice each by harmonic Fourier series. The two modes near 1 are simple within their respective parity classes, odd in one coordinate and even in the other. They vary smoothly up to the boundary in pulled-back coordinates.

To justify that regularity, the pulled-back equation is $`((1-\eta)^{-2}\partial_{XX}+\partial_{YY})v=0`$ and the boundary equation is
```math
(1-\eta)^{-1}Xv_X+(1-\eta)Yv_Y
=\Lambda\sqrt{X^2+(1-\eta)^2Y^2}\,v.
```
Use the implicit function theorem in either parity class on the disk, with boundary norm squared fixed at one. At zero the linearization at the corresponding normalized coordinate $`v_0`$ is
```math
(h,l)\longmapsto(\Delta h,\ \partial_r h-h-lv_0,\ 2\int_{\partial B_1}hv_0).
```
This is invertible from $`C^{4,\alpha}\times\mathbb R`$ to $`C^{2,\alpha}\times C^{3,\alpha}(\partial B_1)\times\mathbb R`$ in the indicated parities, $`0<\alpha<1`$. Solve the source equation first with zero Dirichlet data. For the harmonic remainder choose $`l`$ to cancel the sole first harmonic of the adjusted boundary datum, divide the other modes by $`k-1`$, and fix the free coefficient by the last component. Standard Dirichlet and oblique derivative Schauder regularity give the stated spaces (one may first solve for the harmonic remainder in $`H^1`$ by the Fourier formula). This proves smooth dependence with a uniform quadratic Taylor remainder in $`C^4`$.

In physical coordinates the first corrections are harmonic. For the branch starting at $`x/\sqrt{\pi}`$ write $`\sqrt\pi\,u=x+\eta f+O(\eta^2)`$ and $`\Lambda=1+\eta l+O(\eta^2)`$. Here the derivative of the pulled-back function gives the physical correction after accounting for the moving linear term. At $`(x,y)=((1-\eta)\cos\theta,\sin\theta)`$ the unit normal is $`(\cos\theta,(1-\eta)\sin\theta)/(1-\eta\sin^2\theta)+O(\eta^2)`$. Thus on the unit circle
```math
(\partial_r-1)f=(l-5/4)\cos\theta+\tfrac14\cos3\theta.
```
For the branch starting at $`y/\sqrt\pi`$ the right side is $`(l+1/4)\sin\theta+\tfrac14\sin3\theta`$. The first harmonics must vanish on the right. The remaining correction is the degree-three harmonic with the displayed angular factor divided by 2, up to a multiple of the original coordinate. This proves the ordering and gives
```math
\sqrt\pi\,u_2=x+\eta\{A x+(x^3-3xy^2)/8\}+O_{C^4}(\eta^2).
```
Here the physical first correction can equivalently be computed by adding $`X`$ to the pulled-back derivative for the $`x`$ branch and adding zero for the $`y`$ branch, in the $`\sqrt\pi`$ normalization. Also $`\sqrt\pi\,u_1=y+O_{C^1}(\eta)`$, so $`u_1(0,y)>0`$ for $`0<y<1`$ by oddness and the derivative bound.

Set $`g=|\nabla u_2|^2`$. We have
```math
\pi g=1+2A\eta+\tfrac34\eta(x^2-y^2)+O_{C^2}(\eta^2).
```
The remainder is even in each variable. Its change from the origin on either axis is bounded by a constant times $`\eta^2`$ times squared distance, by two integrations. In particular $`g_{yy}<0`$ and $`g_{xx}>0`$ throughout the solid ellipse for sufficiently small positive $`\eta`$. Hence $`g(0,y)`$ decreases strictly for $`y>0`$ and $`g(d,0)>g(0,0)`$ for $`d>0`$ in range. This derivative estimate makes the choice of $`\eta_0`$ uniform even for pairs arbitrarily close together or near the endpoints.

### Opening the hole

For $`D_\epsilon=D\setminus\overline{B_\epsilon(P)}`$ we prove
```math
\sigma_1(D_\epsilon)=\Lambda_1-2\pi\epsilon\Lambda_1 u_1(P)^2+o(\epsilon),
\qquad
\mu_2(D_\epsilon)=\Lambda_2-2\pi\epsilon^2|\nabla u_2(P)|^2+o(\epsilon^2).
```
Fix $`a>0`$ with $`\overline{B_a(P)}\subset D`$. For any bounded eigenvalue $`\lambda`$ let $`b`$ equal $`\lambda`$ in the pure case and zero in the mixed case. In hole-centered polar coordinates a real normalized eigenfunction has the expansion
```math
v=A_0(1-b\epsilon\log(\rho/\epsilon))+
\sum_{k\ge1}(\rho^k+D_k\epsilon^{2k}\rho^{-k})\,A_k\cdot e_k(\theta),
\quad D_k=\frac{k+b\epsilon}{k-b\epsilon},\quad e_k=(\cos k\theta,\sin k\theta).
```
Separation and the inner normal sign give this formula. Normalize on the Steklov boundary. The annular energy dominates $`\pi\sum k|A_k|^2(a^{2k}-\epsilon^{2k})`$ because the opposite radial powers have cancelling energy cross terms. Also $`A_0`$ stays bounded by taking the mean on radius $`a`$, since the logarithmic factor there tends to one. Indeed the energy and outer mass bound $`H^1`$ on the fixed domain outside radius $`a/2`$, hence the trace on radius $`a`$. With $`\epsilon<a/2`$ and $`b\epsilon<1/2`$ we have $`1+D_k\le4`$. Filling the hole harmonically costs
```math
\pi\sum_{k\ge1} k(1+D_k)^2\epsilon^{2k}|A_k|^2=O(\epsilon^2).
```
Inner mass is $`2\pi\epsilon A_0^2+O(\epsilon^3)`$ by the same series.

For each fixed index the perforated eigenvalues are bounded above by the corresponding solid ones by restricting the first solid modes in min–max. Conversely, fill in the first finitely many orthonormal modes as above. Their outer Gram matrix tends to the identity by the inner mass estimate. Their energy matrix is the diagonal eigenvalue matrix plus $`O(\epsilon^2)`$ entrywise by Cauchy–Schwarz on the fillings. Min–max now gives convergence of every fixed index. For indices one and two the filled functions converge strongly in $`H^1(D)`$ to the corresponding $`u_j`$ after choosing signs. Indeed boundedness gives weak subsequential limits with orthonormal traces by compactness. Successively they minimize the solid quotient orthogonally to preceding modes by lower semicontinuity and the matching upper bound. Simplicity fixes each signed limit, and convergence of gradient norms and traces gives strong convergence.

For the chosen mode write $`u=u_j`$, $`\Lambda=\Lambda_j`$. The trace at radius $`a`$ now gives $`A_0\to u(P)`$ and $`A_1\to\nabla u(P)`$ by the mean and first harmonic. Write the solid harmonic expansion with constant $`u(P)`$ and positive modes $`\rho^k B_k\cdot e_k`$. Green's identity, using the inward radial normal on the removed disk, gives
```math
(\lambda-\Lambda)\int_{\partial D}uv\,ds
=-2\pi b\epsilon A_0u(P)
-\pi\sum_{k\ge1}(k+b\epsilon)(1+D_k)\epsilon^{2k} A_k\cdot B_k .
```
The overlap tends to one. The sum from $`k\ge2`$ is $`O(\epsilon^4)`$ by Cauchy–Schwarz with weights $`ka^{2k}`$, using the annular estimate and solid energy. This proves both expansions, since $`B_1=\nabla u(P)`$ and for $`b=0`$ the dipole factor is 2.

The first mode vanishes on the minor axis and is positive on the positive major axis. The squared gradient of the second mode decreases along the positive major axis and increases along the positive minor axis. The expansions therefore give all comparisons at the start of Section 4 for each fixed pair. The threshold for $`R`$ may depend on the pair, and no simultaneous monotonicity over a continuum at fixed $`R`$ follows.

## 5. Numerical cross-check and scope

**Numerical only.** [cross.py](programs/cross.py) uses logarithmic point sources inside the disk and outside the ellipse. It collocates values and normal derivatives on both curves with $`n`$ nodes each. With flux matrix $`A`$ and trace matrix $`B`$ (inner rows of $`B`$ zero for mixed), the eigenvalues of $`(A+B)^{-1}B`$ correspond to $`1/(1+\lambda)`$. For the six centers of Section 1 at $`n=128,256,512`$, the first two positive values for each problem agree with the corresponding certificates where available to within $`10^{-9}`$ at the displayed precision. For the circular annulus of radii 1 and 8 the mixed pair agrees with $`63/520`$ from the first annular mode.

As a numerical cross-check of the comparison between Tables 3 and 4 of [1], for $`E_{3,8.33}`$ at $`(1.9,0)`$ and $`(0,2.5)`$ respectively, we obtain $`\sigma_1`$ about $`0.06369279,0.06521686`$ and $`\mu_2`$ about $`0.21472003,0.22387526`$. We used $`n=512,768,1024`$ for the closer clearance and $`128,256,512`$ for the other point. At $`(1,0)`$ and $`(0,1)`$ the corresponding values are $`0.06689216,0.06692447`$ and $`0.22959169,0.23056114`$. See [the full output](output/cross.txt). These computations do not certify the source ellipse. We did not validate the original mesh, previous numerical scans, any proposed mode-switch threshold, or the behavior at contact.

## 6. Sources and search limits

[1] Sagar Basak and Sheela Verma, *Bounds for higher Steklov and mixed Steklov Neumann eigenvalues on domains with holes*, [arXiv v1, p. 21](https://arxiv.org/pdf/2412.17124v1#page=21). We checked the preprint definitions, question and numerical tables. We saw the [journal abstract and metadata](https://doi.org/10.1007/s10231-026-01718-9) only. The numbering here follows v1.

**Search record, 2026-12-29 JST.** Searches for the title, arXiv identifier, Conjecture 7.2, Steklov ellipse hole displacement, monotonicity, counterexamples and small-hole asymptotics found no earlier resolution of (1) in the material inspected. The [problem listing](https://mathdb.com/p/366359/conjectured-eigenvalue-monotonicity-for-an-ellipse-with-an-o) returned the question. [Basak, Paoli, Sannipoli and Verma, Theorem 1.1](https://arxiv.org/pdf/2603.25448#page=3) concerns the first positive mixed eigenvalue on eccentric circular annuli. [An explicit near-circle comparison](../ellipse-insulated-hole/paper.md) proves that the second positive mixed eigenvalue at a larger offset falls below the first positive mixed eigenvalue at a smaller offset, addressing part (2). The increase proved here requires a different comparison. [The circular Steklov–Neumann report](../eccentric-insulated-annulus/paper.md) gives $`\mu_1=\mu_2`$ and strict decrease with displacement for a disk, where the first two positive modes remain paired. We also checked the abstracts on [domain monotonicity](https://arxiv.org/abs/2606.15194) and [mixed Robin conditions](https://arxiv.org/abs/2609.21326).

We searched GitHub code for Steklov and the identifier in [TrureTuring](https://github.com/the-omega-institute/trureturing) and [Conjecture Lab](https://github.com/RyGuy108/conjecture-lab), [Left to Solve pull requests](https://github.com/lefttosolve2/open-math-agents/pulls), the [Luminary title index](https://research.luminaryoddities.org/papers) for Steklov, Basak and off-center hole, and indexed arXiv, GitHub, Zenodo and OEIS results by topic. The Luminary subject filters were inaccessible. We did not check every citation, unindexed work, or all repository branches. The earlier computational files were unavailable in the designated directory. The proof uses newly constructed trial data and an exact verifier.

## Changes

Version 1 (2026-12-27). Initial report. Both global distance comparisons fail, and the second mixed eigenvalue can increase on a single ray.
