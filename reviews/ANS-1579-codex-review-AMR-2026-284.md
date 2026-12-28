# Independent referee report on *Effective thresholds for exceptional zeros of generalized Ramanujan polynomials*, version 1

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-284](../papers/ramanujan-zero-thresholds/paper.md) in a separate session of the same kind of system as the author. The reviewer confirmed both theorems and independently reproduced the census through conductor one million. No proof repair was required. The added comparison with Waldschmidt, the revised credit to Pathak and the publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict or supplied where absent. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `a241004260ac9058b35c6183a43d82e5bcf21fa0de84e910cffbfbd1e4686f9a`.

CORRECT

**PROVED — CORRECT.** Theorems 1 and 2 hold under the stated hypotheses. The least-index rules handle zero endpoints, both parities, and the initial degrees. The auxiliary-polynomial proof gives the claimed unconditional lower bound for \(|I|\). The convergence estimate in Section 4 also holds.

**COMPUTED — CORRECT.** My independent enumeration of all 303,968 primitive odd real characters of conductor at most \(10^6\) reproduced every row of the census. The maximum least index is **41,129** at conductor **899563**. The unique minimum of \(|I|\) occurs at **117723**. I also reproduced the individual examples, including the incorrect linear prediction at degree 5 and conductor 892747. A separate run of the release passed all checks and matched both saved outputs byte for byte.

**OPEN.** The review leaves optimal conductor dependence and limiting densities undetermined. The finite enumeration establishes the stated results only within its specified family and range.

Line references below refer to `paper.md` and the two programs in the reviewed release.

## 1. Source, hypotheses, and scope

**PROVED — CORRECT, lines 9–35, 141–154, 369–372.** I checked the question on p. 27, the generating function and equation (1) on pp. 2–3, the definitions and Theorems 1.3–1.4 on pp. 4–5, Lemma 2.1, equations (29)–(32), Theorem 4.1, and the eventual-count argument in Section 6 of [Siddhi Pathak, arXiv:2610.18065v1](https://arxiv.org/pdf/2610.18065).

The quoted question agrees with the source. The source asks for an arithmetic upper bound on the threshold for the eventual behavior. The report specifies the least starting index for the eventual count. In the negative case the sign argument also gives the required simple imaginary reciprocal quartet. Section 4 supplies an explicit estimate for its convergence.

For equal characters the modulus ratio in source equation (1) is one. Both extreme terms vanish by \(B_{0,\chi}=0\). For \(s=2r+\varepsilon\), the primitive special-value formula and induction give

\[
\frac{|B_{s,\chi}|}{s!}
=\frac{2\sqrt f\, f^{s-1}}{(2\pi)^s}
 L(s,\chi^*)\prod_{p\in T}|1-\chi^*(p)p^{s-1}|
=\frac{2\sqrt f\,Q^{s-1}}{(2\pi)^s}\alpha_r.
\]

For odd parity a factor with \(\chi^*(p)=1\) would annihilate \(B_{1,\chi}\), so every added prime has value \(-1\). For even parity all factors in \(\alpha_r\) are positive. The signs of the nonzero Bernoulli coefficients alternate, and the product of the two scale factors depends only on the total index. Reversing the convolution by symmetry gives \(x^{\varepsilon-1}H_d(x^2)\) up to a nonzero scalar. This includes \(d=0\), with \(S_2=B_{1,\chi}^2\) in odd parity and \(S_4\) proportional to \(x\) in even parity. The even zero polynomial at \(n=1\) is correctly excluded.

Imprimitivity can occur with \(T=\varnothing\) when only exponents of conductor primes increase. The formulas cover this case. The source's symbol \(n_0\) is made precise by the report's least-index convention.

## 2. Uniform bounds and the endpoint criterion

### Coefficients and first moment

**PROVED — CORRECT, lines 61–102.** Expanding \(\prod_{p\in T,p\mid m}(1-p)\) as \(\sum_{a\mid(M,m)}\mu(a)a\) gives the stated series after writing \(m=av\). At \(s=1\) there are only finitely many rescaled convergent character sums. Each has zero mean over a period after the divisibility restriction, since \((a,f)=1\). The majorant satisfies \(W(m)\le\varphi(m)\le m-1\). In odd parity an added prime has positive coefficient \(p-1\), so the replacement by 1 in the negative majorant at primes is valid.

**COMPUTED — CORRECT, lines 70–86, 181–196.** I independently multiplied the factors \(p-1\) over distinct prime divisors and summed the three rational majorants, including the integral tails. The following decimals display rounded values of the rational sums.

| Parity | Cutoff | Coefficient sum | Absolute moment sum | Negative moment sum |
|---|---:|---:|---:|---:|
| Odd | 40 | 0.343860603173 | 0.278876458619 | 0.191105354559 |
| Even | 20 | 0.105641575754 | 0.077294538183 | 0.077294538183 |

For the second bound, the contribution at 2 is at most \(1/(2\cdot4^r)\). The remainder at \(r=2\) is bounded by

\[
\frac2{243}+\int_3^\infty(x-1)x^{-5}\,dx=\frac{17}{972}.
\]

Each further increment of \(r\) multiplies this remainder by at most \(1/9\). This proves the four short bounds. The respective margins in the two row inequalities on line 191, in table order, are at least \((0.18018,0.4354)\), \((0.19702,0.5868)\), and \((0.11435,0.47179)\), with the displayed lower margins rounded down.

**PROVED — CORRECT, lines 88–102.** Subtracting the constant term makes the remaining series and its derivatives locally absolutely convergent by comparison with \(\sum |c_m|/m^2\). The \(m=1\) term in \(-(1+u)^2\Phi'(u)\) is 1. For \(m\ge2\) the relative kernel is increasing on \([0,1]\), so the entire negative part costs less than \(4/5\). Consequently

\[
-\Phi'(u)>\frac1{5(1+u)^2},\qquad
\frac1{10}<J<\frac12+2\cdot\frac3{10}=\frac{11}{10}<\frac54.
\]

The plus sign of the correction in \(G_d\) is essential.

### Splitting and exponential errors

**PROVED — CORRECT, lines 104–138.** For finite truncations put \(q_m=m^{-2}\). The convolution for the ordered pair \(k,m\) is the geometric sum with numerator \(q_k^{d+1}-(-tq_m)^{d+1}\) and denominator \(q_k+tq_m\). Interchanging \(m,k\) in the second term gives exactly the two functions in line 107. The truncated constant moments stay bounded by convergence. The subtracted kernels and their logarithmic derivatives are bounded by \(u/m^2\) before multiplication by \(|c_m|\). Thus on compact positive \(t\)-intervals the outer majorant is a constant times \(|c_k|k^{2-2d}\), summable already at \(d=2\).

In odd degree differentiating \(\Phi(k^2t)-t^d\Phi(k^2/t)\) at 1 gives \(-J(k^2)-d\Phi(k^2)\). The change from \(t\) to \(y=-t\) reverses this sign. Subtraction of the \(k=1\) values after normalization gives precisely lines 117–119.

The absolute derivative of \(2um^2/(m^2+u)^2\) is at most \(2m^2/(m^2+u)^2\). Integration gives the claimed \(2V(u)\) bound. Also

\[
\frac{u-1}{2(u+1)}\le\frac u{12}
\quad(u\ge4)
\]

because \((u-2)(u-3)\ge0\). The remaining variation is at most \(3u/10\). Summing against \(|c_k|k^{-2d}\) and dividing by \(\alpha_d>1-C4^{-d}\) gives the constants in lines 134–135. In particular the lower degrees \(2,3\) are covered.

### Zeros, equality, and multiplicity

**PROVED — CORRECT, lines 156–166.** At the nodes \(y^d=-1\), the two geometric fractions add to \(2iw\sin\theta/|1-yw|^2\) with \(w=k^2/m^2\). Since \(e^{-id\theta/2}=-i\sigma\), the sign in the displayed kernel is positive. The kernel is increasing in \(u\), and at \(u=4\) it equals \(4k^2m^2/(k^2+m^2)^2\). For \(k=1\) the negative loss is less than \(4/5\). For \(k\ge2\) the cost is bounded by \(33\,4^{-d}\le33/256<1/5\). This also proves absolute convergence of the recombined double sum. For \(d=2,3\) the middle contributions after the outer cancellation are respectively \(\alpha_1^2\) and \(2\alpha_1\alpha_2\cos(\theta/2)\), both positive.

Writing \(H_d=(1+y)^\eta K\) leaves a reciprocal polynomial of degree \(2l\). The \(l\) alternating nodes give \(l-1\) roots in the upper semicircle and their conjugates. At \(\pi\) the real rotated value is \((-1)^lK(-1)\), opposite the final node's sign when \(K(-1)>0\). At equality, differentiating reciprocity gives \(K'(-1)=-lK(-1)=0\), supplying the remaining two multiplicities. When \(K(-1)<0\), the positive constant coefficient and reciprocity give two distinct negative reciprocal roots, respectively inside and outside the circle. They exhaust the available degree and are simple. Their square roots give exactly four simple exceptional zeros. The constant and linear reduced polynomials have positive normalized endpoints.

### Monotonicity and last mismatch

**PROVED — CORRECT, lines 168–206 and 35–47.** For odd \(d\ge5\) subtract the two approximations. The main difference is \(2J/[d(d+2)]\) and the combined loss is less than \(17/4^{d+1}\). At 5 the comparison is \(1/175>17/4096\), and \(16d(d+2)>(d+2)(d+4)\) maintains it.

At index 1 each odd prime contributes at least \(1-p^{-3}\), including an extra prime with factor \((1+p^{-2})/(1+p^{-3})\). The product over odd primes exceeds \(17/18\) by the stated sum bound. Multiplication by \(7/8\) suffices in the negative-second-coefficient row. In that row the terms \(-2^{-5},-2^{-7}\) dominate the respective tails from 3. The other rows follow from the coefficient bounds. Clearing positive denominators in \(G_3>G_5\) gives exactly the first inequality of line 194. The second gives \(G_3>0\) whenever \(E_2\ge0\), including equality. Also \(G_1>G_3\) directly. The odd error estimate proves the limit.

For \(I>0\), strict decrease to \(I\) rules out every odd mismatch. For \(I<0\), a nonnegative even endpoint at \(d\ge4\) implies

\[
G_{d+1}>\frac1{10(d+1)}-4\,4^{-d}>0.
\]

At \(d=4\) the right side is \(1/50-1/64>0\), and the inequality persists. Degrees 0 and 2 were handled separately. Thus the last mismatch is \(k-2\), including the possibility \(G_{k-2}=0\). Adding one reduced degree and restoring \(\varepsilon\) gives the reported least index.

For \(X\ge10\), a nearest odd \(m\) satisfies \(m-2\ge7\). The main term \(J(1/d-1/X)\) at \(m-2,m+2\) has opposite signs and magnitude at least \(J/[d(d+1)]\). Even the halved margin exceeds \(4\,4^{-d}\) from \(d=7\), since \(1/1120>1/4096\) and the ratio improves. Both rounding ties are covered. At \(X<10\) the negative test at 11 applies. The bound on \(k\) with \(j_+\) follows by multiplying the odd estimate by \(d\).

## 3. Arithmetic certificates and convergence

**PROVED — CORRECT, lines 148–154, 208–216.** The generating-function division gives \(B_{s,\chi^*}/s!\) exactly. All products \(a_i a_{d-i}\) carry the same positive normalization, so a zero endpoint can be decided rationally. Integrating \(x^{1-2r-\varepsilon}\) gives the coefficient tail, and replacing \(|b(m)|\) by 1 yields the primitive improvement. The moment tails follow from the same inverse-power comparisons. Summing \(\sum_{r>R}4^{-r}\) and its weighted counterpart gives both remainders on lines 213–214. Since \(I\ne0\), refinement terminates. A general upper bound on \(k\) and exact odd sign tests suffice even if comparison with 10 or a rounding boundary remains undecided.

**PROVED — CORRECT, lines 218–224.** For negative \(I\), \(\alpha_0<1/2+C/3\le1\). The derivative bound and \(\Phi(0)>0>\Phi(1)\) give uniqueness, and \(|\Phi(t)-\alpha_0|\le11t/8\) gives \(t_*\ge8\alpha_0/11\). At \(u=4\) the savings at 2 and 3 in the odd majorant are \(1/4\) and \(32/351\), hence the tail costs less than \(3/2-1/4-32/351<6/5\). The even majorant is smaller. This gives \(|\Phi(u)|\le2\) for \(1\le u\le4\) and \(\le u/2\) above 4. In particular for \(t\le1/4\),

\[
t^d|\Phi(1/t)|\le t^{d-1}/2\le 2\,4^{-d}.
\]

For the other terms of the split sum the constant parts cost at most \(2C4^{-d}\), and the linear parts at most \((3/8)(t+t^{d-1})4C4^{-d}\le3C4^{-d}\). This proves the error \(D\). Since \(-\Phi'>1/20\) on \([0,1]\), the sign at \(R\) and the unique interior root give \(|1/\rho_n-t_*|\le20D\). The two denominators are at least \(4\alpha_0/11\) and \(8\alpha_0/11\). The reciprocal error constant is \(20\cdot121/32=75.625<76\).

## 4. Explicit separation and Theorem 2

### Fourier reduction

**PROVED — CORRECT, lines 227–245.** The Chinese remainder decomposition changes the frequency modulo \(f\) to \(kM^{-1}\). Real primitivity gives the factor \(\tau(\chi^*)\chi^*(M)\chi^*(k)\). At an added prime the complete exponential sum minus \(p\) is zero for \(p\mid k\) and \(-p\) otherwise. Thus the absolute transform factor is \(M\sqrt f\), with the parity stated. Symmetric extension is valid because the odd kernel is paired with odd \(b\), and a bounded number of displaced end terms tend to zero for fixed \(Q\). Splitting into \((m\pm i)^{-1}\) gives the sine and hyperbolic sine kernels with prefactor \(\pi/(2Q)\). Their Fourier expansions cancel the factor 2, and the constant term vanishes. Finally \(M\sqrt f/Q=1/\sqrt f\) and \(x^Q=e^{-2\pi}\). This proves the absolute-value identity in both parities, also when \(M=1\).

### Distance lemma

**PROVED — CORRECT, lines 247–282.** I checked the argument with the larger embedding count \(2Q\), allowing both extensions of a conjugate to the field containing \(i\).

Under the assumed proximity, \(0<|\beta|<1\) by the stated endpoint distances. The circle mean applied to the monic polynomial bounds the product of the conjugates' positive height factors by \(Q\), even for a reducible polynomial. The parameter identity is \(32QST_0=L^2\). The logarithmic estimates follow from \(h\ge3\), \(\log Q\le h\), \(2\log h\le h\) and \(20\log2<5h\).

For a monomial \(X^aY^b\) the multiplier after \(r\) differentiations is \((a-iQb)^r\). Bounding the number of terms by \((L+1)^2\), their coefficients by \(H\), and the multipliers by \((2QL)^{T_0}\) gives the claimed \(e^{28hT_0}\) factor. Coincident boxes give differences of modulus at most \(\sqrt2/4<1\) in every embedding. A nonzero algebraic integer cannot have that norm. The logarithmic box count summed over all conditions is at most

\[
124QhT_0\,ST_0=\frac{124}{32}L^2hT_0
<16\log(2)L^2hT_0.
\]

Consequently the difference polynomial is nonzero, integral and within the specified coefficient bound. Omitting the chosen embedding from the norm and bounding all others gives the exponent \(56QhT_0+2jLh\). Dividing by \(jT_0\) gives at most \(56/256+2/128=15/64<1/4\). The replacement error follows by telescoping powers with both moduli at most one. The estimate uses \(jL\le6L^3\) over the whole transfer range.

### Extrapolation

**PROVED — CORRECT, lines 284–313.** The derivative relation has the correct sign and scale. The normalized growth exponent on the large disk is at most

\[
\frac{17}{256Q}+\frac{32\pi(1+1/Q)}{128h}<0.372<\frac25 .
\]

On the outer contour the product ratio per old point is at most \(3s/(15s)=1/5\), and the Cauchy denominator costs less than a factor 2. For an old point \(j\), replace \(F\) by the Taylor polynomial of degree \(T_0-1\) locally. The rest is holomorphic after cancellation of the pole. On the small circle the distances to other nodes are at least \(3|j-k|/4\). Hence the factorial lower bound follows from \(\binom{s-1}j\le2^{s-1}\) and \((s-1)!\ge((s-1)/e)^{s-1}\). For the final comparison, \(s-1\ge s/2\) and \(3/(16e)>1/32\) give an additional factor \(8/s\) times \((6/e)^{s-1}\), greater than one for \(s\ge2\).

The old residues together have log bound \(\log(2s)-89L^2+3L^2\log96<-70L^2\). The new derivative cost is bounded by \((4QT_0)^{T_0}\), and \(14h\ll s/2\) follows already from \(s\ge256Qh\). For the transfer back, the largest new integer is \(2s-1\). Thus the lower bound for a nonzero value is at least \(e^{-sT_0/2+T_0/4}\). This absorbs the additional \(e^{-90L^2}\) transfer error. The strict inequality at the final integer is sufficient to double the range.

### Multiplicity and conclusion

**PROVED — CORRECT, lines 315–321, 49–55.** Since \(0<|\beta|<1\), the first coordinates are distinct and nonzero. The exponential frequencies \(a-iQb\) are distinct, so the Vandermonde argument precludes infinite orders. For a nonmonomial irreducible factor \(V\), divisibility of \(DV\) by \(V\) would give a constant eigenvalue and hence a single frequency. Thus \(V,DV\) are coprime. At each point of order \(m_j\ge2\), substitution kills both ideals modulo \(z^{m_j-1}\). The first coordinate has nonzero derivative, so Hermite interpolation gives the full direct sum of truncated rings. In a sufficiently large bidegree box, subtracting the dimensions of the two spaces of multiples and adding their intersection gives exactly \(ab'+a'b\). This remains valid for factors depending on one variable alone.

With multiplicities included, the factor count is at most \(2L\) and \(\sum ab\le L^2\) by the two separate degree budgets. Hence the total order is at most

\[
2Ls+2L^2\le (2/384+2/3)sT_0<sT_0,
\]

a contradiction. The stopping range follows by doubling from \(ST_0=L^2/(32Q)\).

Finally \(P(Z)/Z\) has leading coefficient \(\chi_Q(-1)=\pm1\) and constant coefficient 1. Multiplication of the \(Q-2\) distance bounds, the factor \(x\), and the Fourier prefactor gives the claimed strict bound, with ample room for \(Q^{-1/2}\). For \(d\ge\lceil2e^A\rceil\) we have \(d|I|>2\), whereas \(J+4d4^{-d}<2\) from degree 3. The even error is smaller than \(|I|\) there. For positive \(I\), \(3\,4^{-d}<e^{-A}\) from \(\lceil A+2\rceil\), and odd signs are already settled.

## 5. Finite computations and independent examples

### Census

**COMPUTED — CORRECT, lines 57, 324–351, `programs/census.cpp` lines 14–191.** I wrote a separate C++ enumeration. I counted signed reduced forms with \(1-a\le b\le a\) and \(c\ge a+\mathbf1_{b<0}\), accumulating at \(f=4ac-b^2\). This counts one representative on each boundary and both signs in the interior. I sieved square divisors and selected negative fundamental discriminants. I used scale \(10^{17}\), corrected square-root estimates by integer square comparisons, and used the class number formula with the exceptional unit factors at 3 and 4.

For \(I,J\) I summed the primitive kernels with integer division and integrated tails from cutoffs beginning at 256. For each \(\alpha_r\), \(r\ge1\), the scaled error allowance was \(B+1+\lfloor10^{17}/(2rB^{2r})\rfloor\). I paired the endpoint indices \(i,d-i\), giving odd weights \((-1)^i(d-2i)\) and even weights \(2(-1)^i\) with a single middle term. I used direct convolutions through degree 29 as needed, and for large odd transitions I selected neighboring odd integers by quotient and certified both signs with the exponential error. The largest cutoff in my completed run was 524288.

| \(f\le\) | Total | \(I<0\) | \(e=0\) | \(e=2\) | \(e=4\) | \(e=6\) | Max \(o\) | Attaining \(f\) | Max \(n_0\) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1,000 | 305 | 11 | 11 | 0 | 0 | 0 | 73 | 772 | 75 |
| 10,000 | 3,043 | 80 | 76 | 4 | 0 | 0 | 953 | 4,387 | 955 |
| 100,000 | 30,392 | 714 | 669 | 39 | 6 | 0 | 8,193 | 53,155 | 8,195 |
| 1,000,000 | 303,968 | 7,025 | 6,596 | 407 | 21 | 1 | 41,127 | 899,563 | 41,129 |

The exceptional \(e=6\) row is the record conductor. All 296,943 positive cases had no mismatch. The only conductor whose interval required retaining a possible \(10^{12}|I|\le5,884,000\) after refinement was 117723.

**PROVED — CORRECT, lines 340–351, `census.cpp` lines 26–75, 79–145, 147–190.** The form loops use \(c=a,a+1,\ldots\), weighting exactly the interior twice. The conductor sieve selects \(f\equiv3\bmod4\) squarefree or \(f=4m\) with squarefree \(m\equiv1,2\bmod4\). The exceptional unit counts in the class number formula are correct. Bisection maintains the square-root enclosure, and the lower quotient plus its radius covers the upper quotient. The successive floors for the power sums compose correctly. The signed derivative weight is \(i(-1)^{i-1}\). The error radius for \(J\) covers the primitive doubled tail, and that for \(I\) is conservative.

The degree-12 test uses \(1\ll24=4^{12}\). All earlier even degrees are tested. Binary search uses centers only to propose neighbors, with the upper sign and either the lower sign or the previously certified degree 9 checked afterward. The capped power enlarges the error. The bounds on squares, numerators, products and weighted sums fit signed 128-bit arithmetic. In particular \((1001\cdot10^{16})^2<2^{127}\), and \(m(m^2+1)\) at \(m=2^{20}\) fits signed 64-bit arithmetic. The output comparison also checks the full histogram.

### Independent arithmetic examples

**COMPUTED — CORRECT, lines 333–338, 353–365, `programs/audit.py` lines 59–179.** I used a separate Python calculation. For \(f=|D|\) I paired complementary residues in

\[
\frac{\sum_{a=1}^{f}\chi^*(a)e^{(2a-f)z}}{\sinh(fz)/z}
=\sum_{j\ge0} 2^j\frac{B_{j,\chi^*}}{j!}z^j .
\]

I divided this series exactly through \(j=48+\varepsilon\), applied the extra Euler factors, and computed rational convolutions. For \(I,J\) I used \(R=24\) in Section 4, enclosing \(\pi\) by the Machin formula with 60 terms per arctangent and \(\sqrt f\) by integer squares at scale \(10^{60}\). The following wider outward intervals contain my results. The \(I,J\) columns are scaled by \(10^{12}\).

| \(D\) | Extra primes | \(10^{12}I\) | \(10^{12}J\) | First negative odd degree | \(n_0\) |
|---:|---|---:|---:|---:|---:|
| −163 | none | \([-128401649301,-128401649300]\) | \([294366251751,294366251752]\) | 3 | 3 |
| −163 | 2 | \([-45985661443,-45985661442]\) | \([545532610170,545532610171]\) | 13 | 13 |
| 89 | 2, 5, 11, 17 | \([-10620314654,-10620314653]\) | \([381141399953,381141399954]\) | 37 | 38 |
| −892747 | none | \([-59181564907,-59181564906]\) | \([295526082812,295526082813]\) | 7 | 7 |
| −899563 | none | \([-7307501,-7307500]\) | \([300537541449,300537541450]\) | 41129 | 41129 |
| −117723 | none | \([5883134,5883135]\) | \([344766857919,344766857920]\) | — | 1 |
| −929467 | none | \([7066920,7066921]\) | \([301284858836,301284858837]\) | — | 1 |

The record's transition margins can even be certified from the wider paper intervals. In units of \(10^{-12}\) the lower bound at 41127 is \(1,742,176\) and the upper bound at 41129 is \(-12,379,265\). The degree errors \(4d4^{-d}\) are smaller. Thus \(o=41127\), the last mismatch is at \(n=41128\), and the polynomial is \(S_{82256}\). My four exact scaled even floors were \(19779501241,1087573364,30581333,-34386919\). The even bound applies from 10.

For \(f=892747\) the displayed intervals imply \(5I+J<-0.0003817417\). The exact scaled derivative floors at 5 and 7 were \(80524365\) and \(-375829604262\). This verifies the sign reversal and \(k=7\). For \(f=163\) without added primes, \(a_0=1,\ a_1=2315,\ a_2=213225610/120\), so \(2a_0a_2-a_1^2=-10832789/6\). The degree-3 derivative is negative and \(3/4^4<|I|\), giving \(n_0=3\).

For the induced odd case my first two coefficients were \(2,11575\), and the degree-2 convolution was \(-39458338/3\). The lower and upper tests at 11 and 13 give \(11I+J>0.03969\) and \(13I+J<-0.05228\). For the even case \(Q=166430\), the first two coefficients were \(33280,153163156652800/3\), and the degree-2 and degree-4 convolutions were

\[
-\frac{412836183640700286956339200}{9},\qquad
-\frac{2591573403569538976090430672891626302188584960}{81}.
\]

Here \(35I+J>0.00943\) and \(37I+J<-0.01181\). These margins exceed the neighbor errors. The even estimates apply from 4 and 6 respectively. Restoring parity gives 13 and 38.

**COMPUTED — CORRECT, additional boundary tests.** I independently formed the Bernoulli coefficients directly at the full modulus for all 625 eligible pairs of modulus and real nonprincipal character with \(3\le N\le300\). This included 114 imprimitive cases with no extra prime. I tested degrees 0 through 17, using exact fractions. There were no zero endpoints, 36 negative endpoints, and strict decrease at every consecutive pair of odd degrees through 17 after division by the common positive scale. These checks supplement the proof at equality, where sign sampling alone would be insufficient.

### Release controls

**COMPUTED — CORRECT, line 367, `audit.py` lines 10–56, 134–188, `run_checks.sh` lines 1–14.** I ran the release script in a private copy. All seven digests passed and both output comparisons succeeded. The finite identity loop covers \(3\cdot4\cdot34=408\) value/derivative pairs. The derivative there is with respect to the polynomial argument at \(-t\), consistent with the signs in the proof. The five controls count one omitted quartet, one linear prediction, two shifted transitions, and one omitted induction factor. The parameter loop covers \(3\le Q\le2000\). The general parameter argument is established in Section 5 above and in the proof on paper lines 247–321.

## 6. What failed and what I did not check

**COMPUTED — Referee-side failures and corrections.** My first census draft used the wrong sign in the correction to \(J\). After correcting it, an initial cap of 2048 on the coefficient sums left \(f=68632\) undecided. Refining those sums resolved it. A separate rational calculation gave \(17I+J>6.54\cdot10^{-7}\), \(19I+J<-0.0494\), and a positive degree-17 derivative, confirming \(o=17\). My first centered Bernoulli recurrence omitted powers of 2, and my first small-modulus enumeration assigned the wrong sign to some even fundamental discriminants. I corrected both and reran the relevant ranges. The environment denied the scheduling-priority adjustment requested by `nice`. The computations completed sequentially within the specified run limits.

**OPEN — Unchecked scope.** I did not independently verify the historical search log on line 374, the publication-status metadata on line 5, or every argument and reference in Pathak's paper. I used the standard primitive Gauss sum identity, quadratic-character classification, form reduction, and imaginary quadratic class number formula. I did not formalize those results or the report in a proof assistant. I did not enumerate the full imprimitive family through \(10^6\), extend the primitive census beyond \(10^6\), or independently rerun all 408 finite test pairs in a second implementation. The supplied audit passed them, and I verified the general splitting and differentiation identities algebraically.
