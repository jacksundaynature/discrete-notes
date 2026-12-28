# The first positive Steklov–Neumann eigenvalue of a disk with an eccentric circular hole

2026-12-27 (version 1)

> **Status.** AMR-2026-326, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is analytic. Exact rational checks and floating-point comparisons are supplementary. Nothing in Lean. A separate OpenAI Codex session ([ANS-1794](../../reviews/ANS-1794-codex-review-AMR-2026-326.md)), the same kind of system as the author, reviewed a draft of version 1. The reviewer independently checked all 4,608 coefficients and reproduced the 45 printed eigenvalues using multipoles centered in the hole. The draft review questioned the title of the paper by Basak, Paoli, Sannipoli and Verma. The title already matched the source. The overlap reviewer checked the revised proof, including the zero mode and the comparison from the concentric case, verified the title and independently repeated all 90 numerical comparisons. The publication edits, including the expanded comparison with Diao and Zhang, were not reviewed again. [Basak, Paoli, Sannipoli and Verma](https://arxiv.org/abs/2603.25448) compared each displacement with the concentric case. [Diao and Zhang](https://arxiv.org/pdf/2611.15063#page=28) derived a related planar reflection formula for the two-sided Steklov problem. [AMR-2026-325](../ellipse-insulated-hole/paper.md) compares two prescribed distances for nearly circular ellipses. No human has checked anything. There is no formal proof or claim of novelty.

## Abstract

We prove both assertions of Basak and Verma's Conjecture 7.1(2) [1] for the planar Steklov–Neumann problem. As the hole moves away from the center, the first positive mixed eigenvalue decreases strictly throughout the range of positive clearance. Every positive eigenvalue has multiplicity exactly two. A conformal change of coordinates gives a three-term recurrence for multiplicity and a series of disk maps for strict comparison. The proof uses no numerical estimates.

## 1. Problem and theorem

Remove the closed disk of radius $`a`$ centered at $`(s,0)`$ from the open disk of radius $`R`$ centered at zero, where $`0<a<R`$ and $`0\le s<R-a`$. In the remaining domain $`\Omega`$ consider

```math
\Delta u=0,\qquad
\partial_\nu u=\mu u\ \text{on the outer circle},\qquad
\partial_\nu u=0\ \text{on the inner circle}.
```

Here $`\nu`$ is the outward unit normal of the domain. Count real eigenvalues with multiplicities starting at $`\mu_0=0`$. For an eigenfunction, Green's identity gives

```math
\int_\Omega |\nabla u|^2=\mu\int_{|z|=R}|u|^2\,ds.
```

A vanishing outer trace would force a constant with zero trace. Thus the boundary integral is positive, all eigenvalues are nonnegative and only constants have eigenvalue zero.

**Theorem (proved).** For each admissible displacement,

```math
0<\mu_1(s)=\mu_2(s)<\mu_3(s)=\mu_4(s)<\cdots .
```

For $`0\le s_1<s_2<R-a`$ one has $`\mu_1(s_1)>\mu_1(s_2)`$, with

```math
\mu_1(0)=\frac{R^2-a^2}{R(R^2+a^2)}.
```

In [1, (1.2), §7 and §7.1, pp. 2, 19, 21], the hole has radius one and center $`(t_1,t_2)`$, with its closure in the outer disk of radius $`R_2`$. Take $`a=1`$, $`R=R_2`$ and rotate so that $`s=\sqrt{t_1^2+t_2^2}`$. Conjecture 7.1(2) asks for multiplicity two and decrease of the first nonzero mixed eigenvalue. The touching configuration mentioned in part (1) lies outside the stated compact containment hypothesis.

## 2. The two Fourier signs

Scale by $`R`$, writing $`d=s/R`$, $`r=a/R`$ and $`\lambda=R\mu`$. Identify the unit disk with $`\mathbb D`$ in the complex plane. Put

```math
b=1+d^2-r^2,\qquad p=\frac{2d}{b+\sqrt{b^2-4d^2}},\qquad
\psi(w)=\frac{w+p}{1+pw}.
```

Since $`b>2d`$, we have $`0\le p<1`$. The map $`\psi`$ preserves the disk and

```math
|\psi(w)-d|^2-r^2
=\frac{A|w|^2-B}{|1+pw|^2},\qquad
A=(1-pd)^2-p^2r^2,\quad B=r^2-(p-d)^2.
```

The linear term vanishes by $`bp=d(1+p^2)`$. We have $`A=(1-p(d+r))(1-p(d-r))>0`$. The inverse automorphism sends $`d-r,d+r`$ to distinct, ordered real points in $`(-1,1)`$ with the same squared modulus $`B/A`$. They are therefore $`-\rho,\rho`$ with $`0<\rho=\sqrt{B/A}<1`$. Thus the map $`\psi`$ sends the annulus $`\rho<|w|<1`$ onto the scaled domain. Substituting the real endpoints $`\psi(\pm\rho)=d\pm r`$ gives

```math
d=\frac{p(1-\rho^2)}{1-p^2\rho^2},\qquad
r=\frac{\rho(1-p^2)}{1-p^2\rho^2}.
```

Write $`w=e^{it}`$ on the outer circle. Conformality multiplies the normal derivative under pullback by $`P=|\psi'(w)|=(1-p^2)/|1+pw|^2`$ and preserves the zero inner flux. On the concentric annulus the outer trace $`h`$ of the pullback has outer derivative $`Lh`$, where

```math
L_0=0,\qquad L_{\pm n}=\ell_n=n\frac{1-\rho^{2n}}{1+\rho^{2n}}\quad(n\ge1).
```

Indeed the constant extends constantly and mode $`\pm n`$ has radial factor $`x^n+\rho^{2n}x^{-n}`$ at radius $`x`$, normalized by its value at one. These formulas also apply to weak solutions by taking Fourier coefficients in the radial equation, with the inner condition eliminating the logarithm in mode zero. The equation is

```math
P^{-1}Lh=\lambda h,\qquad P^{-1}=\frac{1+p^2+p(w+w^{-1})}{1-p^2}.
```

Write $`h_n`$ for the Fourier coefficients of $`h`$. At index zero we have

```math
(1-p^2)\lambda h_0=p\ell_1(h_1+h_{-1}).
```

For $`n\ge1`$ the positive coefficients satisfy

```math
p\ell_{n-1}h_{n-1}+(1+p^2)\ell_n h_n+p\ell_{n+1}h_{n+1}
=(1-p^2)\lambda h_n,\qquad \ell_0=0.
```

The negative coefficients obey the same equations with indices reflected. For $`p>0`$ each side is determined by its first coefficient since $`p\ell_{n+1}>0`$. Neither recurrence uses $`h_0`$. For $`\lambda>0`$ keep just one sign of the nonconstant modes and recompute $`h_0`$ from the zero equation. This solves every coefficient equation.

The projected trace still belongs to $`H^{1/2}`$. Writing the recomputed trace again as $`h`$, its radial extension has Dirichlet energy $`2\pi\sum_{n\ne0}\ell_{|n|}|h_n|^2<\infty`$ by Green's identity on finite sums and orthogonality. The normalized radial factors are bounded by one, so the partial sums converge in $`H^1`$. The boundary equation holds in $`H^{-1/2}`$ by equality of coefficients. In fact $`Lh=\lambda Ph`$ gains one derivative for the trace at each step since $`P`$ is smooth and $`\ell_n/n\ge(1-\rho^2)/(1+\rho^2)>0`$.

An eigenfunction for a positive eigenvalue must have a nonzero Fourier coefficient of nonzero index. Choose the sign containing such a coefficient. Its projection and the complex conjugate of that projection have disjoint nonconstant supports, hence are independent. The recurrence bounds the complex dimension by two, and real and imaginary parts of the projection give two independent real eigenfunctions. At $`p=0`$, $`\rho=r`$ and the multipliers $`\ell_n`$ increase strictly since both positive factors increase. Each positive level thus has exactly the two modes $`\pm n`$, and dividing $`\ell_1`$ by $`R`$ gives the stated concentric value.

## 3. An outer boundary inverse

Use normalized angular measure on each unit circle. Denote by $`K_d`$ the map from mean-zero outer flux $`g`$ to outer trace of mean zero, with the inner circle insulated. In the concentric coordinates the flux is $`P(g\circ\psi)`$, of mean zero by change of variables. Apply $`L^{-1}`$ on nonconstant modes, compose back with $`\psi^{-1}`$, and subtract the physical outer mean. The inverse multipliers map mean-zero $`L^2`$ to $`H^1`$ on the circle by the lower bound on $`\ell_n/n`$. The radial extension therefore gives a finite-energy solution $`u_g`$, unique after normalization since the difference of two solutions has zero energy. The map is compact on mean-zero $`L^2`$ since $`1/\ell_n\to0`$ and all other operations are bounded for fixed geometry. Green's identity gives

```math
\langle f,K_dg\rangle=\frac{1}{2\pi}\int_\Omega
\overline{\nabla u_f}\cdot\nabla u_g,
```

where $`\Omega`$ now denotes the scaled domain. Thus $`K_d`$ is self-adjoint and strictly positive in quadratic form, since zero energy forces constant solution and zero flux.

Every eigenfunction for a positive eigenvalue has zero outer mean by flux balance. Its flux is an eigenvector of $`K_d`$ of eigenvalue $`1/\lambda`$, and conversely $`K_dg=\kappa g`$ with $`\kappa>0`$ gives $`g=\kappa^{-1}u_g`$ on the outer circle. These maps preserve multiplicities. Since the mean-zero space is infinite dimensional and the kernel is trivial, the compact spectral theorem supplies infinitely many positive eigenvalues tending to zero for $`K_d`$. In particular $`R\mu_1(s)=1/\|K_d\|`$.

Take first a finite sum $`g(z)=\sum_{n\ge1}g_nz^n`$ on the physical unit circle and write $`G(z)=\sum_{n\ge1}g_nz^n/n`$. On the outer circle $`w\psi'(w)/\psi(w)=P`$, so the pulled-back flux is $`w(G\circ\psi)'(w)`$. Only positive modes occur. For each such mode,

```math
\frac n{\ell_n}=1+2\sum_{k\ge1}\rho^{2kn}.
```

Multiplication of the coefficients of $`G\circ\psi`$ by $`\rho^{2kn}`$ amounts to evaluation at $`\rho^{2k}w`$. Subtracting the constant in each term and returning to the physical circle gives

```math
K_d g(z)=G(z)+2\sum_{k\ge1}
\left(G(\phi^{\circ k}(z))-G(\phi^{\circ k}(0))\right),
\qquad
\phi(z)=\psi(\rho^2\psi^{-1}(z))=d+\frac{r^2z}{1-dz}.
```

Indeed the conjugated dilation has numerator $`p(1-\rho^2)+(\rho^2-p^2)z`$ and denominator $`1-p^2\rho^2-p(1-\rho^2)z`$. Divide both by $`1-p^2\rho^2`$ and use Section 2. For $`F=G\circ\psi`$, the difference in the sum is

```math
F(\rho^{2k}\psi^{-1}(z))-F(\rho^{2k}\psi^{-1}(0)).
```

On the closed disk its modulus is at most $`2\|F'\|_\infty\rho^{2k}`$. This proves uniform convergence and permits termwise coefficient extraction. Subtraction at physical zero removes precisely the physical mean by analyticity. By density and conjugation the two Fourier signs are invariant and have conjugate blocks.

## 4. Strict comparison

Let $`M_d`$ be the block for positive frequencies in the orthonormal basis $`z^n`$, $`n\ge1`$. Its entries are

```math
(M_d)_{mn}=\frac{\delta_{mn}}{n}+
\frac2n\sum_{k\ge1}[z^m]\big(\phi^{\circ k}(z)\big)^n.
```

All entries are real, so both blocks coincide and their common norm is $`\|K_d\|`$. At fixed hole radius, every summand is nonnegative and nondecreasing in $`d`$. Indeed $`\phi(z)=d+r^2\sum_{j\ge1}d^{j-1}z^j`$, and composition and powers preserve coefficientwise comparison. To justify composition with nonzero constant term, truncate the outer series and pass to the limit by uniform convergence on the closed unit disk, since $`d+r^2/(1-d)<1`$ and the iterates map that disk inside itself. For $`d>0`$ even the first iterate gives strictly positive entries, using one degree-$`m`$ term and $`n-1`$ constants.

The first iterate contributes just $`2r^2`$ to entry $`(1,1)`$. The second contributes

```math
2(\phi\circ\phi)'(0)=2\phi'(d)\phi'(0)=\frac{2r^4}{(1-d^2)^2}.
```

Consequently this entry increases strictly even starting at zero.

For $`d>0`$ take a real unit top eigenvector of the compact positive self-adjoint block. Replacing its coordinates by their absolute values increases the quadratic form strictly if there are opposite signs. This follows on finite projections and in the limit, since a single opposite pair yields a fixed positive gain. Hence we can choose a nonnegative maximizer, and its eigenvalue equation makes every coordinate positive. For $`d=0`$ take the first coordinate vector, by Section 2. In either case let $`v`$ be this vector at $`d_1`$. For $`d_2>d_1`$ finite projections and passage to the limit give

```math
\|K_{d_2}\|\ge \langle v,M_{d_2}v\rangle
\ge \|K_{d_1}\|+2r^4 v_1^2
\left((1-d_2^2)^{-2}-(1-d_1^2)^{-2}\right)>\|K_{d_1}\|.
```

Taking reciprocals and using $`\mu_1(s)=1/(R\|K_d\|)`$ proves strict decrease, including comparisons from the concentric case. All convergence estimates above apply at each fixed positive clearance. This completes the theorem.

## 5. Checks

**Exact finite computations.** For $`p`$ in $`\{0,1/5,1/2,4/5\}`$ and $`\rho`$ in $`\{1/4,1/3,2/3\}`$, `programs/geometry.py` compares matrix composition with conjugated dilation through six iterates. It checks symmetry after division by the input index, signs and the concentric case for modes 1 through 8. For the first iterate it compares polynomial division with the binomial expansion of $`\phi^n/n`$,

```math
\frac1n\sum_{j=1}^{\min(m,n)}
\binom nj\binom{m-1}{j-1}r^{2j}d^{m+n-2j}.
```

It also checks the second iterate's derivative at zero and the radial multiplier. All 4,608 entries passed. At $`d=r=1/4`$, for example, the derivative of the second iterate is $`1/225`$. Keeping only degree one between the two maps gives $`r^4=1/256`$. The tests detect a swapped index, retaining just the intermediate first mode in the second iterate, and a missing factor two.

**Numerical evidence.** For $`r=0.2,0.4,0.65`$ and $`d/(1-r)=0,0.2,0.5,0.75,0.9`$, `programs/spectrum.py` compares two finite calculations. In physical coordinates it uses the real and imaginary parts of

```math
z^n+\left(d+\frac{r^2}{\bar z-d}\right)^n-d^n,\qquad 1\le n\le48.
```

At $`z=d+x e^{it}`$ the two bases of the powers are $`d+x e^{it}`$ and $`d+(r^2/x)e^{it}`$. They agree at $`x=r`$ and have opposite radial derivatives there. Outer trace and flux products on 512 equally spaced points give the mass and energy matrices after centering the traces. In concentric coordinates it truncates the positive recurrence at 160 and multiplies the unknowns by $`\sqrt{\ell_n}`$ to symmetrize. Repeating each of its first three eigenvalues twice gives agreement with the first six positive trial values to absolute difference below $`10^{-10}`$ in the saved run (90 comparisons). The program accepts discrepancies up to $`2\times10^{-9}`$ and reports a separate bound on the observed maximum. The computed first values decrease strictly on each sampled grid. At $`r=d=1/4`$, reversing the image sign or substituting Dirichlet radial factors breaks agreement. These are floating-point comparisons without certified truncation or roundoff bounds.

## 6. Sources and scope

1. S. Basak and S. Verma, [Bounds for higher Steklov and mixed Steklov Neumann eigenvalues on domains with holes](https://arxiv.org/pdf/2412.17124#page=21), v1, Conjecture 7.1(2). We use the arXiv numbering.
2. S. Basak, G. Paoli, R. Sannipoli and S. Verma, [Sharp bounds and geometric properties of the first non trivial Steklov Neumann Eigenvalue](https://arxiv.org/abs/2603.25448). [Theorem 1.1](https://arxiv.org/pdf/2603.25448#page=3) compares each displacement with the concentric case.
3. H. Diao and J. Zhang, [Strict Monotonicity of the First Positive Steklov Eigenvalue on Eccentric Spherical Shells in Every Dimension](https://arxiv.org/pdf/2611.15063), Theorem 1.1 and §6. In their planar equations (6.8)–(6.22), the spectral parameter acts on both circles. With zero inner flux, the logarithmic coefficient vanishes, the inner reflection factor becomes \(1\), and the even-sector rank-one correction disappears. After removing the outer factor \((m+\lambda)/(m-\lambda)\), the resulting matrix is \(T_{mn}=[z^m]\phi(z)^n\) in our notation. Thus the first reflection in §3 is closely related to their translation formula. Their Theorem 1.1 concerns the two-sided Steklov problem and gives simplicity off center. Here we sum the iterated reflections for the outer Neumann-to-Dirichlet map and use the Fourier recurrence to obtain exact multiplicity at every positive level.

The [README](README.md) records the earlier literature search and its limits. For this revision we checked selected passages of [1]–[3], including the conjecture and related theorem statements. We did not read the journal full text, audit the full proofs in [2] and [3], repeat the full literature search or reproduce the mesh in [1]. The theorem concerns positive clearance and the mixed planar problem. Monotonicity of higher pairs, contact, higher dimensions and the two-sided Steklov problem lie outside its scope.

## Changes

Version 1, 2026-12-27. The [draft review](../../reviews/ANS-1794-codex-review-AMR-2026-326.md) reported no mathematical gap. It flagged the title of [2]. The title in the draft bibliography and the proposed replacement both match all 89 characters of the [arXiv title](https://arxiv.org/abs/2603.25448), including the space in “non trivial”. We retained the title and linked the record and theorem separately.

We made the zero-mode equation, the extension of each Fourier sign, the physical mean subtraction and the strict comparison at the concentric endpoint explicit. We also distinguished the observed numerical discrepancy from the program's acceptance tolerance. The theorem and its range are unchanged.
