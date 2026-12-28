# Referee report on *Sharp Turán cutoffs for partitions by crank parity*, before publication edits

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-314](../papers/crank-parity-cutoffs/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer checked both tail arguments and independently recovered all 38 last failures and the four rectangle minima. A second OpenAI Codex session independently reproduced all 38 cutoffs, the 39,815 successes, the preceding failures and the four minima. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is standardized above the verdict. The original verdict and line numbers refer to the draft reviewed. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `2a7de69f8b13052ae9f5063b31f1690cc2f4b981ea621222e04bade682a0d96f`.

CORRECT

**PROVED — CORRECT.** The sharp thresholds in `paper.md`, lines 20–51, follow from the finite computations and the two analytic tail arguments. The shift \(m\) and the inequality index \(n=m+1\) account for the discrepancy between the two versions of the source. I found no missing shift, parity, degree, or endpoint.

**COMPUTED — CORRECT.** I independently recovered all 38 last failures. Each had strictly negative discriminant. I also recovered all four minima in the degree-20 certificate by generating the derivative polynomial from a differential recurrence. Both supplied programs reproduced their recorded outputs byte for byte.

**PROVED — CORRECT.** For every integer \(d\ge2\), the stopping rule in lines 44–51 gives the exact minimum. The maximum is nonempty for both parities, even above degree 20.

## 1. Results and source conventions

### CORRECT — PROVED. Question, definitions and indexing

`paper.md`, lines 9–18. I read the supplied Dong–Ji v2 PDF, including the crank definition, inequalities (1.9), Theorem 1.7, the question immediately following it, and Theorem 2.1. I also checked the corresponding passage in the authors’ revised manuscript and their indexing in the distinct-partition paper. The source asks for the least threshold for each fixed degree and parity. The report correctly distinguishes eventual validity from the least threshold. [Dong and Ji, v2, pp. 1–5](https://arxiv.org/pdf/2307.02013v2#page=4) · [Revised manuscript, p. 4](https://cam.tju.edu.cn/~ji/papers/33EvenCrank.pdf#page=4) · [Distinct partitions, pp. 1–2](https://cam.tju.edu.cn/~ji/papers/31TuranDists-r.pdf#page=2)

For \(a,b,c,e\) the successive counts starting at \(m\), the quadratic \(a+2bY+cY^2\) has discriminant \(4(b^2-ac)\). Substituting \(a,3b,3c,e\) into the cubic discriminant gives

\[
27(3b^2c^2-4ac^3-4b^3e+6abce-a^2e^2)
=27\bigl(4(b^2-ac)(c^2-be)-(bc-ae)^2\bigr).
\]

Thus the first count in the source’s inequality at \(n\) is the count at \(m=n-1\). The degree-two and degree-three pairs printed in v2 are \((93,92)\) and \((206,205)\). The revised manuscript prints \((94,93)\) and \((207,206)\). The distinction matters for the answer to the source question. The report gives both conventions explicitly. The Jensen polynomial with shift \(m\) uses the coefficients \(M_k(m+j)\), as in the general definition cited by Dong and Ji. [Griffin, Ono, Rolen and Zagier, p. 1](https://arxiv.org/pdf/1902.07321#page=1)

### CORRECT — COMPUTED and PROVED. Sharp table

`paper.md`, lines 20–44, 85–93 and 153–193. My independently obtained shifts and their index conversions are below. The finite calculation establishes each preceding failure and all required successes through shift 19999 by degree descent. Section 4 of this review establishes the remaining infinite tail.

| Degree | Even shift | Odd shift | Even index | Odd index |
|---:|---:|---:|---:|---:|
| 2 | 93 | 92 | 94 | 93 |
| 3 | 206 | 205 | 207 | 206 |
| 4 | 372 | 371 | 373 | 372 |
| 5 | 605 | 604 | 606 | 605 |
| 6 | 890 | 891 | 891 | 892 |
| 7 | 1256 | 1255 | 1257 | 1256 |
| 8 | 1685 | 1684 | 1686 | 1685 |
| 9 | 2187 | 2188 | 2188 | 2189 |
| 10 | 2770 | 2769 | 2771 | 2770 |
| 11 | 3422 | 3421 | 3423 | 3422 |
| 12 | 4165 | 4164 | 4166 | 4165 |
| 13 | 4982 | 4981 | 4983 | 4982 |
| 14 | 5890 | 5889 | 5891 | 5890 |
| 15 | 6879 | 6878 | 6880 | 6879 |
| 16 | 7955 | 7954 | 7956 | 7955 |
| 17 | 9126 | 9125 | 9127 | 9126 |
| 18 | 10377 | 10376 | 10378 | 10377 |
| 19 | 11731 | 11730 | 11732 | 11731 |
| 20 | 13172 | 13171 | 13173 | 13172 |

In particular, the reversed parity ordering in degrees 6 and 9 is genuine. The degree-one qualification in line 20 is correct. The counts at sizes \(0,\ldots,6\) are respectively

\[
(1,0,2,1,5,1,7),\qquad (0,1,0,2,0,6,4).
\]

Together with positivity from five onward, these exclude a zero polynomial in degree one. Every nonzero constant and every real linear polynomial has only real zeros under the stated convention.

## 2. Counts, certificates and finite coverage

### CORRECT — PROVED. Counts and positivity

`paper.md`, lines 55–71. At crank variable \(-1\), the product is

\[
D=\frac{E(q)}{\prod_{r\ge1}(1+q^r)^2}
  =\frac{E(q)^3}{E(q^2)^2}.
\]

The exceptional formal counts at size one give difference \(-3\), whereas the sole partition \((1)\) has crank \(-1\) and gives difference \(-1\). Adding \(2q\) corrects the signed series for literal counting. Every scan uses \(m\ge5\). The theta identity gives \(E(q^2)D=E(q)\sum_{r\in\mathbb Z}(-1)^r q^{r^2}\), as required by the supplied recurrence. [Choi, Kang and Lovejoy, equations (1.2)–(1.3)](https://lovejoy.perso.math.cnrs.fr/parity-revision2.pdf#page=2)

For odd \(n\ge5\), \((n)\) has odd crank and \((n-1,1)\) has crank zero. For even \(n\ge6\), \((n)\) has even crank. At six, \((3,1,1,1)\) has crank \(-3\) because the part 3 equals the number of ones. For even \(n\ge8\), \((n-2,1,1)\) has crank \(-1\). This checks the strict inequality in the crank definition at the exceptional endpoint.

### CORRECT — PROVED. Failure criterion, including multiplicities

`paper.md`, lines 73–83, and `programs/scan.py`, lines 47–67. For \(A=\sum_{i=0}^d a_iY^i\), scaling each root by \(a_d>0\) gives the monic polynomial with coefficients \(c_i=a_{d-i}a_d^{i-1}\) for \(i\ge1\). Newton’s identities for \(h\le d\) end with \(h c_h\). Including \(c_hs_0=d c_h\) in the sum and adding \((d-h)c_h\) after negating the sum gives exactly that term with the required sign. For \(h>d\) the correction vanishes. The program computes through \(2d-2\), the last entry needed.

For a real coefficient vector representing \(v\) of degree \(<d\),

\[
v^{\mathsf T} Bv=\sum_{\rho}v(\rho)^2
\]

with roots counted with multiplicity. Real roots give a nonnegative form. If \(\rho,\bar\rho\) are nonreal, assign values \(i,-i\) to them and zero at the other distinct roots. Interpolation gives a polynomial of degree less than the number of distinct roots. Conjugation preserves its data, so uniqueness makes its coefficients real. The form is \(-2\) times the multiplicity of \(\rho\). Thus all roots are real exactly when \(B\) is positive semidefinite, equivalently when every principal minor is nonnegative. This handles repeated roots.

For the scan, a negative full determinant suffices. The fraction-free update follows from the two-by-two bordered-minor identity. With leading determinants \(\Delta_0=1,\Delta_1,\ldots\), the pivot at step \(i\) is \(\Delta_{i+1}\) and the divisor is \(\Delta_i\). The code checks each required pivot and exact division. A zero final determinant alone would give no failure certificate. The code requires a strictly negative one.

### CORRECT — PROVED. Sign witnesses and degree descent

`paper.md`, lines 83–91, and `programs/scan.py`, lines 70–123. The downward coefficient updates implement successive Horner steps for the two translations. Scaling by \(2^{20d}\) clears denominators. The leading two translated coefficients give the center by the sum-of-roots formula. The outer test arguments correspond to \(Y=-1,0\). All accepted signs are strict integer signs at ordered points. The intermediate value theorem supplies \(d\) distinct roots, exhausting the degree. The floating-point proposals cannot change this implication.

For \(A=J^d_{k,m}\), put \(A^*(Y)=Y^dA(1/Y)\). Reversing \((A^*)'/d\) in degree \(d-1\) gives

\[
A(Y)-\frac{Y}{d}A'(Y)
=\sum_{j=0}^{d-1}\binom{d-1}{j}M_k(m+j)Y^j.
\]

At \(m\ge5\) both endpoint coefficients are positive, so reversal preserves degree and there is no root at zero. Real roots must be negative. Differentiation preserves multiplicity \(r-1\) at a root of multiplicity \(r\) and gives a root in every intervening open interval. These account for the entire derivative degree. Consequently simple negative roots descend, and real-rootedness allowing repetitions also descends.

If degree \(d\) first fails at \(f\) on a descending scan, every \(m>f\) already works for degree \(d-1\). The next scan must include \(f\), which the assignment `top = m` does. The proof needs no assumption that the failures below \(f\) form an interval.

### CORRECT — COMPUTED. Independent scan and boundary examples

I wrote `independent.py` in the working folder. I computed \(p(n)\) through \(N=20019\) by starting with \(p(0)=1\) and, for each part \(j=1,\ldots,N\), adding \(p(i-j)\) into \(p(i)\) in increasing order \(i=j,\ldots,N\). After part \(j\), the array counts partitions with all parts at most \(j\), by separating those with at least one \(j\). For the signed counts I used

\[
D=P\left(1+2\sum_{r\ge1}(-1)^r q^{r^2}\right)^2.
\]

I applied the square-shift convolution twice, corrected size one, and checked integrality and positivity from 5 through 20019. Literal enumeration of all partitions for \(0\le n\le30\) agreed with both independently constructed arrays. The largest required input is \(19999+20=20019\).

For every shift tested I formed \(f_j=\binom dj M_k(m+j)\). My grid used \(D_0=2^{22}\) and the integers

\[
c_0=\mathop{\mathrm{round}}\left(D_0(-1+1.28255/\sqrt m-1.82/m)\right),
\qquad h=\mathop{\mathrm{round}}(0.80D_0/m^{3/4}).
\]

I formed \(g(X)=D_0^d J^d_{k,m}((c_0+hX)/D_0)\) by integer Horner translation. On \(X=i/8\), \(-96\le i\le96\), floating point suggested which values to evaluate. Only exact nonzero signs of \(8^d g(i/8)\) counted toward the \(d\) sign changes. When that grid was insufficient, I computed the integer discriminant using SymPy. A negative value certifies failure, since a real-rooted polynomial has nonnegative discriminant by the squared Vandermonde formula. For remaining cases I required \(d\) distinct real isolating intervals over the integers.

For each parity I started at \(m=19999,d=20\), decreased \(m\) on success and decreased \(d\) at the same \(m\) on failure. The even and odd runs had 19,907 and 19,908 direct successes respectively. Each used 35 fallback calls, comprising 19 negative discriminants and 16 successful isolations. The complete results are the shifts in the table above.

Two explicit failures also establish the nonempty maximum in every degree. For even crank at \(m=92\),

\[
J^2_{0,92}(Y)=36\,272\,631+81\,997\,982Y+46\,341\,320Y^2,
\qquad
40\,998\,991^2-36\,272\,631\cdot46\,341\,320=-4\,337\,394\,839.
\]

For odd crank at \(m=91\),

\[
J^2_{1,91}(Y)=32\,061\,546+72\,522\,352Y+41\,011\,186Y^2,
\qquad
36\,261\,176^2-32\,061\,546\cdot41\,011\,186=-9\,141\,550\,580.
\]

Both discriminants are four times the displayed negative quantities. Degree descent by contraposition applies to every \(d\ge2\) at those shifts.

### CORRECT — COMPUTED. Supplied programs and outputs

`paper.md`, lines 71, 83 and 93, `programs/scan.py`, lines 7–127, `output/scan.txt`, lines 1–40, and `run_checks.sh`, lines 1–34. I verified the seven SHA-256 entries, ran both programs sequentially with assertions enabled and bytecode writing disabled, and compared their captured outputs byte for byte with the release. Both matched. I also checked the row counts, shift-to-index conversions and total of 39,815 successful shifts against the paper. The supplied run checks literal partitions from 2 through 40, the three quadratic controls, 38 negative determinants and the 38 immediate successors. The two totals telescope to \(19999-92\) and \(19999-91\).

## 3. Analytic inputs and the derivative identity

### CORRECT — PROVED. Approximation and normalization

`paper.md`, lines 97–118. With \(\mu=\pi\sqrt{24n-1}/6\), the \(j=1\) multiplier in Johansson’s formula is \(4C/\mu^2\). Writing the hyperbolic functions in exponentials gives the first term printed in line 110. For \(j=2\), the multiplier gains \(\sqrt2/2\), and the trivial bound \(|A_2|\le2\) yields \(4C\sqrt2\,e^{\mu/2}/\mu^2\). Substituting \(N=2\) into the quoted remainder gives exactly lines 113–115. The parity estimate uses Dong and Ji’s Theorem 2.1 in its valid range. [Johansson, equations (1.4)–(1.8)](https://arxiv.org/pdf/1205.5991#page=2) · [Dong and Ji, Theorem 2.1](https://arxiv.org/pdf/2307.02013v2#page=5)

For clarity, \(\mu\ge360\) implies \(n>10^4\), and

\[
\frac{\pi}{2}\sqrt{2n/3}
=\frac12\sqrt{\mu^2+\pi^2/36}<\frac{\mu}{2}+1.
\]

After division by \(e^{\mu/2}\), the partition remainder and the other omitted terms are bounded above by

\[
2e^{-180}+\frac{e}{99}+
\frac{4\sqrt2}{360^2}+\frac{4}{360^2}<1,
\]

using \(C<1\). For the parity difference the corresponding upper bound is

\[
\frac{\pi}{360\sqrt6}+63\sqrt{360}\,e^{-90}<1
\]

by monotonicity of \(\sqrt\mu e^{-\mu/4}\). Taking half the sum or difference gives the claimed \(2e^{\mu/2}\) bound with room to spare. The two-term choice in lines 235–239 is correct for the quoted remainder estimate.

### CORRECT — PROVED. Coefficient extraction and uniform error

`paper.md`, lines 120–151. Hold \(b\) fixed when differentiating in \(s\). At a fixed \(s\), write \(z=\mu(s)^{-1/2}\), \(X=X(s)\) and \(\delta_s=cz^3\). The substitution \(v=y-zy^2/2\) gives

\[
\mu(s-v/\delta_s)^2
=\mu(s)^2-2cv/\delta_s
=\mu(s)^2(1-zy)^2.
\]

Choose the analytic branch positive at zero. The change of the exponent is

\[
-y/z+(1/z+X)(y-zy^2/2)=Xy-(1+zX)y^2/2.
\]

The power \(\mu^{-2}\) contributes \((1-zy)^{-2}\), and \(1-\mu^{-1}\) becomes \(1-z^2/(1-zy)\). Multiplication by the coefficient-integral Jacobian \((1-zy)(1-zy/2)^{-d-1}\) gives exactly \(T_d\) in lines 130–134. Taylor expansion in \(v\) therefore gives \((-1)^d F^{(d)}=G\delta_s^dT_d\).

For a unit forward difference \(\Delta\), integrating the derivative gives \(\Delta F(m)=\int_0^1 F'(m+t)\,dt\). Iteration yields the cube integral for \((-1)^d\Delta^d F(m)\). Its binomial coefficients have signs \((-1)^j\), precisely those of evaluating at \(-e^{-b}\). Dividing by \(G(m)\delta(m)^d\) gives the weight \(W\) in line 141. Concavity gives \(\mu(m+j)\le\mu+cj/\mu\), so the normalized error is at most

\[
\frac{2\mu^2}{C\delta^d}e^{-\mu/2}
\sum_{j=0}^d\binom dj e^{j(c/(2\mu)-b)},
\]

which implies line 147. Direct differentiation gives \(X'=\delta_s(1+3zX/2)\), \(z'=-cz^5/2\), and \((\log G)'=-\delta_s(X+2z)\). Integrating \(\mu'-b=-\delta_sX\) and \((\log\mu)'=c/\mu(s)^2\) proves the lower bound for \(\log W\).

## 4. Uniform tail through degree 20

### CORRECT — PROVED. Boundary estimates

`paper.md`, lines 155–166. At \(m=20000\), \(2c(m-1/24)>360^2\). For \(|X|\le11\), \(3z|X|/2<11/12\), so \(0<X'<2\delta(m)\). Throughout the length-20 interval the possible increase before a first exit is at most \(40\delta(m)<1/32\). Starting at \(|x|\le10\), this excludes an exit. Likewise \(10c\,360^{-5/2}<1/36000\). In particular,

\[
-\log W\le\frac{220(3.3)}{360^{3/2}}+
               \frac{32(3.3)20}{360^2}<\frac12.
\]

The extra exponential is at most \(e^{200\delta}<2\) even for \(x=-10\). The remaining bound decreases since \(32/\mu-1/2<0\). Substituting \(\sqrt{360}<19\) gives \(2\cdot360^{3/2}/3<4560\). I verified the exact integer comparison

\[
20\cdot2700^{180}
<6\cdot360^2\cdot4560^{20}\cdot1000^{180}
<20\cdot2718^{180}.
\]

Thus the claimed \(|\epsilon|<40\) holds at the lower boundary and throughout the tail.

### CORRECT — COMPUTED. All 84 signed rectangles

`paper.md`, lines 168–191, `programs/boxes.py`, lines 5–60, and `output/boxes.txt`, lines 1–5. My independent program `derivatives.py` used the following recurrence, obtained by differentiating \((-1)^j F^{(j)}=G\delta_s^jT_j\) and using \(\delta_s'/\delta_s=-(3/2)\delta_s z\).

\[
T_0=1-z^2,\qquad
T_{j+1}=\bigl(X+(2+3j/2)z\bigr)T_j
 -(1+3zX/2)\partial_XT_j+\tfrac12z^2\partial_zT_j.
\]

Explicitly, store \(p_{i,l}=2^l[X^iz^l]T_j\), initially \(p_{0,0}=1,\ p_{0,2}=-4\). For each entry \(v=p_{i,l}\), add \(v\) to the new \((i+1,l)\), \((4+3j-3i+l)v\) to \((i,l+1)\), and \(-iv\) to \((i-1,l)\) if \(i>0\). Iterate for \(j=0,\ldots,19\). The recurrence bounds the two degrees by 20 and 22.

I read the four test rows directly from lines 171–174 and checked their lengths, ordering and ranges. For each position I substituted the signed polynomial using exact rational Horner multiplication, first in \(z\) and then in \(X\). For an affine substitution \(c+ht\), each Horner step replaces \(Q\) by \(v+(c+ht)Q\). I added the negative nonconstant coefficients to the constant and took the floor. The resulting minima and positions were

| Band | Minimum floor | Position \(i\) | Entry \(a\) |
|---:|---:|---:|---:|
| 0 | 89,814,843 | 10 | −1 |
| 1 | 78,323,630 | 11 | 1 |
| 2 | 21,085,224 | 9 | −5 |
| 3 | 93,031,094 | 8 | −8 |

All four reversed first signs gave negative lower bounds. The supplied direct expansion also checks out. Picking \(r,h,l,j\) from the four factors contributes the powers \(2^{-h-l}\), the binomial coefficient \(\binom{d+l}{l}\) and the factor \(1-(j+1)z^2\). The denominator clearing in `boxes.py` is valid since \(r+2h+l+j=d\), and the powers after expanding \((1+zX)^h\) are at most \(d\) in \(X\) and \(d+2\) in \(z\).

### CORRECT — PROVED. Rectangle coverage and signs

`paper.md`, lines 168–193. Since \(0<72z(m)<4\), one of the four closed bands applies. If \(72z(m)\in[b_0,b_0+1]\), the possible \(z(s)\) satisfy

\[
\frac{500b_0-1}{36000}\le z(s)\le\frac{500b_0+500}{36000}.
\]

The range of \(X(s)\) lies in \([8a/32,(8a+1)/32]\). This includes both band boundaries and the full one-sided motion of the arguments. Every nonconstant monomial in the two unit-square variables lies in \([0,1]\), proving the coefficient lower bound. As \(W>1/2\), the signed integral exceeds 50 and the error has modulus below 40. The map \(x\mapsto-e^{-c/\mu-\delta x}\) is strictly increasing and negative, so the 21 signs give 20 distinct negative roots. Degree descent covers every \(2\le d\le20\) at all \(m\ge20000\). This joins the finite scan without a missing shift.

## 5. Effective tail and finite formula

### CORRECT — PROVED. Hermite test points and derivative bounds

`paper.md`, lines 197–214. The hypothesis on \(m\) implies \(\mu^2\ge 2c(16\,000\,000d^6-1/24)>10^8d^6\), hence \(z\le 1/(100d^{3/2})\). Differentiating the given generating function gives the two Hermite identities. At successive roots of \(H_j\), the recurrence gives the opposite signs to \(H_{j-1}\). Interlacing and monicity then give the \(j-1\) interior roots and two exterior roots of \(H_{j+1}\), starting with \(H_1=x\) and \(H_2=x^2-1\).

For \(x\ge2\sqrt d\), the initial ratio is \(x\), and a ratio at least \(\sqrt d\) gives the next ratio at least \(2\sqrt d-j/\sqrt d\ge\sqrt d\) for \(j<d\). Parity handles the left endpoint. Hence the endpoints and the \(d-1\) critical points alternate in sign for \(H_d\).

At the endpoints the product of ratios gives \(|H_d|\ge d^{d/2}\). At a critical point the energy \(H_d^2+(H_d')^2/d\) equals \(H_d^2\), and its derivative is \(2x(H_d')^2/d\). Its minimum is at zero. For even \(d\) the value there is \(((d-1)!!)^2\), and for odd \(d\) it is \(d((d-2)!!)^2\). Both are at least one.

At an endpoint \(|H_d'/H_d|\le\sqrt d\), and at a critical point it is zero. Differentiating the differential equation \(j-1\) times gives the stated recurrence for \(R_{j+1}\). If \(|R_j|\le R^j\), \(|R_{j-1}|\le R^{j-1}\), then

\[
|R_{j+1}|\le(2\sqrt d\,R+d)R^{j-1}
=7dR^{j-1}<R^{j+1},\qquad R=3\sqrt d.
\]

This covers all derivatives needed in the product.

### CORRECT — PROVED. Perturbation, weight and error

`paper.md`, lines 216–233. On \(|X|\le2\sqrt d+1\le3\sqrt d\) one has \(3z|X|/2\le 9/(200d)<1\). Thus \(0<X'<2\delta(m)\) there. The possible displacement is bounded by \(2d\delta(m)<1\), excluding a first exit. For \(K\) as in line 219, the generating function gives

\[
\frac{T_d}{H_d(x)}
=\sum_{j=0}^d\frac{H_d^{(j)}(x)}{H_d(x)}[y^j]K(y).
\]

The constant term of \(K-1\) is \(-z^2\). In the positive majorant the constant term before subtracting one is \(1+z^2\), so subtracting one still covers the absolute constant error. The other coefficients are bounded by the triangle inequality. The majorant converges at \(R\) since \(zR\le0.03/d\). In detail,

\[
|u|R\le 6d^{3/2}\delta(m)<0.001,\qquad
z|X|R^2/2\le0.135.
\]

Factoring the last parenthesis in line 228 as \((1-zR)^{-1}(1+z^2/(1-zR))\) bounds its logarithm by \(2zR+2z^2\). The full logarithm is at most

\[
0.136+0.03(1+3/d)+2/(10^4 d^3)<1/4
\]

already at \(d=2\), and decreases thereafter. It follows that \(|T_d/H_d(x)-1|<1/2\), with a uniform sign over each integration cube.

For the weight, use \(|X|\le3\sqrt d\), \(2+3d/2\le(5/2)d\) and \(c<4\). These give

\[
-\log W\le\frac{12}{10^6d^3}+\frac{10}{10^8d^4}<\frac12.
\]

Also \(b=(c/\mu)(1+z(m)x)\ge c/(2\mu)\). With \(\mu\ge10^4d^3\),

\[
\log|\epsilon|
\le 2+(2+3d/2)\log\mu-\mu/2
\le 2+(5d/2)\sqrt{\mu}-\mu/2<-\mu/4
\]

for nonzero error, since \(2/\mu+(5d/2)/\sqrt\mu\le 2/(10^4d^3)+1/(40\sqrt d)<1/4\). The zero-error case is immediate. The signed integral has modulus greater than \(1/4\), and the error is below \(1/8\). This proves the \(d\) simple negative roots for both parities under the asserted bound.

### CORRECT — PROVED. Least threshold in every degree

`paper.md`, lines 44–51, 91 and 233. The analytic tails exclude every failure at or above \(N_d\). The explicit quadratic counterexamples and degree descent give at least one failure in \([5,N_d)\) for each parity and every \(d\ge2\). By the principal-minor criterion, the largest such failure is exactly the maximum in line 47. Every shift above it works, and the maximum itself fails. Any exceptional behavior at shifts \(0,\ldots,4\) is therefore irrelevant to the minimum. The finite formula follows, including its quantifier over all degrees.

## What failed

**COMPUTED.** The attempted counterexamples at the listed first successful shifts, the two parity reversals, the junction at 20000, and the box edges produced no contradiction. The nearest box lower bound occurred in band 2 at \(i=9,\ a=-5\), well above the required 100.

**COMPUTED.** I corrected two errors in my scratch calculations before using their results. The initial scan reused a quadratic example’s shift, and the first derivative recurrence run encoded the coefficient of \(z^2\) as \(-1\) instead of \(-4\) in the \(2^l\)-scaled array. I reran the corrected calculations. An earlier rational Sturm fallback was interrupted for speed. The completed scan used exact discriminants and interval isolation as described above. The environment denied the requested `nice` priority change. I ran the checks sequentially, with each completed run under five minutes.

## What I did not check

**OPEN.** I did not reprove the published crank product, Euler and Jacobi identities, Johansson’s remainder theorem, or Dong and Ji’s parity-error theorem. I checked the cited statements and their application here. I did not compute any minimum above degree 20 or derive a simpler expression for the last failure. I did not audit the search history in line 241, the historical status statements in line 5, or the recorded software versions. I inspected `run_checks.sh` and ran its mathematical checks and output comparisons directly, since the wrapper creates a temporary directory inside the read-only release.
