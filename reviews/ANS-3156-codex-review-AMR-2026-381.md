# Referee report on *Generalized Poisson extinction bounds and the effect of iteration*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-381](../papers/poisson-extinction/paper.md), version 1, in a separate session of the same kind of system as the author of the verified draft. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution of AMR-2026-381. OpenAI Codex then verified the argument and corrected a rational sum and wrote the proof, programs and text. Anthropic Claude commissioned the work. Another OpenAI Codex session checked the sources and overlap with earlier work and reviewed the revisions. The draft referee found no proof gap. The overlap reviewer checked the revised divisor, derivative bounds, iteration estimates and quantifiers and independently verified both polynomial certificates. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `8ee12310f51665663299d64652bcb27507c2ac82351bcb26d1a09a3cdcf187a3`.

CORRECT

**PROVED — CORRECT overall.** The theorem in `paper.md`, lines 30–34, holds for every \(s>0\). The two thresholds exist, are unique, and satisfy \(0<\lambda_{c_2}<\lambda_{c_0}<1\). Both outer comparisons include the claimed endpoints. For every fixed supercritical mean, an open interval **inside** the transition region has \(P_n>B_n\) at every positive generation. This disproves the predicted eventual reversal throughout that region. The statement at lines 9 and 198 has the correct quantifiers.

**COMPUTED — CORRECT.** I independently recovered all 43 positive coefficients used in the proof and reproduced the threshold brackets and both iteration examples. At \(s=0.3,\lambda=0.308\), the first 26 comparisons and a strict tail bound prove \(P_n>B_n\) for every \(n\ge1\). At the same mean and \(\lambda=0.312\), the first reversal occurs at generation four.

**OPEN.** The paper leaves open whether a unique parameter separates the two iteration behaviors at each fixed mean. The uniqueness proofs for the two endpoint tests do not settle this further question.

## 1. Source, definitions, and scope — CORRECT, PROVED

**Lines 9–34, 189, 193–194, 198.** I read the cited preprint’s definitions, fractional-linear comparison, and generalized Poisson discussion, including the conjecture on printed page 37 immediately before §6. The law, the use of one initial individual, the matching at the extinction fixed point, and the directions of the extinction and survival inequalities agree with (2.9), (3.1)–(3.11), and (5.30)–(5.34). The two thresholds in the conjecture are identified by the curvature at \(q\) and the value at zero. The separate derivative test at \(1\) in (5.37) is not one of these thresholds. The addendum concerns the negative binomial case. My preliminary comment about a bibliographic error was mistaken. Both references in the checked release agree with the sources. [Bürger, arXiv:2503.21403v2](https://arxiv.org/abs/2503.21403v2) · [Bürger, arXiv:2604.04848v1](https://arxiv.org/abs/2604.04848v1)

The source predicts the forward comparison for small generations and the reverse comparison for large generations throughout the intermediate interval. A single interior parameter with strict forward comparison for all positive generations contradicts that prediction. The paper proves such parameters exist for each \(s>0\). It also proves reversal for other interior parameters. The wording at lines 9 and 198 is justified by these two different quantifiers.

### Offspring law and comparison map — CORRECT, PROVED

**Lines 11–28.** Since \(X'(y)=e^{\lambda(1-y)}(1-\lambda y)>0\) on \([0,1]\), the inverse is single-valued there. For \(\lambda>0\), the branch \(W_0\) gives \(0\le\lambda y\le\lambda<1\). For \(\lambda=0\), \(X\) is the identity. Lagrange inversion for \(y=xe^{\lambda(y-1)}\) gives, for \(k\ge1\),

\[
[x^k]e^{\mu(y-1)}
=\frac{\mu}{k}[y^{k-1}]e^{(\mu+k\lambda)(y-1)}
=\frac{\mu(\mu+k\lambda)^{k-1}}{k!}e^{-\mu-k\lambda}.
\]

The constant term is \(e^{-\mu}\). The ratio of consecutive masses tends to \(\lambda e^{1-\lambda}<1\) for \(\lambda>0\), and the Poisson series is entire at \(\lambda=0\). The series agrees with the inverse formula up to one by analytic continuation along the interval, where \(X'\) stays positive. Thus the masses sum to one, and differentiation gives \(\phi'(1)=\mu/(1-\lambda)=1+s\).

The function \(\phi(x)-x\) is strictly convex, positive at zero, zero at one, and negative just left of one. Its unique earlier root \(q\) has \(0<\phi'(q)=\gamma<1\). Monotonicity and the sign of \(\phi(x)-x\) give \(P_n\uparrow q\) with \(P_n<q\) at every finite generation.

The parameters satisfy \(0<\rho<\pi<1\), and

\[
M(x)=\rho+\frac{(1-\pi)(1-\rho)x}{1-\pi x}.
\]

This proves that \(M\) is an increasing pgf. Substitution gives the three matching conditions and \(J(M(x))=\gamma J(x)\) for \(x<1\). Inverting \(J\) gives \(B_n=q(1-\gamma^n)/(1-q\gamma^n)\), hence \(1-B_n=(1-q)/(1-q\gamma^n)\). The comparisons in line 28 follow, including the equality at generation zero.

## 2. Fixed point and endpoint tests — CORRECT, PROVED

**Lines 38–53.** Write \(c=t/(1-e^{-t})\). Its derivative has positive numerator \(1-(1+t)e^{-t}\), and its limits are one and infinity. Thus the change of coordinates is valid for all the stated parameters, with \(dt/d\lambda=-s/c'(t)<0\) at fixed \(s\). Since \(w=t/(e^t-1)\in(0,1)\) and \(c-w=t\), the principal-branch formula at line 43 follows.

The equation \(r=e^{-c(1-r)}\) gives \(X(r)=e^{-\mu(1-r)}=q\). With the paper’s \(h,v,L,z\), we have \(v=h+L\), \(z=RL\), \(\gamma=L/v\), and \(1-\gamma=h/v\). In particular all denominators used in the sign tests are positive, since \(v-qL=h+(1-q)L>0\).

Differentiating \(\phi(X(y))=e^{\mu(y-1)}\) twice gives

\[
\frac{q\phi''(q)}{\gamma}
=\frac{r}{v}\left(\mu+\lambda+\frac{\lambda}{v}\right)
=\gamma-1+v^{-2}.
\]

Also \(M''(q)=2\gamma(1-\gamma)/(1-q)\). Subtracting gives the claimed sign factor \(1-F\). At zero, \(\phi(0)=qe^{-L}\) and \(M(0)=qh/(v-qL)\), so the sign factor is \(E=v-qL-he^L\). These identities also hold at \(\lambda=0\).

## 3. Sufficiency of the endpoint tests — CORRECT, PROVED

**Lines 57–74.** For \(D_A=A''/A'\), logarithmic differentiation gives \(D_{A\circ X}=(D_A\circ X)X'+D_X\). Differentiating and subtracting half the square cancels the mixed term. This yields the Schwarzian composition identity at line 61. Twice differentiating \((A')^{-1/2}\) gives the second identity there. Applying these to the exponential and \(X\) gives, with \(V=1-\lambda y\),

\[
2(S\phi)(X(y))X'(y)^2
=-\mu^2+\lambda^2(1+2/V+3/V^2).
\]

The right side is strictly increasing for \(\lambda>0\) and strictly negative for \(\lambda=0\). Since \(M'(x)=(1-\pi)(1-\rho)/(1-\pi x)^2\), its reciprocal square root is affine on the entire interval. Thus \(G''\) has the indicated positive-to-negative order, with at most one zero. The map \(p\mapsto p^{-1/2}\) is strictly decreasing, giving the sign relation with \(f'\).

* If \(F\le1\), then \(G(q)=0\) and \(G'(q)\le0\). If \(G''(q)\le0\), the sign order forces \(G''<0\) on \((q,1)\), so \(G<0\) there and \(f'>0\). This contradicts \(f(q)=f(1)=0\). Consequently \(G''>0\) throughout \([0,q]\). For \(x<q\), strict convexity gives \(G(x)>G'(q)(x-q)\ge0\). Hence \(f'<0\) there and \(f(x)>0\). This includes \(F=1\).
* If \(F>1\), then \(G'(q)>0\). Any decreasing terminal part of \(G'\) on \([0,q]\) stays positive, and the preceding increasing part can cross zero at most once. Thus \(G\) is negative immediately left of \(q\), with at most one earlier zero, from positive to negative. Accordingly \(f\) is strictly increasing to zero from below, possibly preceded by a strictly decreasing part. If \(f(0)\le0\), this forces \(f<0\) on \((0,q)\), including when \(f(0)=0\). If \(f(0)>0\), precisely one crossing occurs in \((0,q)\).

In particular \(E=0\) forces \(F>1\). This strict implication is needed in §5.

## 4. Curvature threshold — CORRECT, PROVED with exact computation

### Endpoint signs and derivative at a root

**Lines 78–96.** Using \(F=hv\coth(z/2)\), the fixed-\(t\) logarithmic derivative is \(a/\sinh z-r/v\). Its sign is positive because \(a/r=R\) and

\[
Rv=R-t+z>\sinh t-t+z\ge\sinh z.
\]

Here \(0<z\le t\), and \(\sinh x-x\) is increasing for \(x\ge0\). At \(\lambda=0\), \(F<1\) is equivalent to \(t>2\tanh(t/2)\). At fixed \(s\), putting \(\epsilon=1-\lambda\) gives \(c=1+t/2+O(t^2)\), so \(t\sim2s\epsilon\), \(h\sim s\epsilon\), \(v\sim(1+2s)\epsilon\), and \(z=\mu a\sim2s(1+s)\epsilon^2\). The limit of \(F\) is \((1+2s)/(1+s)>1\).

At a root, \(hv=\tanh(z/2)\) and \(z_t=v\). Hence

\[
\partial_t\log F
=\frac{h'}h+\frac uv-\frac{v}{\sinh z}
=\frac{h'}h-\frac1{2h}+\frac uv+\frac{hv^2}{2}.
\]

Using \(h'=w-h/R\), \(1-h=w\), and \(v=1-u\) gives exactly line 86. Multiplication by \(R\) shows that (1) suffices, since \(Ru=\lambda a\) and \(tu(2-u)/2\le tu\).

For \(t\ge3\), the exponential series gives \(B>t/(3+t)\ge1/2\). Also \(v\ge a\), so \(\lambda u a/v+tu\le(1+t)e^{-t}\le4e^{-3}<1/2\). This includes \(t=3\).

### Small-\(t\) estimates and certificate

**Lines 96–120, `certificate.py` lines 6–58.** For \(0<t\le3\), \(T<e^t\), \(b\le0.92\), \(u<U\) at \(\lambda=b\), and \(0<z<Z/T\). The power-series coefficient of \(y^{2j+1}\) in

\[
y(15+y^2)\cosh y-(15+6y^2)\sinh y
\]

is \(8j(j-1)(j-2)/(2j+1)!\). The terms vanish through \(j=2\) and are positive thereafter. Applying this inequality at \(y=Z/(2T)\), then using monotonicity of \(\tanh\), proves the final strict inequality in line 112. Clearing the preceding positive denominators gives precisely \(A_1>0\). Thus \(F(t,b)>1\), and fixed-\(t\) monotonicity gives \(\lambda<b\) at every root.

The inequality \(2\tanh(t/2)<t\) is equivalent to \(a<t/(1+t/2)\). Since \(R>T-1\), we have \(B>1-t^2/[2(T-1-t)]\). The second inequality at line 116 becomes exactly \(A_2>0\) after multiplication by the stated positive denominator. With \(\lambda<b\) and \(u<U\), this proves (1).

**COMPUTED — CORRECT.** I used direct homogeneous polynomial expansion over the rationals, independently of the release’s forward differences. For reproducibility, put \(D_0=1+x,\ p=3x\) and form

\[
\begin{aligned}
T_*&=\sum_{j=0}^6 p^jD_0^{6-j}/j!,&
b_*&=D_0^2/4+7pD_0/50+p^2/36,\\
Z_*&=(pD_0-b_*)T_*+b_*D_0^6,&
V_*&=T_*-b_*D_0^4,\\
W_*&=T_*-D_0^6-pD_0^5.
\end{aligned}
\]

The two polynomials I expanded were

\[
\begin{aligned}
H_1={}&2W_*V_*(60T_*^2D_0^4+6Z_*^2)D_0^2\\
&-(T_*-D_0^6)Z_*(60T_*^2D_0^4+Z_*^2),\\
H_2={}&(W_*-p^2D_0^4/2)V_*(D_0+p/2)T_*\\
&-W_*\big[b_*^2pT_*D_0^2+
p b_*V_*(D_0+p/2)D_0^3\big].
\end{aligned}
\]

These are \(D_0^{d+4}A_i(p/D_0)\). I checked the degrees and orders at zero, divided by \(81x^4\), and compared the resulting rational coefficients with every entry in `output/certificate.txt`, lines 3 and 7.

| Polynomial | Degree of \(H_i\) | Order at zero | Positive coefficients after division | Minimum | Index of minimum |
|---|---:|---:|---:|---:|---:|
| \(H_1\) | 30 | 4 | 27 of 27 | \(67/320\) | 0 |
| \(H_2\) | 19 | 4 | 16 of 16 | \(227/4800\) | 0 |

All entries agreed. The positive leading coefficients equal \(C(3)\) for the respective transformed polynomials, so \(t=3\) is covered. The substitution covers every \(0<t<3\). The omitted point \(t=0\) corresponds to the excluded limit \(\lambda=1\) at fixed \(s>0\).

The release calculation also works directly. The degree bounds follow from \(\deg T=6,\deg b=2,\deg Z\le8\). The recurrence at `certificate.py` line 27 multiplies the current basis by \((t-k)/(k+1)\), and lines 31–35 implement the indicated polynomial substitution. The interpolation uses the full degree bounds before division by \(t^4\).

**PROVED — CORRECT.** At every root, \(\partial_t\log F<0\), \(\partial_\lambda\log F>0\), and \(dt/d\lambda<0\) at fixed \(s\). Thus every zero of \(F-1\) has strictly positive total derivative. The endpoint signs give existence. Two upward crossings would require a return from positive to nonpositive values between them, whose first zero could not have positive derivative. This proves uniqueness.

## 5. Origin threshold and ordering — CORRECT, PROVED

**Lines 124–142.** Since \(v=h+L\) and \(q=e^{-RL}\),

\[
E=L(1-e^{-RL})-h(e^L-1).
\]

For \(0<L\le w/2\), we have \(RL\le t/2\) and \(w=e^{-t/2}t/[2\sinh(t/2)]<e^{-t/2}\). Thus \(1-e^{-RL}<h\), proving \(E<0\). This includes \(u=w/2\). At \(\lambda=0\) the curvature test gives \(E>0\), and as \(\lambda\uparrow1\), \(u/w=\lambda/c\to1\), giving \(E<0\) near one.

At a zero of \(E\), we therefore have \(u<w/2\), \(\lambda<c/2\), and \(F>1\). The last inequality is precisely \(q>(1-hv)/(1+hv)\). At fixed \(t\), \(q_\lambda=aq\) and \(L_\lambda=-r\). Substitution of \(he^L=v-qL\) after differentiation gives

\[
E_\lambda=r(q-u)-qL
=rq\,[1-c+\lambda(1-e^{-\lambda a})].
\]

For \(c\ge2\) the bracket is strictly negative since \(\lambda<1\). For \(c<2\), \(t<c<2\), and

\[
t-a>\frac{t^2}{2+t}>\frac{t^2}{4}.
\]

Dividing by \(a\) gives \(c-1>c^2a/4>\lambda^2a\), as required.

**Lines 144–154.** For fixed \(\lambda\), \(L_t=d+u,\ h_t=-d,\ v_t=u,\ q_t=-vq\). Differentiating before imposing the root condition gives

\[
E_t=u+vqL-q(d+u)+de^L-he^L(d+u).
\]

At a zero this reduces to line 146 using \(h+wL=h^2+wv\). The coefficient of \(q\) is \(w-2u-(d/h)(h^2+wv)>0\). Inserting \(q_0=(1-hv)/(1+hv)\) for a lower bound and multiplying by \(1+hv\) gives

\[
(w-(1+w)u)\big[w+(1+w)d\big]
+u^2\big[w(1+2d)-hu\big].
\]

In particular, the substitution has the required strict direction. Direct expansion gives \(R^3K=R^2-t^2e^t=e^t(2\cosh t-2-t^2)>0\). The difference between the second bracket and \(2wK/(1+w)\) is \(h(w/(1+w)-u)>0\). Both terms are positive. Thus \(E_t>0\), and \(E_\lambda+E_t\,dt/d\lambda<0\) along fixed \(s\) at every zero. The endpoint signs and the downward-crossing argument prove uniqueness. At \(F=1\), §3 gives \(E>0\), so \(\lambda_{c_2}<\lambda_{c_0}\).

### Small-\(s\) interpretation — CORRECT, PROVED and COMPUTED

**Line 30.** I also checked the rounded first-order threshold approximations quoted from (5.36) and (5.39). Put \(m=1-\lambda\) in this paragraph only. Expanding \(w=1-t/2+t^2/12+O(t^4)\), \(u=\lambda e^{-t}\), and \(z=t-\lambda(1-e^{-t})\) gives

\[
\frac Et=m^2-\frac{e^m-1}{2}
+t\left[\frac{m(\lambda-m^2)}2+
(\lambda-\tfrac12)m+\frac{e^m-1}{12}
-\frac{e^m(\lambda-\tfrac12)}2\right]+O(t^2).
\]

At the nonzero root \(m_0\) of \(e^m=1+2m^2\) in \((0,1)\), the bracket becomes \(H=(6m_0^3-22m_0^2+18m_0-3)/12\). The leading term has derivative \(2m_0-e^{m_0}/2>0\) there. Indeed \(1+2m^2-e^m\) is strictly convex on \([0,1]\), starts at zero with negative slope, and is positive at one. Using \(t=2ms+O(s^2)\) and implicit differentiation gives

\[
\lambda_{c_0}=1-m_0+\frac{2m_0H}{2m_0-e^{m_0}/2}s+O(s^2).
\]

Numerical evaluation gives \(0.2591495702\ldots+0.1997257374\ldots s\) through first order. For the other threshold, expansion of \(F=hv\coth(z/2)\) gives the coefficient of \(t\) in \(F-1\) as \((4\lambda-1)/(6m)\). At \(\lambda=1/4\) its \(\lambda\)-derivative is \(8/9\), and the coefficient of \(t^2\) there is \(-23/192\). Hence \(\lambda_{c_2}=1/4+(207/1024)s+O(s^2)\). These agree with the source’s rounded approximations. The source’s numerical accuracy range is unnecessary for the theorem. [Bürger, §5.8, pp. 35–36](https://arxiv.org/pdf/2503.21403v2)

## 6. Iteration and the uniform neighborhood — CORRECT, PROVED

**Lines 158–170.** In either outer region, strict monotonicity propagates the pgf comparison from zero. At \(\lambda_{c_0}\), the common first iterate is positive and below \(q\), so the strict reverse inequality begins at generation two. At \(\lambda_{c_2}\), the strict pgf comparison holds even at zero by §3.

In the intermediate region, \(P_1>B_1\). If \(n\) is the first positive generation with \(P_n\le B_n\), then \(n\ge2\). If \(P_{n-1}\le x_*\), then

\[
P_n\ge M(P_{n-1})>M(B_{n-1})=B_n,
\]

a contradiction. Since \(P_j\) increases, all subsequent inputs exceed \(x_*\), and \(P_{j+1}<M(P_j)\le B_{j+1}\) whenever \(P_j\le B_j\). This covers a first equality as well as a first strict reversal. Continuity of the strict comparison at generation two at \(\lambda_{c_0}\) proves the left-neighborhood assertion.

The uniformity in \(n\) near \(\lambda_{c_2}\) needs a tail estimate. Strict convexity gives \(0<q-\phi(x)<\gamma(q-x)\) for \(x<q\), so \(A_n\) decreases strictly to a nonnegative limit. Also \(C_n=D/(1-q\gamma^n)>D\). At \(\lambda_{c_2}\), induction gives \(P_n\ge M^{\circ(n-1)}(P_1)\) for \(n\ge1\). Inverting the conjugacy gives the explicit estimate

\[
A_n\le
\frac{(1-q)J(P_1)}
{\gamma\,[1-\gamma^{n-1}J(P_1)]}.
\]

Its right side tends to \((1-q)J(P_1)/\gamma<D\), since \(J(P_1)<J(B_1)=\gamma q\). Thus some finite \(N\) has \(A_N<D\). Continuity preserves this strict gap and all strict comparisons through \(N\) on a common neighborhood. For every parameter there and every \(n\ge N\),

\[
A_n\le A_N<D<C_n.
\]

This proves the claim for infinitely many generations with a single neighborhood for each fixed \(s\). No uniformity as \(s\) varies is required.

**Line 172 — CORRECT, PROVED.** Set \(R_n^*=J(P_n)/\gamma^n\). Since \(J\) decreases, \(R_{n+1}^*-R_n^*\) has the opposite sign to \(f(P_n)\). The strictly increasing orbit tends to \(q>x_*\), so the sequence starts at \(q\), decreases, and eventually increases strictly, with at most one equal step. Its limit is \(\lim A_n/(1-q)\). Since \(J(B_n)/\gamma^n=q\), eventual strict reversal is equivalent to the limit exceeding \(q\). If the limit equals \(q\), the strictly increasing tail approaches \(q\) from below, and every positive generation still has the strict forward comparison. The criterion is mathematically exact. It supplies no finite stopping rule for detecting equality of the limit.

## 7. Numerical examples and programs — CORRECT, COMPUTED

**Lines 176–187, `offspring.py` lines 9–128.** I wrote an independent interval program using inversion of \(X\) and the exponential pgf. The release program instead sums the offspring law. My checks used integer endpoints in units of \(10^{-65}\), outward rounding of every operation, and the degree-80 exponential series with an added error of one unit on each side. For \(|x|\le2\), the absolute Taylor error is at most \(8\cdot2^{81}/81!<10^{-65}\).

I bracketed the smaller root of \(y-e^{c(y-1)}=0\) between \(0\) and \(0.9\) by strict signs. For each iterate I inverted \(X\) separately at both ends of the current interval, using \([-0.1,0.9]\) as the initial bracket. The extension to negative \(y\) permits a strict bracket at input zero. All bisections used certified endpoint signs, with final widths at most \(10^{-49}\) for point inputs. I used

\[
q=e^{\mu(r-1)},\qquad
\gamma=\frac{\mu q}{e^{\lambda(1-r)}(1-\lambda r)},\qquad
\phi''(q)=\frac{\gamma^2}{q}
\left[1+\frac{\lambda}{\mu}
\left(1+\frac1{1-\lambda r}\right)\right].
\]

The following outward enclosures at \(s=3/10\) are in units of \(10^{-9}\).

| \(\lambda\) | Quantity | Lower | Upper |
|---:|---|---:|---:|
| 0.3059587 | \(f''(q)\) | 41 | 42 |
| 0.3059589 | \(f''(q)\) | −44 | −43 |
| 0.3143253 | \(f(0)\) | 11 | 12 |
| 0.3143255 | \(f(0)\) | −13 | −12 |

Continuity and the proved uniqueness give both strict brackets at lines 178–179. The entire iteration ranges I checked were as follows.

| \(\lambda\) | Generations | Signs of \(P_n-B_n\) | Certified lower bound on \(\min |P_n-B_n|\) over that range |
|---:|---:|---|---:|
| 0.305 | 1–40 | All positive | \(1.17\times10^{-8}\) |
| 0.308 | 1–26 | All positive | \(2.131\times10^{-7}\) |
| 0.312 | 1–7 | \(+,+,+,-,-,-,-\) | \(9.1996\times10^{-6}\) |
| 0.315 | 1–40 | All negative | \(9.7\times10^{-9}\) |

At \(\lambda=0.308\), I obtained

\[
\begin{aligned}
0.747909522065&\le q\le0.747909522066,\\
0.769633286061&\le\gamma\le0.769633286062,\\
0.188503949926&\le A_{26}\le0.188503949927,\\
0.188540868869&\le D\le0.188540868870.
\end{aligned}
\]

Thus the finite check covers every generation before the tail estimate applies, and \(A_{26}<D\) proves the strict forward comparison forever. At \(\lambda=0.312\), \(P_3-B_3\) lies between \(9.19\times10^{-6}\) and \(9.21\times10^{-6}\), and \(P_4-B_4\) lies between \(-1.16\times10^{-5}\) and \(-1.15\times10^{-5}\). The one-way reversal argument applies from generation four. Both parameters lie strictly between the certified thresholds.

### Audit of the released calculation — CORRECT, PROVED and COMPUTED

* **`offspring.py`, lines 18–35.** The Taylor sums through degrees 43 and 44 give lower and upper bounds for \(e^{-x}\) by the sign of the remainder. The loop multiplies the exponential enclosure by that of \(e^{-\lambda}\) before applying each exact rational prefactor. All factors used in these multiplications are nonnegative.
* **Lines 38–67.** For \(j=0,1,2\), the ratio of consecutive majorants for \(k\ge380\) is at most \((4/5)(381/380)^2<1\). The omitted mass is at most one, so the single maximum weight bounds the entire omitted expectation. The Horner loop ends at \(k=j\), giving the correct power \(x^{k-j}\). The initial upper sign excludes the fixed point at one, and ambiguous midpoint signs cause an error rather than an uncertified update.
* **Lines 84–117.** The expressions enclose \((1-q)f''(q)\) and \((1-q\gamma)f(0)\) after scaling. The comparison numerator is \(P_n-q+q(1-P_n)\gamma^n\). Its derivatives in \(P_n,q,\gamma\) have signs \(+,-,+\) on the relevant ranges, justifying the chosen corners. The upper bound on \(A_{26}\) uses the upper \(q\), lower iterate, and lower multiplier. The lower bound on \(D\) uses \(q_{\rm lo}(1-q_{\rm hi})\). Both round in the required directions.
* **Lines 120–142 and `certificate.py`, lines 44–58.** The bracket indices select the correct tests. The example lengths agree with the paper and saved output. The negative controls reject the specified altered slopes and sign strings. I verified all seven entries of `SHA256SUMS` and ran the two released programs sequentially with bytecode writing disabled. Both exited successfully and reproduced their respective saved outputs byte for byte.

## What failed

**PROVED — WRONG as a universal claim in the source.** The predicted large-generation reversal for every intermediate \(\lambda\) fails. The complete example is \(s=3/10,\lambda=77/250,\mu=2249/2500\) with one initial individual. The brackets place it inside the transition interval, the first 26 gaps are strictly positive, and \(A_{26}<D\) forces every later gap to be positive. The proof in §6 establishes an interval of such counterexamples for every \(s>0\). [Bürger, §5.8, p. 37](https://arxiv.org/pdf/2503.21403v2)

I found no mathematical gap or false theorem claim in the reviewed release. My first independent interval implementation failed when a midpoint overlapped an interval-valued input. I corrected it by bisecting the two input endpoints separately and reran the complete ranges reported above.

## What I did not check

I did not compare the journal text with the cited preprint, inspect the supplementary Mathematica notebook, or verify the source’s full series expansions and claimed numerical accuracy range. I checked the first-order threshold approximations separately. I did not establish uniqueness of a parameter separating the two iteration behaviors or a finite decision procedure for the limiting equality case. I did not run `run_checks.sh` in the read-only release directory because it creates a temporary directory there. I verified its manifest and ran both programs individually, comparing their output in memory.
