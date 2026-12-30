# Referee report on *The two possible limits of the edge-reinforced branching random walk on a triangle*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of version 1 of [AMR-2026-387](../papers/reinforced-triangle/paper.md), version 1 in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee checked the vertex and balanced-edge arguments. The overlap reviewer confirmed that the draft follows the source equations where the prose reverses a direction. No further proof repair was required. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `8c453ee5d44d9d563a1ce761a59aff9e872f9312646bc9464add6b4793940aaa`.

CORRECT

**PROVED — CORRECT overall.** Under the stated assumptions, scenarios (2), (4) and (5) have probability zero. The proof covers both zero and nonzero limiting imbalance at a simplex vertex, including the extreme amplitude \(1\). The two surviving scenarios are (1) and (3), each with positive probability. This conclusion uses Theorems 1 and 3 of the source and its positive-probability result. I found no missing mathematical step requiring a change in the theorem or proof.

**COMPUTED — CORRECT.** My independent calculation reproduced all 10,125 rational cases, including 9,252 unequal-density cases, and verified the loss coefficients and the corrected vertex expansion directly from the six directed moves. All three supplied programs also reproduced their saved outputs exactly.

## 1. PROVED — CORRECT. Model, conjecture and conclusion

**`paper.md`, lines 9–24, 437, 443–445.** I compared the model, the five scenarios, the conjecture and the invoked results with §1.1, pp. 1–3 of [Giambartolomei and Sidorova, *Edge-reinforced branching random walk on a triangle*, arXiv:2509.17777v1](https://arxiv.org/pdf/2509.17777#page=3).

The assumptions agree, including the positive total initial population, allowance for empty individual vertices, strictly positive real initial weights, absence of extinction, finite second moment, and simultaneous reinforcement. The source's Theorem 1 gives the parity limits used in the paper. Its Theorem 3 supplies the growth of each raw weight. The sentence following its Theorem 2 explicitly gives positive probability for (1) and (3). Even the displayed Theorem 2 suffices once the exclusions have been proved.

There is an indexing slip in the **source** on p. 2. Its prose following (1.1) sends \(B^{(i)}\) to \(i\ominus1\), whereas (1.1)–(1.3) send it across edge \(i\ominus1\) to \(i\oplus1\). For example, from vertex 1 the choice with numerator \(T^{(3)}\) crosses edge 3 and arrives at 2. Equation (1.3) counts \(B^{(1)}\) at 2. The transition matrix on p. 2 agrees with the equations. The reviewed paper uses this consistent convention throughout. [Source, pp. 1–2](https://arxiv.org/pdf/2509.17777#page=2)

The title and opening theorem describe the two surviving types of limit correctly. The population in scenario (3) approaches a two-cycle in the specified parity sense.

## 2. PROVED — CORRECT. One-generation map and stochastic errors

**Lines 28–56, equations (1)–(3).** For distinct \(i,j,k\), the fraction moving from \(i\) to \(j\) is \(\pi_i p_k/(1-p_i)\). Summing by edge and by destination gives the first two equations of (1). A child crosses edge \(i\) exactly when it neither starts nor ends at \(i\), so
\[
p_i(1+w_i)=1-\pi_i-\widehat\pi_i'.
\]
Subtracting the updated equilibrium gives \(\widehat v_i'=-v_i-cp_iw_i\). Since \(Mq=q\) and \(Mv=-v-(p_iw_i)_i\), this is \(cMv-rv\).

Two distinct columns of \(M\) have a common destination with both probabilities at least \(\min p_i\). Their \(\ell^1\) distance is at most \(2(1-\min p_i)\). Averaging over the normalized positive and negative parts of \(v\) gives the claimed contraction. Its coefficient for \(\widehat v'\) is \(1-c\min p_i\).

For the population martingale, the expected squared increment at generation \(n\) is \(N_0\mathop{\mathrm{Var}}\nolimits(Z)\mu^{-n-2}\). The limit has the original mean, and for one ancestor its zero probability satisfies \(u=\mathbb E u^Z\). For \(0<u<1\) the right side is strictly smaller than \(u\), since \(Z\ge1\) and \(\mathbb P(Z>1)>0\). Preservation of the mean excludes \(u=1\). Consequently \(N_n/\mu^n\) has a strictly positive finite limit almost surely. Summing \(T_n=T_0+\sum_{j=1}^nN_j\) gives \(T_n/\mu^n\to\lim(N_n/\mu^n)/\rho\).

The recursion at line 41 has orthogonal centered increments with variances \(O(\mu^n)\), so \(\mathbb E(N_n-\rho T_n)^2=O(\mu^n)\). Dividing by \(T_n/\sqrt{N_n}\) proves tightness at the asserted scale. For any \(0<\epsilon<1/2\), the probability of exceeding \(\mu^{(1/2+\epsilon)n}\) in absolute value before division is summable. This gives the almost sure exponential estimate.

A group of moves with per-child success probability \(p_*\) has variance per parent at most \((\mu+\mathop{\mathrm{Var}}\nolimitsZ)p_*\). Summation and conditional Chebyshev give failure probabilities \(O(n^{-2})\) for the stated bounds, including when restricted to histories satisfying the mean bound. Countably many integer bounds suffice. Dividing by \(Tp_i\) costs \(O(n/\sqrt{Tp_i})\), smaller than every inverse power by Theorem 3. The unscaled errors are exponentially small. Summing the contraction with these summable errors proves (3).

## 3. PROVED — CORRECT. Necessary rates on a balanced open edge

**Lines 60–83.** I obtained the displayed \(b'\) identity using
\[
y w_2=-b-x(d_3-1/2).
\]
The denominators \(x+z,x+y\) stay bounded away from zero on the chosen tail. Thus \(d_3-d_2=O(x|a|+|b|)\), and (3) gives \(\sum x|a|<\infty\). The stable recursion for \(b\) gives \(\sum|b|<\infty\), whence \(\sum|a'+a|<\infty\). Pairing consecutive terms bounds the partial sums of \(a\).

If \(\sum a^2<\infty\), the log expansion at line 80 would have bounded partial sums, impossible since \(x\to0\). The indices with \(|a|<1/n\) or \(|a|<|b|\) contribute a finite square sum. At a late remaining index \(n\), if \(|a_{n+i}|\ge\nu_0^i/n\), the exponential error relative to this bound is at most \(Cne^{-\gamma n}(e^{-\gamma}/\nu_0)^i\). This is uniformly small. The two recursions then preserve \(|b|\le|a|\), reverse the sign of \(a\), and give the next lower bound. Hence \(|a'|/|a|\to1\), and division of the stable recursion by \(x'|a'|\) gives \(b=O(x|a|)\).

**Lines 85–111, equation (4).** At \(x=0\) direct summation gives
\[
(a',b',t')=(-a,-\rho(1/2+a)b,t-\rho b).
\]
Write \(D(t)=1/(1-t)-1/t\). The coefficient of \(b\) in \(P'/P\) at \(x=a=b=0\) is \(\rho D(t)-(1+r)\lambda(t)=0\). With \(x=b=0\) the ratio is \((1-2\rho a)e^{2\rho a}=1-2\rho^2a^2+O(a^3)\). It equals one along \(a=b=0\). Taylor expansion first on the face and then in \(x\) therefore gives precisely the stated remainder ideal for \(R_1/P\). Expanding \(k(a+cxw)^2\) gives the second list and coefficient \(4c\).

For completeness, put \(M_n=\sup_{j\ge n}P_j\). The \(Q\) loss gives eventual monotonicity and
\[
\sum_{j\ge n}P_jQ_j\sim Q_n,\qquad
\sum_{j\ge n}P_j\sqrt{Q_j}=O(\sqrt{Q_n}).
\]
The second estimate follows by dividing the loss by \(\sqrt{Q_j}+\sqrt{Q_{j+1}}\). The \(P\) loss now yields
\[
|P_n-Q_n|\le o(1)Q_n+C M_n\sqrt{Q_n}.
\]
Taking the supremum over the tail gives \(M_n\le(1+o(1))Q_n+C M_n\sqrt{Q_n}\), hence \(M_n\le2Q_n\) eventually. Substitution gives \(P_n/Q_n\to1\). Differencing \(1/Q_n\) gives increments tending to one, proving all of (4).

## 4. PROVED — CORRECT. Vertex reduction and boundary estimates

**Lines 115–170, equations (5)–(7).** The alternating relabelling makes \(d\) converge by Theorem 1. The predicted arrival fraction at 1 is \(su\), with \(u\le1/x\). The lower bound \(s'/s\ge1-q_{n+1}^*\) and the arrival estimate bound \(H'\). Both individual small edge multipliers are then bounded below by \(1-\rho\) in the deterministic map, and their relative errors are super-polynomially small. Taking their log ratio is valid even if \(t\) tends toward an endpoint.

Solving normalization gives
\[
B=\frac{1-sH-(1-z)d}{2-s},\qquad C=B+d.
\]
This gives \(B+C-1=-sw/x\) and \(w=(L+Rd)/(1+s/(2x))\). The updated \(H\) is \(u/G\), and the relabelled ratio is \(1-t-\rho f d/G\). These yield the scaled equations in (5). The denominator paired with \(xC+zH\) is \(1-y'\) **before** relabelling, as required.

For the endpoint estimate in (7), set \(T_*=t+\rho f d/G\). The two updated densities before relabelling differ from \(C,B\) by at most
\[
O(s|w|+z|d|),\qquad O(s|w|+y|d|),
\]
respectively. Their coefficients in the next \(u\) are \(1-T_*,T_*\). Since \(T_*=O(t)\) and \(1-T_*=O(1-t)\), the combined error is \(O(s|w|+sf|d|)\). The principal part is
\[
T_*B+(1-T_*)C=B+C-u-\rho f d^2/G.
\]
Adding \(H'=u/G\) and subtracting one gives (7).

The first sum in (6) follows from (3) because \(sf\le\min(y,z)\) and the two large denominators in \(B,C\) are uniformly positive. Multiplying (7) by \(s\) gives a contraction of \(s|w|\) with coefficient at most \(\rho/x+O(s)<1\) eventually and summable forcing. Dividing by \(G\) instead gives contraction of \(|w|\) since
\[
\frac{\rho u}{G}\le\frac{\rho u}{1-\rho+\rho u}<1
\]
uniformly for bounded \(u\). If \(\sum f d^2\) were finite, this would give \(\sum|w|<\infty\), hence summable absolute log increments of \(s\), contradicting \(s\to0\). This establishes (6) without assuming comparable small weights.

## 5. PROVED — CORRECT. Positive limiting imbalance

**Lines 174–191.** The case \(D_*=1\) needs the zero-input argument given at line 182. For \(0<D_*<1\), the two limiting input maps contract in \(\log H\) on the compact positive output interval. A two-sided bounded orbit for alternating extreme inputs is therefore unique by iteration from the past. When \(D_*=1\), every low input forces the next \(H\) to zero and the high input then gives one.

For high and low outputs \(h_+,h_-\), cross multiplication gives
\[
(1-\rho)(h_+-h_-)
=c_*-b_*-\rho(c_*h_+-b_*h_-).
\]
Each output is at most one. If \(h_+\le h_-\), the right side is at least \((c_*-b_*)(1-\rho h_+)>0\), a contradiction. Thus the two-step log-odds drift is strictly outward at either extreme. Uniformity follows by taking a contrary sequence of late indices with diverging absolute log odds and extracting a two-sided limit at each fixed offset. Escape would imply geometric decay of \(f\), contradicting (6).

For bounded odds the limiting \(H\) is bounded away from zero, including when \(b_*=0\). Substituting \(\xi=-J(H)/2\) gives the stated continuous self-map of \([0,1]\). Relative to a fixed point, opposite signs in the two coordinates reverse at each step and strictly enlarge the absolute first gap. A positive lower bound on this gap forces a positive lower bound on the next second gap by strict monotonicity and compactness. The first gap would then grow without bound. A single zero gap leads to opposite signs.

For same-sign gaps, let \(\theta<1\) bound the three Jacobian magnitudes \(A,B_*,C_*\) on the compact rectangle. The absolute second gap after one step is at most \(\theta\) times the old maximum, and the first is at most that maximum. Since opposite signs are excluded on the whole orbit, after a second step both gaps are at most \(\theta\) times the original maximum. Iteration from the past proves equality. This validates the convergence claim.

Taking limits in (7) gives \((g_*+\rho u_*)w_*=-\rho f_*D_*^2<0\), and positivity of \(H_*+u_*\) gives \(1/\mu<g_*<1\). The characteristic polynomial is \((X+1)(X+C_*)-AB_*\). It is negative at \(-1\) and positive at \(1\), proving the asserted eigenvalue locations.

## 6. PROVED — CORRECT. Vanishing limiting imbalance

**Lines 195–217, equation (8).** The contraction in (7) gives \(w,L\to0\). Denote the individual multipliers by \(G_y,G_z\). They are \(G+\rho(1-t)d\) and \(G-\rho t d\). Thus
\[
G_yG_z=G^2-2\rho RdG-\rho^2 f d^2.
\]
Equation (7) gives
\[
GG'-G_yG_z=2\rho RdG-\rho(G+u)w+
O(s|w|+sf|d|+e_n).
\]
The square cancels exactly. Using \(R'=-R-\rho f d/G+O(e_n)\), \(f'=fG_yG_z/G^2+O(e_n)\) and the density estimate for \(d'-d\) gives (8). In replacing denominators by one, \(w'=O(|w|+fd^2+sf|d|+e_n)\) suffices.

On a late interval with \(|R_j|\ge\epsilon\), the difference of \(R_j^2+R_{j+1}^2\) at successive indices is \(2R_j(R_{j+2}-R_j)+(R_{j+2}-R_j)^2\). The leading lower bound is \(4\rho^2\epsilon^2 f_jd_j^2\). The mixed error sums to at most \(\sup_{j\ge n}|d_j|\sum|w_j|\), absorbed using line 167 and (6). The other error tails tend to zero uniformly in the endpoint. Since successive squares differ by \(o(1)\), an excursion from \(2\epsilon\) to below \(\epsilon\) would lose at least \(6\epsilon^2-o(1)\) in the two-square sum. Indefinite residence above \(\epsilon\) contradicts (6). Hence \(R\to0\).

Now \(s'/s\to1\) and the small edges are comparable, so dividing exponential errors by \(s\) still gives exponential errors. Differentiating the two density fractions at \(s=0\) gives the coefficient on line 213. Its linear part is \(-cd/2\). At \(L=d=0\) the density difference stays zero for all \(s,R\), which justifies the stated factored remainder.

If the simultaneous lower bound on \(|d|\) and upper bound on \(|L|/|d|\) failed eventually, one would have \(|d|\le1/n+|L|/\epsilon\). The \(L\) recursion would force \(L,d=O(1/n)\), contradicting (6). The same geometric lower-bound induction as on the edge now gives fixed sign and \(d'/d\to1\). Dividing the stable recursion by \(|d'|\) yields \(L=o(d)\), and hence
\[
|d|-|d'|=(c/2+o(1))s|d|.
\]
This proves eventual decrease and the tail estimate on line 220.

**Lines 223–246.** Going backwards \(i\) steps, choose \(A_0>1\) with \(r_1A_0^2<1\). Then \(|d_{n-i}|\le A_0^i|d_n|\) and \(|R_{n-i}|\le |R_n|+CiA_0^i|d_n|\). Geometric summation gives \(L=O(|Rd|+d^2)\). Inserting this into (5) gives
\[
L'+R'd'=-r(L+Rd)+O(d^2+s|d|).
\]
Since both successive ratios tend to one in absolute value, the geometric sum gives the second estimate at line 227.

The two-step log-odds difference is \(J_d(L)-J_{d'}(L')+O(s|d|+e^{-\gamma n})\). Its leading term is \(2\rho^2Rd^2\) by \(L'-L=2Rd+O(d^2+s|d|)\). The inverse-logit derivative tends to \(1/4\). For the resulting backward iteration, on one parity let \(b_j=1+(\rho^2/2+o(1))d_j^2\), and \(W_j=\prod_{i=n,n+2,\ldots,j}b_i^{-1}\). Both parity square sums diverge by \(d'/d\to1\). Thus \(W_j\to0\), and
\[
W_j d_j^2\le C(W_{j-2}-W_j),\qquad W_{n-2}=1.
\]
This bounds the weighted cubic tail by \(C|d_n|\). The other tail was bounded at line 220. Therefore \(R=O(d)\) and \(L=O(d^2)\).

With \(\alpha=\rho/8\), write \(L=-Rd-\beta d^2+o(d^2)\). The recursion requires \(\beta=2\alpha-r\beta\), giving \(\beta=2\alpha/(1+r)\). More explicitly, the residual divided by \(d^2\) is bounded and obeys a contraction with multiplier \(-r+o(1)\) and vanishing forcing, proving the expansion. It follows that \(cs\) and \(Ad^2\) both lose their product times \(1+o(1)\). Summing each loss to infinity gives their ratio tending to one, and differencing reciprocals gives the two rates.

**Lines 248–278, equations (9)–(10).** I also checked the cubic correction by direct expansion. With \(l=\rho/(1+r)\), the weight-two log increment of \(P\) is \(\rho(L+Rd)+l(cRd-rL-L)=2lRd\). The leading increment of \(d\) is \(-csd/2\). At weight three in \(GF'+F\), cancellation of \(Ld,sd,d^3\) after replacing \(R\) by \(F-\alpha d\) and dividing by \(G\) gives
\[
B_0=-2\alpha\rho/c,\qquad E_0=\alpha c/4,\qquad C_0=-\alpha^2\rho/2.
\]
The surviving terms in \(F'+F\) are \(-2\rho\alpha d^2F+\rho dF^2\). On the paths just established, \(F=O(d)\), \(d'-d=O(d^3)\), so the quadratic terms cancel under the second application. The two-step remainder is \(O(d^4)=O(n^{-2})\). Backward summation with inverse factors at most one and \(F\to0\) gives \(F=O(1/n)\). This proves (10).

## 7. PROVED — CORRECT. Deterministic separation

**Lines 282–312, equation (11).** The signs specified in the boxes are needed for smooth recovery of \(a,d\). On the open edge \(a_Q=O(\sqrt j)\), \(x_Q=O(j^{-1/2})\), \(x_t=O(j^{-5/2})\). Differentiating each monomial at lines 93–99 with \(x=O(j^{-1}), a=O(j^{-1/2}), b=O(j^{-3/2})\) gives the bounds at lines 291–293. In particular the \(t\)-derivative of either loss remainder is \(O(j^{-5/2})\), which allows \(|\Delta t|\) as large as \(KjS\).

The exact product difference is \(\Delta(PQ)=\bar Q\Delta P+\bar P\Delta Q\). This gives line 308 with its displayed signs. In the cone, \(|\Delta P|,|\Delta Q|\le1.5S\). The bound on \(|I'|\) before errors is at most \((2-3.4/j)S\), and \(S'\ge(1-1/(4j))S\) after sufficiently small errors. The \(b\) row contracts, and the \(t\) allowance increases by at least \(K(3/4-o(1))S\), enough for the bounded forcing. The product lower bound follows from \(\log(1-1/(4j))=-1/(4j)+O(j^{-2})\). It contradicts \(S=O(j^{-1})\).

**Lines 316–335, equations (12)–(13).** Differentiation of (9) in \(P,Q,L,F\) costs at most \(2,2,2,1\) units of weight. In particular the \(F\) diagonal is
\[
-1-(1+r)Q+O(j^{-3/2}),
\]
using \(2\rho\alpha/A=1+r\) and \(F=O(j^{-1})\). It has constant negative sign on each segment. The two absolute row sums for \(P,Q\) are at most \(1+0.2/j+O(j^{-3/2})\). The \(L\) row follows from the bounded derivative of \(d^2\) in \(Q\) and the \(O(j^{-1/2})\) derivative in \(F\). These give (12) and its signed variant.

In (13), \(C(U+V)/j=O((K+K_1)S/j^{3/2})\). After the errors one obtains growth by \(1+0.8/j\). Multiplication by \(\sqrt{j/(j+1)}\) leaves \(1+0.3/j+O(j^{-2})\). The choices at line 335 leave strict slack over the middle row's \(0.2/j\) and absorb the last row's forcing. The cone persists, which is incompatible with \(F\to0\).

## 8. PROVED — CORRECT. Conditional noise, splitting and entry into the comparisons

**Lines 339–347.** The rate limits give ratio limit one for the small weight in the two rate cases. In the strictly unstable case the limit is \(g_*>1/\mu\). Thus rational \(\zeta,\nu\) with the required strict inequalities exist, and the eventual lower ratios give the exponential lower bounds after adjusting \(C_0\). The tightness argument needs a set of histories of positive probability at each large deterministic \(n\). It allows the good subset of \(E\) to vary with \(n\). Indeed, a uniform deficit \(p_0/2\) there implies
\[
\mathbb E\!\left[1_E(1-\mathbb P(E\mid\mathcal F_n))\right]
\ge p_0\mathbb P(E)/4,
\]
contradicting bounded convergence. This resolves the quantifier concerning late histories.

**Lines 351–364.** For ordinary counts the conditional variance divided by the squared threshold is at most
\[
C C_3^{-2}(N/N_j)(\lambda^2\zeta)^{-i}.
\]
For rare counts it is at most \(C C_3^{-2}(Ns_n/(N_js_j))\lambda^{-2i}\). Both are bounded by a constant times \(C_3^{-2}(\nu\zeta\lambda^2)^{-i}\) before stopping. Conditioning first on offspring to center the movements and averaging their variances is valid. The origin-1 offspring bound at a vertex uses \(\pi_1=sH=O(s)\). The recursion for \(q^*\) has derivative \(1/\mu<\lambda\sqrt\zeta\), so summing its perturbed contraction gives the indicated ordinary scale.

At the vertex the small-edge errors have size \(O(s_j\delta\lambda^i)\). The odds and mass errors cost division by \(s_j\), since \(t\) is away from both endpoints in these regions. The other two densities have denominators bounded below. The ordinary error is bounded by \(C\sqrt{s_j}\delta\lambda^i\) using the lower ratio. On the rate boxes \(s_j\asymp1/j\), and the derivative of the squared imbalance is \(O(j^{-1/2})\), giving the stated \(P,Q\) errors. For the edge, ordinary errors have size \(O(\delta\lambda^i/\sqrt n)\), while the rare fraction has size \(O(\delta\lambda^i/n)\). These estimates suffice on transitions for which both endpoints stay. The stopped count estimates apply until exit, so no conditioning on future residence is used to obtain the variance bounds.

**Lines 368–385.** Sharing the offspring totals preserves each marginal law. Conditional on those totals the independently resampled counts have variances comparable to \(Ns_n\), uniformly on each fixed event and on the good offspring event. At a vertex the lower bound on \(H\) follows from the fixed point in §4.1 or \(L=O(1/n)\) in §4.2. At an open edge the two relevant population fractions tend to strictly positive values. The standardized intervals have positive length bounded below for fixed \(K_0\), and the binomial Berry–Esseen error is \(O((Ns_n)^{-1/2})\). This also works when \(Z\) is constant.

At an edge, increasing total crossings by \(e\) removes \(e\) from the arrivals at 1, giving \(\Delta a=-e+q_m^*e/2\). Hence \(\Delta P=(h\rho+o(1))e\) and \(\Delta Q=O(e/\sqrt n)\). At a vertex the shared movements determine the arrivals at 1 and the shared offspring total at 1 determines the combined departures across the small pair. Consequently the copies agree in \(s_m,H_m\). In the positive-imbalance region the upper comparison \(s_m=O(s_n)\) also follows directly by writing
\[
(1-q_m^*H_m)s_m=(1-q_m^*)s_n+q_m^*\,\frac{\text{offspring at 1}}{N_m}.
\]
Here \(H_*\le1\) and \(\rho<1\), so the left coefficient is bounded below in a sufficiently small neighborhood. The lower comparison follows from \(1-q_m^*\). Thus the unbounded shared movements cause no loss of uniformity. The relabelled difference is \(-q_m^*e/s_m\) in \(R\) and \(O(e)\) in \(d\), giving the claimed nonzero initial separation.

**Lines 389–429.** The logarithmic initial interval is needed because the first stable-coordinate errors can exceed the initial separating difference. On the edge, summation of the geometric row for \(V\) costs \(O(l_0Y_*/n^{3/2})\) in feedback from \(Y\). Summing the \(Y\) row and absorbing this term gives line 405. The \(D\) row then costs \(O(l_0/n)D_*\) plus \(O(\omega)+o(K_0\omega)\). Its total change is small relative to the positive initial \(D_1\) by choosing \(K_0\) first and \(n\) second. Geometric convolution gives \(V_J=o(K_0\omega)\), and \(Y_J=O((K_0+\sqrt n)\omega+l_0D_*/\sqrt n)=o(JK_0\omega)\). This gives all four inequalities of (11).

At the vertex, summing the signed \(F\) estimate after alternating signs gives the third row of lines 420–423. The \(U\) product is bounded over \(O(\log n)\) steps and the \(V\) row contracts. Substitution and absorption yield \(S_*+V_*=O((K_0+1)\delta)\), \(U_*=O((K_0+1)\delta/n)\) and \(V_J=O((K_0+1)\delta/\sqrt n)\). The signed change is \(O(\delta)+o(K_0\delta)\), so \(S_J\gtrsim K_0\delta\). These estimates give (13) after enlarging \(K_1\).

In both arguments the geometric convolutions are bounded by a constant times \(\kappa^{l_0}\) because both input factors are strictly below \(\kappa\). For fixed exponent \(b\), \(j^b\lambda^{j-m}\) is decreasing for all sufficiently large \(j\). The \(m^{-5}\) bound at \(J\) therefore covers every subsequent error threshold using the increasing \(jS_j\) on the edge and increasing \(S_j\) at the vertex. The conditional probability for the later bounds is at least \(1/2\) for the pair by the union bound, independently of how small the fixed first-split probability is.

## 9. PROVED — CORRECT. Strict instability and completion

**Lines 433–437.** In \((\xi,\log H,d,\log s)\) the derivative at the limiting face has the form
\[
\begin{pmatrix}
-1&A&*&0\\
B_*&-C_*&*&0\\
0&0&1&0\\
*&*&*&1
\end{pmatrix}.
\]
The log-weight column follows from \(s\partial_s\) on the smooth functions and the additive \(\log s\) term. A left eigenvector for \(-\Lambda<-1\) has last component zero. If its first component vanished, the first column would force the second to vanish since \(B_*>0\), and then the third would vanish as well. The split consequently has a component of order \(K_0\delta\) along this projection.

The kernel of the left eigenvector is invariant. Its spectral radius is one, and rescaling the Jordan blocks gives the stated norm. In the cone, the perturbation of either projected update is bounded by \(\epsilon(1+K)|\Delta u_*|\) plus the noise. Choosing these two contributions together below \((\Lambda-1)|\Delta u_*|/4\) for \(K\ge1\) gives expansion by at least \(1+(\Lambda-1)/2\) and preserves the cone. Continuity at \(s=0\) makes this uniform on the rectangle unbounded below in \(\log s\). The lower ratio makes each log-weight difference grow at most linearly, contradicting exponential expansion.

The countable cover works because a witness splitting and all strict derivative bounds can be fixed on one rational rectangle around each limiting triple, with \(s\) restricted above. Choosing one witness per admissible rectangle gives a countable family. The signs, starting indices, compact subintervals and growth bounds in the other cases also require only countable choices. For either marginal, the probability of missing the fixed event is the same. The sum of those two probabilities is at least the probability that one misses it, hence each is at least \(p_0/2\). The conditional convergence argument in §8 of this report applies. Permuting edges covers every boundary case.

## 10. COMPUTED — CORRECT. Exact checks and examples

**Lines 439–443, `programs/`, `output/`.** I wrote `review.py` in the working folder. It forms the six flows by iterating over distinct source, destination and opposite-edge indices, accumulates arrivals and crossings separately, and normalizes the resulting fractions. For the vertex expansion it divides the rare flows by \(s\) and performs coefficient-by-coefficient series division after scaling \(R,d\) by a formal variable and \(L,s\) by its square.

| Check | Range or method | Result |
|---|---|---:|
| Directed flows, imbalance updates, small-pair multiplier, density interchange and split | \(5^3\cdot3^3\cdot3\), with fractions \(1/7,1/2,9/10\) | 10,125 passed |
| Nonzero negative-square correction | Same grid, \(B\ne C\) | 9,252 |
| Equal-density controls | Same grid, \(B=C\) | 873 |
| Distinct loss constants | Integer \(\mu=2,\ldots,101\) | 100 passed |
| Open-edge face and loss derivatives | Symbolic \(t,\rho\) | Passed |
| Relabelled \(d,L,F\) and corrected \(P\) ratio through weight three, \(Q\) through weight four | Symbolic scaled flows | Passed |
| Supplied programs compared with saved text | All three, sequentially | Exact matches |
| SHA-256 manifest | All nine listed files | All matched |

The supplied vertex program additionally tests 400 odds-ordering pairs, with means 2 through 41 and differences \(i/10\) for \(1\le i\le10\). Its cubic test starts from the proposed low-weight polynomial. My independent expansion starts from the flows, checking that intermediate reduction as well.

**Complete split example.** Let \(p=\pi=(1/3,1/3,1/3)\) and \(\rho=1/2\). Every directed fraction is \(1/6\). Redirect \(1/12\) from \(2\to1\) to \(2\to3\). The new arrival vector is \((1/4,1/3,5/12)\), and the mixed edge vector is \((3/8,7/24,1/3)\). Thus \(a'=1/4-(1-3/8)/2=-1/16\), exactly \(-(1-\rho/2)/12\). Omitting the change in the equilibrium term gives \(-1/12\), and omitting the arrival change gives \(1/48\).

**Complete square example.** Take \(p=(1/3,1/3,1/3)\), \(\pi=(1/4,1/4,1/2)\), \(\rho=1/2\). Then \(H=B=3/8,\ C=3/4,\ t=1/2,\ f=1/4,\ d=3/8,\ u=9/16,\ G=31/32\). The pre-interchange ratio is \(T_*=1/2+3/62=17/31\). Consequently
\[
T_*B+(1-T_*)C=\frac{135}{248},\qquad
B+C-u=\frac9{16},\qquad
\frac9{16}-\frac{135}{248}=\frac9{496}=\frac{\rho f d^2}{G}.
\]
When \(B=C\), this correction vanishes identically, accounting for the equal-density controls.

**PROVED — CORRECT. Loss constants, lines 88–90, 109–111 and 441.** Since \(h=2(\mu+1)/\mu\) and \(k=2(\mu-1)^2/\mu^2\), the hypothetical limits are \(\mu/[2(\mu+1)]\) and \(\mu^2/[2(\mu-1)^2]\). At \(\mu=2\) these are \(1/3\) and \(2\). Equality would require \((\mu-1)^2=\mu(\mu+1)\), or \(3\mu=1\), impossible for \(\mu>1\). This also establishes the swapped-constant control beyond the tested range.

## What failed

- The direction labels in the prose of the source conflict with its update equations, as detailed in §1 of this report. The reviewed model follows the equations.
- My first scratch assertion assigned the two density errors the pre-interchange weights after interchanging labels. I corrected the weights to \((1-t')\) for \(B'-B\) and \(t'\) for \(C'-C\), then reran the full grid successfully. This error was in my test.
- The environment rejected the requested `nice` priority adjustment. The small checks ran sequentially, with each completed Python run taking under five seconds.
- I found no counterexample or unresolved proof gap in the reviewed paper.

## What I did not check

I used the source's Theorems 1 and 3 and its positive-probability statement as published in the preprint. I did not independently referee their proofs. I did not audit the historical search record at line 447, simulate convergence probabilities, or formalize the proof. I checked the manifest and compared the three program outputs directly in memory. I did not execute the shell wrapper in the read-only release directory.
