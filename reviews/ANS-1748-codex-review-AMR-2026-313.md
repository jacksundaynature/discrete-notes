# Referee report on *Secondary terms after cancellation in shifted products*, before the proof and test repairs

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-313](../papers/secondary-shifted-products/paper.md), version 1, in a separate session of the same kind of system as the author. In the final assessment the reviewer corrected the opening verdict from CORRECT to GAP. The original differential operator could leave a competing term. The test omitted a factor on that term. It also reversed the signs of the linear factors. The revision subtracts the first term before isolating a row and corrects the test amplitudes. A second OpenAI Codex session verified the improved second bound and the repaired test. It independently reproduced the residual 32/9 and the signs through 4096. It did not repeat the full series grid or rerun the shell wrapper. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is standardized above the verdict. The original verdict and line numbers refer to the draft reviewed. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `33611b13608c5c9dde7876ffc8249c654838b318a1590c54f01c8f53943fc352`.

CORRECT

**PROVED — CORRECT overall.** The first two nonzero terms exist under the stated model whenever a nonzero shift survives merging. For partitions, both search bounds and the explicit error estimate hold. The counterexamples satisfy the printed hypotheses of the source. The abstract accurately describes the results for partitions, including the nonvanishing of the second term for two factors with equal totals.

**COMPUTED — CORRECT.** Independent exact evaluation for \(1\le n\le4096\) gave 57 negative numerators, precisely at \(1,3,\ldots,113\), no zeros and 4039 positives. The analytic bound proves positivity from 4097 onward. All three supplied programs reproduced their saved outputs byte for byte.

**OPEN — Scope.** The optimal search depth and conclusions beyond the precision of a finite log expansion are outside the proved guarantees. The general real-parameter model gives existence without an effective zero test for arbitrary real inputs.

Line references below are to `paper.md`, version 1, unless a program or external source is named.

## 1. Source, question and leading-order obstruction

**PROVED — CORRECT, lines 9, 13–29.** I compared the question, hypotheses, normalization, moments, equivalent and disputed proof step with [Banerjee, Bringmann and Rolen, v2, §§1.2–1.3, 4 and 6](https://arxiv.org/html/2609.14295v2). The quoted opening of §6, Remark (2) matches the source. I retract my preliminary comment about a quotation discrepancy.

Equation (1.8) divides the difference of the two sides by \(a(n)^T\). Distributing this denominator among the factors gives exactly the paper’s row products. Permutation preserves both a row product and every power sum, so merging signed weights preserves \(I\) and every \(D_t\), including \(D_0\). The shift bound in the source applies to the original input. Equations (1.9)–(1.10), (C11)–(C12) and Theorem 1.3 give the moment and scale conventions used here. The \(o(1)\) in (C1) is absolute on the log scale.

For the constant example take \(T=2\), one row of weight one on each side, positive row \((0,0)\), negative row \((-1,1)\), and \(a(n)=1\) for \(n\ge0\). For \(j=-1,0,1\) and \(n\ge1\),

\[
0=0\cdot j-(n+1)^{-2}j^2+(n+1)^{-2}j^2.
\]

The last term is \(o(1)\), \(A=0\) tends to zero, and \(\delta=1/(n+1)>0\) tends to zero. Thus \(D_0=0\), \(D_1=-2\), \(N=1\), and the proposed equivalent is \(2/(n+1)^2\). The actual expression is identically zero, giving ratio zero.

In (4.3) the two sides can have distinct relative errors. After subtraction, those errors contribute on the scale of the individual sides. Also, the factors depending on the shift totals can vary by row, and a signed sum of tail bounds need not be proportional to \(D_0\). In this example (4.4) would give \(2\delta^2(1+o(1))\) for an identically zero expression. The obstruction is therefore present even when all totals agree. [Source proof, §4](https://arxiv.org/html/2609.14295v2#S4)

## 2. General model and coefficient extraction

**PROVED — CORRECT, Theorem 1, lines 33–66.** For fixed \(s\), the shifted model uses \(u+s=u(1+sx^d)\). Dividing by the unshifted model produces the stated factor because \((u+s)^{-1/d}=x/r_s\). For \(1\le j\le h\),

\[
x^{-j}(r_s^j-1)=O(x^{d-j}),
\]

so the exponent is analytic at zero with zero constant term. The power and rational quotients are analytic units on the branches chosen there. For each fixed \(L\), both shifted and unshifted relative errors are \(O_L(x^{dL})\). Division, multiplication and a fixed finite signed sum give \(I=F+O_L(x^{dL})\). This is an absolute error and survives arbitrary cancellation.

To check the source conditions, let \(\ell(u)=\beta\log u+P(u^{1/d})+\log G(u^{-1/d})\), and let \(c>0\) be the top coefficient of \(P\), \(\alpha=h/d\in(0,1)\). The first two derivatives are asymptotic to \(c\alpha u^{\alpha-1}\) and \(c\alpha(\alpha-1)u^{\alpha-2}\), respectively. The third derivative is \(O(u^{\alpha-3})\). Taylor expansion on each fixed shift interval gives the required conditions with \(A=\ell'\), \(\delta^2=-\ell''/2\) eventually. The model errors in the logarithms tend to zero.

For the infinite-support assertion, write \(F_i=M_i e^{B_i}\), where \(M_i\) contains the powers and rational factors. In the field \(\mathcal K\) of line 58,

\[
r_s'=\frac{sx^{d-1}}{r_s^{d-1}},\qquad
\frac{d}{dx}\log(1+sx^d)^\beta
=\frac{\beta dsx^{d-1}}{1+sx^d}.
\]

Thus \(\mathcal K\) is a differential field and \(F_i'/F_i\in\mathcal K\), including for irrational \(\beta\).

Two distinct equal-length multisets differ in the multiplicity of some \(s\ne0\). A loop around one simple zero of \(1+sx^d\) changes just its radical by a primitive \(d\)-th root \(\zeta\). The different nonzero shifts have disjoint zero sets. The loop can avoid the other singularities, since algebraic functions on the finite covering have only finitely many poles and zeros unless identically zero. On return, the difference of the exponents acquires a term with leading Laurent coefficient

\[
(\mathop{\mathrm{mult}}\nolimits_i(s)-\mathop{\mathrm{mult}}\nolimits_j(s))c(\zeta^h-1)x^{-h},
\]

which is nonzero because \(0<h<d\). Its derivative has a pole of order \(h+1\). The logarithmic derivatives of the other factors have at most simple poles. Every radical is unramified at zero on the returned branch, so every nonzero element of \(\mathcal K\) there is \(x^k\) times a meromorphic unit and has logarithmic derivative with at most a simple pole. Hence \(F_i/F_j\notin\mathcal K\).

For completeness, in a shortest dependence \(\sum_i a_iF_i=0\) over \(\mathcal K\), divide by \(a_1F_1\) and differentiate. Multiplying back by \(F_1\) gives coefficients

\[
(a_i/a_1)' +(a_i/a_1)(F_i'/F_i-F_1'/F_1),\qquad i>1.
\]

Minimality makes them all zero. Then each \((a_i/a_1)F_i/F_1\) is a nonzero constant, contradicting the quotient result. Adjoining the zero row once supplies the function \(1\), so a polynomial value of \(F\) would give such a dependence whenever a shifted row survives. Consequently there are infinitely many nonzero Taylor coefficients. Taking \(dL\ge q+1\) proves the asserted two-term expansion. Empty input and the sole all-zero row give the stated exact values.

**PROVED — CORRECT, lines 68–75.** For a row set \(B_i(x)=\sum_{j=1}^L B_{ij}x^j\). Equating coefficients in \((e^{B_i})'=B_i'e^{B_i}\) gives \(tf_{it}=\sum_{j=1}^t jB_{ij}f_{i,t-j}\), \(f_{i0}=1\). An \(O(x^{L+1})\) log error multiplies the bounded row by \(1+O(x^{L+1})\). Thus all coefficients through \(L\) are correct. Existence of later survivors uses the full model.

## 3. Partitions, search depth and effective error

**PROVED — CORRECT, lines 79–97.** I checked the normalization and arithmetic sum against [DLMF 27.14.9–11](https://dlmf.nist.gov/27.14#E9). Differentiating \(\sinh(K\sqrt v/k)/\sqrt v\) gives \((w\cosh w-\sinh w)/(2v^{3/2})\). The arithmetic sum has modulus at most \(k\), with \(A_1=1\). The growing \(k=1\) part equals \(H\) because \(K/(4\pi\sqrt2)=1/(4\sqrt3)\). Its other exponential contributes relative magnitude \((1+1/\mu)e^{-2\mu}/(1-1/\mu)\).

For \(w\ge0\), \(\sinh t\le te^t\) gives \(w\cosh w-\sinh w\le w^3e^w/3\) by integration. The remaining absolute sum before division by \(H\) is at most

\[
\frac{\mu^3 e^{\mu/2}}{6\pi\sqrt2\,v^{3/2}}
\sum_{k\ge2} k^{-3/2}
\le \frac{\mu^3 e^{\mu/2}}{3\pi\sqrt2\,v^{3/2}}.
\]

Dividing gives the second numerator term in lines 92–95. For \(\mu\ge2\), the full bound divided by \(\mu^2e^{-\mu/2}\) is at most \(2(3/8+4/3)<4\). This includes the left boundary and gives errors smaller than every inverse power.

**PROVED — CORRECT, Theorem 2, lines 99–130.** In degree \(j\), expanding \(U_s\) costs at least one \(x\) for each positive or negative power of \(z\) introduced by the exponential or the rational quotient. The other series have rational coefficients for integer shifts. Thus \(C_j(z)\) is Laurent with rational coefficients and exponents in \([-j,j]\). Since \(K=\pi\sqrt{2/3}\) is transcendental, a nonzero such coefficient cannot vanish at \(K\).

Let \(\mathop{\mathrm{ord}}\nolimits\) denote \(x\)-order in \(\mathbb Q(z)[[x]]\). The coefficient of \(x^{2j-1}\) in \(E_i\) is \(\binom{1/2}{j}P_j(i)\). Newton’s identities recover a length-\(T\) multiset from the first \(T\) power sums, including zero entries. Hence distinct rows have \(1\le\mathop{\mathrm{ord}}\nolimits(E_i-E_j)\le D\). Comparison with the zero row gives the same bound for nonzero \(E_i\).

The \(L_j=\partial_z-E_j\) commute, since each \(E_j\) is independent of \(z\). Neither coefficientwise differentiation nor multiplication by \(E_j\) lowers \(x\)-order. Conjugating by \(e^{zE_i}\) replaces \(L_j\) by \(\partial_z+E_i-E_j\). On the target amplitude a competitor operator preserves degree and multiplies the top coefficient by \(E_i-E_j\). On its own amplitude \(L_j^{T+1}\) kills it. After all competitor operators, \(L_i^T\) extracts \(T!\) times the resulting leading coefficient. This proves lines 121–128, since \(w_i\prod r_s^{-2}\) is a unit and the output has order at most \(BD\).

For the next term, multiplication by \(z^r(z-x)^T\) preserves order and makes the subtracted term polynomial in \(z\) of degree at most \(2r+T\). This also covers a surviving zero row. Choose any nonzero \(E_i\). The zero group is killed by \(\partial_z^{2r+T+1}\), and each other nonzero competitor has amplitude degree \(T+r\) after multiplication by \(z^r\). Here the order of application matters for explaining the annihilation. Since the operators commute, on a competitor \(j\ne i\) apply \(L_j^{T+1}\) first to \(z^r V_j e^{zE_j}\), then apply \(L_i^{T+r}\). The first operator reduces its polynomial degree to at most \(r-1\), but the second, conjugated on that competitor, is \((\partial_z+E_j-E_i)^{T+r}\), which need not kill it.

**GAP — OPEN in the printed second-bound argument, line 130.** The sentence “Kill that group by \(\partial_z^{2r+T+1}\) and every other nonzero exponent except \(E_i\) by its \(L_j^{T+1}\)” overlooks the factor \(z^r\) on all competitors. For \(r>0\), order \(T+1\) need not annihilate degree \(T+r\). The following repair proves the **same bound** and changes my overall assessment of the proof as printed to **GAP**.

**PROVED — Repair.** Apply the zero-group and competitor operators to \((z-x)^T(F-C_r(z)x^r)\) before multiplication by \(z^r\). Use the conjugated zero-group operator

\[
\mathcal A=z^{-r}\partial_z^{\,2r+T+1}z^r .
\]

This kills the Laurent zero group, but applying it first can introduce negative powers in the other amplitudes. Instead annihilate the nonzero competitors first with \(\prod_{j\ne i,\ E_j\ne0} L_j^{T+1}\). Those derivatives can lower the Laurent powers of the zero group, so this ordering alone does not justify the stated degree either. A direct bound that always works is to keep the printed input and use \(L_j^{T+r+1}\) for each nonzero competitor. This proves

\[
q\le \bigl(2r+T+1+(m-1)(T+r+1)\bigr)D .
\]

A sharper repair retaining the printed bound uses the special form of the coefficient \(C_r\). In fact each single-shift numerator after clearing the common denominator is regular in \(z\), so the order-\(r\) coefficient of \((z-x)^TF\) has no negative powers. Since \(C_j=0\) for all \(j<r\), this coefficient is exactly \(z^T C_r(z)\). Thus \(z^T C_r(z)\) is polynomial of degree at most \(T+r\). Use the input

\[
(z-x)^T F-z^T C_r(z)x^r .
\]

Its nonzero exponent amplitudes have degree \(T\) and its zero group has degree at most \(T+r\). Its order is generally only \(r+1\), because subtracting this monomial leaves the other terms of \((z-x)^T C_r(z)x^r\). To retain order \(q\), one must handle those terms too. The following argument does so.

For any \(q>r\), the coefficients in degrees \(r,\ldots,q-1\) of \((z-x)^TF\) are the coefficients of \((z-x)^T C_r(z)x^r\). If \(q>r+T\), the degree \(r+T\) coefficient is \((-1)^T C_r(z)\), which must therefore be polynomial in \(z\). In that case use \((z-x)^T(F-C_r(z)x^r)\) directly. Its zero group has degree at most \(T+r\), all nonzero amplitudes have degree \(T\), and the operators \(\partial_z^{T+r+1}\), \(L_j^{T+1}\) for nonzero competitors, and \(L_i^T\) now work. This gives \(q\le (B+r+T+1)D\). If \(q\le r+T\) the printed bound is automatic. The same argument excludes \(q=\infty\). This proves the printed theorem, with a slightly better bound, after correcting its proof.

**PROVED — CORRECT, lines 132–152.** For \(|x|\le R\) let \(w=1+sx^2\). Then \(\Re w\ge h^2\), giving \(\Re\sqrt w=\sqrt{(|w|+\Re w)/2}\ge h\). Consequently \(|1+r_s|\ge1+h\), \(|r_s|\ge h\), and

\[
\left|1-\frac1{r_s}\right|\le\frac{S_*R^2}{h(1+h)}.
\]

The identity \(r_s-1-sx^2/2=-s^2x^4/[2(1+r_s)^2]\) gives the centered exponent bound after summing. The uncentered bound follows from \(|r_s-1|\le |s||x|^2/(1+h)\). The row bound follows on the closed disk, with a removable singularity at zero. Cauchy’s estimate gives the geometric tail. On the real axis the row correction is between \(((1-E)/(1+E))^T\) and its reciprocal. Its deviation from one is at most \(2TE(1+E)^{T-1}/(1-E)^T\le2T(5/3)^TE\). Weighting and summing proves the displayed estimate.

## 4. Moment formulas and examples

**PROVED — CORRECT, lines 156–173.** Expanding \(K(r_s-1)/x\), \(\beta\log(1+sx^2)\) and \(\sum_{h\ge1}g_hx^h((1+sx^2)^{-h/2}-1)\) gives the stated \(L_j\) for the model row. The actual row has the same expansion to every finite order. For \(T=1\), shift degree \(j\) with \(\ell\) factors costs at least \(2j-\ell\ge j\). Degrees below \(N\) vanish. At degrees \(N,N+1\) the only index patterns are \(1^N,1^{N+1},1^{N-2}2\), the last requiring \(N\ge2\). Relative to the leading coefficient, their next-order contributions are \(2\beta N/K\), \(KD_{N+1}/(2(N+1)D_N)\), and \(-N(N-1)/(2K)\). For a forward difference, inclusion-exclusion counts the onto maps from \(N\) or \(N+1\) elements to \(N\) labels. There are \(N!\) bijections and \(N!\binom{N+1}{2}\) maps with one doubled fiber, giving the stated example.

**PROVED — CORRECT, lines 175–199.** Extracting \(e^{SL_1}\) and multiplying the exponential series gives the stated \(H_\nu/\nu!\) terms. The least degree is \(\omega(\nu)\ge3|\nu|\). At length \(N\), only \(L_2^N\) contributes through \(3N+1\). Its relative correction is \(4\beta N/K\), with another \(KS/2\) from the common factor. Shorter products through \(3N\) vanish by hypothesis, leaving their leading coefficients at \(3N+1\) exactly as displayed.

**PROVED — CORRECT, lines 201–208.** For fixed total \(S\), the two shifts are \(S/2\pm v\), with \(v^2=Q/2-S^2/4\). Only even powers of \(v\) survive in \(P_j\). A product of degree less than \(N\) in \(Q\) sums to zero. For \(j=2k\) the excess over three times the degree bound is \(k-1\), and for \(j=2k+1\) it is \(k+1\). Thus only the quadratic and one quartic can enter through \(3N+1\). Since \(P_4=Q^2/2+\) terms of lower degree, the extra relative coefficient is

\[
\frac{N(N-1)}{2}\frac{-5K/128}{K^2/64}
=-\frac{5N(N-1)}{4K}.
\]

At \(N=1\) this term is absent. For partitions, multiplying the bracket coefficient by \(4K\) gives \(2K^2S-N(5N+11)\), nonzero for \(S=0\) and also for nonzero integral \(S\) by transcendence.

**PROVED — CORRECT, lines 210–231.** The order-\(2N\) centered difference applied to \(2^ti^{2t}\) gives zero for \(t<N\) and \(2^N(2N)!\) for \(t=N\). Substitution gives the displayed \(I_N\). Appending zero preserves the products. The added triples have equal totals and equal \(Q=6\), opposite cube sums \(6,-6\), and equal fourth sums. Their signed difference through degree six is

\[
12L_3=\frac{3K}{4}x^5-4x^6+O(x^7).
\]

At \(N=2\) the pair contribution at degree six is \(3K^2/4\), and for \(N>2\) it contributes nothing through six. Thus the new degree-six coefficient is \(\pi^2/2-4>0\) at \(N=2\) and \(-4\) thereafter. Every \(D_t\) is preserved. Padding by zeros preserves this example for every \(T>3\). For \((2,0)-(0,0)\) the log of the first product begins \(Kx-2x^2\), so subtraction gives \(Kx+(K^2/2-2)x^2+O(x^3)\), while \(D_1=4\).

## 5. Sign theorem

**PROVED — CORRECT, lines 235–261.** The weighted sums of \(1,P_2,P_3,P_4,P_2^2\) are \(0,0,6,12,24\). Thus through degree seven the expression is \(6L_3+12L_4+12L_2^2\). The relevant expansions are

\[
\begin{aligned}
L_2&=-Kx^3/8+x^4/2+O(x^5),\\
L_3&=Kx^5/16-x^6/3+5x^7/(16K)+O(x^8),\\
L_4&=-5Kx^7/128+O(x^8).
\end{aligned}
\]

They give \(C_5=3K/8,\ C_6=3K^2/16-2,\ C_7=15/(8K)-63K/32\), with \(|C_7|<6\).

At \(n=4097\), \(u>4096\), so \(x<1/64\) throughout the infinite range. For \(R=1/2\), \(h=1/\sqrt2>2/3\), \(K<3\), and \(P_2\le6\), the exponent bound is at most \(18/[16(5/3)^2]<1/2\). The single prefactor is at most \(2(1+(1/6)/((2/3)(5/3)))<7/3\). Thus \(B_R<26\). From \(K\in(5/2,3)\) and \(|s|\le2\) we have \(2/x\le\mu_s\le4/x\). For \(y=1/x\ge64\), \(y^9e^{-y}\) decreases and \(64^9e^{-64}<64^9/2^{64}=1/1024\). Hence \(E\le64x^{-2}e^{-1/x}\le x^7/16\), which also verifies the hypothesis \(E\le1/4\).

After division by \(x^7\) the geometric tail factor is \(256x/(1-2x)\le256/62\). The total bound is

\[
6+156\frac{256}{62}+156\frac{28}{16}
=\frac{28617}{31}<1000.
\]

Therefore \(J/x^5\ge3/4-2/64-1000/4096=243/512>0\). The analytic and finite ranges meet without a missing integer.

**COMPUTED — CORRECT, lines 263–275 and `programs/sign.py` lines 4–40.** I independently used the generalized pentagonal recurrence, with \(p(0)=1\), \(p(t)=0\) for \(t<0\), and

\[
p(n)=\sum_{k\ge1}(-1)^{k+1}
\left[p\!\left(n-\frac{k(3k-1)}2\right)
+p\!\left(n-\frac{k(3k+1)}2\right)\right].
\]

It follows by multiplying the generating function by Euler’s product and equating coefficients. [DLMF 27.14.3–4](https://dlmf.nist.gov/27.14#E3)

I computed through \(4098\) and compared the exact numerator with zero for every \(1\le n\le4096\). The negative set was exactly \(\{2j+1:0\le j\le56\}\). The numerator at \(113\) was \(-62018710732252652320\), at \(114\) it was \(10545831997363501426622\), and at \(115\) it was \(503266668346282054042\). There were no ties. The supplied largest-part recurrence includes \(p(0)\) and \(p(4098)\), and ascending updates allow repeated parts. Its divisor-sum cross-check follows by applying \(t\,d/dt\) to the logarithm of the generating product. Both supplied tables agreed on rerun.

## 6. Programs and independent checks

**PROVED — CORRECT, lines 279–286 and `programs/series.py` lines 6–49.** Up to a constant, \(H(v)=e^{K\sqrt v}(K\sqrt v-1)v^{-3/2}\). Setting \(t=\sqrt v\) transforms the asserted equation into \(H_{tt}+4H_t/t-K^2H=0\), which follows by differentiating \(e^{Kt}(Kt-1)t^{-3}\). Differentiating the equation in \(v\) \(j\) times gives

\[
vH^{(j+2)}+(j+5/2)H^{(j+1)}-K^2H^{(j)}/4=0.
\]

Using \(1/u=16y(b')^2\) gives the printed recurrence. Direct logarithmic differentiation gives \(D'_1=2yb'(1-12b'+48(b')^2)\). The recurrence raises the minimum order by at least two relative to \(D'_j\) and increases the \(y\)-degree by at most two for the same shift in order. Products preserve the degree bound, and division by \(1-4b'\) adds no \(y\)-degree. Thus interpolation with \(L+1\) distinct values is sufficient.

**COMPUTED — CORRECT, line 288 and `programs/series.py` lines 51–87.** My independent program used \(x=Kt,\ y=K^2\) and multiplied the truncated series

\[
\exp\!\left(\frac{\sqrt{1+syt^2}-1}{t}\right)
\frac{(1+syt^2)^{-1}-t(1+syt^2)^{-3/2}}{1-t}.
\]

I used rational binomial coefficients and the finite exponential sum through the target degree. At degree \(k\) the \(y\)-degree is at most \(k\), since each positive binomial index \(j\) in the exponent costs \(2j-1\ge j\) powers of \(t\). I checked \(y=0,\ldots,L\) for each target degree \(L\) after rescaling the displayed formulas. All coefficients passed for forward differences through \(N+1\) and pairs through \(3N+1\) for \(1\le N\le8\), \(S=-3,0,2,5\) for pairs, the centered skew modification for \(2\le N\le8\) through six, \(J\) through seven, and the unequal-total example through two.

**COMPUTED — CORRECT within the tested range, line 288 and `programs/isolation.py` lines 7–41.** My independent counts of distinct first-\(T\) moment vectors for multisets over \([-3,3]\) were \(7,28,84,210,462\) for lengths \(1,\ldots,5\). For the operator tests I applied each factor directly to the amplitude by \(p\mapsto p'+(E-\lambda)p\), checking the entire resulting polynomial for all 15 combinations of \(T=1,\ldots,5\) and \(r=0,1,4\). The target and both annihilations passed, and shortening either competitor operator gave a nonzero constant at zero.

**GAP — PROVED limitation of the finite test, `programs/isolation.py` lines 29–39 and paper line 130.** The test constructs the competitor as `other = amplitude([3]*T)` while the target has \(r\) leading zero coefficients prepended. In the printed second search argument the competitor also carries \(z^r\). For \(T=1,r=1\), take \(x=1\), target radical 2 and competing radical 3. The latter amplitude with the required factor is \(z(3z-1)/27\), and its exponent is 2. Applying \((\partial_z-2)^2\) leaves \(2e^{2z}/9\). The remaining \(\partial_z^4(\partial_z-1)^2\) gives \(32e^{2z}/9\), nonzero even at zero. Thus the test as supplied passes a different amplitude in this case. The repair above removes the extra factor from every row when isolation is needed.

**COMPUTED — CORRECT, release manifest and saved output.** All nine listed SHA-256 digests matched. I executed the three supplied programs sequentially with assertions enabled and compared their full stdout with `output/series.txt`, `output/isolation.txt` and `output/sign.txt`. All matched exactly. The sign certificate with 5000 in place of 1000 has negative lower bound, as claimed.

## What failed

**GAP — PROVED, overall verdict correction.** My initial **CORRECT** assessment overlooked the degree of the nonzero competitors at line 130. The overall verdict for the manuscript as printed is **GAP**. Theorem 2 itself is true by the repair above. The failed step is confined to its second bound and the associated choice of test amplitude. The first bound, existence theorem, partition error estimates, examples and sharp sign decision stand independently.

A replacement for line 130 is as follows.

> If \(q\le r+T\), the desired bound holds immediately. Otherwise, allowing \(q=\infty\), the coefficient of \(x^{r+T}\) in \((z-x)^TF\) is \((-1)^TC_r(z)\). The representation in lines 114–117 makes this coefficient polynomial in \(z\), so \(C_r(z)\) is polynomial of degree at most \(r\). Apply \(\partial_z^{r+T+1}\) to kill the zero group in \((z-x)^T(F-C_r(z)x^r)\), apply \(L_j^{T+1}\) for all other nonzero competitors of a fixed nonzero \(E_i\), and apply \(L_i^T\). The output is \(T!w_i e^{zE_i}\prod_{s\in s_i}r_s^{-2}\) times \(E_i^{r+T+1}\) and the factors \((E_i-E_j)^{T+1}\) for the killed nonzero competitors. It is nonzero of order at most \((B+r+T+1)D\). No operator lowers the input order \(q\), proving the second bound and finiteness.

## What I did not check

**OPEN.** I did not determine the optimal search depth, construct a zero test for arbitrary real model parameters, or establish terms beyond the precision of a finite log expansion. I did not review unrelated results of the source, audit the historical search record in lines 292–294, or run the shell wrapper itself. I verified its manifest and program outputs separately.
