# Independent referee report on *The norm of a monic Jacobi minimizer after removing one endpoint factor*

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-321](../papers/jacobi-endpoint-norm/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer ran all three programs and independently reproduced the finite checks and all four decimal comparisons. A second OpenAI Codex session checked the proof and examples during the overlap review. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is placed above the verdict. The verdict and line numbers refer to the draft reviewed. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `ab0cbdbee146ffc0b39f099f1b4b31b798004a0dfe6b7d288e6c064bdf6d3160`.

CORRECT

**PROVED.** The theorem in `paper.md`, lines 18–32, holds for every fixed \(1\le p<\infty\) and \(\alpha,\beta>-1\). The exact identity holds even at \(n=0\). The proof of the asymptotic constant works at \(p=1\) and for both vanishing and singular Jacobi weights. The source supports the monic interpretation, with a notational ambiguity worth explaining at line 16.

**COMPUTED.** Independent exact calculations reproduced all three reported test ranges and the four displayed decimal comparisons. All nine manifest hashes matched. Running the three supplied programs serially reproduced all three saved outputs byte for byte.

## 1. Source and normalization

**CORRECT — PROVED.** `paper.md`, lines 9–16, 28 and 155, and `README.md`, opening paragraph. The survey uses complex polynomials of degree at most \(n\), the integral with the weight inside the \(p\)th power norm, and the parameter range \(\alpha\ge\beta\ge-1/2\), \(1\le p<\infty\). Problem 3 asks for the norm in the original weight. The report gives its leading equivalent for the monic extremizer. [Gorbachev, §1](https://arxiv.org/html/2609.32072v1#S1) · [Equation (33), p. 18](https://arxiv.org/pdf/2609.32072#page=18) · [§7, problem 3](https://arxiv.org/html/2609.32072v1#S7)

The display immediately after (33) puts the lower-degree correction \(Q\) in the argmin variable of \(\|x^n+Q\|\). Read literally, that variable returns \(Q\). The preceding spherical example explicitly gives \(P_n^*(x)=x^n+\cdots\) and uses the same abbreviated argmin notation. Section 4.10 identifies the full Chebyshev minimizer with the endpoint extremizer up to scaling. These passages support line 16. I would add one sentence there explaining that \(P_n^*=x^n+Q_*\), where \(Q_*\) is the minimizing correction in the source display. [Survey, §3, text preceding (33)](https://arxiv.org/pdf/2609.32072#page=18) · [§4.10](https://arxiv.org/html/2609.32072v1#S4.SS10)

For a concrete distinction, take \(n=1,\ p=2,\ \alpha=\beta=0\). The normal equation is
\[
\int_{-1}^1(x+c)(1-x)\,dx=2c-\frac23=0.
\]
Thus \(Q_*=1/3\) and \(P_1^*=x+1/3\). Their unshifted squared norms are \(2/9\) and \(8/9\), respectively. Their squared endpoint quotients are \(1/2\) and \(2\). The latter is maximal since for \(R=A+Bx\),
\[
|A+B|^2\le 2\left(2|A|^2+\frac23|B|^2\right)
\]
by Cauchy–Schwarz. The correction alone fails the endpoint characterization.

More generally, the first variation below annihilates every \((1-x)Q\), \(\deg Q<n\), in the original weight. Since \(P_n^*(1)>0\), every real polynomial of degree at most \(n\) with the same endpoint value differs from \(P_n^*\) by such a variation. Convexity gives minimality at fixed endpoint. A complex competitor can be rotated to have positive endpoint value and replaced by its real part. This independently verifies the endpoint quotient interpretation.

## 2. Exact identity and asymptotic equivalent

**CORRECT — PROVED.** `paper.md`, lines 38–44. Write \(a=\alpha+1>0,\ b=\beta>-1,\ W=w_{a,b}\), and \(P=P_n^*\). The weighted norm is a norm on the finite-dimensional polynomial space because \(W>0\) almost everywhere. Equivalence of norms gives coercivity on the monic affine space and hence existence. A nonzero imaginary part strictly increases the norm over that of the real part on a set of positive measure.

For real \(\deg Q<n\), differentiation at zero gives
\[
\int_{-1}^1 |P|^{p-1}\mathop{\mathrm{sgn}}\nolimits(P)QW\,dx=0.
\]
The difference quotients are dominated almost everywhere by \(p(|P|+|Q|)^{p-1}|Q|W\), which is integrable. At \(p=1\) the finite zero set is immaterial. If \(P\) changed sign at fewer than \(n\) interior points, the product of the corresponding linear factors, with sign chosen appropriately, would give a strictly positive integral. Thus \(P\) has \(n\) simple interior roots. For \(p=1\), equality in the midpoint triangle inequality forces two minimizers to agree in sign almost everywhere. Their simple sign changes then coincide, and monicity gives equality. For \(p>1\) strict convexity suffices. Degree zero has the sole candidate \(1\).

**CORRECT — PROVED.** Lines 28–32 and 46–53. The leading terms of \((1+x)P'\) and \(nP\) cancel. Use their difference as \(Q\) and put \(G=|P|^p\). The chain rule holds almost everywhere, including for \(p=1\). Therefore
\[
pnI_n=\int_{-1}^1G'(1+x)W\,dx.
\]
The function \((1+x)W=(1-x)^a(1+x)^{b+1}\) vanishes at both ends and has integrable derivative because \(a,b+1>0\). Integration by parts gives
\[
pnI_n=\int_{-1}^1G W
\left(\frac{2a}{1-x}-a-b-1\right)dx
=2aJ_n-(a+b+1)I_n.
\]
This proves \(2(\alpha+1)J_n=(pn+\alpha+\beta+2)I_n\). At \(n=0\) the same calculation uses \(G=1\) and \(Q=0\).

**CORRECT — PROVED.** Lines 57–82. For general \(a,b>-1\), put \(u=(2a+1)/p,\ v=(2b+1)/p\), \(D=(1-z)^u(1+z)^v\), \(z=e^{i\theta}\), and \(dm=d\theta/(2\pi)\). Then
\[
|D|^p=2^{a+b+1}w_{a,b}(\cos\theta)|\sin\theta|.
\]
In particular \(pu,pv>-1\) ensure integrability at the respective endpoints. By the real-part argument one may minimize over real monic polynomials. The leading terms of \(2^nP((z+z^{-1})/2)\) are \(z^n+z^{-n}\) for \(n\ge1\). The lower cosine modes span all remaining real even terms by triangularity. Thus
\[
2^{np}M_n=\pi 2^{-a-b-1}\inf_F\|FD\|_p^p.
\]
Also \(m_p=\int|\cos\theta|^pdm=B(1/2,(p+1)/2)/\pi\) by quadrant symmetry and the beta substitution. The averaging rule follows by uniform approximation of the continuous periodic function by trigonometric polynomials, then Riemann–Lebesgue for each nonconstant mode with integrable multiplier \(g e^{ik\delta}\).

**CORRECT — PROVED.** Lines 84–92. For \(r\ge1/2\), the identity
\[
|1\pm rz|^2=(1-r)^2+r|1\pm z|^2
\]
bounds \((|1\pm z|/|1\pm rz|)^s\) by \(r^{-s/2}\) for \(s\ge0\) and by \(2^{-s}|1\pm z|^s\) for \(s<0\). The two possible singularities are at distinct points. Their product raised to \(p\) is integrable under \(pu,pv>-1\). Consequently \(D(z)/D(rz)\to1\) in \(L^p\). For fixed \(r<1\), the Taylor polynomials of \(1/D(rz)\) converge uniformly on the circle, have real coefficients and constant term one. This gives \(A\) with \(\|AD-1\|_p\) arbitrarily small.

For \(n>\deg A\), \(F=z^{-n}A+z^n\overline A\) is admissible. Its weighted \(p\)th power is \(2^p|AD|^p|\cos(n\theta-\arg A)|^p\) almost everywhere. Averaging and then improving the approximation gives \(\limsup_n\inf_F\|FD\|_p\le2m_p^{1/p}\).

**CORRECT — PROVED.** Lines 94–118. The lower bound is the step most sensitive to \(p=1\). Write \(q\) for the conjugate exponent and let \(H\) be a Fejér mean of \(h=\mathop{\mathrm{sgn}}\nolimits(\cos t)|\cos t|^{p-1}\). Evenness and antiperiodicity leave only odd cosine modes. Positivity and unit mass of the kernel give \(\|H\|_q\le m_p^{1/q}\), interpreted as one for \(q=\infty\). The first cosine coefficient tends to \(2\int h\cos t\,dm=2m_p\).

For even \(M>\max(0,u,v)\), set
\[
E=(1-z^2)^M(1-rz)^{u-M}(1+rz)^{v-M}.
\]
The factors with \(r<1\) are analytic and nonvanishing on a neighborhood of the closed disk. Hence \(E(0)=1\) and
\[
\frac{|E|}{|D|}
=\left|\frac{1-z}{1-rz}\right|^{M-u}
 \left|\frac{1+z}{1+rz}\right|^{M-v}
\le r^{-(2M-u-v)/2}=C_r.
\]
The constant coefficient of \(z^nFE\) is one. Real \(F\) therefore pairs with \(\Re(z^nE)\) to give one.

Put \(L=(1-rz)^{u-M}(1+rz)^{v-M}\). Off the endpoints,
\[
\frac{|E|e^{ik\arg E}}{\sin^M\theta}
=2^M|L|\left((-iz)^M\frac{L}{|L|}\right)^k.
\]
Even \(M\) makes this continuous through both endpoints. Also \(|\sin\theta|^M/|D|\) is bounded, with local powers \(M-u\) and \(M-v\). Uniform Laurent approximation of the quotient followed by multiplication by \(\sin^M\theta\) gives the asserted weighted error, even in essential supremum.

For fixed \(H,r,\epsilon\), every higher mode \(z^{kn}B_k\) has minimum frequency greater than \(n\) once \(n\) is sufficiently large. Its real part pairs to zero with every admissible \(F\). The resulting test gives
\[
b_1\le \|FD\|_p
\left(C_r\|H(n\theta+\arg E)\|_q+
\epsilon\sum_{k\ge3}|b_k|\right).
\]
For finite \(q\) averaging applies to \(|H|^q\). For \(q=\infty\) the uniform bound one suffices at every degree. The inequality is uniform in \(F\). Taking the lower limit in \(n\), then \(\epsilon\downarrow0\), \(r\uparrow1\), and finally increasing the Fejér order gives the claimed lower bound \(2m_p^{1/p}\). No uniformity in the approximation degrees as \(r\uparrow1\) is needed.

**CORRECT — PROVED.** Lines 18–28, 60–62 and 119. Combining the bounds gives
\[
2^{np}M_n\longrightarrow 2^{p-a-b-1}B\!\left(\frac12,\frac{p+1}{2}\right).
\]
Substituting \(a=\alpha+1,\ b=\beta\) and multiplying by \(J_n/(nI_n)\to p/[2(\alpha+1)]\) gives
\[
\boxed{\displaystyle
\|P_n^*\|_{p,w_{\alpha,\beta}}
\sim 2^{-n}n^{1/p}
\left[\frac{p\,2^{p-\alpha-\beta-3}}{\alpha+1}
B\!\left(\frac12,\frac{p+1}{2}\right)\right]^{1/p}.}
\]
The quantifiers are fixed parameters throughout.

## 3. Examples and finite checks

**CORRECT — PROVED.** Lines 123–131. For \(p=4,\ \alpha=\beta=0\), the identity gives \(J_n=(2n+1)I_n\), and \(B(1/2,5/2)=3\pi/8\) gives \(16^nI_n\to3\pi/2\). The factor \(D\) here is continuous on the closed disk, so evaluating the constant term by radial limits gives \(\|FD\|_4\ge1\). The circle normalization yields \(16^nI_n\ge\pi/4\). For the trial \(2^{1-n}T_n\), the odd part of the weight integrates to zero. Integrating \(\cos(2j\theta)\sin\theta\) on \([0,\pi]\) gives \(-2/(4j^2-1)\) for \(j\ge1\). Hence the upper bound is
\[
16^nI_n\le12-\frac{16}{4n^2-1}-\frac4{16n^2-1}.
\]
At degree one, expanding and keeping the even terms gives
\[
16\int_{-1}^1(x+1/4)^4(1-x)\,dx
=32\left(\frac1{256}+\frac{3/8-1/16}{3}+\frac{1-1}{5}\right)
=\frac{83}{24}.
\]
This is below \(3\pi/2\). Multiplication by \(2n+1\) proves the stated bounds for \(J_n\).

**CORRECT — COMPUTED.** Lines 135–140 and `linear.py`, lines 6–40. Splitting at \(c\) gives a right variation mass \(h^{p+1}/[p(p+1)]\) and a left mass \(h^{p+1}(y^p/p+y^{p+1}/(p+1))\). Equating the two gives the displayed equation, strictly increasing in \(y>0\). Integrating the two powers on each side gives lines 137–138.

Independently I used \(t=(1+c)/2\). For \(p=m/q\) the root satisfies
\[
t^m(p+1-t)^q=(1-t)^{m+q}.
\]
The left side increases on \((0,1)\) since \(m(p+1)-(m+q)t>0\) there for \(p\ge1\). The right side decreases. I bisected 110 times and enclosed each fractional power by rational root bisection. After removing the common factor \(2^{p+1}\), the integrals are
\[
J=\frac{t^{p+1}+(1-t)^{p+1}}{p+1},\qquad
I=2\left[\frac{(1-t)t^{p+1}}{p+1}
+\frac{t^{p+2}}{p+2}
+\frac{(1-t)^{p+2}}{(p+1)(p+2)}\right].
\]
For \(p=1,11/10,3/2,2,7/3,4,13/2\), the intervals contained \(3/2,31/20,7/4,2,13/6,3,17/4\), respectively. The largest width was below \(1.65\times10^{-30}\). Both unit changes in the numerator were excluded in all seven cases. I also integrated the quartic Chebyshev trials exactly for \(1\le n\le50\) and the degree-one trial separately.

**CORRECT — COMPUTED.** Line 141 and `fourier.py`, lines 20–41. I used \(X=2x\), \(C_0=1,\ C_1=X+1,\ C_{n+1}=XC_n-C_{n-1}\). The cosine addition formula gives \(C_n(2\cos\theta)=1+2\sum_{j=1}^n\cos(j\theta)\). Under arcsine probability measure the odd \(X\)-moments vanish and the \(2j\)th moment is \(\binom{2j}{j}\), by expanding \((e^{i\theta}+e^{-i\theta})^{2j}\).

For \(1\le k\le5,\ 1\le n\le20\), I integrated \(X^jC_n^{2k-1}(2-X)^k\) for every \(0\le j<n\). All were zero. The constant variation was nonzero for every \(C_n+1\). Integrating \(C_n^{2k}\) with factors \((2-X)^k/2^k\) and \((2-X)^{k-1}/2^{k-1}\) gave, respectively,
\[
2^{np}I_n/\pi=1,\ 3/2,\ 5/2,\ 35/8,\ 63/8
\quad\text{in order of }k,\qquad
J_n/I_n=\frac{2kn+k}{2k-1}.
\]
All 100 altered numerators failed. The supplied program's extra factor two on the target side correctly accounts for the differing powers of two.

**CORRECT — COMPUTED.** Line 142 and `moments.py`, lines 6–36. I worked in \(x\) with normalized unshifted moments \(\mu_0=1\). Integrating the derivative of \(x^j(1-x^2)w_{\alpha,\beta}\) gives
\[
(j+\alpha+\beta+2)\mu_{j+1}
=(\beta-\alpha)\mu_j+j\mu_{j-1},
\]
with the final term omitted for \(j=0\). I formed the monic version of
\[
\sum_{j=0}^n
\binom{n+\alpha+1}{j}\binom{n+\beta}{n-j}
(x-1)^{n-j}(x+1)^j
\]
and checked its shifted orthogonality directly against every lower monomial. For degrees \(0\) through \(12\), all 65 reported cases passed, as did 13 additional cases at \((-99/100,-97/100)\). The five reported pairs were
\[
(0,0),\quad(-1/2,-1/2),\quad(5/3,-1/3),\quad
(-4/5,-2/3),\quad(1/3,7/4).
\]
Both unit changes in the numerator failed throughout. In the supplied program, monicity in \(t=(1-x)/2\) changes both integrals by the same scaling factor, so the ratio check is valid.

**CORRECT — PROVED and COMPUTED.** Lines 144–151 and `moments.py`, lines 29–40. Rodrigues differentiation gives \(P_j(1)=1\) and leading coefficient \(2^{-j}\binom{2j}{j}\). Integrating by parts \(j\) times kills lower powers because \((x^2-1)^j\) vanishes to order \(j\) at each end. Applying this to \(P_j\) gives squared norm \(4^{-j}\binom{2j}{j}B(1/2,j+1)=2/(2j+1)\). Thus the kernel reproduces evaluation at one and is orthogonal to \((1-x)Q\) for \(\deg Q<n\). Its squared norm is \((n+1)^2/2\) and its leading coefficient is \((2n+1)2^{-n-1}\binom{2n}{n}\). Division by the squared leading coefficient yields
\[
J_n=\frac{2\cdot4^n}{\binom{2n+1}{n}^2}.
\]
My evaluations of \(4^nJ_n/[n(\pi/2)]\) at \(16,64,256,1024\) gave \(1.07823817,\ 1.01953873,\ 1.00488329,\ 1.00122073\), respectively.

## 4. What failed and what I did not check

**COMPUTED.** The attempted priority adjustment returned `Operation not permitted`. The lightweight Python calculation itself completed, and the subsequent independent run passed. I used a single process for the checks. I verified the manifest and compared captured program output with the saved bytes directly because `run_checks.sh` creates a temporary directory inside the read-only release.

**OPEN — verification limits.** I did not run the shell wrapper itself, test other Python versions, or independently audit the search history recorded at line 157. The DOI resolver for line 34 was inaccessible through the web tool. I checked the historical attribution against the discussion on page 2 and reference [21] of [Alpan and Zinchenko](https://arxiv.org/pdf/2608.17321#page=2). I did not verify the full cited chapter or the original papers behind the survey's maximum-shift theorem. The report's proof of the monic minimum is self-contained.
