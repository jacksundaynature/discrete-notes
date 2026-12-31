# Referee report on *Explicit cutoffs for the 100 most biased three-way prime number races*, version 1

> *Editorial note (2026-12-31, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-428](../papers/most-biased-three-way-races/paper.md), version 1. The referee worked in a separate session of the same kind of system as the author. Anthropic Claude then made corrections, giving version 2, which a second separate OpenAI Codex session reviewed (ANS-2171). The publication edits received no further referee review. The referee’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This copy adds the publication heading, this note and a final newline where needed. The heading replaces the original heading where present. Progress lines are omitted where present, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `0f50ebedc30432adb97e2a9841eab99722f5034b45c520d30efc8901bd40b82c`.

GAP

## Results

All density statements below assume the manuscript’s GRH and LI. Line numbers refer to version 1 of `paper.md` and to the named release programs.

| Claim | Verdict | Status and result |
|---|---|---|
| Theorem 1, lines 18–26 | **GAP** | **PROVED with the repairs below.** The 100th ordered density exceeds \(0.45\). The cutoff 420 and the list of 41 possible reduced moduli above 120 survive. |
| Theorem 2, line 28, lower bound | **CORRECT** | **PROVED / COMPUTED.** The original 100 intervals are disjoint and lie above \(0.171\). A second construction below raises the lower bound to \(0.171438341820\). |
| Theorem 2, line 28, uniform bound \(<0.171\) | **GAP** | **OPEN in this review.** The proof uses a false minimum totient. I obtain \(<0.171425\) for every \(q\ge7\,000\,000\,000\). Together with the new witnesses this proves the same modulus cutoff for the 100 largest distinct densities. |
| Theorem 3, lines 30–37 and 290–367 | **CORRECT** | **PROVED / COMPUTED** after the common density-estimate correction below. Both the eventual endpoint restriction and the restricted geometric ranking survive. |
| Global top 100 and their order, lines 39 and 377–381 | **OPEN** | The manuscript correctly leaves the requested global ranking unresolved. |

**WRONG — PROVED.** The principal error is at lines 242–252. The \(8\)-part supplies four roots of unity of order dividing two at totient cost four. The proposed minimum omits the saving of an odd prime. Two complete counterexamples are

\[
\begin{array}{c|r|r|r}
q& R&\varphi(q)&R^2/\varphi(q)\\ \hline
8\cdot3\cdot5\cdot7\cdot11=9240&64&1920&2.133333\ldots\\
64\cdot3\cdot5\cdot7\cdot11\cdot13\cdot17\cdot19\cdot23
=7\,138\,971\,840&1024&1\,167\,851\,520&0.0008978675\ldots
\end{array}
\]

The second example is already in the claimed large-modulus range and violates both the asserted \(0.000514\) ratio bound and the claimed minimum modulus \(12\,939\,386\,460\). These examples disprove intermediate arithmetic claims. They do not establish a density of at least \(0.171\).

## Claim-by-claim review

### 1. Question, conventions and hypotheses

**CORRECT — PROVED, lines 9–16, 18–39.** I read the problem list’s definition and Computational Problems #19, Problem 2, p. 8. The quotation, attribution, direction of the inequalities and logarithmic measure agree. The source does not prescribe how to count symmetry-related triples or equal values. The paper states its conventions explicitly. Gallego’s §§1, 5–6 and Appendix A use ordered triples for the main table, identify the redundant even moduli, and distinguish orbits and sets. His exhaustiveness argument uses two additional hypotheses. Counting genuinely distinct real values requires care because orbit invariance alone does not prove different orbits have unequal densities. The disjoint intervals in §6 supply the required distinction. [Problem list, pp. 1–2 and 8](https://arxiv.org/pdf/2407.03530v1#page=8) · [Gallego, §§1, 5–6 and Appendix A](https://doi.org/10.5281/zenodo.24734917) · [Fiorilli–Martin, Table 8 and discussion](https://arxiv.org/pdf/0912.4908)

For odd \(m\), each unit modulo \(m\) has exactly one odd lift modulo \(2m\). The counts differ only through the prime 2. After normalization the discrepancy tends to zero, and every pairwise boundary has limiting probability zero. Thus the reduction preserves the ordering densities. The phrase “all top 100” is valid for the stated convention including ties, once the strict exclusions below are supplied.

### 2. Limiting law and finite variance formula

**CORRECT — PROVED, lines 43–56.** I used the published limiting distribution as an input. Its Fourier product is the characteristic function of the independent circle projections in the paper. Each nonzero difference has a nonzero projection by character separation and therefore a continuous law. A single positive zero contributes \(2|\chi(a)-\chi(b)|^2/(1/4+\gamma^2)\) to the variance. Conjugation pairs negative and positive ordinates with equal real character weights, giving exactly the factor in line 54. LI rules out a central zero. [Lamzouri, equation (2.1) and the Fourier product](https://arxiv.org/pdf/1101.0836) · [Feuerverger–Martin, distribution and symmetries](https://arxiv.org/pdf/math/9910184)

**CORRECT — PROVED, lines 60–105, equation (1).** Integrating the two exponentials on \([0,\log N]\) gives the stated transform. Its numerator ranges from \((1-N^{-1/2})^2\) to \((1+N^{-1/2})^2\), hence its multiplier lies in \([1/f,f]\). The real part of the completed logarithmic derivative on \(\Re s=3/2\) gives the Poisson kernels of width one. Convolution with the test transform cancels \(e^{|t|}\). The Euler term becomes \(n^{-1/2}K(\log n)\Lambda(n)=b(n)\). The digamma subtraction gives the displayed correction, with the even integrand on the support equal to \(2/((N-1)(1+e^{-t}))\). The tail is at most \(2/(N-1)\). The stated decay and local zero count suffice for absolute integration. [Fiorilli–Martin, Lemma 3.5 and equations (3.3)–(3.4)](https://arxiv.org/pdf/0912.4908)

For \(P=p^\nu\Vert q\), the fraction of characters factoring through \(q/p^j\) is \(p^{-j}\) for \(j<\nu\) and \(1/\varphi(P)\) for \(j=\nu\). Summing gives \(1/(p-1)\). Restricting to \(D(u)\mid p^j\) gives \(1/\varphi(D(u))\) when \(D(u)\) is a power of \(p\), and zero otherwise. At a missing Euler factor the local character must be trivial, giving \(1/\varphi(P)\) and the congruence modulo \(q/P\). The parity average contributes \(-C+\log 2\,{\bf1}_{u=-1}\). These computations verify the sign and multiplicity of every correction.

### 3. Two-dimensional comparison

**CORRECT — PROVED, lines 109–134.** The contrast variance is at least \(L-U/4\). The amplitude bound \(8\) follows from the coefficient \(\ell^1\)-norm 2 and denominator at least \(1/2\). This gives \(M=256/(4L-U)\). The cubic lower bound for \(J_0(2\sqrt t)\) is positive through \(4/3\), and differentiation gives the stated \(J_2\) identity. Convexity and the endpoint bounds give the claimed integrated relative error.

**WRONG — PROVED, line 136, repairable.** The line says “since \(.655^2(2.1+1/4)<1\).” The product is \(1.00820875\). Replace both occurrences of \(.655\) by \(.650\). Indeed \(J'_0=-J_1\), so the displayed series enclosures already give

\[
y'(2)^2+\frac{17}{16}y(2)^2
\le 2(.5768-.2238/4)^2+2(17/16)(.2240)^2
=.649193445<.650 .
\]

Now \(.650^2(2.1+1/4)=.992875<1\). This proves the required Bessel bound with the same constants in \(E\).

**CORRECT — PROVED after that replacement, lines 138–171.** On the inner disk,

\[
\sum t_j^2\le Mr^4/8,\qquad \sum t_j^3\le M^2r^6/32 .
\]

The product error is bounded by the sum of individual relative errors since the corrected factors lie in \([0,1]\). The Gaussian integrals give \(M/4+.275M^2\), so the printed \(.55M^2\) is conservative. Outside the disk the product is bounded by \((1+2.1Mr^2)^{-1/(2M)}\). Its radial integral begins at \(1+2.1Mr^2=12.2\), giving the printed tail bound. Mean-square convergence gives pointwise convergence of characteristic functions, and the limiting integrable bound permits Fourier inversion.

Only one mean difference can be favorable. The shifted half-plane comparison, the correlation derivative and the angular intersection all have the correct direction. For (4), the cap’s half-angle is at least \(\sqrt{2(1-d/r)}\) by \(1-\cos x\le x^2/2\). The axis is at angular distance at least \(\arcsin a\ge a\) inside the half-plane. The intersection therefore has the required angle. This also justifies using any union of the indicated annuli.

### 4. Ordered witnesses and finite ranges

**CORRECT — PROVED / COMPUTED, lines 175–184 and `certify.py` lines 40–83, 121–126.** I enumerated the units and their squares directly. There are 32 units, two squares \(1,49\), and 30 nonsquares. The ratios \(59,71\) are nonsquare involutions. For each square \(c\) the unordered pair of the two special nonsquares is counted twice. Thus there are 116 ordered witnesses and 114 sets. Independent evaluation of the upper variance expressions gave \(50.5911418779\ldots\) and \(50.1189049706\ldots\). The released outward integer bounds cover both.

For the moment comparison, condition on the remaining sum and the absolute cosine. The derivative with respect to squared radius is proportional to the centered average of the convex function \(g''\), which increases with the interval radius by convexity. Jensen with a random squared radius of the same mean therefore increases the expectation. Gaussian replacement followed by Fatou gives the stated inequality. The truncated third moment is \(3\varphi_0(1)-4(1-\Phi(1))\). Using the supplied bounds gives at most \(.0916/1.24^3<.049\), hence density \(>.451\).

**CORRECT — COMPUTED, lines 186–188 and `certify.py` lines 12–37, 40–118, 128–142.** Independently factoring every integer through 65536 gave 6635 prime powers. I computed the progression sums, inverse costs, conductor terms, actual root counts and annular losses for every reduced \(121\le q<1000\). The 41 retained moduli agree exactly:

```text
123 124 128 129 132 135 136 140 141 144 147 148 152 156
160 164 165 168 172 176 180 184 192 195 196 200 204 216
220 228 240 252 260 264 276 280 300 312 336 360 420
```

The closest excluded modulus in my independent calculation was 224, with loss bound approximately \(0.0509879300641\). The closest retained one was 141, with approximately \(0.0460488848855\). These are numerical diagnostics. The release’s integer enclosures give the certificate. In particular, its logarithm error budget covers the 16 floored terms for each of at most 17 series and their remainders. The exponential recurrence loses at most \(e^{4.5}\) scale units per term, and the inner-circle subtraction covers the sum of these errors, truncation and reciprocal rounding. The outer exponential is rounded upwards. Dropping positive off-diagonal terms from the lower variance is safe.

**CORRECT — PROVED / COMPUTED, lines 191–223 and `middle.py` lines 11–61.** For \(j\ge1\), the decreasing function \(\log x/x\) bounds the term at \(jq+[u]\) by its value at \(jq\). The harmonic and log-harmonic bounds give \(T_q/2\) in each direction. The program doubles \(J\) in the upper estimate, visits every conductor divisor class, and handles the entire congruence class for each missing prime power. These are safe upper estimates. My independent implementation identified \(D\) by a gcd for each unit and counted roots by testing \(x^2\bmod q\). The extrema over all 4000 moduli were as follows, rounded for display.

| Range | Minimum \(a\) | Maximum \(M\) | Maximum \(d\) |
|---|---:|---:|---:|
| 1000–1320 | .15239149 | .09225638 | .76375852 |
| 1321–1680 | .21011117 | .05475263 | .67514818 |
| 1681–2040 | .24222272 | .03785847 | .57818456 |
| 2041–2520 | .24710588 | .03424009 | .51434109 |
| 2521–3360 | .27501662 | .02641364 | .47850251 |
| 3361–4999 | .29847762 | .01771228 | .38255427 |

**GAP — PROVED repair, lines 216 and 250.** The first block’s printed upper bound is \(.480\). Theorem 1 requires \(<.45\). The stated simplified evaluation of (3) gives about \(.47164\), also insufficient. Use (4) on \(1\le r\le2\) alone. Throughout this annulus \(b\ge\sqrt{2(1-.764)}>.68\), \(a=.15\) is admissible and \(E<.0281\). Consequently

\[
\frac12-\delta\ge
\frac{.83}{2\pi}\left(e^{-1/2}-e^{-2}-1.5(.0281)\right)
>\frac{7(.83)}{44}(.606-.136-.04215)>.05649 .
\]

Thus \(\delta<.444\) throughout the first block. All five other rows already suffice.

### 5. Analytic tail and the corrected cutoff

**CORRECT — PROVED, lines 227–240, equation (6).** The diagonal condition gives \(Pp^e\ge q\), and the geometric sum costs at most \(4\log p/q\) per prime. For two small Euler parameters \(P_i p_i^{e_i}<\sqrt{q/2}\), multiplication gives \(p_1^{e_1}p_2^{e_2}<q/(2P_1P_2)\). This is smaller than \(q/\mathop{lcm}(P_1,P_2)\). The difference congruence forces equality and the inverse congruence is impossible. The same inequalities with a factor 1 cover ordinary terms and the comparison with a conductor divisor. At \(-1\) the parity term uses the small slot. Summing the large terms gives the stated \(B_q\).

**WRONG — PROVED, lines 242–248 and 252.** The text says “The choices 4 and 8 tie for this minimum.” For \(R=2^j,\ j\ge2\), the three possibilities for the least totient according to the 2-part are

\[
\prod_{i=1}^{j}(p_i-1),\qquad
2\prod_{i=1}^{j-1}(p_i-1),\qquad
4\prod_{i=1}^{j-2}(p_i-1),
\]

where \(p_i\) are the odd primes. The last expression is minimal. Indeed the 2-part \(1\) or \(2\) supplies zero factors of 2 in \(R\), \(4\) supplies one, and \(8\) or higher supplies two. Raising exponents never decreases the totient. The ratio of the middle expression to the last is \((p_{j-1}-1)/2\), already \(2\) at \(j=3\). The minimum modulus is \(8\prod_{i=1}^{j-2}p_i\) for \(j\ge3\), by the same comparison of products. At \(j=2\) the odd modulus 15, modulus 12 and modulus 8 give minimum modulus 8.

In particular, at \(R=64,1024,2048\) the minimum totients are respectively \(1920,145981440,4087480320\). Each subsequent doubling multiplies the minimum by the next odd prime minus one. The counterexamples at the start of this report also disprove the two quoted bounds for \(R^2/\phi\).

**GAP — PROVED repair, lines 250 and 254.** Equation (5) contains \(+T_q\) in the upper bound. The sentence “use \(l=(H-.061)/f,\ u_*=f(H+1.832)\)” drops it. At \(q=5000\), \(B_q+T_q=1.86850913\ldots\), exceeding \(1.822\). Similarly the large-\(q\) substitution using \(B_q\) alone needs the tail allowance. Retain it explicitly in the following estimates.

#### PROVED / COMPUTED — Replacement for the \(q\ge5000\) argument

Write \(\tau\) for an upper bound on \(T_q\), \(b_0\) for an upper bound on \(\max w\), and \(t_0\) for an upper bound on \(2I(1)+T_q\). Use

\[
l=(H-t_0)/f,\qquad u_*=f(H+.01+b_0+\tau).
\]

For a common lower bound \(H_0\) on \(H\), the ratio \(u_*/l\) decreases with \(H\), while \(l\) and \(4l-u_*\) increase. Thus one may evaluate the three comparison parameters at \(H_0\) and the largest allowed \(f\).

For \(R\le32\), use \(\phi\ge1000\). For \(R\ge128\), the corrected minimum starts at \(23040\) and grows by factors at least 16, so \(R^2/\phi\le 16384/23040<1.024\). For \(R=64\), the minimum is attained at \(9240\). Replacing 11 by 13 gives the next possible product with four odd primes and 2-part 8. Raising an exponent or using another 2-part costs at least as much. Thus outside 9240 we have \(q\ge10920,\ \phi\ge2304\). The first-five-primes estimate gives \(H>4.65\) there, and the six-or-more-primes estimate is stronger.

The following bounds suffice. The upper column uses (3) at \(s=6\), with the same strip and tail majorants as line 223.

| Case | \(H_0\) | \(t_0\) | \(b_0\) | \(\tau\) | \(a\) | \(M\) | \(d\) | Upper |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| \(R\le32\) or \(R\ge128\) | 3.888 | .061 | 1.822 | .048 | .245 | .0135 | .367 | .298953 |
| \(R=64,\ q\ne9240\) | 4.65 | .061 | 1.526 | .026 | .320 | .0049 | .448 | .299140 |
| \(q=9240\) | 4.50 | .033 | .697 | .030 | .410 | .0054 | .489 | .296254 |

For the exceptional row I computed \(I(1)<.001\) and \(\max w<.697\) by rational upper bounds, replacing each ordinary \(\Lambda(n)\) by \(\log n\) and counting \(J\) once. For each of the 1919 nonidentity units, I used \(D=9240/\gcd(9240,u-1)\), tested the powers of \(2,3,5,7,11\) through \(9240^2\) in both directions, and used the full local powers \(8,3,5,7,11\). The maximal upper expression was \(0.696799362517\ldots\) at \(u=4621\). The diagonal was below \(0.000000136\). The log enclosures used below also certify these two inequalities.

For example, the first row gives

\[
.25-.159(.245)+.2(.367)+.084(.245)(.367)^2+
.00125+3\bigl(.0135/4+.55(.0135)^2+.00002\bigr)
=.29895261212 .
\]

This restores both stated tail bounds \(<.380\) and \(<.300\). Together with the annulus repair, the finite checks and the witnesses at 120, this proves Theorem 1 including ties.

#### GAP — OPEN at \(0.171\), lines 252–260

The quoted parameters for \(R\ge1024\) are unsupported. At the second counterexample above, even \(R/\sqrt{2\phi H}\) is approximately \(0.00509\), already greater than the proposed \(0.003796\). The manuscript’s particular lower variance estimate only increases that shift. The numerical upper estimate at the proposed pair would be adequate if the pair applied.

#### PROVED / COMPUTED — Replacement upper bound \(0.171425\)

For \(q\ge7\cdot10^9\), use \(t_0=\tau=10^{-6}\), \(M=3\cdot10^{-9}\), and the preceding formula for \(u_*\). The following rows give sufficient bounds. In the last row the totient column gives the starting minimum at \(R=2048\), and the shift uses the decreasing ratio \(R^2/\phi_{\min}\) from there onward.

| Case | Lower bound for \(q\) | Lower bound for \(\phi\) | \(H_0\) | \(b_0\) | \(a\) | \(d\) | Density below |
|---|---:|---:|---:|---:|---:|---:|---:|
| \(R\le512\) | 7,000,000,000 | 1,100,000,000 | 17.22 | .696 | .4794 | .00275 | .170978 |
| \(R=1024,\ \omega(q)\le9\) | 7,000,000,000 | 1,145,000,000 | 17.34 | .696 | .4796 | .00515 | .171423 |
| \(R=1024,\ \omega(q)\ge10\) | 12,939,386,460 | 2,043,740,160 | 17.83 | .696 | .4802 | .00380 | .171043 |
| \(R\ge2048\) | 25,878,772,920 | 4,087,480,320 | 18.52 | .6951 | .4809 | .00527 | .171211 |

For the second row the first nine primes give conductor subtraction \(<2.906\) and \(q/\phi<6.113\). For the third row, ten distinct primes with \(R=1024\) require either a 2-part of 4 and nine odd primes, or ten odd primes with 2-part at most 2. The former gives both minima in that row. In the last row use 8 and the first nine odd primes. For eleven or more primes the product argument in the manuscript gives larger lower bounds for \(H\) and \(\phi\). For ten or fewer primes, the first-ten subtraction \(<3.027\) gives the displayed conservative \(H_0\)'s. Evaluate \(B_q,T_q\) at each left endpoint using monotonicity.

For clarity, the parameters are obtained from

\[
a\le1-\frac{u_*}{2l},\qquad M\ge\frac{128}{\phi(4l-u_*)},
\qquad d^2\ge\frac{R^2}{2\phi l}.
\]

At \(s=20\), \(F/2<2\cdot10^{-8}\). I bounded the four rows by rational arithmetic using

\[
\frac14-\frac1{2\pi_{\rm hi}}
\sum_{i=0}^{23}\frac{\binom{2i}i a^{2i+1}}{4^i(2i+1)}
+\frac d5+\frac{d^2}{20}+2\cdot10^{-8},
\qquad \pi_{\rm hi}=3.141592653589794 .
\]

The largest upper expression is below \(0.171422234\). This proves the replacement exclusion.

### 6. Distinct densities and a repair of the ranking cutoff

**CORRECT — PROVED / COMPUTED, lines 264–288 and `distinct.py` lines 8–62.** For \(p\equiv1\bmod24\), \(-1\) and \(2/3\) are squares. The two relevant pairs of representatives are \(b,-b\) and \(b^{-1},-b^{-1}\), with \(b=(p+2)/3\). The representative tests, conductor allowance, missing Euler sums and gamma bound all suffice on the original range. The derivative sign \(B-A-D\) follows after multiplying by the positive factor \(4A^{3/2}\sqrt B\). The error coefficient \(.334\) covers the larger sector in (2).

I independently found the first qualifying prime in each of the 100 original intervals by trial division, checked the square and representative conditions, and recomputed the endpoints with rational bounds. At scale \(10^{12}\), outward rounding gave

| Prime | Lower | Upper |
|---:|---:|---:|
| 5,000,113 | 171515969403 | 171524703139 |
| 19,850,113 | 171057656148 | 171059911349 |

The smallest adjacent gap was at least \(35003\) units of \(10^{-12}\), between primes \(19700137\) and \(19850113\). All 100 saved intervals passed the comparison. This proves the lower assertion in Theorem 2. These original intervals alone do not bridge the repaired upper bound.

**PROVED / COMPUTED — A replacement family giving the same top-100 cutoff.** For each \(0\le i<100\), take the first prime \(p\equiv1\bmod24\) in the half-open interval of length 10000 starting at

\[
500000+48000i+100i^2.
\]

Use the same triple \((p;1,(p+2)/3,p-1)\). The tighter intervals come from keeping the common diagonal term in the correlation.

Put \(x=\log p,\ t=T_p,\ z=(p+1)/(p-1)\), \(g=h-2S(1)\) with \(N=p^2\), and \(g_0=h-t-8x/p\). Then \(g_0\le g\le h\), since the ordinary first term at 1 vanishes and the missing terms cost at most \(2x/(p-1)^2\). For normalized adjacent variances \(A,B\) and endpoint \(D\), equation (1) gives

\[
\frac g z\le A,B\le z(g+t+10x/p),\qquad
\frac{g+\log2}{z}\le D\le z(g+\log2+t+8x/p).
\]

Indeed the first ordinary terms cost at most \(8x/p\) for an adjacent pair and \(2x/(p-1)\) at the endpoint. The conductor, missing Euler terms and gamma correction fit in the remaining allowances, using \(\eta=2(2x+1)/(p^2-1)<x/p\) here. The broad bounds \(l,u,v,w\) of lines 270–275 still apply.

The correlation decreases in either adjacent variance and increases in the endpoint variance. The two resulting bounds on \(1+\rho\) are decreasing functions of \(g\), since \(\log 2>t+10x/p\). Hence

\[
P_-=\frac{h+\log2}{2z^2(h+t+10x/p)}
\ \le\ 1+\rho\ \le\
P_+=\frac{z^2(g_0+\log2+t+8x/p)}{2g_0}.
\]

Use the paper’s \(M\) from line 279 with \(M<10^{-5}\). Equation (3)’s density estimate in §3 gives \(E\le .251M+10^{-25}\) directly from its formula. In (2) use \(s=x\) and

\[
e=.334\left(\frac1p+x(.251M+10^{-25})\right).
\]

The required interval is \([G(P_--1)-e,G(P_+-1)+e]\).

**COMPUTED — Reproduction of the replacement witnesses.** I used the following complete loop and enclosure rules. All endpoints and series in this calculation are rational.

1. For \(i=0,\ldots,99\), scan the specified interval in increasing order, retaining the first integer congruent to 1 modulo 24 with no divisor from 2 through its integer square root. Check Euler’s criterion for \(b,-1\) and \(4\min(b,p-b,b^{-1},p-b^{-1})\ge p\) with least positive inverses.
2. For \(\log n\), put \(k=\lfloor\log_2 n\rfloor\) and \(s(v)=\sum_{j=1,3,\ldots,49}2v^j/j\). Round \(ks(1/3)+s((n-2^k)/(n+2^k))\) down to \(10^{-22}\) and add \(10^{-19}\) for the upper bound. The omitted tail per series is at most \(2(1/3)^{51}/(51(1-1/9))\). Use the manuscript’s enclosures for \(C,\pi\).
3. With \(x_-,x_+\) the log bounds, form \(h_-=x_- - C_+ - x_+/(p-1)\), \(h_+=x_+ - C_- - x_-/(p-1)\). Evaluate \(t\) at \(x_+\), \(l=(h_--t-8x_+/p)/z\), \(u=z(h_++t+10x_+/p)\), \(v=l+(\log2)_-/z\), \(w=z(h_++(\log2)_++t+8x_+/p)\). Check \(0<l<u<v<w<2l\) and \(w\le z(h_-+.70+t)\). Use \(M=128/((p-1)(4l-z(h_++ .70+t)))\), verifying \(0<M<10^{-5}\).
4. Evaluate \(P_-\) at \(h_+\) with the lower \(\log2\), and \(P_+\) at \(g_0=zl\) with the upper \(\log2\), using \(x_+\) in the positive error terms. Check \(1/2<P_-<P_+<1\). For \(G(P-1)\) use \(1/4-\arcsin(1-P)/(2\pi)\). Sum the first 24 positive terms, adding \(2/4^{24}\) for the upper arcsine bound. The coefficient of each power is at most 1, giving this remainder by geometric comparison.
5. Subtract or add \(e\) using \(x_+\), then floor the lower endpoint and floor plus one the upper endpoint at scale \(10^{12}\). Test every consecutive lower endpoint against the next upper endpoint.

The resulting first and last intervals, in units of \(10^{-12}\), were

| Prime | Lower | Upper |
|---:|---:|---:|
| 500041 | 172531107429 | 172575642162 |
| 6232201 | 171438341820 | 171442048379 |

The minimum of the 99 signed gaps was **16747** units, attained between \(3208489\) and \(3266401\). Thus there are 100 distinct densities exceeding \(0.171425\). The repaired large-modulus estimate excludes every \(q\ge7\cdot10^9\) from the first 100 distinct values, including ties. The separate assertion that every such density is below \(0.171\) remains open here.

### 7. Endpoint restriction and geometric triples

**CORRECT — PROVED, lines 292–307.** Equation (1) with \(N=q^2\) introduces \(O(\log q/q)\) from \(f\), and the ordinary progression tails cost \(O(\log^2 q/q)\). The smoothed missing terms cost \(O(\log^2 q/q^2)\) by counting exponents. Equations (5)–(6) therefore give the stated uniform variance expansion independently of the faulty totient minima. The product bounds give \(R=q^{o(1)}\), \(\phi=q^{1-o(1)}\). With the corrected Bessel estimate, the strips and disk contribute \(O(q^{-1/2+o(1)})\). Expanding the correlation at equal variances gives

\[
\rho=-\frac12+\frac{2w(a/c)-w(a/b)-w(b/c)}{4h}+O(h^{-2}).
\]

Since \(G'(-1/2)=1/(\pi\sqrt3)\), this verifies (6a). The sole conductor weight above \(\log3/2\) is \(D=2\), which gives a unit precisely when \(4\mid q\). The parity term requires \(-1\). The single-small-term argument in (6) bounds every other endpoint as asserted.

**CORRECT — PROVED, lines 309–317.** The prime number theorem supplies more than \(100+\omega(q)\) primes in the stated interval eventually. For \(b\nmid q\) prime, a missing prime power congruent to \(b\) cannot equal \(b\), while the inverse congruence gives \(bp^e\equiv1\) modulo \(q/P\). The negative sign gives the corresponding sums with 1. These imply the stated lower bounds on \(Pp^e\). The error in the unexpanded correlation is uniformly \(q^{-1/2+o(1)}\). The derivative of its main term is

\[
-\frac{h+x+\log2}{4\sqrt h\,(h+x)^{3/2}}.
\]

Thus the prime spacing gives density gaps of order at least \((\log\log q)/\log^5q\), larger than the approximation error. All 100 values dominate the nonexceptional endpoints because \(2\log2>\log3\). This proves the necessity claim including any ties.

**CORRECT — PROVED, lines 321–365.** Reciprocity gives the imposed signs with \(p\equiv3\bmod8\), including \((2/p)=-1\). CRT and Dirichlet supply infinitely many primes. The power-modulus conductor and Euler estimates are uniform in \(k\). For the endpoint ratio the representatives multiply to a number at least \(q+1\), and \(-1\) is a nonsquare. Thus the two exclusions for large representatives and \(k>200\) are uniform. In the remaining range, a contributing prime power must have even exponent. Its roots are exactly \(\pm\ell^j\) since \(p\) is odd and exceeds the finite set of bases. The positive root costs more than the endpoint, and the negative root and its inverse have representatives of order \(q\).

Common multiplication preserves the centered law by rotation. Inversion preserves it by conjugation. Inversion followed by multiplication by \(a^2r^2\) reverses the triple and preserves square status. Switching the square class of \(a\) negates the mean differences, so central symmetry and reversal give exactly the same density. In the finite pool the first unequal term for a tied score is proportional to \(C\lambda/k\) at order \((\log p)^{-2}\), validating increasing \(k\) as the tiebreaker. Different bases cannot tie by unique factorization.

**CORRECT — COMPUTED, lines 323–336 and 367, `order.py` lines 4–39.** I independently enumerated prime bases \(\ell\le44\), powers \(\ell^{2j}\le2000\) and \(1\le k\le200\). Exactly 104 entries satisfy \(\ell^{144}>2^{k\ell^{2j}}\). I compared each pair by integer powers with the other entry’s denominator as exponent, then increasing \(k\) on equality. All 102 saved ranks agreed. The first 100 give

\[
\begin{array}{c|l}
\ell &(j,K)\\ \hline
2&(1,34),(2,8),(3,2)\\
3&(1,24),(2,2)\\
5&(1,12)\\
7&(1,8)\\
11&(1,4)\\
13&(1,3)\\
17,19,23&(1,1)\text{ each}.
\end{array}
\]

Ranks 7–8 were \((2,2,1),(2,1,4)\), and ranks 100–102 were \((11,1,4),(5,1,13),(2,1,35)\). The strict filter suffices since the 100th score exceeds its threshold.

## What failed and what I did not check

**COMPUTED.** All eleven SHA-256 entries matched. I ran the four release programs sequentially with assertions enabled and bytecode writes disabled, capturing their output in memory. All four outputs matched the saved files byte for byte. I also wrote independent calculations for the prime-power sums, annuli, middle blocks, prime witnesses, exceptional modulus, analytic constants and ranking. The independent broad-range decimal calculations were numerical cross-checks. The release’s integer certificates and the rational calculations described above provide the finite enclosures.

**OPEN.** The false Bessel inequality at line 136, insufficient first-block bound at line 216, missing progression allowance at lines 250 and 254, and incorrect totient minimum at lines 242–252 require changes. The repairs above recover Theorem 1 and the modulus-cutoff consequence of Theorem 2. The exact uniform \(0.171\) assertion in Theorem 2 still lacks a proof or a counterexample. The global list and its ordering remain undetermined.

**Unchecked.** I treated the limiting distribution, standard explicit-formula inputs, prime number theorem and Dirichlet’s theorem as published results. I did not prove GRH or LI, repeat Gallego’s simulation, inspect its data archive, audit the two-way numerical integrations, or find an effective starting prime for §7. The Zenodo landing page was inaccessible through the web reader, so I used the saved eight-page text for Gallego’s conventions and hypotheses. I did not run the release shell wrapper because it creates scratch files in the read-only release folder. Its hash, program and output comparisons were performed in memory. The environment rejected the request to lower scheduling priority on the independent finite-range run. The interpreter completed that run successfully.
