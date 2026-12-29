# Referee report on *Dimension thresholds for the spherical cap comparison on products of spheres*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-384](../papers/spherical-cap-threshold/paper.md), version 1, in a separate session of the same kind of system as the author of the verified draft. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution of AMR-2026-384. OpenAI Codex then checked the argument and corrected the chordal expansion and wrote the proof, programs and text. Anthropic Claude commissioned the work. Another OpenAI Codex session checked the sources and overlap with earlier work and reviewed the revisions. The referee found a false Wallis ratio. The overlap reviewer checked the corrected recurrence, the integer scope and the three possible ceilings, including the four-factor case. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `3bdf90d5158d4064edcf8307e485e0eafd2e4b02b2303849be1ebe3f7de474b5`.

GAP

The mathematical results and the executable certificates pass review. **One formula in the written verification is wrong.** Section 6, `paper.md:288`, says to “descend by \(I_p=pI_{p-2}/(p+1)\).” The correct descent is \(I_{p-2}=pI_p/(p-1)\). The supplied program already uses the correct formula. I independently verified all 143 adjacent dimension pairs, both endpoints of the 58 finite windows, and all five strict error intervals. The repair requires a change to the text alone.

## Results

| Location in `paper.md` | Verdict | Status and finding |
|---|---|---|
| Abstract and §1, lines 7–47 | **CORRECT** | **PROVED.** The normalization and geometric implication agree with the source. The scope is the sufficient comparison test. |
| §2, lines 65–113 | **CORRECT** | **PROVED.** The shape, parameter inequalities, exact criterion, existence, continuity, strict increase and unboundedness hold for the stated real parameters. |
| §3, lines 115–182 | **CORRECT** | **PROVED** for real \(k\ge60\). **COMPUTED** with strict enclosures for every integer \(2\le k\le59\). Together these prove the strict window in Theorem 1. |
| §4, lines 184–230 and Theorem 1, lines 47–63 | **CORRECT** | **PROVED.** The correction, remainder order, inverse-log coefficients, limit \(7/5\) and leading integer asymptotic follow. |
| §5, lines 234–254 | **CORRECT** | **PROVED.** The common physical endpoint is sharp for (65). The common angular endpoint is zero. |
| §5, lines 256–262 | **CORRECT** | **PROVED.** The fixed-excess threshold and its asymptotic hold, including existence for arbitrarily small positive excess. |
| §5, lines 264–279 | **CORRECT** | **PROVED.** The specified chordal test is sufficient and has the stated threshold asymptotic. |
| §6, line 288, Wallis descent | **WRONG** | **PROVED.** At \(p=5/2\) the printed ratio is \(5/7\), whereas the actual ratio is \(3/5\). The repair is given below. |
| §6, lines 283–305, remaining bounds and implementation | **CORRECT** | **PROVED** for the enclosure arguments and **COMPUTED** for the finite signs. The executable uses the correct Wallis descent. |
| §6, lines 307–318 and supplied outputs | **CORRECT** | **COMPUTED.** I reproduced both outputs and independently checked the reported thresholds, roots, distance signs, correction intervals and rounded boundary comparisons. |
| Abstract, lines 9 and 45, and §7, line 326 | **CORRECT** | **OPEN** here. The optimal range for the product inequality itself, a general finite-precision equality decision and an explicit uniform asymptotic error constant remain outside the proved results. |

## 1. Source and scope — CORRECT, PROVED

I read the relevant parts of [Aubrun, Jenkinson and Szarek, arXiv:2406.13581v2, pp. 4–5 and 20–22](https://arxiv.org/pdf/2406.13581v2). Equations (9)–(11) give the cap normalization. Fact 14 and (62) give \(m=(n-1)k\), curvature \(n-2\) and \(r^2=(m-1)/(n-2)\). Equations (64)–(65) require
\[
m+1+\xi=nr^2,\qquad
\xi=\frac{2(k-1)(n-1)}{n-2}.
\]
Thus \(N=m-1\), \(x=t/r\), and the logarithm of the ratio under review is
\[
F(x)=\log\frac{T_N(x)}{I_N}+\frac{nN}{n-2}\frac{x^2}{2}.
\]
The normalized hemisphere complement is \(T_N(x)/(2I_N)\). A set of measure at least one half compares with a cap containing a hemisphere. This gives the claimed bound for \(t>0\), with zero comparison tail at and beyond \(r\pi/2\). At zero the paper explicitly sets \(A_0=A\).

The correction in line 45 is justified. By (11), the integral on p. 20 equals \(\tfrac12 q_{m+1}(x)e^{-(m+1)x^2/2}\). The equality immediately after that integral drops factors. The manuscript uses the integral consistently. [Source, p. 20](https://arxiv.org/pdf/2406.13581v2#page=20)

The questions after Theorem 16 concern the allowable dimensions and a common initial interval. The next paragraph discusses the possible slack in comparison. The abstract accurately limits the result to the test, and §5 explicitly identifies the chordal substitution it analyzes. The fixed-excess question is also present on p. 21. [Source, pp. 21–22](https://arxiv.org/pdf/2406.13581v2#page=21)

## 2. Shape, monotonicity and contact — CORRECT, PROVED

**Lines 65–84.** Put \(V=-N\log\cos x\), \(h=e^{-V}/T_N\) and \(W=h-V'\). The identity
\[
e^{-V(x)}=\int_x^{\pi/2}V'(u)e^{-V(u)}\,du
\]
and strict increase of \(V'\) give \(W>0\). Differentiation yields
\[
h'=hW,\qquad h''=hQ,\qquad Q=2W^2+V'W-V'',\qquad W'=Q-W^2.
\]
If \(Q=0\), then
\[
Q'=(4W+V')(-W^2)+V''W-V'''=-2W^3-V'''<0.
\]
For \(s=\pi/2-x\downarrow0\), the tail is \(s^{N+1}(1+O(s^2))/(N+1)\). Hence \(h=(N+1)/s+O(s)\), \(W=1/s+O(s)\) and \(Q=2/s^2+O(1)>0\). A zero would have a last zero before this positive neighborhood, contradicting its negative derivative. This argument also excludes a zero at the left endpoint.

For either \(g=x^2/2\) or \(g=1-\cos x\), \(F'=\alpha Ng'-h\) is strictly concave, negative at zero and tends to \(-\infty\) on the right. If positive somewhere, it has exactly two zeros. Only the larger can maximize \(F\) in the interior. If the derivative just touches zero, \(F\) still passes. Since \(F(0)=0\) and \(F(\pi/2)=-\infty\), the strict failure set is empty or one interval. An interior contact with \(F=0\) passes.

**Lines 86–109.** With \(c=\cos x,\ s=\sin x\), the change \(\cos u=cv\) gives
\[
\frac1h=c\int_0^1\frac{v^N}{\sqrt{1-c^2v^2}}\,dv
=\cot x\,\mathbb E\frac1{N+1+2J},
\quad
\Pr(J=j)=s\binom{2j}{j}(c^2/4)^j.
\]
The binomial series and its derivative give total mass one and \(2\mathbb EJ=\cot^2x\). For \(Z=(N+1+2J)^{-1}\),
\[
\partial_Nh=\tan x\,\frac{\mathbb EZ^2}{(\mathbb EZ)^2}>\tan x.
\]
Strictness follows because \(J\) has more than one possible value at every interior angle. Also \(N/h\) increases term by term, and the upper bound on \(Z\) and Jensen's inequality give
\[
(N+1)\tan x<h\le (N+1)\tan x+\cot x.
\]
Integration from zero proves the two normalized-tail monotonicities. At fixed excess the tilt adds \(x^2/2\) per unit of \(N\), less than \(-\log\cos x\). For products,
\[
F=\log(T_N/I_N)-N\log\cos x+
N(\log\cos x+g)+2\left(k+\frac{k-1}{n-2}\right)g.
\]
Each varying term decreases with \(n\) at fixed \(k>1\). At fixed \(n\), \(\alpha\) is constant and \(F/N\) strictly increases with \(k\). This last distinction matters at contact.

**Lines 111–113.** As \(n\downarrow2\), \(N\to k-1>0\) and the tilt diverges at every fixed interior angle. For large \(n\), put \(e=2/(n-2)\) and \(u=\sqrt N x\). A positive derivative requires \(x^2<3e\), since \(g'\le x\) and \(\tan x>x+x^3/3\). Thus a positive local maximum must have \(u^2<3Ne\), uniformly bounded at fixed \(k\). The scaled density converges in \(L^1\) to the half-normal by domination by \(e^{-u^2/2}\) before normalization. Its tilted limiting tail is strictly below one for \(u>0\), since
\[
\sqrt{2/\pi}\int_0^\infty e^{-uv-v^2/2}\,dv<1.
\]
Near zero, \(dF/du\le(1+e)u-1/(\sqrt N I_N)\) stays negative on a fixed short interval. Uniform tail convergence on the remaining compact interval proves eventual passage.

Locally in the parameters, \(F/g\to-\infty\) uniformly at both endpoints by the nonzero negative initial slope and vanishing right tail. Its interior maximum is continuous and strictly decreases in \(n\), by comparison at the maximizing point for the larger \(n\). At its zero, increasing \(k\) makes \(F/N\) positive at the contact angle. Bracketing the zero proves continuity and strict increase of \(d(k)\). Finally, at fixed \(n\) the hazard bounds give \(F/N\to\log\cos x+\alpha g(x)>0\) for some sufficiently small fixed \(x>0\). This proves unboundedness. The ceiling rule follows including the case of integral contact.

## 3. Strict window — CORRECT, PROVED with a COMPUTED finite part

**Lines 117–149.** The beta integral gives \(I_NI_{N+1}=\pi/(2N+2)\). Decrease of \(I_N\) gives the lower bound, and
\[
I_N^2<I_{N-1/2}I_{N+1/2}=\frac{\pi}{2N+1}
\]
gives the upper one for \(N>-1/2\). At a stationary point \(h=\alpha Ng'\), which gives the exact formula used in line 126.

For \(P_\lambda(y)=\lambda f(y)-\tfrac12\log(y/3)\), the derivative has the sign of \(\lambda(y-y^2/3)-1\). The stated larger root maximizes \(P_\lambda\) on the indicated intervals. Differentiating at this root gives \(\Phi'=f(Y)\). In particular the defining equation has one solution for all \(k\ge2\). The derivative of \(H\) in line 132 follows from \(3/4-f(Y)=(3-Y)^2/12\). Integrating its bounds gives the quadratic bounds in lines 135–140, taking the larger root since \(\lambda_0>4/3\) and \(L\ge\log(6\pi)\).

For \(k\ge60\) these imply \(\lambda_0>4,\ B>56,\ y_0>2.7\). Direct expansion with \(n=B+C\) gives
\[
\Lambda=\lambda_0(1+(2-C)e/2)(1+e/2)-e^2.
\]
Its excess over \(\lambda_0\) is positive throughout \(0\le C\le7/5\). The bound on \(\lambda_0e\) follows from \(e\le2/(B-2)\) and \(\lambda_0<2L/3\). Differentiating \(L^2/(2k-2L/3)\) gives a negative derivative for \(L>2\), and the bound at 60 is below \(0.16\). Thus \(1/N=e^2/\Lambda<0.01e\).

**Lines 151–166.** The lower tangent polynomial follows by integrating \(1+\tan^2 x\) twice with successively improved lower bounds. The upper polynomial minus the sine bound after multiplication by the cosine lower bound has the factor
\[
x^5\left(\frac1{60}-\frac{x^2}{16}+\frac{5x^4}{864}-\frac{x^6}{4800}\right)>0
\quad(0<x\le0.36).
\]
The cosine lower bound is positive there. Integration gives the stated sixth-order bounds. The test point \(x^2=e y_0\) is within range because \(3e<0.12<0.36^2\).

At \(C=0\), \(1+1.5e<\Lambda/\lambda_0<1.061\). Using \(I_N<\sqrt{\pi/(2N)}\), the exact identity \(F=N(\log\cos x+\alpha g)-\log(hI_N)\) gives the lower estimate in lines 162–163. The positive contribution exceeds
\[
4e(1.5\cdot0.74-1.061\cdot27/40)>1.57e.
\]
The costs are bounded by \(\log(1+u)\le u\) as in line 166 and total less than \(1.44e\). This proves strict failure.

**Lines 168–182.** At \(C=7/5\), the hazard bound gives \(F'(\sqrt e)>0\), so the larger stationary point satisfies \(1<y<3\). The lower Wallis bound gives the stated \(D\), with \(D\ge e-e^2/2-1/(2N)>.97e\). For \(z=(1+1.2e)y\), the linear term in the comparison is
\[
0.8f(y)-y^3/45-1.2yf'(y)=-y(y-3)^2/45.
\]
The remaining upper bound is \(e^2(.15f(y)+.12y^2)\le1.1925e^2\). Since \(z>1\), using the maximum of \(P_{\lambda_0}\) there costs at most \(\tfrac12\log(1+1.2e)\le.6e\). Hence \(F<(1.2\cdot.16+.6-.97)e<0\). This proves strict passage at the upper endpoint, including \(k=60\).

**Lines 182 and 283–294, `certify.py:246–263,338–346`.** My independent calculation verified failure at \(B\) and strict interior passage at \(B+7/5\) for all 58 integers \(2\le k\le59\). For example, the approximate endpoint pairs were \((4.24847509,5.64847509)\) at \(k=2\) and \((56.39301435,57.79301435)\) at \(k=59\). The signs were tested using enclosures of the implicit endpoints. The numerical and analytic ranges meet without an omitted integer. The width statement is quantified over integer \(k\ge2\), with the analytic argument also covering real \(k\ge60\).

## 4. Asymptotics and abstract — CORRECT, PROVED

**Lines 184–200.** Write \(x^2=ey\). For \(1\le y\le3\), the quartic coefficients in \(\log\cos x+(1+e)g(x)\) are \(-1/12\) and \(-1/8\) at \(e=0\). This gives \(f_p\) for \(p=3,2\). At \(y=1\) the hazard divided by \(Nx\) is at most \(1+e/3+O(e^2+e/\Lambda)\), whereas the smaller of the two tilted slopes divided by \(Nx\) is \(1+5e/6+O(e^2)\). Thus the larger stationary point exists with \(1<y<3\). Throughout that interval,
\[
F=\Lambda f_p(y)-\tfrac12\log(\pi a y/2)+O(\Lambda e)
\]
because \(h/(Nx)=1+O(e)\) and \(1/N=e^2/\Lambda\). The leading expression is maximized there at \(Y_p\) for sufficiently large \(\Lambda\). The actual local maximum dominates the value at \(Y_p\), since \(F'(\sqrt e)>0\) and the shape lemma applies. This gives both bounds in line 197.

**Lines 202–222.** For bounded \(C\), \(\Lambda=\lambda_0(1+(3-C)e/2+O(e^2))\). The sixth-order term of \(\log\cos x\) is \(-x^6/45\). At the stationary point the log cost is
\[
\tfrac12\log(\pi k y)+\tfrac12\log A+\log(1+e)+O(1/N)
=\tfrac12\log(\pi k y)+5e/4+O(e^2).
\]
At \(y_0\), its upper bound has the same linear term since \(y_0/3+1/(\lambda_0 y_0)=1\). For sufficiently large \(k\), \(P''=-\lambda_0/6+1/(2y^2)\le-\lambda_0/12\) on \([1,3]\). The gain over \(y_0\) is bounded by the maximum over \(v\ge0\) of \(-\lambda_0v^2/24+O(\lambda_0 e)v\), hence \(O(\lambda_0e^2)\). This justifies the optimization error without assuming differentiability of a remainder.

At contact the window bounds \(C\), and the interior maximum is zero. Solving gives
\[
C=3-\frac{2}{f(y_0)}
\left(\frac{y_0^3}{45}+\frac54(y_0-y_0^2/3)\right)+O(e)
=\frac{-8y_0^2/15+7y_0-12}{6-y_0}+O(L/k).
\]
As \(y_0\to3\), this tends to \(7/5\). In particular no smaller constant works uniformly with this lower endpoint.

**Lines 222–230 and 9, 47–63.** Integrating \(H'\) gives \(z/12+z^2/36+5z^3/324+O(z^4)\). Substitution and inversion give
\[
\lambda_0=\frac{2L}3-\frac1{6L}-\frac1{12L^2}-\frac1{9L^3}+O(L^{-4}),
\quad
B=\frac{6k}{L}\left(1+\frac1{4L^2}+\frac1{8L^3}+\frac{11}{48L^4}+O(L^{-5})\right).
\]
Writing \(\delta=3-y_0\) gives \(\delta=3/(2L)+3/(4L^2)+9/(8L^3)+O(L^{-4})\). The rational correction expands as \(7/5-26\delta/15+2\delta^2/5-2\delta^3/15+O(\delta^4)\), giving the three stated inverse-log corrections. Taking a ceiling changes the real boundary by less than one. The open interval of length \(7/5\) leaves at most two possible ceilings, and the leading asymptotic in the abstract follows.

## 5. Related tests — CORRECT, PROVED

**Lines 234–254.** At fixed \(u>0\) in the common support, the ratio of the larger-\(N\) scaled density to the smaller one has positive log derivative because \(\tan v/v\) increases. The ratio tends to infinity at the smaller support endpoint and must start below one by normalization. The one crossing implies increasing tails. Gaussian domination gives the half-normal limit. With \(u=\sqrt{n-2}\,t\), multiplication by the tilt gives the upper bound
\[
e^{t^2}\sqrt{2/\pi}\int_0^\infty e^{-uv-v^2/2}\,dv.
\]
It decreases in \(u\), and for \(n=3,\ k\to\infty\) it is attained in the limit with \(u=t\). Its logarithm then has second derivative \(2+\mathop{\mathrm{Var}}\nolimits_t(v)>0\), initial derivative \(-\sqrt{2/\pi}\), and tends to infinity by restricting to \(0\le v\le1/t\). Thus there is exactly one positive crossing. For every \(t>b\) the limit exceeds one, so some finite \(k\) fails. For any positive angular endpoint, choose \(n=3\) and a sufficiently small fixed angle inside it with \(\log\cos x+3x^2/2>0\), then take \(k\) large.

**COMPUTED.** Directed evaluation of \(1-\mathop{\mathrm{erf}}\nolimits(t/\sqrt2)-e^{-3t^2/2}\) at the bisection points gave \(0.68847679950570<b<0.68847679950571\).

**Lines 256–262.** At \(d=2\), \(x=1.1\) gives a lower bound \((1-2.2/\pi)e^{1.21}>1\) even at zero excess, as follows from \(\pi>3.141\) and the exponential sum through degree six. For fixed \(a=2+\xi\), the compact scaled argument above applies with \(Ne=a\). Strict decrease in \(d\), strict increase in \(\xi\) at contact and continuity give the real threshold and its ceiling. For large \(a\), \(\Lambda=a^2/N\), \(e=\Lambda/a\). At \(\Lambda=L_\xi/2,L_\xi\) the leading local values are \(-L_\xi/8,+L_\xi/4\), respectively, up to \(O(1/L_\xi+L_\xi^2/a)\). At contact this yields \(\Lambda=2L_\xi/3+O(1/L_\xi)\). Substituting into \(d=2+a^2/\Lambda\) proves line 259.

**Lines 264–279.** The derivative of \(1-\cos\sqrt v\) is decreasing on \([0,\pi^2]\), with its continuous value at zero. Jensen's inequality gives the first chord bound. The second follows from \(r>\sqrt k\) and decrease of sinc on the relevant interval. The radius function \(2r\sin(s/(2r))\) increases for \(0\le s\le\pi\sqrt k\), so the open-enlargement inclusion holds, including the hemisphere cutoff. Squaring the chordal radius and multiplying by \(n/2\) gives \(nr^2(1-\cos x)\).

At \(n=3k/L_c,5k/L_c\), the leading local values have opposite signs from \(\Lambda/2-L_c/2\). Uniformly between them \(\Lambda=4k/n+O(L_c^2/k)\) and \(a=2k(1+O(L_c/k))\). Expanding at \(Y_2=2-1/\Lambda+O(\Lambda^{-2})\) gives \(\Phi_2=\Lambda/2+1/(8\Lambda)+O(\Lambda^{-2})\), so \(\Lambda=L_c-1/(4L_c)+O(L_c^{-2})\). Inversion gives line 276. The threshold concerns the specified sufficient conversion, as the text states.

## 6. Finite verification and independent examples

### WRONG — PROVED. Wallis recurrence in line 288

The exact offending text is “descend by \(I_p=pI_{p-2}/(p+1)\).” For \(p>1\), integrate \(\cos^{p-1}u\,d(\sin u)\). The boundary term is zero, giving
\[
I_p=(p-1)\int_0^{\pi/2}\cos^{p-2}u\sin^2u\,du
=(p-1)(I_{p-2}-I_p).
\]
Therefore
\[
\boxed{I_p=\frac{p-1}{p}I_{p-2},\qquad I_{p-2}=\frac{p}{p-1}I_p.}
\]
For a nonintegral example, \(I_{5/2}=\tfrac35 I_{1/2}\), while the printed formula gives \(\tfrac57 I_{1/2}\). Since \(I_{1/2}>0\), these differ strictly.

Replace the quoted phrase with “descend by \(I_{p-2}=pI_p/(p-1)\), decreasing \(p\) by two per step.” In `programs/certify.py:105–131`, the integral loop multiplies by \((j-1)/j\), and the nonintegral descent multiplies by the interval bounds for \(M/(M-1)\) in the correct order, since this factor decreases with \(M>1\). No certificate needs regeneration for this correction.

### CORRECT — PROVED. Remaining enclosure logic

**Lines 287–305, `certify.py:12–158,195–305`.** I checked the endpoint arithmetic, including negative products, positive interval reciprocals, integer square roots and the tests used after floating-point angle selection. The signs in `base` compare \(\exp(2\lambda f(Y))\) with \(\pi kY\), exactly the desired equation. The initial signs and all 110 refinements are checked.

Integration by parts gives
\[
(p+2)T_{p+2}=(p+1)T_p-\cos^{p+1}x\sin x.
\]
This proves the displayed recursion for \(R_p\) in line 290, including its denominator \(p+1\). The starting bound \(R_p\le\pi/2-x<2\) follows by monotonicity of the density. For \(N>1000\), the beta moments and binomial remainder in line 296 are valid since the omitted coefficients are positive with total at most one and \(0\le V\le1\). Differentiating \(\cos^{N+2j+1}u/\sin^{2j+1}u\) gives the recursion in lines 301–302. Positivity bounds the remainder between successive partial sums, regardless of whether the terms decrease.

The first omitted arctangent term is at most \(5^{-111}/111<10^{-65}\). The trigonometric and exponential remainder bounds on line 293 cover the actual series degrees. The logarithm is evaluated only after checking \(0\le z<1\), and its omitted positive terms are bounded by a geometric series. Floating-point guesses cannot establish a sign by themselves.

If \(F'(a)>0>F'(b)\), strict concavity puts the larger root in the bracket. Decrease of \(T_N\) and \(g'\le b\) give \(F(x)\le F(a)+\alpha Nb(b-a)\) throughout it. A tangent upper bound on \(F'\) negative at both ends is negative throughout. The large-parameter routine also preserves the bracket when an intermediate slope sign is unresolved. Its lower test evaluates an actual angle and its upper test covers the full surviving bracket.

### CORRECT — COMPUTED. Independent verification from the integrals

I wrote `independent.py` and `endpoints.py` in the assigned scratch folder. I used 200-bit MPFR arithmetic through `gmpy2` with downward and upward rounding. The saved integer tables supplied candidates. I checked both dimensions of every pair independently. The normalizer came from the log-gamma beta formula. For the tails I used \(p=(N+1)/2,\ c=\cos x,\ s=\sin x\) and the substitution \(v=(\cos u/c)^2\), giving
\[
R_N=\frac c2\int_0^1 v^{p-1}(1-c^2v)^{-1/2}\,dv.
\]
For \(N<20000\) I summed
\[
\frac c2\sum_{i=0}^J\frac{a_i c^{2i}}{p+i},\qquad
a_0=1,\qquad a_i=a_{i-1}\frac{2i-1}{2i}.
\]
The omitted sum before multiplying by \(c/2\) is bounded by \(a_J c^{2J}/((p+J)(1-c^2))\), by comparison with a geometric series. For larger \(N\), factoring out \(s\) leaves \((1+\cot^2 x(1-v))^{-1/2}\). Taylor's formula on the positive half-line bounds it between its odd and even consecutive partial sums, since each derivative has alternating sign and decreasing absolute value. Integrating against \(pv^{p-1}\) gives signed term ratios \(-(2i-1)\cot^2 x/(2(p+i))\). I used orders 30 and 31.

For a pass I used a different upper test. At an angle \(z\) with \(d=F'(z)>0\) and \(w=F''(z)<0\), concavity gives \(F'(z+t)\le d+wt\) for \(t\ge0\). The possible increase through the larger stationary point is at most \(-d^2/(2w)\). Thus \(F(z)-d^2/(2w)<0\) suffices. I also allowed the globally negative tangent test. A failure used \(F(z)>0\). To enclose \(B\), I bisected in \(y\in(3/2,3)\) using the sign of
\[
y-y^2/6-(y-y^2/3)\log(\pi k y)
\]
and took \(B=4k(y-y^2/3)\). All decisive signs separated.

| Test | Range checked | Adjacent pairs | Result |
|---|---:|---:|---|
| Geodesic product | \(2\le k\le100\) | 99 | All agree |
| Fixed excess | Integral \(1\le\xi\le20\) | 20 | All agree |
| Specified chordal product | \(2\le k\le25\) | 24 | All agree |
| Real window | Integer \(2\le k\le59\) | 58 endpoint pairs | Strict failure below and strict passage above at the stated endpoints |

In particular \(n_*(2),n_*(3),n_*(4),n_*(100)\) are \(5,7,8,90\), and \(n_*(20)=n_*(21)=25\). The first five fixed-excess thresholds are \(4,6,9,13,17\). The first five chordal thresholds are \(4,6,6,7,8\). These checks also give the four opposite outcomes required by the negative controls in line 294.

For the error \(D_k\) in lines 307–314, each entry below means \(j/10^8<D_k<(j+1)/10^8\). I tested both endpoints directly.

| \(k\) | \(j\) | Real geodesic boundary rounded to six decimals |
|---:|---:|---:|
| 100 | 174975 | 89.130470 |
| 1,000 | 47569 | 658.857430 |
| 10,000 | 7933 | 5250.155390 |
| 100,000 | 1118 | 43677.712444 |
| 1,000,000 | 144 | 374001.797277 |

The independent tests at the half-unit rounding endpoints also confirmed the displayed chordal values \(L_c^2(d_{\rm ch}L_c/(4k)-1)\) of \(0.313240,0.260470,0.256796,0.255417\) for \(k=10^4,10^6,10^8,10^{10}\), respectively.

**Line 316.** For \(k=2\), I obtained the following sign brackets. The first bracket has signs \(-,+\), the second \(+,-\). The shape lemma excludes further positive roots.

| \(n\) | First crossing | Second crossing | Printed \(t\) | \(F(t/r)\), approximately |
|---:|---:|---:|---:|---:|
| 3 | \((0.475945,0.475955)\) | \((1.451035,1.451045)\) | 0.82437 | \(-7.526\times10^{-7}\) |
| 4 | \((0.715555,0.715565)\) | \((1.199515,1.199525)\) | 1.1314 | \(-7.677\times10^{-7}\) |

Refinement gave outer roots approximately \(1.45104157735002\) and \(1.19952473543245\). In particular the source's \(1.45105\) is an outward approximation. At \(1.19952\) for \(n=4\), \(F\) is still positive, about \(1.75237\times10^{-5}\). This illustrates the need to distinguish rounded roots from safe interval endpoints. The manuscript makes the nearest-decimal claim and separately tests the two small physical distances, which both pass. [Source, p. 21](https://arxiv.org/pdf/2406.13581v2#page=21)

**Reproduction, lines 283–318.** All seven SHA-256 entries matched. I ran the two supplied Python entry points sequentially with bytecode generation disabled and captured their output in memory. All 32 lines of `certificates.txt` and all 14 lines of `quadrature.txt` matched exactly. I also checked whether `quadrature.py:44–67` returned its fallback value \(-1\) on any of the 286 adjacent evaluations. It did so on none. Its floating-point diagnostics are consistent with the independent signs.

## What failed

- **WRONG — PROVED.** The recurrence quoted from `paper.md:288` fails already at \(p=5/2\). The derivation and replacement above repair the written audit instructions. The executable and independent computations agree.
- **COMPUTED.** The sandbox denied the requested `nice` priority adjustment. The short, sequential Python runs still executed and returned their results. The PDF screenshot tool also failed. I used the accessible text of the cited arXiv v2 PDF for the source comparison.

## What I did not check

- I did not execute `run_checks.sh` as a shell wrapper because it creates temporary files inside the read-only release. I checked its listed hashes, program executions and output comparisons separately.
- I did not independently prove the external Riemannian comparison theorem, compare the published chapter, audit the search history in §7, or formally verify the arithmetic libraries.
- **OPEN.** I did not determine the optimal product isoperimetric profile, the best possible chordal conversion, or a universal finite-precision procedure for equality at contact. The manuscript’s conclusions concern the stated comparison tests.
