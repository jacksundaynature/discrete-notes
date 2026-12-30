# Referee report on *A sharp reverse Hardy inequality from quadratic to power mean oscillation*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of version 1 of [AMR-2026-393](../papers/reverse-hardy-bmo/paper.md), version 1 in a separate session of the same kind of system as the author of the verified draft. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the endpoint comparison and all 1,819 quadratic jump tests. No further proof repair was required. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `9c240ae473d9de1337bdc5d8fb11c528bd01edabd094e399efd6d5c899fa19ea`.

CORRECT

**PROVED — CORRECT.** The sharp inequality \(N_p(Hf)\ge 2A_pN_2(f)\) holds for every \(1\le p<\infty\) under the hypotheses in `paper.md:21–34`. It implies Caldera’s Conjecture 2 for \(1<p\le2\) wherever the Hardy averages are finite. The quadratic estimate on the prescribed pair of intervals is correct, including the sharp constant and the uniqueness of the scale attaining it.

**COMPUTED — CORRECT.** I reproduced the release output and independently checked the profiles, all 1,819 fixed-scale inputs, all 28,308 nonconstant grid restrictions, and the 52 three-jump inputs at each of the five reported exponents. I also verified the \(p=3\) failure at the prescribed scale by rational bounds that apply to every maximizing \(B\).

**OPEN.** The paper leaves the same-exponent supremum inequality for \(p>2\) unresolved. The \(p=3\) example rules out the proposed fixed scale only.

## 1. Source, definitions and scope

**PROVED — CORRECT (`paper.md:9–34, 145`).** I read the cited version of Caldera’s paper. Section 5.2, page 14, centers at the arithmetic mean, takes the supremum over intervals in the positive half-line, and uses the quotient \(N_p(He_1)/N_p(e_1)\). The quantifiers and direction of Conjecture 2 agree with line 19. Theorem 4.2 is the ordinary mean oscillation result. Lemma 3.1 uses the one-jump Hardy profile and gives the same small-argument kernel formula at the endpoint. [Caldera, arXiv:2608.08093v1, §§1–3, Theorem 4.2 and §5.2](https://arxiv.org/pdf/2608.08093v1)

There is a domain qualification worth retaining prominently. Under the usual open-half-line meaning of \(L^p_{\mathrm{loc}}\), the source’s literal quantifier includes \(f(x)=1/x\). This is decreasing and belongs to \(L^p\) on every compact subinterval of \((0,\infty)\), but \(\int_0^x f=\infty\) for every \(x>0\). Thus the ordinary real-valued Hardy expression in the source is undefined on part of its stated class. Line 34 explicitly addresses this. For a real nonincreasing function the negative part is bounded on each \((0,T)\) by \((-f(T))_+\), so finiteness of the Hardy averages gives precisely the initial integrability needed here.

For completeness, let \(M=N_p(f)<\infty\), \(m_\varepsilon=f_{(\varepsilon,T)}\), and \(J=(T/2,T)\). For \(0<\varepsilon<T/2\), Hölder gives

\[
|m_\varepsilon-f_J|
\le \left(\frac1{|J|}\int_J|f-m_\varepsilon|^p\right)^{1/p}
\le 2^{1/p}M.
\]

Consequently \(\int_\varepsilon^T|f|^p\le 2^{p-1}T(M^p+|m_\varepsilon|^p)\) is uniformly bounded. Monotone convergence proves initial \(L^p\) integrability. More generally, if \(f\in L^1(0,T)\), the means converge and Fatou applied to the centered powers with the interval indicators gives

\[
\Omega_p(f;T)^p\le\liminf_{\varepsilon\downarrow0}
\Omega_p(f;(\varepsilon,T))^p.
\]

This justifies the extended seminorm convention and the equivalence of the two suprema. In particular, the paper covers the entire finite-\(N_p\) class in the source.

## 2. Initial intervals and sharpness

**PROVED — CORRECT (`paper.md:36–40`).** Take \(I=(a,d)\), \(a>0\), and assume \(f\) is integrable on initial intervals as in lines 21 and 34. On \(I\) the essential infimum \(l\) and supremum \(u\) are finite by monotonicity. For a nonconstant restriction, \(l<m=f_I<u\). The initial mean at \(d\) is at least \(m\). For \(T>d\),

\[
Hf(T)\le \frac{dHf(d)+(T-d)l}{T},
\]

which eventually lies below \(m\). Continuity gives \(T\ge d\) with \(Hf(T)=m\). The complement \(J=(0,T)\setminus I\) has positive measure, mean \(m\), and values almost everywhere in \((-\infty,l]\cup[u,\infty)\).

Let \(P\) be the secant of \(\phi(x)=|x-m|^p\) through \(l,u\). Convexity gives \(\phi\le P\) on \([l,u]\) and \(\phi\ge P\) on the two exterior rays. Hence

\[
\fint_I\phi(f)\le P(m)\le\fint_J\phi(f).
\]

The weighted average over the two parts proves the desired domination, including infinite moments and \(p=1\). Constant restrictions give zero. The same reduction applies to \(Hf\) when its initial means are finite, since \(Hf(x)=\int_0^1 f(rx)\,dr\) is nonincreasing. If its seminorm is finite, the preceding integrability argument supplies those means.

For an indicator with occupied fraction \(\theta\) the variance is \(\theta(1-\theta)\le1/4\). Probability-space norm comparison and the equal split at \(2a\) give \(N_p(e_a)=1/2\) for \(1\le p\le2\). For every finite \(p\), \(N_2(e_a)=1/2\) and \(N_p(He_a)=A_p\) by dilation. This proves sharpness of the cross-exponent constant once the inequality is proved. For \(1<p\le2\), \(N_p(f)\le N_2(f)\) and \(\alpha_p=2A_p\), proving the claimed implication and equality cases.

## 3. The one-jump functional and kernel

**PROVED — CORRECT (`paper.md:44–60`).** Write \(m_T=(1+\log T)/T\) for \(T\ge1\). Since \(0\le g\le1\),

\[
\Omega_p(g;T)\le m_T^{1/p}+m_T\longrightarrow0.
\]

The profile is continuous by rescaling to \((0,1)\) and using bounded convergence. It vanishes through \(T=1\) and is positive thereafter. Section 2 therefore gives a finite maximizer \(B>1\). No uniqueness is needed.

With the paper’s \(W,w\) and averages over \((0,B)\),

\[
\int_0^B wU
=\frac{\langle W(U-\langle U\rangle)\rangle}{A_p^p}
\le\frac{\Omega_p(U;B)}{A_p}.
\]

For \(p>1\) the normalized dual norm of \(W\) is \(A_p^{p-1}\). For \(p=1\) its absolute value is at most one. In both cases \(W(g-m)=|g-m|^p\), giving equality at \(g\). The inequality also makes sense for integrable \(U\) of infinite oscillation because \(w\) is bounded.

**PROVED — CORRECT (`paper.md:62–83`).** For integrable \(U\) and bounded \(w\) on a probability space, expanding the product gives

\[
\mathop{\mathrm{Cov}}\nolimits(w,U)
=\tfrac12\iint(w(x)-w(y))(U(x)-U(y))\,dP(x)dP(y).
\]

This proves the claimed nonnegativity for two decreasing functions. Testing the functional on \(g(y/z)\) gives \(0\le K(z)\le1\), with \(K(1)=1\). The zero at \(z=0\) and the vanishing for \(z\ge B\) follow directly.

At any \(0<z<B\), for increments smaller than \(z/2\) in absolute value, the difference quotient of \(\min(1,z/y)\) vanishes for \(y<z/2\) and is bounded by \(2/z\) elsewhere. Its only possible exceptional point in \(y\) is \(z\). Thus even the discontinuous sign weight gives

\[
K'(z)=\int_z^B w(y)\frac{dy}{y},\qquad
K(z)-zK'(z)=\int_0^z w(y)\,dy.
\]

The maximum gives \(K'(1)=0\). Since \(g\) is constant on \((0,1)\), the second identity forces \(w=1\) there. Monotonicity gives \(w\le1\) thereafter. Consequently \(K'(z)=-\log z\) below one and \(K'(z)\ge-\log z\) above one up to \(B\). Integration gives equality and the lower bound, respectively, with \(z(1-\log z)\). At \(B\) this forces \(B\ge e\), validating the continuation by zero. On \([1,e]\), \(z(1-\log z)\ge1-\log z\), and beyond \(e\) nonnegativity suffices. Thus for \(0<a\le d\),

\[
aK(d/a)+dK(a/d)
=a\bigl(K(d/a)+1+\log(d/a)\bigr)\ge2a .
\]

This covers equality of the locations, arbitrarily disparate locations, and the endpoint \(p=1\).

## 4. The global inequality

**PROVED — CORRECT (`paper.md:87–106`).** Assume \(L=N_p(Hf)/A_p<\infty\), since the infinite case is immediate. The function \(Hf\) is locally bounded away from zero on compact subintervals in the sense that its absolute value there is bounded, by continuity. Section 1 of this review then gives initial \(L^p\) integrability of \(Hf\).

Fix \(t,M>0\), set \(q=f(t^-)\), and put \(h_M=\min((f-q)_+,M)\). The left limit is finite by monotonicity on a neighborhood of \(t\). The scalar function \(x\mapsto x-\min((x-q)_+,M)\) is nondecreasing, so \(f-h_M\) and \(H(f-h_M)\) are nonincreasing. The latter is initially integrable since \(Hh_M\) is bounded. The covariance identity and the functional bound thus give

\[
L\ge\int_0^B w(y)Hh_M(sy)\,dy
=\int_E K(a(u)/s)\,du
\quad(s>0).
\]

Indeed \(a(u)=|\{h_M>u\}|\) is measurable and at most \(t\), and its positive values on \(0<u<M\) define \(E\). Each superlevel set agrees with an initial interval up to an endpoint. Layer integration followed by Hardy averaging gives the profile \(\min(1,a(u)/(sy))\). Boundedness on the finite \(u,y\) domains justifies the signed interchange.

Take \(s=a(v)>0\) on \(E\), weight by \(a(v)\), and symmetrize. With \(D=\int_E a(v)\,dv\),

\[
\begin{aligned}
LD
&\ge \tfrac12\int_{E^2}
\left[a(v)K\!\left(\frac{a(u)}{a(v)}\right)
+a(u)K\!\left(\frac{a(v)}{a(u)}\right)\right]du\,dv\\
&\ge\int_{E^2}\min(a(u),a(v))\,du\,dv
=\int_0^t h_M^2.
\end{aligned}
\]

The final equality follows by integrating the product of the two superlevel indicators. There is no division by a zero location. If \(D=0\), \(h_M=0\) almost everywhere. Otherwise, writing \(m_M=D/t\) gives

\[
2m_M\Omega_2(h_M;t)
\le m_M^2+\Omega_2(h_M;t)^2\le Lm_M.
\]

The means have a finite limit, and the second moments increase to that of \((f-q)_+\). The uniform bound just proved forces this limiting second moment to be finite whenever \(L<\infty\). On \((0,t)\) the limit equals \(f-q\) almost everywhere. Taking the supremum over \(t\) proves the theorem, including the case of infinite input seminorm. This argument also handles an unbounded positive singularity at zero and a negative tail.

## 5. The prescribed quadratic scale

**PROVED — CORRECT (`paper.md:110–125`).** The first and second integrals of \(g\) up to \(T>1\) are \(1+\log T\) and \(2-1/T\). Subtracting the squared mean and differentiating gives precisely lines 113–114. For \(F(u)=e^u-1-u-u^2\), \(F''(u)=e^u-2\) changes sign once on \(u>0\). Hence \(F'\) decreases from zero and then increases to infinity, crossing zero once on the positive axis. The same argument applied to \(F\) gives one positive root. Since \(1+\log 2+(\log 2)^2>2\), its exponential \(b\) exceeds two. The variance derivative has sign opposite to \(F(\log T)\). At the unique maximum,

\[
b^2 V(b)=2b-1-(1+\log b)^2=(\log b)^2 .
\]

Thus \(\alpha_2=2\log b/b\). With \(c=b/2\) and \(0<d\le1\), the squared difference multiplied by \(c/d\) equals the stated \(Q(d)\). Its derivative is \(((\log b)^2-\log^2(c/d))/c\). Since \(c/d>1\), this is negative for \(d<1/2\) and positive for \(d>1/2\). The minimum is zero by the maximizing profile at \(d=1/2\). For \(d>1\) the input is constant on \((0,1)\).

**PROVED — CORRECT (`paper.md:127–137`).** For \(0<a\le d\), the residual \(He_a-(a/d)He_d\) has the three pieces stated on line 135 and is nonincreasing. Its covariance with \(He_d\) is nonnegative. Also

\[
C_1(e_a,e_d)=
\begin{cases}
a(1-d),&d\le1,\\
0,&d>1.
\end{cases}
\]

This equals \((a/d)C_1(e_d,e_d)\), including \(d=1\). The phrase “both sides vanish” on line 135 refers to the last equality. The output covariance can be positive for \(1<d<c\), which is compatible with the chain.

Bilinearity with nonnegative jump coefficients proves the step-function estimate. Equal-cell averaging is an \(L^2\) contraction and converges on continuous functions by uniform continuity, hence on all \(L^2(0,c)\) by density. It preserves monotonicity. Minkowski gives

\[
\|Hf\|_{L^2(0,c)}
\le\int_0^1 r^{-1/2}\|f\|_{L^2(0,rc)}\,dr
\le2\|f\|_{L^2(0,c)}.
\]

Both oscillations therefore pass to the limit. Any infinite second moment on \((0,c)\) must occur at zero because \(f\) is bounded on \([\delta,c]\) for \(\delta>0\). Its negative part is bounded there and on \((0,c)\) by monotonicity and the finite value \(f(c)\). Thus \(Hf\ge f\) forces an infinite positive-part second moment for \(Hf\) as well. The convention in line 34 covers a possibly divergent output mean. Dilation restores arbitrary \(t>0\).

Finally, \(e_{1/2}\) at input length one has oscillation \(1/2\), and its output at length \(s\) has oscillation \(\sqrt{V(2s)}\). This forces the upper bound \(\alpha_2\) on any universal constant and forces \(s=b/2\) at that constant.

## 6. Independent checks and examples

**COMPUTED — CORRECT (`paper.md:139–141`, `README.md:7–12`, `programs/check.py:17–179`, `output/check.txt:1–24`).** The release runner verified its checksums and reproduced its saved output byte for byte. I additionally wrote `audit.py` from the definitions. I used 48-point Gauss–Legendre integration on split intervals with a fourth-power change of variable toward each endpoint. I located profile stationary points by bisection on the derivative after rescaling to the unit interval. The following are floating-point results.

| \(p\) | Profile location \(B\) | \(2\Omega_p(g;B)\) |
|---:|---:|---:|
| 1 | 4.64871741 | 0.52123638 |
| 1.2 | 4.83124688 | 0.53697408 |
| 1.5 | 5.16826736 | 0.55943298 |
| 1.75 | 5.53284207 | 0.57788728 |
| 2 | 6.00914294 | 0.59685122 |
| 3 | 9.74021182 | 0.69003882 |
| 4 | 14.82803262 | 0.80467561 |

- **Fixed scale, lines 86–103 and 126–156.** For \(a\le d<c\) I integrated the product directly, obtaining \(\int_0^c He_a He_d=a(2+\log(d/a)-d/c)\). I divided by \(c\) and subtracted the product of the means \(j(1+\log(c/j))/c\), \(j=a,d\). Summing covariances over ordered pairs gave all \(\sum_{k=1}^4\binom{11+k}{k}=1819\) inputs. The minimum output variance minus \(\alpha_2^2\) times input variance was approximately \(6.94\times10^{-17}\). Four cases were within \(10^{-12}\) of equality. The smallest remaining difference was about \(0.00268358\).
- **Initial intervals, lines 133–155.** I solved the matching-mean equation with rational cell lengths, including extensions arbitrarily far into the zero tail when necessary. All 28,308 nonconstant restrictions with endpoints on the eighth grid in \([0,1]\) passed at \(1,1.5,2,4\) with a power-moment tolerance of \(10^{-12}\).
- **Pairing, lines 106–123 and 158–168.** I integrated \(W\) times each individually centered jump profile and summed. There are \(\binom83-\binom43=52\) eligible triples from \(\{1/8,1/4,1/2,3/4,1,3/2\}\) with repetition. I maximized over distinct jumps below one. For \(p=1.2,1.5,2,3,4\) all passed, with the smallest margin across these runs approximately \(-8.9\times10^{-16}\). I also tested \(K(z)+zK(1/z)\ge2\) at \(z=\exp(i/16)\), \(0\le i\le160\), for all seven exponents in the table. The minimum difference from two was approximately \(-6.7\times10^{-16}\).
- **Scale controls, lines 170–174.** At \(c-0.1\) and \(c+0.1\) I obtained ratios \(0.9997431843\) and \(0.9997659472\). At \(c\) the ratio was \(1\). The exact equality example above rejects every strict increase of the constant.

**PROVED — CORRECT (`programs/check.py:175–178`, `paper.md:141`).** For \(f=\chi_{(10,11)}\), the interval \((9,11)\) has quadratic oscillation \(1/2\), whereas the largest occupied fraction of any initial interval is \(1/11\). Thus the largest initial quadratic oscillation is \(\sqrt{10}/11<1/2\). Also \(Hf\) equals zero up to 10, \(1-10/x\) from 10 to 11, and \(1/x\) thereafter. Its range is in \([0,1/11]\). For a variable \(X\) in \([0,M]\), \(\mathop{\mathrm{Var}}\nolimits(X)\le M\mathbb EX-(\mathbb EX)^2\le M^2/4\). Therefore \(N_2(Hf)\le1/22\). Since \(A_2\ge\Omega_2(g;2)\ge 1/8\) is more than needed, one can also see the strict comparison directly from the variance on \((0,2)\): on \((0,1)\) and \((3/2,2)\) the values differ by at least \(1/3\), so the variance by the double-difference formula is at least \(1/72>1/22^2\). This proves failure of both controls without monotonicity.

**COMPUTED — CORRECT (`programs/check.py:74–78`, `output/check.txt:7–9`, `paper.md:141`).** For \(d=0.001\) and \(p=3\), I obtained

\[
\frac{\Omega_3(He_d;B/2)}{2\Omega_3(g;B)\Omega_3(e_d;1)}
\simeq 0.9771373086.
\]

For clarity, \(N_3(e_1)=1/2\) as well. Indeed, putting \(v=\theta(1-\theta)\), the centered third absolute moment is \(v(1-2v)\), increasing on \(0\le v\le1/4\) to \(1/8\). Thus \(2A_3=\alpha_3\).

**COMPUTED — rigorous finite verification of the \(p=3\) example.** I checked the following additional bounds in `cube.py` using exact rational arithmetic. They remove dependence on the optimizer returned by quadrature.

Put \(u=\log T\), \(m=(1+u)/T\), \(h=\log(1/m)\), and \(P(T)=T\Omega_3(g;T)^3\). Integration on \((0,1),(1,1/m),(1/m,T)\), using the two signs of \(g-m\), gives

\[
P(T)=\frac32-6m+(9+6h)m^2+\frac1{2T^2}-\frac{3m}{T}-2Tm^3.
\]

In fact the positive-part cube integral is \(3/2-6m+(9/2+3h)m^2\), and the signed cube integral is \(3/2-1/(2T^2)-3m(2-1/T)+2Tm^3\). Twice the first minus the second gives the formula. Differentiation yields

\[
\frac{2T^2}{3}\left(\frac{dP}{du}-P\right)
=-T^2+(8u+4)T-4h(3u^2+4u+1)+4u^3-6u^2-10u-3.
\]

The right side is positive on \([1,2.23]\) by the following reproducible rational check. Define

\[
E(x)=\sum_{k=0}^{20}\frac{x^k}{k!},\qquad
U(x)=E(x)+\frac{2x^{21}}{21!},\qquad
J(x)=2\sum_{k=1,3,\ldots,31}\frac{((x-1)/(x+1))^k}{k}.
\]

The positive exponential tail has successive ratios below \(1/2\) here, and the logarithm series has positive terms for \(x>1\). Thus \(E(x)\le e^x\le U(x)\) in the required exponential range and \(J(x)\le\log x\). For every integer \(1000\le i<2230\), set \(l=i/1000\), \(r=(i+1)/1000\). The minimum of the following 1,230 rational lower bounds exceeded \(1/5\):

\[
-U(r)^2+(8l+4)E(l)
-4(r-J(1+l))(3r^2+4r+1)
+4l^3-6r^2-10r-3.
\]

These are lower bounds since \(0\le h=u-\log(1+u)\le r-J(1+l)\). As \(B\ge e\) by Section 3, the positive derivative forces every maximizing \(B\) above \(e^{2.23}>9.29\), the last comparison using \(E(2.23)\).

For the trial value \(T=10\), I used the logarithm sum through odd degree 159 with remainder bounded by \(2z^{161}/(161(1-z^2))\), \(z=(x-1)/(x+1)\). With \(m_-,m_+\) the resulting bounds on \((1+\log 10)/10\), substituting \(m_+\) in the negative terms of \(P(10)\), \(m_-\) in its positive square, and the lower logarithm sum at \(1/m_+\) for \(h\) gave \(8P(10)/10>0.6899^3\).

Now \(T=B/(2d)>4645\), and \(\log 4645<9\) follows from \(E(9/4)^4>4645\). Since \(|g-m|^3\le g^3+m^3\) and \(m_T\) decreases,

\[
\Omega_3(g;T)^3
\le \frac{3}{9290}+\left(\frac{10}{4645}\right)^3
<0.6899^3\bigl[d(1-d)^3+(1-d)d^3\bigr]
\le \alpha_3^3\Omega_3(e_d;1)^3.
\]

The strict rational comparison has sides approximately \(0.000322938\) and \(0.000327382\). This establishes the fixed-scale failure for any true maximizing \(B\). Dilation still gives \(N_3(He_d)=A_3=\alpha_3N_3(e_d)\).

## What failed

**PROVED — CORRECT as scoped (`paper.md:27, 34, 141`).** The attempted extensions that fail are the larger quadratic constant, any other scale at the sharp quadratic constant, the two assertions without monotonicity, and the stated cubic fixed-scale analogue. The examples above account for each failure. I found no gap or counterexample to the theorem, its sharpness, or its stated application. Line 27 should be read with the explicit domain convention on line 34. Moving “wherever the Hardy averages are finite” into line 27 would make the scope clear even in an isolated quotation.

## What I did not check

- **OPEN.** I did not resolve the same-exponent supremum problem for \(p>2\), certify uniqueness of the numerical optimizers outside \(p=2\), or establish general numerical thresholds above two.
- **COMPUTED.** I ran the supplied checks under the available Python 3.9.6 interpreter. Python 3.11 or newer, as specified in `README.md:7`, was unavailable on the executable search path. I did not verify portability across interpreter versions or certify every displayed floating-point digit.
- I checked the source statements and one-jump formulas used in the paper, and confirmed the linked discrete item concerns Conjecture 1. I did not audit the full proofs in those external works, reproduce the search history in `paper.md:147`, or perform a formal proof check.
