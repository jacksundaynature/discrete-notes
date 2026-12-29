# Independent referee report — Capacity of a circular lens in the unit disk, version 1

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-345](../papers/circular-lens-capacity/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer independently verified the degree-20 enclosure and the negative-mode control and compared six estimates at 95-digit precision. The overlap reviewer checked a rational example. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The title is placed above the verdict. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `cc269a9790370273e6eb5ca19ea89d292e473b1b028ba5e66d4dd93252aa84b5`.

CORRECT

**PROVED.** The series, positivity, coefficient sum, two-sided capacity bounds and fixed-shape tail equivalent in `paper.md`, lines 20–54, hold over the stated ranges. The argument covers both the disk and the slit. I found no missing case or step requiring repair.

**COMPUTED.** Independent rational arithmetic confirms the degree-20 enclosure and the negative-mode counterexample. An independent 95-digit calculation confirms the six capacity estimates and the reported comparisons with the series bounds. The supplied checks reproduced the saved output byte for byte.

**OPEN.** The paper supplies an exact convergent series. It leaves a finite expression in standard special functions unresolved, as stated at lines 54 and 293.

## 1. Source and scope — CORRECT / PROVED

**Lines 9–18, 224–232, 293.** I read Example 4.4 on printed page 14, the definition in (1.1), the discussion following (4.1), and the endpoint and approximation formulas. The source specifies the unit disk, the closure of the region bounded by the two stated arcs, \(0<a<1\), and the question for \(0<s<a\). Its endpoint formulas agree with the paper. [Nasser and Vuorinen, Example 4.4 and (4.17)](https://arxiv.org/html/2507.11648v2#S4.SS2)

Equation (1.1) takes nonnegative smooth compactly supported tests on the ambient domain with value at least one on the compact plate. The paragraph after (4.1) prints \(C_0^\infty(G)\), identifies the unit-potential case with the classical definition, and then sets \(G=\Omega\setminus E\). A test compactly supported in that ring would vanish near the plate upon extension by zero. The paper correctly uses (1.1). [Source, §1](https://arxiv.org/html/2507.11648v2#S1) · [Source, §4.1](https://arxiv.org/html/2507.11648v2#S4.SS1)

The shape parameter decreases continuously from \(2\) to \(1\) as \(s/a\) increases from \(0\) to \(1\). Thus the theorem covers every interior shape in the source, with the stated endpoint interpretations. The tail equivalent explicitly fixes \(p>1\).

## 2. Exterior map and coefficients — CORRECT / PROVED

### Geometry and branches, lines 79–88

In the scaled plane put \(q=s/a\). For \(q>0\) the upper supporting circle has center \(-i(1-q^2)/(2q)\) and radius \((1+q^2)/(2q)\). Its equation gives
\[
|z|^2=1-(1-q^2)\Im z/q
\]
on the upper arc. Reflection and the segment case give \(K\subseteq\overline{\mathbb D}\).

The Möbius map \(v=(z+1)/(z-1)\) sends the tips to \(0,\infty\) and the upper midpoint to argument \(-\pi+2\arctan q\). The exterior contains infinity, which maps to \(1\). Hence its image is the sector \(|\arg v|<p\pi/2\). The indicated power sends this sector onto the right half-plane, and the final Möbius map sends that half-plane onto the exterior disk. Inverting gives
\[
F(w)=\coth\!\bigl(p\,\mathop{\mathrm{atanh}}\nolimits(1/w)\bigr)=wA(1/w).
\]
The expansion at infinity gives \(\Phi(z)\sim pz\). At \(p=1\) the map is the identity. At \(p=2\), \(F(w)=(w+w^{-1})/2\), which parametrizes both banks of the segment. The real boundary data used later agree on those banks.

### Signs, inversion and reflection, lines 90–127

For \(1<p<2\), the factors after \(p-1\) in the binomial products give positive even coefficients and negative odd coefficients of degree at least three. At \(p=1,2\) the terminating series give the stated weak signs. The odd binomial sum at one is \(2^{p-1}\), so the nonconstant denominator terms have absolute sum \(p-2^{p-1}<p\). Geometric division gives nonnegative coefficients of \(A\). Taking the increasing real limit at one gives total mass one, also for every \(A^{2i}\). This proves absolute boundary convergence for the Laurent powers.

For \(B(t)=\tanh(\mathop{\mathrm{atanh}}\nolimits(t)/p)\), inversion gives \(B=tA(B)\). The map sends the disk into itself and has its only zero there at zero. Consequently \(pB(t)/t\) has an analytic logarithm normalized to zero at the origin. Substitution \(t=u/A(u)\) in the coefficient residue and integration by parts give
\[
[t^n]H(B(t))=\frac1n[u^{n-1}]H'(u)A(u)^n.
\]
Taking \(H=u^{2k}\) and \(H=\log(pA)\) gives respectively \((k/j)P_{jk}\) at degree \(2j\) and \(m_j/(2j)\) at that degree. The latter follows from \(A'A^{n-1}=(A^n)'/n\). Nonnegative convergence as \(t\uparrow1\) proves \(\sum_jm_j/(2j)=\log p\).

On \(|w|=1\), the real parts of \(w^{2k}\) and \(w^{-2k}\) agree. Folding the Laurent coefficients onto negative powers therefore gives \(D_i\) with the prescribed real part and modulus at most one. Substitution of \(B(1/z)\) gives exactly the printed \(R_{ij}\). Taking \(z\downarrow1\) gives row sum \(1-m_i\). In particular \(P_{i,-k}\) can contribute for \(i<k\le j\).

### Weighted symmetry and finite range, lines 56–77 and 127–133

The constant term of \(F^{2i}w(F^{2j})'\) equals
\[
2\sum_{k\ge1}k\bigl(P_{i,-k}P_{jk}-P_{ik}P_{j,-k}\bigr).
\]
It vanishes because the expression being expanded equals \(j/(i+j)\) times \(w(F^{2i+2j})'\). These constant-term sums are finite. Adding the symmetric positive-power product proves \(jR_{ij}=iR_{ji}\).

In \(u_{i,r}\), the recursive call has indices \(j,r-j\) with sum \(r\). Thus the triangle \(i+r\le N\) suffices. The largest degree required for \(P_{i,-k}\) is \(2i+2k\le4N\). The binomial division uses the odd binomial through degree \(4N+1\) because its initial \(u\) has been divided out. `programs/exact.py`, lines 5–45, implements both limits correctly.

## 3. Harmonic function and capacity — CORRECT / PROVED

### Convergence and boundary values, lines 137–165

For \(T_i(r)=\sum_{d=0}^r u_{i,d}\), the recurrence gives
\[
T_i(r)=m_i+\sum_{j=1}^r R_{ij}T_j(r-j)\le1
\]
by induction from \(T_i(0)=m_i\). Nonnegativity justifies summation and yields \(0\le u_i(x)\le1\). The harmonic corrections converge uniformly by the displayed majorant in line 152. On the plate their real parts vanish, and the logarithm tends to zero, including at each slit tip.

On the unit circle, multiplying the coefficient in line 155 by \(2j/a^{2j}\) gives
\[
-m_j+u_j(x)-\sum_i (j/i)R_{ij}x^iu_i(x)=0.
\]
The weighted symmetry gives the required cancellation. The row sums justify absolute rearrangement. Only the constant terms survive averaging, so
\[
M_*=\log(p/a)-\sum_{i\ge1}\frac{m_i}{2i}x^iu_i(x)
\ge\log(1/a)>0.
\]
At radius \(\rho\in(a,1)\) the mean is \(\log\rho+M_*\). Differentiation on this interior circle gives total outward flux \(2\pi\).

### Variational normalization, lines 167–173

Every closed level band strictly between \(0\) and \(M_*\) is compact in the ring by continuity and the two boundary values. For a regular level \(t\), choose a circle sufficiently near the outer boundary that the entire outer collar has \(U>t\). Apply the divergence theorem to the part inside the circle with \(U>t\). The inward-facing level boundary contributes \(-\int_{U=t}|\nabla U|\,ds\), so the latter integral with positive sign equals \(2\pi\). This argument includes all components. The complex derivative of a local harmonic primitive has isolated zeros since \(U\) is nonconstant. Critical values thus form a null set. Coarea on the bands and monotone convergence yield energy \(2\pi M_*\).

The clipped upper test has energy \(2\pi/(M_*-2\epsilon)\). It equals one in a neighborhood of the compact plate and zero in an outer collar. Extending by constants and convolving with a sufficiently small nonnegative unit-mass mollifier preserves these plate and support conditions. Jensen's inequality bounds the smoothed energy by the original energy.

For a clipped admissible \(f\), Green's formula on the regular band \(t<U<T\) yields the upper weighted flux minus the lower weighted flux. As \(T\uparrow M_*\) the first vanishes by compact support. As \(t\downarrow0\), \(f\) tends uniformly to one on the levels by compactness and continuity, so the second tends to \(2\pi\). The clipped function is Lipschitz, and the band identity follows also by smooth approximation there. Cauchy–Schwarz gives
\[
4\pi^2\le\left(\int|\nabla f|^2\right)2\pi M_*.
\]
Clipping only decreases energy. Together the estimates prove \(C=2\pi/M_*\) without a regularity assumption on the plate tips.

### First coefficient and all signs, lines 29–33 and 175

Expansion gives \(m_1=2(1-p^{-2})/3\), hence \(c_1=m_1^2/2\). The path that stays at index one contributes \(c_1R_{11}^{n-1}\), and \(R_{11}\ge p^{-4}\). This proves strict positivity for every \(n\ge1\) when \(p>1\). At \(p=1\), \(A=1\) gives all \(m_i=0\), hence all \(c_n=0\).

## 4. Contact asymptotic and bounds — CORRECT / PROVED

**Lines 35–54 and 179–204.** Solving for \(z=a(v+1)/(v-1)\) shows that \(|z|\ge1\) is equivalent to
\[
|v|^2-2\frac{1+a^2}{1-a^2}\Re v+1\le0.
\]
With \(v=e^{t+iy}\) this gives \(\cosh t\le\cosh L\cos y\), precisely the obstacle in lines 179–185. At \(p=2\) the strip edges are the two banks. Both carry the same test value. Conformal change of variables preserves the energy.

Each of the two gaps above and below the obstacle has width \(\beta+h(t)\), with \(h=\arcsin(\cosh t/\cosh L)\). The change in clipped potential is one, so Cauchy–Schwarz gives the integral lower bound. Convexity of \(\arcsin\) on \([0,1]\) gives its upper chord bound and thus
\[
\int_{-L}^L h(t)\,dt\le\pi\tanh L\le\pi.
\]
This proves the error constant \(2\pi/\beta^2\) in line 191.

For the upper test, \(\int\eta^2=2L+2/3\), \(\int|\eta'|^2=2\), \(\int\psi^2=\pi+2\beta/3\), and \(\int|\psi'|^2=2/\beta\). Multiplication gives line 200. The clipped pullback is constant near the obstacle and the edges, and \(\eta=0\) for \(|t|\ge L+1\) handles both tips. Its energy is bounded by the full-strip integral times \((1-2\epsilon)^{-2}\). Passing to the limit is valid.

For fixed \(\beta>0\) this proves \(C=4L/\beta+O_p(1)\). Since \((1+a)/(1-a)=(1+a)^2(1+a^2)/(1-x)\), the logarithms differ by a bounded term. Thus \(M\to0\), and monotone convergence gives \(\sum c_n=\log p\). The disk satisfies this separately. For all \(N\ge0\),
\[
0\le M_N-M\le x^{N+1}S_N,\qquad
M_N-x^{N+1}S_N
=\log(1/a)+\sum_{n\le N}c_n(1-x^n)+(1-x^{N+1})S_N.
\]
This verifies positivity of the denominator and the directions of both capacity bounds, including \(N=0\).

**Lines 206–220.** With \(a=e^{-h/4}\), the preceding estimate gives \(H(h)=M-h/4\sim D/\log(1/h)\), where \(D=\pi\beta/2=\pi^2(p-1)/4\). For \(n>N\), \(1-e^{-hn}\ge1-e^{-hN}\). For \(n\le N\) it is at most \(Nh\). These prove both inequalities in line 217. The first choice of \(h\) makes the left factor tend to one. The second gives \(Nh\log p=o(1/\log N)\). Both logarithms are equivalent to \(\log N\), proving the claimed tail equivalent. The proof uses fixed \(p>1\) throughout this limit.

## 5. Normalizations, exact example and controls

### CORRECT / PROVED — Lines 224–232 and 280

The disk follows from \(p=1\). The real disk automorphism is increasing on the segment and sends its endpoints to \(0\) and \(d=2a/(1+a^2)\). Substitution \(t=\sin\theta\) in the source integral gives the paper's elliptic modulus convention. [Nasser and Vuorinen, (2.3)–(2.5)](https://arxiv.org/html/2507.11648v2#S2.SS3)

The circle center is at height \(s-r\), so \(a^2+(r-s)^2=r^2\). For \(0<s<a\), \(a/(r-s)=2(s/a)/(1-(s/a)^2)\) and \(2\arctan(s/a)\in(0,\pi/2)\). Thus \(2(\pi-\theta)/\pi=p\). Both cited approximations give \(2\pi/\log(p/a)\). Positivity of \(c_1\) makes this a strict lower bound. Summing the remaining mass with \(x^n\le a^8\) for \(n\ge2\) gives the stated error for \(M\). [Source, (4.17)](https://arxiv.org/html/2507.11648v2#S4.SS2) · [Miyoshi and Crowdy, (1.15)](https://doi.org/10.1093/imamat/hxad018)

The citations for the numerical methods and bounds and for general small-hole expansions support line 280. The latter reference gives a local expansion in Theorem 5.2. [Hakula, Nasser and Vuorinen, §5](https://acris.aalto.fi/ws/portalfiles/portal/94193710/Conformal_capacity_and_polycircular_domains.pdf#page=13) · [Abatangelo et al., §5](https://arxiv.org/pdf/1911.06686#page=21)

### CORRECT / COMPUTED — Lines 234–247

I wrote `audit.py` in the working folder. To compute independently of binomial division and Lagrange inversion, I expanded \(G=pA=\sum g_ku^{2k}\) and \(B=\sum b_kt^{2k+1}\) by differentiating their hyperbolic-function definitions. With \(g_0=1,\ b_0=1/p\), the recurrences are
\[
\begin{aligned}
(2k+1)g_k&=(2k-3)g_{k-1}+p^2\mathbf1_{k=1}
-\sum_{h=1}^{k-1}g_hg_{k-h},\\
(2k+1)b_k&=(2k-1)b_{k-1}
-p^{-1}\sum_{h=0}^{k-1}b_hb_{k-1-h}.
\end{aligned}
\]
They follow from \((1-u^2)(uG'-G)=p^2u^2-G^2\) and \((1-t^2)B'=(1-B^2)/p\). I formed the reflected coefficients by direct composition with \(B^{2k}\) and summed paths forward. A path \(i_1,\ldots,i_\ell\) of total index \(n\) contributes
\[
\frac{m_{i_1}}{2i_1}
\left(\prod_{h=1}^{\ell-1}R_{i_h,i_{h+1}}\right)m_{i_\ell}.
\]
Expansion of the recursion proves this formula, including the one-vertex path.

Exact coefficient lists agreed with the release through degree 20 at \(p=3/2\) and degree 10 at \(p=1,5/4,7/4,2\). At \(p=3/2\) I obtained
\[
(c_1,c_2,c_3)=
\left(\frac{50}{729},\frac{17071}{531441},
\frac{22314248}{1162261467}\right).
\]
At \(p=2\) the first four were \(1/8,13/256,23/768,2701/131072\).

For \(a=1/2,\ p=3/2\), I bounded \(\pi\) using \(16\arctan(1/5)-4\arctan(1/239)\) with 40 and 41 alternating terms. The identity follows by the tangent addition formulas and the angle range. I summed the odd log series through degree 159, bounding the tail by \(2t^{161}/(161(1-t^2))\). With \(Y=\sum_{i=1}^{20}c_i16^{-i}\) and \(T=(\log(3/2)_{\rm high}-\sum_{i=1}^{20}c_i)16^{-21}\), I used
\[
\frac{2\pi_{\rm low}}{\log(3)_{\rm high}-Y}
\le C\le
\frac{2\pi_{\rm high}}{\log(3)_{\rm low}-Y-T}.
\]
Rational comparisons, rounding the endpoints outward, give
\[
\boxed{5.742289132302973275934484055390
<C<
5.742289132302973275934484112284.}
\]
Both this interval and the release enclosure lie strictly inside lines 241–245. The release's arcsine ratio follows by dividing consecutive integrated binomial terms. It is below \(1/4\), which validates the factor \(4/3\) for the unused tail. `exact.py`, lines 48–68, uses the correct endpoint directions and counts the zero coefficient in `len(c)`.

### CORRECT / COMPUTED — Lines 249–256

Cutting the reflection sum at \(\min(i,j)\) can first affect a path of weight three, namely \((1,2)\). The reverse path still uses \(k\le1\). The lost term is exactly \(m_1m_2P_{22}P_{1,-2}/2\). I obtained
\[
c_3^{\rm cut}=\frac{21988508}{1162261467},\qquad
c_3-c_3^{\rm cut}=\frac{108580}{387420489}.
\]
The first two coefficients agreed. The altered degree-six upper estimate was below \(5.742288747760\), and \(2\pi/\log3\) was approximately \(5.719201734760255\). Both fail the certified lower endpoint. The altered calculation tests the error produced by omitting modes. Its unused mass has no independent status as a valid tail bound for the true series.

## 6. Boundary computation and saved output

### CORRECT / PROVED — Lines 258–265

For \(|w|=1\), \(w^{-2j}=\overline{w^{2j}}\). Each real difference therefore vanishes on the plate. Each mode is the real part of a single-valued analytic function in the ring, so the change in its harmonic conjugate around a closed curve is zero. This proves zero net flux. The logarithm provides flux \(2\pi\). The midpoint and endpoint grids in `boundary.py` have spacings \(\pi/(2n+2)\) and \(\pi/(4n+2)\), respectively, as required.

### CORRECT / COMPUTED — Lines 267–276 and `output/check.txt`, lines 1–20

I used \(1/w=\tanh(\mathop{\mathrm{atanh}}\nolimits(ae^{-it})/p)\), unscaled powers, and a discrete cosine transform to eliminate the constant before solving for the amplitudes. I used 95 decimal digits, \(n=20,44\) for all six cases and \(n=64\) for the last. The slit reference was evaluated by arithmetic-geometric means. The independent \(n=44\) results were as follows.

| \(a,s\) | Capacity estimate | Maximum sampled residual |
|---|---:|---:|
| \(1/2,1/2\) | 9.064720283654388 | \(4.0262\cdot10^{-95}\) |
| \(1/2,0\) | 4.558728415935349 | \(1.2530\cdot10^{-30}\) |
| \(0.4,0.1\) | 4.371029672008613 | \(1.1763\cdot10^{-39}\) |
| \(0.5,0.25\) | 6.082698139803142 | \(3.4567\cdot10^{-31}\) |
| \(1/2,(\sqrt2-1)/2\) | 5.742289132302973 | \(4.6820\cdot10^{-31}\) |
| \(0.8,0.3\) | 10.155852055090015 | \(3.7815\cdot10^{-12}\) |

The disk admits zero amplitudes and an exactly constant boundary value. Its sampled residual reflects working precision. The supplied 75-digit run reproduced the printed \(4.15\cdot10^{-76}\).

For rows three and four, the \(n=44\) values exceeded the degree-20 lower bounds by approximately \(2.25017\cdot10^{-36}\) and \(4.39179\cdot10^{-28}\). Their distances below the upper bounds were \(3.07754\cdot10^{-34}\) and \(5.37430\cdot10^{-26}\). These comparisons need the unrounded values.

For the last row I obtained the degree-45 interval endpoints approximately
\[
10.15585205509001471698441924444405,\qquad
10.15585205509001472181359140327227.
\]
The \(n=44\) estimate fell \(4.21481\cdot10^{-20}\) below the lower endpoint. At \(n=64\) I obtained \(10.15585205509001471700889101788519\) with sampled residual \(2.80140\cdot10^{-16}\), inside the interval. The published caption gives \(10.15585205509004\), about \(2.5283\cdot10^{-14}\) above the \(n=44\) estimate. [Hakula, Nasser and Vuorinen, Fig. 10](https://acris.aalto.fi/ws/portalfiles/portal/94193710/Conformal_capacity_and_polycircular_domains.pdf#page=14)

`check.py`, lines 54–62, applies its assertions to the last fitted order for each shape. For the last row that is \(64\). The script prints the \(44\)-mode discrepancy, and my independent calculation confirms it. The six half-flux comparisons pass at the asserted orders. The table and accompanying prose correctly distinguish sampled residuals from rigorous error bounds.

**CORRECT / COMPUTED — Reproduction.** I ran `run_checks.sh` on a working-folder copy. All seven manifest entries verified, the program exited successfully, and the output comparison passed. The supplied run and my independent numerical checks used one computational process at a time and finished within the requested run limit.

## What failed

**COMPUTED.** The three deliberate errors were detected. Cutting the negative modes first fails at \(c_3\), the leading approximation misses the rational interval, and halving the flux misses all six references by more than one. The last \(44\)-mode fit also fails the degree-45 lower-bound comparison, exactly as disclosed at line 276.

My first independent interval calculation used floating-point division for the zero constant coefficient. I changed that coefficient to rational zero and repeated the exact comparisons. An initial check also assumed the independent enclosure would contain the release enclosure. The independent enclosure was slightly narrower. I verified both against the stated rational endpoints directly.

The environment denied the `nice` priority adjustment. The short Python checks still executed. The web tool could not open the version-suffixed source PDF directly or render the published figure screenshot. The accessible source PDF identifies itself as version 2, and the published figure caption was available in the extracted text. I checked reference [4] through its arXiv text after the DOI page failed to load.

## What I did not check

**OPEN.** I did not establish a uniform tail equivalent as \(p\downarrow1\), an individual asymptotic for \(c_n\), or a rigorous error bound over the full circle for the collocation fits. The theorem requires none of these. I did not certify the floating-point degree-45 endpoints by interval arithmetic, independently reproduce the historical search record at line 282, or check the programs across other Python versions and arithmetic backends.
