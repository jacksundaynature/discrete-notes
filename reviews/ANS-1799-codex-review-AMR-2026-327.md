# Independent referee report on *Steklov growth on warped products with disconnected boundary*

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-327](../papers/warped-steklov-growth/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer independently reproduced all 45 restricted form bounds, 19 negative tests and 97 sets of scalar checks. The overlap reviewer checked the strip estimates and the limiting constant, then repeated the finite tests. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The title is placed above the verdict, supplied where absent. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `2b823a1fcceb6a65a977e1780c24cca32cc0d0d5c3440671e51635975c9ffd1a`.

CORRECT

## Results

**PROVED — CORRECT.** The theorem in `paper.md`, lines 9–24, holds as stated. For every fixed \(k\ge1\), every \(C>0\), and every \(1\le p<n-2\), the height-constrained supremum satisfies
\[
\lim_{H\to\infty} H^{-(n-2-p)}
\sup_{\substack{h\in C^\infty(\Omega),\ 0<h\le H,\ h|_{\partial\Omega}=1\\
                 \int_\Omega h^p\,dV_\Omega\le C}}
\sigma_k(M_h)
=\frac{C\lambda_k}{|\partial\Omega|}.
\]
The same family of warping functions works for all fixed positive indices, including repeated fibre eigenvalues. This proves the infinite-supremum assertion for arbitrary boundary in base dimension \(d\ge2\).

**PROVED — CORRECT.** The flat cylinder construction, explicit constants, and both trial-function controls in lines 150–183 hold for the stated real range \(H\ge16\).

**COMPUTED — CORRECT.** I independently reproduced all 45 restricted lower bounds and 19 negative tests for \(H=j^2\), \(4\le j\le12\). I also reproduced the 97 sets of scalar checks for \(4\le j\le100\), including all six saved rational pairs. The analytic proof uses no finite extrapolation.

## Source and scope

**PROVED — CORRECT** (`paper.md`, lines 9–24 and 194–197). I compared the definitions, question, and estimates with the cited sources.

- The original paper takes a compact connected base, a closed connected fibre, and smooth positive \(h\) in \(g_\Omega+h^2g_\Sigma\). Both spectra start at zero. On page 5, Theorem 1.9 imposes connected boundary, and the sentence immediately after (9) explicitly proposes general boundary for \(d\ge2\). The budget in (9) is \(\int_\Omega h^p\le C\). The positive-index interpretation is necessary since \(\sigma_0=0\). The manuscript gives precisely that interpretation. Theorem 1.2(i) gives the stated upper comparison when \(h|_B=1\). The interval in Theorem 1.10 has \(d=1\). [Original paper, §1.1](https://arxiv.org/html/2512.15416v1#S1.SS1) · [Page 5](https://arxiv.org/pdf/2512.15416#page=5)
- The successor’s Theorem 1.12 retains connected boundary, and its §4.4 uses positivity of the first nonconstant boundary Laplace eigenvalue in the connected case. Corollary 1.6 takes the supremum with boundary normalization alone. The record explicitly identifies the earlier paper it supersedes. [Successor, §1.3](https://arxiv.org/html/2610.13738v1#S1.SS3) · [§4.4](https://arxiv.org/html/2610.13738v1#S4.SS4) · [Record](https://arxiv.org/abs/2610.13738)
- The volume-preserving construction varies the base metric as well as the fibre metric. In the proof of Proposition 11 the weight equals \(\varepsilon^{-2}\) outside a collar of depth \(3\varepsilon\). On any fixed interior region \(V\) of positive volume there, identifying the weight with \(h^n\) would give \(\int_V h^p=|V|\varepsilon^{-2p/n}\to\infty\). The other cited construction uses full conformal rescaling, which also multiplies the base metric wherever the factor differs from one. These comparisons justify the distinctions in line 197. [Girouard and Polymerakis, Proposition 11 and proof of Theorem 2](https://arxiv.org/pdf/2403.08925) · [Localized conformal deformation, Theorem 1.2](https://arxiv.org/pdf/1801.07836#page=2)

## Analytic proof

### 1. Energy and upper bound

**PROVED — CORRECT** (`paper.md`, lines 28–41). Write \(B=\partial\Omega\), \(S=|B|\), and \(T\) for restriction to \(B\times\Sigma\). The fibre metric block contributes \(h^n\) to volume and \(h^{-2}\) to the squared fibre gradient. The boundary has the original product measure. Thus
\[
E_h(u)=
\underbrace{\int h^n|\nabla_\Omega u|^2}_{E_b(u)}
+\underbrace{\int h^{n-2}|\nabla_\Sigma u|^2}_{E_f(u)}.
\]
Here the integrals use the original product volume. Harmonic extension minimizes energy at each prescribed trace, so the Steklov min–max principle permits arbitrary extensions with independent traces.

For a combination \(u=\sum_{i=0}^k c_i\phi_i\) of orthonormal fibre eigenfunctions, constant in the base, the trace norm squared is \(S\sum |c_i|^2\) and the energy is \(\int_\Omega h^{n-2}\sum\lambda_i|c_i|^2\). These traces are independent. Since \(h^{n-2}\le H^{n-2-p}h^p\), the upper bound follows for every admissible \(h\).

### 2. Connecting all components

**PROVED — CORRECT** (lines 43–54). The components of the compact smooth boundary are open in it, so compactness gives finitely many. Use a product auxiliary metric in the given normal collar and double the manifold. The unions of reached and unreached components are disjoint compact sets. A shortest segment between them exists and meets both end hypersurfaces orthogonally by first variation. Any interior contact with a reached component shortens the segment by discarding its initial part. Contact with an unreached component shortens it by discarding its final part. Thus its open part lies in one copy, and reflection places it in the required copy. Adding one new component each time gives a finite tree.

Along each segment, parallel transport an orthonormal frame perpendicular to its velocity and exponentiate transversely. At the centre the longitudinal and transverse derivatives form a basis. Compactness gives a fixed small transverse box with uniformly nonsingular differential. The product metric makes the frame tangent to the boundary slices near both ends and gives the exact collar formulas in lines 46–50. The middle of the segment stays a positive distance from the boundary after trimming fixed end pieces, so the box can be shrunk to stay inside there. The original metric is uniformly comparable on these fixed charts. A finite cover by locally injective patches bounds the number of preimages, which suffices for the energy comparison even if strips intersect. When \(d=2\), the transverse interval alone suffices. For connected \(B\) the tree has no edges.

### 3. Heights, smoothness, and budget

**PROVED — CORRECT** (lines 56–69). Set
\[
\delta=\frac{C(1-H^{-1/2})}{SH^p},\qquad
\tau=H^{-n},\qquad \ell=\delta-\tau,\qquad w=\delta/H .
\]
Since \(\tau/\delta=O(H^{p-n})\to0\), eventually \(0<w\le\ell\), and every strip end contains the required range of normal depths. The closed high regions form a compact set \(K\) inside the base. The collar Jacobian is \(1+O(t)\), and each strip has parameter volume at most \(Lw|Z|\) with bounded volume density. Hence \(|K|\le S\delta+O(\delta^2+w)\). Overlap only reduces the volume of the union.

An open neighborhood of \(K\) with excess volume at most \(\delta^2\) can be intersected with a relatively compact interior neighborhood of \(K\). A smooth cutoff supported there and equal to one on \(K\) exists. The background \(b\) can be obtained by a smooth transition in normal depth from \(1\) to \(H^{-1}\) between \(\delta\) and \(2\delta\), extended constantly beyond. Consequently \(h=(1-\chi)b+\chi H\) is smooth, positive, at most \(H\), equal to one on \(B\), at least one up to depth \(\tau\), and equal to \(H\) on \(K\). For the open neighborhood \(U\),
\[
\int_\Omega h^p
\le H^p|U|+\int_\Omega b^p
\le C(1-H^{-1/2})+
O(H^{-p}+H^{-1}).
\]
Here \(H^p\delta^2=O(H^{-p})\), \(H^pw=O(H^{-1})\), and the background costs \(O(\delta+H^{-p})\). Even at \(p=1\) the error is \(o(CH^{-1/2})\) for each fixed \(C>0\). This also proves eventual nonemptiness of the admissible class.

### 4. The thin strip and the boundary means

**PROVED — CORRECT** (lines 71–98). Let \(f\) be the collar average over \([\tau,\delta]\) in the original normal coordinate, \(m_i\) its area mean on \(B_i\), \(m\) its area mean on \(B\), and \(G=\int_K|\nabla v|^2\). Jensen and uniform metric comparison give
\[
\int_B|\nabla_B f|^2\le A G/\ell.
\]
Poincaré on each fixed connected component therefore gives \(\sum_i\int_{B_i}|f-m_i|^2\le AG/\ell\).

The delicate point is comparing a shrinking end to a full component. Write \(F=f\circ\psi_i\), \(I=[-a,a]\), \(J=[-w/2,w/2]\). With the same \(z\) at both points,
\[
|F(y,z)-F(y',z)|^2
\le 2a\int_I|\partial_y F(r,z)|^2\,dr .
\]
Average against the probability measures on \(J\), \(I\), and \(Z\). Jensen gives
\[
|a_i-b_i|^2\le\frac{2a}{|Z|}\int_{I\times Z}|\partial_y F|^2
\le AG/\ell .
\]
The right side is independent of the chosen \(y,y'\), so the normalization by \(|J|\) cancels. The full chart has fixed positive volume with comparable area density, whence \(|b_i-m_i|^2\le AG/\ell\). This argument includes \(d=2\) with the \(z\)-average omitted.

For \(V=v\circ\Phi\), the two narrow averages use the same \(t,y,z\) coordinates at opposite ends. For each triple,
\[
|V(t,y,z)-V(L-t,y,z)|^2
\le L\int_\tau^{L-\tau}|\partial_s V(s,y,z)|^2\,ds .
\]
Averaging in \(t\) introduces no loss because the right side is independent of \(t\). Averaging in \(y,z\) and using the multiplicity bound gives \(|a_i-a_j|^2\le AG/w\). The finite tree, Cauchy–Schwarz along each path, and \(w\le\ell\) give \(|m_i-m_j|^2\le AG/w\). Taking the area-weighted mean of the component means then yields
\[
\int_B|f-m|^2\le AG/w .
\]
For a single component this follows directly from its Poincaré estimate. The proof needs only one shrinking transverse direction, regardless of the base dimension.

### 5. Transfer to the actual trace

**PROVED — CORRECT** (lines 100–112). On a normal segment from \(0\) to \(t\in[\tau,\delta]\),
\[
\int_0^t h^{-n}\,ds\le\tau+\delta H^{-n}.
\]
Weighted Cauchy–Schwarz applied to the integral of the normal derivative gives lines 103–105. Averaging in \(t\), integrating in \(x\), and using the collar Jacobian bound gives
\[
\|Tv-f\|_{L^2(B)}^2\le
A(\tau+\delta H^{-n})\int_\Omega h^n|\nabla v|^2.
\]
Since \(h=H\) on \(K\), \(G\le H^{-n}\int_\Omega h^n|\nabla v|^2\). Combining the two estimates gives the claimed trace inequality with
\[
r=\tau+\delta H^{-n}+\frac1{wH^n}.
\]
The estimate uses the lower bound \(h\ge1\) throughout the outer layer, including any cutoff transition there.

### 6. Index, multiplicity, and limiting constant

**PROVED — CORRECT** (lines 114–148 and 13–22). For each fibre point take the preceding mean \(F\) and extend it constantly over \(B\). Fubini and Jensen give
\[
\|Tu-F\|_2^2\le ArE_b(u),\qquad
S\|\nabla_\Sigma F\|_2^2
\le \frac{1+A\delta}{\ell H^{n-2}}E_f(u).
\]
Indeed the averaging measure is \(dA\,dt/(S\ell)\), and on this collar the reciprocal Jacobian is at most \(1+A\delta\).

Let \(P\) be the boundary orthogonal projection onto the first \(k\) fibre eigenfunctions, starting at zero and extended constantly over \(B\). In the span of the first \(k+1\) Steklov eigenfunctions there is a nonzero trace with \(PTu=0\), by rank and independence of traces. For this \(u\),
\[
\begin{aligned}
\|Tu\|_2
&\le \|Tu-F\|_2+\|(I-P)F\|_2\\
&\le \sqrt{ArE_b(u)}
+\sqrt{\frac{1+A\delta}{\lambda_k\ell H^{n-2}}E_f(u)}.
\end{aligned}
\]
The squared norm of the fibre remainder on the boundary is \(S\sum_{i\ge k}|F_i|^2\), bounded by \(S\|\nabla_\Sigma F\|_2^2/\lambda_k\). This remains valid when a multiplicity block crosses index \(k\). Cauchy–Schwarz and the upper bound \(\sigma_k\) on the quotient in the chosen Steklov space give
\[
H^{-(n-2-p)}\sigma_k(M_h)\ge
\frac{\ell H^p}{Ar\ell H^{n-2}+(1+A\delta)/\lambda_k}.
\]
Now \(\ell H^p\to C/S\) and
\[
r\ell H^{n-2}\le
\delta H^{-2}+\delta^2 H^{-2}+\frac1H\to0 .
\]
This matches the upper bound. The construction has no dependence on \(k\). Connectedness of the fibre gives \(\lambda_1>0\), so the unscaled values diverge for every fixed \(k\ge1\). The opening statement has the same quantifiers as the proof.

## Cylinder and complete controls

### 7. Cutoff and explicit constants

**PROVED — CORRECT** (lines 150–181). The two unit boundary circles give \(S=2\), and the flat \(2\pi\)-periodic four-torus has eigenvalues \(|m|^2\), \(m\in\mathbb Z^4\), so \(\lambda_1=1\). For \(H\ge16\),
\[
\delta=\frac{1-H^{-1/2}}{2H},\quad
\tau=H^{-4},\quad w=\delta/H,\quad \ell=\delta-\tau.
\]
We have \(\delta\ge3/(8H)\), \(\tau/\delta\le8/(3H^3)\), \(w\le\ell\), and \(\delta+\delta^2<1/3\). The cutoff \(D\) is smooth and constant outside \((0,1)\). The absolute value in the transverse cutoff occurs inside a constant plateau near the midpoint, and the cutoff vanishes near the seam. The longitudinal end supports are disjoint. On either high collar the corresponding \(r\) equals one and both \(q\) factors equal one. On the central strip of width \(w\) the transverse cutoff equals one. At either boundary a \(q\) factor vanishes and \(b=1\).

Writing \(D_0=2(\delta+\delta^2)\), the support of \(\chi\) has area at most \(D_0+2w\), and \(\int b\le D_0+H^{-1}\). Consequently
\[
\int h\le H(D_0+2w)+D_0+H^{-1}
\le 1-H^{-1/2}+\frac{7}{2H}+\frac1{2H^2}
\le 1-H^{-1/2}+\frac4H\le1.
\]

Let \(G_i\) be the unweighted energy on collar \(i\). Integration along an arc of length at most one and Jensen bound both its integrated variance and \(|m_i-a_i|^2\) by \(G_i/\ell\). Since the collars are disjoint, \(G_1+G_2\le G\). Longitudinal integration gives \(|a_1-a_2|^2\le G/w\). Splitting the difference of the component means into three terms gives
\[
\int_B|f-m|^2
\le G/\ell+\tfrac32(G/\ell+G/w)\le4G/w.
\]
This uses the union energy once. Squaring the trace decomposition with factor two gives \(R=2(\tau+\delta H^{-4})+8/(wH^4)\). The flat Jacobian is one, so the scaled lower bound is
\[
L=\frac1{H(R+1/(\ell H^2))}.
\]
For an additional check, set \(a=H\ell\) and \(b=HR\). Then \(L=a/(1+ab)\), \(0<a<1/2\), and
\[
0<\tfrac12-L
\le \frac1{2\sqrt H}+H^{-3}
+\frac{1+\delta}{2H^3}+\frac{4}{H(1-H^{-1/2})}
\le \frac1{2\sqrt H}+\frac{12}{H}.
\]
Thus the displayed scalar error bound also follows for real \(H\ge16\).

### 8. Disconnected, thin, and wide connections

**PROVED — CORRECT** (lines 183 and 190, `programs/scales.py`, lines 37–42). Use the fibre-constant trial function
\[
u(s,y)=
\begin{cases}
1&0\le s\le1/3,\\
3-6s&1/3\le s\le2/3,\\
-1&2/3\le s\le1.
\end{cases}
\]
Its trace has mean zero and squared norm \(2|\Sigma|\). Its Dirichlet quotient is \(18\int_{1/3}^{2/3}\int_0^1h^4\,dy\,ds\). With the transverse cutoff removed this is \(6H^{-4}\). With width \(w'=\delta/H^3\) the support at each middle slice has length at most \(2w'\), giving at most
\[
6(2w'H^4+H^{-4})=6(1-H^{-1/2}+H^{-4})<H/2
\]
for \(H\ge16\). Both scaled upper bounds tend to zero.

A high strip of width \(\delta\) between the collars costs, together with the collars alone,
\[
H[2(\delta-\tau)+(1-2\delta)\delta]
=\tfrac32(1-H^{-1/2})-2H\delta^2-2H^{-3}
\ge \tfrac98-\tfrac1{32}-\tfrac{2}{16^3}>1.
\]
This counts the connecting part only between the collars.

## Exact finite checks

### 9. Restricted energy forms

**COMPUTED — CORRECT** (`paper.md`, lines 185–189, `README.md`, lines 13–21, `programs/forms.py`, lines 9–87, `output/forms.txt`, lines 1–10).

I wrote `audit.py` from the energy and trace definitions. I used tensor Simpson quadrature on each rectangle, exact because the squared bilinear interpolant and its squared partial derivatives have degree at most two in each variable. I split the grid by reflection \(s\mapsto1-s\). The residual form is invariant, so the even and odd sectors have zero cross term. Each has 12 variables. For the even zero mode I fixed one nodal value to zero because adding a constant leaves both the energy and centred trace invariant. This retains every class modulo constants.

After clearing denominators, I tested leading principal minors by fraction-free integer elimination. All leading minors were positive on the reduced sectors for all nine heights and five modes. The tested targets were \(H^2/2\) for mode zero and \(\lambda j(j-2)/2\) for \(\lambda=1,2,3,4\). All 45 forms passed. All 18 missing-connection or missing-potential controls and the doubled target had negative directions. At \(H=16\) the first negative leading minor for the doubled target in my odd ordering was of order 12.

The released code uses the exact tensor mass and stiffness entries. Each boundary edge is counted once, periodic endpoints are identified, and the correction for the constant trace is \(+T_{\rm target}\,\mu\mu^\top/2\) in the residual, where \(\mu\) integrates the trace. The elimination correctly keeps the upper triangle. A zero residual diagonal with a nonzero off-diagonal gives a negative two-by-two determinant. A positive diagonal permits the Schur complement. The comparison with the smooth metric is valid because the omitted energy is nonnegative.

**PROVED — CORRECT.** Explicit witnesses for the three negative controls are as follows.

- Without the bridge take \(u=1\) through the left collar and \(u=-1\) through the right collar, interpolating linearly between \(\delta\) and \(1-\delta\), independently of \(y\). The reduced gradient energy is zero and the centred trace norm squared is two.
- With positive-mode potential removed take \(u=1\) on the base. The reduced energy is zero and the trace norm squared is two.
- For the doubled target use the first witness with the bridge restored. Its reduced quotient is \(2wH^4/(1-2\delta)\). At \(H=16\), \(\delta=3/128\) and \(w=3/2048\), so the quotient is \(12288/61<256\). This also explains why the failure applies to the reduced form. All three witnesses belong to the stated bilinear space.

### 10. Scalar checks and reproduction

**COMPUTED — CORRECT** (`paper.md`, line 190, `README.md`, lines 9 and 25, `programs/scales.py`, lines 18–45, `output/scales.txt`, lines 1–7, `run_checks.sh`, lines 1–15).

For every integer \(4\le j\le100\) I evaluated the support inequalities, \(w\le\ell\), the cost estimate, both bounds on \(L\), the wide-strip cost and the thin-strip quotient with exact fractions. All 97 heights gave the stated outcomes. I compared all six sample pairs exactly. For example, at \(H=16\) the cost upper bound is \(7577/8192\) and the scaled lower bound is \(1207173120/4831392887\).

I also verified all seven SHA-256 entries and executed the two supplied Python programs sequentially. Both outputs matched the saved text after removal of terminal newlines. The independent program matched the full forms output and all six scalar sample lines. The finite checks play no role in the all-height min–max proof.

## What failed

**PROVED — CORRECT.** The proposed negative controls fail for the explicit reasons above. I found no missing case, incorrect quantifier, or unsupported estimate in the theorem, cylinder example, or finite claims. In particular, the strip-end comparison keeps a fixed transverse box in all but one direction, and the longitudinal comparison incurs only \(1/w\). This gives \(\delta/(wH^2)=1/H\) in the scaled error, including when \(d=2\) and \(p=1\).

## What I did not check

**OPEN — outside the verified scope.** I did not audit the search history or access reports in line 199, independently prove every theorem in the cited papers, or verify the historical status statements. I checked the relevant source definitions, statements, and construction passages. I verified the manifest and program outputs directly without testing the shell wrapper on other platforms or Python versions. I did not compute the full smooth cylinder spectrum, test additional grids, or investigate uniform convergence for indices growing with \(H\).
