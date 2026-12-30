# Referee report on *Radial Fourier extremizers with arbitrarily large maximizing frequencies*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of version 1 of [AMR-2026-396](../papers/radial-frequencies/paper.md), version 1 in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee checked the endpoint estimates and the overlap reviewer independently checked the two-shell example on all 75,001 grid points. No further proof repair was required. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `ddc98009f1532f7ffbca68466f155c77fa8ec638b7cc286d667b665ac4294c07`.

CORRECT

**PROVED — Main result.** Every radial extremizer has arbitrarily large **positive** weighted maxima for \(0<\alpha\le1\) and the following ranges, including the upper endpoints.

| Dimension | Range |
|---|---|
| \(d=2\) | \(0<\beta\le1/8\) |
| \(d=3\) | \(0<\beta\le1/2\) |
| \(d\ge4\) | \(0<\beta\le1/4\) |

The proof covers an empty set of finite maximizing frequencies, a bounded set with near-maxima escaping to infinity, and radius distributions accumulating at zero. I found no gap in the theorem, abstract, or deduction answering the source question.

**COMPUTED — Supplementary checks.** I reproduced both grid maxima and all six rounded norm and score entries, certified both peak locations on the grid, and obtained the stated rejection counts of 435 and 269. All eight manifest entries matched. The three supplied programs reproduced their saved output byte for byte.

**OPEN — Scope.** The argument leaves the transition outside the displayed ranges, the explicit minimizing law, uniqueness up to normalization and dilation, and the presence of a continuous component undecided.

## 1. Source and statement — CORRECT, PROVED

`paper.md` lines 9, 13–43, 272–274 and 284. I compared the definitions, quantifiers, sphere example and question with Saucedo and Tikhonov, [arXiv:2508.17938v1, pp. 2–5](https://arxiv.org/pdf/2508.17938#page=3). The [submission record](https://arxiv.org/abs/2508.17938) identifies the PDF as version 1.

Definition 1.1 uses nonzero finite nonnegative measures for the infimum, the same \(2\pi\) convention, powers and total mass denominator, and infinite cost for infinite Fourier norm. Continuity makes the essential supremum equal to the supremum. Theorem 1.2 gives radial existence. Theorem 1.4(4) includes the stated three-dimensional sphere example. Theorem 1.5 and Corollary 1.6 concern radial global extremizers. Below \((d-1)/2\) they allow the two alternatives described in the manuscript. The question in [Remark 1.7(iii), p. 5](https://arxiv.org/pdf/2508.17938#page=5) concerns the faster sphere decay just discussed there.

In every row \(\beta<(d-1)/2\). Along the asserted sequence the ratio of \(|\widehat\mu(\xi_n)|\) to the sphere rate is \(N(\mu)|\xi_n|^{(d-1)/2-\beta}\to\infty\). This disproves even the corresponding big-\(O\) bound. The assertion about the sign is stronger than absolute norm attainment and follows from the proof below. The example in the abstract is the included endpoint \(d=3,\alpha=1,\beta=1/2\).

## 2. Reduction, existence and variation — CORRECT, PROVED

**Lines 47–58.** Mass normalization leaves the cost invariant. Averaging over the orthogonal group preserves mass and moment and bounds the new Fourier modulus by the average of the old moduli at the same frequency radius. Averaging a test function first on each orbit yields the probability-sphere representation, including the origin. With \(t=2\pi|\xi|\), the norm is \((2\pi)^{-\beta}M\). Scaling radii by \(b\) sends \((M,m)\) to \((b^{-\beta}M,b^\alpha m)\). For finite cost, \(M>0\) by continuity at zero and \(0<m<\infty\), since zero moment forces the point mass at zero. Thus scaling to \(m=1\) gives norm \(Mm^{\beta/\alpha}\) in the \(t\) convention.

A scaled Gaussian makes the constrained infimum finite. The tail estimate \(P([L,\infty))\le L^{-\alpha}\) gives tightness. In a weak subsequential limit the moment bound survives by bounded continuous truncations, and each Fourier evaluation converges because \(K_d(tr)\) is bounded and continuous in \(r\). Taking the supremum gives lower semicontinuity. A minimizer with \(0<m<1\) could be expanded to moment one and smaller norm. This proves existence for the original infimum. Spherical slicing gives an integrable coordinate density even for \(d=2\). Riemann–Lebesgue and dominated convergence give \(F(t)\to P(\{0\})\), while finite \(M\) forces this limit to vanish.

**Lines 60–86.** Since \(|K|\le1\) and \(\rho\) is finite, Fubini applies. Nonnegativity of \(H\) permits extending the outer integral to all radii. Hence for every \(t>0\),
\[
 t^\beta\int_{tr\ge Z}|K(tr)|\,dP
 \le c t^\beta\int F(st)\,d\rho(s)
 \le cDM<M.
\]
The remaining contribution is nonnegative. Attainment of either sign therefore requires strictly positive inner contribution and rules out the negative sign. The cutoff includes \(tr=Z\) on the outer side. Since there is no atom at zero, \(P((0,Z/t))>0\) at every active \(t\).

If the active set \(A\) is bounded, continuity and \(t^\beta F(t)\to0\) at zero make it compact. For nonempty \(A\), exhaust \((0,Z/\max A)\) by compact intervals to obtain \(I\) of positive mass. For empty \(A\), exhaust \((0,\infty)\) instead.

**Lines 88–107.** The proposed split is a probability law for sufficiently small \(h>0\). Its moment factor on \(I\) is exactly
\[
 (1-h)b_h^\alpha+h\eta^\alpha=1-h\varepsilon.
\]
Also \(b'_0=(1-\eta^\alpha-\varepsilon)/\alpha\). Differentiating the split gives the expression on line 98. On \(A\times I\), \(0<tr<Z\). From \(K-zK'>1\) and \(K\le1\) we get \(zK'<0\), so for \(0<\alpha\le1\)
\[
 1-K(z)+zK'(z)/\alpha\le 1-K(z)+zK'(z)<0.
\]
This includes \(\alpha=1\). Compactness bounds \(tr\) away from both endpoints when \(A\ne\varnothing\). Uniform continuity first allows fixed positive \(\eta,\varepsilon\), then a common small \(h>0\) giving strict decrease at every active point. The new moment is \(m-\delta\), where \(\delta=h\varepsilon\int_I r^\alpha\,dP>0\).

**Lines 109–111.** Write \(f=t^\beta F_P\) and \(g=t^\beta(F_Q-F_P)\). The signed difference of radius laws is supported in some \([a,b]\subset(0,\infty)\) because the parameters have been fixed with \(\eta>0\). The bound
\[
 \sup_{r\in[a,b]}t^\beta|K(tr)|
 \le a^{-\beta}\sup_{v\ge at}v^\beta|K(v)|
\]
gives \(g\to0\) at infinity. It also vanishes at zero by boundedness of the kernels. If \(\|f+\lambda_n g\|_\infty\ge M+c_0\lambda_n\) for some \(c_0>0\) and \(\lambda_n\downarrow0\), choose points giving excess \(>c_0\lambda_n/2\). There \(|g|>c_0/2\), so a subsequence converges inside \((0,\infty)\), necessarily to a point of \(A\). This is impossible for empty \(A\). Otherwise \(f=M>0\) and \(g<0\) at that limit, so eventually the perturbed value stays positive and decreases. This contradicts the excess.

Consequently the ratio of the mixed cost to the original cost is at most
\[
 (1+o(\lambda))^\alpha(1-\lambda\delta/m)^\beta
 =1-\lambda\beta\delta/m+o(\lambda)<1
\]
for small positive \(\lambda\). Thus \(A\) is unbounded. Taking active \(t_n\to\infty\) proves the signed equality and the limsup after restoring the Fourier normalization. The inner mass estimate gives positive mass in every punctured ball, which excludes finite sums of concentric spherical measures.

## 3. Dimension three — CORRECT, PROVED

`paper.md` lines 113–137. Here \(K(z)=\sin z/z\). For \(0<z<\pi\), \(2\sin z/z>1+\cos z\) follows by dividing by \(1+\cos z\) and using \(\tan(z/2)>z/2\). Decay holds since \(\beta\le1/2<1\).

For the stated Lebesgue measure, \(D\le4/3\) and \(zH(z)=S(4z/9)\). Translating a lobe by \(\pi\) preserves \(|\sin v|\) and strictly increases the denominator almost everywhere. Thus the successive even-multiple minima increase, and on \([b,\infty)\), \(0<b\le\pi\), the minimum is \(\min(S(b),S(2\pi))\). Inserting the Laplace integral for \(1/v\) is justified by \(\int_0^{2\pi}|\sin v|/v\,dv<\infty\). Integrating in \(v\) gives
\[
 S(2\pi)=\int_0^\infty\frac{1-e^{-2\pi y}}{1+y^2}\,dy
 \ge\frac{\pi}{2}-\frac{1}{2\pi}>\frac43.
\]
For \(\pi\le z\le18/5\), the ratio \(|\sin z|/S(4z/9)\) is at most \((1/2)/(17/18)=9/17\). For \(z\ge18/5\) it is at most
\[
 \frac1{\min(8/5-(8/5)^3/18,\ \pi/2-1/(2\pi))}<\frac34.
\]
The maximum of these two constants works uniformly, giving \(cD<1\) even at \(\beta=1/2\).

## 4. Other dimensions — CORRECT, PROVED

**Lines 141–166, series and inner sign.** The coordinate square has beta parameters \(1/2,(d-1)/2\), giving the stated moment ratio. Substitution in the cosine series gives coefficients \(a_0=1\), \(a_{j+1}=-a_j/[(2j+2)(d+2j)]\) in powers of \(z^2\). This recurrence gives all three identities on lines 151–153 by coefficient comparison. The series and its derivatives converge locally uniformly.

For \(0<u\le2\), the tail after \(1-u/2\) is strictly positive. For the differentiated combination the absolute ratio from \(j\ge2\) is bounded by \((2j+1)/[(2j-1)(j+1)]<1\). The fourth-order negative term carries an extra factor \(d/(d+6)\le1\). Dropping that factor in the negative term gives the stated lower bound. The final quadratic has derivative at most \(A(-3/8+13/48)<0\). Substitution of \(u=2\) gives \((d^2+192)/(48(d+2)(d+4))>0\).

**Lines 170–208, outer bound.** Substitution of \(K=z^{-p}w\) gives the displayed equation. At \(Z\) the alternating series bounds are valid, including the equal magnitudes of the first two terms for \(U\). The recurrence gives \(K_{d+2}\ge K_d\) up to \(Z\) because \(K_{d+4}>0\) there. Integrating \(K_d'\le-zK_d/d\) gives \(U\le e^{-1}<3/8\).

For \(d\ge4\), \(q(Z)=(d+3)/(2d)>0\), \(q'\ge0\), and differentiation gives the decreasing energy on line 194. The upper bound for \(V\) is at most \(1/2\) precisely when \(d\ge4\), with equality in this estimate at \(d=4\). Thus \(2/9\le U<3/8\), \(0<V\le1/2\), and \(|U-2V|\le7/9\). The resulting bound is
\[
 2\left(\frac9{64}+\frac{49}{81\cdot7}\right)<\frac{49}{100}.
\]
For \(d=2\) the first derivative term vanishes and \(q'\le0\), so the second energy in the paper decreases. At \(Z=2\), \(2/9\le U<9/40\) and \(1/2\le V\le7/12\) imply \(|U/2-2V|\le19/18\). The required comparison follows by squaring the positive quantities,
\[
 2\left(\frac{17}{16}\frac{81}{1600}+\frac{361}{1296}\right)^2
 <(47/100)^2.
\]
Both estimates imply \(z^\beta K_d(z)\to0\) since \(\beta\le p/4<p\).

**Lines 212–247, averaging and endpoint costs.** Conditioning on \(Y\) gives the characteristic function of \(G_1\sqrt{Y/(3d)}\). Integrating over \(Y\) gives \(H=(1+z^2/(6d))^{-p/2}\). Independence gives the stated \(D\), finite since \(\beta<p,d\). Dividing the outer bound by \(H\) gives \(c=L(2/3)^{p/2}\).

Set \(\theta=\beta/p\). Log-convexity at \(1+(1-\theta)p/2\), followed by the gamma recurrence, gives the factor \(\Gamma(1+p/2)^{-\theta}/(1-\theta)\). For \(d\ge4\), radial integration gives \(\mathbb E|G|^{-2}=1/(d-2)\), and concavity of the power \(\beta/2\) gives the claimed Gaussian bound. For \(d=2\), \(|G|^2/2\) is exponential of mean one. Interpolation gives \(\Gamma(1-\beta/2)\le\pi^{\beta/2}\) and \(\Gamma(5/4)\ge(\pi/4)^{3/4}\). In the squared cost the latter contributes \((4/\pi)^{3\beta}\), yielding the stated base \(192/\pi^2\).

The upper bounds increase with \(\beta\). At the endpoints the eighth powers of the bound for \(cD\) in higher dimensions and for \((cD)^2\) in dimension two are respectively
\[
 (49/100)^4(2/3)^4(4/3)^8\,8<1,\qquad
 (47/100)^8(2/3)^4(4/3)^{16}\frac{192}{(31/10)^2}<1.
\]
The dodecagon comparison reduces to \((2-(31/60)^2)^2>3\) with positive base. These strict inequalities cover all dimensions and the full continuous parameter ranges.

## 5. Examples and checks

**CORRECT — COMPUTED, lines 251–258.** My independent program `audit.py` used integer polynomial sums. For \(n=20000,\ t=i/n\), and weights \((a,b)=(100,0),(99,1)\), I used
\[
 T_k(i)=\sum_{j=0}^k
 \frac{(-1)^j(a\,10^{2j}+b)i^{2j}}
 {100(10n)^{2j}(2j+1)!}.
\]
The alternating tail gives \(T_{13}\le F\le T_{14}\) for \(0\le t\le4\). I cleared denominators with \(100(10n)^{28}29!\), compared squared weighted endpoints at every integer \(5000\le i\le80000\), and compared the winning positive lower bound with every competing upper bound. Squaring or taking fourth powers also certifies the displayed rounding of the scores.

| Law | Winning index | \(t\) | Grid \(M\) | Grid \(J_1\) | Grid \(J_2\) | Rejections |
|---|---:|---:|---:|---:|---:|---:|
| \(\delta_1\) | 23311 | 1.16555 | 0.851241067 | 0.851241067 | 0.851241067 | 435 |
| \(0.99\delta_1+0.01\delta_{1/10}\) | 23444 | 1.17220 | 0.853515559 | 0.849666058 | 0.851395220 | 269 |

The supplied recurrence also encloses the two Taylor sums. Starting with zero omits term 12, and starting with one includes it. Each decreasing affine map interchanges the endpoints, and the ceiling and floor in `shells.py` round outwards. The grid locations in the table refer to the discrete scan.

**CORRECT — PROVED, lines 260–266.** For both laws \(|F|\le1\) and \(|F'|\le\int_0^1v\,dv=1/2\). Thus the derivative of \(\sqrt t F(t)\) is bounded by \((t^{-1/2}+t^{1/2})/2\le 5/4\) on \([1/4,4]\). The paper's bound of 2 suffices for the stated \(0.00005\) correction. The tails are at most \(1/2\) and \(1.09/2\). Combining the grid enclosures with these estimates gives
\[
 0.85120<M_0<0.85131,\qquad 0.85350<M_1<0.85359.
\]
For the split law \(m_1=0.991\) and \(m_2=0.9901\), where subscripts here denote moment orders. Clearing denominators gives
\[
 1000(85120)^2-991(85359)^2>0,\qquad
 9901(85350)^4-10000(85131)^4>0.
\]
Hence the norm increases, the first-moment score decreases, and the second-moment score increases. Dilation and mass invariance extend the first comparison to every single positive-radius sphere.

**CORRECT — COMPUTED, line 268 and release files.** I independently integrated the spherical cosine and its derivative using 256 midpoint nodes on \([0,\pi/2]\) with normalized weights proportional to \(\sin^{d-2}\theta\). For \(d=2,4,\ldots,32,64,128,1024\) and \(x=z/\sqrt d=j/100,\ 1\le j\le400\), both inner inequalities passed for \(x^2\le2\) and \(x^{2p}K_d^2<L^2\) passed outside. For \(d=3,\ z=j\pi/100,\ 1\le j\le1000\), midpoint integration with 1024 panels gave a largest sampled outer ratio of approximately \(0.70514337\). These are floating-point checks.

The exact weaker gamma substitution gives an eighth power exceeding one even using \(31/10\) for the lower comparison with \(\pi\). Also \(3/2-(3/2)^3/18=21/16<4/3\). The inner expression \(K-zK'-1\) equals \(-2\) at \(2\pi\) in dimension three. The limiting derivative at \(z=1,\alpha=2\) is \(1-\tfrac32\sin1+\tfrac12\cos1\approx0.00794468>0\), with positivity also following from \(\sin1\le1-1/6+1/120\) and \(\cos1\ge1-1/2+1/24-1/720\).

## What failed

**PROVED — The deliberately weakened bounds fail as reported.** The cubic estimate at \(3/2\) misses \(4/3\), the weaker gamma estimate loses the strict cost bound, and the two sign controls above reverse the desired inequalities. The proposed low grid upper bounds fail at the counts in the table. None of these estimates is used to establish the theorem.

The version-suffixed PDF URL was inaccessible through the web reader. I read the paper through the cited unversioned PDF and verified version 1 against the arXiv record.

## What I did not check

I did not audit the full proofs of the source paper, the journal text, or the search history in Section 6. I did not run `run_checks.sh` itself because it creates a temporary directory in the read-only release. I verified the manifest and ran the three programs sequentially with in-memory output comparison. I did not test other operating systems or Python versions, formally verify the proof, or establish results outside the stated ranges.
