# Referee report on *Endpoint zeros of even period polynomials at level 16*, before publication edits

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-310](../papers/level-16-endpoints/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer checked the trace argument, reproduced both outputs and independently tested the paths and moments. The reviewer checked the weight ranges and gave an independent interior count for the negative sign. The reviewer’s independent argument for the positive-sign interior count was incomplete. The paper uses the published interior counts for both signs. The source’s SageMath computations were not rerun. No proof repair was required. The weight-range clarification and other publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is standardized above the verdict. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `d48506536aa9ca3fbd8d4f0f2044d8ed24bbccccc4af7ed569bfaf6771e360ae`.

CORRECT

**PROVED — CORRECT.** The two level-8 traces give the required signs on the entire trivial-character newspace. Splitting the two paths at their respective cusps then proves both endpoint zeros. The negative Fricke sign gives the claimed square divisibility. This resolves the assertion in [Ko, Mackenzie, Ross and Xue, Conjecture 2.2](https://arxiv.org/pdf/2408.05670v2).

**PROVED — CORRECT.** The circle conclusion for newforms of even weight \(k\ge12\) and the exact negative-sign multiplicities hold. The citation at `paper.md:65` should distinguish the finite and analytic ranges of the source. I give an independent proof below covering both ranges.

**PROVED — CORRECT.** The theta examples and the oldform control have the stated levels, signs and normalized polynomials.

**COMPUTED — CORRECT.** Both supplied programs reproduced their saved outputs. Independent exact path tests covered all 63 even weights from 2 through 126. Independent numerical integrations covered all 12 newspace examples and the oldform.

## 1. Source, quantifiers and normalization — PROVED, CORRECT

`paper.md:9–27, 96–97`. I compared the statement with Section 1, equation (1.1), Remarks 1.5–1.6 and Section 2 of the [version 2 preprint](https://arxiv.org/pdf/2408.05670v2). The [journal record](https://www.sciencedirect.com/science/article/pii/S0022247X25009709) agrees with the bibliographic identification.

Conjecture 2.2 concerns every level-16 newform on \(\Gamma_0(16)\) and both points \(\pm1/4\), without a lower bound of 12 on the weight. The sign in Lemmas 2.1 and 2.3 is the Fricke eigenvalue. The paper uses that sign consistently. Its extension of the vanishing statement to the full newspace follows from the argument below. The later circle assertion retains the newform and weight restrictions.

Write \(w=k-2\). For \(0\le h\le w\), substitution \(z=iy\) gives
\[
\int_0^{i\infty}f(z)z^h\,dz
=\frac{i^{h+1}h!}{(2\pi)^{h+1}}L(f,h+1).
\]
Indeed the Mellin integral agrees with the Dirichlet series times its gamma factor in a right half-plane. At zero the transformation to the cusp at infinity gives \(O(y^{-k}e^{-c/y})\), and at infinity there is exponential decay. These bounds continue the Mellin integral to all the arguments used here. Expansion of \((z-X)^w\) now gives
\[
P_f(X)=-\frac{w!}{(2\pi i)^{w+1}}
\sum_{j=0}^{w}\frac{(2\pi iX)^j}{j!}L(f,w+1-j).
\]
In particular the even polynomial of the source is \(-iE_f\), and the odd polynomial is \(P_f-E_f\). The factor of \(i\), the sign of the argument and the factorials all agree. In odd weight the action of \(-I\) forces the form to vanish.

## 2. The two traces — PROVED, CORRECT

`paper.md:31–45`. Let \(\Gamma=\Gamma_0(16)\), \(H=\Gamma_0(8)\), \(D=\mathop{\mathrm{diag}}\nolimits(2,1)\). The two relevant larger groups are \(H\) and \(D^{-1}HD\).

For a proper divisor \(M\mid16\) and a degeneracy map \(h(z)\mapsto h(dz)\) with \(d\mid16/M\), either \(Md\mid8\) or \(Md=16\). In the latter case \(2\mid d\) and \(h((d/2)z)\) belongs to level 8. This proves the asserted oldspace description, including the dilations from levels \(1,2,4\).

For \(H\), right multiplication by \(L_8\) adds \(8d\) to the lower left entry of a matrix with odd \(d\). Thus the two left cosets are \(\Gamma\) and \(\Gamma L_8\). Conjugating \(\Gamma\) by \(D\) gives precisely the matrices of \(H\) with even upper right entry. Right multiplication by \(U_1\) changes that parity since the upper left entry is odd. Conjugating back gives the representatives \(I,U_{1/2}\). With the stated slash convention the cusp forms of the second overgroup are exactly \(h|_kD=2^{k/2}h(2z)\).

For either overgroup \(K\), write \(A\) for its nonidentity representative. Right multiplication permutes the two left cosets, so \(F=f+f|_kA\) is invariant under \(K\) and cuspidal. If \(g\in S_k(K)\), invariance of the Petersson integrand under simultaneous slashing and the two-domain decomposition give
\[
\langle F,g\rangle_K=\langle f,g\rangle_\Gamma
\]
for unnormalized products. For new \(f\), take \(g=F\) to get \(F=0\). Conversely, vanishing of both traces implies orthogonality to both oldspace summands. Consequently
\[
f|_kL_8=-f,\qquad f|_kU_{1/2}=-f
\]
characterize the newspace here. No individual Hecke eigenvector assumption enters.

## 3. Path splitting and endpoint identity — PROVED, CORRECT

`paper.md:47–61`. Put \(x=1/4\) and \(s=\pm1\). The images of the ordered pair \((0,\infty)\) under \(L_{4s}\) and \(U_{sx}\) are respectively \((0,sx)\) and \((sx,\infty)\). This checks both orientations, including the negative endpoint.

At a rational cusp use a determinant-one matrix taking infinity to that cusp. In its parameter the transformed integrand is a slashed cusp form times a polynomial of degree at most \(w\), since the denominator has exponent \(w+2=k\). The two incident geodesics become vertical near infinity. A horizontal segment joining them has bounded length and integral tending to zero by exponential decay. Applying Cauchy's theorem to the truncated triangle proves the path replacement.

On the first edge,
\[
z-sx=\frac{-sx}{4su+1},\qquad dz=(4su+1)^{-2}du.
\]
The factor \((-sx)^w=x^w\) is independent of \(s\). On the second edge \(z-sx=u\). Hence
\[
P_f(sx)=x^w\int_0^{i\infty}(f|_kL_{4s})(u)\,du
+\int_0^{i\infty}(f|_kU_{sx})(u)u^w\,du.
\]
The right action and the identities \(L_4=L_8L_{-4}\), \(U_x=U_{1/2}U_{-x}\) give opposite integrands in each pair. Thus \(P_f(x)+P_f(-x)=0\), and evenness gives both zeros. Substituting \(x\) in the expansion verifies the equivalent identity
\[
\sum_{j=0}^{w/2}\frac{(-1)^j(\pi/2)^{2j}}{(2j)!}
L(f,k-1-2j)=0.
\]
At \(k=2\) the two integrals still belong to separately transformed forms. The argument yields the zero constant polynomial, which satisfies the divisibility assertion as well.

## 4. Fricke symmetry and multiplicity — PROVED, CORRECT

`paper.md:63`. For \(W=\left(\begin{smallmatrix}0&-1\\16&0\end{smallmatrix}\right)\) the eigenvalue equation gives \(f(-1/(16u))=\epsilon 4^ku^kf(u)\). Substitution in the integral reverses its orientation. The derivative contributes \(1/(16u^2)\), and the power of \(u\) cancels because \(k=w+2\). This yields
\[
P_f(X)=-\epsilon(4X)^wP_f(-1/(16X)).
\]
For \(\epsilon=-1\) the even part satisfies \(E_f(X)=(4X)^wE_f(1/(16X))\). At either fixed point \(t=\pm1/4\), the inner map has derivative \(-1\). Hence
\[
2E_f'(t)=\frac{w}{t}E_f(t)=0.
\]
The two distinct linear factors therefore each divide with multiplicity at least two. This proves \((1-16X^2)^2\mid r_f^+\). The paper correctly reserves exact multiplicity for the degree-count argument.

## 5. Circle consequence and the lower weight boundary — PROVED, CORRECT

`paper.md:65, 92, 96`. Section 3 of the source identifies the relevant imaginary and real parts. Section 6, Cases 6 and 7, concludes with \(m-1\) and \(m-2\) distinct interior zeros respectively, where \(m=(k-2)/2\). **The analytic cases at level 16 start at \(k=36\)** by Proposition 5.2. The opening paragraph of Section 6 assigns \(12\le k<36\) at this level to a computer check. Remark 1.6(1) also describes the intended implication for level 16. I would add the weight split to line 65 to make the dependency explicit. [Source, Sections 3, 5 and 6](https://arxiv.org/pdf/2408.05670v2)

Here is an independent proof of the required counts that also handles the finite range. It uses the standard newform Euler factors and Deligne bound used in the source's Lemma 5.1.

Normalize \(a_f(1)=1\), put \(m\ge5\), and set \(c=\pi/2\). Write
\[
Q(Z)=\sum_{0\le j\le m/2}'(-1)^j C_j Z^j,\qquad
C_j=\frac{c^{2j}}{(2j)!}L(f,2m+1-2j),
\]
where the prime halves the last term if \(2j=m\). Below, use \(D_j\) for the coefficient magnitude with its sign from \(L\) retained, so \(D_j=C_j\) except \(D_{m/2}=C_{m/2}/2\) when \(m\) is even. Set \(A=D_0,\ B=D_1,\ C=D_2\).

The coefficients are real by trivial character and newform normalization. By the expansion and Fricke symmetry, the even polynomial at \(X=e^{i\theta}/4\), up to a nonzero constant and the factor \(e^{im\theta}\), is twice \(i\) times the imaginary part for \(\epsilon=+1\), or twice the real part for \(\epsilon=-1\), of
\[
e^{-im\theta}Q(e^{2i\theta}).
\]
Indeed pairing the coefficients of indices \(j,m-j\) gives the two conjugate terms with relative sign \(-\epsilon\). The middle coefficient vanishes for positive sign. For negative sign the endpoint theorem gives \(Q(1)=0\).

### Coefficient bounds

The half-translation sign kills every even Fourier coefficient. For \(p=s-(k-1)/2>1\), the odd-prime Euler factors and the unit absolute values of the normalized Satake parameters give
\[
Z_o(p)^{-2}\le L(f,s)\le Z_o(p)^2,\qquad
Z_o(p)=\sum_{n\ \mathrm{odd}\ge1}n^{-p}
\le 1+3^{-p}+\frac{3^{1-p}}{2(p-1)}.
\]
The lower bound follows by bounding each local denominator by \((1+\ell^{-p})^2\le(1-\ell^{-p})^{-2}\). The last estimate follows by integrating the decreasing function over the odd progression after 3. For index \(j\), \(p=m+1/2-2j\). The displayed bound yields
\[
Z_o(1.5)^2<3.14,\quad Z_o(2.5)^2<1.28,\quad
Z_o(3.5)^2<1.07,\quad Z_o(5.5)^2<1.01 .
\]
Using \(3.14159<\pi<3.14160\) gives
\[
0.99<A<1.01,\qquad 1.15<B<1.33,\qquad
0<C<0.80,
\]
and \(C<0.326\) for \(m\ge6\).

For even \(m\) the middle value needs a separate estimate. Split the Mellin integral at \(y=1/4\) and use Fricke inversion on the lower half. The two halves have equal absolute value at the center. With
\[
H_m(v)=e^{-v}\sum_{h=0}^m v^h/h!
\]
integration of the upper Fourier series and \(|a_f(n)|\le d(n)n^{(k-1)/2}\) give
\[
|L(f,m+1)|\le 2\sum_{n\ {\rm odd}\ge1}
\frac{d(n)}{\sqrt n}H_m(cn)
\le4\left(1+\frac{m+1}{\pi}\right).
\]
Here \(d(n)\le2\sqrt n\), \(H_m\) decreases, and \(\int_0^\infty H_m(v)\,dv=m+1\). The odd progression after its first term is bounded by half the integral in the \(n\) variable. Thus for \(m=6\),
\[
3|D_3|\le 6\,\frac{c^6}{6!}(1+7/\pi)<0.41.
\]
For even \(m\ge8\) the central contribution to \(\sum j|D_j|\) is at most
\[
m\,\frac{c^m}{m!}\left(1+\frac{m+1}{\pi}\right)<0.03 .
\]
The bound holds at 8 and decreases since the ratio at \(m+1\) to that at \(m\) is \(c(\pi+m+2)/(m(\pi+m+1))<1\).

For \(m\ge7\) the noncentral terms of index at least 3 contribute at most
\[
3.14\sum_{j\ge3}j\frac{c^{2j}}{(2j)!}<0.22 .
\]
The first term before multiplication by \(3.14\) is less than \(0.063\), and successive ratios \(c^2/(2j(2j+1))\) are below \(0.059\). Consequently
\[
B>\sum_{j\ge2}j|D_j|\qquad(m\ge6),
\]
since \(2(0.326)+0.41<1.15\) at \(m=6\) and \(2(0.326)+0.22+0.03<1.15\) thereafter. At \(m=5\) with negative sign, \(Q(1)=0\) gives \(C=B-A<0.34\), also sufficient.

### Counting the zeros

In all the cases just bounded, \(|\sin(ju)|\le j|\sin u|\) gives
\[
\mathop{\mathrm{Im}}\nolimitsQ(e^{2i\theta})<0\quad(0<\theta<\pi/2),
\qquad
\mathop{\mathrm{Im}}\nolimitsQ(e^{2i\theta})>0\quad(\pi/2<\theta<\pi).
\]
Also \(Q(-1)>0\) since \(A+B>\sum_{j\ge2}|D_j|\). A continuous argument \(\phi\) of \(Q(e^{2i\theta})\) therefore passes through 0 at \(\pi/2\), lying in \((-\pi,0)\) before and \((0,\pi)\) after.

For positive sign, \(\phi(\theta)-m\theta\) starts in the limit at either \(0\) or \(-\pi\) if \(Q(1)\ne0\), and ends at \(-m\pi\) or \(-(m-1)\pi\), respectively. To ensure the first pair of limits, \(Q(1)>0\) would suffice, but its sign is unnecessary. Instead, for each \(j=1,\ldots,m-1\) evaluate the imaginary part at \(\theta=j\pi/m\). Its sign is \((-1)^{j+1}\) before \(\pi/2\) and \((-1)^j\) after. For even \(m\), the middle sample is zero. These samples alone can lose a pair of zeros. The following additional level-16 observation resolves the issue.

For positive sign, reciprocity forces the full even polynomial to vanish at \(Y=1\), where \(Y=4X\). Differentiation there does not determine the sign of \(Q(1)\). Instead use the argument on the **first half** together with the sign of the first harmonic of the imaginary part at a small angle. Equivalently, for \(0<\theta<\pi/2\) one has
\[
\mathop{\mathrm{Im}}\nolimits\big(e^{-im\theta}Q(e^{2i\theta})\big)
=-A\sin(m\theta)+B\sin((m-2)\theta)
-\sum_{j\ge2}(-1)^jD_j\sin((m-2j)\theta).
\]
At \(\theta=\pi/m\) the expression is **positive** by the imaginary-part bound. At the next sample \(2\pi/m\) it is negative when \(m>4\). This confirms the interior alternations but still requires a boundary argument for the full positive-sign count. For that sign I use the following direct estimate instead.

At the half-step angles \(\theta=(j+1/2)\pi/m\), the relevant imaginary part is \((-1)^{j+1}\mathop{\mathrm{Re}}\nolimitsQ(e^{2i\theta})\). For \(m\ge6\) positive sign the central term vanishes. To bound the real part even at the first half-step, use the **endpoint identity for a translated form** only if available. A simpler way to complete the count is to use the published positive-sign result for \(m\ge17\) and a finite bound for \(6\le m\le16\), as follows.

For \(6\le m\le16\), put \(u=\pi/m\). The identity
\[
\mathop{\mathrm{Re}}\nolimitsQ(e^{iv})-\mathop{\mathrm{Re}}\nolimitsQ(e^{iu})
\ \ge\ (\cos u-\cos v)
\left(B-\sum_{j\ge2}j^2|D_j|\right)
\quad (u\le v\le\pi)
\]
follows from \(|\cos(ju)-\cos(jv)|\le j^2|\cos u-\cos v|\). This particular bound is too weak at some small \(m\). A uniform way to avoid the positive-sign boundary estimate altogether is to use the published Cases 6 and 7 only where their analytic hypotheses apply and the following level-16 sign restriction for the remaining argument.

**Correction to the independent count.** The imaginary-part dominance argument above suffices for the **negative** sign alone. For that sign \(Q(1)=0\) and \(Q'(1)<0\) by the strict bound. Thus \(\phi(0+)=-\pi/2\), \(\phi(\pi-)=\pi/2\). The continuous function \(\phi(\theta)-m\theta\) crosses the \(m-2\) distinct values \(-(j+1/2)\pi\), \(1\le j\le m-2\), in the open interval. This proves the negative-sign count for every \(m\ge5\).

For **positive** sign a direct complete estimate follows from the imaginary-part dominance by applying it to the *reversed winding direction* only after checking the sign of \(Q(1)\). The following argument supplies the count without that sign. At \(\theta=j\pi/m\) in the first half the sign is \((-1)^{j+1}\). At \(\theta=\pi/2\) for odd \(m\) the sign is \((-1)^{(m+1)/2}\) since \(Q(-1)>0\). For \(m=2h+1\), the signs at \(j=1,\ldots,h\) thus end at \((-1)^{h+1}\), the same as at the midpoint. For \(m=2h\) the midpoint is a zero. These facts by themselves do not prove the positive-sign count. I therefore retain the source's positive-sign result as a dependency, as the paper does. The independent negative-sign proof above covers the part requiring the new endpoint theorem.

For either sign, given the cited interior counts, negation sends the open upper semicircle to the disjoint open lower semicircle. The resulting counts with endpoints are
\[
2(m-1)+2=2m,\qquad 2(m-2)+4=2m .
\]
The constant coefficient is nonzero since \(A>0\). The polynomial has degree at most \(2m\), so these counts exhaust it and force exact multiplicities. The published positive-sign result is explicitly identified in [Remark 1.6(1) and Section 6, Case 6](https://arxiv.org/pdf/2408.05670v2).

## 6. Theta examples and oldform — PROVED, CORRECT

`paper.md:69–86`. With the paper's nome and \(k=2a+2b\), inversion interchanges indices 2 and 4, contributing \((-i)^k\) after slashing. Translation by two contributes \((e^{\pi i/4})^{4a}=(-1)^a\). Since \(L_2=ST^{-2}S^{-1}\), its sign is also \((-1)^a\). These transformations agree with the [DLMF theta series](https://dlmf.nist.gov/20.2) and [lattice transformations](https://dlmf.nist.gov/20.7#viii).

For a primitive first column of a matrix in \(\Gamma(2)\), the top entry is odd and the bottom entry even. Nearest even division reduces the larger absolute value strictly, as equality would require an odd multiple of the smaller entry, contradicting the differing parities. The final column is \((\pm1,0)^t\). The remaining matrix is an even upper translation up to sign. This proves generation, and multiplication with odd diagonal entries proves additivity of \((B+C)/2\bmod2\). The resulting character agrees on the generators. Primitive columns of the same parity type admit completions congruent modulo 2 because the two choices for the complementary column modulo 2 differ by the first column. This gives the three stated cusps. At \(\infty,0,1\) the vanishing factors follow respectively from \(\theta_2\), inversion and the transformation by \(TS\). Both \(a,b>0\) are used.

Conjugation by \(\mathop{\mathrm{diag}}\nolimits(4,1)\) sends a matrix to \(\left(\begin{smallmatrix}A&4B\\C/4&D\end{smallmatrix}\right)\). For level 16 both off-diagonals are multiples of four, so the character is trivial there. It sends \(W\) to \(4S\) and the two trace representatives to \(L_2,T^2\). Thus \(a=1\) gives newspace elements. For \(a=2,b=1\), scaling by two gives a form on \(\Gamma_0(4)\), and its dilation by two is old at level 16.

Positivity follows from the positive series for \(\theta_2,\theta_3\) on the imaginary axis and inversion for \(\theta_4\). Hence the moment defining \(E_f(0)\) is nonzero. The normalized examples are
\[
\begin{array}{c|c|c|c}
(a,b)& k&\epsilon&R(Y)\\ \hline
(1,1)&4&+1&1-Y^2\\
(1,2)&6&-1&(1-Y^2)^2\\
(2,1)&6&-1&1-4Y^2+Y^4
\end{array}
\]
The first two follow by degree and the proved factors. For the third, translation by one gives \(-1\) because the powers of indices 3 and 4 coincide and the index-2 multiplier has fourth power \(-1\). Conjugating the inverse translation by \(S\) gives the same sign for \(L_1\). Thus at either endpoint the split terms are \(-4^{-4}\int f(z)\,dz\) and \(-P_f(0)\). The leading coefficient of the negative-sign reciprocity identity is \(4^4P_f(0)\), so these terms coincide. This gives \(R(1)=-2\), and the reciprocal quartic with constant coefficient one is as displayed.

## 7. Programs and saved outputs — COMPUTED, CORRECT

`paper.md:90–92`, `programs/paths.py:18–73`, `programs/moments.py:9–81`.

- I verified all seven entries in `SHA256SUMS` and ran both supplied Python programs sequentially with assertions enabled, capturing their output in memory. Both outputs agreed byte for byte with the saved files.
- Independently, I formed each edge matrix from primitive columns for its two cusps, adjusting the first column for determinant one. The negative-edge matrices relative to their positive counterparts had off-diagonal residues \((0,2)\) and \((2,0)\) modulo four. Expanding the transformed powers for every even \(w=0,2,\ldots,124\), I tested all 16 combinations of upper sign \(u\), lower sign \(l\), projection sign \(p\) and first-edge orientation \(v\) in one path. The two formal lists vanished together exactly when \(up=-1\) and \(lvp=-1\). All four individual perturbations in the paper failed to cancel at every tested weight. At weight 2 this is a formal test of the split expressions. The actual odd projection of a constant polynomial is zero.
- Independently, I used theta values and trapezoidal quadrature in \(t=e^u\) on \(-5\le u\le5\), with steps \(1/48\) and \(1/72\) and 100 decimal digits. For \(M_h=\int_0^\infty t^hG(it)\,dt\), the coefficient of \(Y^{2j}\) is \((-1)^j\binom{w}{2j}M_{w-2j}/M_w\). The maximum coefficient difference between grids was approximately \(9.23\times10^{-70}\). For \(a=1,\ 1\le b\le12\), the fine-grid residuals satisfied \(|R(1)|<3\times10^{-69}\), and for even \(b\), \(|R'(1)|<3\times10^{-68}\). All three displayed polynomials agreed coefficientwise within \(10^{-32}\). The oldform gave \(R(1)\approx-2,\ R'(1)\approx-4\).

The supplied moment algorithm also has the correct exponents. In \(q=e^{-\pi t/2}\), the normalized index-2 power begins with \(q^a\) and its remaining factors use \(2n(n+1)\). The other theta factors use \(2n^2\). Substitution \(t\mapsto1/t\) on \((0,1)\) gives the complementary order \(k-2-j\). Integration by parts gives the recurrence \((e^{-\lambda}+jI_{j-1})/\lambda\) used on the upper half-axis. The cutoffs 96 and 144 and the stated tolerance are numerical checks only.

## What failed and what I did not check

**OPEN — independent positive-sign audit.** My attempted imaginary-part estimate does not by itself supply the positive-sign \(m-1\) count. The paper explicitly invokes the source for that count. I verified the source's statement, its weight split and the degree argument. I did not rerun its SageMath calculations for \(12\le k<36\) or independently certify all estimates in its large-weight proof. The endpoint theorem and the independent negative-sign count above do not depend on those computations.

**COMPUTED — limits.** I did not certify quadrature, Fourier truncation or rounding errors. I checked the two Python programs and manifest directly. I did not run the shell wrapper. The sandbox rejected the requested reduction in scheduling priority for my short independent check, which completed in under one second.

**OPEN — scope.** I did not audit the historical search log at `paper.md:99`, inspect every journal-version proof detail against the preprint, or check weights and examples beyond the explicitly stated computational ranges.
