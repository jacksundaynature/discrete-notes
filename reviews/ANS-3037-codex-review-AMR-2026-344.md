# Independent referee report on *Two-sided logarithmic estimates for powers of infinite Blaschke products*, version 1

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-344](../papers/infinite-blaschke-powers/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer independently checked the exact identities through degree 24 and solved the four-group example. The overlap reviewer checked the contact identity through degree 64. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The title is placed above the verdict. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `9c936f49e9b6a1dfd29eb3c0cd94d9ad70f90dd5176267cfe81be61e99297412`.

CORRECT

**PROVED — CORRECT.** The theorem in `paper.md`, lines 23–28, gives one infinite Blaschke product for each admissible sequence, with the stated two-sided estimate for every integer \(n\ge3\). The construction, uniform estimates, and passage to the infinite product are valid. The restriction in lines 278–315 also holds for arbitrary Blaschke products, including products with a zero at the origin.

**COMPUTED — CORRECT.** Independent exact checks passed in every degree \(1\) through \(24\). An independent four-group calculation gave a maximum absolute residual below \(1.3\times10^{-13}\) after six Newton steps. Both released programs reproduced their saved outputs, and all seven listed digests matched.

**OPEN — The source question remains unresolved by this paper.** Every sequence in the theorem satisfies \(D_J\to0\), so the constructed products have \(A_B(n)=o(1/\log n)\). The proposition excludes a specific way of obtaining the desired lower bound. It gives no general upper bound of this little-oh form for arbitrary infinite Blaschke products.

## 1. Source, quantifiers, and examples

**PROVED — CORRECT, lines 9–21, 38–40, 327.** I read the source PDF, whose first page identifies it as version 1. The question on page 5, §2, Remark (2) after Theorem 2, is

> Is there an infinite Blaschke product \(B\) such that for \(n\geq1\) we have  
> \[
> \|\widehat{B^n}\|_{\ell^\infty}\asymp\frac1{\log(n+1)}\ ?
> \]

The source takes the supremum over \(k\ge0\) and uses normalized angular measure. Theorems 1 and 2 give the stated finite-product background under the source’s exclusion of zeros at the origin. The order \(N_\ell\) is two plus the multiplicity of a zero of the second phase derivative. This agrees with the order of contact with the tangent line. [Borichev, Fouchet and Zarouf, pp. 1–5](https://arxiv.org/pdf/2401.17520#page=5)

For \(B^n(z)=\sum_{k\ge0}a_kz^k\), integration at radius \(r\) gives \(a_kr^k\) for \(k\ge0\) and zero for \(k<0\). Bounded convergence gives the boundary formula. A constant unimodular multiplier changes every coefficient by the same unimodular factor after taking the power. For infinite products this statement applies to convergent normalizations.

**PROVED — CORRECT, lines 23–38, 331 and README opening.** Write \(x=\log n\). Then \(x\le2^J<2x\), and \(J\asymp\log x\) for large \(n\). For \(p>1\) the three examples give

| \(D_j\) | \(D_J/2^J\) up to fixed positive factors |
|---|---|
| \(2^{-(p-1)j}\) | \((\log n)^{-p}\) |
| \((j+1)^{-p}\) | \(1/[\log n\,(\log\log n)^p]\) |
| \(1/[(j+2)(\log(j+2))^p]\) | \(1/[\log n\,\log\log n\,(\log\log\log n)^p]\) |

The first series is geometric. The second and third converge by integration, with the substitution \(y=\log x\) in the third. All three decrease, and their successive ratios are positive with positive limits, hence have positive infimum. The summary accurately describes the theorem’s scope.

## 2. Local polynomial and deformation

**PROVED — CORRECT, lines 44–89.** Logarithmic differentiation of each quotient gives
\[
\frac1i\left(\frac1{u-w}-\frac1{u-\bar w}\right)
=\frac{2\Im w}{|u-w|^2}\qquad(u\in\mathbb R).
\]
For \(0\le m\le2d\), the scaled coefficient in the exponential product is
\[
[y^d](1+y)^{2d}\bigl(1-(1+y)^{-1}\bigr)^m
=[y^{d-m}](1+y)^{2d-m}.
\]
This is \(\binom{2d-m}{d-m}\) for \(m\le d\) and zero otherwise. Since \(q_d(0)\ne0\), logarithmic differentiation loses one order of agreement. The numerator after subtracting \(2dT\) therefore vanishes to order at least \(2d\), and its leading coefficient is \(-2d\). This proves the initial identity. At a nonzero multiple root the identity would give \(0=-2du^{2d}\).

The recurrence for \(q_r\) follows by putting the two terms over the factorial denominator of the coefficient of \(s^k\). Their numerator multiplier is
\[
(4r-2)(r-k)+k(k-1)=(2r-k)(2r-1-k).
\]
For \(\Re s\ge0,\ s\ne0\), the first ratio \(1+2/s\) has positive real part, and inversion preserves that property. The recurrence thus excludes roots throughout the closed right half-plane. Scaling by \(1/(2id)\) puts all roots above the real axis. The coefficient of \(s^{d-1}\) is \(d(d+1)\), giving the claimed imaginary-part sum.

**PROVED — CORRECT, lines 91–105.** Expanding the leading determinants gives the positive recurrence term because the square of the off-diagonal entry is negative. For \(a_{r,k}=r!\binom{2d-k}{r-k}/k!\), the coefficient recurrence follows from
\[
(r+1)(2d-r)=k(2d-k+1)+(2d-2r)(r+1-k)+(r+1-k)(r-k),
\]
after clearing the common factorials, with absent coefficients zero. Each link has modulus at most \(2d\), and the diagonal has modulus at most \(2d\). The maximum-coordinate eigenvector bound gives \(|s|\le6d\).

For the minimum-modulus root, the differential equation gives
\[
2d+\Re s=2\sum_{\zeta\ne s}\Re\frac{s}{s-\zeta}\le d-1,
\]
since \(|s-\zeta|^2-2\Re(s\overline{s-\zeta})=|\zeta|^2-|s|^2\ge0\). Thus \(|s|\ge d+1\). The sum is empty for \(d=1\), where \(s=-2\). Scaling proves both bounds.

**PROVED — CORRECT, lines 107–136.** The real-linear map has trivial kernel because \(P\mid\dot P Q\) forces \(P\mid\dot P\), and \(\deg\dot P<d\). Its inverse varies smoothly while \(P,Q\) are coprime. Monicity makes the degree-\(2d\) coefficient of \((h+b)T\) equal to \(S(0)+b=0\). Consequently
\[
\frac{\dot P Q-P\dot Q}{iT}=h+b+O(u^{2d+1}).
\]
The \(u\)-derivative commutes with the time derivative of the local logarithm. Integrating in time gives \(W=O(u^{2d})\). Taking regular parts then gives precisely the formula on line 120.

On the outer circle \(|T/u^{2d}|\le e^{1/5}\). Cauchy projection of \(h'T/u^{2d}\) onto its regular part costs at most \(2e^{1/5}\eta d\) on the half disk. For \(hT/u^{2d}\), subtracting the kernels gives the additional factor \(|u|/R\), cancelling the \(R\) in \(\sup|h|\le R\eta d\). Thus the velocity denominator stays bounded away from zero by \(3d/2\) for small absolute \(\eta\).

At a simple root, dividing the two identities on line 130 and using \(\dot w=-\dot P(w)/P'(w)\) gives the stated sign of \(V\). Its real symmetry and derivative bound on the quarter disk imply
\[
|\Im V(w)|\le\sup|V'|\,\Im w
\]
by integration from \(\Re w\) to \(w\). This is essential for roots arbitrarily close to the axis. Integrating the two differential inequalities keeps moduli in \([1/4,6]\) and imaginary parts at least half their starting values. The estimate on \(W/u^{2d}\) rules out collisions. For each fixed degree these bounds keep the trajectory inside a compact subset of the coprime region. Continuation, continuous dependence on the finite Taylor data, and continuation of the simple labeled roots prove the lemma.

## 3. Coupling and the infinite limit

**PROVED — CORRECT, lines 140–180.** Common rescaling changes the eventual comparison constants only. The chart and inverse give the displayed radial identity. For large \(j_0\), the power series of \(\log(1\pm iL_jw)\) bounds the angular displacement by \(40L_j\). The bounds also hold throughout the convex input set.

For \(|u|\le100d_j\), the arctangent series gives \(|t-t_j|\le300D_j\). Monotonicity and the definition of the centers give \(s_{j\ell}\ge1000\max(D_j,D_\ell)\). Each complex denominator has modulus at least
\[
0.33s_{j\ell}-40L_\ell e^{0.14}>0.28s_{j\ell}.
\]
There is therefore analytic room beyond the closed disk. The intervals centered at \(t_\ell\) of length \(D_\ell\) are disjoint, and on each such interval \(|y-t_j|\asymp s_{j\ell}\). Integrating outside distance \(D_j\) bounds the sum by \(C/D_j\). Multiplication by \(O(L_j)\) gives \(O(1/d_j)\). The chart correction divided by \(d_j\) is \(O(D_j^2)\). These estimates hold uniformly in the finite cutoff, so the lemma defines a continuous self-map and Brouwer applies.

**PROVED — CORRECT, lines 182–197.** In a fixed group, compactness gives a convergent subsequence, and diagonal selection retains every group. The identity for \(1-|a|^2\) gives \(1-|a|\asymp L_j\Im w\). Hence the group mass is between constant multiples of \(L_j(d_j+1)\) and \(10L_jd_j\). The sum converges, and \(t_j,L_j\to0\) force the only accumulation point to be \(1\).

On compact sets away from the limiting boundary point and the reflected poles, the normalized factors differ from \(1\) by a summable majorant. A sufficiently small neighborhood of each closed arc avoiding \(1\) excludes all reflected poles. The product is nonzero at zero since \(|a|\ge1/2\) and \(\sum(1-|a|)<\infty\). Local analytic convergence gives the phase derivative there. For fixed \(j\), the exterior tail is bounded by \(CL_j\sum_{\ell>m}D_\ell/D_j^2\), tending to zero. This justifies the limit in the regular-part formula even though the finite fixed points can change with \(m\). Adding \(G_j\) and multiplying by \((1+L^2u^2)/(2L)\) gives the displayed \(f=g/M\). Since \(|Lu|\le50D_j\) and \(|A/(2d)-1|\le1/4\), the stated bounds on \(H\) follow.

## 4. Lower estimate

**PROVED — CORRECT, lines 201–216.** On \(|u|\le1/8\), all \(2d\) factors of \(T\) have modulus at least \(1/8\). For \(j=J\) and \(\rho=1/64\) the phase error is bounded by
\[
2\rho d_J(e/64)^{d_J}\longrightarrow0 .
\]
Rounding \(nM_J\) costs at most \(\rho L_J/2\), and the nearest integer is nonnegative. The centered tent has coefficients \(a(2\pi)^{-1}\mathop{\mathrm{sinc}}\nolimits^2(ka/2)\), with \(\mathop{\mathrm{sinc}}\nolimits(0)=1\). They sum to one by the indicator convolution or Parseval. Translation changes only their arguments. Thus the weighted integral is bounded above by \(A_B(n)\), including terms with negative shifted frequency since those vanish. The tent has area \(a\), giving the lower bound \(a/(4\pi)\).

## 5. Upper estimate

**PROVED — CORRECT, lines 220–233.** On the contour, each interpolation numerator is at most \(2K\) and each denominator at least \(7K\). The remaining contour factor is at most \(8/7\). Choose \(C_1\) large enough that \(N\ge2\) and the remainder is at most \(c_0^d/2\). For a sublevel set of length \(b>0\), fewer than \(N\) deletions of length \(b/N\) leave positive measure. Ordering the chosen nodes gives the two factorials in the denominator of the Lagrange weights. Using \((N-1)!\ge((N-1)/e)^{N-1}\) gives the bound on line 231. Since \(N-1\asymp d\), the prefactor involving \((C_0/c_0)^{d/(N-1)}\) is bounded and the exponent is at least \(c/d\). Interpolation at \(N\) zeros would contradict the evaluation bound.

**PROVED — CORRECT, lines 235–253.** At zero the first case gives \(|F_v(0)|\ge(\epsilon/16)^d\). In the second case, \(\epsilon<1/3\) forces \(|v|\le2\), so the term involving \(H(1)\) has modulus at least \(1/6\), and the other term has modulus at most \(\epsilon^d11^{2d}<1/12\). One can choose \(C_0\) to dominate the bound on \(T\) as well as on \(F_v\). This proves uniformity even for unbounded frequencies. The coefficient of \(u^{2d-1}\) in \(T^2 f'\) has modulus at least \(d\,16^{-d}\), so the unit-circle evaluation bound follows from Cauchy’s formula. Positivity of \(T\) on the real axis permits the zero count to control the monotone pieces.

On the complement of the sublevel set each piece contributes at most \(8/(nM\delta)\) by integration by parts on at most two intervals. With \(\delta=n^{-1/2}\), the sum of these contributions is \(O(Ln^{-1/2})\) because \(d/M=L\). This proves the claimed exponential estimate uniformly in \(d,k\).

**PROVED — CORRECT, lines 255–264.** Differentiating \(P_r=(1-r^2)/D\), \(D=(1-r)^2+2r(1-\cos s)\), gives the numerator from \(2(D')^2-DD''\). In the stated range the braces in line 258 are at least \((2/\pi^2-1/100)s^2\), and \(D\le1.01s^2\). The endpoint \(\pi\) is included. Off the central arcs the distance to each zero’s angle is at least \(960L_j\), exceeding \(10(1-r)\). In each short gap the mass of group \(j\) therefore gives \(g''\gtrsim D_j/(1040D_j)^4\). On the long arc use the fixed first group and distance at most \(\pi\).

The discarded lengths and integration bounds total \(O(s/b_0+(ns)^{-1/2})\). Optimizing gives \(O((nb_0)^{-1/3})\), hence \(O(D_j n^{-1/3})\) on a short gap. Exhausting the long arc avoids needing a phase at the accumulation point. The gaps sum absolutely.

**PROVED — CORRECT, lines 266–272.** For \(j\ge J\), monotonicity gives a geometric tail of at most \(2L_J\). For \(j=J-r\), the ratio bound gives \(L_j/L_J\le(2/\beta)^r\), while \(\log n>2^{J-1}\). Thus the earlier scales contribute a convergent series times \(L_J\). The lower bound \(D_1\beta^{J-1}2^{-J}\) decays at most as a fixed inverse power of \(\log n\), absorbing \(n^{-1/3}\). For the finitely many smaller \(n\ge3\), \(J\ge1\) and \(B^n(0)\ne0\), so finite adjustment of both constants suffices.

## 6. Restriction on approximation by a single phase

**PROVED — CORRECT, lines 276–315.** The group mass estimate would force divergence for \(D_j\asymp1\). The separate proposition also holds for nonintegral slopes. Choose finitely many half-disks as in line 287, lifting the argument separately on each subinterval. Only countably many diameter orientations are forbidden. The conformal map given there yields a strictly positive continuous harmonic-measure density on compact interior subarcs.

Jensen’s formula at radii tending to one and Fatou applied to \(\log\|U\|_\infty-\log|U|\) give the inequality with the indicated direction. For a Blaschke factor with an interior zero, dividing out its mapped zero leaves a zero-free function with continuous log modulus up to the boundary. For a zero outside the closed half-disk the log modulus is already harmonic there. For the origin, \(\log|z+i\epsilon|\) decreases to \(\log|z|\) in the upper half-disk, and subtracting from a fixed upper bound permits monotone convergence. Summing the factor identities gives equality for \(B\), since both the Green sums and the negative boundary logs are nonnegative.

For all sufficiently large \(m\), \(F_m(a)\ne0\). Persistence of any finite collection of zeros, counted with multiplicity, gives the lower limit in line 301 by subsequently exhausting the zeros. For fixed \(H\), the truncated integral tends to
\[
\int_{\mathrm{diameter}}l_H(B)\,d\omega+
\omega(I)\int_{-\pi}^{\pi}l_H(1-e^{iy})\,\frac{dy}{2\pi}.
\]
Indeed the nonconstant Fourier modes have frequencies \(k\lambda_m\) with fixed nonzero integer \(k\), and their weights are integrable. The second mean tends to zero by the integrable logarithmic bound on the circle. The first integral decreases to the full boundary integral of \(\log|B|\), since the circular contribution is zero. Subtracting the lower limit for \(F_m\) proves the vanishing truncation error. On the small-value set this error dominates \(\log(1/\delta_m)-H\). First take the upper limit in \(m\) for fixed \(H\), then let \(H\to\infty\) and use the finite cover. This gives exactly the asserted little-oh estimate.

For fixed slope and rotation an infinite product cannot agree identically with the chosen branch of a monomial, by continuation to a nonzero zero. Jensen at a point where the difference is nonzero gives integrability of its boundary logarithm. Absolute continuity of the integral on the shrinking small-value sets gives the fixed-phase assertion.

## 7. Independent computations and release checks

**COMPUTED — CORRECT, lines 319–321, `programs/contact.py` lines 34–98 and `programs/groups.py` lines 9–84.**

My independent `audit.py` used polynomial arithmetic over \(\mathbb Q(i)\). For every \(1\le d\le24\) I generated the principal determinants by expansion, compared all coefficients to the closed formula, and checked the full phase identity. For the variation I used
\[
h'=\frac{2d}{1+u^2/256}-2d-\frac4{(u-5)^2+4},\qquad h(0)=0 .
\]
With \(Y=(h+b)T\) through the needed orders, I obtained \(\dot P\) by multiplying \(i[Y]_{<2d}\) by \(Q^{-1}\bmod P\). I verified the full reflected equation, the vanishing degree-\(2d\) coefficient, and
\[
2d\dot P-\lfloor Y/u^{2d}\rfloor P'\equiv0\pmod P,
\]
where the floor denotes the polynomial quotient of the truncated input. All 24 degrees passed. Doubling the slope left a nonzero constant residual, and omitting \(b\) left a nonzero degree-\(2d\) coefficient in every degree.

My independent `coupled.py` used \(x=\tan(t/2)\), centers \(a=(-0.6,-0.2,0.25,0.7)\), widths \(L=(0.025,0.018,0.012,0.008)\), and degrees \(1,2,3,4\). I mapped each local root to \(z=(a+Lw)/(1-aLw)\). For each group \(j\) and \(1\le k\le2d_j\) I used the residual
\[
-2\Im\left[
\sum_z\left(\frac{L_j}{z-a_j}\right)^k
-\frac{d_j}{L_j}\left(\frac{L_j}{i-a_j}\right)^k
\right].
\]
These are the phase-derivative coefficients in the affine coordinate \((x-a_j)/L_j\). The change from the paper’s chart has nonzero derivative at the center, so vanishing of the required jets is equivalent. I used polynomial roots and an analytic Jacobian. The maximum initial residual was \(0.01347098\), the maximum after six steps was \(1.27\times10^{-13}\), the minimum scaled imaginary part was \(0.52624425\), and dropping exterior terms at the solution gave \(0.01353703\).

I also ran the two release programs sequentially with assertions enabled and compared stdout byte for byte with the two saved files. Both matched. The released four-group solve gave a maximum residual of \(7.11\times10^{-15}\). All seven SHA-256 comparisons passed. The finite checks support exactly the ranges claimed. Neither proof depends on extrapolation from them.

## What failed

**COMPUTED.** Both deliberate changes to the exact calculation failed in all 24 degrees. Both floating-point controls exceeded \(10^{-4}\). The independent common-coordinate calculation and the release use different residual scales, which accounts for different maximum residuals.

**PROVED.** Taking \(D_j\asymp1\) fails the Blaschke condition for these groups. A single approximation with error \(O(1/n)\), diverging slope, and length comparable to \(1/\log n\) fails by §6. I found no missing case or invalid inference in the claimed partial result.

## What I did not check

I did not reproduce the historical search record in line 323, audit the full proofs of the source’s finite-product theorems, or verify the authorship and review-history statements. I read the shell wrapper and checked the digests and program outputs directly. I did not invoke the wrapper because it creates a temporary file in the read-only release directory. The environment rejected the requested lower scheduling priority for the short exact run, which completed successfully. I did not compute asymptotic coefficient maxima, certify floating-point roots by interval arithmetic, or settle the exact reciprocal-logarithm question.
