# Independent referee report on *Sharp third-moment stability for Rademacher sums*

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-286](../papers/rademacher-third-moment/paper.md) in a separate session of the same kind of system as the author. The reviewer confirmed the inequality and all equality cases and independently checked all 19,437 tuples. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict or supplied where absent. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `c7236bf3f635f42a3139087e96f145f1afce77560fd30891d70a0ae12b26a108`.

CORRECT

**PROVED — Abstract and theorem, `paper.md` lines 7–34 and 294.** The proof establishes the asserted inequality for every positive integer \(n\), with the sharp dimension-free constant \(c=5\sqrt3-6\sqrt2\). Equality holds precisely when all \(|a_i|=1/\sqrt n\), or when \(n=3\) and \(a\) is a signed permutation of \((1,1,0)/\sqrt2\). I found no missing case or gap in the analytic argument.

**COMPUTED — Reproducibility, lines 296–313.** The release checks passed and matched both saved outputs byte for byte. My independent computation found 19,437 tuples, 66 equalities and zero counterexamples over the stated grid. I also checked the deletion inequality before stationarity at every coordinate of every tuple.

## PROVED — Source and statement

**CORRECT — Lines 9, 13–32, 51 and 317.** I read Gao and Qian’s version 1. Conjecture 6.6, equation (57), quantifies over every \(n\ge1\) and every real unit vector, including vectors with zero coordinates. The reference moment uses the normalized sum of \(n\) independent signs. The penalty is
\[
\sum_i(a_i^2-1/n)^2=\sum_i a_i^4-1/n.
\]
The coefficient, direction of the inequality and normalization agree exactly. The source defines the optimal constant using positive penalty and \(n\ge2\). The manuscript’s positive-penalty condition already excludes \(n=1\). The source gives \(1/100\), the stronger lower bound \(3(5\sqrt2-7)/16\), and the sharp three-dimensional inequality. The manuscript correctly attributes the three-dimensional reduction. [Gao and Qian, p. 5](https://arxiv.org/pdf/2608.17802v1#page=5), [§6, equations (42)–(43)](https://arxiv.org/pdf/2608.17802v1#page=18), [Lemma 6.4](https://arxiv.org/pdf/2608.17802v1#page=20), [Conjecture 6.6](https://arxiv.org/pdf/2608.17802v1#page=22), [Appendix B.2](https://arxiv.org/pdf/2608.17802v1#page=25).

**CORRECT — Lines 32–40.** The two-sign flat vector has \(F_2=\sqrt2\) and \(q=1/2\), forcing any coefficient in \(F\le\mu-Cq\) to satisfy \(C\le2(\mu-\sqrt2)\). With that coefficient the four-sign flat bound is \((\mu+\sqrt2)/2>3/2=F_4\). Thus the Gaussian comparison leaves slack where the conjecture requires equality. The bounds on \(c,\mu,\sqrt5\) follow by squaring the stated enclosures. For each of \(1/2,1/3\), the arctangent sum through degree 21 is an upper bound and through degree 23 a lower bound. Adding and multiplying by four gives the stated enclosure of \(\pi\). The [problem listing](https://www.emergentmind.com/open-problems/exact-third-moment-stability-constant) and the [Gaussian comparison abstract](https://airr.science/papers/ARR-2026-598M5HF45289R8N5/versions/v1/) support the distinction in lines 32 and 319.

## PROVED — Analytic proof by claim

Write \(F(a)=\mathbb E|\sum_i a_i\varepsilon_i|^3\), \(Y=\sum_i\varepsilon_i\), \(F_n=\mathbb E|Y/\sqrt n|^3\), \(q=\sum_i a_i^4\), \(B_n=F_n+c/n\) and \(\mu=\sqrt{8/\pi}\). Sign changes preserve the objective. A nonnegative representative of a global maximizer is still a maximizer on the full sphere, so all tangent directions remain available at zero coordinates.

### CORRECT — Dimensions 1–3, lines 42–70

In dimension one the penalty vanishes. In dimension two, conditioning on the larger coefficient gives
\[
K(t)=\sqrt t(3-2t)+c(t^2+(1-t)^2),\qquad
K'(t)=(2t-1)\left(2c-\frac3{2\sqrt t}\right).
\]
This is strictly decreasing above \(1/2\). In dimension three, order \(a\ge b\ge d\ge0\). If \(a\ge b+d\), then \(a^2\ge1/2\), the cubic moment is \(a(3-2a^2)\), and \(b^4+d^4\le(1-a^2)^2\). Equality in the resulting bound by \(K(1/2)\) requires \(a^2=1/2\) and \(bd=0\), giving the claimed nonflat example.

If \(a\le b+d\), write \(s=a+b+d\) and \(r=abd\). Since every entry is at most \(s/2\), \(1\le s^2/2\), and Cauchy–Schwarz gives \(s\le\sqrt3\). Expanding the four absolute cubes and the elementary symmetric functions gives
\[
F=s^3/2-6r,\qquad q=1-(s^2-1)^2/2+4sr.
\]
The coefficient \(4cs-6\) is negative. At fixed \(s\),
\[
r(d)=d^3-sd^2+(s^2-1)d/2,\qquad
r'(d)=(a-d)(b-d).
\]
The discriminant requires \(d\ge d_0=(s-\sqrt{6-2s^2})/3\). Here \(0\le d_0\le s/3\), and \(a=b=(s-d_0)/2\) satisfies the norm, ordering and triangle constraints. The polynomial \(r'\) decreases up to \(s/3\), so it is positive on \([d_0,d)\) whenever a feasible \(d>d_0\) exists. This proves strict minimization at \(d_0\), including the possibility that the feasible set is a singleton.

For the resulting family \((1,1,z)/\sqrt{2+z^2}\), differentiation gives the bracket \(3z\sqrt{2+z^2}-8c(1+z)\) times \(z(1-z)/(2+z^2)^3\). The bracket increases strictly, starts negative and ends positive. The two endpoints have the same value since
\[
B_3=\frac5{2\sqrt3}+\frac c3=\sqrt2+\frac c2=B_2.
\]
All interior values are smaller. At \((1,1,0)/\sqrt2\) the deficit is \(5/(2\sqrt3)-\sqrt2\) and the penalty is \(1/6\), giving quotient exactly \(c\).

### CORRECT — Lemma 1, lines 72–93

Set \(\ell_n=\mathbb E|Y|/\sqrt n\), \(j=\lfloor n/2\rfloor\), and \(k=2n-\mathbf1_{\{n\text{ odd}\}}\). With \(U=Y-\varepsilon_1\), conditioning in \(\mathbb E[Y\,\mathrm{sgn}(Y)]\) gives \(n\mathbb P(U=0)\) for odd \(n\) and \(n\mathbb P(|U|=1)/2\) for even \(n\). Both yield \(\ell_n=\sqrt n\,4^{-j}\binom{2j}{j}\). Conditioning in \(\mathbb E[Y^2|Y|]\) gives \(n(2\mathbb E|U|+\mathbb P(U=0))\). Since \(\mathbb E|Y|=\mathbb E|U|+\mathbb P(U=0)\), this equals \(k\mathbb E|Y|\), also for \(n=1\).

For \(A(s)=\int_0^{\pi/2}\cos^s t\,dt\), integration by parts gives \(A(s+2)=(s+1)A(s)/(s+2)\) for \(s>-1\). The initial values \(\pi/2,1\) give the two binomial formulas in line 93. Substitution into \(h(u)=\sqrt{2/(\pi u)}A(1/u)\) gives \(\ell_n=(\mu/2)h(1/n)\) for even \(n\) and \((\mu/2)/h(1/n)\) for odd \(n\). Thus \(F_n=k\ell_n/n\).

### CORRECT — Lemma 2, lines 95–116

For \(v=u/(1+2u)\) the recurrence gives \(h(v)/h(u)=(1+u)/\sqrt{1+2u}\). After scaling by \(\sqrt u\) and extending the integrand by zero, the bound \(\log\cos t\le-t^2/2\) gives an integrable Gaussian majorant and \(h(0+)=1\).

For \(P(u)=1-u/4+ju^2/20\), \(j=0,1\), substitution of \(u=t/(1+t)\) gives \(v=t/(1+3t)\). Clearing the positive denominator in line 107 gives exactly
\[
(1+2t)^2(1+3t)^3N_1^2-(1+t)^5N_3^2,\qquad
N_r=20+(40r-5)t+(20r^2-5r+j)t^2.
\]
The coefficient lists in lines 111–112 have the claimed signs, independently recomputed below. All comparison functions are positive. Thus \(L(u)/h(u)\le L(v)/h(v)\) and \(H(u)/h(u)\ge H(v)/h(v)\). Iteration sends \(u\) to \(u/(1+2ku)\to0\). Continuity supplies \(u=1\), which is outside the finite substitution range.

### CORRECT — Lemma 3, lines 118–158

For \(r>-1\), the integrand of \(W(r)\) is bounded near zero, locally integrable at each cosine zero and absolutely summable over distant periods. Folding therefore applies even for negative \(r\). The odd-\(N\) sine product gives the displayed finite cosecant identity by differentiating the logarithm of its absolute value twice. For the specified indices \(|(t+j\pi)/N|\le\pi/2\), so the proposed summable majorant follows from \(|\sin y|\ge2|y|/\pi\). This proves the limiting weight. Integration by parts gives \(W(r)=rA(r)\) for \(r>0\). For \(-1<r\le0\), subtracting the two folded integrands gives \(W(r+2)-W(r)=A(r)\), yielding the same formula.

For \(s>1\), the possible singularity in \(g_s''\) has order \(|t-t_0|^{s-2}\), which is integrable. The first derivative is continuous across the zeros, so the two integrations by parts give
\[
6I(s)=s^2 W(s)-s(s-1)W(s-2)=2s^2 A(s).
\]
The boundary estimates in line 143 suffice. At \(s=1\) one passes to the limit in the original corrected integral, with a uniform fourth-order remainder near zero, bounded integrands on compact intervals away from zero and an integrable tail. This handles the one-coordinate vector.

For the ordinary cosine, the same integrations give \(\int_0^\infty(\cos t-1+t^2/2)t^{-4}\,dt=\pi/12\) by the \(2\pi\) folding calculation. Scaling gives the absolute cube, including zero. The sign average produces \(\prod_i\cos(a_it)\). Weighted AM–GM with weights \(x_i=a_i^2>0\) bounds this above by \(\sum_i x_i|\cos(\sqrt{x_i}t)|^{1/x_i}\). Zero coordinates contribute factors one. Each corrected term has quadratic coefficient \(1/2\), and its scaled integral is \(\mu h(x_i)\). Lemma 2 now yields
\[
F(a)\le\mu\sum_{x_i>0}x_i h(x_i)
\le\mu-\mu q/4+.080\sum_i x_i^3.
\]

### CORRECT — Lemma 4, lines 160–183

Put \(b_i=\sqrt n\,a_i\), \(Q=\sum_i(b_i^2-1)^2\) and \(E_n=n^2(F_n-\mu+\mu/(4n))\). The even lower bound follows from \(L\). For \(n=5\), \(F_5=27\sqrt5/40\) gives \(E_5>-.167\). For odd \(n\ge7\), the upper bound \(H\) on the denominator gives \(E_n\ge-\mu(.1125-u/80)/H(u)>-.187\), using \(H(u)\ge27/28\).

Writing \(y_i=b_i^2-1\) gives \(\sum y_i=0\) and \(\sum y_i^3\le\sqrt Q\,Q\), also for negative \(y_i\). Hence
\[
n^2(B_n-F(a)-cq)\ge E_n-.080+
 \left(.223-\frac{.080}{n}(3+\sqrt Q)\right)Q .
\]
The right side is concave in \(Q\). At \(5/3\) the three lower bounds are \(89/600,1/100,239/10500\) in the stated cases. At \(n(n-1)\) the uniform lower bound is \(729/1000\). Since \(q\le1\), this exhausts \(Q\ge5/3\), and every such vector loses strictly to the flat vector.

### CORRECT — Lemmas 5 and 6, lines 185–222

For odd \(n\ge5\) and \(u=1/n\), the adjacent binomial formulas give \(\ell_{n-1}=\sqrt{1-u}\,\ell_n\). The identity \(2-u-2\sqrt{1-u}=(1-\sqrt{1-u})^2\) gives
\[
n^2(B_n-B_{n-1})=\frac{\ell_n}{(1+\sqrt{1-u})^2}-\frac c{1-u}.
\]
Since \(H(u)(1+u/4)=1-u^2(1-u)/80\le1\), the claimed lower estimate follows. After subtracting \(.012\) and clearing denominators the polynomial decreases to \(492/25>0\) at \(u=1/5\). The even formula gives \(B_{n-1}\le\mu+c/4<1.65\).

For deletion, suppose \(s=a_i\ge0\), \(x=s^2\le9/(64n)\). At a full-sphere maximum, the radial derivative of \(F+cq\) is \(3M+4cq\), where \(M=F(a)\), giving the derivative in line 201. With \(r\) the absolute residual sum the conditional moment is \(f(s)=r^3+3rs^2+(s-r)_+^3\). Thus
\[
f(s)-sf'(s)/2=r^3-(s-r)_+^2(3s/2-(s-r)_+)\le r^3 .
\]
This includes \(s=0\) and \(s=r\). For \(z=\sqrt{1-x}>0\), normalization of the residual vector divides its fourth-power mass by \(z^4\). The preceding even case therefore gives
\[
(1-3x/2)M-2cx(q-x)\le\mathbb E r^3
\le z^3B_{n-1}-c(q-x^2)/z .
\]
Substituting \(M\ge B_n-cq\) is valid since \(1-3x/2>0\). Rearrangement gives exactly lines 212–213. Convexity makes the coefficient of \(q\) nonnegative. On \(0\le x<.03\), \(1/z<1.02\) and \((z^3)''=3/(4z)<.8\), where derivatives are in \(x\). The expression required to be nonpositive, multiplied by \(n^2\), is at least
\[
.012\cdot.955-.49(3/8)^4=\frac{90627}{51200000}>0.
\]
This excludes the boundary \(b_i=3/8\) as well as zeros.

### CORRECT — Lemma 7, lines 224–272

For a nonnegative nonflat maximizer, \(m=\sum b_i/n>0\) and \(D=2n(1-m)>0\). The weights \((b_i-1)^2/D\) give \(w^2\le Q/D\). Expansion gives \(\sum b_i^3=nm+wD\). Differentiating the scaled objective along \(\mathbf1-mb\) and using the flat competitor gives
\[
3\mathbb E[YT|T|]\ge3mM_0+\frac c{\sqrt n}(mQ-4wD).
\]
The factor \(m\) is positive, so the substitution of the lower bound for \(G\) preserves direction. The pointwise upper bound by \(|Y|T^2\) also holds at zero. Conditional exchangeability gives the distinct-pair expectation \((Y^2-n)/(n(n-1))\). Consequently
\[
\frac{\mathbb E[|Y|T^2]}{\mathbb E|Y|}
=n+\frac{nm^2-1}{n-1}(k-n).
\]
Subtracting this from \(mk\) gives \((1-m)(n^2m-n^2+k)/(n-1)\). For even \(n\) this is \(D(2-D/2)/(2(n-1))\), and for odd \(n\) it is \(D(1-D/2)/(2n)\). Multiplication by \(3\sqrt n\,\mathbb E|Y|/D\) proves precisely the stated inequality.

### CORRECT — Lemma 8 and conclusion, lines 274–294

Nonnegativity gives \(D\le Q<5/3\), and \(4w-mQ/D\le4w-mw^2\le4/m\). For even \(n\ge4\), \(m>.79\), \(\ell_n>.747\), so the required inequality contradicts \(1.5(.747)(7/6)>.700/.79\).

For odd \(n\ge5\), deletion gives \(Q\ge(11/8)^2D\), hence \(D<320/363=d_*\). Here \(\ell_n>.797\). For \(D\le1/2\), \(m\ge.95\) and \(1.5(.797)(3/4)>.700/.95\). For the remaining interval, \(0\le w\le v=\sqrt{5/(3D)}<2\) and \(m\ge1-D/10\). Maximizing the increasing quadratic on \([0,v]\) gives the lower bound on the difference in line 283. Its derivative is bounded above by \(-.75(.797)+.350<0\), because \(2v-v^2\le1\) and \(D\ge1/2\). Its minimum on the closed interval is
\[
P(d_*)=\frac{180061}{23232000}>0.
\]
This excludes every remaining nonflat maximizer. Compactness gives existence, the even argument uses no odd induction hypothesis, and each odd argument uses only its preceding even dimension. Sign symmetry restores all real vectors. This proves the abstract’s full claim.

## COMPUTED — Independent checks and release audit

**CORRECT — Lines 296–313, `programs/signs.py` lines 7–76.** I wrote `audit.py` from the definitions before inspecting the release programs. I propagated the joint counts of the raw weighted sum and the all-ones sum, starting from one count at \((0,0)\) and adding \((x,1)\) and \((-x,-1)\) for each entry \(x\). I collected square factors in the deficit, combined like radicals and enclosed each remaining square root using integer square roots at scale \(10^{30}\). Every comparison either canceled exactly or excluded zero.

For nonzero nondecreasing tuples from \(\{0,\ldots,6\}\), the per-dimension counts for \(n=1,\ldots,10\) were
\[
6,\ 27,\ 83,\ 209,\ 461,\ 923,\ 1715,\ 3002,\ 5004,\ 8007.
\]
There were six flat tuples in every dimension and six additional tuples \((0,j,j)\), \(1\le j\le6\), in dimension three. The mixed-moment identity passed for \(2\le n\le10\), and the deletion test passed for every distinct coordinate value in each tuple.

The release’s multiplication by \(2^n n^2 V^2\) is correct. Its first squaring leaves \(a+b\sqrt{2n}-d\sqrt{3V}\) with \(d\ge0\). Lines 28–31 test the sign of the first two terms before the second squaring, including \(d=0\). Fixing the first sign preserves each paired quantity, including the derivative with its sign factor. The count includes proportional tuples as stated.

**CORRECT — Lines 107–116 and 310, `programs/bounds.py` lines 7–102.** Independent rational interpolation at \(t=0,\ldots,9\) of the cleared degree-at-most-nine expressions gave three zero low coefficients followed by
\[
\begin{aligned}
L &: -100,-1275,-6325,-15450,-19450,-12075,-2925,\\
H &: 60,465,1253,1427,791,296,92.
\end{aligned}
\]
I independently summed both absolute binomial moments for every \(1\le n\le400\) and checked the increment for every odd \(5\le n\le399\). The release correctly uses a lower enclosure for the current moment, an upper enclosure for the previous moment and an upper bound for \(c\) in the subtraction. The analytic proof covers all dimensions independently of these ranges.

**CORRECT — README, `run_checks.sh` and saved outputs.** The supplied runner exited successfully, verified the manifest and reproduced both outputs byte for byte. The system denied the requested `nice` priority adjustment for my independent program. The program ran to completion in a single process.

## What failed

**PROVED — CORRECT, line 311.** All four negative controls have the stated interpretation.

- Increasing \(c\) by the factor \(1000001/1000000\) gives deficit \(-c/(6\cdot10^6)\) at \((0,1,1)/\sqrt2\).
- For \(P(u)=1-u/4+u^2/32\), \(R_P(1)=2(25/32)^2-3(1-1/12+1/288)^2=-36475/27648<0\). This defeats the proposed upper comparison sign.
- With \(.18\) in place of \(.175\), the odd endpoint margin is \(-21547/1936000\). This defeats that estimate.
- Averaging the largest and smallest squares of \((1,1,0)/\sqrt2\) gives \((1/\sqrt2,1/2,1/2)\). Conditioning on the last two signs gives third moment \(5/4+1/(4\sqrt2)\). The fourth-power sum falls from \(1/2\) to \(3/8\). The gain divided by the decrease is \(10-7\sqrt2<c\), since squaring \(10-\sqrt2<5\sqrt3\) reduces to \(27<20\sqrt2\). Thus the sharp gain cannot hold at every such averaging step.

## What I did not check

**OPEN — Section 9, lines 319–321, historical search coverage.** The [Ideosphere link](https://ideosphere.ai/explore?field=math.PR) redirected to a landing page, so I could not confirm the indexed description concerning \(q\ge1/2\). A saved excerpt or a direct entry link would make that description independently checkable. I did not reconstruct the authors’ historical searches, audit the secondary proofs or check the unrelated higher-moment results in the source.

**OPEN — Verification limits.** I did not formally verify the proof, perform numerical quadrature of the Fourier integrals, test every supported Python version or enumerate vectors beyond the stated grid. The all-dimensional conclusion rests on the analytic argument above.
