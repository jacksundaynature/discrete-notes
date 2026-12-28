# Independent referee report on *Optimal habitat placement with unequal Robin losses and a background potential*

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-323](../papers/robin-habitat/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer checked both theorems, independently enclosed both switches and all 67 frequencies, and reproduced both saved outputs. The overlap reviewer checked the placement arguments and reproduced the brackets using a phase equation. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The title is placed above the verdict, supplied where absent. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: \`dd344b77631d7c9c8cd3cd79a6d8d6da927814ae60d73b9a669c98d37a5e2ead\`.

CORRECT

**PROVED — CORRECT.** Both theorems follow under the stated assumptions. The reduction to one interval covers every minimising weight, including the possibility of a positive-measure threshold level. The unequal-end switch gives unique attachment at equality. The monotone-background argument also gives strict uniqueness when the comparison problem has a tie.

**COMPUTED — CORRECT.** I independently verified both switch brackets and all 67 frequency brackets with rational enclosures. Both supplied programs reproduced their saved outputs byte for byte. All seven SHA-256 digests matched.

**OPEN.** The report leaves the exact placement for monotone backgrounds outside its sufficient condition unresolved. The abstract and conclusion accurately delimit this result.

Line references below refer to `paper.md`, version 1, and to the named programs in the release.

## 1. Source, formulation and scope

**PROVED — CORRECT, lines 9–33, 57–63, 247 and 255–257.** I read the relevant portions of Schneider, Schneiderová and Zhang, including the version marker, Theorems 11, 12 and 16, equations (28), (32), (36), and the conclusion on page 24. The PDF identifies itself as v4. Section 5 asks for sharper placement results beyond the perturbative constant case and leaves the background potential unrestricted in that question. Theorem 11 gives candidates along the zero-potential branch. Theorem 16 concerns accumulation points of minimising interval placements as the constant potential tends to zero. The report answers the constant case and gives a partial result for variable potentials. [Source, §§2–3](https://arxiv.org/pdf/2510.16866#page=13) · [Source, §5](https://arxiv.org/pdf/2510.16866#page=24)

On \((0,1)\) the outward derivatives are \(-u'(0)\) and \(u'(1)\), giving exactly the signs in lines 18–19. Substituting \(m_0=1-(1+\kappa)c\) in (32) gives the stated integral bound and maps \(0<c<1\) onto \(-\kappa<m_0<1\). The positive-set condition agrees with (32). The source's Theorem 12 separately assumes a sign-changing weight. The report proves the variational statement directly for the entire class in (32), including weights with no negative part. Equation (36) requires a positive sum of end losses. Line 27 explicitly extends the constant case to two Neumann ends for \(q>0\). [Source, pp. 14–17](https://arxiv.org/pdf/2510.16866#page=14)

For an interval, subtracting \(q u\) from the right-hand side gives exterior weight \(-1\) and interior contrast \((\kappa\lambda-q)/(\lambda+q)\) at spectral parameter \(\lambda+q\). Positivity of the contrast follows from lines 112–117. For equal positive end losses and \(q=0\), the switch condition \(\sigma=\sqrt\kappa B\) gives
\[
B=\frac{2}{c\sqrt\kappa}\arctan\frac1{\sqrt\kappa}.
\]
The double-angle formula, with the angle in \((0,\pi)\), gives the three expressions in [2, Theorem 1]. Its centre, endpoint and all-position cases agree with the report. The abstract of [3] indeed concerns small favourable regions. [Lamboley et al., Theorem 1](https://arxiv.org/pdf/1605.06400#page=3) · [Schneider et al., abstract](https://arxiv.org/abs/2609.14763)

## 2. Existence and reduction to one interval

### Variational principle

**PROVED — CORRECT, lines 67–84.** A positive-measure set on which \(m\ge\epsilon>0\) exists by taking the union over \(\epsilon=1/n\). Smooth approximation of its indicator in \(L^2\) preserves positivity of \(M_m\) eventually, since the squares converge in \(L^1\).

If coercivity failed, a sequence of unit \(H^1\)-norm with energy tending to zero would have derivatives tending to zero in \(L^2\) and a uniformly convergent subsequence with constant limit \(d\). The remaining energy tends to
\[
d^2\left(\int V+\beta_0+\beta_1\right),
\]
so \(d=0\), contradicting the unit norm. Normalising \(M_m(u)=1\) now gives a bounded minimising sequence. For joint minimisation the weight class is nonempty since it contains \(m_0\) in the placement notation \(a=0\). The bounded weights have a weak-star converging subsequence because \(L^1(0,1)\) is separable. The box and integral bounds pass to the limit. Uniform convergence of \(u_j\) gives
\[
\left|\int m_j(u_j^2-u^2)\right|
\le \max(1,\kappa)\|u_j^2-u^2\|_\infty\longrightarrow0.
\]
Thus the limiting denominator is one, which also preserves the positive-set condition. Lower semicontinuity gives attainment.

Taking the absolute value preserves the quotient. Variation gives the weak equation, then \(u''=(V-\lambda m)u\in L^\infty\) and the Robin conditions. A zero of the nonnegative solution has zero derivative in the interior or by the boundary condition at an end. Uniqueness for the linear initial-value problem forces the zero solution, a contradiction. In particular \(\min u>0\). Expanding \((ug)'^2\) and integrating \((uu'g^2)'\) gives
\[
A_V(ug)-\lambda M_m(ug)=\int u^2(g')^2.
\]
The two boundary terms cancel. Every \(H^1\) test function is \(ug\) with \(g\in H^1\), and the positive solution itself has positive denominator. This proves the converse and uniqueness of the positive principal value.

### Level sets and possible plateaux

**PROVED — CORRECT, lines 86–93.** Write \(f=(1+m)/(1+\kappa)\). Then \(0\le f\le1\) and \(\int f\le c\). Positivity and continuity allow a quantile \(t>0\) as in line 86. Each filling \(E\) of measure \(c\) satisfies
\[
\int(\mathbf1_E-f)u^2
=\int(\mathbf1_E-f)(u^2-t^2)+t^2(c-\textstyle\int f)\ge0.
\]
The first integrand is nonnegative on both sides of the level. A strict increase in the denominator decreases the quotient. Equality gives the same principal value and eigenfunction for each replacement. Subtracting the weak equations and using \(\lambda u>0\) gives \(f=\mathbf1_E\) almost everywhere.

If a proper positive fraction of a positive-measure level were needed, nonatomicity would give two fillings differing on a positive-measure set. Both cannot agree almost everywhere with \(f\). If the level were excluded entirely, \(u''=(V+\lambda)t>0\) there almost everywhere. At almost every density point of that level \(u'=0\), and applying the same argument to the zero set of the absolutely continuous \(u'\) gives \(u''=0\) almost everywhere there. This excludes full omission and proves \(E=\{u\ge t\}\) modulo null sets. The proof permits a plateau included in full.

### Separating gaps

**PROVED — CORRECT, lines 95–108.** On a separating component \((d,e)\) rescale the two endpoint values to one. Strict convexity gives \(l=u'(d)<0<r=u'(e)\). The Robin conditions exclude \(d=0\) and \(e=1\). For an essentially nondecreasing representative, \(V>\kappa\lambda\) on a positive-measure part of the gap would imply \(V\ge\kappa\lambda\) almost everywhere to the right of \(e\). Since \(m\le\kappa\), this gives \(u''\ge0\) there, impossible with \(u'(1)\le0<r\). Consequently, writing \(T=(1+\kappa)\lambda\) and \(\ell=e-d\),
\[
r-l=\int_d^e(V+\lambda)u<T\ell,
\]
where strictness follows from \(0<u<1\) throughout the gap.

For small \(h>0\), the right slope makes \((e,e+h)\) favourable. Exchange it with \((d,d+h)\). For \(w=\min(\ell,\max(e-x,0))\) and \(z=u(1+hTw)\), the square identity costs \(h^2T^2\int_d^e u^2\). The gain in the weighted term multiplied by \(\lambda\) is
\[
T\big[(l+2T\ell-r)h^2+o(h^2)\big].
\]
Indeed the two integrals have common first term \(h\), the integrated linear terms of \(u^2\) are \(lh^2,rh^2\), and only the first integral has the extra \(2T\ell h^2\). The coefficient of \(h^2\) in the energy minus the new weighted term is bounded above by
\[
T^2\ell-T(l+2T\ell-r)=T(r-l-T\ell)<0.
\]
Coercivity then forces a positive new denominator and a strictly smaller quotient. Every disconnected closed superlevel set in one dimension has such a separating gap. This proves the interval assertion without any finiteness assumption on the number of components. Reflection handles nonincreasing \(V\).

## 3. Constant background and fixed-frequency comparison

### Principal root

**PROVED — CORRECT, lines 112–148.** For an interval, testing with \(u\) gives
\[
(\kappa\lambda-q)\int u^2
=\int (u')^2+Bu(0)^2+Hu(1)^2
 +(1+\kappa)\lambda\int_{E_a^c}u^2>0
\]
because \(L>0\). Thus \(k=\sqrt{\kappa\lambda-q}>0\) and \(p=\sqrt{\lambda+q}>0\). With \(X=U_B(a)\), \(Y=U_H(L-a)\), the inward exterior solutions are positive and have nonnegative inward derivatives. The favourable state after distance \(c\) is
\[
\left(X\cos(kc)+X'\frac{\sin(kc)}k,\quad
X'\cos(kc)-kX\sin(kc)\right).
\]
The final Robin functional has coefficients \((Y',Y)\). This gives the residual on line 128, including either zero-length exterior.

Independently, the favourable arc begins at phase \(-\alpha\) and must end at phase \(\gamma\), with \(\tan\alpha=X'/(kX)\) and \(\tan\gamma=Y'/(kY)\). Positivity keeps the entire phase in \((-\pi/2,\pi/2)\). At least one inward derivative is positive because \(p>0\) and \(L>0\). Thus \(0<kc=\alpha+\gamma<\pi\). Conversely that equality gives a positive solution, and
\[
\frac{\cos\alpha\cos\gamma}{kXY}R(a,k)
=\sin(\alpha+\gamma-kc).
\]
In the specified window the argument lies in \((-\pi,\pi)\), so there is no other type of zero. The variational principle gives existence and uniqueness. At \(k=0\) the limit is \(X'Y+XY'+cX'Y'>0\). If \(p=0\) here, coercivity supplies a positive end loss. At \(k=\pi/c\) the sign is negative. Continuity gives the stated ordering of signs. At any frequency below the smallest root, compactness in \(a\) makes the minimum of the positive residuals strictly positive. At and above that root the comparisons in lines 141–148 follow immediately.

### Translation and all endpoint cases

**PROVED — CORRECT, lines 150–181.** Write
\[
U_b(s)=\frac{(p+b)e^{ps}+(p-b)e^{-ps}}{2p}.
\]
In \(X'Y+XY'\) the opposite-sign products cancel. In \(X'Y'-k^2XY\) they have factor \(-p^2-k^2\). The equal-sign products depend only on \(L\). The placement-dependent term is therefore
\[
\frac{(p^2+k^2)\sin(kc)}{4p^2k}
\left[(B+p)(H-p)e^{p(2a-L)}
 +(B-p)(H+p)e^{-p(2a-L)}\right].
\]
Its prefactor is positive throughout the root window. Denote the bracket by \(F\). Direct differentiation gives
\[
F'(0)=4p^2[U_H'(L)-BU_H(L)],\qquad
F'(L/2)=4p^2(H-B),\qquad F''=4p^2F.
\]

For \(B<H,\ p<B\), strict convexity and the positive centre derivative give a unique minimum at zero if \(F'(0)\ge0\), including equality. Otherwise the minimum is at
\[
a(p)=\tfrac12\left(L-\int_B^H\frac{db}{b^2-p^2}\right)
\]
by equating the exponentials and integrating \(1/(b^2-p^2)\). It lies strictly between zero and \(L/2\). For \(B\le p\le H\) the coefficients have opposite weak signs with at least one strict, so \(F'>0\). For \(p>H\) both are negative and the function is strictly concave. The endpoint difference
\[
F(L)-F(0)=2p(H-B)(e^{pL}-e^{-pL})>0
\]
selects zero uniquely. For \(B=H\), the factor \(2(B^2-p^2)\) multiplying \(\cosh(p(2a-L))\) gives precisely the three stated sets of minima. No division by \(B-p\) or \(H-p\) is needed at their zeros.

## 4. Switch test and motion

**PROVED — CORRECT, lines 35–55 and 185–201.** For \(D_i=D_b(s;p_i)\), multiplying the difference equation by \(\exp\int_0^s(D_1+D_2)\) gives \(D_2(s)>D_1(s)\) for \(p_2>p_1\ge0\) and \(s>0\). The limit at zero rate is \(b/(1+bs)\). For \(H>B\), \(D_H(L;B)>B\), including \(B=0\). Thus \(D_H(L;0)\ge B\) gives attachment for every positive rate. Otherwise there is exactly one \(p_c\in(0,B)\).

For \(B>0\) the equation for \(\sigma\) has one solution by the endpoint limits and opposite monotonicities. At \(a=0,k=\sigma\), the left angle is \(\sigma c/2\), so the residual sign is that of \(D_H(L;P(q))-B\). A negative sign implies a negative minimum residual, hence \(k_*<\sigma\), \(p_*<P(q)\), and a strictly negative slope test at the optimum. A nonnegative sign makes zero a minimiser of the trial residual by the preceding case analysis. Hence \(k_*\ge\sigma\), with equality exactly for a zero test. The same comparison holds for \(p_*\) and \(P(q)\). For equal ends, the sign of \(D_B(L;P)-B\) is the sign of \(P-B\) by the slope equation. Solving \(P(q)=p_c\), or \(P(q)=B\) for equal ends, gives the printed thresholds. Only admissible \(q\) enter these comparisons, so a negative threshold creates no extra branch.

For \(B=0<H\), every \(p_*>0\) selects zero. For \(B=H=0\) coercivity requires \(q>0\), and both endpoints minimise. At unequal-end equality the strictly convex case has its unique minimum at zero. At equal-end equality \(F\) vanishes identically.

For \(q_2>q_1\), each admissible quotient increases by
\[
(q_2-q_1)\frac{\int u^2}{M_m(u)}\ge(q_2-q_1)/\kappa .
\]
Taking infima proves the lower bound. The minimum residual is jointly continuous by compactness of the placement interval, and its opposite signs on either side of the root persist locally in \(q\). This proves continuity, including at a switch. Thus \(p_*\) increases strictly and continuously. The integral in \(a(p)\) increases strictly for \(0<p<B<H\) and equals \(L\) at \(p_c\) by the zero derivative equation. This proves the claimed continuous motion while interior. Reflection sends \(a\) to \(L-a\).

## 5. Nonconstant monotone background

**PROVED — CORRECT, lines 57–63 and 205–221.** For \(B>0\) the constant comparison at \(v=\mathop{\mathrm{ess\,inf}}V\) is coercive. Variational comparison and the nonnegative trial test give
\[
p=\sqrt{v+\lambda}\ge \sqrt{v+\lambda_*(v)}\ge P(v),
\qquad D_H(L;p)\ge B.
\]
For \(B=0\) the last inequality follows directly from \(p>0\), including \(H=v=0\). This handles the case where the constant comparison lacks coercivity. Also \(v\ge\kappa B^2/(1+\kappa)\) gives \(P(v)\ge B\), which suffices since \(H\ge B\).

For \(0<a\le L/2\), let \(h=L-2a\). The inward slope on the right after distance \(h\) is at least \(D_H(h;p)\) by the linear difference equation for the slopes with forcing \(V-v\ge0\). The latter lies between \(H\) and \(D_H(L;p)\), both at least \(B\). For \(0<h<L\), equality at \(B\) requires the constant trajectory \(H=p=B\). In that case \(V>v\) on a terminal interval of positive length, so integrating the forcing gives a strict comparison over any \(h>0\).

On the remaining length \(a\), the right and left forcings differ by \(V(2a+c-s)-V(s)\ge0\). For \(h=0\) this is strictly positive on a set of positive measure near \(s=0\), since an essentially nonconstant monotone function has separated values on short intervals at its two ends. The integrating factor therefore gives \(R>D\) in every case.

With \(f(s)=u(a+s)\), \(g(s)=u(a+c-s)\), the favourable equations give
\[
(g'f-gf')'=[V(a+c-s)-V(a+s)]fg\ge0
\]
on \(0<s<c/2\). The initial value is \((R-D)f(0)g(0)>0\). Hence \(g/f\) increases to one and \(u(a)>u(a+c)\). The derivative of \(\int_a^{a+c}u^2\) with respect to \(a\) is \(u(a+c)^2-u(a)^2<0\). Moving left improves the denominator at fixed positive energy.

For \(a>L/2\), the interval centre is right of \(1/2\). In each reflected pair the reflected interval places its larger weight on the left whenever the two weights differ. Sorting the larger function value to the left preserves the sum of gradient costs by the \(H^1\) max/min rule. The potential and boundary costs weakly decrease by pairwise ordering, while the denominator weakly increases. Positivity of the energy and denominator forces equality in all these comparisons at an optimum. The reflected minimiser has \(L-a\in[0,L/2)\), so only \(a=L\) remains.

For \(a=L\), choose a short initial interval of length less than \(\min(c,L,1/2)\) on which \(V(x)<V(1-x)\) almost everywhere. Equality of potential costs forces \(u(x)\ge u(1-x)\) there. The sorted function equals \(u\) there, and the two equations have weights \(\kappa\) and \(-1\). Subtraction forces \((1+\kappa)\lambda u=0\), contradicting positivity. This also proves strictness when the comparison constant problem admits every placement.

## 6. Examples and computation

### Exact tie

**PROVED — CORRECT, line 225.** For \(B=H=4,\ \kappa=2,\ c=\pi/8\), one has \(4c=\pi/2=2\arctan(1)\). Hence \(\sigma=4,\ q_c=16/3,\ \lambda_*=32/3\) and \(p^2=k^2=16\). For each \(0\le a\le1-c\), the function
\[
u(x)=
\begin{cases}
e^{4(x-a)},&x<a,\\
\cos(4(x-a))+\sin(4(x-a)),&a\le x\le a+c,\\
e^{-4(x-a-c)},&x>a+c
\end{cases}
\]
has interface states \((1,4)\) and \((1,-4)\), satisfies both Robin conditions and stays positive. The equations are \(u''=16u\) outside and \(u''=-16u\) inside. A missing exterior leaves the matching state as the boundary state. The interval reduction and the principal-value identity prove optimality over all weights.

### Switches and the variable example

**COMPUTED — CORRECT, lines 227–235, `threshold.py` lines 11–37 and 59–83, `output/threshold.txt` lines 1–6.** My independent rational enclosures gave the following strict bounds.

| \((B,H,\kappa,c)\) | \(\sigma\) | \(p_c\) | \(q_c\) |
|---|---:|---:|---:|
| \((3,9,4,1/2)\) | \((3.0854,3.0855)\) | \((2.8182,2.8183)\) | \((4.449,4.451)\) |
| \((6,12,2,1/4)\) | \((6.1708,6.1709)\) | \((5.9995,5.9996)\) | \((11.30,11.31)\) |

I tested \(k\sin(kc/2)-B\cos(kc/2)\) and \(U_H'(L)-BU_H(L)\) directly at both endpoints. Each pair of signs was negative then positive. Combining the lower \(p_c\) with the upper \(\sigma\), and conversely, gave the tighter rational bounds
\[
\frac{2224869471}{500000000}<q_c<\frac{13907229}{3125000},
\qquad
\frac{3390799369}{300000000}<q_c<\frac{211947673}{18750000}
\]
in row order.

**PROVED — CORRECT, line 227, using the certified bounds.** In the first geometry \(1<q_c<5\). Theorem 1 gives the unique interior optimum at \(q=1\) and unique left attachment at \(q=5\). The function \(V(x)=5+x\) is bounded, strictly increasing and has essential infimum 5. Theorem 2 gives unique left attachment, and \(5<36/5\) as claimed.

**PROVED — CORRECT, lines 229–235 and `threshold.py` lines 11–56.** Expanding \(2pe^{pL}(U'_H-BU_H)\) gives exactly the displayed expression. Its exponential coefficient is negative for \(0<p<B<H\), so the upper exponential bound gives the lower sign bound. The degree-30 remainder starts at \(x^{31}/31!\) and subsequent ratios are at most \(x/32<1\). At the tested half-angles below one, the 12-term alternating sums are lower bounds and the 11-term sums upper bounds. The code combines the bounds with the correct signs. The translation comparison fixes \(xy=12\), so the placement-independent term cancels. The five end pairs, five rates, three frequencies, three half-angle tangents and five exterior choices give \(5\cdot5\cdot3\cdot3\cdot5=1125\) rational identities. Some choices are purely algebraic, as line 235 states.

### Shooting brackets and independent verification

**PROVED — CORRECT, lines 237–243 and `shoot.py` lines 17–71.** For \(u''=ru\), the two initial data \((1,0)\) and \((0,1)\) give the columns \((C,rS)\) and \((S,C)\) by termwise differentiation. After the term at index 24, the next absolute ratio is \(|r|s^2/((49+d)(50+d))\) and all later ratios are smaller. The code checks that this is below one. The denominator of the tail bound is positive, and the error can be zero for a missing exterior or zero \(r\). The interval multiplication takes all four corners. The search has \(kc\le3.1<\pi\) in the first geometry, and the second geometry also lies inside the principal window. Sign separation and the unique-root proof justify bisection without an assumption of residual monotonicity.

**COMPUTED — CORRECT, lines 243, `shoot.py` lines 74–98 and `output/shoot.txt` lines 1–14.** I independently checked the signs at all 134 endpoints. My checker used the imaginary part of
\[
(kX+iX')(kY+iY')e^{-ikc},
\]
which equals \(kR\). I formed the two inward exterior solutions separately. With \(t=p^2\), \(A_j=(ts^2)^j/(2j)!\), their series are
\[
U_b=\sum_{j\ge0}A_j\left(1+\frac{bs}{2j+1}\right),\qquad
U_b'=\sum_{j\ge0}A_j\left(b+\frac{ts}{2j+1}\right).
\]
I summed through \(j=40\). In every call \(ts^2<49,\ ts<50,\ s\le1\), so the ratios from \(A_{41}\) onward are below \(1/2\) and both tails are bounded by \(2(51+b)A_{41}\). For sine and cosine I used degree 80 with absolute error at most \(x^{81}/81!\) for \(0<x<4\) by Taylor's theorem. I evaluated the sign over all corners of the resulting six rational intervals. The expression is affine in each variable separately, so the corners suffice. All lower endpoints gave positive signs and all upper endpoints negative signs.

For \(\kappa=4,\ c=1/2\), the entries below are \(j\) with \(j<10^4k<j+1\), in order \(a=i/16,\ 0\le i\le8\).

| \((B,H,q)\) | Lower integers |
|---|---|
| \((3,9,1)\) | 29197, 28879, 28805, 28975, 29406, 30137, 31238, 32826, 35086 |
| \((3,9,5)\) | 31062, 31178, 31377, 31687, 32149, 32830, 33825, 35282, 37424 |
| \((9,3,5)\) | 37424, 35282, 33825, 32830, 32149, 31687, 31377, 31178, 31062 |
| \((3,3,1)\) | 28361, 27799, 27418, 27197, 27125, 27197, 27418, 27799, 28361 |
| \((3,3,6)\) | 31138, 31235, 31296, 31330, 31341, 31330, 31296, 31235, 31138 |
| \((0,0,1)\) | 11127, 11646, 12036, 12279, 12361, 12279, 12036, 11646, 11127 |
| \((0,9,0)\) | 16447, 17419, 18534, 19822, 21326, 23104, 25234, 27829, 31060 |

For \((B,H,\kappa,c)=(6,12,2,1/4)\), the verified brackets use \(10^3k\).

| \(q\) | \(a=0\) | \(a=3/8\) |
|---:|---:|---:|
| 1 | \((5767,5768)\) | \((5265,5266)\) |
| 12 | \((6190,6191)\) | \((6224,6225)\) |

The sampled minima and reflection checks follow from these brackets and symmetry. The continuous placement conclusions use the analytic argument.

**COMPUTED — CORRECT, release integrity and reproducibility.** I verified all seven entries in `SHA256SUMS` and ran `threshold.py` and `shoot.py` sequentially with bytecode writes disabled. Both exited successfully and matched the saved files byte for byte, including the three algebra controls and two grid controls.

## What failed

**COMPUTED.** My first independent run parsed the printed scale \(1000\) as an extra data field in the four second-geometry rows. I corrected the parser and reran all 67 cases successfully. The environment rejected the requested process-priority adjustment with `setpriority: Operation not permitted`. The short verification processes ran sequentially. The version-specific PDF URL for [1] was inaccessible through the web tool. The [unversioned PDF](https://arxiv.org/pdf/2510.16866) explicitly identifies itself as v4 on page 1.

**PROVED.** I found no mathematical gap or counterexample. In particular, the threshold argument survives positive-measure ties, the gap variation has a strictly negative quadratic coefficient, and the final reflection argument excludes right attachment even with equal boundary losses.

## What I did not check

**OPEN.** I did not audit the historical search log in lines 249–251, the journal text, earlier versions of [1], its numerical archive, or the full text of [3]. I did not run the shell wrapper itself because it creates temporary files inside the read-only release. I verified the digests and reproduced the two outputs separately. I did not independently enumerate the 1,125 algebra tests in a second implementation. I checked their identity analytically and reproduced the supplied run. I did not perform a numerical search over all measurable weights or a formal proof-assistant verification.
