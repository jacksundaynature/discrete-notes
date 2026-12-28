# Independent referee report on *Taylor signs of extremizers for Bernstein–Nikolskii inequalities*

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-319](../papers/taylor-signs/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer confirmed the degree-two counterexample at the inclusive endpoint, the parity results and the uniform endpoint arguments. The reviewer ran both programs separately and performed independent exact checks. The overlap reviewer also checked the counterexample and the parity arguments. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The local link to the referee program is reduced to its visible text. The heading is placed above the verdict. The verdict and line numbers refer to the draft reviewed. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `e5eebc3afa420fb50c8f04a88ef0bbd8d454f74eb1689342e30e2762505661a8`.

CORRECT

**PROVED — CORRECT overall.** The degree-two counterexample works at the stated inclusive endpoint and excludes **every** centered extremizer after phase normalization. The positive results with prescribed parity, the proof of automatic parity for \(1\le p<\infty\), and the uniform endpoint arguments are correct. I found no mathematical gap requiring repair.

**COMPUTED — CORRECT.** Both supplied programs reproduced their saved outputs. Independent exact-arithmetic checks also passed. The universal claims follow from the proofs.

**OPEN — Scope of this report.** The unrestricted entire-function case for \(0<p<1,\ r\ge1\) and the weaker lower-order estimates discussed after (29) remain undecided by the counterexample.

Line numbers below refer to `paper.md` in the reviewed release.

## 1. Source, normalization and quantifiers — PROVED, CORRECT

**Lines 9, 13–30, 224, 226–227.** I checked the definitions, the normalization following (29), the reflection discussion in §4.4, and §7, Problem 8. The survey asks about the signs of the **nonzero** Taylor coefficients, with no upper cutoff on their orders. It identifies the extremizers by unit \(p\)-norm and positive \(r\)-th derivative at zero. The spaces allow complex values, and the trigonometric degree is at most \(n\). The reflection reduction in §4.4 carries the restriction \(p\ge1\). [Gorbachev, survey v1, §§1–2, 4.4–4.6 and 7](https://arxiv.org/html/2609.32072v1)

The 2019 article's Proposition 1 asserts attainment with the prescribed parity throughout its parameter range. Its conjecture on p. 148 explicitly mentions alternation at least through order \(r\). Theorem 1 of the reviewed paper rules out the parity assertion for the full trigonometric problem in its stated range. Its three offending coefficients occur above \(r\), so they settle the full-sequence question while leaving that weaker target undecided. [Gorbachev and Martyanov, 2019, pp. 146 and 148](https://www.mathnet.ru/php/getFT.phtml?jrnid=cheb&option_lang=eng&paperid=804&what=fullt)

For completeness, translation preserves the denominator and the space. Taking the supremum over translates of the derivative evaluation gives the derivative supremum norm, even when a maximum is approached only in a limit. For finite \(p\), rotate the phase so that \(f^{(r)}(0)>0\). The entire real-part projection is \((f(z)+\overline{f(\bar z)})/2\), with the corresponding operation on trigonometric polynomials. It preserves the derivative and strictly decreases the integral if the imaginary part is nonzero anywhere on the real axis, by continuity. Thus the real centered analysis covers every phase-normalized finite-\(p\) extremizer. Changing the circular measure to probability measure multiplies all ratios by the same factor.

## 2. Theorem 1 and the abstract — PROVED, CORRECT

### General coefficient bound and constant even part, lines 34–68

Use circular probability measure and write
\[
T=c+\sum_{j=1}^2(a_j\cos jx+b_j\sin jx),\qquad
D=b_1+2^r b_2,\quad B=2^{r+1},\quad K=B+4\sqrt2 .
\]
For odd \(r\), orient \(T\) so \(D=(-1)^{(r-1)/2}T^{(r)}(0)>0\). Reversing the overall sign preserves the alternation question.

For \(Q(z)=z^2T(x)\), \(z=e^{ix}\), let \(d\) be its actual leading coefficient. The circle mean of \(\log|z-\rho|\) is \(\log^+|\rho|\), by the logarithmic series inside the disk and factoring out \(\rho\) outside. At modulus one, radial passage follows by domination using \(|1-se^{ix}|^2\ge1-\cos x\) for \(1/2\le s\le1\) and the integrability of \(\log|x|\) near zero. Thus
\[
M=\exp\int\log|T|\,d\mu
=|d|\prod_j\max(1,|\rho_j|)\le\|T\|_p
\]
by Jensen applied to \(|T|^p\). Each elementary-symmetric summand contributing to \([z^3]Q\) has modulus at most \(M\). There are at most four, including when the degree drops. Since \([z^3]Q=(a_1-ib_1)/2\), this gives \(|b_1|\le8M\).

Suppose \(a_1=a_2=0\). If \(b_2=0\), then \(D\le8M<KM\) since \(B\ge4\). Otherwise the leading and constant coefficients of \(Q\) are \(b_2/(2i)\) and \(-b_2/(2i)\). The root product is \(-1\), and the root sum is real and equals \(-b_1/b_2\). Write \(\rho_j=s_j u_j\), \(|u_j|=1\), and \(h=|b_2|/(2M)\). Then
\[
\prod u_j=-1,\qquad
\prod_{s_j>1}s_j=\prod_{s_j<1}s_j^{-1}=1/h .
\]
Reality gives reciprocal-conjugate symmetry, including multiplicities. Averaging the two expressions for the root sum and taking real parts yields
\[
\frac{|b_1|}{2M}
\le h\left|\Re\sum u_j\right|+
\frac h2\sum(s_j+s_j^{-1}-2).
\]
If the first pair of arguments sums to \(2\theta\), the other sums to \(\pi-2\theta\) modulo \(2\pi\). The real parts of the two pair sums have magnitudes at most \(2|\cos\theta|\) and \(2|\sin\theta|\). Their sum is at most \(2\sqrt2\).

For \(v=\max(s,s^{-1})\), one has \(s+s^{-1}-2\le v-1\). In each group above or below one, \(\sum(v_j-1)\le\prod v_j-1\) by expanding the product. Unit radii contribute zero. The error is therefore at most \(2(1-h)\), including \(h=1\). This gives \(|b_1|\le4\sqrt2 M\), and \(|b_2|\le2M\) gives \(D\le KM\). The argument permits every constant \(c\).

### Strict separation including the endpoint, lines 70–91

Put \(U=|1+e^{ix}|^4=6+8\cos x+2\cos2x\), \(\delta=1/B\), \(x_*=\pi/4+\delta\). For odd \(r\) the two harmonic contributions have the same sign there. Hence
\[
|U^{(r)}(x_*)|-K
\ge4\sqrt2(\delta-\delta^2)-2B\delta^2
=\frac{4\sqrt2(1-1/B)-2}{B}>\frac2B .
\]
The last comparison is weakest at \(B=4\), where \(3\sqrt2>4\). The trigonometric bounds follow from \(\cos t\ge1-t^2/2\) and integration of \(\cos t\ge1-t\) on this interval.

For \(Y=\log U\), the circle mean is zero by the root formula. Folding the circle gives \(Y=4\log(2\sin(\pi t/2))\) in distribution for uniform \(0<t<1\). Since \(\log t\le\log(2\sin(\pi t/2))\le1\), we have \(Y\le4\) and \(E Y^2\le16(1+2)=48\). The exponential remainder is bounded above by \(p^2Y^2 e^{4p}/2\) even for arbitrarily negative \(Y\). Therefore
\[
E U^p\le1+32p^2,\qquad
\|U\|_p\le e^{32p}\le(1-32p)^{-1}.
\]
Here \(4p\le1/4\) gives \(24e^{4p}\le32\). At the largest allowed \(p\), the loss is still strictly below the gain:
\[
32p(K+2/B)<\frac{3}{2B}<\frac2B ,
\]
using \(K+2/B<3B\) for \(B\ge4\). The translated trial thus has ratio strictly greater than \(K\).

### Every extremizer and the three coefficients, lines 93–99

Continuity and compactness on the coefficient sphere give attainment, since a nonzero polynomial has positive \(p\)-size. Every oriented centered extremizer satisfies \(D>K\|T\|_p\ge KM\). The general \(b_1\) bound forces \(b_2>0\) because \(K>8\). The constant-even-part bound forces at least one cosine coefficient to be nonzero.

Translation makes zero a peak of the absolute \(r\)-th derivative, whose value there is nonzero. Hence \(T^{(r+1)}(0)=0\), giving \(a_1=-Ba_2\) and \(a_2\ne0\). For \(j=1,2\),
\[
T^{(r+2j)}(0)=(-1)^{(r-1)/2+j}(b_1+2^{r+2j}b_2),
\qquad b_1+2^{r+2j}b_2>D>0 .
\]
The intervening derivative equals \((-1)^{(r+3)/2}3Ba_2\ne0\). Three successive nonzero coefficients in an alternating sequence must have equal outer signs. These have opposite outer signs.

In particular, at \(n=2,r=1,p=1/1024\), the derivatives of orders \(3,4,5\) in this orientation are
\[
-(b_1+8b_2),\quad 12a_2,\quad b_1+32b_2 .
\]
This proves failure for every choice of centered extremizer without needing its explicit coefficients. The odd projection keeps \(D\) and has ratio at most \(K\), so its quasi-norm strictly increases. The abstract's quantifier and bound agree with the proof.

## 3. Theorem 2 — PROVED, CORRECT

### Factorization and the variation test, lines 103–143

Write \(r=2s+\eta\), \(\eta\in\{0,1\}\). On the circle the cosine and sine multiple-angle formulas give \(f=wP(t)\) with \(w=(\sin x)^\eta,\ t=1-\cos x,\ \deg P\le n-\eta\). On the line \(f(z)=z^\eta P(z^2)\) by parity. On \(|t|=R\), the type estimate bounds \(P\) by \(C_\epsilon R^{-\eta/2}e^{(1+\epsilon)\sqrt R}\) for large \(R\). Its order is at most \(1/2\), so Hadamard's theorem gives a genus-zero product with constant exponential factor and summable reciprocal root moduli. This is the required hypothesis for regrouping. [Hadamard factorization, Theorem 3.16](https://people.math.harvard.edu/~ctm/home/text/class/harvard/101/22/html/www/math213a/home/course/course.pdf#page=93)

Let \(J(g)=[x^r]g\) and orient \(J(f)>0\). If \(H/f\) is bounded positive almost everywhere, small positive \(\epsilon\) gives \(|f-\epsilon H|<|f|\) almost everywhere. Optimality forces \(J(H)>0\), since \(J(H)\le0\) would preserve or increase the numerator. At \(p=1\), integrable \(H\) with positive ratio suffices because the difference quotients of the absolute value are bounded by \(|H|\) and the integral derivative is \(-\|H\|_1<0\).

Negative roots and nonreal conjugate pairs give factors positive for \(t\ge0\). A finite selection \(Q\) of degree at least \(s+1\) would make \(t^{s+1}f/Q\) admissible with bounded positive ratio and zero \(J\). Indeed the degree fits on the circle, the zeros cancel on the line, and the rational multiplier is bounded at real infinity and preserves exponential type. Thus the total unwanted degree is at most \(s\).

If positive unwanted degree remains, remove all of it to obtain \(H=f/Q\). Both \(H\) and \(tH\) satisfy the test. Yet at \(iy\), after removing \(Ci^\eta(-1)^q\), the expansion of \(H\) is
\[
v^\eta u^q\prod_{a>0}(1+u/a),
\quad (u,v)=(\cosh y-1,\sinh y)\ \text{or}\ (y^2,y).
\]
All coefficients are nonnegative, including in the locally uniform product limit. Multiplication by \(t\) inserts \(-u\), so the two order-\(r\) coefficients have product at most zero. This contradicts strict positivity and leaves only positive roots and a possible factor \(t^q\).

### The zero at the origin, lines 145–177

For \(q\ge1\) replace \(t^q\) by \((t-h^2)^q\). Cancellation preserves admissibility, and the imaginary-axis factor \((u+h^2)^q\) dominates \(u^q\) coefficientwise. The absolute numerator cannot decrease.

Near zero, \(v=\sqrt t\) on the positive side has a smooth positive Jacobian, and \(w/v^\eta\) has a nonzero limit. The remaining product is nonzero there. With \(\alpha=pq,\ \beta=2\alpha+\eta p\), the local change up to a positive factor is
\[
\int_0^d W(v)v^{\eta p}
\bigl(|v^2-h^2|^\alpha-v^{2\alpha}\bigr)\,dv
\]
with \(W\) bounded above and bounded away from zero. Outside this neighborhood \(t\) is bounded away from zero on the real domain, so the change there is nonpositive.

The positive contribution is \(O(h^{1+\beta})\) by scaling below \(h/\sqrt2\). For \(2h<v<d\), the negative magnitude is bounded above and below by positive constants times \(h^2v^{\beta-2}\), since the derivative of \((1-z)^\alpha\) has magnitude bounded above and away from zero on \([0,1/4]\). The resulting negative integral dominates for \(\beta>1\) by order \(h^2\), and for \(\beta=1\) by order \(h^2\log(d/(2h))\).

For \(\beta<1\), scaling \(v=hu\) gives the normalized limit in lines 156–160 by dominated convergence, with bounded local integrand and integrable tail \(O(u^{\beta-2})\). Write \(F(u)=|u^2-1|^\alpha-u^{2\alpha}\). Without the weight, AM–GM bounds \(F\) above by
\[
\tfrac12(|u-1|^{2\alpha}+|u+1|^{2\alpha})-u^{2\alpha}
\]
with a strictly positive integrated gap on a fixed subinterval. The upper bound integrates to
\[
\frac{(R-1)^{2\alpha+1}+(R+1)^{2\alpha+1}-2R^{2\alpha+1}}
{2(2\alpha+1)}=O(R^{2\alpha-1})\to0
\]
because \(2\alpha\le\beta<1\). Thus \(\int F<0\). For \(c=1/\sqrt2\), the pointwise inequality \(u^{\eta p}F(u)\le c^{\eta p}F(u)\) follows from the single sign change. The weighted limit is strictly negative too. This excludes \(q\ge1\) for every finite positive \(p\).

On the line, finitely many remaining roots would make \(f\) a nonzero polynomial in \(L^p(\mathbb R)\), which is impossible. Infinitely many positive factors supply every even power in the product at \(iy\). On the circle \(\sinh y\) or a factor \(1+(\cosh y-1)/a\) supplies all required powers for a nonconstant function. Since \(i^{\eta+2j}=i^\eta(-1)^j\), orientation at \(j=s\) gives exactly \((-1)^{j-s}f^{(\eta+2j)}(0)>0\). A constant has just one nonzero coefficient.

## 4. Theorem 3 — PROVED, CORRECT

**Lines 181–187.** Normalize \(D_rf>0\) and decompose \(f=A+B_0\) as in line 183. Reflection with sign \((-1)^r\) preserves the functional and norm. Averaging therefore gives equality in the contraction estimate. Strict convexity gives \(B_0=0\) for \(p>1\). For \(p=1\), the real pointwise average of \(|A+B_0|\) and \(|A-B_0|\) is \(\max(|A|,|B_0|)\). Equality of integrals and continuity imply \(|B_0|\le|A|\) everywhere.

On the circle, if \(A\) had degree below \(n\), the tests \(A,tA\) would have incompatible coefficient signs by the imaginary-axis argument. A root \(a\ge2\) similarly admits \(A/(1-t/a)\) and its multiple by \(t\). At \(a=2\) the ratio can diverge at \(\pi\), but the canceled variations are trigonometric polynomials and the \(L^1\) test applies. Thus all polynomial roots in \(t\) lie in \((0,2)\). Full degree supplies \(2(n-\eta)\) circle zeros with multiplicity, and \(\sin x\) supplies two more for \(\eta=1\). Domination along the circle forces at least matching vanishing orders of \(z^n B_0\) at every such zero. The degree bound \(2n\) forces proportionality, and opposite parity gives zero. The degree-zero constant case also follows immediately from parity.

On the line, domination and opposite parity imply that \(B_0\), if nonzero, vanishes to strictly higher order than \(A\) at zero. Thus \(H=B_0/z\) is entire, has the required parity and type, and belongs to \(L^1\) by removability near zero and the bound at infinity. The ratio \(H/A\) extends across all real zeros, is bounded there and tends to zero at infinity. For small real \(u\), \(1+uH/A>0\) on the real line, so \(A+uH\) preserves the real zero multiset and has affine \(L^1\) norm. With \(C\) the sharp constant, \(C\|A+uH\|_1-D_r(A+uH)\) is affine, nonnegative on a two-sided interval and zero at its midpoint. It vanishes throughout. Theorem 2's factorization now excludes additional nonreal zeros for these extremizers. The common zeros and parity determine the genus-zero product in \(z^2\) up to a constant. Hence \(H/A\) is constant and its decay forces zero. This proves the \(p=1\) assertion in both spaces.

## 5. Uniform endpoint — PROVED, CORRECT

**Lines 191–201.** For real-line norm at most one and type at most one, the upper-quadrant bounds on \(f(z)e^{i(1+\epsilon)z}\) follow on the imaginary ray from the type estimate and on the real rays from the norm. Quadrant Phragmén–Lindelöf applies since the growth order is at most one. Dividing the bounded function by \(1-i\delta z\) gives modulus at most one on the diameter and \(O(1/R)\) on the upper semicircle of radius \(R\), since \(|1-i\delta z|^2\ge\delta^2 R^2\) there. Taking limits and reflecting gives \(|f(x+iy)|\le e^{|y|}\).

On the stated squares the quotient \(f/\cos z\) is uniformly bounded, so the contour integral with the additional \(z^{-2}\) is \(O(1/m)\). At zero the residue is \(f'(0)\), and at \(t_k=\pi(k+1/2)\) it is \((-1)^{k+1}f(t_k)/t_k^2\). This gives the asserted absolutely convergent formula. Testing with sine normalizes the positive weights. Equality for a real function with \(f'(0)=1\) forces every sample to equal \((-1)^k\), hence every sample derivative vanishes. The quotient \((f-\sin z)/\cos^2z\) has removable singularities, is uniformly bounded on the square boundaries by the same growth estimates and tends to zero on the positive imaginary axis. The maximum principle and Liouville give \(f=\sin\).

Translation and iteration give the bound at order \(r\). Equality at zero forces the derivative of order \(r-1\) to attain the first-derivative equality case with norm one. Integrating leaves a polynomial, boundedness reduces it to a constant, and the sinusoid already reaches both \(1\) and \(-1\), forcing that constant to vanish. Scaling \(T(z/n)\) proves the circular result for \(n\ge1\). Centering then gives alternation.

**Lines 203–209.** For \(0\le t=1-\cos x\le2\), \(G=1-(t+t^2)/4\) decreases from \(1\) to \(-1/2\). Substituting \(t=x^2/2-x^4/24+O(x^6)\) gives \(G=1-x^2/8-5x^4/96+O(x^6)\). The scaled function \(G(x/2)\) has type at most one and the same coefficient signs. Both attain the order-zero bound at zero and have consecutive negative nonzero coefficients. Cosine supplies the alternating choice.

## 6. Quartic example — PROVED, CORRECT

**Line 213.** Let \(S=\sin x,\ R=\sin2x\). Reflection about \(\pi/2\) kills the odd mixed moments. Since \(R=2S\cos x\), the even moments follow by integrating powers of cosine, giving
\[
\left(\int S^{4-j}R^j\,d\mu\right)_{j=0}^4
=(3/8,0,1/4,0,3/8).
\]
For \(T=S+aR\), the two sine tests against \(T^3\) give \(3(1+2a^2)/8\) and \(3(2a+a^3)/8\). Their ratio is two precisely when \(a^3-4a^2+2a-2=0\). The cubic has values \(-5,6\) at \(3,4\), and its derivative is positive at \(3\) and increasing thereafter. Thus there is a unique root in that interval.

Even tests vanish by oddness, so with \(c=3(1+2a^2)/8>0\),
\[
c|V'(0)|=\left|\int T^3V\,d\mu\right|\le\|T\|_4^3\|V\|_4 .
\]
Equality holds at \(V=T\), proving centered optimality and hence full optimality by translation. The odd derivatives are \((-1)^j(1+2^{2j+1}a)\), proving strict alternation.

## 7. Finite checks — COMPUTED, CORRECT

**Lines 215–220, `separation.py` lines 11–98, `coefficients.py` lines 21–81.** I wrote and ran an independent referee program using integer and rational arithmetic before reading the supplied implementations.

- For all 128 odd orders \(1\) through \(255\), I expanded \((1+z)^4/z^2\) and used \(\cos h\ge1-h^2/2\), \(\sin h\ge h-h^3/6\), and \(\cos 2h\ge1-2h^2\) at \(h=1/B\). Both \(p=1/(64B^2)\) and \(1/(128B^2)\) passed the strict comparison by sign-checked squaring. Fourier differentiation also passed for \(a_2,b_1,b_2\in\{-4,\ldots,4\}\) with \(a_2\ne0,\ b_2>0,\ D>0,\ a_1=-Ba_2\).
- I tested 16,384 ordered phase/radius configurations. Phases were odd multiples of \(\pi/4\) with product \(-1\), and radii were \(16/m,m/16,16/n,n/16\) for \(1\le m,n\le16\). The maximum of \(\sqrt2\,h|\Re\sum\rho_j|\) was \(4\).
- I expanded the circular products as Laurent polynomials at \(z=e^y\), using factors \(z+z^{-1}+2a-2\), and the line products as polynomials with factors \(2a+2y^2\). For every ordered list of one to five roots from \(\{1/2,2,3\}\), both parities and \(q=0,1,2\), all 2,178 cases per space passed through parity index 31, including the expected zeros outside the line polynomial's support.
- Independent binomial integration of the cosine powers gave the five moments above and the ascending residual coefficients \((-3/4,3/4,-3/2,3/8)\).

I verified all seven SHA-256 entries and ran both release programs separately. Both exited successfully and their outputs matched the saved text. The supplied separation test uses the stated 128 orders and two \(p\)-values, its filtered derivative grid, and 1,024 ordered radius pairs. The supplied coefficient test reaches circular parity index 23 and tests the line coefficients from the first possible nonzero degree through the top degree. The initial line zeros follow directly from the monomial prefactor. The circular recurrence follows from applying \(-d^2/dx^2\) to \(\sin^\eta x\cos^k x\), which gives the multipliers \((k+\eta)^2\) and \(-k(k-1)\) at powers \(k\) and \(k-2\). The finite ranges match the claims.

## What failed

**PROVED — CORRECT negative controls, lines 217–218.** The stronger individual radius bound fails. For \(T=-5\sin x+2\sin2x\),
\[
2iz^2T=(z^2-1)(2z^2-5z+2).
\]
The roots are \(1,-1,2,1/2\), so \(h=1/2\) and the smallest \(hs_j=1/4<h\). The aggregate bound used in Theorem 1 survives this example.

**COMPUTED — CORRECT negative controls.** The supplied checks rejected \(p=1/32\) at the norm estimate, zero displacement at the strict comparison, and zero cosine coefficients at the middle derivative. They also rejected a negative root in each space and the wrong derivative multiplier in the quartic identity. Failure of the \(p=1/32\) certificate gives no conclusion about extremizers at that value.

## What I did not check

- I could verify the [2020 correction's bibliographic record](https://www.mathnet.ru/eng/cheb946) only through the linked records and search results. The full correction was inaccessible. My comparison of Proposition 1 and the lower-order wording uses the 2019 text. I verified the quoted Hadamard theorem in the linked [2022 course notes](https://people.math.harvard.edu/~ctm/home/text/class/harvard/101/22/html/www/math213a/home/course/course.pdf#page=93). The exact 2016 link in line 111 was inaccessible.
- I ran the programs and checked the manifest separately. I did not execute `run_checks.sh` because it creates a temporary directory inside the read-only release.
- I did not audit the search history in line 229, classify all parameters with parity failure, or resolve the unrestricted small-\(p\) entire-function and lower-order questions.
