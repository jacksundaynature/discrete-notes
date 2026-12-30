# Referee report on *A full-radius discrete maximal inequality for cross-polytopes*, version 1

> *Editorial note (2026-12-30, added at publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-398](../papers/cross-polytope-maximal/paper.md) in a separate session of the same kind of system as the author of the verified draft. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee found two repeated introductions in a citation. The overlap reviewer checked the restored large-radius hypothesis, cancellation, square-function estimate, final dyadic block and finite checks. The publication edits received no further referee review. The referee’s own check programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading replaces the original heading. This note and any missing final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `5abd93f714b1287236600a0f41ec2e1de8dd44f2ddc67426856319140f9ec553`.

CORRECT

**PROVED — CORRECT overall.** The theorem in `paper.md`, lines 15–19, follows from the two cited maximal inequalities. The multiplier estimate (1) is uniform in frequency, including the boundary between the two frequency regions. Its error has the required square sum through \(M=d^{3/2}\). The passage to all radii and the uniformity in \(2\le p\le\infty\) are valid.

**PROVED — GAP in the presentation, repairable.** Lines 23–67 repeat the introduction and break the statement of the large-radius hypothesis. The displayed inputs at lines 68–71 are correct. I give the replacement text below. Line references refer to the supplied 206-line `paper.md`.

**COMPUTED — CORRECT.** I independently reproduced the 385 exact comparisons, the five rows of multiplier diagnostics, and the 30 contour comparisons. Both supplied Python programs reproduced their saved output. All seven SHA-256 entries matched.

**OPEN — scope.** The proof handles the cross-polytope in every positive dimension. The supremum over all 1-symmetric convex bodies in Conjecture 1.7 remains outside the argument.

## 1. Statement, sources and examples

### CORRECT — PROVED. Definitions and quantifiers, lines 9–21, 31–43 and 53–65

I read the version 1 source text, Definition 1.1 on pp. 1–2, the averaging operator on p. 2, and Conjecture 1.7 and Question 1.8 on p. 5. The conjecture asks for one bound uniform over \(p\in[2,\infty]\), \(d\in\mathbb N\), and \(G\in\mathcal F_d\), with all real \(t>0\) in the pointwise supremum. The family consists of closed bounded convex bodies with nonempty interior invariant under coordinate permutations and independent sign changes. The normalized average uses \(f(x-y)\) over \(tG\cap\mathbb Z^d\). [Niksiński, *High-dimensional discrete 1-symmetric convex bodies and dimension-free estimates for maximal functions*](https://arxiv.org/abs/2608.17302)

For \(G=B=\{x:\sum_j|x_j|\le1\}\), the norm of a lattice point is integral. Thus \(tB\cap\mathbb Z^d=B_{\lfloor t\rfloor}\). Every positive integer radius occurs, and \(0<t<1\) gives the identity. The body satisfies both invariances and has nonempty interior even for \(d=1\). This proves the stated identification, including the endpoint \(p=\infty\). The title and theorem have the same scope.

### CORRECT — PROVED. External inputs, lines 67–71 and 190

Theorem 1.14 allows every fixed \(c>0\) and \(1<p<\infty\), with the interval \([cd^{3/2},\infty)\). Theorem 1.17 gives a universal bound on the dyadic radii for \(2\le p<\infty\). Theorem 1.15 gives the stated small-radius background for \(0<\varepsilon<1\). The operators are normalized lattice **ball** averages. Taking \(c=1\) and \(p=2\) gives both terms of lines 69–70. If the dyadic indexing starts at \(1\), adding \(T_1\) costs at most \(\|f\|_2\) by the triangle inequality for translates. The source formulation for real-valued functions also suffices for complex \(f\) since \(|T_M f|\le T_M|f|\). [Kosz, Niksiński and Wróbel, Theorems 1.14–1.17, pp. 4–5](https://arxiv.org/pdf/2604.15844#page=4)

For nonsquare \(d\), the lower range ends at \(\lfloor d^{3/2}\rfloor\) and the upper one includes \(\lceil d^{3/2}\rceil\). For square \(d\), the common endpoint is covered twice. This also covers \(d=1\).

### CORRECT — PROVED. Consecutive dyadic volumes, line 72

Put \(H(z)=(1+z)/(1-z)\). Since \(H(z)^d\) counts exact shells and \(2^{-n}\ge2^{-d}\) for \(n\le d\),
\[
|B_d|\le 2^d H(1/2)^d=6^d.
\]
At radius \(2d\), choose \(d\) positive magnitudes summing to at most \(2d\). Their successive partial sums form an arbitrary \(d\)-subset of \(\{1,\ldots,2d\}\). Each has \(2^d\) choices of signs. Consequently
\[
\frac{|B_{2d}|}{|B_d|}
\ge \frac{\binom{2d}{d}}{3^d}
\ge \frac{(4/3)^d}{2d+1}.
\]
The last bound uses the largest term of the binomial sum. Taking \(d=2^k\) gives consecutive dyadic radii and proves the asserted unbounded loss.

### CORRECT — PROVED as a source comparison. Euclidean question, line 74

Question 1.8 asks for the dimension-uniform full Euclidean ball maximal bound at \(p=2\). All three cited preprints state results including this exponent and all radii. The comparison of methods is supported by the zero and parity contributions in Jin–Su, the two arcs and half-frequency translation in Mao, and the split at \(\sum_j\sin^2(\pi\xi_j)=d/2\) in Hormozi–Niksiński–Wróbel. [Jin and Su](https://arxiv.org/pdf/2609.08433) · [Mao, §3](https://arxiv.org/pdf/2609.10083#page=24) · [Hormozi, Niksiński and Wróbel, pp. 9–10](https://arxiv.org/pdf/2609.10763#page=10)

## 2. Uniform multiplier approximation

### CORRECT — PROVED. Parameters and small values, lines 78–92

Write \(h=\sqrt{d^2+M^2}\). The given \(r=M/(d+h)\) lies in \((0,1)\) and satisfies
\[
M=\frac{2dr}{1-r^2},\qquad L^2=\frac{dM}{d+h}.
\]
For \(M\le d\), \(d+h\) lies between \(2d\) and \((1+\sqrt2)d\). For \(M\ge d\), it lies between \(M\) and \((1+\sqrt2)M\). This proves \(L^2\asymp\min(d,M)\). Also
\[
A^{-1}=\frac{1+r}{1-r^2}=1+\frac{M}{d(1+r)}.
\]
When \(M\le d\) this is at most \(2\). When \(d\le M\le d^{3/2}\) it is at most \(1+\sqrt d\lesssim1+L\). The multiplier has modulus at most one, and both products and \(a\) are in \([0,1]\). Thus for \(L\le L_0\) the absolute error is at most \(3L_0^2L^{-2}\), with \(L_0\) any fixed absolute cutoff. This covers the low-dimensional and small-radius edges.

### CORRECT — PROVED. Coefficients and parity, lines 96–102 and 121–131

Adding the two geometric series for positive and negative integers gives
\[
P(z,\theta)=\frac{1-z^2}{1-2z\cos(2\pi\theta)+z^2}.
\]
The coefficient of \(z^n\) in the product \(F\) sums the character over \(\|x\|_1=n\). Multiplication by \((1-z)^{-1}\) accumulates shells, so \(S_M(0)=|B_M|\) and \(m_M=S_M/S_M(0)\). Negating \(z\) multiplies each summand by \((-1)^{\sum_j|x_j|}=(-1)^{\sum_j x_j}\), giving the shift by \(\omega\). Moreover,
\[
\frac{P(z,\theta)}{H(z)}
=\frac{(1-z)^2}{(1-z)^2+4z\sin^2(\pi\theta)}.
\]
In the negative half of the coefficient integral the factor \(z^{-M}\) contributes \((-1)^M\) and the cumulative denominator becomes \(1+z\) in the positive-half parameter. At \(z=r\) this gives the amplitude \(A/(1+r)=a\). Both the sign and the size of the second term in (1) follow.

### CORRECT — PROVED. Semicircle localization, lines 104–117

For \(\alpha=2\pi\theta\), the identity
\[
P(re^{it},\theta)=\tfrac12\bigl(H(re^{i(t+\alpha)})+H(re^{i(t-\alpha)})\bigr)
\]
follows by expanding \(H\). For any real \(v\),
\[
\frac{|H(re^{iv})|}{H(r)}
\le \left(1+\frac{4r\sin^2(v/2)}{A^2}\right)^{-1/2}.
\]
The addition formula bounds \(|\sin t|\) by the sum of the two absolute half-angle sines. One is at least \(|\sin t|/2\), and \(|\sin t|\ge2|t|/\pi\) on the semicircle. Using \(1-(1+x)^{-1/2}\gtrsim\min(x,1)\) for \(x\ge0\) proves lines 106–108.

For \(|t|\ge\delta A\), the loss per coordinate is at least \(c_\delta r\), so the product is at most \(e^{-c_\delta dr}\). The cumulative factor has modulus at most one after normalization. At frequency \(1/2\), \(P(z,1/2)=1/H(z)\) and \(\Re z\ge0\) implies \(|H(z)|\ge1\). Consequently the shifted ratio is at most
\[
\frac{1-r}{1+r}=\exp(-2\mathop{\mathrm{arctanh}}\nolimitsr)\le e^{-2r}.
\]
This controls the whole negative semicircle for \(D(0)\), including its central arc. The endpoints of the semicircles have measure zero.

### CORRECT — PROVED. Uniform analytic amplitudes, lines 121–135

For complex \(|y|\le1/16\), put \(z=re^{iAy}\). Then \(|z-r|\le2rA|y|\). Write \(z/r=1+v\), \((1-z)/A=1+w\). Both \(|v|\) and \(|w|\) are at most \(1/8\), so
\[
\left|\frac{U(z)}u-1\right|
=\left|\frac{v-2w-w^2}{(1+w)^2}\right|
\le\frac{25}{49}<1.
\]
In particular \(\Re U(z)>0\). Every factor of \(g\) has modulus at most one, also when \(s_j=0\). Both \(|1-z|\) and \(|1+z|\) are at least \(7A/8\) by comparison with their values at \(r\). Hence \(B_\pm\) are analytic and bounded by \(8/7\) uniformly in \(d,\eta,r\). The Cauchy coefficient bounds on this disk, summed for orders at least two on the half-sized disk, give the asserted uniform Taylor remainder. There is no factor of \(d\) from differentiation of the product.

### CORRECT — PROVED. Phase, cancellation and division, lines 137–157

Use the logarithm given by the convergent odd-power series for \(\log H\). The linear coefficient of the logarithm of \(K\) is \(iA(2dr/(1-r^2)-M)=0\). Its negative second derivative at zero is
\[
V=2dr\,\frac{1+r^2}{(1+r)^2},\qquad L^2\le V\le2L^2.
\]
For real \(y\) the third derivative of \(\log H(re^{iAy})\) has modulus at most
\[
2A^3\sum_{k\ge1}k^2r^k=2r(1+r)\le4r.
\]
Taylor's formula therefore gives \(|R(y)|\le(2/3)L^2|y|^3\). On the fixed small interval of the paper this is at most \(Vy^2/4\). With \(G(y)=e^{-Vy^2/2}\), the integral formula for \(e^R-1\) gives
\[
|K|\le e^{-Vy^2/4},\qquad |K-G|\lesssim L^2|y|^3e^{-Vy^2/4}.
\]
Since \(K(-y)=\overline{K(y)}\), \(J\) is real. The integrated difference from \(G\) is \(O(L^{-2})\), and the Gaussian tail outside the fixed interval is exponentially small for large \(L\). Thus \(J=\sqrt{2\pi/V}+O(L^{-2})\) and \(J\gtrsim L^{-1}\) for large \(L\).

For either amplitude, write \(B(y)-B(0)=by+O(y^2)\). The integral of \(byG(y)\) over the symmetric interval vanishes. The remainder is bounded by
\[
C\int_{\mathbb R}(y^2+L^2|y|^4)e^{-Vy^2/4}\,dy
=O(L^{-3})
\]
by scaling \(y\) by \(1/L\). The semicircle tails are also \(O(AL^{-3})\) in \(D\), because \(A^{-1}\lesssim1+L\) and \(e^{-c_\delta L^2}(1+L)L^3\) is bounded.

Put \(W=AJ/(2\pi)\) and \(b=g(u,\xi)+(-1)^M a g(u,\xi+\omega)\). The preceding estimates give
\[
D(\xi)=Wb+O(AL^{-3}),\quad
D(0)=W+O(AL^{-3}),\quad W\gtrsim A/L.
\]
Since \(|b|\le2\), subtracting \(bD(0)\) from \(D(\xi)\) and dividing by \(D(0)\gtrsim A/L\) proves (1). The \(O(L^{-2})\) error in \(J\) cancels through the common factor \(W\). Replacing \(J\) separately by its leading Gaussian value without tracking this cancellation would lose one power of \(L\).

## 3. Passage to the maximal inequality

### CORRECT — PROVED. Frequency split and square sum, lines 161–171

On \(E_0\) the shifted sine squares sum to at least \(d/2\). On \(E_1\) the unshifted ones sum to more than \(d/2\). For \(0\le s\le1\), concavity gives \(\log(1+us)\ge s\log(1+u)\). Thus the discarded product, even with its amplitude, is at most
\[
(1+u)^{-d/2}
=\left(\frac{1-r}{1+r}\right)^d\le e^{-2dr}.
\]
Equality in the partition condition is harmless since both products satisfy this bound there. For example, with \(d=2\) and \(\xi=(1/4,1/4)\), the sum is exactly \(1\). Both products equal \((1+u/2)^{-2}\), and the ball character sums for \(M=0,1,2,3\) are \(1,1,-3,-3\) by expanding \((1-z^2)^2/((1+z^2)^2(1-z))\).

On \(E_i\), multiplying the exact multiplier by \((-1)^{iM}\) leaves an error from \(b_i\) bounded by \(C/\min(d,M)\), since \(e^{-2L^2}\lesssim L^{-2}\). Its squared sum is bounded by
\[
C\left(\sum_{M=1}^{d}M^{-2}+\frac{\lfloor d^{3/2}\rfloor-d}{d^2}\right)\lesssim1.
\]
Plancherel and Tonelli give the corresponding bound on the sum of squared \(\ell^2\) norms when applied to \(f_i\). The maximal error is bounded pointwise by the square function. The dyadic maximal bound for \(Q_i\) now follows from that for \(T_{2^k}\) and the error bound, since the sign is constant in space for each radius. Only \(\ell^2\) orthogonal projections are used.

### CORRECT — PROVED. Real interpolation of radii and variation within blocks, lines 173–188

Differentiating \(\log M=\log(2d)+\log r-\log(1-r^2)\) gives \(dr/dx=r(1-r^2)/(1+r^2)\) for \(x=\log M\). Hence
\[
\frac{d\log u}{dx}=\frac{(1+r)^2}{1+r^2}\le2,\qquad
-\frac{d\log a}{dx}=\frac{2r}{1+r^2}\le1.
\]
The inequality \(t/(1+t)\le\log(1+t)\) for \(t\ge0\) gives \(0\le-u\partial_u g\le-g\log g\le1/e\). Therefore \(b_i\) decreases, takes values in \([0,1]\), and satisfies \(|\partial_x b_i|\le 1+2/e\le3\). At each frequency,
\[
\int_{\mathbb R}|\partial_x b_i|^2\,dx
\le3\int_{\mathbb R}(-\partial_x b_i)\,dx\le3.
\]
This also covers constant multipliers.

For each lattice point, Fourier inversion permits differentiation under the integral since \(\widehat f_i\in L^1(\mathbb T^d)\) by Cauchy–Schwarz and the derivatives are bounded. Integrating from the left endpoint of the log block and applying Cauchy–Schwarz gives lines 183–187. Summing the nonnegative block integrals and applying Plancherel gives the squared bound \(3\log 2\,\|f_i\|_2^2\). The last block may extend past \(d^{3/2}\) because the derivative estimate holds for every real \(M>0\). Its left endpoint is an allowed dyadic radius. The sign was removed before taking differences, so the interpolation never differentiates an alternating sign. Orthogonality gives \(\|f_0\|_2+\|f_1\|_2\le\sqrt2\|f\|_2\).

### CORRECT — PROVED. All radii and exponents, lines 190 and 15–19

The identity, the preceding bounded range, and Theorem 1.14 cover every radius. Let \(C_2\ge1\) be the resulting \(\ell^2\) constant. For \(2\le p<\infty\), positivity and Jensen give
\[
\left\|\sup_M|T_M f|\right\|_p^{p/2}
\le \left\|\sup_M T_M(|f|^{p/2})\right\|_2
\le C_2\|f\|_p^{p/2}.
\]
Taking the power \(2/p\) bounds the norm by \(C_2^{2/p}\le C_2\). Each average is contractive on \(\ell^\infty\), giving the endpoint. This proves the theorem with a single constant.

## 4. Finite verification

### CORRECT — PROVED. Exact formulas, lines 194–195, `check.py` lines 12–51 and `contour.py` lines 21–29

At frequencies \(0,1/2,1/4\), the coordinate series are \(H,H^{-1},(1-z^2)/(1+z^2)\), respectively. Reflection covers \(3/4\). For \(h=d-2b-c\), set \(C(z)=H(z)^h((1-z^2)/(1+z^2))^c/(1-z)\). Logarithmic differentiation gives
\[
(1-z^4)C'(z)=\big[(1+2h)(1+z^2)+(1-4c)z+z^3\big]C(z).
\]
The \(z^3C\) term and the \(z^4C'\) contribution together give \((n-2)[z^{n-3}]C\) for \(n\ge3\), including \(n=3\). This verifies the recurrence.

For the support count, a shell of positive norm \(n\) in \(k\) coordinates with \(j\) nonzero entries has \(2^j\binom{k}{j}\binom{n-1}{j-1}\) points by signs, support and positive compositions. The zero shell has size one even for \(k=0\). Quarter coordinates cancel on odd magnitudes and contribute \(2(-1)^v\) at magnitude \(2v>0\). The three blocks therefore have total norm \(i+2j+k\) and sign \((-1)^{i+j}\) in the program's summation variables. Its upper limits include all points of the ball.

### CORRECT — COMPUTED. Enumeration and sampled errors, lines 194–196, `check.py` lines 39–75 and `output/check.txt` lines 1–6

My independent program `referee.py` computes cumulative sums by appending a coordinate. If \(v_m\) is the previous row and \(w_m\) the new one, summing signed magnitudes gives
\[
w_m=v_m+2\sum_{j=1}^{\lfloor m/q\rfloor}\sigma^j v_{m-qj}
=v_m+\sigma(v_{m-q}+w_{m-q}),
\]
with negative indices zero. I used \((q,\sigma)=(1,1),(1,-1),(2,-1)\) for zero, half and quarter frequencies. I also recursively enumerated signed coordinates from the remaining radius and evaluated the character by its residue modulo four.

All \(7\sum_{d=1}^5\binom{d+2}{2}=385\) exact comparisons agreed for \(0\le M\le6\). For the larger samples I used \(a=d/(M+\sqrt{d^2+M^2})\), \(q_0=a^2\) and the equivalent approximation
\[
\left(\frac{2q_0}{1+q_0}\right)^c
\left(q_0^b+(-1)^M a q_0^{d-b-c}\right).
\]
The nine pairs were \((0,0),(0,1),(0,d/2),(0,d),(1,0),(d/2,0),(d-1,0),(d-1,1),(d,0)\). For each dimension I used every integer from \(1\) through the indicated endpoint. With \(e_M\) the error in (1), I obtained the following floating-point values.

| \(d\) | Last \(M\) | \(\max_{b,c,M}dr\,|e_M|\) | \(\max_{b,c}\sum_M |e_M|^2\) |
|---:|---:|---:|---:|
| 16 | 64 | 0.282034 | 0.080524 |
| 36 | 216 | 0.275835 | 0.076921 |
| 64 | 512 | 0.273592 | 0.075858 |
| 100 | 1000 | 0.272544 | 0.075398 |
| 144 | 1728 | 0.271973 | 0.075157 |

In each row the all-quarter sample attained both maxima, with \(M=2\) for the scaled pointwise maximum. The observed thresholds \(0.283\) and \(0.081\) hold over these 31,680 samples. The program's assertions at `check.py` line 75 use the looser thresholds \(1\) and \(2\). The printed values and the independent computation verify the tighter descriptive claims.

### CORRECT — COMPUTED. Contour and controls, lines 198–200, `contour.py` lines 6–55 and `check.py` lines 78–88

I integrated the real part of \(F(z,\xi)/((1-z)z^M)\) directly at 8,192 full-circle midpoints and divided by the ball size. I compared with convolution of shell coefficients \(1,2\cos(2\pi\xi_j),2\cos(4\pi\xi_j),\ldots\), summed through \(M\). The five pairs were \((3,2),(6,5),(12,13),(16,36),(32,7)\). At each pair the six \((b,c)\) were \((0,0),(0,1),(1,1),(\lfloor d/2\rfloor,0),(d-1,1),(d,0)\). The largest observed absolute discrepancy was \(4.44\times10^{-16}\). For the same five pairs I additionally used all halves, \(\xi_j=(j-1)/8\) modulo one, and all coordinates \(0.31\). The largest discrepancy in these 15 cases was \(1.11\times10^{-16}\).

The controls give concrete failures of the proposed alterations.

- At \(d=128,M=3,\xi=\omega\), the character sum is \(-2{,}763{,}775\) and the size is \(2{,}829{,}313\). Thus \(m_M<-0.97\), while \(a=128/(3+\sqrt{128^2+9})>0.97\). Using \(+a\) in place of \(-a\) misses by more than \(1.94\) before the small central product is added. Omitting the parity term leaves a nonnegative approximation and misses by more than \(0.97\).
- At \(d=3,M=4\), the successive ball sizes from \(M=0\) are \(1,7,25,63,129\). The shell size is \(66\), against the ball size \(129\).
- At \(d=32,M=7,\xi=\omega\), the exact multiplier is \(-799538175/993696769\). The positive semicircle alone gave approximately \(-0.0000537478\) after normalization. The discrepancy exceeds \(0.5\).
- At \(r=1-10^{-6}\), the measured negative log ratio divided by the mean was approximately \(2.90173\times10^{-5}\), below \(10^{-4}\).

### CORRECT — PROVED. Decay boundary, line 200

At \(t=0\), \(P(r,1/2)/H(r)=((1-r)/(1+r))^2\). The quotient in the control is
\[
\frac{1-r^2}{r}\log\frac{1+r}{1-r}\longrightarrow0,
\]
since \(x\log(1/x)\to0\) as \(x\downarrow0\). Thus any proposed absolute positive exponential rate in the full mean fails near \(r=1\). The bound used on line 111 holds throughout the required interval.

## 5. What failed and how to repair it

**GAP — PROVED, editorial.** In `paper.md` line 23 the citation ends with “at large radii # A full-radius discrete maximal inequality for cross-polytopes”. Line 45 breaks again at “for fixed # A full-radius discrete maximal inequality for cross-polytopes”. Line 67 resumes at the fragment “c>0” with an unmatched math delimiter. The title occurs on lines 1, 23 and 45, and lines 2–22 recur at 24–44 and 46–66. The intended condition can be recovered from the cited Theorem 1.14 and the display on lines 68–71.

Keep lines 1–22, replace lines 23–67 with the following paragraph, and retain the display starting on line 68.

> Kosz, Niksiński and Wróbel prove dimension-free bounds for cross-polytopes at small radii \(M\le d^{1-\varepsilon}\) for fixed \(0<\varepsilon<1\), at large radii \(M\ge c d^{3/2}\) for fixed \(c>0\), and at dyadic radii. We use Theorems 1.14 and 1.17 at \(p=2\), taking \(c=1\) in Theorem 1.14. [Kosz, Niksiński and Wróbel, pp. 4–5](https://arxiv.org/pdf/2604.15844#page=4)

Regenerate the `paper.md` entry in `SHA256SUMS` after editing. The supplied digest verifies the file containing the duplication.

**COMPUTED — execution limits.** The environment rejected the requested priority adjustment with `setpriority: Operation not permitted`. The short Python check continued and completed. The independent verification runs took under two seconds each. The versioned conjecture PDF was unavailable through the web reader. I read the local version 1 source extraction and matched its title, author and version date against the [arXiv record](https://arxiv.org/abs/2608.17302).

## 6. What I did not check

- **OPEN — external proof audit.** I checked the statements and applicability of the two imported maximal theorems. I did not independently prove those theorems or audit the complete Euclidean preprints.
- **OPEN — computational limits.** I did not certify floating-point rounding or quadrature errors, exhaust arbitrary torus frequencies numerically, or compute maximal operator norms. The analytic proof uses no finite-check threshold.
- **OPEN — release procedure.** I ran both supplied programs sequentially with output captured in memory and checked the manifest independently. I did not run `run_checks.sh` in the read-only release directory because lines 5–10 create temporary files there.
- **OPEN — historical statements.** I did not verify the authorship, review history, or search log in lines 5 and 202, or perform a formal proof verification.
