# Referee report on *Centered cube and ball maximal norms in high dimensions*, version 1

> *Editorial note (2026-12-30, added at publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-397](../papers/cube-ball-maximal/paper.md) in a separate session of the same kind of system as the author of the verified draft. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the expanded cutoff, conditioning, Mellin inversion and quadrature arguments and independently reproduced the exact finite bounds used at dimension 34. The publication edits received no further referee review. The referee’s own check programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading replaces the original heading. This note and any missing final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `9702d0d3cc96e667eb79295343dc8044afdd85010ed11f7176ab591c5cc05ee9`.

CORRECT

## Results

**PROVED — CORRECT.** The theorem in `paper.md`, lines 21–42, and the summary in `README.md`, lines 3–5, hold with the stated quantifiers. For every fixed \(1<p<\infty\), the centered cube maximal norm eventually exceeds the centered ball maximal norm. At \(p=2\), the proof covers every \(d\ge34\). The strict comparison at the first covered dimension has a margin of \(1/140000\) between the two stated comparison bounds.

**COMPUTED — CORRECT.** I independently reproduced both strict inequalities in (1), all three weighted sums in Section 4, the separate left-rectangle test, and both negative controls. I also ran both supplied Python programs serially, matched their saved outputs byte for byte, and verified all seven entries in `SHA256SUMS`.

**OPEN — CORRECT as a statement of scope.** The estimates leave \(2\le d\le33\) undecided at \(p=2\). The paper gives an eventual comparison for \(1<p<2\) without an explicit dimension threshold. These are limits of the argument reviewed here.

## 1. Source, definitions and quantifiers

**PROVED — CORRECT** (`paper.md`, lines 9–21, 40–44, 228, 234–235).

I read the definitions and comparison question in [Ciccone and Wróbel, pp. 1–2 and §1.1.3, pp. 6–7](https://arxiv.org/pdf/2607.06041v1). The source uses centered averages, the ball of radius \(t\), and the axis-parallel cube of side \(t\). The absolute value is outside the integral. The paper's \(C_r\) corresponds to the source's cube at \(t=2r\), which ranges over all positive side lengths. Positivity gives \(|A_t f|\le A_t|f|\), so the restriction to nonnegative inputs preserves the norm. The question on page 7 compares the three possible orders of the two norms for \(d>1\). The quoted comparison agrees with the source. The theorem specifies the range in which it resolves the order.

The cited statements have the required scope.

- Remark 1.7 gives product monotonicity for cubes, §1.1.3 gives the dimension-free bound, and Remark 4.1 compares the cube limit with the common radial limit. Corollary 1.2 and (1.6) give the ball limit and its upper bound \(p'\). [Ciccone and Wróbel, pp. 2, 4, 6–7, 15](https://arxiv.org/pdf/2607.06041v1)
- Corollary 1.4 gives \(\lim_{d\to\infty} B(d,p)=p'\) for each \(1<p<\infty\). Proposition 1.5 gives \(B(d,p)>p'\) for each \(d\ge2\) in that same range. Appendix A uses the periodic exceptional set, constant weights, and iteration at an integer dilation underlying the example on line 44. [Ciccone, Hormozi, Madrid, Niksiński and Wróbel, p. 3 and Appendix A](https://arxiv.org/pdf/2610.10247v1)

For the example on line 44, take \(E=[-1/10,1/10)^2\) and \(r=4/5\). Each square centered in \(E\) contains \(E\) and meets its other integer translates at most on null sets. The nearest possible coordinate separation to a distinct translate is \(1-1/5=4/5\), so equality at contact causes no excess mass. The averaging area is \(64/25\), hence \(1-A=\delta/(64/25)<\delta/2\). With the constant weights of lines 114–120, this gives \(m>(1+a)/2>p'b\). This verifies the strict example, including the contact case.

## 2. Dimension monotonicity and the periodic lemma

**PROVED — CORRECT** (`paper.md`, lines 48–62).

For \(N>R\), tensor \(f\) with \(\mathbf 1_{[-N,N]}\). On the inner interval of length \(2(N-R)\), every extra-coordinate average at radius at most \(R\) is one. Dividing the output norm by the input norm gives the claimed factor \((1-R/N)^{1/p}\). First let \(N\to\infty\), then use monotone convergence as \(R\to\infty\).

Testing a target cell indicator gives its nonnegative mass under the averaged kernel. Dividing by the cell area defines \(w\) uniquely as a grid function. Testing \(1\) gives \(\int_Tw=1\). The identity is required only on grid functions, which suffices for \(f_1\).

**PROVED — CORRECT** (`paper.md`, lines 64–82).

Let \(L\) be a positive integer multiple of \(k\). For any grid function \(g\) and integrable periodic \(v\), integration over full periods in the fine cells gives
\[
\int_T g(x)v(Lx)\,dx=\left(\int_Tg\right)\left(\int_Tv\right).
\]
This applies to \(h\mathbf1_F\) and \(h^p\mathbf1_F\), with zero extension. The recursion therefore preserves mean one and adds \(\delta b^p\) to the \(p\)-th moment at each step.

Fix \(n\) and put \(m=(1-A)b+\int_Fwh\). The stages through \(n\) are bounded by \(\max(1,b,\|h\|_\infty)^n\). The difference \(f_{j+1}-f_1\) has zero integral on each fine cell. A square of radius \(r\) has boundary cells of total area at most
\[
(2r+2/L)^2-(2r-2/L)_+^2.
\]
After division by \(4r^2\), this gives a uniform \(O_n(L^{-1})\) error over the fixed finite list of positive radii. Periodic copies are counted in the plane, so squares extending over a period cause no problem. Jensen on \(E\) yields the lower bound \(\delta m^p-O_n(L^{-1})\).

On \(F\) outside the \(R/L\) collar, the averaging square at radius \(t/L\), \(0<t\le R\), stays in one grid cell. The change of variables gives \(h(x)C_tf_j(Lx)\). The collar has area \(O_k(R/L)\), and the fixed-depth bound controls its loss. Integrating over all of \(F\) before subtracting this loss gives precisely \(\int_T(Mf_j)^p\) by the full-period identity and \(\int_Fh^p=1\). This also covers cells with \(h=0\).

Writing \(I_j=\int_T(Mf_j)^p\), we obtain
\[
I_n\ge 1+n\delta m^p-O_n(L^{-1}).
\]
Cutoff on \(NT\) gives input \(p\)-th power \(N^2(1+n\delta b^p)\) and output \(p\)-th power at least \(N^2 I_n-O_{n,R}(N)\) for the truncated radii. Send \(N\to\infty\), then \(L\to\infty\) through multiples of \(k\) at fixed \(n\), then \(n\to\infty\). The ratio tends from the lower estimate to \(m/b\), as required. No bound uniform in depth is needed.

## 3. Square probabilities and lower bounds

**PROVED — CORRECT** (`paper.md`, lines 86–112, `programs/check.py`, lines 6–47, `programs/crosscheck.py`, lines 6–40).

There are \(18^2=324\) center cells and \(4096-324=3772\) exterior cells. The shell index ranges from 0 through 8, with radii in units of \(1/128\) from 109 down to 93 in steps of two.

For two independent offsets uniform on \([0,2)\), the difference has density \((2-|t|)_+/4\). Integrating gives the displayed \(H\). Integrating over a target interval contributes its length divided by \(2s\), giving \(1/s\) times the strip probability. For \(|j|\ge2\), the absolute index separation is at least \(128-40=88\), giving physical separation at least \(174\) in these units, beyond every radius. Thus the three shifts suffice. The two coordinates factor conditional on the center cell. Averaging the products and dividing by target area gives \(w\). The shell subtraction uses the same radius for the outer and inner products of each difference, as required.

The second program folds both coordinates by reflection. Each folded target represents four equal-mass cells, so its area is \(1/1024\), explaining the factor \(1024\) in the second moment. In units of \(1/256\), the interval-overlap breakpoints are even integers. The two midpoint evaluations per center interval integrate each affine piece exactly.

**COMPUTED — CORRECT** (`paper.md`, lines 92–112, 226).

My independent program `independent.py` used all 324 centers and all 4096 targets, with no shell subtraction or reflection reduction. In units of \(1/128\), I split each source and target interval into two unit intervals. For integer left endpoints \(u,v\), the area in their unit product satisfying \(|x-y|\le s\) is \(1\) for \(|u-v|<s\), \(1/2\) for equality, and zero otherwise. This follows by cutting the unit square along a diagonal in the equality case. I accumulated twice these areas modulo the period, giving a one-dimensional denominator \(8s\). Each row summed to \(8s\). I multiplied the two rows for each center, averaged with a common integer denominator, and checked total mass one before removing \(E\).

The exact results were
\[
A=\frac{2662327784296231167773455932060331}
{2756471705467357157834444613898560},
\]
\[
B=\frac{1084087401845872770931832790383754346563294545602251836352932470297451}
{970563797988255252814236801655089537115237913670601169107001000422500}.
\]
The two exact rational differences in (1), left side minus right side, are positive. Their decimal approximations are \(0.00018226361079881528\) and \(0.000001431028088806245\). The printed enclosures for \(A,B\) also hold.

For the constant radius \(50/64\), the same enumeration gives \(A=7811/8100\), \(B=35194981/31640625\) and
\[
A^2+\delta B-(1.01055)^2\approx-0.003308882769395.
\]
The control fails as reported.

**PROVED — CORRECT** (`paper.md`, lines 114–128).

The constant \(a=(1-\delta)^{-1/p}\) gives \((1-\delta)a^p=1\), and \(b=[1-(1-\delta)a]/\delta>0\). Strict convexity of \(t^{-1/p}\) bounds its integral mean strictly below its endpoint mean. Thus
\[
m-p'b>(a-1)/2-(1-A)(a-b)
=\frac{a-1}{\delta}(A-1+\delta/2).
\]
The parenthesis is positive by (1). Moreover,
\[
\frac{a-1}{\delta}>\frac1p,\qquad
p'b<\frac{1+a}{2}<1+\frac{\delta}{2(1-\delta)}.
\]
Substitution gives \(m/b-p'>p'/(200p)=1/[200(p-1)]\). Every strict inequality applies throughout \(1<p<\infty\).

**PROVED — CORRECT** (`paper.md`, lines 130–134).

For the positive root \(\lambda\) specified there,
\[
\int_F h^2=1-\delta+2A/\lambda+B/\lambda^2=1.
\]
Cauchy–Schwarz gives \(\int_Fh\le\sqrt{1-\delta}<1\), hence \(b>0\). Since \(w+\lambda=\lambda h\) on \(F\),
\[
\int_Fwh=\lambda(1-\textstyle\int_F h)=\lambda\delta b.
\]
The lemma gives \(1-A+\delta\lambda=1+\sqrt{A^2+\delta B}>2.01055\). Dimension monotonicity transfers both lower bounds to all \(d\ge2\).

## 4. Heat comparison and the integral bound

**PROVED — CORRECT** (`paper.md`, lines 138–144).

The path measure has density \(dx_0\prod_{i=1}^N H_a(x_i-x_{i-1})\,dx_i\), writing \(H_a\) also for the Gaussian density. Reversal preserves it by symmetry. Conditional on the future starting at \(j\), the backward transition to time zero gives \(H_{ja}f(X_j)\). Conditioning this variable on \(X_0\) gives \(H_{2ja}f(X_0)\) by convolution. The maximum of the absolute conditional expectations is bounded by the conditional expectation of the maximum. Conditional contraction and reverse Doob thus cost only \(p'\). The events \(X_N\) in finite boxes belong to every reverse filtration field, so restriction for Doob preserves its conditional expectations. Passing to increasing boxes is valid. The second conditioning can be done on the full path measure. A common time step covers each finite rational set, and continuity and monotone convergence give the full maximum.

**PROVED — CORRECT** (`paper.md`, lines 146–155).

Conditionally on \(V=v\), the density of \(2\sqrt v\,U\) contains the factor \(v^{-d/2}\mathbf1_{v\ge |x|^2/4}\). Multiplication by the gamma density cancels the power of \(v\) since \(z-1=d/2\). The remaining integral gives \(e^{-|x|^2/4}\), with normalized characteristic function \(e^{-u^2}\). Consequently, if \(J(s)\) is the Mellin integral of \(b_d\) with exponent \(2s-1\), then
\[
4^{-s}\frac{\Gamma(z-s)}{\Gamma(z)}J(s)=\tfrac12\Gamma(s).
\]
The first-coordinate density has bounded variation, giving \(O(u^{-1})\) decay. Absolute integrability for \(0<\Re s<1/2\) follows at both ends, including the factor \(\mathbb E V^{-\Re s}\) for Fubini. Subtracting the Gaussian transform gives (2). Symmetry and finite second moment give \(M(u)=O(u^2)\) at zero, justifying continuation to \(-1<\Re s<1/2\). The bracket vanishes at zero.

**PROVED — CORRECT** (`paper.md`, lines 157–170).

At \(s=-iy\), factoring out \(4^{-iy}e^{-iy\psi(z)}\) gives \(e^Z-1\). The Euler product after subtracting its linear term gives the stated series with continuous logarithms. For \(g(v)=M(e^v)\), the Fourier transform at \(2y\) equals (2) at \(-iy\). The inverse Fourier coefficient is \(1/(2\pi)\), the change of frequency contributes 2, the Mellin formula contributes \(1/2\), and the two half-lines contribute 2. This gives \(1/\pi\) in (3).

The bounds below give absolute integrability. For Schwartz input, Fourier inversion and Fubini produce the imaginary-power multipliers \(|\xi|^{2iy}\) times \(t^{2iy}\). The value at \(\xi=0\) is immaterial. Taking absolute values removes \(t\), and Minkowski and Plancherel give the asserted maximal \(L^2\) bound. Approximation at finite sets of times followed by rational exhaustion is legitimate because the kernels vary continuously in the dual norm at positive times.

**PROVED — CORRECT** (`paper.md`, lines 174–202).

The derivative of \(\log(1+iu)-iu\) has modulus \(u/\sqrt{1+u^2}\le u\). Midpoint convexity bounds the sum of reciprocal squares by \(\int_{z-1/2}^\infty t^{-2}dt=2/D\). Also \(R=\frac12\sum_{n\ge0}\log(1+y^2/(z+n)^2)\ge0\). Integrating \(|Z|e^{tR}\) under its chord gives (lines 180–184).

Since \(z\ge m+1\), the product for \(e^R\) is at most the reciprocal of the tail of \(K_\infty\) after factor \(m\). Thus \(y|\Gamma(iy)|e^R\le K_m\). For \(j>m\), concavity gives
\[
\log(1+x/j^2)\ge
\frac{(m+1)^2}{j^2}\log(1+x/(m+1)^2).
\]
Summing yields the stated tail estimate. Rounding the exponent down increases the upper bound for \(K_\infty\). In (3), using \(y\,dy=dx/2\) gives exactly \(1/(4\pi)\) in line 202. At zero the resulting integrand is bounded, and at infinity it is \(O(x^{-m/2})\), integrable for every allowed \(m\ge3\).

**PROVED — CORRECT** (`paper.md`, lines 205–212).

Both \(K_m\) and \(K_mG_m\) are log convex and decreasing, so their sum admits upper chords. The mesh \(1/16\) gives a trapezoid factor \(1/32\), followed by \(1/4\) from the integral bound. The tail before division by \(\pi\) is bounded by
\[
\frac14\int_{144}^\infty 2m!x^{-m/2}\,dx
=\frac{m!}{(m-2)12^{m-2}}.
\]
Using \(3.14<\pi\) increases the upper estimate. For rational \(q\ge0\), \(\lfloor\sqrt{\lfloor q\rfloor}\rfloor=\lfloor\sqrt q\rfloor\). Adding one gives a strict upper integer even at a perfect square, including the node \(x=0\).

**COMPUTED — CORRECT** (`paper.md`, lines 214–220, 226, `programs/check.py`, lines 51–84, `programs/crosscheck.py`, lines 43–66).

For each \(x=i/n\), I formed
\[
K_m^2=\frac{(m!)^2n^m}{\prod_{j=1}^m(nj^2+i)},\qquad
G_m=\left(\frac{n(m+1)^2}{n(m+1)^2+i}\right)^{\lfloor(m+1)/2\rfloor}.
\]
For the combined squared scaled expression \(a/b=10^{20}K_m^2(1+G_m)^2\), my program checked \((v-1)^2b\le a<v^2b\) at every node. The chord runs covered \(i=0,\ldots,2304\) with \(n=16\).

| \(m\) | Independent \(S_m\) | Upper estimate using \(3.14\), approximately | Strict test |
|---:|---:|---:|---:|
| 10 | 1566848919779 | 0.390176957708 | \(<0.400\) |
| 17 | 1479629936148 | 0.368630559967 | \(<0.369\) |
| 19 | 1469472880088 | 0.366640428657 | \(<0.367\) |

For \(m=17\), the 73,728 left endpoints \(i/512\), \(0\le i<73728\), gave the unweighted sum \(23681389572868\) at scale \(10^{10}\), hence an upper estimate approximately \(0.3687442423311961\). The supplied second program rounds the two terms separately at scale \(10^9\). Its exact bound \(140022365439985537/379727585280000000\) also lies below \(369/1000\). The ten-factor chord estimate exceeds \(0.369\), as claimed.

## 5. Combining the estimates

**PROVED — CORRECT** (`paper.md`, lines 21–42, 220–222).

For a fixed measurable selection from a finite set of times, the selected difference operator is linear and bounded by the maximal difference on \(L^2\). Its \(L^\infty\) norm is at most two by kernel normalization. Interpolating with weight \(2/p\) on \(L^2\) gives
\[
(0.4/D)^{2/p}2^{1-2/p}=2(5D)^{-2/p}.
\]
The maximizing selection for each input realizes its finite maximum in absolute value. Exhaustion and addition of the heat bound give the claimed ball estimate. The ten-factor bound applies starting at \(d=20\).

If \(D\ge[400(p-1)]^{p/2}/5\) and \(p\ge2\), then \(D\ge80\) and the error is at most \(1/[200(p-1)]\). Strictness follows from the cube side, including equality in the dimension condition. For \(d=34\), \(2m=d\) permits \(m=17\) and
\[
0.01055-\frac{0.369}{35}=\frac1{140000}>0.
\]
The margin increases with dimension. At \(d=33\), even the numerical expression \(0.369/34\) exceeds \(0.01055\), and \(m=17\) is unavailable there. The 19-factor row requires \(d\ge38\).

For each fixed dimension, the finite linearizations have endpoint bounds given by the corresponding maximal norms. Interpolation and exhaustion give log convexity in \(1/p\). The classical maximal theorem and ball enclosure give finiteness, hence continuity in the interior. The strict inequality therefore persists on a neighborhood of 2 for each stated dimension.

Finally, for each fixed \(p\), put \(\epsilon=1/[200(p-1)]>0\). The cited ball limit implies \(B(d,p)<p'+\epsilon\) eventually, while \(Q(d,p)>p'+\epsilon\) for every \(d\ge2\). The cube limit exists by monotonicity and the cited uniform bound and is at least \(p'+\epsilon\). This proves the strict limiting comparison as well. An upper limit of \(p'\) for the balls already suffices. [Ciccone and Wróbel, Corollary 1.2, (1.6) and Remark 4.1](https://arxiv.org/pdf/2607.06041v1) · [Ciccone et al., Corollary 1.4](https://arxiv.org/pdf/2610.10247v1)

## What failed

**COMPUTED.** Both negative controls failed their intended tighter tests. The constant radius gave a squared-score deficit of approximately \(0.003308882769395\), and the ten-factor upper estimate exceeded \(0.369\) by approximately \(0.021176957708\). Neither control contradicts an operator-norm claim.

The system denied the scheduling-priority adjustment requested by `nice`. The short independent calculation ran to completion. I found no mathematical GAP or WRONG step in the reviewed claims.

## What I did not check

**OPEN.** I did not reprove the external dimension-free cube theorem, the ball limit theorem, or the strict ball lower bound in full. I checked their cited statements and the parts of the source constructions used here. I did not audit the historical search on line 230, optimize the grid or heat scale, or resolve any additional dimensions. I ran the two supplied programs directly and compared their outputs in memory because the shell runner creates scratch files in the read-only release directory. I did not run that wrapper in place or test every supported Python version.
