# Referee report on *The relative spectral gap of generalized D’Arcais matrices*, before publication edits

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-311](../papers/darcais-spectral-gap/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer checked the rewritten proof and independently reproduced the finite checks. A second OpenAI Codex session rechecked the argument that replaces the earlier cutoff and Airy estimates. It checked both boundary errors and the ordering by modulus. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is standardized above the verdict. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `592e7821506c5706b0df4e2734522e51a331e4703db8ba7c176bd27dd25427e5`.

CORRECT

**PROVED — CORRECT.** The abstract and theorem in `paper.md`, lines 9 and 34–61, hold as stated. For every fixed real exponent \(s\), the relative gap tends to zero exactly when \(s\ge 0\). The proof gives the stated error orders and identifies the leading eigenvalues **in order of modulus**, including algebraic simplicity. The compact-limit arguments also cover the three additional weight classes in line 61.

**COMPUTED — CORRECT.** I reproduced all eight root brackets, the four sign controls, the bounds on \(\tau,L,D\), the polynomial comparisons, and the boundary checks using a separate program. The released program’s output also matched the saved file byte for byte.

**OPEN.** The review leaves the questions listed in line 226 unresolved, including a classification for arbitrary positive weights and higher-order coefficients. I found no gap requiring a repair.

## 1. Source, normalization and determinant

**PROVED — CORRECT.** `paper.md`, lines 13–32 and 230. I read the cited version 2, including the definitions in §2, formula (2.1), Theorems 2.3–2.4, §9.2 on printed page 12, and the positivity argument in Appendix B. Challenge 2 asks for asymptotics of the relative gap and whether it tends to zero, emphasizing \(h_s(n)=n^s\). The paper uses the correct column weight \(h(j)\), coefficient \(c_{i-j+1}\), size \(n-1\), and exclusion of the Perron eigenvalue when taking the maximum modulus. Starting the gap at \(n=3\) avoids an empty maximum at \(n=2\). The shift \(P_n^{h_1}(z+1)\) for the Nekrasov–Okounkov polynomial agrees with the source. [Heim and Neuhauser, version 2](https://arxiv.org/pdf/2606.15394v2)

To verify the signs independently, set \(v_j=(-1)^jP_j^h(-z)\). Then
\[
h(i)v_i=z\sum_{k=1}^i(-1)^{k-1}\sigma(k)v_{i-k}.
\]
Multiplying the generating series by \(1/S\) gives
\[
\sum_{j=1}^i c_{i-j}h(j)v_j=zv_{i-1}.
\]
Use \(i=2,\ldots,n\) and \(m=n-1\). The vector \(w=(v_1,\ldots,v_m)^T/z\) is polynomial with \(w_1=1\), and
\[
(zI-M_n^h)w=(0,\ldots,0,h(n)v_n/z)^T.
\]
Replacing column one by this product preserves the determinant. The minor obtained by deleting row \(m\) and column one is lower triangular with diagonal \(-h(2),\ldots,-h(m)\). Its cofactor sign cancels the \(m-1\) minus signs. This also works for \(m=1\) with the empty product. Hence
\[
z\det(zI-M_n^h)=(-1)^nP_n^h(-z)\prod_{j=1}^nh(j).
\]
Only \(k=n\) contributes to the linear coefficient of \(P_n^h\), giving \(\sigma(n)/h(n)>0\). The removed zero is simple.

## 2. Positivity, centering and exclusion by modulus

**PROVED — CORRECT.** Lines 67–75. In \(Q=1-US\), \(U=(1+t)/(1-t)\), the contribution from \(a=1\) or \(b=1\) to degree \(N-1\) is
\[
2\sum_{r=1}^{N-1}(-1)^r d_r+(-1)^Nd_N,\qquad
d_1=1,\quad d_r=r+1\quad(r\ge2).
\]
It equals \(1\) at \(N=2\). Its increment from \(N\) to \(N+1\) is \((-1)^N(d_N-d_{N+1})=(-1)^{N+1}\), giving the asserted parity rule. For each remaining \(a\ge2\), the terms with \(2\le b\le\lfloor N/a\rfloor\) are positive for even \(a\). For odd \(a\) they alternate from a positive first term. Halving the last term when \(a\mid N\) preserves nonnegativity, including a single term. Thus \(Q\) has nonnegative coefficients. Its terms of degrees \(1\) through \(4\) give \(1/2+3/8+4/16>1\) at \(1/2\). Strict increase gives the unique crossing \(r\), and \(|Q(t)|\le Q(|t|)<1\) inside that disk. The expansion \(U/(1-Q)\) proves strict positivity of every \(c_j\). Positive neighboring diagonals give irreducibility and the positive diagonal gives primitivity.

The term \(1/t\) makes \(a(t)\) strictly convex, since all other terms have nonnegative second derivative. The divergence at both ends gives the unique interior minimizer. For \(R=j-1\) with masses \(p_j\), the first two factorial moments are \(\tau a'(\tau)/L=0\) and \(\tau^2a''(\tau)/L=2D\). Thus \(\mathbb ER^2=2D\). Evaluating the positive series at a point strictly between \(\tau\) and \(r\) gives exponential moments. Finally \(L>\tau^{-1}+3+5\tau\ge3+2\sqrt5\), so \(p_1=3/L<1/2\).

**PROVED — CORRECT.** Lines 77–101. Diagonal conjugation multiplies entry \(ij\) by \(\tau^{i-j}\). Reversal sends \(i-j+1\) to \(y-x+1\), giving \(PW\) after division by \(LH\). The identity \((B-zG)W=(1-z)I-PW\) preserves algebraic multiplicities since \(W\) is invertible.

Expanding the squared differences on the zero extension gives the stated energy, with \(q_1>0\) and \(\sum_{r\ge1}r^2q_r=D\). On \([-\pi,\pi]\), \(1-\cos\theta\ge2\theta^2/\pi^2\). The centered sine remainder therefore gives \(|\Im\varphi|\le C(1-\Re\varphi)\). Plancherel and \(V\ge0\) imply the sector bound by testing \(Bf=zGf\) against \(f\).

For column \(y\), the distance of its disk center from \(p_1\), plus its radius, is at most
\[
p_1(1-w_y)+(1-p_1)w_y\le1-p_1.
\]
Consequently \(|1-p_1-z|^2\le(1-p_1)^2\), or \(2\Re z\ge |z|^2/(1-p_1)\). This gives line 98. If \(|1-z|\ge1-O(\epsilon^2)\), the disk first yields \(|z|=O(\epsilon)\). Put \(a=\Re z\). Then
\[
2a\le O(\epsilon^2)+C'^2a^2.
\]
Since \(a=o(1)\), absorption gives \(a=O(\epsilon^2)\) and \(|z|=O(\epsilon^2)\). Expanding the modulus now gives \(1-|1-z|=a+O(\epsilon^4)\). This argument applies to complex competitors.

## 3. Continuous spectrum and the complementary subspace

**PROVED — CORRECT.** Lines 105–118. The form domain is complete because a form-Cauchy sequence has compatible limits in \(H_0^1\) and in the weighted \(L^2\) space, as seen by restriction to compact subintervals. The unit ball is relatively compact by interval compactness and the stated tail bound for \(s>0\). The solution map for the form plus identity is compact, self-adjoint and injective, with injectivity following from density of the compactly supported smooth tests. Its eigenfunctions give the claimed basis.

For \(s=0\), the Dirichlet solutions are \(\sqrt2\sin(j\pi t)\) with levels \(D\pi^2j^2\). For \(s>0\), putting \(\xi=(s/D)^{1/3}t-\nu/(D^{1/3}s^{2/3})\) reduces the equation to \(u_{\xi\xi}=\xi u\). Square integrability excludes Bi. The boundary condition gives \(\nu_j=D^{1/3}s^{2/3}b_j\). Each such Ai solution belongs to the form domain by decay, and a zero with zero derivative would give the identically zero solution. The derivative estimates follow from the asymptotics of Ai and Ai′ and the differential equation. The spectral expansion then proves the complementary form inequality. [DLMF §9.7](https://dlmf.nist.gov/9.7) and [§9.9](https://dlmf.nist.gov/9.9)

**PROVED — CORRECT.** Lines 120–137. For \(s>0\), put \(y=(x-1)/m\). Convexity gives \(V_x\ge sy\). For \(x\le n/2\), \(y\le1/2\) and
\[
y=\epsilon^2t+O(\epsilon^3),\qquad y^2=O(\epsilon^4t^2).
\]
Taylor expansion gives line 124. On the remaining sites \(G_x\le m^s\) and \(t\ge n^{2/3}/2\), so exponential decay absorbs every fixed polynomial factor. This proves \(\|Ve_j\|_2=O(\epsilon^2)\). The Riemann sum error for each product is at most \(\epsilon\int |(u_i u_j)'|\) plus the omitted tail. The potential contribution is \(O(\epsilon^2)\), giving the asserted Gram estimate.

For the lower bound, it suffices to consider unit \(G\)-norm vectors in \(Y\) with \(E(f)=O(\epsilon^2)\) along a subsequence approaching the lower limit. If there is no bounded subsequence, the bound is automatic. Write \(F\) for the step function and \(I_f\) for the linear interpolant. Direct integration gives
\[
\|I_f-F\|_2^2=\tfrac13\sum_x|f_{x+1}-f_x|^2,\qquad
\|I_f'\|_2^2=\epsilon^{-2}\sum_x|f_{x+1}-f_x|^2.
\]
The \(q_1\) term thus controls both quantities. Also \(\|F\|_2^2=1-O(\epsilon^2)\). For \(s>0\),
\[
\int t|F|^2\,dt
=\epsilon\sum_x(x+\tfrac12)|f_x|^2
\le \epsilon m E(f)/s+\tfrac32\epsilon\|f\|_2^2=O(1).
\]
This proves tightness, while for \(s=0\) the support is in \([0,1]\). Local compactness gives strong \(L^2\) convergence on the line after extraction. The interpolants give an \(H^1\) limit with zero traces. Orthogonality passes to the limit since \(\langle f,e_j\rangle=-\langle f,Ve_j\rangle=O(\epsilon^2)\).

For each fixed \(r\), translations and telescoping bound the difference quotient by \(r\) times the one-step bound. Moving the difference onto a smooth test function identifies the weak limit as \(ru'\). Lower semicontinuity for \(1\le r\le R\) and local convergence of the rescaled potential on \(0<t<A\) give a lower bound of
\[
\sum_{r=1}^{R}r^2q_r\int |u'|^2+\int_{J\cap(0,A)}st|u|^2.
\]
Increasing both cutoffs proves the claimed lower bound \(\nu_{k+1}\). In particular, this recovers the full diffusion coefficient \(D\) even for the asymmetric law.

## 4. Boundary errors in both directions

**PROVED — CORRECT.** Lines 141–166. For the full convolution, the reflected law changes the sign of the first moment and preserves the second moment. Taylor expansion in either direction leaves \(-D\epsilon^{5/2}u_j''\). On the interval the remainder has norm \(O(\sqrt n\,\epsilon^{7/2})=O(\epsilon^3)\). On the half-line its pointwise bound is
\[
C\epsilon^{7/2}e^{-ct}\mathbb E\!\left[|R|^3e^{c\epsilon|R|}\right].
\]
The expectation is bounded for small \(\epsilon\), and summing squares costs \(O(\epsilon^{-1})\) before taking the square root. The potential error after using the differential equation is
\[
(V-s\epsilon^2t)e_j-\epsilon^2\nu_jVe_j,
\]
of norm \(O(\epsilon^3)\) by §3.

At an exit to the left, the absolute overshoot is at most \((|R|-x)_+\). For the sine the right overshoot has the corresponding bound with \(n-x\). The smooth extensions vanish at the relevant endpoints, so each expected defect is bounded by \(C\epsilon^{3/2}\) times an exponentially decreasing function of the distance to that endpoint. For the right Airy tail, \(\sqrt\epsilon e^{-c\epsilon n}=O(\epsilon^{3/2})\) since \(\epsilon n=n^{2/3}\). Multiplication by the exit probability gives the required additional geometric factor. The same bounds hold for the transpose.

The two telescoping estimates from \(f_0=f_n=0\) give the line 163 bound. Since \(\sum_{r\ge1}\sqrt r\,\gamma^r<\infty\), pairing the defect with \(f\) costs \(O(\epsilon^{3/2}E(f)^{1/2})\). With a sample \(e_i\), the endpoint zero gives an additional \(\epsilon^{3/2}\) times distance. For Airy on the right half the exponential decay suffices, and on the left half the right-end factor is at most \(\gamma^{n/2}\). This proves the \(O(\epsilon^3)\) sample pairing. Combining with the Gram estimate gives line 166.

## 5. Counting and ordering the eigenvalues

**PROVED — CORRECT.** Lines 171–187 and 34–59. On \(Y\), for \(\Re z\le d\epsilon^2\),
\[
\Re\langle f,(B-zG)f\rangle
\ge\left(1-\frac{d}{\nu_{k+1}-o(1)}\right)E(f).
\]
The coefficient is eventually positive. This holds throughout the left half-plane in question, including negative real parts. Testing on the solution bounds the inverse from the energy dual to the energy space. Both off-diagonal \(G\) blocks vanish. In each direction the residual bound costs \(O(\epsilon^3\epsilon^{-1}+\epsilon^{3/2})=O(\epsilon^{3/2})\) in dual norm. The product through the inverse is therefore \(O(\epsilon^3)\). A one-sided residual estimate alone would leave this step unjustified.

The basis change multiplies the determinant by a nonzero constant. The complementary determinant has no zeros in the half-plane. The Schur complement there, restricted to \(|z|\le C_0\epsilon^2\), is
\[
\mathop{\mathrm{diag}}\nolimits(\epsilon^2\nu_j-z)_{j=1}^k+O(\epsilon^3).
\]
Outside the stated disks the inverse diagonal has norm at most \(1/(A\epsilon^3)\). Choosing \(A\) larger than the uniform error constant makes the homotopy invertible on each circle. For fixed \(k\), the level separations and distance to the half-plane boundary are of order \(\epsilon^2\), so the circles fit and are disjoint. The argument principle counts one zero with multiplicity in each. Reality of the original pencil and invariance of each disk under conjugation force the zeros to be real. The sector bound covers the rest of the half-plane by the choice of \(C_0\).

The resulting \(1-z_j\) are positive and strictly ordered for large \(n\). A competitor of modulus at least \(1-z_k\) satisfies \(\Re z\le\epsilon^2\nu_k+O(\epsilon^3)\) by §2, so is already counted. Finally,
\[
1-\frac{1-z_2}{1-z_1}
=\frac{z_2-z_1}{1-z_1}
=\epsilon^2(\nu_2-\nu_1)+O(\epsilon^3).
\]
This gives both constants and error orders in lines 56–57. The quantifiers require fixed \(s\) and fixed \(k\), as stated.

## 6. Compact limits and the abstract

**PROVED — CORRECT.** Lines 191–209. For \(h(j)\to0\) the original conjugated column multiplier is \(h(j)\). For \(h(j)=\alpha^{j-1}\) the reversed multiplier is \(h(n-y)/h(m)=\alpha^{1-y}\). Both tend to zero in the infinite operator. The shift average is contractive, so truncating the diagonal gives finite-rank norm approximations. For coordinate projections \(\Pi_m\), compactness gives \(\|(I-\Pi_m)C\|\to0\), and the same argument for \(C^*\) controls \(\|C(I-\Pi_m)\|\). This proves norm convergence of the padded compressions.

Since \((C^\ell)_{11}\ge3^\ell\), \(r_C\ge3\). Resolvent exclusion on compact sets and convergence of the contour projections around nonzero spectral points imply convergence of the finite radii. For unit Perron vectors \(v_m\), the images \(Cv_m\) are relatively compact and differ from \(r_m v_m\) by \(o(1)\). As \(r_m\to r_C>0\), a subsequence converges to a unit nonnegative eigenvector. The adjoint gives the left vector. A zero coordinate would propagate to all neighbors, so both limits are strictly positive.

For a peripheral eigenvector, pairing \(C|f|-r_C|f|\ge0\) with the strictly positive left vector gives equality coordinatewise. Every coordinate of \(|f|\) is then positive. Equality in each row’s triangle inequality forces equal phases at neighboring sites, so \(\lambda=r_C\). A second independent eigenvector would permit a nonzero combination vanishing at one site. A Jordan chain would imply \(0=\langle u,v\rangle>0\) by pairing its first generalized-vector equation with \(u\). Thus the Perron point is algebraically simple and strictly dominant.

Zero belongs to the spectrum of this compact operator on infinite-dimensional space. Isolation of \(r_C\) ensures the maximum \(b_C\) exists and is strictly smaller than \(r_C\). Outside a small disk about \(r_C\), resolvent exclusion gives the upper limit \(b_C\) for the remaining finite moduli. If \(b_C>0\), contour approximation gives the matching lower limit. If \(b_C=0\), nonnegativity suffices. Hence the limiting gap is \(1-b_C/r_C\in(0,1]\).

**PROVED — CORRECT.** Line 211. Under \(h(j-1)/h(j)\to0\), eventual increase and divergence give
\[
\max_{1\le j<m}\frac{h(j)}{h(m)}
\le \frac{\max\{K,h(m-1)\}}{h(m)}\longrightarrow0
\]
for a fixed bound \(K\) on the initial segment. The first column of the reversed normalized matrix is exactly \((3,Lp_0,0,\ldots)^T\) for \(m\ge2\), and the remaining operator has norm at most \(L\) times the displayed maximum. The limit \(a e_1^*\) has \(e_1^*a=3\), so its square equals three times itself and its range is one-dimensional. Its nonzero eigenvalue is simple. Norm convergence gives the asserted radius asymptotic and gap limit.

**PROVED — CORRECT.** Lines 9, 61, 63 and 236. The two positive level spacings give vanishing gaps for fixed nonnegative powers. Every fixed negative power tends to zero as a weight and falls under the compact argument. The abstract thus matches the theorem. The background reference concerns principal eigenfunctions of tilted walks, and the manuscript supplies its own higher-level argument. [Ioffe, Shlosman and Velenik, §2, Theorem 2](https://arxiv.org/pdf/1403.5073)

## 7. Independent finite checks

**COMPUTED — CORRECT.** Lines 215–224, `programs/check.py` lines 10–141, and `output/check.txt` lines 1–16. I used a separate Python program with integers and exact fractions. All five entries in `SHA256SUMS` matched. Running the released Python program produced exactly the 897 saved bytes.

**Coefficient and determinant checks.** I generated \(\sigma\) by adding each divisor to its multiples. For the coefficients of \(-US\) I used \(q_0=-1\) and
\[
q_i=q_{i-1}+(-1)^i(\sigma(i)-\sigma(i+1)),\qquad
c_0=1,\qquad c_i=2+\sum_{j=1}^i q_jc_{i-j}\quad(i\ge1).
\]
Here \(q_0\) is the constant coefficient of \(-US\), and \(q_i=[t^i]Q\) for \(i\ge1\). I checked \(c_0,\ldots,c_{215}>0\), \(q_1,\ldots,q_{120}\ge0\), and the reciprocal convolution through degree 215. The initial values were \(1,3,5,10,25,64\) and \(1,0,3,4\), respectively.

I compared all polynomial coefficients using traces of powers and Newton identities for \(2\le n\le8\), with weights \(1\), \(j\), and the prefixes of \((1,7,2,9,3,5,8,4)\). All 21 comparisons agreed. The release’s \(n+1\) distinct evaluations also suffice for degree at most \(n\). For its shifted-index control at \(n=3,\ h(j)=j,\ z=7\), the correct matrix is
\[
\begin{pmatrix}3&2\\5&6\end{pmatrix},
\qquad 7\det(7I-M)=-42.
\]
The shifted matrix is \(\left(\begin{smallmatrix}1&0\\3&2\end{smallmatrix}\right)\), giving \(210\).

**Centering constants.** I evaluated the first 40 terms of \(F=tS\) and its derivatives by rational Horner evaluation. For derivative order \(d\le3\) the omitted absolute tail is bounded by \(2\cdot41^{2+d}4^{d-41}\), since the ratio is at most \((42/41)^5/4<1/2\). For \(F,F''\) I enlarged the midpoint bounds by the bracket width times an absolute majorant for the next derivative. The signs of \(F'\) at \(1/5,\ 0.21991178553,\ 0.21991178554\) were \(+,+,-\). The resulting strict bounds agree with lines 220–221:
\[
0.21991178553<\tau<0.21991178554,\qquad
9.722497<L<9.722498,\qquad
1.000870<D<1.000871.
\]
The release’s degree-48 truncation also has the stated tail bound. Positivity of \(F\) throughout the bracket implies \(Q<1\) there because \(F=t(1-Q)/U\). Thus no earlier crossing invalidates the centering test.

**Root signs.** I computed leading Hessenberg determinants independently of the released polynomial evaluation. For \(z=a/d>0\), let \(H_i=d^i\det(zI-M_{i+1}^h)\) with \(H_0=1\). Expanding the last row, the consecutive superdiagonal entries between columns \(j\) and \(i\) supply the intervening factors, giving
\[
H_i=aH_{i-1}
-\sum_{j=1}^i c_{i-j+1}H_{j-1}\prod_{\ell=j}^i d\,h(\ell).
\]
Here the product means \(\prod_{\ell=j}^i(dh(\ell))\). Both tested \(n\) are even, so \(H_{n-1}\) has the sign of \(P_n^h(-z)\). With \(b=\epsilon^{-2}(1-z/(9.722497\,m^s))\), the results were as follows. Signs are in increasing order of \(b\).

| \(n\) | \(s\) | First \(b\)-interval | Signs | Second \(b\)-interval | Signs | Signs at \(0,1/2\) |
|---:|---:|---:|:---:|---:|:---:|:---:|
| 64 | 0 | \((9.52,9.53)\) | \(+,-\) | \((38.00,38.01)\) | \(-,+\) | \(+,+\) |
| 64 | 1 | \((1.91,1.92)\) | \(+,-\) | \((3.54,3.55)\) | \(-,+\) | \(+,+\) |
| 216 | 0 | \((9.77,9.78)\) | \(+,-\) | \((39.08,39.09)\) | \(-,+\) | \(+,+\) |
| 216 | 1 | \((2.05,2.06)\) | \(+,-\) | \((3.75,3.76)\) | \(-,+\) | \(+,+\) |

Continuity gives at least one root in each displayed interval. The equal control signs only rule out a sign reversal at those endpoints. The manuscript correctly limits the finite inference to existence.

**Boundary test.** I accumulated the two killed matrices by columns for every \(4\le n\le64\), giving 122 orientation checks. For the unrestricted polynomial \(f(x)=x(n-x)\), centering cancels the linear term and \(9\mathbb ER^2=4+2+4=10\). The only omitted nonzero continuation is \(f(n+1)=-(n+1)\) for the forward law at \(x=n-1\), or \(f(-1)=-(n+1)\) for the reverse law at \(x=1\), each with integer mass one. Thus the killed value is \(10-(n+1)\) there and 10 elsewhere. At \(n=4\), for example, the input is \((3,4,3)\) and the outputs are \((10,10,5)\) and \((5,10,10)\). All 122 checks agreed.

## What failed

**COMPUTED.** The deliberately incorrect controls failed as reported. They used \(c_{i-j}\), imposed centering at \(1/5\), predicted a sign reversal over \(0\le b\le1/2\), or omitted the killed boundary correction. None exposed a failure in the theorem.

The version-specific web viewer could not open the main source. I read the versioned PDF directly using `pypdf` because `pdftotext` was unavailable. A request to lower process priority was denied. The small exact checks ran individually and completed successfully.

## What I did not check

**OPEN.** I did not determine the gap for general positive weights outside the stated classes, obtain higher-order coefficients, enclose the compact limiting gaps numerically, or test estimates uniform in a varying \(s\) or \(k\). I did not certify the rank or uniqueness of the finite roots from the sign brackets. I checked the cited background statements used for context and the Airy facts used in the proof, without independently refereeing the full external papers. I did not audit the omitted exploratory computations, authorship history, or search history.
