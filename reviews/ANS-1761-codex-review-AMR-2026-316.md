# Referee report on *Uniform approximation by normalized Bessel functions below the Dai–Gorbachev–Tikhonov threshold*, before publication edits

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-316](../papers/bessel-uniform-approximation/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer checked the exterior error in both directions and the lower bound for series converging everywhere. The reviewer independently reproduced all 16 table entries and the signed first-mode example and ran both programs separately. The reviewer did not run the shell wrapper or compare the outputs byte for byte. A second OpenAI Codex session checked the source convention and the exterior estimates and independently confirmed that the first-mode estimate fails at α = −0.49. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is standardized above the verdict. The original verdict and line numbers refer to the draft reviewed. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `a6316c541b77df8b06592e88c2cffb4c0d042ce92726930f5aa7eb5c0101e84f`.

CORRECT

**PROVED — The theorem holds for every \(-\tfrac12<\alpha\le -0.272\).** The proof covers the class \(X_\alpha\) used in the cited source, finite sums, their uniform closure, and ordinary series converging everywhere including zero. I found no gap in either sign of the exterior estimate or in the lower bound for ordinary convergence.

**COMPUTED — All 16 numerical entries and the signed first-mode example agree with independent interval calculations.** Both supplied programs passed. The example at \(\alpha=-0.49\) shows why the first-mode estimate alone is insufficient.

**OPEN — The review leaves conditional convergence merely almost everywhere unresolved.** The manuscript explicitly excludes that interpretation at lines 342–344. The cited definition of \(X_\alpha\) requires absolute convergence almost everywhere.

Line numbers refer to `paper.md`, version 1. Program line numbers refer to each file separately.

## 1. Source, statement and scope — CORRECT, PROVED

**Lines 9–42, 342 and 348–354.** I read equation (55), the surrounding discussion, problem 9 and reference 34 in the survey. The target has order \(\alpha+1\), the approximating functions have order \(\alpha\), and the frequency ratios use the positive zeros of order \(\alpha+1\). The indexing starts at 1, so there is no free constant. The survey asks for the open interval \((-\tfrac12,-0.272)\). The manuscript includes the shared endpoint \(-0.272\) and correctly attributes the result there. [Gorbachev, equation (55) and §7, problem 9](https://arxiv.org/html/2609.32072v1#S7)

The survey leaves convergence implicit. Its reference 34 defines \(X_\alpha\) just before (1.9) using real coefficients, an essentially bounded sum and absolute convergence almost everywhere. Theorem 1.3 and (1.10) give the stated mean for \(\alpha\ge-0.272\). Equations (3.11), (5.6)–(5.10) agree with the normalization, coefficient sign and mean used here. The first-mode test corresponds to (5.12). [Dai, Gorbachev and Tikhonov, pp. 5, 9 and 16–19](https://arxiv.org/pdf/1907.03832)

The sharp error is
\[
c=\frac{2\alpha+2}{Q^{2\alpha+2}}
   \int_0^Q j_{\alpha+1}(t)t^{2\alpha+1}\,dt
={}_1F_2\!\left(\alpha+1;\alpha+2,\alpha+2;-Q^2/4\right).
\]
The coefficients at lines 33–40 attain it. The assertion for finite sums concerns the infimum, with no claim of finite attainment. The summary in `README.md`, lines 3–5, agrees with the theorem.

## 2. Zeros, lower bound and expansion — CORRECT, PROVED

**Lines 44–62.** Use \(h=\alpha+\tfrac12\), \(p=2h\), \(\nu=\alpha+1\), \(d=p+3\), \(Q=q_1\), \(x=t/Q\) and \(f(x)=j_\nu(Qx)\). Here \(0<p\le0.456<1\). The first zero gives \(f>0\) on \([0,1)\). Integration of its power series multiplies term \(n\) by
\[
\frac{p+1}{p+1+2n}=\frac{(\alpha+1)_n}{(\alpha+2)_n},
\]
which proves the displayed value of \(c\).

For \(u=t^{1+h}j_\nu(t)\), the regular behavior at zero gives \(\omega(t)\sim t/(1+h)\) in the sine-cosine coordinates of line 54. The differential equation gives
\[
(t-\omega)'=h(1+h)t^{-2}\sin^2\omega .
\]
The phase cannot cross zero downwards, and \(\omega\le t\). Integrating with \(\sin^2\omega\le\min(t^2,1)\) bounds the limiting shift by \(2h(1+h)\). The fixed-order expansions of \(J_\nu,J'_\nu\) give the limiting shift \(\pi h/2\) modulo \(2\pi\), with only that representative in the permitted interval. Each multiple of \(\pi\) is crossed upwards, with derivative 1 there. Consequently
\[
0\le \pi h/2-(q_k-k\pi)\le h(1+h)/(k\pi).
\]
In particular \(3.14/2-1.228/3.14>1.17\), and \(1.572<2(1.17)\) gives \(q_k\le kQ\) for \(k\ge2\), with equality for \(k=1\). The asymptotic formulas have the required phase and derivative signs. [DLMF §10.17, equations 3 and 9](https://dlmf.nist.gov/10.17)

**Lines 64–73.** The regular solution \(y_k(x)=j_\alpha(q_kx)\) has \(y_k'(1)=0\) and \(x^py_k'(x)\to0\) at zero. Integrating \((x^py_k')'=-q_k^2x^py_k\) gives mean zero. To justify passing to an arbitrary admissible sum, take a positive-measure sublevel set \(E\subset[1/2,1]\) of the absolute series. The uniform fixed-order expansion there gives
\[
\int_E |y_k(x)|\,dx\ \ge\
 C_\alpha q_k^{-h}\bigl(|E|/2+o(1)\bigr)
\]
by \(|\cos|\ge\cos^2\) and Riemann–Lebesgue. Tonelli on \(E\) yields \(\sum |a_k|q_k^{-h}<\infty\). On \((0,1]\), the weighted absolute sum is bounded by a constant times \(x^{p-h}\sum |a_k|q_k^{-h}\), which is integrable. The normalized weighted mean of the signed error is therefore \(c\), proving the essential-supremum lower bound.

**Lines 75–98.** On the mean-zero space, the inverse in line 85 is a bounded-kernel integral operator followed by orthogonal projection off constants. It is compact since the measure is finite and \(p<1\). Its flux vanishes at both ends. Integration by parts gives the symmetric form \(\int_0^1x^pv'\overline{w'}\,dx\) for the two inverse images. Zero energy forces the mean-zero image to vanish and hence the input to vanish. For an eigenvalue \(\lambda>0\), the double integral bounds the difference of two solutions with identical initial value by \(x^2/(2\lambda(p+1))\) times its supremum. This excludes the additional singular-end solution. The Neumann condition then gives precisely \(q_k\). The compact spectral theorem proves completeness.

Differentiating the expression in line 87 leaves \(2x^py_k^2\). Its endpoint values are zero and \(y_k(1)^2\). For \(v(x)=j_\alpha(Qux)\), integration of the two differential equations gives
\[
(q_k^2-Q^2u^2)\langle v,y_k\rangle
  =v'(1)y_k(1)
  =-\frac{Q^2u^2}{p+1}f(u)y_k(1).
\]
The quotient at \(k=u=1\) has a finite limit since \(f(1)=0\) is simple. Averaging \(v\) with density \((p+1)u^p\) gives \(f\). Projection therefore gives
\[
a_k=-\frac{2}{y_k(1)}
\int_0^1\frac{u^{p+2}f(u)}{(q_k/Q)^2-u^2}\,du
=-\frac{cw_k}{y_k(1)}.
\]
The weights are positive. The energy inequality yields \(|j_\alpha|\le1\) and \(|y_k(1)|\ge\mathcal R(1)q_k^{-p}\). Thus \(|a_k|=O(k^{p-2})\), summable even at the upper endpoint. Uniform absolute convergence promotes the expansion to the entire closed interval, including zero. At \(x=1\) it gives \(\sum w_k=1\). This also proves the signed error is \(c\) on \([0,Q]\).

## 3. Quantitative bounds — CORRECT, PROVED

**Lines 100–127.** Integrating the equation for \(f\) gives \(2\int_0^1x^{p+2}f(x)\,dx/c=K\), so \(q_k\le kQ\) gives the required lower weights. Factoring the first zero out of the product and normalizing at \(z=1-x^2=0\) gives \(f=bzH(z)\). The remaining factors have positive coefficients and summable linear terms. Counting the distinct indices in \(e_1e_n\) gives \((n+1)e_{n+1}\le e_1e_n\). Substitution into \(4(1-z)Y''-2dY'+Q^2Y=0\) gives exactly \(e_1=d/4\) and \(24e_2=d(d+2)-Q^2\). The two normalizing integrals are \(2/((p+1)d)\) and \(1/d\), yielding all four identities in lines 123–127. [DLMF 10.21.15](https://dlmf.nist.gov/10.21.E15)

**Lines 129–151.** For \(V=\ell,U\), the derivative of \(d(d+2)-V^2\) is \(4(d+1)-2VV'>0\). The signs for \(d/\ell\) and \(2d/U^2\) follow from \(2\ell-1.17d>0\) and \(2U-3.144d<0\). Endpoint substitution gives the bounds at line 132. The successive moment ratios for the two densities are \(2(n+2)/(d+2n+2)\) and \(2(n+1)/(d+2n+2)\). For the first density the product with \(d/(4(n+1))\) decreases in \(n\), justifying line 146 even though the moment ratio alone increases.

The degree-two lower bounds and the geometric upper tail give
\[
1.723<E_0<1.29+M<1.925,\qquad E_1>1.04+M/2.
\]
In particular \(E_1-0.70E_0>0.137-0.20M>0\). The remaining strict comparisons follow from
\[
\frac{1.015}{1.723}<0.59,\quad
\frac{1.015}{1.34}<0.76,\quad
\frac{0.56}{1.925}>0.29,\quad
\frac{2(0.59)}{3.14}<0.38.
\]
For \(k\ge2\), \(w_k<0.38/(0.8k^2-1)\le(0.38/0.55)k^{-2}<0.70k^{-2}\). Using \(j_\alpha(1)\ge1/2\), \(q_k\le3.51k\) and the integral test gives precisely the stated uniform truncation bound for \(N\ge1\).

## 4. Exterior phase and localization — CORRECT, PROVED

**Lines 153–187.** From \(f'(1)=(p+1)j_\alpha(Q)\) and \(j_\alpha'(Qx)=-Qxf(x)/(p+1)\), the first derivative term in \(B\) has the minus sign in line 165. The polar equations give \(\theta'=q-h\sin(2\theta)/x>0\) and \((\log R)'=-h(1-\cos(2\theta))/x\). Integrating the derivatives of \(C/x,S/x\) gives lines 180–183. For the first right side a lower bound is \(1-1/x-(1-1/x)=0\). An upper bound is \(1+1/x+(1+2h)(1-1/x)\le2+2h\). The second is bounded in modulus by \(1/x+(1+h)(1-1/x)\le1+h\). Since \((1+h)/q_k<0.4/k\), the phase and amplitude bounds follow, including \(\theta_1\le Qs\).

**Lines 189–212.** A strict overshoot requires \(-\sigma\sin\theta_1>0\). Monotonicity from phase zero gives the stated parity and \(m\ge1\). For \(\cos D\le0\) the first deficit is at least \(w_1>A/x\). Otherwise \(R_1\le1\) gives the half-angle bound, then \(D<1.52/x\). The increasing function \(3.51(x-1)+1.52/x\) has values below \(3.14\) and \(6.28\) at \(1.62\) and \(2.5\), respectively. Dividing by \(E\) uses \(r_1\le1\) on the favorable sine term. The first deficit is at least \(0.70(1-\cos D)\). Its subtraction leaves at most
\[
\sqrt{0.70^2+(0.59/x)^2}-0.70
\le \frac{0.59^2}{1.40x^2}<\frac{0.25}{x^2}.
\]
This proves the necessary condition used in both sign cases.

## 5. Negative error — CORRECT, PROVED

**Lines 214–246.** Both shifts are nonnegative for \(s>0.62\). The upper bound on \(2\phi_1-\phi_2\) is \(h(1.974s+0.2)\), and the lower bound is \(-1.572hs\). The second deficit satisfies
\[
1+r_2\cos\theta_2\ge 2\cos^2D-h(2s+0.6).
\]
This uses the full \(1-r_2\le0.4h\) loss, including when \(\cos\theta_2>0\). The actual deficit is nonnegative, so taking only \(0.07\) of its weight is valid even if the lower estimate is negative.

For \(1.62<x\le2.5\), \(0.07(2s+0.6)\le0.252<\log(1.62)-0.2\). The remaining quadratic after the half-angle substitution is bounded below by
\[
0.98t_0^2-2(0.59/1.62)t_0+0.14>0
\]
because \((0.59/1.62)^2<0.98(0.14)\). For \(x>2.5\),
\[
2D+|\Delta|<3.04/2.5+0.5/(2.5\cdot0.7)<1.57.
\]
The second cosine is positive, costing at least \(0.07>0.25/x^2\). The two ranges include the transition point and exclude every negative overshoot.

## 6. Positive error and uniform approximation — CORRECT, PROVED

**Lines 248–282.** Even \(m\) forces \(x>2.5\). The bound on \(hL\) implies \(h(\log x+0.2)<0.1\), giving \(0.9<R_k\le r_k\le1\). For \(k\ge2\), \(2(1.17s-0.4)\ge1.572s\) gives \(\phi_k\le k\phi_1\), with equality for \(k=1\). Thus \(kD\le u_k\le ka\). Even parity is essential here.

The two sine chords give \(1-\cos u\ge2u^2/\pi^2\) up to \(\pi\) and \(4u^2/\pi^2\) up to \(\pi/2\). Also \(1-r_k\cos u=(1-r_k)+r_k(1-\cos u)\). Both integer cutoffs are inclusive. The extra weight \(0.41\) on mode 1 compensates for both floor losses since \(0.41(0.4)>2(0.29)(0.2)\). Consequently the total deficit is at least \(0.9(0.29)(0.3)\pi D/r\).

Multiplying by \(x/D\), the phase contribution is at least \(0.61/r\) and the logarithmic contribution is at least \(0.44(r-1)\) since \((r-1)D\le1.572h(x-1)\). The resulting contradiction follows from
\[
4(0.61)(0.44)-(0.59+0.44)^2=0.0127>0.
\]
Thus \(|B|\le1\) for all \(x\ge1\). Uniform convergence supplies finite approximants with errors tending to \(c\), and the weighted mean is continuous under uniform limits. This proves both additional infima.

## 7. Ordinary convergence everywhere — CORRECT, PROVED

**Lines 284–301.** Convergence at zero gives \(\sum a_k\) convergent, hence bounded coefficients. The primitive series \(S\) converges uniformly, and its derivative has a locally summable majorant \(O(k^{-1-h})\) away from zero. Splitting at \(k\asymp1/x\) gives \(S(x)-S(0)=O(x)\). The centered quotient of the homogeneous solution has multiplier \(-\mathop{\mathrm{sinc}}^2(q_kv/2)\) on \(a_ky_k(x)\). Its variation in \(k\) is uniformly bounded by the integral of the absolute derivative of squared sinc on the positive axis. Summation by parts therefore preserves the ordinary sum at each interior point. The two forcing terms have the same sign under reversal of the step. Each tends to \(-pS'(x)/(2x)\), since \(|\sin(q_k(v-t))/q_k|\le v-t\) and \(\int_0^v(v-t)\,dt=v^2/2\). This proves line 291.

**Lines 303–317.** Put \(T=S+U\). Then \(D_s^2T=f-c-F-pT'/x\). For the inverse of \(z=x^{1-p}\), the common displacement of the two arguments contributes \(x''T'\), while their symmetric separation contributes \(x'^2 D_s^2T\). Since \(x''=px'^2/x\), the drift cancels. The endpoint slopes vanish by \(O(x)/x^{1-p}\to0\) at zero and \(S'(1)=U'(1)=0\) at one.

If the essential error is below \(c\), the symmetric second derivative in line 307 is strictly negative almost everywhere and finite everywhere inside. The change of variable preserves null sets by restricting to countably many compact interior intervals. The sum of the open-set indicators in line 314 is integrable since the lengths are summable. On a neighborhood of each exceptional point the first \(N\) terms give a second difference quotient at most \(-N\) for \(W\), and the remainder is concave. Thus \(V+\varepsilon W\) has strictly negative upper symmetric second derivative at every interior point. A negative minimum after subtraction of a chord is impossible. Passing to the limit proves concavity of \(V\), whose two zero endpoint slopes force constancy. This contradicts strict negativity almost everywhere. The argument uses both \(h>0\) and \(p<1\) within the stated range.

## 8. Numerical enclosures and programs — CORRECT, COMPUTED

**Lines 319–340, `projections.py` lines 8–102.** I independently evaluated the weights from the integral in line 78. I used interval arithmetic at 65 decimal digits, with floating-point Bessel zeros only to propose brackets of width \(10^{-25}\). I checked opposite endpoint signs using the defining series and the zero-index bounds. With \(f(u)=\sum b_nu^{2n}\), \(z=(Q/q_2)^2\), the two integrals before multiplication by \(2/c\) are
\[
I_1=-\sum_{n\ge1}b_n\sum_{i=0}^{n-1}\frac1{p+3+2i},
\qquad
I_2=\sum_{m\ge0}z^{m+1}\sum_{n\ge0}\frac{b_n}{p+3+2m+2n}.
\]
The first uses \(f(1)=0\) before division by \(1-u^2\). I retained \(n\le48\), bounding the tail including the factor \(n\) by \(2(49)7^{98}/98!<10^{-60}\). For \(I_2\) I retained \(0\le m<100\), checked \(z<0.35\) and bounded the omitted integral by \(z^{101}/(1-z)\) using \(0\le f\le1\).

Each entry below is a lower endpoint with upper endpoint obtained by adding \(10^{-10}\).

| \(\alpha\) | \(Q\) | \(c\) | \(w_1\) | \(w_2\) |
|---:|---:|---:|---:|---:|
| \(-0.49\) | 3.1557652641 | 0.5839828323 | 0.7651963587 | 0.0957821985 |
| \(-0.40\) | 3.2825455860 | 0.5375029207 | 0.7602422272 | 0.0967200171 |
| \(-0.30\) | 3.4218901538 | 0.4916485746 | 0.7550847285 | 0.0976291023 |
| \(-0.272\) | 3.4606399853 | 0.4797720974 | 0.7537006665 | 0.0978612444 |

At \(\alpha=-0.49,\ x=49/25\), writing \(B_1=f(x)/c+w_1G_1(x)\), I obtained
\[
-0.7860444264<B_1<-0.7860444263,\qquad
0.0208480675<|B_1|-w_1<0.0208480676.
\]
Hence the bound \(|B_1|+1-w_1\) exceeds one. This is a counterexample to extending the sufficient first-mode estimate to this order. It is consistent with the full theorem.

The supplied calculation uses the orthogonal projection directly. Its degree-80 remainder bound is approximately \(8.357\cdot10^{-54}\). The midpoint error after 76 bisections is at most \(2^{-77}\). The derivative bound applies to both orders, and all arguments used are below 7. If each factor has error at most \(\eta=2\cdot2^{-77}+10^{-50}\), a product has error at most \(2\eta+\eta^2<10^{-21}\). The unnormalized integration measure has mass at most one. The interval divisions check the denominators, and the floor check also works for the negative test value. All eight reversed signs were rejected.

**Line 340, `bounds.py` lines 8–87.** The 228 closed intervals cover \(0\le h\le0.228\) with no gap. I separately checked 36 rational comparisons using the analytic endpoints, eight terms of the logarithm series and its geometric remainder. All passed. The three failing controls are genuine. The reduced logarithmic allowance gives \(\log(1.62)-0.24<0.252\), the changed quadratic has \((0.60/1.60)^2-0.98(0.14)=0.003425>0\), and at \(\cos D=24/25\) the clipped left side is \(1<1152/625\).

**Release files — CORRECT, COMPUTED.** All seven SHA-256 entries matched. I ran the two supplied Python programs sequentially with assertions enabled and compared their displayed results with both saved outputs. Both exited successfully.

## What failed

**COMPUTED — A short truncation was inconclusive near the lower endpoint.** I tested 64 modes at \(h=10^{-6},0.01,0.1,0.228\) using 35-digit arithmetic. For each order I used \(x=i/100\) for \(101\le i\le400\), \(x=m-0.001\) for \(m=3,5,7,9,11,101\), and \(49/25\), giving 307 distinct arguments per order. At \(h=10^{-6},x=2.999\), the partial signed error was approximately \(0.99512346162\). Adding the entire unused weight gave \(1.0004531197\). Extending that point to 512 modes gave \(0.99908172246\), or \(0.99975247192\) with the unused weight added. These are floating-point probes. The proof for all \(x\) rests on the phase count in Section 6.

**PROVED — No counterexample or missing case emerged in the stated theorem.** The small-\(h\) test illustrates why a fixed short truncation cannot certify the exterior estimate by itself. The analytic proof uses a variable number of modes and accounts for the second mode's amplitude loss.

## What I did not check

**OPEN — Scope and verification limits.** I did not establish the infimum for conditionally convergent series that converge only almost everywhere, or for ordinary convergence on \(x>0\) with convergence at zero omitted. I did not audit the earlier paper’s proof of its numerical threshold, compare the full journal article with the preprint, or verify the search history at line 344. I ran the supplied programs individually because the shell wrapper creates a temporary directory inside the read-only release. I did not run that wrapper or independently perform its byte-for-byte `diff`.
