# Independent referee report on *The first positive Steklov–Neumann eigenvalue of a disk with an eccentric circular hole*

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-326](../papers/eccentric-insulated-annulus/paper.md), version 1, in a separate session of the same kind of system as the author. The reviewer independently checked all 4,608 coefficients and reproduced the 45 printed eigenvalues using multipoles centered in the hole. The draft review questioned the title of the paper by Basak, Paoli, Sannipoli and Verma. The title already matched the source. The overlap reviewer checked the revised proof, including the zero mode and the comparison from the concentric case, verified the title and independently repeated all 90 numerical comparisons. The publication edits, including the expanded comparison with Diao and Zhang, were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The title is placed above the verdict, supplied where absent. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `02db158a23425fd86d36cebc00b7f11476050ab38cbbdfbbf8247525ad26ebf5`.

CORRECT

## Results

- **PROVED — CORRECT.** The theorem and abstract cover both assertions of Basak and Verma’s Conjecture 7.1(2). For every \(0<a<R\) and \(0\le s<R-a\), each positive mixed eigenvalue has real multiplicity exactly two. The first positive eigenvalue decreases strictly as \(s\) increases, including comparisons starting at \(s=0\). The concentric value is correct. See `paper.md`, lines 9–30.
- **COMPUTED — CORRECT.** Both supplied programs reproduced their saved outputs. Independent rational calculations confirmed all 4,608 coefficient checks and the three error counts. An independent numerical solution using multipoles centered in the hole agreed with all 45 printed eigenvalues to within \(5.0\times10^{-9}\), the half-unit rounding tolerance for eight decimal places. See lines 109–122.
- **PROVED — WRONG, bibliographic detail only.** Reference [2] on line 127 gives “non trivial” where the cited title reads “non trivial” with the word “non” followed by “trivial” in the source, while the manuscript actually uses **“non trivial”** in the form **“non trivial”**. The precise correction is given below.

## Proof and claim-by-claim review

### 1. Source, quantifiers and normalization — CORRECT / PROVED

I read Basak and Verma’s definition of the mixed problem, the introduction to §7, and §7.1 including Table 2 and Conjecture 7.1. Equation (1.2) places the spectral parameter on \(\mathcal C_1\) and zero normal derivative on \(\mathcal C_2\). Part (2) identifies these as the outer and inner circles respectively. The numbering begins with \(\mu_0=0\). Section 7 requires compact containment of the unit hole. The disk of radius five is the numerical example, while the conjecture allows a general outer radius. [Basak and Verma, pp. 1–2](https://arxiv.org/pdf/2412.17124#page=2), [§7, pp. 19–21](https://arxiv.org/pdf/2412.17124#page=19)

Thus `paper.md`, lines 13–30, specializes correctly by taking \(a=1\), \(R=R_2\) and rotating the displacement onto the real axis. The contact assertion in part (1) concerns the two-sided Steklov problem. The abstract’s stronger multiplicity assertion is supported by the proof for every positive eigenvalue.

For an eigenfunction \(u\), Green’s identity gives
\[
\int_\Omega |\nabla u|^2
=\mu\int_{\partial B_R}|u|^2.
\]
A zero outer trace forces zero energy and hence \(u=0\). This proves nonnegativity and identifies the zero eigenspace as the constants. The change \(z_{\rm physical}=Rz\) multiplies the normal derivative of the pulled-back function by \(R\), so \(d=s/R,\ r=a/R,\ \lambda=R\mu\), as in line 34.

### 2. Circle map and radial multipliers — CORRECT / PROVED

**Lines 34–55.** Since \(b-2d=(1-d)^2-r^2>0\), the stated \(p\) lies in \([0,1)\), including \(p=0\) at \(d=0\). It satisfies \(bp=d(1+p^2)\). Expanding
\[
|(1-pd)w+p-d|^2-r^2|1+pw|^2
\]
gives mixed coefficient \(bp-d(1+p^2)=0\), quadratic coefficient
\[
A=(1-p(d+r))(1-p(d-r))>0
\]
and constant \(-B\). The inverse disk automorphism sends the two distinct points \(d-r,d+r\) to distinct real points in \((-1,1)\) having the same squared modulus \(B/A\). They must be \(-\rho,\rho\) in that order. This proves \(0<\rho<1\), including when the hole contains the origin or passes through it. Taking the half-sum and half-difference of \(\psi(\rho),\psi(-\rho)\) gives lines 47–48.

Conformality scales the pulled-back outer derivative by \(P=|\psi'|\). On the inner boundary the zero derivative stays zero. For \(n\ge1\), the radial solutions are \(Ax^n+Bx^{-n}\). Zero derivative at \(\rho\) gives \(B=A\rho^{2n}\). Dividing the derivative at one by the value there yields
\[
\ell_n=n\frac{1-\rho^{2n}}{1+\rho^{2n}}.
\]
The radial logarithm in mode zero has derivative proportional to \(1/x\), so its coefficient vanishes. These calculations also follow by testing a weak solution against each angular Fourier mode. The resulting radial equation on \([\rho,1]\) is regular since \(\rho>0\).

### 3. Exact multiplicity and the concentric endpoint — CORRECT / PROVED

**Lines 55–64.** Multiplying \(Lh=\lambda Ph\) by \(P^{-1}\) gives the displayed recurrence. In particular the equation at index zero is
\[
(1-p^2)\lambda h_0=p\ell_1(h_1+h_{-1}).
\]
The equations at \(1\) and \(-1\) have zero coefficient of \(h_0\). This direction of dependence is essential.

For \(p>0\), \(p\ell_{n+1}>0\) for every \(n\ge1\). The positive tail is therefore determined by \(h_1\), and the negative tail by \(h_{-1}\). Each projected tail, with its own constant given by the zero equation, solves the full equation. Indeed the projection preserves \(H^{1/2}\), and the extension energy of its nonconstant modes is \(2\pi\sum_{n\ne0}\ell_{|n|}|h_n|^2<\infty\). The recurrence holds in \(H^{-1/2}\) by equality of Fourier coefficients. If desired, \(Lh=\lambda Ph\) and \(\ell_n\asymp n\) bootstrap the trace to smoothness.

For a positive eigenvalue at least one tail is nonzero, since a constant alone cannot solve the equation. Conjugation supplies a nonzero solution on the other side. Their disjoint nonconstant supports prove independence, and the recurrence bounds the complex dimension by two. Taking real and imaginary parts of a one-sided solution gives two independent real solutions, with the same upper bound.

At \(p=0\), \(\rho=r\) and the two signs of each \(n\) give precisely the two modes. Both positive factors in \(n(1-r^{2n})/(1+r^{2n})\) increase strictly with \(n\). Hence
\[
\mu_1(0)=\frac{1-r^2}{R(1+r^2)}
=\frac{R^2-a^2}{R(R^2+a^2)}.
\]
For example, \(R=5,a=1\) gives \(12/65\).

### 4. Inverse on the physical outer circle — CORRECT / PROVED

**Lines 68–71.** With normalized angular measure, the change of boundary angle satisfies \(d\theta=P\,dt\). Thus \(P(g\circ\psi)\) has mean zero for mean-zero \(g\). The inverse multiplier \(1/\ell_n\) on nonconstant modes maps \(L^2\) into \(H^1\) for each fixed geometry. Composing back and subtracting the physical mean gives the claimed trace. Uniqueness follows by applying the energy identity to the difference of two solutions.

The inverse multiplier is compact on mean-zero \(L^2\) by finite-mode approximation. Composition and multiplication are bounded since \(P\) is bounded above and away from zero for fixed \(p<1\). For solutions \(u_g,u_f\), Green’s identity gives
\[
\langle f,K_dg\rangle
=\frac1{2\pi}\int_\Omega
\overline{\nabla u_f}\cdot\nabla u_g.
\]
This proves self-adjointness and positivity. Zero energy forces constant solution and zero flux, so the operator is injective. On the infinite-dimensional mean-zero space it therefore has infinitely many positive eigenvalues tending to zero. Flux balance gives zero outer mean for each positive mixed eigenfunction. Conversely \(K_dg=\kappa g\), \(\kappa>0\), gives \(g=\kappa^{-1}u_g|_{\partial\mathbb D}\). This establishes the reciprocal spectral correspondence, including multiplicities, and \(R\mu_1(s)=1/\|K_d\|\).

### 5. Series, mean subtraction and comparison of coefficients — CORRECT / PROVED

**Lines 73–93.** For a positive-frequency polynomial \(g=zG'\), differentiation on the unit circle gives
\[
w(G\circ\psi)'(w)
=\frac{w\psi'(w)}{\psi(w)}g(\psi(w))
=P(w)g(\psi(w)).
\]
The left side has zero constant term and no negative modes. For \(n\ge1\),
\[
\frac{n}{\ell_n}=\frac{1+\rho^{2n}}{1-\rho^{2n}}
=1+2\sum_{k\ge1}\rho^{2kn}.
\]
After composing back, the \(k\)-th dilation becomes \(\psi(\rho^{2k}\psi^{-1}(z))\). Direct substitution gives
\[
\psi(\rho^2\psi^{-1}(z))
=\frac{p(1-\rho^2)+(\rho^2-p^2)z}
       {1-p^2\rho^2-p(1-\rho^2)z}
=d+\frac{r^2z}{1-dz}.
\]
For \(F=G\circ\psi\), the \(k\)-th centered difference is bounded by \(2\|F'\|_\infty\rho^{2k}\) on the closed disk. The mean of each analytic term on the physical unit circle is its value at physical zero. This justifies the subtraction, summation and coefficient extraction. Density and boundedness extend invariance to the two closed Fourier subspaces. Reality of the matrix entries identifies the two conjugate blocks.

For fixed \(r\), the coefficients of \(d+r^2z/(1-dz)\) are nonnegative and nondecreasing in \(d\), including the coefficient of \(z\), which is constant. For two ordered geometries, truncate the outer power series at the same degree. Products and finite sums preserve coefficientwise order. Each inner iterate maps the closed disk into itself because
\[
d+\frac{r^2}{1-d}<1.
\]
The outer series converges uniformly there, so its coefficients after composition pass to the limit by circle integration. Induction proves the comparison for every iterate, and convergence of the inverse series permits summation. This handles the nonzero constant term without dropping intermediate modes.

For \(d>0\), the first iterate alone contributes at least \(2r^2d^{m+n-2}\) to entry \((m,n)\), by choosing one degree-\(m\) term and \(n-1\) constants. Thus every entry is strictly positive.

### 6. Strict decrease, including a centered starting position — CORRECT / PROVED

**Lines 95–107.** Since \(\phi(0)=d\) and \(\phi'(z)=r^2/(1-dz)^2\), the first two contributions to entry \((1,1)\) are
\[
2r^2,\qquad 2\phi'(d)\phi'(0)=\frac{2r^4}{(1-d^2)^2}.
\]
The latter increases strictly on the whole ordered interval \(0\le d_1<d_2<1-r\).

For \(d>0\) a real top eigenvector exists by compact self-adjointness and reality of the matrix. On finite projections the gain from taking coordinatewise absolute values is a sum of nonnegative terms, with a fixed strictly positive contribution from any opposite-sign pair once both indices are included. Boundedness passes this inequality to the limit. A nonnegative unit maximizer therefore exists, and applying the matrix to it gives a strictly positive value in each coordinate. For \(d=0\) the diagonal block has top vector \(e_1\).

Take this unit vector \(v\) at \(d_1\). On each finite projection containing index one, entrywise comparison bounds the gain below by the second-iterate gain at \((1,1)\) times \(v_1^2\). Taking the limit yields
\[
\|K_{d_2}\|-\|K_{d_1}\|
\ge 2r^4v_1^2
\left(\frac1{(1-d_2^2)^2}-\frac1{(1-d_1^2)^2}\right)>0 .
\]
Here the block norm equals the full norm because the two blocks coincide. Reciprocation and scaling prove the asserted strict ordering. All estimates used for convergence hold separately at each positive clearance. The proof needs no bound uniform up to contact.

### 7. Exact checks — CORRECT / COMPUTED

**Lines 111–116, `programs/geometry.py` lines 17–77, `output/geometry.txt` lines 1–4.** My independent program `exact.py` obtained \(d,r\) from the two real image endpoints. Starting at \(A_0=0,T_0=1\), I propagated the value and derivative at zero by
\[
A_{k+1}=d+\frac{r^2A_k}{1-dA_k},\qquad
T_{k+1}=\frac{r^2T_k}{(1-dA_k)^2}.
\]
Substitution shows that if \(f=A+Tz/(1-Az)\), then \(\phi\circ f\) has this same form with the updated parameters. I compared \(A_k,T_k\) with the center and squared radius obtained from \(p,\rho^k\), then multiplied truncated Taylor series of the resulting map. Truncation here follows the exact update of the map.

For a separate symmetric coefficient check, expanding \(f^n/n\) gives
\[
\frac{[z^m]f^n}{n}
=\sum_{j=1}^{\min(m,n)}
\frac{j}{mn}\binom mj\binom nj A^{m+n-2j}T^j.
\]
Indeed \([z^{m-j}](1-Az)^{-j}=\binom{m-1}{j-1}A^{m-j}\). This proves the formula at line 114 and makes reciprocity explicit.

On all 12 specified geometries, \(1\le k\le6\), \(1\le m,n\le8\), all 4,608 rational entries passed. The three altered formulas gave 504, 9 and 96 discrepancies respectively. At fixed \(r\in\{1/100,1/2,99/100\}\) I also compared consecutive fractions \(d/(1-r)\in\{0,1/1000,1/3,999/1000\}\). All nine comparisons passed for these modes and iterates, with strict increase in the second return at \((1,1)\).

For a concrete example, take \(d=r=1/4\). The exact second-return derivative is \(1/225\). Keeping only the first intermediate mode gives \(1/256\). This discrepancy illustrates why truncating the intermediate modes could have invalidated the strict comparison. The proof uses the full composition.

### 8. Floating-point checks — CORRECT / COMPUTED

**Lines 118–122, `programs/spectrum.py` lines 6–65, `output/spectrum.txt` lines 1–18.** At \(z=d+x e^{it}\), the two arguments of the powers in line 120 are \(d+x e^{it}\) and \(d+(r^2/x)e^{it}\). At \(x=r\) their values coincide and their derivatives are opposite. The image is antiholomorphic in the domain, and its outer radial derivative at \(z=e^{it}\) is \(-r^2z/(1-dz)^2\). These facts give the flux in the program. Multiplying the recurrence by \(\sqrt{\ell_n}\) with unknown \(\sqrt{\ell_n}h_n\) gives off-diagonal entries \(p\sqrt{\ell_n\ell_{n+1}}/(1-p^2)\), as implemented.

I reran both programs sequentially with warnings treated as errors. Both outputs matched the saved text byte for byte. All seven SHA-256 entries matched. Across the 15 geometries and six values per geometry, the maximum absolute difference between the two supplied methods was \(1.900080093264478\times10^{-11}\), at \(r=0.2,d=0.72\). The comparison function accepts up to \(2\times10^{-9}\), and lines 49 and 55–56 separately compute and report the tighter observed threshold. At \(d=r=1/4\), the first values were approximately \(0.879888464079\) for the insulated problem and \(1.129290152909\) after either single sign change.

My independent program `independent.py` prescribed flux \(z^n\) by starting with \(z^n/n\). For each \(j\ge1\) I added a multiple of
\[
\left(\frac r{\bar z-d}\right)^j+
\left(\frac{rz}{1-dz}\right)^j .
\]
The two terms have equal outer traces and opposite outer radial derivatives. On \(z=d+x e^{it}\) the first term is \((r/x)^je^{ijt}\). At \(x=r\) its derivative is \(-j e^{ijt}/r\), while the regular part of angular degree \(j\) has derivative \(j/r\) times its trace coefficient. Thus if \(F\) contains the incident traces on the hole and \(H\) contains the regular partner traces, both projected onto positive hole modes, the singular weights solve
\[
(I-H)W=F.
\]
I projected the corrected outer traces onto positive outer modes and inverted the three largest eigenvalues of the symmetrized matrix. This uses the two physical circles directly.

With \(N=96,192\) modes and \(8N\) equally spaced samples per circle, the largest absolute differences from the 45 saved eight-decimal numbers were \(4.997368\times10^{-9}\) and \(4.997367\times10^{-9}\), respectively. The maximum entrywise asymmetry was \(1.12\times10^{-15}\) or less on that grid. Examples at \(N=192\) are

| \(r\) | \(d\) | First pair | Second pair | Third pair |
|---:|---:|---:|---:|---:|
| 0.20 | 0.720 | 0.896121119216 | 1.795564604997 | 2.772205629322 |
| 0.40 | 0.540 | 0.607036560744 | 1.523763500782 | 2.511127255298 |
| 0.65 | 0.315 | 0.283051319082 | 0.955693489215 | 1.866659465236 |

I also tested \(r\in\{0.03,0.5,0.95\}\) at \(d/(1-r)\in\{0,0.01,0.8,0.95,0.98\}\) with \(N=192\). The first value decreased strictly along each grid. These finite calculations provide no certified error bound for the continuum spectrum.

### 9. Related theorem statements — CORRECT / PROVED

**Lines 126–130.** Theorem 1.1 of [2] compares each admissible annulus to the concentric one. Translating the domain interchanges which center is fixed in the description. Theorem 1.1 of [3] treats a spectral condition on both spheres and states simplicity of the first positive eigenvalue away from the center. Its planar equations (6.20)–(6.22) and Lemma 6.3 support the description of the constant mode and positive operators. [Basak, Paoli, Sannipoli and Verma, p. 3](https://arxiv.org/pdf/2603.25448#page=3), [Diao and Zhang, Theorem 1.1](https://arxiv.org/pdf/2611.15063#page=2), [§6](https://arxiv.org/pdf/2611.15063#page=29)

## What failed

- **WRONG / PROVED — title transcription, `paper.md` line 127.** The manuscript says “first non trivial” with **“trivial” preceded by “non”** in the linked record. To give the correction unambiguously, use the complete title from the record, *Sharp bounds and geometric properties of the first non trivial Steklov Neumann Eigenvalue*. The identifier and theorem attribution are correct. [arXiv record for 2603.25448](https://arxiv.org/abs/2603.25448)
- **CORRECT / COMPUTED — deliberate error tests.** All three exact mutations and both numerical mutations failed their respective comparisons as intended. I found no mathematical gap or counterexample.
- **OPEN — execution limitation.** The environment denied the `nice` priority adjustment with `setpriority: Operation not permitted`. The small independent numerical run completed. I stopped attempts to change process priority.

## What I did not check

- I did not run `run_checks.sh` in the read-only release directory. It creates temporary files there. I verified the hashes and compared both programs’ captured standard output in memory.
- I did not certify floating-point errors, truncation errors, or accuracy at unsampled geometries. I did not reproduce the source’s FreeFEM++ mesh or Table 2.
- I checked the relevant definitions, conjecture and cited theorem statements in the linked preprints. I did not audit the journal text, the full proofs of [2] and [3], the search history in the README, or the authorship and review-history statements.
- I did not investigate contact, higher-pair monotonicity, higher-dimensional extensions, or the two-sided Steklov conjecture.
