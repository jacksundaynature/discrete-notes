# Referee report on *Zygmund condenser capacity and removability for the analytic Sobolev space*, version 1

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-340](../papers/zygmund-removability/paper.md), version 1, in a separate session of the same kind of system as the author of the verified draft. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution. OpenAI Codex verified it and drafted the report reviewed here. The reviewer independently verified all 18 grid optima, 16,768 interval tests and 288 polynomial tests. The supplied programs reproduced both saved outputs. The overlap reviewer separately checked all 18 grid certificates. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The title is placed above the verdict. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `eefdda81c33fd51cc53a26221c97055c55c90ed78fb24ffc87e904ed52bff5bc`.

CORRECT

**PROVED — CORRECT.** The equivalence in `paper.md` lines 33–45 holds for every compact \(K\subseteq\mathbb T\). If removability fails, the ratio \(C_K(I)/C(I)\) tends to infinity along every sequence of shrinking arcs containing \(x\), for almost every \(x\) in a positive-length subset of \(K\). The abstract’s quantifiers are justified. The antipodal capacity is \(2/\pi\), and no degree-one trigonometric polynomial attains it.

**COMPUTED — CORRECT.** I independently verified all 18 grid optima, the 16,768 interval tests and the 288 polynomial tests. Both supplied programs reproduced their saved outputs exactly. The proof of the continuum theorem uses no finite check.

**OPEN — Source detail only.** I verified the printed cross-reference and its PDF destination. I could not verify the literal duplicate TeX label reported at lines 31 and 202. The interpretation of the question as concerning equation (9) has independent support in the printed text.

## 1. Definitions and source comparison

**PROVED — CORRECT, lines 13–31 and 202.** I read the relevant portions of Adem Limani’s [arXiv:2403.08723v1](https://arxiv.org/pdf/2403.08723), especially pp. 7–9 and 25–27. The centered angular second difference, division by \(t\), smooth competitors, compact support of the derivative in the complement, and endpoint data agree with the source. Compactness of the circle makes the support condition equivalent to vanishing of the derivative on a neighborhood of \(K\). Replacing a competitor by its real part preserves the data and cannot increase the seminorm.

The general definition on pp. 7–8 retains a \(p\) in the sentence about \(W_a^1\). The derivative integral in Theorem 2.4, Step 1, specifies exponent one. The paper makes that choice explicit. Its convention on the whole circle also agrees with the requirement that a witness be nonconstant on its entire domain.

For \(t>0\), reduction modulo \(2\pi\) and reflection give a step in \([0,\pi]\) with the same numerator and no larger denominator. A reduced step of zero gives zero numerator. The little-class assertion follows because polynomial second differences are uniformly \(O(t^2)\), and the small-step property passes to seminorm limits. Conversely, positive normalized Fejér kernels preserve a uniform small-step bound. For \(t\ge\eta>0\), the quotient of the approximation error is at most four times its uniform norm divided by \(\eta\). This proves the asserted closure.

**PROVED — CORRECT, lines 31 and 45, concerning the direction of implication.** The final clause of Theorem 2.4 on p. 9 prints equality on all arcs implying removability. Step 4 on p. 27 invokes density and the equivalence of (i) and (iii). Approximating an ordinary competitor and normalizing its gap gives equality from removability. Obtaining density from equality of the two-point infima would require another argument. Sections 4–5 supply the needed reverse implication directly.

The PDF link on the conjectural “(2.3)” goes to `thm.2.3`. The later reference in the same paragraph goes to `equation.2.9`, the capacity equality. The surrounding discussion of degree-one polynomials also supports the paper’s explicitly stated reading of the question. The extension to null compact sets is covered by the proof below.

## 2. Ordinary capacity and the extremizer

**PROVED — CORRECT, lines 47–63.** Integrating the second difference gives
\[
2\pi|\bar f-f(x)|\le Z(f)\int_0^\pi t\,dt=\frac{\pi^2}{2}Z(f).
\]
Thus any endpoint gap is at most \(\pi Z(f)/2\). Smooth interpolation at two distinct points is possible, so \(0<2/\pi\le C(I)<\infty\).

For the polynomial at lines 51–55, a term of frequency \(2^k\) contributes at most \(\min(2^kt^2,4\,2^{-k})\). The low-frequency geometric sum is at most \(4t\). If \(j\) is the first high-frequency index, its tail is at most \(8\,2^{-j}<4t\). Empty sums cause no problem. Since \(2^kh\le1\) for every included term, the gap is at least \(2(m+1)(5h/6)\). Hence
\[
C(I)\le\frac{24}{5(m+1)h},\qquad
m=\lfloor\log_2(1/h)\rfloor.
\]
For \(L=2h\) this gives \(L\log(e/L)C(I)=O(1)\) uniformly, as required at line 183.

**PROVED — CORRECT, lines 65–67.** For antipodes the second difference at one endpoint with step \(\pi\) has magnitude two. The tent \(1-\mathop{\mathrm{dist}}\nolimits_{\mathbb T}(y,b)/\pi\) is \(1/\pi\)-Lipschitz, so its seminorm is at most \(2/\pi\). Smooth positive mollifications have the same bound and gaps tending to one. Subtraction and division by the gap prove the exact smooth infimum.

For data \(0,1\) at \(-h,h\), the sine coefficient of a real degree-one competitor is \(1/(2\sin h)\). At \(y=\pi/2\) the cosine contribution vanishes, and at \(t=2\pi/3\) the sine multiplier is \(-3\). Thus the quotient is \(9/(4\pi\sin h)\). At antipodes this is \(9/(4\pi)>2/\pi\). For a concrete short-arc example take \(h=2^{-7}\). Then \(m=7\), the upper bound is \(3/(5h)\), and the degree-one lower bound is at least \(9/(4\pi h)>3/(5h)\). Taking real parts covers complex polynomials. These examples disprove the source’s general degree-one assertion.

## 3. Removability implies density and equality

**PROVED — CORRECT, lines 71–81.** The mean estimate makes \(Z\) a norm modulo constants. Separation of a smooth target outside the closure works in this normed quotient without completeness. The extension at \(t=0\) is continuous by Taylor’s formula. For each atom the fundamental theorem of calculus gives
\[
\int b_{x,t}f'=\frac{D_tf(x)}t,\qquad
\int b_{x,t}=0,\qquad \|b_{x,t}\|_1=2.
\]
At \(t=\pi\) the half-arcs intersect only at endpoints up to null sets. The finite representing measure therefore gives an \(L^1\) density \(g\) by Fubini. A constant density would give the zero functional.

Every smooth zero-integral test supported off \(K\) has a periodic primitive in \(V_K\). If the complement is nonempty, fix a unit-integral test \(\eta\) there. Applying annihilation to \(\chi-\eta\int\chi\) gives \(\int g\chi=(\int g\eta)\int\chi\) for every test off \(K\), even across different complementary components. Hence \(h=g-c\) is supported almost everywhere on \(K\) and nonzero. For the whole circle \(h=g\) works.

**PROVED — CORRECT, lines 83–97.** For an atom centered at \(p=e^{ix}\), write \(r=|z-p|\). When \(r>2t\), the kernel difference after subtracting \((p-z)^{-2}\) is bounded by \(Ct/r^3\), since \(|e^{iy}-p|\le t\) on the atom. Its area integral is bounded by \(C't\int_{2t}^\infty r^{-2}\,dr\). For \(r\le2t\), the identity at line 92 follows by differentiation. Integration by parts on the two halves gives the stated endpoint and integral terms. Every pole \(q\) involved satisfies \(|q-p|\le t\), so
\[
\int_{|z-p|\le2t}|q-z|^{-1}\,dA(z)\le 6\pi t.
\]
The endpoint terms cost a bounded constant after division by \(t\), and the integral term costs at most \(12\pi t\). The estimate is uniform through \(t=\pi\). Integrating against \(|\mu|\) and subtracting the constant density is legitimate since \(A_1\) is zero inside and \(-2\pi/z\) outside.

A nonzero \(Q(\zeta)=a+b\zeta\) satisfying \(\int Qh=0\) exists by linear algebra. Its zero set on the circle has measure zero, so \(u=Qh\ne0\) in \(L^1\). The identity
\[
A_u'=Q A_h'+b A_h
\]
gives local area integrability because the undifferentiated kernel is uniformly area-integrable on the disk of radius two. The transform extends holomorphically through each point off \(K\) by the support of \(u\). The circle itself has zero area. At infinity the \(z^{-2}\) term of \(A_u'\) vanishes by the moment constraint, leaving \(O(|z|^{-3})\).

If \(A_u\) were globally constant, decay would make it zero. The inside expansion then kills \(\int u e^{-i(j+1)y}\,dy\) for \(j\ge0\), and the outside expansion kills \(\int u e^{ijy}\,dy\) for \(j\ge0\). Fourier uniqueness gives \(u=0\), a contradiction. This establishes density by contraposition.

**PROVED — CORRECT, line 99.** The endpoint error is at most \((\pi/2)Z(f_j-f)\). Thus the approximating gaps tend to one, and normalizing gives admissible functions with seminorms tending to \(Z(f)\). Taking the infimum and using \(V_K\subseteq V_\varnothing\) gives equality. The closure argument at line 20 extends smooth-target density to the little class.

## 4. Traces and smoothing

**PROVED — CORRECT, lines 103–112.** A nonzero Laurent coefficient of \(F'\) of order \(k\ge-2\) forces the circular mean of \(|F'|\) to be at least \(|a_k|r^k\), whose radial area integral diverges, logarithmically at \(k=-2\). The Laurent series of \(F\) consequently has only the constant and negative powers. For \(r=e^{\pm s}\) the radial derivative has modulus \(r|F'|\), and \(dA=r^2\,ds\,dy\) in absolute value. The radii stay bounded above and away from zero, proving integrability of \(A\).

Integrating from a fixed positive height gives almost-everywhere traces and \(L^1\) convergence by the integrable radial tails. Both pullbacks are harmonic, with angular and radial derivative moduli equal on each side. Continuation gives zero jump off \(K\). If the traces coincide, their Fourier support lies in \(\{0\}\) by the two series and \(L^1\) convergence. Every nonconstant series coefficient must then vanish, and the two constants agree. This also handles \(K=\mathbb T\). For example, distinct constants \(1\) inside and \(0\) outside give \(A=0\), \(g=1\), and infinite restricted capacities. For null \(K\) a nonzero \(L^1\) jump supported on \(K\) is impossible.

**PROVED — CORRECT, lines 114–129.** At each dyadic refinement the change in the piecewise linear interpolant is at most \(d/(4\cdot2^j)\) at level \(j\), giving total error at most \(d/2\). The difference of the quotients at steps \(d\) and \(2d\) is \(D_d\phi(y+d)/(2d)\) up to sign. Doubling to \([1,2]\) proves the logarithmic increment estimate.

For the smoothed function, fix the affine interpolant at the evaluation point before differentiating. The convolution reproduces this fixed affine function since the kernel has integral one and zero first moment. On its support the error is at most \(s\). A kernel derivative of order \(k\) has \(L^1\) norm \(O(s^{-k})\), giving \(O(1)\) at first order and \(O(1/s)\) at second order for the error. Only the angular first derivative retains the affine slope, bounded by \(C\log(e/s)\) since \(2s<1\). These bounds are uniform in the smooth unit ball.

## 5. Local divergence and the abstract

**PROVED — CORRECT, lines 133–148.** The exceptional sets for differentiation of \(g\) and all the countably many tails \(H_n=\int_0^{1/n}A(s,\cdot)\,ds\) have null union. Almost everywhere \(H_n\downarrow0\) by integrability. For fixed \(n\) and \(2L<1/n\), the area term divided by \(L\) is at most the average of \(H_n\) on \(I\). Its limsup is at most \(H_n(x)\) because an arc through \(x\) is contained in the centered arc of twice its length. The same containment controls the first term with \(|g-g(x)|\). Thus \(D(I)=o(L)\) for all such arcs, including one-sided arcs. Radial integration bounds \(\int_I|f(s,y)-c|\,dy\) by \(D(I)\) throughout \(0<s\le2L\).

For each smooth test, \(P_y\to\phi'\) uniformly and \(f\to g\) in \(L^1\). Since \(g\phi'=0\) almost everywhere, \(T(0)\) has the stated value. Averaging over \([L,2L]\) gives the required \(S\), independently of the test.

**PROVED — CORRECT, lines 148–174.** With \(B=\log(e/L)\), the terms at \(S\) cost at most \(CBD(I)\) for \(T(S)\), \(CSB D(I)/L\) for the part of \(ST'(S)\) containing \(f_s\), and \(CD(I)\) for the other part. In \(T''\), replace \(f_{ss}\) by \(-f_{yy}\) and integrate once in \(y\). Move the \(y\)-derivative in \(P_{ssy}\) onto \((f-c)\psi\). This gives precisely lines 159–161, including the minus sign. Compact support removes both endpoint terms.

After multiplication by \(s\), terms with second derivatives of \(P\) and a derivative of \(f\) cost \(C\int_I A\). The term with \(\psi'P_y\) costs at most \(C_\delta (s/L)\log(e/s)\int_I A\), and the term with \((f-c)\psi'P_{ss}\) costs \(C_\delta D(I)/L\). Since \(s\log(e/s)\) is increasing for \(s<1\), the claimed bound follows up to \(2L\). Its integral is \(O_\delta(BD(I))\). In particular the Taylor remainder is dominated by \(s|T''(s)|\) down to zero. This justifies passage to the trace without an estimate on \(T'(0)\).

**PROVED — CORRECT, lines 176–183, 33–45 and 9.** The increasing and decreasing cutoff transitions each give a probability weight after taking the respective signs of \(\psi'\). Replacing their averages by the endpoint values costs at most \(C\delta L\log(e/(\delta L))\). For the unit-ball supremum \(G_K(I)\) of the absolute endpoint gap this yields
\[
\frac{G_K(I)}{LB}\le
\frac{C_\delta}{|c|}\frac{D(I)}{L}
+C\delta\left(1+\frac{\log(1/\delta)}{B}\right).
\]
At fixed \(\delta\) the limsup is at most \(C\delta\). Sending \(\delta\) to zero proves the uniform little-oh estimate. No differentiation rate depending on \(\delta\) is needed.

By scaling and subtracting a constant, \(C_K(I)=1/G_K(I)\), with \(1/0=\infty\). Hence \(LB C_K(I)\to\infty\), while \(0<LB C(I)\le C_0\) for short arcs. This proves the asserted ratio limit and contradicts any fixed local comparison. Equality gives the local comparison with \(M=1\). Together with Section 3 this proves all implications. The positive-length set comes from the nonzero \(L^1\) jump, and the exceptional set was chosen independently of the arcs and tests.

## 6. Exact finite checks

**COMPUTED — CORRECT, lines 186–194 and `programs/check.py` lines 23–53, 83–102.** I wrote `independent.py` in the working folder. I used the supplied rational witnesses as data and verified the upper bounds in edge coordinates. For \(v_i=f_{i+1}-f_i\), the second difference is the sum of the next \(t\) slopes minus the sum of the preceding \(t\). I checked all 110,592 absolute inequalities and all blocked slopes. For the 95 dual triples I subtracted the weighted signed window differences from the objective vector \(1_{[0,d)}\). In each case the remaining coefficients on free edges were constant, so their pairing vanishes by \(\sum v_i=0\). Every multiplier was positive and the cost equaled the feasible gap. This proves optimality for the listed instances.

| \(N\) | Distances | Free gaps | Restricted gaps | Capacity ratios |
|---|---|---|---|---|
| 64 | 32, 16, 8, 4, 2 | 16, 14, 10, \(13/2\), \(131/32\) | Free | All 1 |
| 64 | 32 | 16 | 16 with edges 16–23 blocked | 1 |
| 128 | 64, 32, 16, 8 | 32, 28, 20, 13 | 8, 4, 2, 1 dense | 4, 7, 10, 13 |
| 128 | 64, 32, 16, 8 | 32, 28, 20, 13 | 32, 28, \(39/2\), 10 sparse | 1, 1, \(40/39\), \(13/10\) |

The masks agree with line 194. The conversion factor is \(N/(2\pi)\) because an integer step \(t\) has angular length \(2\pi t/N\). The capacity ratio is the free gap divided by the restricted gap.

**PROVED and COMPUTED — CORRECT, line 196 and `programs/check.py` lines 56–80, 104–117.** For a block of length \(k\), subtracting the parent pairing from the sum of the two child pairings gives \(k(g_R-g_L)(v_R-v_L)/4\). The difference of slope averages is the midpoint second difference divided by \(k/2\), bounded by the grid seminorm \(Z_{\rm grid}\). Thus the absolute change is bounded by \(Z_{\rm grid}|\sum_R g-\sum_L g|/2\). Summation gives the triangle bound, and the leaf pairing vanishes by disjoint supports.

I recursively checked the identity for every mask, cyclic start and dyadic length from 2 through \(N\) in the supplied families. For \(N=8\) there were 384 intervals and 138 nonzero total corrections. For \(N=16\) there were 16,384 and 7,929 respectively. The totals are 16,768 and 8,067.

**COMPUTED — CORRECT, line 198 and `programs/trace.py` lines 6–71.** I expanded the harmonic monomials and the smoothed test in powers of \(s,y\), using \(\int_{-1}^1 y^k\,dy=0\) for odd \(k\) and \(2/(k+1)\) for even \(k\). I compared the integrated right side with the second derivative coefficient by coefficient and integrated the remainder at \(S=1/5\). For \(1\le n,m\le12\), all 288 identities held. The real and imaginary parts gave 71 and 70 nonzero remainders respectively.

For the sign control, \(f=y^2-s^2\), \(P=y\), and \(\psi=(1-y^2)^2\) give
\[
T(s)=\frac{16}{105}-\frac{16}{15}s^2,\qquad
T(S)-ST'(S)=\frac{512}{2625},\qquad
\int_0^S sT''(s)\,ds=-\frac{16}{375}.
\]
Adding gives \(16/105\). Reversing the sign gives \(208/875\). The finite test exercises the integration identities, with no reliance on a trace-support condition for these polynomials.

**COMPUTED — CORRECT, release integrity and controls.** All eight SHA-256 entries matched. I ran both checker bodies sequentially with byte-for-byte comparisons against `output/check.txt` and `output/trace.txt`. All five rejection controls fired. For example, the first witness has \(f_1-f_0=273/424\) and \(D_1 f(0)=1\), so blocking edge zero or doubling that witness violates the indicated constraint.

## What failed

**PROVED — CORRECT, lines 31, 65–67 and 202.** The failed claims and proof steps I could reproduce are in the cited source. The antipodal example rules out its degree-one assertion. In Step 2, \(h(y)=\cos y\) has primitive \(\sin y\), whose second differences are \(O(t^2)\), so it satisfies the stated Besov requirement. It is supported on the whole circle, has mean zero, and \(\int e^{-iy}h(y)\,dy/(2\pi)=1/2\). Taking \(a=0\) leaves the moment nonzero. For nonzero real \(a\), \(1+ae^{iy}\) already takes the nonreal value \(1+ai\) at \(y=\pi/2\). In Step 3 a constant pairs to zero with every periodic derivative, so the tests determine a density only up to a common additive constant. Lines 81 and 97 handle these two obstructions explicitly. I found no missing analytic implication or failed numerical claim in the release.

## What I did not check

**OPEN — Verification limits.** I read the version-one PDF and inspected its internal links. The arXiv TeX source was inaccessible through the web tool, so the literal `REMB1` duplication remains unverified. I did not audit the search history at line 204, regenerate the original optimization search, or run the shell wrapper in the read-only release directory. I checked its digests and program outputs separately. I did not check continuum convergence of the grids, other capacity formulas, weighted extensions, or a formalization of the proof.
