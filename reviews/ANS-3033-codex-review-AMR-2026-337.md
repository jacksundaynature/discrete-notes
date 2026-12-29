# Independent referee report on *Hilbert matrix norms on weighted Bergman spaces at twelve and at large exponents*, earlier draft

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-337](../papers/hilbert-matrix-bergman/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer found a false derivative estimate in the row argument and showed that the centred Gaussian captured only half of the limiting mass. The author changed the derivative estimate, translated the Gaussian and tightened the logarithmic loss estimate. A second separate OpenAI Codex session checked these repairs and the added smaller even cases. It independently reproduced the rational subdivisions and the strip bounds. The full revision and the publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The title is placed above the verdict. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `26caf9a4b428375ecab3eed6b0cc7f1e866d2411358cf76b63b597e5c7a3b2a9`.

GAP

## Results

- **PROVED — Theorem 1, CORRECT after repair** (`paper.md`, lines 17, 77–96, 102–182). At \(p=12\), the norm equals \(B(a,1-a)\) for every \(-1<\alpha<10\). The derivative bound at line 89 is false. A uniform replacement proves the required propagation with margin.
- **PROVED — Theorem 2, CORRECT** (lines 19, 206–325). For every real \(p\ge10000\), the weight \(\alpha=161p/200-2\) gives strict excess over \(B(a,1-a)\). I verified both exponent ranges, including their endpoints.
- **PROVED — General lower bound, GAP in the independent proof** (lines 23, 204). The centered Gaussian argument gives only \(2^{-1/p}B_a\). Translating the Gaussian repairs it. The cited lower bound also suffices.
- **PROVED — Consequences, CORRECT** (lines 21, 336). The least failing even exponent belongs to \([14,10000]\). The set of failing real exponents is nonempty and open, so it has no least element.
- **COMPUTED — Finite certificates, CORRECT** (lines 150–184, 290–325). Independent rational calculations reproduced the two interval covers and certified both strip sums. The three supplied programs also reproduced their saved outputs.
- **OPEN — Exact thresholds** (line 21). The arguments here determine neither the first failing even exponent nor the real infimum.

The overall verdict concerns the proof as written. Both defects have complete repairs below.

## Claim-by-claim review

### 1. Source, definitions and quantifiers — CORRECT · PROVED

The disk measure, admissibility conditions, integral operator, polynomial matrix and beta value at lines 9–15 agree with the source. The quotation on page 2 is accurate. Theorems 1.2–1.4 give the stated positive ranges, including \(a=6/11\) for \(m=6\). Section 5.1 discusses the missing part of \(p=12\). Theorem 1.1 uses \(a=800001/1000000\) and \(p\ge1100000\). Proposition 2.3 assumes boundedness, which the strip argument supplies. [Wulan, Zhou and Zhu, pp. 1–4, 12–14, 17 and Appendix C](https://arxiv.org/pdf/2607.23540v1)

The indexed entry HB1–HB2 gives the stated point-evaluation threshold of \(240000\) on the ray \(a=4/5+1/200000\). It identifies the imported hypergeometric identity and the paper lemmas used to pass to the operator norm. Lines 15 and 330 accurately describe the entry at that level. [Machina Mathematica, `hilbert-beta-threshold`](https://lean.up.railway.app/)

The two theorems have the right quantifiers. In particular the upper endpoint for the first even failure requires just one admissible weight at \(p=10000\). Theorem 2 supplies it, with \(\alpha=8048\). There is no separate abstract in this version. The summary at line 336 agrees with the theorem statements.

### 2. Schur reduction and row identities — CORRECT · PROVED

At lines 27–41, take a polynomial \(f\) and write \(f^m=\sum c_jz^j\). The substitution \(t=y/(1-(1-y)z)\) gives the integral formula for real \(0<z<1\), hence throughout the disk by analyticity. Radial integration gives
\[
\|z^n\|_{2,\alpha}^2=(\gamma-1)B(n+1,\gamma-1)=D_n.
\]
The coefficient of degree \(n\) in \((T_y f)^m\) is
\[
\frac{(1-y)^n}{n!}\sum_j c_jy^j(m+j)_n.
\]
Multiplying its squared modulus by \(D_n\psi^{1-p}\) and integrating gives exactly the beta factor in \(L_{jk}\), since \((1-a)(2m-1)=e-1\). The row bounds imply finiteness for every entry used in the finite quadratic form. Symmetry and weighted arithmetic–geometric mean give \(c^*Lc\le B_a c^*Dc\). Hölder then gives
\[
\|\mathcal H f\|_p
 \le B_a^{1-1/p}(c^*Lc)^{1/p}\le B_a\|f\|_p .
\]
Dilation and Taylor approximation extend this to the space. For dilation, the circular \(p\)-means of the dilate are bounded by those of \(f\), so the outer annulus is uniformly controlled and compact convergence handles the inner disk.

For lines 43–73, summing over \(k\) uses
\[
\sum_{k\ge0}h_k(m+k)_ny^k=(m)_n(1-y)^{-m-n}.
\]
In the resulting beta average put \(y=s(1-t)/(1-st)\). The Jacobian is \((1-t)/(1-st)^2\), and the remaining power of \(1-t\) is \(b-1+e-m=a-1\). This gives \(J(s)\) as printed. Euler's transformation changes the hypergeometric factor to
\[
(1-s)^{a-1}{}_2F_1(D',a;D'+1;s)
=(1-s)^{a-1}D's^{-D'}H(s).
\]
The identities \(e-D'=m+1-\gamma\), \(d-m+a-1=b-1\) and \(B(m,a)D'H(1)=B_a\) give the stated expectation. Expanding \((1-t)^{-a}\) in \(H\) gives the weights and moments by Tonelli. The moment ratio follows from \(e+b=m+a\). All beta arguments are positive in the range used.

### 3. Propagation — WRONG estimate, GAP in the printed proof, repaired · PROVED

Line 89 says that “the derivative of the correction term is bounded below by \(-24s^4(1-s)^{3/4}\).” This fails near zero.

Put \(r=\gamma-D'=11a-5\) and \(P=c\gamma H(1)\). The correction in line 86 is \(-Ps^r(1-s)^{1+a}\). Its derivative is
\[
-Ps^{r-1}(1-s)^{1+a}
\left(r-\frac{(1+a)s}{1-s}\right).
\]
Take \(a=7/8,\ m=6,\ c=1/8,\ s=2^{-16}\). Then \(r=37/8\) and \(P\ge c\gamma/D'=21/94\) by \(H(1)\ge1/D'\). The magnitude of the negative derivative divided by \(s^4(1-s)^{3/4}\) exceeds
\[
\frac{21}{94}\,64\,\frac12\,4>24.
\]
Here \(s^{r-5}=64\), \((1-s)^{a+1/4}>1/2\), and the bracket exceeds \(4\). This is a counterexample within the required range.

**Repair.** Since \(cH(1)\le1,\ \gamma\le12,\ 4\le r\le6\) and \(1+a\ge7/4\), the derivative is bounded below by
\[
-72s^3(1-s)^{7/4}
\ge -72(12/19)^3(7/19)^{7/4}>-4.
\]
The maximum follows by logarithmic differentiation, and the last inequality follows by taking fourth powers. The linear part has slope at least \(9/2\). For \(c=0\) its slope is positive because \(a>m/(2m-1)>1/2\).

Thus the expression at line 86 increases from \(e-m<0\) to \(a>0\). The numerator \(N\) begins at zero, decreases, then increases to infinity. Consequently \(F+c(1-s)\) first decreases and then increases, with endpoint limits \(+\infty\) and \(1\). It crosses \(1\) exactly once in the open interval. If \(s_0\) is the crossing, multiplying the signed integrand by \(s^{j-J}\) bounds its integral above by \(s_0^{j-J}\) times the original integral, before positive renormalization. Since \(\mathbb E_j(1-s)=b/(j+\gamma)\), this proves lines 92–96.

### 4. Endpoint consequence — CORRECT with the propagation repair · PROVED

At line 98, \(Q_{00}=\mathbb E_0s^{e-m}\le\mathbb E_0s^{1-m}\). Increasing \(b\) to \(m\) increases the expectation of this decreasing function, giving \(\binom{2m-1}{m}\). For \(n\ge m\), \(e-m+n\ge1\), so \(Q_{0n}\le m/(m+b)\le2/3\). Reflection and the telescoping product in line 98 give \(1/H(1)\le mx\). Since \((a)_n/n!\le1\) and \(D'\ge m/2\), each weight is at most \(2x\). The first \(m\) terms contribute at most \(2mx\binom{2m-1}{m}\le1/3\), and the rest at most \(2/3\). Propagation and the lower bound give equality.

### 5. Modified certificate at twelve — CORRECT with the propagation repair · PROVED

Lines 102–133 cover the entire range. At \(a=6/11\) the cited theorem applies directly. Above that endpoint and through \(7/8\), the row-zero test suffices. In the upper range \(U=h+\mathbf e_0\) adds exactly \(L_{j0}\) to each row and doubles the right side at zero.

For \(j\ge1,\ e\ge1\), the two ratios at lines 114–117 are bounded below by taking \(j=1,e=1\), since the second factor increases with \(j\). The resulting inequalities are
\[
7(6+n)2\ge6(14+2n),\qquad
6(7+n)3\ge7(15+2n).
\]
Thus \((Lh)_j\ge(33/14)L_{j0}\), and \((7/10)(47/33)=329/330<1\) handles rows one and two.

At row three, \(R_3+xb/(3+\gamma)<4/5+1/8<1\). For \(4\le3+e\le43/8\), fixed-sum beta symmetry and convexity give \(B(3+e,d+1)\le B(4,12)\). Also \(D_3h_3\ge(6)_3/(12)_3\), giving the bound in line 130. The comparison for the next row follows from \(e\le6\) and \(\gamma\le12\), so induction gives
\[
\frac{L_{j0}}{B_aD_jh_j}\le\frac{(9/2)x}{j+12}
\le\frac{xb}{j+\gamma}.
\]
This uses \(1/B_a\le x,\ b\ge9/2\). The repaired margin covers every \(j\ge3\).

### 6. Column tails and rational coverage — CORRECT · COMPUTED

I wrote `audit.py` from the beta products and moment expansion. I used exact fractions for the rows and forward differences for the tail polynomials.

At lines 137–156, each series term at \(j+1\) divided by its counterpart at \(j\) is at most one for \(j\ge1\), since \(13+j\le2(6+j)\). The logarithmic derivative estimate for \(n<40\) is positive precisely when \(81-2n>0\). For \(n\ge40\) the quotient in line 147 increases, as its differentiated numerator is \((338a-39)n+2028a^2-24>0\). The additive excess \(4x\le1/2\) is covered by the multiplier \(1+1/(8n)\) because the fraction at one is at least \(4n\).

For the cleared tail inequality I computed the forward differences at \(400\) in orders zero through six. They were

| \(j\) | Forward differences |
|---|---|
| 0 | \(342930796491888,\ 3864299657482,\ 34255837564,\ 223059324,\ 942624,\ 1920,\ 0\) |
| 1 | \(341867523597336,\ 3853265467128,\ 34169986680,\ 222614340,\ 941472,\ 1920,\ 0\) |

The degree is at most six, so the Newton expansion in \(\binom{n-400}{i}\) proves nonnegativity for every integer \(n\ge400\). With \(A_n=4(n+51)t_n/3\), the ratio bound gives \(A_n-A_{n+1}\ge t_n\). The totals including the tail were below \(600.042\) and \(641.235\), respectively.

For lines 160–182 the shifted beta quotient is the expectation of \(s^{u-v}\) under \(\mathop{\mathrm{Beta}}\nolimits(v+48,b)\). This proves both directions of the integer replacement rule. For the diagonal, \(u=e\ge1=v\) and \(d+1\ge10.625\), so \(k=10\) works. For the rows, \(u\le v\) and \(b\le6\). The recurrence ratios decrease in \(a\). Since \(Q_{jn}\le q_{32}\) for \(n\ge32\), the bound follows from
\[
R_j\le q_{32}+\sum_{n<32}w_n(q_n-q_{32})
\le q_{32}+\sum_{n<32}W_n(q_n-q_{32}).
\]
Replacing a negative residual coefficient by zero only enlarges this bound. The endpoint \(r=1\) enters finite products only.

My independent bisection gave the following strict upper bounds, rounded up.

| Range | Leaves | Maximum depth | Row zero including any correction | Row 1 | Row 2 | Row 3 |
|---|---:|---:|---:|---:|---:|---:|
| \([6/11,7/8]\) | 13 | 6 | 0.973434 | | | |
| \([7/8,1]\) | 56 | 7 | 1.998006 | 0.697795 | 0.521343 | 0.428470 |

The two children at each bisection share the midpoint, so there are no uncovered endpoints. The exact control at \(a=19/20\) gave a lower bound greater than \(1.11703\) from the first two terms. The omitted beta quotient is at least one because its first argument is smaller than the denominator's and the second parameter is positive.

### 7. Strip representation and boundedness — CORRECT · PROVED

At lines 188–204 the Jacobian contributes \(|\cosh w|^{-4}\), and the weight contributes \(|\cosh w|^{-2\alpha}\). Their product cancels the factor from \(f=g\cosh^{2a}w\) in the \(p\)-th power. The identity \(1-\tanh u\tanh w=\cosh(u-w)/(\cosh u\cosh w)\) yields the stated kernel.

The real logarithm of \(\cosh\) is 1-Lipschitz, and \(|\cosh(x+iy)|\) lies between \(\cosh x/\sqrt2\) and \(\cosh x\). Thus the kernel has the asserted integrable exponential majorant for both signs of \(q\). The disks centered on the real axis of radius \(\pi/8\) lie where the strip weight is bounded below by a positive constant. Integrating the submean inequality in their centers proves the trace bound. Young's inequality then applies to the zero extension of the positive-half-line trace, uniformly in height.

### 8. Independent lower bound — GAP at line 204, repaired · PROVED

The sentence “Fatou gives the required lower bound” loses half the input mass. With the printed Gaussian, the limiting scaled input is \(\int_{\mathbb R}e^{-pX^2}dX\), while the described limiting output has \(p\)-mass \(\int_0^\infty e^{-pX^2}dX\). Their ratio is \(1/2\).

**Repair.** For fixed \(L>0\) use \(g_{\epsilon,L}(w)=\exp(-(\epsilon w-L)^2)\). Its scaled input tends to \(\int_{\mathbb R}e^{-p(X-L)^2}dX\). At \(x=X/\epsilon\), for \(X>0\), the kernel in \(v=u-x\) tends to \(ke^{q(v-iy)}/\cosh(v-iy)\). The exponential majorant applies since \(|g_{\epsilon,L}(u)|\le1\) for real \(u\). Shifting the contour to the real line crosses no pole and the vertical ends vanish because \(|q|<1\). The integral is \(k\int_0^\infty t^{a-1}/(1+t)\,dt=1\). Hence Fatou gives
\[
\|\mathcal H/B_a\|^p\ge
\frac{\int_0^\infty e^{-p(X-L)^2}dX}
     {\int_{\mathbb R}e^{-p(X-L)^2}dX}.
\]
Letting \(L\to\infty\) gives the desired lower bound for every admissible pair. This also supplies the reverse inequality needed in the endpoint consequence.

### 9. Test function, input and horizontal comparison — CORRECT · PROVED

At lines 206–227, \(|1.5y|<3\pi/8\), so the analytic power is well defined. The input decays at both ends since \(0<\delta<1.5\). For the output, logarithmic differentiation of the kernel introduces bounded \(\tanh\) and \(\mathop{\mathrm{sech}}\nolimits\) factors on this strip. Convolution with the decaying input on \(u\ge0\) gives exponential decay of the output and its first two derivatives. For \(p\ge10000\), integrating \(\Delta|Tg|^p\ge0\) in \(x\) thus gives convexity of the horizontal integral. Pairing opposite heights proves the lower comparison with height zero.

Putting \(t=e^{1.5(u-4)}\) gives the displayed beta integral \(I\). Using \(e^{-4\delta}\le1-4\delta+8\delta^2\) and \(\sin t\ge t-t^3/6\) gives the claimed error. Convexity of \((1-z\sin^2(.75y))^{-1/2}\) on \(0\le z\le1\) bounds it by its endpoint chord. Since \(F_0'=1.5F_0(1-F_0)\), the integrated error is at most \(4\delta I/[1.5(ap-3)]\), by the cosine recurrence. At \(ap\ge8050\), this plus \(10^{-6}\) is below \(0.0004\).

### 10. Mass, drift and output estimates — CORRECT · PROVED

At lines 231–244, differentiating the whole-line normalization in \(q\) gives \(\mu\). The kernel ratio is at least one on negative displacements and at most one on positive ones. The omitted negative tail therefore increases the upper estimate for \(J\) by at most \(2ke^{-1.61x}(x/1.61+1/1.61^2)\). For the coarser bound integrate \(2kv e^{-.39v}\) on \(v>0\).

For lines 246–262, integrate the derivative of \((1-t^2)^{1-a}/(1-rt)\) from zero to one. Its integral is \(-1\), giving the printed equation for \(I'\). With \(M=k(1-r^2)^aI\), it yields
\[
\frac{d}{dr}(M/r^q)
=k(1-r^2)^{a-1}r^{-q}(1-A/r).
\]
Substitute \(r=(1-X)/(1+X)\) and use \(M\to1\) to obtain line 256. Since \(1<A<2\), \((A+1)/(A-1)>3\). Expanding the positive factors gives the lower integrand in line 260. Also \(r^q\le r^{1/2}\le1-X^2\) for \(0\le X\le.0021\), as follows by squaring. Thus \(d(r^q)/dX=-2qr^q/(1-X^2)\ge-2q\). Multiplication by the integrated linear correction gives \(M\ge1+v\) as claimed.

The derivative of \(v\) changes sign at \(X^{1-a}=a(.33029)/1.22\). This gives the stated maximum bound and reduces the minimum check to \(3.1\) and infinity. The zero is in \((3.35,3.375)\).

At lines 266–288 the split integrals bound \(C\) by
\[
.59\left(\frac{1.65}{1.61}+\frac{1.5}{1.61^2}\right)
+\frac{.367\cdot4}{1.89}<2.
\]
In the logarithmic estimate the denominator exceeds \(1-.00025-(2+5\delta)/10000>.9995\). The quadratic loss is at most \(12000(.00025)^2=.00075\) after reducing the multiplier of \(\log(1+v)\) according to its sign. The additional constant \(5\delta/.9995\) fits within the remaining \(0.00025\). The coefficient of \(C\) is below \(1.001\). The unbounded range starts at \(3.4\), where \(v\ge0\), so this reduction is uniform even as \(p\to\infty\).

On the tail, Bernoulli applies with \(C+2.236\delta<p\). The integral of the cost bound is at most
\[
\frac{.59e^{-15}}{1.5}\left(\frac1{.11}+\frac1{1.89}\right)<.000002.
\]
The input error, this cost and \(14\delta\cdot11\cdot21\) sum to less than \(.001\). Thus the strict thresholds at lines 284–286 suffice.

### 11. Cell estimates and arithmetic — CORRECT · COMPUTED

At lines 292–310, the logarithmic derivative of the cost factor in \(u\) is between \(-1.5\) and zero, since \(s/(1+s)\le\log(1+s)\) for \(s\ge0\). Differentiation gives log concavity using \(\log(1+s)\le s\). Including the kernel gives \(f_{uu}/f\le2.5^2+.61<8\) and \(f_{xx}/f\le1.61^2<8\). The integrated Taylor remainder on each side has kernel \((h/2-|t|)^2/2\) in midpoint coordinates, bounded by \(h^2/8\). This proves each factor \((1-h^2)^{-1}\). The positive-displacement tail beyond 16 costs at most \(.59e^{-18}/1.89<10^{-8}\).

Convexity gives the gain bound and the exact negative-exponential mean uses \(\sinh(h)/h\). At \(h=1/40\), its series after \(1+h^2/6\) is bounded by \((h^4/120)/(1-h^2/42)<h^2/30\). The sole mixed-sign cell is \(i=134\); its left endpoint gives a lower bound because \(v\) is increasing there. Elsewhere \(G(v)\) is linear on the cell's actual range and \(G\) is increasing, so Jensen gives line 309 even if a lower estimate for the mean crosses zero.

I independently enclosed the sums in `grid_exact.py` using scale \(10^{25}\), degree-28 Taylor bounds on \(t/64\) with error at most \(2/29!\), and six outward squarings. For logarithms I reduced the argument to \([1,2]\) by powers of two and used \(2\mathop{\mathrm{atanh}}\nolimitsz\) through degree 51, with \(0\le z\le1/3\) and tail at most \(3z^{53}\). Integer hundredth-power comparisons enclosed both ends of \(\cosh^{.61}\). I bounded the convolution in both directions over all 640 input cells and all output cells from index 124 or 136 through 559.

| Multiplier and start | Enclosure of the finite sum | Required |
|---|---:|---:|
| \(10000,\ 3.1\) | \([1.3944715590,1.3944715591]\) | \(1.337\) |
| \(12000,\ 3.4\) | \([2.3136050735,2.3136050736]\) | \(1.637\) |
| \(8000,\ 3.1\) | \([0.8062443718,0.8062443719]\) | \(1.337\) |

These enclose the expressions defined by the paper's cell bounds. The supplied `strip.py` rounds the positive costs upward and gains downward. Its integer convolution scale is correct because \(h/(1-h^2)^2=N^3/(N^2-1)^2\). Its logarithm bisection needs only a certified upper endpoint, which it preserves. The constant checks at `strip.py` lines 57–83 use the correct alternating-series directions. For \(I(0)\), integration of term \(n\) gives \((\beta)_n B(\beta/2,n+1)/(2^{n+1}n!)\); hence the printed recurrence and geometric remainder hold. My independent 25-term sum was \(3.19970154833117\ldots\).

### 12. Consequences and controls — CORRECT · PROVED / COMPUTED

At line 21, a strict norm excess admits a polynomial witness by density and boundedness. For that polynomial \(P\), \(|\mathcal HP(z)|\le\|P\|_\infty\int_0^1(1-t|z|)^{-1}dt\). A fixed higher power of the resulting logarithmic bound is integrable against the fixed weight \(\alpha>-1\). Continuity of the two norms and \(B_{(\alpha+2)/p}\) therefore preserves strict excess in a neighborhood contained in \(p>\alpha+2\). The union over weights is open and nonempty. The even range follows from the cited small cases and the two theorems.

For lines 117, 184, 319 and `controls.py`, I obtained \(211/1400<1/6\) for the indicated first-column ratio. The moments \(Q_{0,100}\) at \(5/6\) and \(11/12\) are respectively
\[
\frac{559872}{21933075895}
\quad\text{and}\quad
\frac{1504935936}{602783206556323},
\]
by the integer beta products with \(b=4,5\). The second is smaller. The row-zero and \(8000\) controls agree with the independent bounds above. These examples test the proposed estimates only.

## What failed

1. **WRONG · PROVED** — Line 89 loses a power of \(s\) on differentiation and gives a false lower bound. The example \(a=7/8,\ s=2^{-16}\) disproves it. Replacing the bound by \(-72s^3(1-s)^{7/4}\) repairs the proof of Theorem 1.
2. **GAP · PROVED** — Line 204 uses a symmetric input and retains only its positive half in the limit. The translated Gaussian and the subsequent limit \(L\to\infty\) supply the missing factor. The cited proposition independently covers this step.

## What I did not check

I checked the source statements and the reductions used here. I did not independently reprove all of the cited results for \(p\le10\) or the low-\(a\) range, audit the source's companion computation, or verify the Lean files behind HB1–HB7. I did not reproduce the search history at line 332 or examine the exploratory scripts outside the release.

I verified all nine manifest hashes and executed the three supplied Python programs sequentially with assertions enabled, comparing their captured output exactly with the saved files. I did not run the shell wrapper itself because it creates a temporary file in the read-only release directory. The independent programs were written and run in the assigned working folder. The environment denied the requested process-priority adjustment on the first short run. No Lean process was used.
