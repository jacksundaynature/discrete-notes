# Strict parity interlacing and the second Steklov eigenvalue of an eccentric annulus

2026-12-27 (version 1)

> **Status.** AMR-2026-355, version 1. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution of AMR-2026-355. OpenAI Codex then verified the argument and wrote the proof, programs and text. Anthropic Claude commissioned the work. The proof is analytic. The computer-assisted checks are supplementary. Nothing in Lean. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) ([ANS-3057](../../reviews/ANS-3057-codex-review-AMR-2026-355.md)) reviewed a draft of version 1 and returned CORRECT. A separate OpenAI Codex session, the same kind of system as the author of the verified draft, checked the sources and overlap with earlier work. The reviewer checked the spectral argument, the brackets and the numerical comparisons. The overlap reviewer also identified a higher-mode example in [Drew Garman’s manuscript](https://github.com/idirectships/solved-conjectures/blob/bedb20434ae61ec9188bce5f66ae33101b70e5ad/solves/steklov-annulus-eighth-order/paper.tex). Its eigenvalues lie above the cutoff. No proof repair was required. The publication edits were not reviewed again. No human has checked anything. There is no formal proof or claim of novelty.

## Abstract

The second positive Steklov eigenvalue of a circular annulus with fixed radii decreases strictly as the hole moves away from the centre. This proves the second-eigenvalue monotonicity in Basak and Verma [1, Conjecture 7.1(1)] throughout the admissible interval. We use the planar coefficient equations of Diao and Zhang [2, §6], who proved the first-eigenvalue result. In symmetric coordinates the even operator adds one square to the odd quadratic form. We show that the vector defining this square couples to every eigenvector of the odd operator with positive eigenvalue. This gives strict alternation and simplicity of the positive spectrum below the reciprocal outer radius for nonconcentric circles.

## 1. Problem and theorem

In [1, (1.1), p. 2] the boundary condition is Steklov on both circles. The indexing starts at zero and repeats eigenvalues according to multiplicity, as also seen in §2.2 and Table 1. The second *distinct* positive value in [1, Theorem 2.1] uses a separate convention. Section 7, p. 19, requires compact containment of the unit hole. With the outer ball of radius $`R_2>1`$ centred at zero, §7.1, p. 21, asks in Conjecture 7.1(1) whether the first two positive eigenvalues

> decrease as distance between centers of both the ball increases.

Here the displacement is the centre distance, and the outer radius is arbitrary even though Table 2 uses 5. The following sentence specifies a concentric maximum and a touching minimum. Only the limiting interpretation of the latter applies to compact containment.

Rotate, then divide lengths by $`R_2`$. Write $`r=1/R_2`$, $`e=\sqrt{t_1^2+t_2^2}/R_2`$ and

```math
\Omega=\{z\in\mathbb C: |z|<1,\ |z-e|>r\},\qquad 0<r<1,\quad 0\le e<1-r.
```

Let $`0=\lambda_0<\lambda_1\le\lambda_2\le\cdots`$ be the spectrum of $`\Delta u=0`$ in $`\Omega`$, $`\partial_\nu u=\lambda u`$ on its boundary, with outward normal. The original eigenvalues are $`\sigma_k=\lambda_k/R_2`$ by scaling the normal derivative. We use the standard discrete spectrum and smooth boundary regularity of the Steklov problem on smooth bounded domains. Reflection in the real axis splits the real eigenspaces into even and odd parts.

**Theorem (proved).** For fixed $`r`$, both $`\lambda_1`$ and $`\lambda_2`$ are continuous and strictly decreasing in $`e`$ on $`[0,1-r)`$. At zero they coincide with multiplicity two. For $`e>0`$,

```math
0<\lambda_1<\lambda_2<\min(1,\lambda_3).
```

For a nonconcentric annulus the positive eigenvalues in $`(0,1)`$ are simple and alternate strictly, starting even, odd. In particular the lowest odd mode remains second. Each of the first two eigenvalues has its unique maximum at zero and tends from above to its infimum at contact. We leave the spectral problem on the singular touching domain open.

## 2. A symmetric coefficient equation

We derive the planar equations [2, (6.8)–(6.12), Propositions 6.2 and 6.4] to specify the Hilbert space and the multiplicities. For $`0\le\lambda<1`$ put

```math
\alpha_n=\frac{n+\lambda}{n-\lambda},\quad
\beta_j=\frac{j+r\lambda}{j-r\lambda},\quad
D=1+r^{-1}+\lambda\log r>2,\quad h=\lambda/D .
```

The bound follows from $`\log(1/r)<1/r-1`$. On real $`\ell^2`$ indexed from one set

```math
d_n=\sqrt{\alpha_n/n},\quad
P_{jn}=\binom nj r^j e^{n-j}\ (0\le j\le n),\qquad P_{jn}=0\ (j>n),
```

```math
M_{jn}=\sqrt{j\beta_j}\,P_{jn}d_n\quad(j\ge1),\qquad
v_n=d_n e^n,\qquad A=M^*M,\quad B=A+hvv^* .
```

Take $`0^0=1`$. For $`\rho=e+r<1`$, the norm of column $`n`$ of $`M`$ is at most $`\sqrt{\alpha_1\beta_1}\rho^n`$ by $`j\le n`$ and the binomial theorem. Thus $`M`$ is Hilbert–Schmidt and both Gram operators are compact, positive semidefinite and norm continuous in the parameters by local geometric domination. In particular

```math
0\le A_{nk}\le B_{nk}\le C\rho^{n+k},\qquad C=\alpha_1(\beta_1+h).
```

**Reduction.** For $`0<\lambda<1`$ the odd and even eigenspaces are respectively isomorphic to the fixed spaces of $`A`$ and $`B`$.

Indeed a real harmonic function has the expansion

```math
u=C_0+b\log|z-e|+
{\rm Re}\left(\sum_{n\ge1}a_n z^n+\sum_{j\ge1}b_j(z-e)^{-j}\right)
```

in the even case, with real coefficients. In the odd case drop the constant and log and take the imaginary part of the regular series minus the singular series. To see completeness, apply Cauchy's formula to $`u_x-iu_y`$ between circles just inside the two boundaries. The outer integral gives the regular series of the derivative, the inner one its negative powers about $`e`$. Moving the circles to the boundaries gives convergence locally throughout their respective discs of regularity and exteriors. Uniqueness follows by the same contour projections. The residue at the hole is real since the real part of the period is zero. Integration gives the log and leaves one real constant. Reflection gives the stated real coefficient conventions. For smooth eigenfunctions the regular derivative has smooth outer trace since the singular derivative extends across that circle, hence $`\sum n^2a_n^2<\infty`$ by Parseval.

Translation of the regular powers to the inner centre and of the poles to the outer centre gives

```math
H_j=\sum_{n\ge j}\binom nj e^{n-j}a_n,\qquad
J_n=\sum_{j=1}^n\binom{n-1}{j-1}e^{n-j}b_j.
```

The inner mode of order $`j\ge1`$ at radius $`s`$ is $`H_js^j+b_js^{-j}`$. Applying $`-\partial_s`$ at $`r`$ gives $`b_j=r^{2j}\beta_jH_j`$. The outer mode at radius $`s`$ is $`a_ns^n+(J_n-be^n/n)s^{-n}`$, using the real logarithm expansion, with $`b=0`$ for odd modes. Applying $`\partial_s`$ at one yields

```math
a_n=\alpha_n(J_n-be^n/n).
```

These identities follow first for Fourier coefficients on interior circles and then by smooth traces. The even means give

```math
b=\lambda C_0,\qquad -b/r=\lambda(C_0+b\log r+\sum_{n\ge1}a_ne^n),
\qquad b=-h\sum_{n\ge1}a_ne^n .
```

Now $`x_n=a_n/d_n`$ belongs to $`\ell^2`$. Substitution using $`n\binom{n-1}{j-1}=j\binom nj`$ gives $`x=Ax`$ or $`x=Bx`$ with the stated parity. All other coefficients are determined. Conversely, any fixed vector has $`x_n=O(\rho^n)`$ by the entry bound. The regular series therefore extends past the unit circle. Its Taylor coefficients at $`e`$ satisfy $`H_j=O(R^{-j})`$ for any $`r<R<1-e`$ by Cauchy's estimate, so $`b_j=O((r^2/R)^j)`$. Both series and their derivatives converge at the required boundaries. Reconstructing the means and reversing the mode equations proves the assertion. This argument uses no bounded inverse for the diagonal $`(d_n)`$ on all of $`\ell^2`$.

## 3. Crossings and the first two levels

Write $`\mu_k(K)`$ for the decreasing eigenvalues of a positive compact operator with multiplicity. Both operators have infinite rank since the first $`N`$ columns of $`M`$ are independent by triangularity for every $`N`$.

At $`\lambda=0`$, $`A=B`$ and their norm is at most $`\rho^2`$. In fact for a finite vector $`x`$ let $`f(z)=\sum x_n z^n/\sqrt n`$. Integrating $`|f'|^2`$ with area divided by $`\pi`$ over the disc of radius $`r`$ centred at $`e`$ gives $`\|Mx\|^2`$ by Taylor expansion. The integral over the enclosing disc of radius $`\rho`$ at zero is $`\sum\rho^{2n}|x_n|^2`$. Density proves the bound. As $`\lambda\uparrow1`$, the first diagonal entry is at least $`\alpha_1\beta_1r^2\to\infty`$.

Every $`\mu_k`$ increases strictly with $`\lambda`$. Write either operator as $`K=LQL`$, with $`L`$ diagonal of entries $`\sqrt{\alpha_n}`$. The middle form increases weakly since each $`\beta_j`$ increases and $`h'=(1+r^{-1})/D^2>0`$. For $`\lambda'<\lambda''`$, map the top $`k`$ dimensional subspace at the smaller parameter by $`T=L(\lambda'')^{-1}L(\lambda')`$. For each nonzero vector there,

```math
\langle Tx,K(\lambda'')Tx\rangle\ge\langle x,K(\lambda')x\rangle,
\qquad \|Tx\|<\|x\|.
```

Compactness of the unit sphere in this subspace gives a strict improvement of the minimum Rayleigh quotient. Min–max and norm continuity now identify each crossing of one with the corresponding positive parity eigenvalue below one, counting simultaneous crossings by the reduction. In particular each top eigenvalue crosses exactly once.

For $`e=0`$ both matrices are diagonal with strictly decreasing entries $`\alpha_n\beta_n r^{2n}`$. For $`e>0`$ every entry is positive by the row $`j=1`$. A unit maximizer of the quadratic form can be replaced by its coordinatewise absolute value. The eigenvector equation then makes every coordinate positive, and equality in the absolute-value comparison forces a common sign. Two orthogonal maximizers are impossible. At fixed $`0<\lambda<1`$ each top eigenvalue strictly increases with $`e`$. All entries increase weakly, and the $`(2,1)`$ entry increases strictly. Pairing the difference against the positive top vector at the larger displacement and the nonnegative top vector at the smaller gives the difference of the top eigenvalues times their positive overlap. This also works from zero, where the smaller vector is the first coordinate vector. Thus both roots decrease strictly. Continuity follows by bracketing each root between nearby parameters with top eigenvalues on opposite sides of one.

For $`e,\lambda>0`$, min–max on $`v^\perp`$ and the positive update give

```math
\mu_k(B)\ge\mu_k(A)\ge\mu_{k+1}(B).
```

The top odd vector pairs strictly positively with $`v`$, so its Rayleigh quotient increases strictly in $`B`$. Furthermore, any $`B`$ eigenvector at $`\mu_1(A)`$ would be orthogonal to $`v`$ by pairing its equation with that odd vector. It would then be a top vector of $`A`$, a contradiction. Thus up to and including the first odd crossing the second even branch stays strictly below one. This identifies the first two positive eigenvalues and proves their simplicity off centre. At zero the two identical first crossings give multiplicity two. Scaling back proves the monotonicity and extrema assertions, with one-sided limits by positivity and monotonicity.

## 4. Strict alternation beyond the first pair

Fix $`e>0`$ and $`0<\lambda<1`$. We prove that every positive eigenvalue of $`A`$ is simple and its eigenvector pairs nontrivially with $`v`$. The extra step is needed because a rank-one update can leave lower modes fixed.

**Minors.** All finite minors of $`P`$ in increasing index order are nonnegative. After positive row and column scalings this is the Pascal matrix $`\binom nj`$. Count paths from $`(-n,0)`$ to $`(0,j)`$ with steps $`(1,0),(1,1)`$. In the determinant expansion, swapping tails at the first shared vertex (in a fixed topological order, with a fixed pair of labels) cancels intersecting families. Disjoint paths preserve order since the path starting farther left must pass strictly above the later start. In particular rows $`1,\dots,k`$ against any increasing positive columns have positive determinant, by taking all rises first on each path. The same holds for rows $`0,\dots,k-1`$.

Consequently every minor of $`A`$ and every minor of the matrix $`[v,A]`$ with $`v`$ first is strictly positive. Indeed a minor of $`A`$ expands by Cauchy–Binet into products of two minors of $`P`$ with common row set and positive weights. Rows $`1,\dots,k`$ give a positive term for size $`k`$. With $`v`$ included, the left minor uses row zero first and the other rows common to both factors. Choose common rows $`1,\dots,k-1`$. These expansions are finite for fixed columns by triangularity.

**Coupling.** The matrix $`F_k=[v,Av,\dots,A^{k-1}v]`$ has all its maximal minors positive. Start with $`v`$ and expand $`[v,AF_{k-1}]`$ along the first column and by Cauchy–Binet on the remaining columns. After collecting the first-column expansion, each term is a minor of $`[v,A]`$ using its first column times a maximal minor of $`F_{k-1}`$. Truncating the summed indices and taking limits is legitimate by boundedness of $`A`$ and convergence in $`\ell^2`$, and retains any one positive term.

Let $`u_i`$ be orthonormal eigenvectors of $`A`$ for the positive eigenvalues in nonincreasing order $`a_i`$. On the exterior power of order $`k`$, the induced operator has matrix entries the order-$`k`$ minors in the basis of increasing coordinate wedges. It is compact by finite-rank approximation. Wedges of an eigenbasis including the kernel diagonalize it with eigenvalues the corresponding products. Its largest eigenvalue $`a_1\cdots a_k`$ is simple by the positive-entry argument of §3. Hence $`a_k>a_{k+1}`$ for every $`k`$, and the wedge of the first $`k`$ eigenvectors can be oriented with strictly positive coordinates. Its inner product with the wedge of the columns of $`F_k`$ is positive. Equivalently,

```math
0\ne\det[\langle u_i,A^{j-1}v\rangle]_{i,j=1}^k
=\prod_{i=1}^k\langle u_i,v\rangle
\prod_{i<j\le k}(a_j-a_i).
```

Thus no $`a_i`$ can be shared with $`B`$, by the same pairing argument used for $`a_1`$. Both interlacing inequalities are strict at every index. At an odd crossing of index $`k`$, exactly $`k`$ even branches have crossed and the next is below one. At an even crossing of index $`k`$, exactly $`k-1`$ odd branches have crossed. This proves strict alternation and simplicity even when only an initial segment crosses below the cutoff.

## 5. Checks

**Exact brackets.** For the original radii 5 and 1 at distance 2.5, the following open intervals are certified by `programs/brackets.py`, conditional on the reduction above.

```math
0.1609104075<\sigma_1<0.1609104076,\qquad
0.1760828403<\sigma_2<0.1760828404.
```

For the leading $`N=96`$ square, diagonal conjugation by $`d_n`$ gives the nonnegative matrix $`{\rm diag}(d_n^2)P^*{\rm diag}(b_j)P`$ with $`b_0=h`$ or zero and $`b_j=j\beta_j`$ for positive indices. Indeed, conjugate the finite symmetric matrix by multiplying on the left by the diagonal of the $`d_n`$ and on the right by its inverse. Here row zero is included. No higher row contributes. The program rounds each nonnegative factor down or up in units of $`10^{-50}`$ and multiplies with integers. For $`\log 5`$ it sums $`2z^k/k`$ over odd $`k\le119`$ at $`z=2/3`$ and bounds the remainder by $`2z^{121}/(121(1-z^2))`$. For a positive test vector the smallest and largest component ratios of image to input bound the finite spectral radius by pairing with a nonnegative left top vector. At the high endpoint the lower ratio exceeds one. At the low endpoint the upper ratio plus

```math
2\alpha_1(\beta_1+\lambda/2)\rho^{N+2}/(1-\rho^2)
```

is below one. This bounds the infinite top eigenvalue since the omitted entries have squared sum at most twice the product of the full and tail geometric sums times $`C^2`$. The test uses $`\lambda=5\sigma`$ and rejects both reversed endpoint tests.

**Numerical.** The independent `programs/modes.py` pulls the domain back by $`z=(w+a)/(1+aw)`$, choosing $`a`$ and inner radius $`s`$ so $`\pm s`$ map to $`e\pm r`$. In log radius the harmonic equation separates on a cylinder of length $`L=-\log s`$. For a sine or cosine of frequency $`n>0`$, solving $`f''=n^2 f`$ with prescribed endpoint values gives the energy matrix with diagonal $`n\coth(nL)/2`$ and off-diagonal $`-n/(2\sinh(nL))`$ after division by $`2\pi`$. The linear zero mode has diagonal $`1/L`$ and off-diagonal $`-1/L`$. Boundary mass uses sampled arc length $`|w|(1-a^2)/|1+aw|^2`$ on each circle. Omitting the conformal factor fails the comparison with Table 2.

For $`r=0.2,0.5,0.75,0.9,0.96`$ and $`e=k(1-r)/8`$, $`0\le k\le7`$, the first four positive values per sector agreed within $`2\cdot10^{-9}`$ at cutoffs 100 and 128. The two lowest modes decreased on each grid. An exploratory comparison at cutoffs 48 and 64 for the smaller ratio 0.05 gave a discrepancy above 0.05 among the eight values at displacement 0.83125. The program retains this point as a failure control. The seven Steklov pairs in [1, Table 2] agree within $`10^{-5}`$ in original units. At distance 2.5 the printed 0.160911 and 0.176084 both differ from rounding the exact brackets to six decimal places. The floating-point comparisons give no error certificate. Near-coincident higher pairs may be unresolved. The proof uses no numerical step.

## 6. Sources and scope

1. S. Basak and S. Verma, [Bounds for higher Steklov and mixed Steklov Neumann eigenvalues on domains with holes](https://arxiv.org/pdf/2412.17124v1), especially pp. 2, 5, 19–21.
2. H. Diao and J. Zhang, [Strict Monotonicity of the First Positive Steklov Eigenvalue on Eccentric Spherical Shells in Every Dimension](https://arxiv.org/pdf/2611.15063v1), §6, especially (6.11)–(6.12), Propositions 6.4–6.5 and (6.44).

Theorem 1.1 of [2] proves monotonicity for the first positive eigenvalue. Equation (6.12) there gives the rank-one term. Ordering the second mode requires excluding a competing even crossing. Sections 2–3 give a short extension of [2]. Section 4 uses the minors of the translation matrix to exclude coincidences throughout the window. No conclusion is drawn here about higher-mode monotonicity, higher dimensions, mixed boundary conditions or a realization at contact. The source versions used were the preprints. We did not read the journal version of [1] or check every citing work.

## Changes

Version 1, 2026-12-27. Initial report.
