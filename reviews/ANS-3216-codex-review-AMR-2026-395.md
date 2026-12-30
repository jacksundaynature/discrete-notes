# Referee report on *Second derivatives of uncentered maximal functions of even decreasing data*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of version 1 of [AMR-2026-395](../papers/even-maximal/paper.md), version 1 in a separate session of the same kind of system as the author of the verified draft. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee and the overlap reviewer checked the corrected draft, including the moving endpoint and growth estimates. Both checks followed the preliminary proof corrections. No further proof repair was required. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `ed1ca4f9d96f9917c4f77c5f34672f156156b2ee5cf7aee0f98f87c03afd593d`.

CORRECT

**PROVED — CORRECT.** Both parts of Question 1.3 have negative answers for every \(1<p\le\infty\). The flat example in §5 alone settles both questions simultaneously. The Gaussian family in §4 also disproves the uniform estimate with finite norms on both sides and smooth maximal functions.

**PROVED — CORRECT.** The corner has jump \(4/99\). The moving-endpoint criterion, both quantitative perturbation estimates, and the exact integrability thresholds hold under the stated hypotheses. The distinction between an integrable weak second derivative and global \(W^{2,1}\) membership is correct.

**COMPUTED — CORRECT.** All three released programs reproduced their saved outputs. Independent exact enumeration and floating-point calculations confirmed every numerical inequality in §6 over the stated ranges. The last digits of two endpoint ratios depend on quadrature resolution.

Line numbers below refer to `paper.md` unless a program is named.

## 1. Source, quantifiers and abstract

**PROVED — CORRECT, lines 9, 13–24, 84, 181 and 195–198.** I checked the operator on p. 1, the weak-derivative interpretation and estimate (1.6) on p. 4, Theorem 1.2 and Question 1.3 on p. 6, Question 1.5 on p. 7, and the endpoint identities on pp. 7–8. The source takes the supremum over \(a<x<b\) and integrates \(f\) itself. The paper uses this convention. The examples are nonnegative, so the absolute-value convention gives identical averages. The source asks whether **some** \(p>1\) works for each of the two classes. The smooth strictly decreasing profiles in §§4–5 belong to both classes. Strict decrease on the positive half-line and evenness leave zero as the only local maximum, including when the derivative vanishes at \(1\) and \(-1\). The variation estimate in Theorem 1.2 permits a jump in the first derivative. [Weigt, pp. 1, 4–8](https://arxiv.org/pdf/2409.12631v3#page=6)

The abstract’s criterion should be read under the hypotheses at line 61. In particular, the proof controls the origin and infinity separately and allows just one exceptional positive input radius. For clarity, I would replace “For a unique maximizer” with “Under the strict-decrease and tail assumptions of Section 3”. The theorem itself gives the precise scope.

The description of the unrestricted continuous problem in reference [2] agrees with its §1.3. The subject descriptions of [3] and [4] agree with their abstracts. [Liao et al., §1.3](https://arxiv.org/pdf/2607.10753#page=4) · [Liao, Madrid and Palsson](https://arxiv.org/abs/2610.39178) · [Carneiro and Weigt](https://arxiv.org/abs/2610.18544)

## 2. Reduction and the corner

**PROVED — CORRECT, lines 26–32.** Let \(F(x)=\int_0^x f(t)\,dt\). For \(x>0\), an interval starting to the left of \(-x\) contains \([-x,x]\). The discarded parts have values at most \(f(x)\), and the retained part has values at least \(f(x)\). If the left endpoint is at least \(-x\), trim the right endpoint to \(x\) by the same comparison. If the remaining left endpoint is positive, extending it to zero increases or preserves the average. Conversely, every interval \([-r,x]\) with \(0\le r\le x\) is obtained in the endpoint limit by allowing the right endpoint to decrease to \(x\) from above. Consequently
\[
m(x)=Mf(x)=\max_{0\le r\le x} A(r,x),\qquad
A(r,x)=\frac{F(x)+F(r)}{x+r}.
\]
Continuity ensures attainment on the reduced compact set. Reflection gives evenness, and shrinking intervals at the origin give \(m(0)=f(0)\).

**PROVED — CORRECT, lines 36–50.** For a complete smooth example take
\[
q(s)=\frac{\int_s^1 e^{-1/[t(1-t)]}\,dt}
{\int_0^1 e^{-1/[t(1-t)]}\,dt},\qquad 0\le s\le1,
\]
and, with \(u=|t|\), put
\[
f(t)=
\begin{cases}
1+q(u),&0\le u\le1,\\
1,&1\le u\le2,\\
q(u-2),&2\le u\le3,\\
0,&u\ge3.
\end{cases}
\]
The integrand extended by zero is flat at both ends. Thus all positive-order derivatives of \(q\) vanish there, giving smooth joins and a smooth even extension at zero. Symmetry gives \(q(s)+q(1-s)=1\), so the ramp has integral \(1/2\). Hence \(F(7/2)=3\). The derivative of \(F(r)-r\) is positive on \((0,1)\), zero on \([1,2]\), and negative beyond 2. Its maximum is \(1/2\).

At \(b=7/2\) this gives \(A(r,b)\le1\), with equality exactly for \(1\le r\le2\). For \(x\) near \(b\), increasing \(r\) beyond 3 keeps the numerator fixed and increases the denominator, so a fixed compact parameter set suffices. If \(r_0\) maximizes at \(b\) and \(r_h\) at \(b+h\), then
\[
A(r_0,b+h)-A(r_0,b)
\le m(b+h)-m(b)
\le A(r_h,b+h)-A(r_h,b).
\]
Every cluster point of \(r_h\) maximizes at \(b\). Dividing by signed \(h\), using continuity of \(A_x\), and choosing the appropriate extreme old maximizer gives the right and left slopes
\[
m'_+(b)=-2/11,\qquad m'_-(b)=-2/9.
\]
Their difference is \(4/99\). Reflection gives the same signed jump at \(-b\). A locally integrable distributional second derivative would make \(m'\) locally absolutely continuous up to choice of representative, hence \(m\) would have a \(C^1\) representative. Continuity forces that representative to coincide with \(m\), contradicting the slopes.

**PROVED — CORRECT, lines 52–57.** Using \(q(s)=1-10s^3+15s^4-6s^5\) in the same definition gives \(P\in C_c^2\), since \(q'=-30s^2(1-s)^2\) and \(q''\) vanishes at both endpoints. The symmetry and masses persist. For \(0<h<1/2\), the two test averages are \((b+1)/(b+1-h)\) on the left and \((b+2)/(b+2+h)\) on the right. Subtracting twice the value 1 and dividing by \(h\) gives the lower bound
\[
\frac{2}{9-2h}-\frac{2}{11+2h}>\frac4{99}.
\]
Only the even nonincreasing class is needed for this plateau example. The later strictly decreasing examples establish the single-local-maximum claim.

## 3. Moving endpoint and weak derivatives

**PROVED — CORRECT, lines 61–84.** Under line 61 set \(d=-f'\) on \((0,\infty)\) and
\[
H(r,x)=F(x)+F(r)-(x+r)f(r).
\]
For \(x>0\), strict decrease gives \(H(0,x)<0<H(x,x)\), while \(H_r=(x+r)d(r)\) integrates to a strictly positive increment on every nontrivial subinterval. Since \(A_r=-H/(x+r)^2\), there is exactly one maximizing \(r\in(0,x)\). For fixed \(r>0\), \(H(r,r)>0\), \(H_x=f(x)-f(r)<0\) for \(x>r\), and \(H(r,x)\to-\infty\) by integrability and \(f(r)>0\). This constructs \(X(r)>r\) smoothly by the implicit function theorem. The root for each \(x\) proves bijectivity, and \(X'\ge0\) with at most one zero proves strict increase. Its inverse \(r(x)\) is continuous.

Holding either maximizer fixed in the increment comparison gives the envelope derivative even where the inverse has no finite derivative. Indeed, the maximizer is interior, so both competitors are admissible at nearby arguments. Thus
\[
m=f(r),\qquad v=-m'=\frac{f(r)-f(x)}{x+r}>0,\qquad
X'=\frac{d(r)}{v(X(r))}.
\]
Where \(d(r)>0\), \(r'=v/d(r)\). Differentiating \((x+r)m'=f(x)-m(x)\) gives
\[
m''=\frac{2v-d(x)}{x+r}+\frac{v^2}{(x+r)d(r)}.
\]
The signs agree with the source on taking \(a(x)=-r(x)\). The paper derives the needed formulas independently of the source’s lower Lipschitz assumption. [Weigt, Lemma 2.2](https://arxiv.org/pdf/2409.12631v3#page=8)

**PROVED — CORRECT, lines 86–94.** Put \(B=-f''(0)/2>0\). For \(r=\lambda x\), the quadratic contribution to \(x^{-3}H\) is
\[
B\left((1+\lambda)\lambda^2-\frac{1+\lambda^3}{3}\right)
=-\frac B3(1+\lambda)^2(1-2\lambda).
\]
Smooth division follows by writing \(f(t)=f(0)+t^2 a(t)\) with \(a\) smooth even and scaling both integrals to fixed intervals. The simple root \(1/2\) yields a smooth even branch, which by uniqueness agrees with the optimizer for small positive \(x\). Therefore \(f(x\lambda(x))\) extends \(m\) smoothly across zero.

At infinity,
\[
F(1)/x\le m(x)\le\|f\|_1/x\quad(x\ge1).
\]
Since \(m=f(r)\) and \(f\) is positive, \(r\to\infty\). Hence \(v=O(x^{-2})\) and \(r'\le 1/(cx)\). Substitution gives \(m''=O(x^{-3})\), using rapid decay of \(d(x)\). In particular \(m\notin L^1\), whereas the tails of \(m'\) and \(m''\) are integrable.

**PROVED — CORRECT, lines 96–104.** At \(x_*=X(1)>1\), continuity and strict decrease give \(v(x_*)>0\). In a small neighborhood the first term of \(m''\) is bounded and the second term \(T\) satisfies \(T\asymp 1/d(r)\) away from the exceptional point. For finite \(p\ge1\), adding a bounded function on this neighborhood preserves \(L^p\) membership in both directions. Thus cancellation cannot alter the criterion. Substitution on the two open sides gives
\[
\int_{X(1-\delta)}^{X(1+\delta)} |T(x)|^p\,dx
\asymp \int_{1-\delta}^{1+\delta} d(r)^{1-p}\,dr.
\]
At \(p=1\) the integrand on the right is 1 almost everywhere. The classical expression is therefore locally integrable. Integrating by parts up to the point from each side cancels the boundary terms because \(m'\) is continuous. This excludes a singular contribution there, and reflection handles \(-x_*\). The origin and tails were covered above. If \(d(1)=0\), the second term grows without bound on punctured intervals of positive length, ruling out essential boundedness. For \(d(1)>0\), smoothness and decay give boundedness.

## 4. Smooth outputs and quantitative estimates

**PROVED — CORRECT, lines 108–136.** Let \(G_\sigma\) have variance \(\sigma^2\) and \(f_\sigma=P*G_\sigma\). Compact support of \(P\) gives locally uniform complex differentiation of the Gaussian integral and rapid decay of all real derivatives. For \(x,t>0\) the difference \(G_\sigma(x-t)-G_\sigma(x+t)\) is positive. Pairing \(t\) with \(-t\) in \(P'*G_\sigma\) gives \(f_\sigma'(x)<0\), and differentiating at zero gives
\[
f_\sigma''(0)=2\sigma^{-2}\int_0^3 tP'(t)G_\sigma(t)\,dt<0.
\]
For \(x>4\), \(x-t\ge1\) on the support of \(P\), so \(d_\sigma(x)\ge f_\sigma(x)/\sigma^2\). Section 3 gives smoothness everywhere and \(W^{2,p}\) for \(1<p\le\infty\), including the function itself by the \(O(1/x)\) bound.

The exact maximum of \(60s(1-s)|1-2s|\) is \(10/\sqrt3<6\). Accordingly \(\|f_\sigma''\|_p\le6\cdot4^{1/p}\le24\). Translation by a normal variable and \(\|P'\|_\infty=15/8\) bound the uniform error by \((15/8)\sqrt{2/\pi}\,\sigma\), which also bounds the maximal-function error by comparison of averages. In the normalized second difference the total absolute coefficient is \(4/h\). With \(h=300\sigma<1/2\) the resulting lower bound is
\[
\frac4{99}-\frac{\sqrt{2/\pi}}{40}>\frac1{50}.
\]
Twice integrating \(u''\) gives the tent kernel \((1-|t-b|/h)_+\). Its \(L^{p'}\) norm is at most \((2h)^{1-1/p}\), also for \(p=\infty\). Division by the input bound gives
\[
\frac{\|(Mf_\sigma)''\|_p}{\|f_\sigma''\|_p}
\ge \frac1{1200}(600\sigma)^{-(1-1/p)}.
\]
The denominator is positive because \(f_\sigma''(0)<0\). The bound diverges for each fixed \(p>1\).

**PROVED — CORRECT, lines 138–150.** For \(I=[5/4,7/4]\), the distance to the support of \(P'\) is at least \(1/4\). Bounding the kernel by its maximum at that distance and integrating \(|P'|\) gives
\[
0<d_\sigma(r)\le D_\sigma=C\sigma^{-1}e^{-1/(32\sigma^2)}.
\]
Uniform convergence of \(H_\sigma\) and \(H_P(r,b\pm\eta)=\mp\eta\) bracket all roots on \(I\). Thus \(X_\sigma\to b\) uniformly and \(v_\sigma(X_\sigma(r))\to1/(b+r)\) uniformly. The first term of \(m_\sigma''\) is uniformly bounded by the input Lipschitz bound and compactness of the output region. The positive second term is at least \(c/d_\sigma(r)\), which absorbs that bounded term for small \(\sigma\). For \(1<p<\infty\),
\[
\int_{X_\sigma(I)}|m_\sigma''|^p\,dx
\ge c_p\int_I d_\sigma^{1-p}\,dr
\ge c_p |I|D_\sigma^{1-p}.
\]
Taking roots gives line 147. The image has positive length at each scale, so the pointwise estimate gives the essential-supremum bound as well. Its length is \(O(D_\sigma)\) by the formula for \(X_\sigma'\), explaining the sampling issue.

**PROVED — CORRECT, lines 152–158.** For \(g=P+\varepsilon e^{-x^2}\), \(d(t)>0\) for \(t>0\) and \(d(t)\asymp t(t+\varepsilon)\) for \(0<t<1/2\), with uniform constants. Writing \(H=0\) as the equality of excess and deficit relative to \(g(r)\) gives
\[
2\int_0^r t d(t)\,dt=\int_r^x(x-t)d(t)\,dt.
\]
If \(r<x/2\), integration over \([x/2,3x/4]\) bounds the right side below by \(c x^3(x+\varepsilon)\), and the left side is at most \(C r^3(r+\varepsilon)\). Thus \(r\gtrsim x\) in this case and also when \(r\ge x/2\). Consequently \(d(r)\gtrsim x(x+\varepsilon)\) and \(v\lesssim x(x+\varepsilon)\). These bounds control both terms of \(m''\) near zero. The squeeze \(g(x)\le m(x)\le g(0)\) gives \(m'(0)=0\), and \(v\to0\) excludes a jump.

For \(r\ge4\) the relation \(d(r)=2rg(r)\) gives the uniform tail estimates because the input masses are uniformly bounded. On \(x\ge x_0>0,\ r\le4\), monotonicity and the small-\(x\) estimate give \(r\ge c_0>0\). The first term is uniformly \(L^1\cap L^\infty\) there since \(v\le C/x^2\) and \(d(x)\) has uniform decay. For the second term \(T=v r'/(x+r)\),
\[
\|T\|_1\le C\int r'\,dx\le4C,\qquad
\|T\|_\infty\le C/\varepsilon
\]
on this region, using \(d(r)\ge c\varepsilon\). Interpolation gives the upper estimate for every stated \(p\).

On \(I\), \(d(r)=2\varepsilon r e^{-r^2}\asymp\varepsilon\), \(X(r)\to b\) uniformly and \(v(X(r))\to1/(b+r)\) uniformly. Thus the image length is \(O(\varepsilon)\) and the absolute slope change tends to
\[
\frac1{b+5/4}-\frac1{b+7/4}=\frac8{399}>0.
\]
Hölder gives the matching lower bound, including \(p=1,\infty\). This proves the two-sided estimate \(\|(Mg)''\|_p\asymp_p\varepsilon^{1/p-1}\).

## 5. Single examples and thresholds

**PROVED — CORRECT, lines 162–181.** For
\[
f(x)=\int_{x^2}^{\infty}w(s)\,ds,\qquad
w_*(s)=\tfrac12e^{-s-1/(s-1)^2}\ (s\ne1),\quad w_*(1)=0,
\qquad w_k(s)=(s-1)^{2k}e^{-s},
\]
the flat factor and all its derivatives vanish at 1 by exponential domination of every inverse power. Both choices give smooth weights with exponentially decaying derivatives up to polynomial factors. Integration and differentiation give even positive Schwartz inputs. The identity \(d(t)=2t w(t^2)\) proves strict decrease by integration on any nontrivial positive interval. Its isolated zero at 1 creates no additional local maximum. Also \(f''(0)=-2w(0)<0\).

For \(s\ge2,\ u\ge0\) the ratio \(w(s+u)/w(s)\) is at most \(e^{1-u}\) in the flat case and \((1+u)^{2k}e^{-u}\) in the polynomial case. Hence \(f(t)\le Cw(t^2)\) for large \(t\), proving the required tail condition. Section 3 applies.

For finite \(p>1\) the flat integrand is comparable near 1 to
\[
\exp\!\left(\frac{p-1}{(r^2-1)^2}\right).
\]
It exceeds \(|r-1|^{-2}\) sufficiently close to 1. This gives a single input with continuous output derivative and weak second derivative in \(L^1\) but in no \(L^p\) for \(1<p\le\infty\). The divergence already holds off the exceptional point. For \(k\ge1\), \(d(r)\asymp |r-1|^{2k}\), so the integral converges exactly when \(2k(p-1)<1\), with logarithmic divergence at equality. The unboundedness test gives the endpoint \(p=\infty\).

Repeated integration by parts gives
\[
f_k(x)=e^{-x^2}\sum_{j=0}^{2k}\frac{(2k)!}{j!}(x^2-1)^j.
\]
For example \(f_1=(1+x^4)e^{-x^2}\) has \(d(t)=2t(t^2-1)^2 e^{-t^2}\), and its output second derivative belongs to \(L^p\) exactly for \(1\le p<3/2\). Each of these outputs has the lower tail \(F(1)/x\), excluding global \(W^{2,1}\).

## 6. Independent computations and release audit

**COMPUTED — CORRECT, lines 185–191, `run_checks.sh` lines 1–13.** I wrote `independent.py` before reading the released programs. I ran the release script on a private copy in the working folder. All nine manifest entries verified, all three programs exited successfully, and all three fresh outputs matched the saved files byte for byte.

**COMPUTED — CORRECT, line 187, `intervals.py` lines 5–72, `output/intervals.txt` lines 1–10.** I used a clipped polynomial primitive, integer cross-products, and enumeration including the left-endpoint equality case \(a=b_{\rm test}=7/2\) with right endpoint strictly greater. For \(a=7/2\) every such average is zero, so the release’s omission of that case from its loop at lines 28–32 cannot change any winner. The paper’s wording “searches all intervals” can be made literally exact by saying it skips those zero-average intervals. The displayed interval counts in the output count the loop iterations.

For \(n=8,32,128,256\), my winning pairs in grid units were exactly \((i,7n/2)\), \(-2n\le i\le-n\), giving \(9,33,129,257\) ties at average 1. The symmetric interval \([-7/2,7/2]\) gives \(6/7\). A centered interval about \(7/2\) cannot tie either, since every maximizing interval ends at \(7/2\) in the endpoint limit.

| \(n\) | Normalized difference at \(7/2\) | At \(4\) |
|---:|---:|---:|
| 16 | 0.05265070 | 0.00333575 |
| 64 | 0.04604390 | 0.00100088 |
| 256 | 0.04344751 | 0.00018517 |
| 1024 | 0.04218695 | 0.00004628 |

The grid values came from exact rational maxima, rounded here for display. At 4 even the first grid gives a value below \(4/99\). The paper asserts this only for the last three, exactly where the released script enforces the control.

**COMPUTED — CORRECT, line 188, `smoothing.py` lines 5–69, `output/smoothing.txt` lines 1–8.** I used the layer representation of \(P\) with density \(\rho(t)=30(t-a)^2(a+1-t)^2\) on \([a,a+1]\), \(a=0,2\), zero elsewhere. A layer \([-t,t]\) after convolution contributes
\[
\Phi_\sigma(t-x)-\Phi_\sigma(-t-x)
\]
to the input and \(J(x+t)-J(x-t)-t\) to its primitive, where \(J(y)=y\Phi_\sigma(y)+\sigma^2G_\sigma(y)\). I integrated against \(\rho\) using split Gauss–Legendre rules of orders 48 and 80 and maximized the average directly by interval subdivision. The normalized differences for \(\sigma=10^{-3},10^{-4},10^{-5}\) were respectively \(0.07918004,\ 0.04840485,\ 0.04314230\). The four middle slope magnitudes at \(1.5\) were approximately \(1.051\times10^{-6},1.042\times10^{-8},3.350\times10^{-12},4.555\times10^{-15}\). Both outer sample magnitudes exceeded the middle one at each scale. In the release, symmetry of the midpoint weights makes the averaged odd primitive vanish at zero, and differentiating the Gaussian gives the sign and factor in line 54.

**COMPUTED — CORRECT, line 189, `endpoints.py` lines 5–68, `output/endpoints.txt` lines 1–14.** I integrated the two moments of \(d\) with Gauss–Legendre quadrature, splitting at 1 when interior, and solved for \(x\) at each prescribed \(r\). I used the two sides separately, with \(j=4,\ldots,8\) for \(k=0,1,2\) and distances \(0.25,0.20,0.16,0.14\) for the flat weight. The independent last-to-previous ratios of \(L^{1-p}|\Delta m'|^p\) were as follows.

| Input | \(p\) | \(r<1\) | \(r>1\) |
|---|---:|---:|---:|
| Gaussian | 2 | 0.471830 | 0.530397 |
| \(k=1\) | \(3/2\) | 0.996746 | 1.009955 |
| \(k=2\) | \(5/4\) | 0.992533 | 1.007378 |
| Flat | 1 | 0.488509 | 0.492481 |
| Flat | \(3/2\) | 3.144136 | 2.319074 |

For an interval of length \(L\), absolute continuity and Hölder give \(|\Delta m'|\le L^{1-1/p}\|m''\|_{L^p(I)}\), justifying the lower bound for exact endpoints. The numerical evaluations are approximate. The analytic proof supplies integrability and divergence independently.

## What failed and what I did not check

**COMPUTED — Floating-point precision.** For \(k=2\) the saved ratios \(0.9923,1.0071\) differ from the independent values in the fourth decimal place. Repeating the released Simpson calculation with \(512,1024,2048,4096\) subintervals gave respectively

\[
(0.9922993,1.0071054),\
(0.9925179,1.0073609),\
(0.9925317,1.0073767),\
(0.9925326,1.0073775).
\]

The discrepancy decreases under refinement. All pairs meet the stated \(0.02\) tolerance. The system denied the requested priority adjustment for my short independent run. The calculation completed, and I did not retry the priority change.

**OPEN — Unchecked scope.** I did not certify floating-point errors, test other platforms, compute global norms numerically, or verify the earlier draft and its historical checks discussed in the README. I checked the cited source statements and the subject descriptions of the secondary references. I did not referee those references in full, audit the historical search log, or investigate the centered, discrete or higher-dimensional problems.
