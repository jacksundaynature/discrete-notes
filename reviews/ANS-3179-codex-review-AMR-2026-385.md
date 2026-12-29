# Referee report on *Maximum survival probability at fixed kernel mass*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-385](../papers/kernel-survival/paper.md), version 1, in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee checked the two-type reduction and the optimizer argument. The overlap reviewer independently rebuilt the concave hull and matched the four grid values. No proof repair was required. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `3c7e6f96d915d452cbf8489d828a4a9d0382542800aca10da358d205373ab978`.

CORRECT

**PROVED — CORRECT overall.** The chord formula answers Question 7.1 as stated. The maximum is attained at exact mass by a bounded kernel with at most four type classes. The uniform approximation, the characterization of all optimizers for \(a\ge a_*\), the small-mass expansion, and the strict comparison at \(a=1/5\) all follow. I found no mathematical gap or counterexample.

**COMPUTED — CORRECT.** My independent programs reproduced all four grid chords and displayed values, the two threshold estimates, and the three-type checks. All three distributed programs also reproduced their saved outputs exactly.

**OPEN.** The paper leaves the sharp threshold and the possible necessity of two components unresolved. The proofs and finite checks support the stated scope.

## PROVED — Source and scope

**CORRECT — `paper.md:9–17, 36, 217–218`.** I checked the definitions and Question 7.1 in the cited version. The constraint is exact \(L^1\) mass \(a>0\), the kernels are symmetric, nonnegative and individually essentially bounded, and the objective is the probability that the branching tree is infinite. There is no common upper bound, connectedness condition, or restriction to a prescribed finite type space. The root distribution and Poisson offspring intensity agree. In particular, the question explicitly uses tree survival, so allowing disjoint components is legitimate. [Hladký, Hng and Limbach, §1.1, p. 4](https://arxiv.org/pdf/2408.02528v3#page=4) and [§7.3, Question 7.1, p. 44](https://arxiv.org/pdf/2408.02528v3#page=44).

The comparison in line 36 is accurate. With positive weight \(h\) occurring with probability \(w\) and the remaining weight zero, the mean is \(wh\). The product kernel on the positive class has value \(h^2/(wh)=h/w\), hence degree \(h\) there and zero elsewhere. This is a regular component with possible isolates, covered by the bound at lines 192–194. The barely supercritical comparison in the source uses a kernel-dependent critical multiplier. [Britton and Trapman, Theorem 3.1](https://arxiv.org/pdf/1010.0524#page=6) and [Hladký, Hng and Limbach, §7.3](https://arxiv.org/pdf/2408.02528v3#page=44).

## PROVED — Theorem 1 and the abstract

**CORRECT — Survival and realization, lines 19–34 and 42–52.** Truncating at the essential bound changes offspring intensities only for a null set of parent types. The root avoids that set almost surely, and every unaffected parent gives it zero offspring intensity. Induction over generations justifies the truncation. Every generation is then finite almost surely. Poisson thinning gives the probabilities of reaching generation \(n\) by iterating \(f\mapsto P(T_Wf)\) from one. Their decreasing limit is survival, bounded convergence gives the fixed-point equation, and monotonicity makes this the greatest fixed point.

For \(0<t\le u\), put \(p=P(t),q=P(u),r=t/q,d=u/p\). On parts of weights \(d/(r+d)\) and \(r/(r+d)\), the cross value \(r+d\) gives offspring means \(r,d\). The proposed probabilities solve both equations. Strict concavity of \(P(rP(dx))\) and its zero value at zero imply strict decrease of its ratio to \(x>0\), so the positive solution is unique. Direct averaging gives
\[
 B=\frac{2rd}{r+d}=\frac{2tu}{tp+uq},\qquad
 S=\frac{dp+rq}{r+d}=\frac{pq(t+u)}{tp+uq}.
\]
This includes \(t=u\). Scaling a component of weight \(w>0\) by dividing its kernel by \(w\) cancels the change in its integration measure. Each finite mixture is bounded, even when a positive weight is very small.

**CORRECT — Edge decomposition, lines 56–77.** Write \(t_x=T_Wf(x)\), \(p_x=f(x)\), and \(D=\{t_x>0\}\). For almost every \(x\notin D\), nonnegativity forces \(W(x,y)=0\) for almost every \(y\in D\). Symmetry gives the reverse cut. On \(D^2\), the two marginals of \(d\rho=W p_xp_y\,d\mu^2\) have density \(p_xt_x\). Consequently the symmetrized reciprocal weighting in line 65 integrates to \(\mu(D)\). More directly,
\[
 B\,d\nu=W\,d\mu^2,\qquad
 S\,d\nu=\tfrac12(t_x^{-1}+t_y^{-1})\,d\rho.
\]
The first identity follows by cancelling \(t_xp_x+t_yp_y\). Integrating the second using the marginals gives \(\int_D p_x\,d\mu\). All divisions occur on \(D^2\), and Tonelli justifies the integrals without a positive lower bound on \(t_x\). Adding the origin handles \(D=\varnothing\) as well as partial extinction. Mass inside \(D^c\times D^c\) can indeed be omitted under the relaxed budget.

**CORRECT — Supporting line, lines 81–87.** For \(b<a<d\), interpolation at \(a\) gives
\[
 (a-b)(w-H)\le(d-a)(H-s).
\]
Each right-hand slope \((H-s)/(a-b)\) is nonnegative, with \(H/a\) available from the origin. Costs above \(a\) exist because the diagonal is unbounded. Thus the nonnegative slope chosen in line 87 is finite and satisfies both sets of inequalities. At cost \(a\), singleton feasibility suffices. Integrating the resulting affine bound gives at most \(H\) for every probability distribution with mean cost at most \(a\).

**CORRECT — Attainment and exact budget, lines 89–103.** An endpoint whose cost diverges has weight at most \(a/B\), so its contribution to survival vanishes. Discarding it saves any residual cost. At bounded cost, \(t\le B\) and \(S\le2P(t)\) handle \(t\to0\), even if \(u\to\infty\). Finite positive limiting parameters give ordinary continuity. The remaining limit is \((2t_0,P(t_0))\) for \(t_0>0\) and \(u\to\infty\). Choosing \(U>t_0\) with \(Ue^{-U}<t_0P(t_0)\) makes
\[
 P(U)+t_0P(t_0)/U>1,
\]
so the finite pair costs less and has strictly greater survival. These replacements preserve feasibility by nonnegativity of the discarded costs and convergence of the other weighted costs.

Taking \(t_0=a/2\) proves positivity for every \(a>0\). With slack, scaling both parameters of any positive-weight, positive-survival component slightly upward strictly increases its survival by line 101 and preserves feasibility by continuity. Thus the maximum has exact cost. Two positive pairs use four classes, and a pair plus the origin uses three. The abstract’s construction and attainment claims follow.

## PROVED — Finite evaluation

**CORRECT — Lines 105–121.** The feasible grid weights form a compact simplex cut by a cost inequality. With three positive weights there is a nonzero variation preserving their sum and cost. Choose its sign to make the objective nondecreasing and continue until a weight vanishes. With two weights the feasible interval has endpoints given by affordable singletons or a budget-crossing chord. This also covers equal costs and budgets above the whole grid.

Discarding \(t<\delta\) loses at most \(2\delta\) by \(S\le2P(t)\). Capping preserves each probability by a factor at least \(Q\). Since \(2/B=q/t+p/u\), cost increases by at most \(1/Q\). In the harmonic mean \(S=(t+u)/(t/q+u/p)\), changing probabilities first retains a factor \(Q\). Capping only \(u\) then reduces the relative weight of the smaller probability \(p\). Capping both makes the probabilities equal. Rounding upward multiplies the denominator by at most \(r\) and does not decrease the numerator, while cost increases by at most \(r\). Scaling the retained weights by \(Q/r\) restores feasibility. Therefore
\[
 G(a)\ge (Q/r)^2(M(a)-2\delta),\qquad
 0\le M(a)-G(a)\le2\delta+1-Q^2/r^2.
\]
The proposed sequence makes this bound tend to zero independently of \(a\).

## PROVED — Theorem 2

**CORRECT — Diagonal and threshold, lines 125–134.** With \(p=P(v)\),
\[
 A'(v)=\frac{p-ve^{-v}}{p^2}>0,\qquad
 \lambda=\frac{P'(v)}{A'(v)}=\frac{p^2}{e^v-1-v}.
\]
Differentiating gives the displayed derivative. Its sign is negative because the bracket vanishes at zero and has derivative \(-2(e^v-1)^2\). Hence each tangent strictly majorizes the other diagonal points. For \(c=p-\lambda v/p\), the inequality \(c\ge\lambda\) reduces to \(e^v+e^{-v}\ge2+2v\). Strict convexity and the initial negative derivative yield exactly one positive crossing. At and above it, \(0<\lambda\le c<1\).

**CORRECT — Off-diagonal inequality and equality cases, lines 136–160.** Integrating \(x^z(x-1)^{1-z}\) gives \(K(x)\). The integrand’s second derivative is negative for \(0<z<1\). For \((x-1)g_z=x^2h(1/x)\), put \(\alpha=2-z\in[1,2]\). Then
\[
 h'''(s)=\alpha(\alpha-1)(2-\alpha)(1-s)^{\alpha-3}\ge0.
\]
The second derivative in \(x\) therefore starts at 2 in the limit \(s=1/x\downarrow0\) and increases weakly with \(s\). Integration gives \(((x-1)K)''\ge2\). Since \(1-c>0\), it follows that \(F''<-2c\).

For \(x=1/p,y=1/q,m=(x+y)/2\), direct multiplication reduces the support inequality to \(F(x)+F(y)\le2\lambda xy\). Strict concavity of \(F(x)+cx^2\) gives
\[
 F(x)+F(y)\le2F(m)-\tfrac c2(x-y)^2
 \le2\lambda m^2-\tfrac\lambda2(x-y)^2
 =2\lambda xy.
\]
The first inequality is strict off the diagonal even at \(c=\lambda\). The diagonal tangent has unique contact \(t=u=v\), and the origin has strict slack. Equality forces full active measure and contact almost everywhere under \(\nu\). Equivalence with \(\rho\) on \(D^2\) and its positive marginal density on \(D\) give \(t_x=v\) almost everywhere. Thus \(f=p\) and \(T_W1=v/p=a\). Conversely constant degree preserves constant iterates from one, yielding the unique positive scalar solution since \(a>1\). This proves both directions at the endpoint as well.

## PROVED — Theorem 3 and the strict example

**CORRECT — Upper bound, lines 164–188.** Direct substitution gives
\[
 2s/b=pq/t+pq/u,\quad s=p+\frac{bp(q-p)}{2u},
 \quad t=\frac{bq/2}{1-bp/(2u)}.
\]
The last denominator is positive since \(bp/(2u)=tp/(tp+uq)<1\). Integrating \((1-p)^z\le1-zp\) gives \(2s/b\le1-e^{-t-u}\).

Let \(L=\log(1/b)\). For \(u\le L-2\log L\), the deficit from \(b/2\) is at least \(e^{-b}b^2L^2/2\), eventually larger than \(b/2-P(b/2)\). Otherwise \(u\ge L-2\log L\), so \(p\le t\le b\) gives \(t\le b/2+O(b^3/L)\) uniformly. The extra term in \(s\) is at most \((1/4+o(1))b^2/L\). This proves the local majorant \(g\) for each fixed \(C>1/4\). Its second derivative tends to \(-1/4\), ensuring concavity near zero.

For \(b\ge\epsilon\), a sequence with \(2s/b\to1\) forces \(u\to\infty\), then \(p/t\to1\), hence \(t\to0\) and \(b\le2t/q\to0\), a contradiction. The tangent to \(g\) at sufficiently small \(a\) thus dominates the entire set, since its slope tends to \(1/2\) and its intercept is nonnegative. This step controls mixtures containing distant endpoints.

**CORRECT — Lower bound, line 190.** With \(L=\log(1/a)\), choose \(u=L+2\log L,\ t=aq/2\). Then \(q=1-a/L^2\), \(b=a/(1+ap/(2u))\le a\), and \(p-P(a/2)=O(a^2/L^2)\). The remaining term satisfies
\[
 \frac{bp(q-p)}{2u}\frac{L}{a^2}\longrightarrow\frac14.
\]
Theorem 1 allows the unused budget. Together with \(C\downarrow1/4\) this proves the claimed coefficient.

**CORRECT — Example, lines 192–194.** At \(t=1/10,u=10\), \(p>1/11\) and \(10^5/5!+10^6/6!>1100\). Hence \(q+tp/u>1\), giving \(b<1/5\) and \(s>1/11\). Scaling the cross values by \((1/5)/b\) fills the budget monotonically. For regular components the function \(-\log(1-p)-9p^2/4\) has derivative of sign \(+,-,+\) on the intervals cut by \(1/3,2/3\). Its minima to compare are \(0\) and \(\log3-1>0\). Therefore every mixture of regular components has survival at most \(4a/9=4/45<1/11\).

## COMPUTED — Independent checks and release audit

**CORRECT — `paper.md:198–207`, `grid.py:4–39`, `verify.py:4–61`.** I formed the grid from the offspring means and type proportions, sorted by cost, and constructed the upper convex hull by successive turn tests. I then recomputed the bracketing endpoints by survival iteration and scanned every pair for the direct residual \(c+\lambda B-S\) using 65-digit decimal arithmetic. The final two grid arguments were approximately \(9.9373537232\) and \(10.0367272605\). The 927 arguments yield \(927\cdot928/2=430{,}128\) pairs plus the origin.

| Budget | Left | Right | Independent survival | Minimum slack away from the two endpoints, excluding origin |
|---:|---:|---:|---:|---:|
| 0.2 | (462, 871) | (463, 871) | 0.09651451403435 | \(1.074\cdot10^{-7}\) |
| 0.5 | (554, 842) | (555, 842) | 0.23089559674963 | \(4.999\cdot10^{-7}\) |
| 1 | (626, 807) | (627, 806) | 0.43553652676488 | \(1.194\cdot10^{-6}\) |
| 2 | (741, 741) | (741, 742) | 0.79681101509765 | \(8.877\cdot10^{-6}\) |

All slopes and intercepts were positive. Both endpoint residuals had absolute value below \(10^{-33}\) in each case, so lowering the intercept by \(10^{-6}\) failed already at contact. The eight endpoint iterations reached the \(10^{-35}\) target in 38–88 steps. Newton iteration from \(1.6\) gave \(v_*\approx1.616137513774314\) and \(a_*\approx2.016805234678868\). The reported rounding agrees, including the close case at budget \(0.5\).

**CORRECT — `paper.md:209`, `edges.py:5–44`.** I enumerated all \(2^6=64\) symmetric matrices, used unordered edges with off-diagonal multiplicity two, and recovered each component’s weight from its mass divided by \(2rd/(r+d)\). The longest iteration took 58 steps. Maximum absolute discrepancies for active weight, active mass and survival were respectively \(1.34\cdot10^{-15}\), \(1.78\cdot10^{-15}\) and \(1.34\cdot10^{-15}\) or less.

For a complete negative control, use weights \((0.2,0.3,0.5)\) and
\[
 W=\begin{pmatrix}8&8&8\\8&8&0\\8&0&0\end{pmatrix}.
\]
Direct survival was \(0.893005085536311\). Equal-side averaging gave \(0.934860829699695\), an absolute error of about \(0.041856\).

**CORRECT — Release consistency.** I verified all nine SHA-256 entries and ran the three distributed programs sequentially with captured standard output. Each output matched its saved file byte for byte.

## What failed

The deliberately incorrect equal-side averaging and all four lowered supporting lines failed as intended. I found no failed theorem, missing boundary case, unsupported abstract claim, or numerical discrepancy requiring repair.

## What I did not check

I did not certify the decimal results by interval arithmetic, formally mechanize the proofs, or run the shell wrapper itself, which creates a temporary directory in the read-only release. I checked its digest and output comparisons separately. I did not audit the historical search log at line 215, reprove the external random-graph results, determine the least regularity threshold, or decide whether some mass requires two components.
