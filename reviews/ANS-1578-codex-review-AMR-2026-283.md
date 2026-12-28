# Independent referee report on *When can a constant phase beat an inner function in Hardy space?*

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-283](../papers/hardy-phase-comparison/paper.md) in a separate session of the same kind of system as the author. The reviewer confirmed the prescribed inner function theorem and both examples. A subsequent search found Søvik’s earlier counterexamples. The referee’s scope comments describe the draft before that discovery. The attribution was corrected after review. The revised text, including the strict convexity argument, was not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict or supplied where absent. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `6bca9aad30c1a4cb20a07ac1d775bbccd6a1d4d719ed81e98f13ebe2eec20050`.

CORRECT

**PROVED — CORRECT.** The theorem and abstract hold with the stated quantifiers. For every prescribed nonconstant inner \(J\), the comparison holds for every admissible \(f\) exactly at \(p=2\). At each other \(1<p<\infty\), the construction gives a single bounded analytic \(f\) with \(f(0)=1\) that reverses the inequality strictly against **every** phase. The quadratic example works on the entire closed interval \([63/16,65/16]\). The alternative cubic works on both sides of two.

**COMPUTED — CORRECT.** All nine files listed in `SHA256SUMS` matched their digests. I ran the three supplied programs sequentially and obtained byte-for-byte agreement with all three recorded outputs. Independent exact calculations reproduced the claimed values and the failing controls.

**OPEN — Scope of this report.** The unrestricted scalar comparison and the location of zeros of optimal polynomial approximants remain undecided by these arguments. The paper accurately states this limitation.

Line references below refer to `paper.md`, version 1, dated 2026-12-27, unless a different file is named.

## 1. Source, quantifiers and abstract

**PROVED — CORRECT, lines 9 and 13–35, 175, 181.** I compared the definitions and statements with Bénéteau et al., printed pp. 2 and 11–12. The source uses normalized circle measure, \(1<p<\infty\), \(f\in H^p\) with \(f(0)\ne0\), and any nonconstant inner \(J\). Conjecture 4.3 requires a unimodular constant and a strict inequality. The extra hypothesis \(J(0)\ne0\) belongs to Proposition 4.2. That proposition allows any nonzero complex constant and uses a weak inequality. The paper preserves these distinctions. I also checked the bibliographic record. [Source definitions](https://arxiv.org/pdf/2511.08000v2#page=2) · [Propositions 4.1–4.2](https://arxiv.org/pdf/2511.08000v2#page=11) · [Conjecture 4.3](https://arxiv.org/pdf/2511.08000v2#page=12) · [Journal record](https://doi.org/10.4153/S0008414X26102065)

The notation \(c_f\) could suggest a choice independent of \(J\). At two the proof gives exactly such a choice. At every other exponent the counterexample defeats even a choice depending on both \(f\) and \(J\). For fixed \(f\), the reverse triangle inequality gives

\[
\big|\|1-cf\|_p-\|1-df\|_p\big|\le |c-d|\|f\|_p.
\]

The phase minimum therefore exists. The abstract makes no stronger assertion than the theorem and the two examples prove.

## 2. Quadratic example and closed interval

**PROVED — CORRECT, lines 39–65.** For

\[
f=(1-z/2)(1+4z),\qquad J=\frac{1-2z}{2-z},
\]

the pole of \(J\) is outside the closed disk, and \(|1-2z|=|2-z|\) on the circle. Its zero at \(1/2\) makes it nonconstant. Multiplication gives \(f=1+7z/2-2z^2\) and \(Jf=1/2+z-4z^2\).

An independent calculation uses the squared residuals directly. For a polynomial \(P\), orthogonality gives \(\|P\|_4^4=\sum_j|[z^j]P^2|^2\). Here

\[
(1-Jf)^2=\tfrac14-z+5z^2-8z^3+16z^4,
\]

so the fourth power is \(5537/16\). The coefficients of \((1-cf)^2\) are

\[
(1-c)^2,\quad -7c(1-c),\quad 4c+\tfrac{33}{4}c^2,\quad -14c^2,\quad 4c^2.
\]

Writing \(x=\Re c\), their squared moduli sum to

\[
4(1-x)^2+98(1-x)+16+\frac{1089}{16}+66x+196+16
=\frac{5793}{16}+32(1-x)+4(1-x)^2.
\]

Since \(1-x\ge0\), equality with the minimum requires \(c=1\). The least fourth-power gap is \(256/16=16\).

I also checked the intermediate expansion in lines 51–58. Squaring \(1+|u|^2-u-\bar u\) gives the common part \(1+4\int|u|^2+\int|u|^4\), the linear contribution \(-4\Re\int(u+u^2\bar u)\), and \(2\Re u(0)^2\). For real coefficients \(b,d,e\), the mean of \(u^2\bar u\) is \(b^3+2bd^2+e(d^2+2be)\). Substitution gives the reported means \(10,109/8\), and multiplication by a phase changes the first to \(10c\). The coefficients of \(f^2\) give \(1+4(69/4)+556? \) only if the square norm is miscomputed. Explicitly,

\[
\|f^2\|_2^2=1+49+\frac{1089}{16}+196+16=\frac{5281}{16},
\qquad
C=1+4\cdot\frac{69}{4}+\frac{5281}{16}=\frac{6401}{16}.
\]

**PROVED — CORRECT, lines 67–78.** Let \(A=1-Jf,\ B=1-cf,\ U=5537/16,\ V=5793/16\). The coefficient bounds are \(11/2\) for \(A\) and \(2+7/2+2=15/2\) for \(B\), both below eight. Also \(U,V>4^4\). For \(0\le s\le1/16\), the pointwise bound on \(A\) and monotonicity of probability-space norms for \(B\) give

\[
\frac{\|A\|_{4+s}^{4+s}}{\|B\|_{4+s}^{4+s}}
\le\frac{8^sU}{V^{1+s/4}}\le 2^s U/V.
\]

For the other direction, monotonicity for \(A\) and \(|B|^4\le 8^s|B|^{4-s}\) give

\[
\frac{\|A\|_{4-s}^{4-s}}{\|B\|_{4-s}^{4-s}}
\le\frac{U^{1-s/4}}{8^{-s}V}\le 2^s U/V.
\]

This proof also applies at zeros of \(B\). Now \(22\cdot256=5632>5537\), so \(V/U>23/22\). The degree-zero through degree-three terms of the binomial expansion of \((23/22)^{16}\) sum to \(214? /10648\) when expressed over a common denominator. Directly, their excess over two has numerator

\[
-22^3+16\cdot22^2+120\cdot22+560=296>0.
\]

Thus \(2^{1/16}<V/U\), with strict room at both endpoints. The estimate is uniform in \(c\).

## 3. The prescribed inner function

**PROVED — CORRECT, lines 82–86.** The Poisson representation bounds \(|J|\) by one, and the maximum principle gives \(|a|<1\) for \(a=J(0)\). If \(b=f(0)\ne0\), then \(c=\bar b/|b|\) satisfies \(cb=|b|\). Both multipliers preserve the boundary modulus of \(f\), and the means of \(Jf,cf\) are \(ab,cb\). Subtracting the squared norms yields

\[
2(|b|-\Re(ab))\ge2|b|(1-|a|)>0.
\]

This works for every admissible \(H^2\) function.

**PROVED — CORRECT, lines 88–103.** Fix \(p\ne2\) in the stated range. Write \(s=2/(p-2)\), \(h=1+zJ/2\), \(g=zh^s\), and \(M=2^{|s|}\). The disk \(|h-1|\le1/2\) lies in the right half-plane, so the stated logarithm gives a single analytic power even for negative or nonintegral \(s\). Since \(1/2\le|h|\le3/2\), one has \(g\in H^\infty\), \(g(0)=0\), and \(M^{-1}\le |g|\le M\) almost everywhere on the circle.

There \(s(p-2)=2\), and hence

\[
Q=g|g|^{p-2}=zh^{s+1}\bar h
=zh^{s+1}+\tfrac12\bar J h^{s+1}.
\]

To check the term involving the conjugate, put

\[
F(w)=\frac{(1+w/2)^{s+1}-1}{w},\qquad F(0)=\frac{s+1}{2}.
\]

This is analytic on \(|w|<2\) and bounded on \(|w|\le1\). With \(L=F(zJ)\), one gets \(h^{s+1}=1+zJL\). Thus \(\bar J h^{s+1}=\bar J+zL\) almost everywhere. The two analytic terms with a factor \(z\) have mean zero. Multiplication by \(J\) instead gives \(JQ=zJh^{s+1}+h^{s+1}/2\). Consequently

\[
\int Q\,dm=\bar a/2,\qquad \int JQ\,dm=1/2.
\]

These arguments cover \(a=0\) and inner functions without continuous boundary extensions.

**PROVED — CORRECT, lines 105–111.** In real coordinates the Hessian of \(\Phi(w)=|w|^p\) at \(w\ne0\) is

\[
p|w|^{p-2}I+p(p-2)|w|^{p-4}ww^{\mathsf T}.
\]

Its eigenvalues are \(p(p-1)|w|^{p-2}\) and \(p|w|^{p-2}\). Along \(w+uv\), \(0\le u\le t\), the change in radius is at most \(2t\le1/(2M)\). The entire segment lies in the annulus \([1/(2M),2M]\) in radius. In particular the negative exponent when \(1<p<2\) causes no singularity. Both eigenvalues lie between zero and \(pD\) for \(D=\max(1,p-1)(2M)^{|p-2|}\). Integrating the second derivative against \(t-u\) gives a remainder between zero and \(pD|v|^2t^2/2\le2pDt^2\).

**PROVED — CORRECT, lines 113–142.** Take

\[
R=4M+\frac{8D}{1-|a|},\qquad t=R^{-1},\qquad f=1+Rg.
\]

Both required upper bounds on \(t\) hold. For \(K=J\) or a phase \(c\),

\[
-\frac{\bar K}{R}(1-Kf)=g+t(1-\bar K)
\]

almost everywhere. The real differential at \(g\) in direction \(1-\bar K\) is \(p\Re((1-K)Q)\). In the difference of the scaled phase and inner norm powers, the linear term is therefore \(pt\Re\int(J-c)Q\,dm\). The phase remainder is nonnegative, while the inner remainder is at most \(2pDt^2\). Hence

\[
R^{-p}\big(\|1-cf\|_p^p-\|1-Jf\|_p^p\big)
\ge \frac{pt}{2}(1-\Re(c\bar a))-2pDt^2
\ge \frac{pt}{4}(1-|a|).
\]

Multiplying by \(R^p\) proves the claimed uniform positive gap. The same \(f\) works for the whole phase circle and has value one at zero. Although \(M\) can grow without bound as \(p\to2\), it is finite at each exponent under consideration. The theorem requires no common scale across exponents or inner functions.

## 4. Cubic alternative

**PROVED — CORRECT, lines 144–152.** Set \(g=z+z^3,\ f=1+Rg,\ J=\sigma z\) with \(\sigma=\mathop{\mathrm{sgn}}\nolimits(p-2)\). Multiplication by \(-\bar c\) turns the phase residual into \(Rg+d\) with \(d=1-\bar c\). The transformation \(z\mapsto-z\) preserves measure and negates \(g\). Averaging gives the mean of \(|Rg+d|^p\) and \(|Rg-d|^p\), which by convexity is at least \(\int|Rg|^p\,dm\). The phase \(c=1\) attains this value.

**PROVED — CORRECT, lines 154–163.** The substitution \(w=z^2\) preserves normalized circle measure. With \(x=\Re w\) and \(y=|1+w|^2=2+2x\),

\[
\Re(w+w^2)=(1+x)(2x-1)=\tfrac12 y(y-3).
\]

Conjugation symmetry cancels the imaginary part. For \(1<p<2\) the product at \(w=-1\) is interpreted by continuity, since its absolute value is \(|1+w|^{p-1}\). Thus the integral in line 157 equals \((C_{p+2}-3C_p)/2\). Writing \(I_p=\int_0^{\pi/2}\cos^p u\,du\), integration by parts gives

\[
I_{p+2}=(p+1)(I_p-I_{p+2}).
\]

Since \(C_p=2^{p+1}I_p/\pi\), the ratio is \(4(p+1)/(p+2)\). The integral is therefore \((p-2)C_p/[2(p+2)]\).

**PROVED — CORRECT, lines 165–171.** The map \(u\mapsto |u|^p\) has derivative zero at the origin for \(p>1\). For \(|t|\le1\), the argument of this map has modulus at most four and its velocity has modulus at most two. The derivative bound \(2p4^{p-1}\) justifies differentiation under the integral. The mean of \(g|g|^{p-2}\) vanishes by oddness, so

\[
H'(0)=-p\sigma\Re\int zg|g|^{p-2}\,dm
=-\frac{p|p-2|}{2(p+2)}C_p<0.
\]

By the definition of derivative, \(H(t)<H(0)\) for all sufficiently small positive \(t\). Taking \(t=1/R\) proves the assertion for every sufficiently large \(R\), including the case \(1<p<2\) where the sign of \(J\) reverses.

## 5. Scope and reproducibility

**PROVED — CORRECT, line 175.** The quadratic satisfies \(\|f\|_\infty\le1+7/2+2=13/2\). Thus \(\|1-f/10\|_4\le33/20<4<\|1-Jf\|_4\). This scalar satisfies the comparison in the hypothesis of Proposition 4.2 for this pair. The phase reversal alone gives no conclusion about zeros of optimal polynomial approximants.

For a fixed bounded admissible pair, the phase gap in norm powers is jointly continuous in \((p,c)\) near \(p=2\) by dominated convergence, using the bound \((1+\|f\|_\infty)^3\) for \(p\in[3/2,3]\). At two the minimum gap is positive by lines 82–86. Compactness thus gives a neighborhood where the gap stays positive for all phases. This neighborhood may depend on the pair.

**COMPUTED — CORRECT, line 177 and `README.md` lines 8–14.** I independently expanded the original fourth powers as Laurent polynomials with \(\bar z=z^{-1}\), \(\bar c=c^{-1}\). The constant coefficients were

\[
\frac{5537}{16},\qquad
c^2-20c+\frac{6401}{16}-20c^{-1}+c^{-2}.
\]

I also computed the root-of-unity averages of the inner residual for periods \(1\) through \(10\). The values multiplied by 16 were \(2401,8521,4961,5665\), followed by \(5537\) for every period from 5 through 10. Exact rational comparisons gave \((23/22)^{16}>2\) and \((5793/5537)^8<2\).

**PROVED — CORRECT, `programs/quadratic.py` lines 6–59 and 61–76.** Pairing conjugate nodes cancels sine terms, leaving a polynomial in \(\Re z\) of degree at most four. The five weighted moments are \(1,0,1/2,0,3/8\). The nodes lie on the circle after division by five. The two branches scale the residuals by 250 and the double counting of conjugates gives denominator \(4608\cdot250^4\). Real coefficients give symmetry under \(c\mapsto\bar c\) after integration, so phase degree at most two reduces to a quadratic in \(\Re c\). Five distinct real parts suffice. The ordered quadruple differences lie in \([-4,4]\), so periods 5 and 9 are exact. At period 4 the two extra contributions total \(2\cdot1^2\cdot8^2=128\). The failed test at \(1/8\) concerns the sufficient bound alone.

**COMPUTED — CORRECT, `programs/moments.py` lines 4–55.** For \(J=i(1-2z)/(2-z)\) I used formal division of the locally shifted numerator and denominator of the integrand divided by \(z\), extracting the coefficient of degree \(-1\) at \(0\) and \(1/2\). For every \(s\in\{-6,-4,-3,1,2,4,8\}\) I obtained \((\int Q,\int JQ)=(-i/4,1/2)\). These correspond respectively to \(p=5/3,3/2,4/3,3,4,5/2,9/4\). I also checked \(s=-2\), which gives the endpoint \(p=1\) solely as an algebraic control. For \(p=4,\ c=i\), the phase fourth power minus the inner fourth power was \(-1/2\) at \(R=1\) and \(934577149/2\) at \(R=776\).

**PROVED — CORRECT, `programs/moments.py` lines 11–26, 29–40 and 57–66.** The reflected \(h\) is \(1-i(z-2)/(2z(2z-1))\). Negative powers of \(h\) introduce no poles in the closed disk because \(|h|\ge1/2\) there. The reflected rational residuals in the fourth-power test have possible interior poles only at zero and \(1/2\). The code divides out the full pole multiplicity and uses the correct derivative and factorial for the residue. The nonreal \(a=i/2\) distinguishes \(a/2\) from \(\bar a/2\). The two symbolic Hessian directions agree with the real Hessian above.

**COMPUTED — CORRECT, `programs/powers.py` lines 17–34.** Independent exact integration gave the following unscaled differences \(\|1-f\|_4^4-\|1-z^mf\|_4^4\) for \(f=1+Rz(1+z^{m+1}/2)\).

| \(m\) | \(R=1\) | \(R=392\) |
|---:|---:|---:|
| 1 | \(-10\) | \(118937498\) |
| 2 | \(-14\) | \(118935930\) |
| 3 | \(-14\) | \(118935930\) |

The output at \(R=1\) uses denominator 16 because the code doubles the residual coefficients before taking fourth powers.

**PROVED and COMPUTED — CORRECT, `programs/powers.py` lines 36–53.** On the circle, multiplying the perturbed cubic by \(z\) gives \(P=z^2+z^4+t(z-\sigma)\). For \(p=2k\), Parseval identifies the integral with the sum of squared coefficients of \(P^k\). The program propagates \(P^k\) and its derivative at zero by the product rule. The derivative may be padded with zeros, so the shorter dot product loses no nonzero term. Independently, the Fourier coefficients of \(|1+w|^{2k-2}\) give the slope

\[
-2k\sigma\left[\binom{2k-2}{k}+\binom{2k-2}{k+1}\right],
\]

with out-of-range coefficients zero. I checked both signs for every \(k=1,\ldots,32\) against the formula in lines 48–52. Only \(k=1\) gave zero.

**COMPUTED — CORRECT, `README.md` line 10 and `run_checks.sh` lines 1–13.** I verified all nine SHA-256 entries and executed `quadratic.py`, `moments.py` and `powers.py` sequentially under Python 3.9.6 with SymPy 1.14.0. All three outputs matched the recorded files byte for byte. I used in-memory output capture to respect the read-only release folder.

## What failed

**COMPUTED.** The deliberate small-scale examples give negative gaps as shown above. Period 4 aliases the fourth harmonic, and doubling the interval half-width defeats the paper’s sufficient estimate. The supplied false-slope, conjugation and sign controls behaved as described. None of these failures affects a claimed theorem.

My first independent residue calculation omitted exterior poles introduced by negative powers of \(h\). I discarded that result and recomputed using the two interior poles, whose completeness follows from the disk bound on \(h\). The corrected calculation passed all listed cases.

## What I did not check

**OPEN.** I did not determine the largest interval for the quadratic pair, settle the unrestricted scalar comparison, or resolve the zero question for optimal polynomial approximants. I checked the relevant definitions and Section 4 against arXiv v2 and the journal metadata. I did not audit all proofs in the source, compare the full typeset journal text, or reproduce the historical search log in `README.md` lines 16–22. I inspected the shell wrapper and verified its manifest, program runs and output comparisons separately. I did not execute its temporary-directory creation and cleanup inside the read-only release folder.
