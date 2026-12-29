# A decrease in unstable area for a modulated spring chain

2026-12-27 (version 1)

> **Status.** AMR-2026-377, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The short-chain comparison and longer-chain witnesses are computer-assisted. The common phase strip has an analytic proof. Nothing in Lean. A separate OpenAI Codex session ([ANS-3137](../../reviews/ANS-3137-codex-review-AMR-2026-377.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee regenerated both complete grids and all five longer-chain matrices. The overlap reviewer checked the area arithmetic and the uniform strip argument. No proof repair was required. The publication edits received no further referee review. No human has checked anything. There is no formal proof or claim of novelty.

## Result and scope

**Proved with computation.** At coupling $`K_c=0.6`$, modulation frequency $`\Omega_m=0.2`$ and zero damping, adding a third unit to two **decreases** the total area of exponential instability. For every $`0\le a\le0.6`$ and $`1.5\le b\le2`$ the decrease over one phase period and amplitudes $`[a,b]`$ exceeds $`2\pi\cdot0.00118`$. This disproves monotone growth from short chains onward. We also certify positive-area losses of instability from 12 to 25 and from 25 to 50 at specific locations.

**Proved analytically.** A common open phase strip around synchronous modulation is unstable for all sufficiently long chains, uniformly on each compact amplitude interval in $`(0,2]`$.

**Open here.** Gains elsewhere could outweigh the local losses. We do not determine the total-area ordering for 12, 25 and 50, or eventual monotonicity.

## 1. Source and interpretation

Jiuda Wu and Behrooz Yousefzadeh, [*Parametric Instability in Discrete Models of Spatiotemporally Modulated Materials*](https://arxiv.org/pdf/2505.22970v1#page=11), §VI, p. 11, discussing Fig. 11, write:

> The fragmentation of the small regions of instability continues as n increases, though it remains unclear whether the total area covered by the unstable regions increases or not.

Figure 11 uses $`n=12,25,50`$ and refers back to Fig. 8 with $`n=2,3,5`$. The introductory plane label for Fig. 11 names $`\Omega_m`$ while fixing that frequency. We take the phase and amplitude as variables, following the phase discussion and both captions (pp. 10, 12). We treat the caption ranges as observation windows. The computations below allow unresolved regions on either side of them. We use the undamped setting preceding §VII.

In (1)–(6) and Appendix A, time is scaled by $`\omega_0=\sqrt{k_{g,\mathrm{DC}}/m}`$, displacement by a fixed length, frequency by $`\omega_0`$, and coupling and modulation stiffnesses by $`k_{g,\mathrm{DC}}`$. Write $`K=K_m`$, $`t=\tau`$ and start numbering sites at zero. The equations are

```math
x''+(C+K\,\mathrm{diag}_{0\le p<n}\cos(t/5-p\phi))x=0,\qquad
C=I+\tfrac35 L_n,\qquad T=10\pi ,
```

where $`L_n`$ is the path Laplacian (degrees on the diagonal, $`-1`$ on adjacent sites, zero elsewhere). Thus each end has one link. We put positions before velocities, a permutation of the source state. Let $`M`$ advance the identity through $`T`$. We use §III.A's strict Floquet test and define

```math
U_n[a,b]=\frac1{2\pi}\int_0^{2\pi}\int_a^b
{\bf1}_{\{\rho(M)>1\}}\,dK\,d\phi .
```

This open instability set is measurable. A defective unit multiplier alone is excluded. Our lower sums for stability actually certify bounded dynamics. Reversal of the path changes $`\phi`$ to $`-\phi`$ up to a common time shift, which conjugates the period map. Hence averaging over $`[0,\pi]`$ also gives $`U_n`$. Total area is $`2\pi U_n`$, and the area fraction is $`U_n/(b-a)`$.

## 2. The comparison

**Computed enclosures.** Each pair gives lower and upper bounds on $`10^6 U_n`$, rounded outwards. See [the integer comparison](output/comparison.txt) and §§3–5.

| Amplitudes | Two units | Three units |
|---|---:|---:|
| $`[0,0.6]`$ | 0 to 777 | 0 to 1138 |
| $`[0.6,1.5]`$ | 266875 to 270560 | 256871 to 260278 |
| $`[1.5,2]`$ | 495728 to 495833 | 496375 to 496767 |
| $`[0.7,1.71]`$ | 472664 to 476115 | 463365 to 466184 |
| $`[0,2]`$ | 762604 to 767169 | 753247 to 758182 |

**Proof of the uniform comparison.** The middle band contributes at least $`266875-260278=6597`$ in these units to $`U_2-U_3`$. Below it the worst possible loss is 1138. On **any part** of the top band the excess of instability at length three is bounded by stability at length two on the entire band, at most $`500000-495728=4272`$. Consequently

```math
10^6(U_2[a,b]-U_3[a,b])\ge6597-1138-4272=1187.
```

This last subtraction matters. Instability at length three occupies at least $`0.496375`$ of the top band's normalized height. Treating that lower bound as a stable contribution would reverse its meaning.

## 3. Floquet tests

In position–velocity order the generator has blocks $`(0,I;-C-K\,\mathrm{diag}(\cos),0)`$. For $`J=(0,I;-I,0)`$ in the same notation, differentiation gives $`(X^tJX)'=0`$ for a fundamental solution. Thus $`M`$ is symplectic, of determinant one by continuity, and similar to its inverse transpose. Its reciprocal characteristic polynomial divided by $`z^n`$ is a real monic polynomial $`q`$ in $`z+1/z`$ of degree $`n`$, since $`z^j+z^{-j}`$ satisfies the two-term Chebyshev recurrence. All multipliers have modulus one exactly when all roots of $`q`$ are real in $`[-2,2]`$. Otherwise reciprocity forces growth.

With $`t_j=\mathrm{tr}(M^j)`$, put $`e_1=t_1`$, $`e_2=(t_1^2-t_2)/2`$ and $`e_3=(t_1^3-3t_1t_2+2t_3)/6`$. Newton's identities and expansion give

```math
q_2=X^2-e_1X+e_2-2,\qquad
q_3=X^3-e_1X^2+(e_2-3)X+2e_1-e_3.
```

For coefficients $`u,v`$ or $`u,v,w`$ in descending order below the leading term, check

```math
q^{(j)}(2),\quad (-1)^{n-j}q^{(j)}(-2)\quad(0\le j<n),
```

and the discriminant, scaled respectively as
$`u^2-4v`$ or $`4(u^2-3v)^3-(2u^3-9uv+27w)^2`$ (27 times the cubic discriminant). Positive factors can be dropped. Real roots in the interval force nonnegative tests by factoring at each endpoint. Strict positivity gives distinct real roots in these degrees by the discriminant, and excludes exterior roots by expanding $`q(2+s)`$ and $`(-1)^nq(-2-s)`$ for $`s\ge0`$. Thus one negative sign certifies instability, all positive signs certify stability, and we may omit the rest from both lower sums.

### Half-period symmetry

Shift time so that the phases become $`(p-(n-1)/2)\phi`$. Write $`P`$ for spatial reversal, $`R=\mathrm{diag}(P,-P)`$, and $`H`$ for propagation from zero to $`5\pi`$. If $`x(t)`$ solves the equation so does $`Px(T-t)`$. Reflecting the half step and using $`H^{-1}=-JH^tJ`$ gives

```math
M=RH^{-1}RH,\qquad
RH^{-1}R=\begin{pmatrix}PD^tP&PB^tP\\PC^t_0P&PA^tP\end{pmatrix},
\quad H=\begin{pmatrix}A&B\\ C_0&D\end{pmatrix}.
```

Both the site reversal and the interchange of the diagonal blocks enter this formula.

## 4. Validating the period map

This section justifies the fixed-point generators in [programs](programs/). All integer entries have implicit divisor $`2^{288}`$ unless specified. The following error estimates cover the two grids and the five large matrices.

### Integration

Take 32 steps of length $`h=5\pi/32`$ for $`H`$. In step $`s`$ put $`t=h(s+z)`$ and $`\alpha=s\pi/32-(p-(n-1)/2)\phi`$. For each site the diagonal acceleration series in $`z`$ starts with

```math
d_0=-h^2K\cos\alpha,\quad d_1=h^3K\sin\alpha/5,\quad
d_j=-h^2d_{j-2}/(25j(j-1))\quad(j\ge2).
```

After forming these terms subtract $`h^2 C_{pp}`$ from $`d_0`$. For each initial column start with $`a_0=x, a_1=h x'`$. For $`k=0,\ldots,66`$ compute

```math
a_{k+2,p}=\frac{(3h^2/5)\sum_{r\sim p} a_{k,r}+
\sum_{j=0}^k d_{j,p}a_{k-j,p}}{(k+1)(k+2)}.
```

The sums of $`a_k`$ and $`k a_k/h`$ through 68 give position and velocity. The programs accumulate integer products before rescaling. They check the final half-step entries against $`10^6`$.

### Error budget

Use the Euclidean norm in $`(C^{1/2}x,x')`$. Since $`0\le x^t L_nx=\sum(x_{p+1}-x_p)^2\le4x^tx`$, the unmodulated generator is skew with norm at most $`\sqrt{3.4}`$. The modulation is a single off-diagonal block with norm at most $`K`$ on the real axis. Its symmetric part has norm at most $`K/2`$. Hence growth over real length $`s`$ is at most $`e^{Ks/2}`$. On a complex step radius 16, bounding the generator along a radius using $`|\cos(x+iy)|\le\cosh y`$ gives amplification at most

```math
\exp\left(16h\left(\sqrt{3.4}+2\frac{\sinh(\pi/2)}{\pi/2}\right)\right)<e^{38}.
```

Cauchy's estimate applied separately to position through 68 and velocity through 67 gives combined tail below $`10^{-65}`$ times the input energy norm, since $`2e^{38}16^{-68}/(1-1/16)<10^{-65}`$.

For reproducibility here are absolute rounding bounds. A unit $`u_0=2^{-288}<2.1\cdot10^{-87}`$ covers a discarded fraction. Machin's identity follows from the tangent addition law with the angle in the first quadrant. Each inverse arctangent uses fewer than 70 terms, with power error below two units by geometric contraction, one unit for division, and a tail below two units. Thus $`\pi`$ costs under $`5000u_0`$. Cosines use exact integer argument reduction in units of $`\pi`$ to $`[0,\pi/2]`$ and 48 nonconstant terms. The squared argument error is below $`16000u_0`$, term moduli below 2, the first ratio below 1.24 and later ratios below 0.21. Thus each term error is below $`20000u_0`$ by induction, and the omitted term is at most $`(\pi/2)^{98}/98!<u_0`$. The cosine error is below $`10^6u_0`$. It follows that $`h,h^2`$, the link and every $`d_j`$ have errors below $`10^{-80}`$ (the two initial modulation terms use factors $`K\le2,h<0.5`$, and later ratios are below 0.005).

For one step from the stored column, assume starting energy norm at most $`2e^{sh}+1`$. On radius 1 the complex generator bound gives amplification below 7, so each exact position coefficient is below $`10^8`$. The row sum of absolute series coefficients, links included, is at most $`h^2(3.4+2e^{h/5})<1.36`$. After division by at least two the propagated maximum coefficient error has factor below 0.69. The initial velocity scaling costs less than $`10^{-73}`$ (use the step-length error below $`5001u_0`$). Each new error contributes at most $`(70\cdot 2\cdot10^8\cdot10^{-80}+4u_0)/2`$. Consequently errors stay below $`3\cdot10^{-70}`$ and computed coefficients below $`2\cdot10^8`$. Summing with velocity weights at most $`2346/h`$ in total and including final division gives local energy rounding below $`3\cdot10^{-65}`$ per column in dimension at most 100. The final division's step-size perturbation costs less than $`3\cdot10^{-71}`$ using $`h>0.49`$ and the coefficient bound.

At step $`s`$ the analytic tail is at most $`3e^{sh}10^{-65}`$. Multiplying each local error by at most $`e^{5\pi-sh}`$ and summing gives less than $`2\cdot10^{-56}`$ per column for the half period. The same prefix bound closes the starting assumption by induction since an identity column starts with energy norm below 2.

For $`n\le3`$, forming $`M`$ therefore costs less than $`3\cdot10^{-49}`$ per entry by the checked $`10^6`$ bound. Its entries are below $`6.1\cdot10^{12}`$. For the cubic coefficient, expand the 20 principal minors of order three and telescope each product. The bound is
$`20\cdot6\cdot3(6.1\cdot10^{12})^2\cdot3\cdot10^{-49}<4.1\cdot10^{-21}`$.
Lower minors cost less. The evaluation of Newton's formulas at fixed input adds below $`10^{-55}`$ (at most $`10^4`$ roundings each amplified by at most $`10^{27}`$). We allow $`10^{-20}`$ per stored coefficient.

## 5. From nodes to areas

### Analytic enclosure

Set $`K=1+\cos\theta`$ and take $`(\theta,\phi)=(i\pi/A,j\pi/B)`$, endpoints included. Use $`(A,B)=(128,160)`$ for two and $`(160,224)`$ for three. The coefficient functions are entire by the convergent iterated-integral series. They are even and $`2\pi`$-periodic separately by §1 and analytic continuation. On complex strips of widths $`a,b`$ the energy norm of the period map is bounded by

```math
E=\exp\{5\pi(1+\cosh a)\cosh((n-1)b/2)\}.
```

Indeed the Hermitian part of a single off-diagonal block has half its norm also for complex entries. The coefficient $`e_j`$ is the trace on the $`j`$th exterior power, of modulus at most $`\binom{2n}j E^j`$ in energy coordinates. Each coefficient of $`q`$ is bounded by $`40E^n`$. Shifting the Fourier contours gives the additional factor $`e^{-a|k|-b|l|}`$ at frequency $`(k,l)`$.

The tensor cosine interpolant aliases every cosine to one of norm at most one by reduction modulo twice the degree and reflection. With $`S(x)=(1+e^{-x})/(1-e^{-x})`$, the uniform error from the two tails is bounded by the sum of

```math
160E^n S(b)e^{-(A+1)a}/(1-e^{-a})
```

at $`(a,b)=(1.75,0.01)`$ and its axis interchange at $`(a,b)=(0.01,1.4)`$. This is below $`10^{-33}`$ for either grid. For nodal errors, the degree-$`N`$ cosine transform uses weights $`2\cos(ik\pi/N)/(Nd_i d_k)`$, with $`d_0=d_N=2`$ and all other $`d_i=1`$. Orthogonality with weights $`1/d_i`$ follows by summing the geometric series of roots of unity. Thus the tensor coefficient Euclidean error is at most twice the largest nodal error, giving uniform error below $`2\sqrt{(A+1)(B+1)}\,10^{-20}<4\cdot10^{-18}`$.

[transform.cpp](programs/transform.cpp) expands the interpolant on each grid rectangle about its center, with each local coordinate scaled to $`[-1,1]`$. The degree-$`d`$ multiplier on axis $`N`$, cell $`i`$, frequency $`k`$ is

```math
\cos\left((2i+1)k\pi/(2N)+d\pi/2\right)\frac{(k\pi/(2N))^d}{d!}.
```

**Computed.** The program verifies the sum of absolute transformed coefficients over all polynomials is below $`2^{50}`$ and checks

```math
\sum_{k,l,r}|c_{klr}|
  \frac{(k\pi/(2A)+l\pi/(2B))^{18}}{18!}<10^{-19},
```

where $`r`$ indexes the coefficient of $`q`$. The latter bounds the total-degree 17 Taylor remainder by writing each product as a half sum of cosines and applying real Taylor along a radius. The positive weight recurrence adds $`10^4`$ fixed-point units to the estimated frequency sum and rounds each quotient up.

Each frequency estimate is within $`5002u_0`$ by §4 and integer division. The $`10^4`$ extra units cover both errors as the combined multiplier of $`\pi`$ is at most one. Each transform input is checked below $`10^9`$ in modulus. Derivative factors are below 3 with error below $`10^{-78}`$ by §4 and the factorial recurrence (first ratio below 1.58 and subsequent ratios below 0.79). Each of the two cosine transforms and two derivative contractions has at most 225 terms per output, absolute row sum below 675 and inputs below $`10^{16}`$ (row sums at most 2 for the first two passes). Hence $`4(225\cdot10^{16}\cdot10^{-78}+3u_0)675^3<10^{-45}`$ bounds the rounding per local coefficient.

### Polynomial signs and rounding

[bounds.cpp](programs/bounds.cpp) reads binary64 coefficients, keeping total degree 14 with coefficient sum norm $`m`$. Its initial uniform error is the absolute sum of degrees 15 through 17 plus $`10^{-16}+10^{-15}m`$. This covers the preceding estimates and conversion by truncation to double followed by exact power-of-two scaling. Each test is formed as a polynomial before checking boxes. This retains cancellations near multiple roots.

For a product of enclosures $`(p,e),(q,f)`$ put $`m=\|p\|_1,l=\|q\|_1`$. Charge

```math
mf+le+ef+\sum_{i+j>14}\|p_i\|_1\|q_j\|_1+5\cdot10^{-14}ml ,
```

where subscripts denote homogeneous parts. The terms bound propagated errors, discarded products and arithmetic rounding. Addition adds the two radii and scalar multiplication scales by absolute value, charging another $`10^{-15}`$ times the resulting norm for either operation.

In a box of center $`(x,y)`$ and half-side $`h_0`$ put $`z=\max(|x|,|y|)+h_0`$. At any degree $`d\le14`$ compare the centered sum through $`d`$ against

```math
e+\sum_{i>d}\|p_i\|_1+
 h_0\sum_{i=1}^d i z^{i-1}\|p_i\|_1+
 10^{-13}\|p\|_1+10^{-270}.
```

The third term bounds variation by summing the two partial derivatives along a segment. Strict separation gives the sign. An early exit returning unknown is harmless.

The code inflates positive error sums by $`1+2\cdot10^{-12}`$. Assume IEEE binary64 nearest rounding, gradual underflow, no reassociation or contraction. On normal operations the relative bound for $`j`$ successive errors is $`j2^{-53}/(1-j2^{-53})`$ by multiplying the individual factors. For convolution each retained coefficient sums at most 64 products, so even 128 operations are covered by the product allowance. For the center sum there are at most 120 monomials, each using at most 16 multiplications including powers, covered by $`10^{-13}`$. Positive sums including the discarded terms and derivative bounds take fewer than 1000 operations on any accumulation path, covered by the inflation. For absolute underflow errors one may allow $`10^{-320}`$ per operation. The transform norm check gives initial polynomial masses below $`2^{50} e^\pi+1<10^{17}`$. In the degree-six tests each such error can be multiplied by five more factors of that size and small constants. Even $`10^{10}(10^{17})^5\,10^{-320}`$ is below the initial $`10^{-16}`$ reserve for coefficient computations **before** polynomial products, and below $`10^{-200}`$ for the tests. In the products the nonzero error radii already exceed $`10^{-100}`$ from input radii and their products, leaving ample room in the inflation. In the sign evaluation powers of dyadic coordinates are zero or at least $`2^{-140}`$, and the additive floor covers underflow there.

### Lower sums

Bisect both coordinates of undecided squares through depth 10, stopping also if the computed upper amplitude is at most $`0.0002`$. For each certified leaf at depth $`d`$, intersect its amplitude range with each window to get width $`\Delta`$. Credit the corresponding stable or unstable counter with

```math
2^{10-d}\max(0,\lfloor10^{11}\Delta\rfloor-3),\qquad
\text{denominator}=10^{11}B\,2^{10}.
```

Here the true amplitude endpoints are $`1+\cos(\pi j/(A2^{10}))`$. The degree-44 cosine series has total absolute sum below 12 and tail bounded by $`\pi^{46}/46!`$. With fewer than 200 operations per path and argument error below $`2\cdot10^{-15}`$, each endpoint error is below $`10^{-12}`$. The deduction covers both endpoints, clipping, subtraction and scaling. All sums are below $`2\cdot10^{11}B2^{10}`$. Unclassified leaves get no credit. The upper bound on instability is the window height minus the stable lower sum.

**Computed.** [Two units](output/area2.txt) and [three units](output/area3.txt) give the leaf counts, common denominators and the four stable/unstable numerator pairs in table order. The total uses the first three bands. [compare.py](programs/compare.py) performs the comparison with rational arithmetic.

## 6. Losses at the three longer lengths

**Proved with computation.** Each row holds throughout an open square with the indicated center and half-side $`10^{-40}`$ in phase and amplitude. The lost unstable area is at least $`4\cdot10^{-80}`$ per indicated comparison.

| Phase | Amplitude | 12 | 25 | 50 |
|---|---:|---|---|---|
| $`3\pi/20`$ | $`207/200`$ | unstable | unstable | stable |
| $`3\pi/20`$ | $`217/200`$ | unstable | stable | untested |

Let $`W`$ restrict $`M+M^{-1}`$ to the $`+1`$ space of $`R`$. Indeed $`RMR=M^{-1}`$, so this space is invariant under the sum. Take as columns symmetric position pairs, the central position if present, and antisymmetric velocity pairs, with coefficient one on the left. Acting on them by $`(I+R)M`$ and keeping the left representatives gives $`W`$.

If $`W`$ has nonreal spectrum, spectral mapping and reciprocity give instability. If its $`n`$ eigenvalues are distinct in $`(-2,2)`$, take real eigenvectors $`v`$ of eigenvalue $`x`$. Each generates an invariant plane spanned by $`v,Mv`$, since $`M^2v-xMv+v=0`$ and the quadratic has no real root. The planes are independent as they belong to distinct eigenspaces of the sum. All multipliers are then on the circle.

[long.cpp](programs/long.cpp) produces [integer matrices](output/matrices) $`W_0`$ with divisor $`2^{288}`$. Section 4 gives central error below $`10^{-44}`$ per entry by summing at most 400 products. On each square the stiffness change has norm below $`102\cdot10^{-40}`$. The real energy estimate and variation of constants bound the monodromy difference in ordinary Euclidean norm by $`2T e^{32}\cdot102\cdot10^{-40}`$ (use $`K\le2`$ throughout). Four terms per entry give $`\|W-W_0\|_\infty<10^{-18}`$ in maximum row sum, now using $`W_0`$ in real units.

**Computed.** [spectrum.py](programs/spectrum.py) takes numerical eigenvectors, their inverse and eigenvalues only as proposals for $`X,Y,\Lambda`$ with common divisor $`10^{14}`$ and diagonal $`\Lambda`$. Integer products, bounding complex moduli by sums of absolute components, verify in each case

```math
\|I-YX\|_\infty<1/2,\quad \|Y\|_\infty<10^5,\quad
\|X\|_\infty<100,\quad
\|W_0 X-X\Lambda\|_\infty<10^{-11}.
```

Thus $`\|X^{-1}\|_\infty<2\cdot10^5`$ by the geometric series, giving
$`\|X^{-1}WX-\Lambda\|_\infty<10^{-5}=r`$.
For the straight homotopy from $`\Lambda`$ to this similar matrix, every eigenvalue lies within $`r`$ of a diagonal center by looking at a largest component of an eigenvector. Each connected component of the closed disk union therefore retains its eigenvalue count, with multiplicity, by continuity.

In the two stable cases the checked centers are real, more than $`2r`$ apart and more than $`r`$ inside both endpoints. Each disk contains one eigenvalue, necessarily real by conjugation. In the other three cases a center has imaginary part of absolute value greater than $`2nr`$. Its entire component avoids the real axis since a chain of at most $`n-1`$ overlaps moves centers by at most $`2(n-1)r`$. This proves the table. [Certificate log](output/spectrum.txt)

## 7. A length-independent strip

**Analytic theorem.** For each compact interval $`I\subset(0,2]`$ there exist $`\delta>0`$ and $`N`$ such that for every $`n\ge N`$, every $`K\in I`$ and every $`|\phi|<\delta`$ modulo $`2\pi`$, the chain is exponentially unstable. Thus the unstable area on this strip is exactly $`2\delta\,\mathrm{length}(I)`$. At zero phase the unstable amplitude length in $`[0,2]`$ tends to 2.

### A scalar gap in the modal range

At phase zero, substituting the vectors $`\cos((p+1/2)j\pi/n)`$ into the path differences including both endpoints gives distinct eigenvalues

```math
c_j=1+2.4\sin^2(j\pi/(2n)),\quad 0\le j<n.
```

The real symmetric matrix therefore has an orthonormal modal basis. The scalar equations are $`y''+(c+K\cos(t/5))y=0`$. Fix $`0<K\le2`$. We show that their period trace $`D(c)`$ is below $`-2`$ on an open interval inside $`(1,3.4)`$.

Shoot from zero with data $`(y,y')=(1,0)`$ or $`(0,1)`$. Seek the opposite boundary condition at $`5\pi`$. Measure the continuous argument of $`y'+iry`$ with $`r>0`$ piecewise constant, starting at $`\pi/2`$ or zero. Its derivative is $`r\cos^2\theta+(c+K\cos(t/5))\sin^2\theta/r`$. Varying $`\log r`$ changes the angle at rate $`\sin\theta\cos\theta`$, so a jump costs at most half the absolute logarithmic ratio. With fixed final scaling the endpoint angle is strictly increasing in $`c`$: differentiating the Wronskian gives derivative $`r\int_0^{5\pi}y^2\,dt/(y'^2+r^2y^2)`$ there.

At $`c=1`$ split the half period into halves, using scales $`\sqrt3,1`$ from the two upper bounds on the coefficient. At $`c=3.4`$ split it in proportions $`2:1:1`$, using the square roots of the lower bounds $`3.4,3.4-\sqrt2,1.4`$. The respective angle advances satisfy

```math
\begin{aligned}
\Delta_1&\le2.5\pi(\sqrt3+1)+\tfrac14\log 3<7.5\pi,\\
\Delta_{3.4}&\ge2.5\pi\sqrt{3.4}
 +1.25\pi(\sqrt{3.4-\sqrt2}+\sqrt{1.4})
 -\tfrac14\log(3.4/1.4)>7.5\pi.
\end{aligned}
```

Rescaling preserves the ordering relative to every lifted coordinate axis. With final scale one, each shot therefore crosses the target advance $`7.5\pi`$ simply inside the range.

The two crossings cannot coincide. Write the mixed problems as eigenvalue equations for $`-d^2/dt^2-K\cos(t/5)`$. The normalized cosine and sine systems of frequencies $`(j+1/2)/5`$ for $`j\ge0`$ are complete by even or odd reflection at the two ends and ordinary Fourier expansion. Integration by parts gives diagonal kinetic entries equal to frequency squared. The cosine product identities give adjacent entries $`-K/2`$ in both systems, with a first diagonal addition $`-K/2`$ for cosines and $`K/2`$ for sines. Any eigenvector has nonzero first component by the first row and induction. If two vectors shared an eigenvalue, subtracting their cross inner products would give $`K\overline{u_0}v_0=0`$. These operations converge because the bounded off-diagonal terms and the equation make the kinetic diagonal times each vector square summable.

For scalar half-period matrix $`(a,b;c',d)`$, reflection as in §3 gives $`D+2=4ad`$ by determinant one. The two shots give simple zeros of $`a,d`$ respectively, with no coincidence. A sign change at either zero proves the asserted gap.

### Uniformity in phase

Fix an amplitude. By continuity there are a neighborhood of it, an open interval in $`j/n`$ and $`\eta>0`$ such that every mode there has a multiplier of modulus at least $`1+\eta`$ throughout that neighborhood at phase zero. Shrink the neighborhood within the allowed amplitude range. For all sufficiently large lengths, at least $`\alpha n`$ indices lie in the interval, for some $`\alpha>0`$ by counting mesh points. Choose even $`r`$ with $`\alpha(1+\eta)^r>6`$. For real reciprocal pairs the even-power trace is nonnegative and for unit pairs it is at least $`-2`$. Thus $`\mathrm{tr}(M^r)>4n`$ at synchrony, whereas absence of growth would imply magnitude at most $`2n`$.

A direct norm comparison of the entire chain with phase zero would cost a factor of $`n`$. Instead, for each site $`p`$ compare its two diagonal entries of propagation through $`s=rT`$ with those of a chain having **common** phase $`p\phi`$. At order $`k`$ of the time-ordered exponential series every contributing path stays within $`k`$ sites. Telescoping the product changes one diagonal modulation entry at a time by at most $`2k|\phi|`$. The other factors have absolute row sums at most $`L=5.4`$. Summing absolute paths for each changed factor and integrating over the ordered simplex bounds the entry error by

```math
\sum_{k\ge1}2k^2|\phi|L^{k-1}s^k/k!
=2|\phi|s(1+Ls)e^{Ls}.
```

The synchronous comparison depends on the site. Its **pair** of diagonal entries sums to the modal traces weighted by squared site components of the orthogonal eigenvectors. Each modal trace through an integer number of periods is invariant under common time translation. Thus after pairing, the comparison sums to exactly the synchronous trace. Choose $`\delta<\pi`$ making the displayed bound below $`1/2`$. The total change is then below $`n`$, so growth persists uniformly. A finite subcover of $`I`$ gives the minimum width and maximum length threshold required. Taking $`I=[\epsilon,2]`$ and then sending $`\epsilon`$ to zero proves the last assertion.

## 8. Verification and limits

**Numerical controls.** [control.cpp](programs/control.cpp) starts with velocity first, uses the original site phases and integrates a full period in 56 order-22 first-order steps. It builds the path term by neighbor differences and uses principal minors without reflected inversion. For every one of the 20,769 and 36,225 grid nodes the absolute coefficient discrepancy divided by one plus the absolute fixed-point value was below $`10^{-4}`$. At $`K=1,\phi=\pi/2`$, forcing synchrony or adding a link to ground at both ends each gave error above $`0.01`$ at both lengths. The matrix checker also rejects moving one spectral center to 3 in each case. The comparison rejects the false top-band upper bound $`0.004`$ for three units. These controls test the implementations. The area proof uses the §4–5 bounds.

**Reproduction limits.** The longer computation is generating the two fixed-point node files. We retained those data from the original calculation, audited the generator, regenerated the entire two-unit file and rows 76 through 84 of the three-unit file exactly, and compared every node independently in floating point. We did not regenerate the rest of the three-unit grid at fixed precision in this review. We rebuilt the transforms, area counts and longer-chain certificates. No second validated solver checked all nodes or all leaves. See [README](README.md) for the separate full generation procedure. We did not certify the exploratory percentages for longer chains or use them in the argument.

**Literature check, 2026-12-29 JST.** We read the model, Floquet test, phase and length discussions, captions and nondimensionalization in [arXiv:2505.22970v1](https://arxiv.org/pdf/2505.22970v1). We compared the wording on p. 11 with the quoted question. We searched the identifier, title, area wording, authors, and combinations of chain length, unstable area, modulation phase, Floquet and 2026, including arXiv and indexed citation results. We found the [journal record](https://doi.org/10.1103/nq42-rm1c) and the [earlier dissertation](https://spectrum.library.concordia.ca/id/eprint/995241/1/Wu_PhD_S2025.pdf#page=100), which also raises the question. Table III in the preprint compares other parameter planes and damping. We could not inspect the full journal text or resolve the figure images independently of their captions, and did not read the dissertation in full.

For the decoupled Mathieu equations at synchrony, strict separation of characteristic values for nonzero real modulation is standard ([DLMF, (28.2.25)](https://dlmf.nist.gov/28.2.E25)). Melkani and Paulose study resonances on a [periodic ring](https://arxiv.org/abs/2310.08734). Lambert, Jaremko and Paulose study [nonlinear stabilization in a trio](https://arxiv.org/abs/2602.22513).

We searched code and issues including pull requests for the identifier, surname of the second author and “parametric instability” in [trureturing](https://github.com/the-omega-institute/trureturing) and [conjecture-lab](https://github.com/RyGuy108/conjecture-lab), checked the [research archive](https://research.luminaryoddities.org/) index and domain results, searched OEIS by topic and [the public problem repository](https://github.com/lefttosolve2/open-math-agents) by identifier and topic. No matching solution appeared in the results inspected. Index coverage, citing works and unindexed files were not exhaustively checked. Standard scalar gap results by themselves do not compare two coupled phase integrals. Even the local reversals in §6 leave that comparison for the longer chains open.

## Changes

Version 1 (2026-12-27). First version. The short-chain decrease holds uniformly over the windows in §2. Full-window ordering for the three longer lengths and eventual monotonicity remain open here.
