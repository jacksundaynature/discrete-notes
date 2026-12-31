# Referee report on *Explicit cutoffs for the 100 most biased three-way prime number races*, version 2

> *Editorial note (2026-12-31, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 2 of [AMR-2026-428](../papers/most-biased-three-way-races/paper.md) before its last repairs. The referee worked in a separate session of the same kind of system as the author. Anthropic Claude then repaired the points raised. The repairs were checked only by the commissioning Anthropic Claude session and were not reviewed again. The publication edits received no further referee review. The referee’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This copy adds the publication heading, this note and a final newline where needed. The heading replaces the original heading where present. Progress lines are omitted where present, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `5cfb360f424625f47c1dde83e1e1ef561ec4f91d81dbbbeb1a9b54267f4b36b3`.

GAP

**PROVED, conditional on GRH and LI, with the repairs below.** All three theorem statements survive review. I found a gap in the numerical majorization at \(q=9240\) and three upward roundings in purported lower bounds for \(\varphi(q)/q\). The corrections preserve the cutoffs, the candidate list and the restricted ranking.

**COMPUTED.** I independently recovered the 41 remaining reduced moduli above 120, checked all 4,000 moduli from 1000 through 4999 and the exceptional modulus 9240, verified the separation of the 100 prime witnesses, and reproduced the first 102 ranks in the geometric pool. I also verified all 13 manifest entries and reproduced all five saved program outputs byte for byte.

**OPEN.** The paper gives a partial answer to Problem 2. The global top 100 and their order remain undetermined here. The stronger uniform bound \(0.171\) for \(q\ge7\cdot10^9\) also remains open in this review.

## 1. Source and scope

**CORRECT — PROVED.** `paper.md` lines 7–39, 410–420. I read the problem list’s definitions and Computational Problems, #19, Problem 2, including the sentence about exhaustiveness. The question asks for the 100 most biased three-way races and leaves the counting convention unspecified. The strict inequalities, logarithmic density and direction of ranking agree with the source. The paper explicitly states its hypotheses and the remaining global problem. [Hamieh, Kadiri, Martin and Ng, pp. 1–2, 8](https://arxiv.org/pdf/2407.03530v1#page=8)

I also read the saved extraction of Gallego’s paper, especially the counting conventions, Table 1 discussion, hypotheses (H) and (H′), and Appendix A. It counts ordered triples in the main list and symmetry orbits and unordered sets separately in the appendix. Counting genuinely distinct values requires ruling out accidental equalities between orbits. The disjoint intervals in §6 do that for the 100 witnesses. The paper correctly distinguishes a statistical ranking from a proof of exhaustiveness. [Gallego](https://doi.org/10.5281/zenodo.24734917) · [Fiorilli and Martin, Table 8 and accompanying discussion](https://arxiv.org/pdf/0912.4908#page=73)

**CORRECT — PROVED.** Lines 18–28. For odd \(m\), reduction identifies the units modulo \(2m\) with those modulo \(m\). The only possible discrepancy in prime counts comes from 2. After normalization the discrepancy tends to zero, and the limiting differences have no atom at zero. The reduction therefore preserves strict-order densities. The stated cutoff for ordered races uses this identification.

## 2. Limiting law and finite variance formula

**CORRECT — PROVED.** Lines 43–56. The independent-circle representation follows from the limiting characteristic function, with the sign of the mean fixed by the Fourier convention. A circle projection of amplitude \(A\) has variance \(A^2/2\). Thus a positive ordinate contributes \(4(1-\Re\chi(u))/(1/4+\gamma^2)\) to the difference variance. Pairing \((\chi,\gamma)\) with \((\bar\chi,-\gamma)\) gives the stated normalization. LI excludes central zeros. Characters separate distinct units, so at least one independent summand has a continuous projection. [Lamzouri, equation (2.1)](https://arxiv.org/pdf/1101.0836#page=6) · [Feuerverger and Martin, Theorem 2](https://arxiv.org/pdf/math/9910184#page=3)

**CORRECT — PROVED.** Lines 58–105, equation (1). Integrating the two exponentials on \(0\le t\le\log N\) gives the stated transform. Its numerator ranges between \((1-N^{-1/2})^2\) and \((1+N^{-1/2})^2\), giving the factors \(1/f,f\). In the completed logarithmic derivative at \(3/2+iy\), the real part of \(2/(3/2+iy-\rho)\) is \(2/(1+(y-\gamma)^2)\). The constant term cancels by the real-part identity in the cited Hadamard formula. The Fourier multiplier \(e^{-|t|}\) therefore cancels the test factor \(e^{|t|}\). The Euler coefficient becomes \(n^{-1/2}K(\log n)=b(n)/\Lambda(n)\) where \(\Lambda(n)\ne0\). The local zero count and the piecewise transform decay stated at line 80 suffice for absolute interchange. [Fiorilli and Martin, Lemma 3.5 and equations (3.3)–(3.5)](https://arxiv.org/pdf/0912.4908#page=28)

For the digamma correction, the even integrand up to \(A=\log N\) simplifies to \(2/((N-1)(1+e^{-t}))\). Beyond \(A\) its integral is at most \(2\int_A^\infty e^{-t}/(1-e^{-A})\,dt=2/(N-1)\). Odd parity decreases it. This proves the claimed \(\eta\).

For \(p^\nu\Vert q\), the conductor subtraction averages the fractions \(\varphi(p^{\nu-j})/\varphi(p^\nu)\) for \(1\le j\le\nu\). Their sum is \(1/(p-1)\). If \(D=p^d\), the indicator retains \(j\ge d\), giving \(\sum_{i=0}^{\nu-d}\varphi(p^i)/\varphi(p^\nu)=1/\varphi(p^d)\). If \(D\) has another prime factor, the sum vanishes. This gives one \(J\). For a missing Euler prime the trivial local character has frequency \(1/\varphi(P)\), and orthogonality on the remaining component gives the two directions and the diagonal subtraction. The principal character has zero variance weight. The parity contribution has the positive sign at \(-1\).

## 3. Probability comparison

**CORRECT — PROVED.** Lines 109–139. The correlation bound follows from \(V_{12}+V_{23}\ge2\sqrt{V_{12}V_{23}}\) and \(\sqrt{V_{12}V_{23}}\ge L\). A contrast scaled to coefficients \(1,-t,t-1\) has variance at least \(L-U/4>0\), proving nonsingularity. Its circle amplitude is at most \(2(1+t+1-t)/(1/2)=8\). Rescaling to variance one gives \(M=256/(4L-U)\).

The alternating cubic for \(J_0(2\sqrt t)\) at \(4/3\) is \(1-4/3+4/9-16/243>0\). The series for \(J_2\) and the derivative identity give the stated small-argument error. The energy at 2 is bounded above by \(0.649193445\), and \(0.650^2(2.1+1/4)=0.992875<1\). Thus the repaired large-argument bound works down to 2. For the product, summing the quadratic and cubic relative errors gives \(Mr^4/32+1.1M^2r^6/192\). Integration against \(r e^{-r^2/2}\,dr\) gives \(M/4+0.55M^2\). The outer product integrates to
\[
\frac{12.2^{\,1-1/(2M)}}{2.1(1-2M)},
\]
which is bounded in the stated direction since the exponent is negative. This verifies \(E\), including the inversion factor \(1/(2\pi)\).

**CORRECT — PROVED.** Lines 140–171, equations (2)–(4). Restricting a sector of fraction \(w\) to radius \(\sqrt{2s}\) loses at most \(we^{-s}\) of Gaussian mass and \(wsE\) in the density comparison. Central symmetry gives the complementary half-plane estimate. Of two consecutive mean differences at most one is positive. For the enlarged event \(X>0,Y>-d\), the derivative in the Gaussian correlation is the positive corner density. At \(-a\), bounding \(\Phi(z)\) by \(1/2+z/\sqrt{2\pi}\) for \(z\ge0\) gives (3). In the angular argument the intersection has angle at least \(\alpha+\min(\alpha,\arcsin a)\), where \(\alpha=\arccos(d/r)\). Using \(1-\cos\alpha\le\alpha^2/2\) proves (4), including equality at \(r=d\).

## 4. Theorem 1

**CORRECT — PROVED and COMPUTED.** Lines 173–188. Enumeration modulo 120 gave 32 units, squares \(\{1,49\}\), 116 ordered witnesses and 114 unordered sets. The special middle classes are \(59,71\) for \(c=1\) and \(11,119\) for \(c=49\). Only the set containing both special classes for each fixed \(c\) is repeated.

I generated prime powers from a sieve, used the congruence in \(S\) directly, and evaluated (1) at \(N=65536\) with the actual \(\eta\) bounded upwards. My variance upper bounds were below \(50.588965\) and \(50.116728\), respectively. The paper’s looser upper bounds also pass.

The radius replacement follows since the derivative in \(v\) of the symmetrized function is one quarter of the average of \(g''\) on \([-\sqrt v,\sqrt v]\). This average increases by convexity. Jensen with an independent Rayleigh radius of the same second moment gives a Gaussian projection, and Fatou applies to a subsequence. For the normal third positive-part moment the recursion from integration by parts gives \(3\varphi_0(1)-4(1-\Phi(1))\). The printed roundings give a loss at most
\[
\frac{3(0.242)-4(0.1586)}{1.24^3}<0.048044.
\]
Thus every witness has density above \(0.451956\).

**CORRECT — COMPUTED.** Lines 18–26, 186–188 and `certify.py`. I independently checked all 659 reduced moduli in \(121\le q<1000\). The retained set was exactly

```text
123 124 128 129 132 135 136 140 141 144 147 148 152 156
160 164 165 168 172 176 180 184 192 195 196 200 204 216
220 228 240 252 260 264 276 280 300 312 336 360 420
```

The smallest passing lower sum in my calculation was above \(0.05099230\) at \(q=224\). I used scale \(10^{17}\), logarithms and exponentials evaluated with 42 decimal digits and outward integer rounding, direct maximization over units, and the 300 annuli of (4).

I also audited the release’s integer method. At scale \(10^{12}\) the log-series remainder per reduced argument is below \(0.000013\) scale units, with at most \(17\cdot16\) floors including multiplicity. The exponential recurrence loses at most \(e^{4.5}\) units per term, so the \(10^{-8}\) deduction covers the 64 terms, tail and reciprocal rounding. The comparisons discard failed hypotheses conservatively.

**CORRECT — PROVED and COMPUTED.** Lines 190–229 and `middle.py`. After the first representative, \(\log x/x\) decreases on the range used. Summing at \(jq\) gives \(T_q/2\) in each direction. The \(0.01\) allowance covers \(2.42-C+\eta\) and the directed rounding in the code. I evaluated \(D=q/\gcd(q,u-1)\) separately for every unit and used the missing-power congruences directly. The following are independent extrema, rounded outwards.

| Range | Minimum \(a\) at least | Maximum \(M\) at most | Maximum \(d\) at most |
|---|---:|---:|---:|
| 1000–1320 | .152391 | .092257 | .763759 |
| 1321–1680 | .210111 | .054753 | .675149 |
| 1681–2040 | .242222 | .037859 | .578185 |
| 2041–2520 | .247105 | .034241 | .514342 |
| 2521–3360 | .275016 | .026414 | .478503 |
| 3361–4999 | .298477 | .017713 | .382555 |

At \(M=.093\), \(E<.028018\). The first annulus gives a loss exceeding \(7(.83)(.6065-.1354-.04215)/44>.05664\). For the other five blocks, the paper’s coarser majorants give upper bounds \(0.407423,0.366330,0.348207,0.329719,0.298073\). All 4,000 moduli pass.

**CORRECT — PROVED.** Lines 231–266, equations (5)–(6) and minimum totients. For a diagonal missing power, \(Pp^e\ge q\). Summing from the first eligible exponent gives \((p/(p-1))^2\log p/q\) per prime. With two small parameters, the product is below \(q/2\). Clearing local factors makes the relevant difference or product minus one strictly smaller than its divisibility modulus. Equality of two positive powers requires the same prime and exponent, and the inverse case would force product one. For a conductor term the same argument compares the other representative to 1. At \(-1\) the parity term exhausts the small allowance. The large tails then sum to (6) by the geometric series.

For \(R=2^j\), minimizing over the three 2-parts gives \(4\prod_{i\le j-2}(p_i-1)\). The competing ratios are as stated, including the tie at \(j=2\). I obtained \(1920,23040,145981440,4087480320\) at \(j=6,7,10,11\). At \(j=6\) replacing 11 by 13 raises the minimum from 1920 to 2304, and any exponent increase costs at least a factor two. The exceptional case and the split at \(\omega=10\) are exhaustive.

**GAP — PROVED repair.** Lines 270–274 and `analytic.py`, `simple3`. The sentence “strip \(\le.2d+.084ad^2\)” needs another argument at \(q=9240\). The right-hand side of line 153 exceeds that proposed majorant at \((a,d)=(.410,.489)\) by more than \(0.00005980\). Indeed
\[
\frac1{4\pi\sqrt{1-.410^2}}=0.0872478\ldots>0.084.
\]
This counterexample concerns the comparison of the two bounds. It does not establish that the actual integrated strip violates the claimed inequality. The floating-point program uses the smaller expression directly.

For this row alone replace \(.084\) by \(.088\). The resulting upper bound is
\[
.25-.159(.410)+.2(.489)+.088(.410)(.489)^2
+.00125+3(.0054/4+.55(.0054)^2+.00002)
=.29664559968<.297.
\]
For the other rows \(a\le.320\), where the coefficient is at most \(0.083995\).

**WRONG — PROVED correction.** Line 274 says “five or fewer primes give \(\varphi\ge5000\cdot.2078\)” by the primorial estimate. The five-prime product is \(16/77=.2077922077\ldots\), strictly below \(.2078\). For example \(q=6930=2\cdot3^2\cdot5\cdot7\cdot11\) has \(\varphi(q)=1440\) and \(R=16\), with precisely this ratio. The claimed fixed lower bound \(1000\) follows using \(5000(16/77)>1038\). This example refutes the rounded ratio, while the fixed lower bound holds.

**WRONG — COMPUTED correction.** Line 274 says “\(5.237\) from the table values.” With the displayed formula those values give
\[
\frac{9241}{9239}(4.50+.01+.697+.030)
=5.238133672475\ldots .
\]
The number \(5.237\) is the expression inside the parentheses. The release program gives \(u_*=5.239574363408\). It uses \(\log n\) for every prime power in the ordinary term, which overestimates \(\Lambda(n)\) at higher powers. My independent calculation with \(\Lambda\) gave \(\max w<.696800\) at \(u=4621\), \(2I(1)<.000000271\), \(T_q<.029265\), and \(H>4.502376\). Thus the table parameters hold directly. The other two tail rows give upper bounds \(0.298952613\) and \(0.299139541\). This completes the repaired Theorem 1.

## 5. Theorem 2

**GAP — PROVED repair.** Lines 276–289. The sentence “(i) gives \(\varphi\ge7\cdot10^9\cdot.15796\)” and the corresponding “\(.16361\)” round in the wrong direction. The exact products for the first ten and nine primes are respectively
\[
\frac{442368}{2800733}=.15794722310195\ldots,\qquad
\frac{110592}{676039}=.16358819535559\ldots .
\]
The extremizing supports really occur in the indicated cases. Take \(q=6\,469\,693\,230\cdot3\) for \(R=512,\omega=10\), and \(q=7\,138\,971\,840\) for \(R=1024,\omega=9\). These disprove the corresponding rounded ratio bounds. The fixed lower bounds in the table follow immediately by multiplying the exact fractions by \(7\cdot10^9\), which gives more than \(1\,105\,630\,561\) and \(1\,145\,117\,367\), respectively. The program’s `phimin` uses the products directly.

**CORRECT after these repairs — COMPUTED.** I independently evaluated the minima over the first \(j\) primes for \(1\le j\le11\), with the stated caps where applicable. Beyond the primorial threshold the increments in \(H\) are positive. For integer \(n=2^k v\), \(1\le v<2\), I used the rational odd log series through 99 at \(2,v\), with total tail below \(10^{-43}\) over this range. In checking \(B_q\) I squared the positive sides after substituting \(4\log T=2\log q-2\log2\). The lower bounds on \(H\) and upper bounds from the displayed arcsine polynomial are as follows.

| Case | \(H\) exceeds | Density below |
|---|---:|---:|
| \(R\le512\) | 17.223070 | .170977559 |
| \(R=1024,\ \omega\le9\) | 17.343331 | .171422234 |
| \(R=1024,\ \omega\ge10\) | 17.837436 | .171042784 |
| \(R\ge2048\) | 18.530583 | .171210412 |

I checked \(T_q+8\log q/q<10^{-6}\), the \(B_q\) bounds and all three parameter inequalities at the four lower endpoints. In the last row use \(R^2/\varphi\le2048^2/4087480320\), since each additional odd prime increases the minimum totient by more than four. The largest certified majorant is below \(0.171425\).

**CORRECT — PROVED and COMPUTED.** Lines 291–329 and `distinct.py`. For \(p\equiv1\bmod24\), the inverse of \(b=(p+2)/3\) is \((p+3)/2\). The four adjacent representatives therefore all exceed \(p/4\) in the specified range. The missing power at \(p\) contributes \(\log p/(p^2-1)\) to every \(S\). It cancels in (1), and including it in the diagonal for the lower bound is conservative. The normalized endpoint has \(h+J=\log p-C\). On the verified box, the derivative in \(A\) has sign \(B-A-D<0\), and likewise for \(B\). The two bounds for \(1+\rho\) decrease in \(g\), giving the claimed directions for \(P_-,P_+\). For \(M<10^{-5}\) the exponential tails are below \(10^{-25}\) together and \(M/4+.55M^2<.251M\). The 24-term arcsine remainder is bounded by \(\sum_{i\ge24}(1/2)^{2i+1}<2/4^{24}\). The rational program uses the proper signs for both endpoints.

I independently sieved through \(6\,299\,999\), selected the first qualifying prime in each of the 100 intervals, checked the representative and variance inequalities, and evaluated \(G\) with 65 terms at 68-digit decimal precision. All 100 pairs of independently calculated endpoints lay inside the saved outward roundings. In units of \(10^{-12}\) the first and last saved intervals are
\[
(500041;\ 172531107429,\ 172575642162),\qquad
(6232201;\ 171438341820,\ 171442048379).
\]
The smallest unrounded separation was approximately \(16747.83491\) units between \(3208489\) and \(3266401\). The saved gap is \(16747\). The rational implementation and the analytic enclosures establish the strict cutoff even allowing ties.

## 6. Theorem 3

**CORRECT — PROVED.** Lines 331–358. Smoothing an ordinary representative costs \(O(\log q/q^2)\). For each dividing prime there are at most \(2\log q/\log p\) powers, each losing at most \(O(\log p/q^2)\) before division by \(\varphi(P)\). The remaining progression terms, diagonal and factor \(f\) give the stated \(O(\log^2 q/q)\). In the disk comparison one can take \(s=\log q\). Then \(M=q^{-1+o(1)}\) and \(d=q^{-1/2+o(1)}\), which control the two strips uniformly.

Writing the three weights as \(w_1,w_2,w_3\) with the endpoint last, expansion gives
\[
\rho=-\tfrac12+\frac{2w_3-w_1-w_2}{4h}+O(h^{-2}).
\]
Since \(G'(-1/2)=1/(\pi\sqrt3)\), (6a) follows. Outside the two endpoint exceptions the single small term is at most \(\log3/2\), so the numerator is at most \(\log3+o(1)\). For \((1,b,-1)\) the main term tends to \(2\log2\). The coprimality requirement removes at most \(\log q/\log2\) primes. For \(b\) in the stated interval the inverse, conductor and missing-power bounds give the claimed uniform errors by geometric summation. Differentiating the unexpanded main correlation in \(x\) gives
\[
-\frac{h+x+\log2}{4\sqrt h\,(h+x)^{3/2}}.
\]
Its magnitude is asymptotic to \(1/(4h)\). The separation from differentiating \(\log b/b\) dominates \(q^{-1/2+o(1)}\) after this additional factor. Thus 100 distinct competitors beat every excluded endpoint.

**CORRECT — PROVED.** Lines 360–406. Quadratic reciprocity gives the prescribed CRT classes, and Dirichlet gives infinitely many primes. For \(q=p^k\), \(h=k\log p-C-\log p/(p-1)\). The estimates are uniform in \(k\), since \(k\log p/p^k=O(\log p/p)\). The endpoint \(r^2\) cannot equal \(-1\). The larger of its two representatives is at least \(\sqrt q\), and both \(\log(2000)/2000\) and \(\log2/201\) are below .004. A small representative contributing above this threshold must be a prime power of even exponent because every relevant prime is a nonsquare. The two roots modulo \(p^k\) are exactly \(\pm\ell^j\). The positive root costs \(\log\ell/\ell^j>\log\ell/\ell^{2j}\) in the adjacent variance.

Inverting and multiplying by \(a^2r^2\) reverses the triple while preserving all mean statuses. Nonsquare scaling switches the two statuses, and central symmetry turns this into reversal. Thus all stated choices give one density per entry. For fixed surviving labels the adjacent variance divided by \(2\phi\) is \(k\log p-C+O(\log p/p)\). The endpoint adds \(k\lambda+O(\log p/p)\). The Gaussian error including shifts is \(o((\log p)^{-2})\), so equal \(\lambda\) favors smaller \(k\). Distinct prime bases cannot tie, by raising the bases to the cross denominators.

**CORRECT — COMPUTED.** Lines 364–377, 408 and `order.py`. I enumerated all squares \(2\le n\le2000\) with prime-power root and \(1\le k\le200\), giving 4,200 labels. Exactly 104 exceed \(\log2/144\). I checked consecutive comparisons by integer cross powers and increasing \(k\) at equality. All 102 published ranks matched. The first 100 give
\[
\begin{array}{c|rrrrrrrrrrrr}
(\ell,j)&(2,1)&(2,2)&(2,3)&(3,1)&(3,2)&(5,1)&(7,1)&(11,1)&(13,1)&(17,1)&(19,1)&(23,1)\\
\hline
K&34&8&2&24&2&12&8&4&3&1&1&1 .
\end{array}
\]
Ranks 100–102 are \((11,1,4),(5,1,13),(2,1,35)\). The comparisons at the cut reduce to \(11^{325}>5^{484}\) and \(5^{140}>2^{325}\). The 100th score clears the auxiliary threshold since \(11^{144}>2^{484}\).

## 7. What failed and what I did not check

**GAP — PROVED repair.** The remaining proof issues are local to §5, lines 274 and 285. Use \(16/77,\ 442368/2800733,\ 110592/676039\) for the three totient fractions, use \(.088\) for the quadratic strip coefficient at 9240, and correct the table-derived \(u_*\) there to \(5.238134\) rounded up. `analytic.py` should use the repaired coefficient for that row. Its printed diagnostic inequalities use nearest rounding, so the displayed `>=` and `<=` figures should be read as approximations. For example the last large-modulus row prints \(a\ge.4810\) while the parameter formula gives \(0.4809637677\ldots\). The paper uses the safe \(.4809\).

**COMPUTED.** All manifest hashes and all five output comparisons passed in a sequential, read-only replay. The attempt to lower scheduling priority produced a permission error. The interpreter continued and completed the independent block calculation. I used no parallel workers.

**OPEN / not checked.** I used GRH, LI, the Rubinstein–Sarnak limiting law, the standard zero-count and completed-function identities, the prime number theorem and Dirichlet’s theorem as inputs. I did not reprove those inputs, check Gallego’s data archive or simulation, audit the two-way numerical integrations, reconstruct version 1, or verify the historical search account. I did not compute an effective starting modulus or prime for §7, evaluate every surviving race, determine the global ranking, or settle the proposed \(0.171\) bound.
