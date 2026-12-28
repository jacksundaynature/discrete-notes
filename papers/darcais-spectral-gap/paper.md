# The relative spectral gap of generalized D’Arcais matrices

2026-12-27 (version 1)

> **Status.** AMR-2026-311, version 1. Google Gemini (model gemini-4-neon-high) first found the result in an attack run. The initial estimates had weaker error terms. OpenAI Codex then checked and rewrote the proof and wrote the programs and text. Anthropic Claude commissioned the work. Written proof. The exact finite computations are supplementary. A separate session of OpenAI Codex ([ANS-1744](../../reviews/ANS-1744-codex-review-AMR-2026-311.md)), the same kind of system as the author, reviewed a draft of version 1. The reviewer checked the rewritten proof and independently reproduced the finite checks. A second OpenAI Codex session rechecked the argument that replaces the earlier cutoff and Airy estimates. It checked both boundary errors and the ordering by modulus. The publication edits were not reviewed again. Heim and Neuhauser give a [largest-zero bound](https://doi.org/10.1007/s40687-023-00412-z) for the ordinary case. [Ioffe, Shlosman and Velenik](https://arxiv.org/pdf/1403.5073#page=14) treat the principal level and [Ioffe, Velenik and Wachtel](https://arxiv.org/abs/1601.04444) study ordered walks. Computing the gap requires identifying the second-largest modulus. [Charlton et al.](https://arxiv.org/abs/2608.18842) study Hurwitz stability and the [distinct-zero result](https://itsdavis.com/solved-conjectures/results/darcais-distinct-right-half-plane-zeros/proof/) concerns a different scale. The [banded Toeplitz comparison](https://ems.press/journals/jst/articles/14298417) assumes a finite band. The compact limits follow from standard compact-operator theory after a change of basis. No human has checked anything. There is no formal proof and no novelty claim.

## Abstract

For the power weights $`h(j)=j^s`$ in Challenge 2 of Heim and Neuhauser [1], the relative gap tends to zero exactly when $`s\ge0`$. For $`s>0`$ its leading term is the spacing of the first two Dirichlet Airy levels times $`n^{-2/3}`$. For $`s=0`$ the levels come from a finite interval and the scale is $`n^{-2}`$. For $`s<0`$ a compact limit gives a strictly positive limiting gap. The proof for growing powers uses both the matrix and its transpose. Controlling their errors at the boundary allows us to count the leading eigenvalues of this nonsymmetric matrix.

## 1. Question and results

Use [1, §2, (2.1), Theorems 2.3–2.4 and §9.2]. Let $`h(1)=1`$, $`h(j)>0`$, and let $`\sigma(k)`$ sum the positive divisors of $`k`$. Put

```math
P_0^h(z)=1,\qquad P_n^h(z)=\frac{z}{h(n)}\sum_{k=1}^n\sigma(k)P_{n-k}^h(z),\qquad
S(t)=\sum_{k\ge1}\sigma(k)(-t)^{k-1},\qquad
\frac1{S(t)}=\sum_{j\ge0}c_j t^j .
```

Take $`c_j=0`$ for negative indices. Write $`m=n-1`$. The matrix and gap for $`n\ge3`$ are

```math
M_n^h=(c_{i-j+1}h(j))_{1\le i,j\le m},\qquad
\rho_n^h=\rho(M_n^h),\qquad
\mu_n^h=\max_{\beta\in{\rm spec}(M_n^h),\ \beta\ne\rho_n^h}|\beta|,
\qquad \Delta_n^h=1-\mu_n^h/\rho_n^h .
```

The nonzero roots of $`P_n^h(-z)`$ are its eigenvalues. Indeed, for $`v_j=(-1)^j P_j^h(-z)`$, convolution with the coefficients of $`1/S`$ inverts the recursion to give $`zv_{i-1}=\sum_{j=1}^i c_{i-j}h(j)v_j`$. Divide by $`z`$ to obtain polynomial components $`v_j/z`$ starting with one at index one. Replace the first column of $`zI-M_n^h`$ by the matrix times this vector of length $`m`$. The determinant is unchanged. Only the last entry of that column survives, equal to $`h(n)v_n/z`$. Its signed cofactor is $`\prod_{j=2}^m h(j)`$ by triangularity. Thus $`z\det(zI-M_n^h)=(-1)^nP_n^h(-z)\prod_{j=1}^n h(j)`$. The root at zero is simple since the linear coefficient before reflection is $`\sigma(n)/h(n)`$. For $`s=1`$ the Nekrasov–Okounkov polynomial is $`P_n^{h_1}(z+1)`$. The gap here uses the unshifted matrix spectrum.

Heim and Neuhauser ask in Challenge 2 [1, p. 12] which asymptotics hold for this gap and whether it tends to zero, particularly for $`h_s(j)=j^s`$ with real $`s`$.

**Theorem (proved).** Let $`\tau`$ minimize $`a(t)=1/(tS(t))`$ between zero and the first positive zero of $`S`$. Set $`L=a(\tau)`$, $`D=\tau^2a''(\tau)/(2L)`$. Write $`0<b_1<b_2<\cdots`$ for the absolute values of the negative zeros of $`{\rm Ai}`$. For each fixed $`s\ge0`$, define

```math
(\epsilon,\nu_j)=
\begin{cases}
(n^{-1/3},D^{1/3}s^{2/3}b_j),&s>0,\\
(n^{-1},D\pi^2 j^2),&s=0 .
\end{cases}
```

For every fixed $`k`$, the first $`k`$ eigenvalues in decreasing order of modulus are eventually positive, real and algebraically simple, with

```math
\frac{\lambda_j(M_n^{h_s})}{L(n-1)^s}
=1-\epsilon^2\nu_j+O_{s,k}(\epsilon^3)\qquad(1\le j\le k).
```

In particular,

```math
\Delta_n^{h_s}=
\begin{cases}
D^{1/3}s^{2/3}(b_2-b_1)n^{-2/3}+O_s(n^{-1}),&s>0,\\
3D\pi^2 n^{-2}+O(n^{-3}),&s=0 .
\end{cases}
```

For $`s<0`$, more generally for $`h(j)\to0`$, the gap converges to a number in $`(0,1]`$ specified in §6. The same conclusion holds for $`h(j)=\alpha^{j-1}`$, $`\alpha>1`$. If $`h(j-1)/h(j)\to0`$, then $`\rho_n^h\sim3h(n-1)`$ and $`\Delta_n^h\to1`$.

The centered walk below relates the problem to the area-tilted walks of Ioffe, Shlosman and Velenik [2]. Their principal-eigenfunction limit explains the Airy scaling. The relative gap requires identifying the second eigenvalue by modulus, including exclusion of complex competitors. We give a direct argument for each fixed number of levels.

## 2. Centering and exclusion by modulus

We give a counting version of the positivity argument in [1, Appendix B, K. Ono]. Put $`U=(1+t)/(1-t)`$ and $`Q=1-US`$. For $`N\ge2`$, the coefficient of $`t^{N-1}`$ in $`Q`$ is the sum of $`(-1)^{ab}a`$ over positive pairs $`ab\le N`$, counted twice below $`N`$ and once at $`N`$. The pairs with $`a=1`$ or $`b=1`$ together give $`1`$ for even $`N`$ and $`0`$ for odd $`N`$, by summing the alternating sequence with unsigned terms $`1,3,4,5,\ldots,N+1`$ and these multiplicities. For each fixed $`a\ge2`$, the remaining terms start with $`b=2`$ and are all positive or alternate starting positive, with at most a halved last term. Thus $`Q`$ has nonnegative coefficients. Its first four are $`1,0,3,4`$ in degrees one through four. So $`Q(1/2)>1`$ and there is a unique $`r\in(0,1/2)`$ with $`Q(r)=1`$. This is the first positive zero of $`S`$. On $`|t|<r`$ we have $`1/S=U\sum_{j\ge0}Q^j`$, giving strictly positive coefficients. In particular the matrix is primitive by its positive diagonal and both adjacent diagonals.

The Laurent series $`a(t)=\sum_{j\ge0}c_jt^{j-1}`$ is strictly convex on $`(0,r)`$ by the term $`1/t`$, and diverges at both ends. Hence $`\tau`$ exists and is unique. The law

```math
p_j=c_j\tau^{j-1}/L\quad(j\ge0),\qquad p_j=0\quad(j<0)
```

has exponential tails by convergence at any $`q\in(\tau,r)`$. For a jump $`R=j-1`$ of probability $`p_j`$, differentiation gives $`{\bf E}R=0`$ and $`{\bf E}R^2=2D>0`$. Also $`c_0,c_1,c_2=1,3,5`$ respectively, so $`L>3+2\sqrt5`$ and $`p_1<1/2`$.

Conjugating by the diagonal with entries $`\tau^{-i}`$ (inverse on the left), then reversing indices $`x=n-i`$, gives the similarity

```math
M_n^h/(LH)\sim PW,\quad
P_{xy}=p_{y-x+1},\quad W={\rm diag}(w_x),\quad
w_x=h(n-x)/H,\quad 1\le x,y<n,
```

where $`H=\max_{1\le j<n}h(j)`$. For $`s\ge0`$ take $`H=m^s`$. Put $`G=W^{-1}`$, $`V=G-I`$, $`T=I-P`$ and $`B=T+V`$. An eigenvalue $`1-z`$ of $`PW`$ corresponds to the pencil $`B-zG`$, since $`(B-zG)W=(1-z)I-PW`$.

Extend $`f`$ by zero on the integer line. In the usual complex inner product put

```math
E(f)=\Re\langle f,Bf\rangle
=\sum_x V_x|f_x|^2+\sum_{r\ge1} q_r\sum_{x\in\mathbb Z}|f_{x+r}-f_x|^2,
\quad q_r=(p_{1+r}+p_{1-r})/2 .
```

Here the potential sum runs over the finite interval. This follows by expanding squares. We have $`q_1>0`$, $`\sum r^2q_r=D`$. With $`\varphi(\theta)={\bf E}e^{iR\theta}`$, centering gives $`|\Im\varphi|\le {\bf E}|R|^3 |\theta|^3/6`$, whereas $`1-\Re\varphi\ge2q_1(1-\cos\theta)`$. Fourier transformation of the zero extension therefore gives $`|\Im\langle f,Bf\rangle|\le C E(f)`$. Thus $`|z|\le C'\Re z`$ for eigenvalues of the pencil. Column sums of $`PW`$ off the diagonal are at most $`(1-p_1)w_y`$, so the column disks give $`|1-z-p_1|\le1-p_1`$ using $`p_1<1/2`$. In particular

```math
1-|1-z|^2\ge\frac{p_1}{1-p_1}|z|^2.
```

Consequently $`|1-z|\ge1-O(\epsilon^2)`$ forces first $`z=o(1)`$, then $`\Re z=O(\epsilon^2)`$ by $`2\Re z=1-|1-z|^2+|z|^2`$ and the sector bound. In this range $`1-|1-z|=\Re z+O(\epsilon^4)`$.

## 3. Continuous levels and the complementary subspace

For $`s=0`$ use the interval $`J=(0,1)`$ and for $`s>0`$ use $`J=(0,\infty)`$. On $`J`$ take the Dirichlet form

```math
\mathcal E(u)=\int_J (D|u'|^2+st|u|^2)\,dt,\qquad
u\in H_0^1(J),\quad \mathcal E(u)<\infty .
```

The form norm including the squared $`L^2`$ norm is complete by completeness of the derivative and weighted norms. Its unit ball is compact in $`L^2`$ up to closure by interval compactness and, on the half-line, the tail bound $`\int_A^\infty |u|^2\le\mathcal E(u)/(sA)`$. The compact self-adjoint spectral theorem applied to the solution map of the form plus identity gives an orthonormal eigenbasis. The equation is $`-Du''+stu=\nu u`$ by testing against smooth functions of compact support. The interval gives normalized sines. On the half-line the square-integrable solution is proportional to

```math
{\rm Ai}\big((s/D)^{1/3}t-\nu/(D^{1/3}s^{2/3})\big)
```

by the Airy equation and decay of Ai and growth of Bi [3]. The zero boundary condition gives precisely the simple levels $`\nu_j`$ above. Denote the real normalized functions by $`u_j`$. They and their first three derivatives decay exponentially on the half-line by [3] and the equation. In particular, on the form domain orthogonal to the first $`k`$ functions we have $`\mathcal E(u)\ge\nu_{k+1}\|u\|^2`$.

Sample $`e_j(x)=\sqrt\epsilon\,u_j(\epsilon x)`$, $`1\le x<n`$. With $`\langle f,g\rangle_G=\langle f,Gg\rangle`$, their Gram matrix for fixed $`k`$ is $`I+O(\epsilon)`$ by Riemann summation. Indeed, the unweighted error is bounded by $`\epsilon\int_J |(u_i u_j)'|`$ plus an exponentially small tail in the half-line case. For $`s>0`$,

```math
V_x=(1-(x-1)/m)^{-s}-1\ge s(x-1)/m,\qquad
V_x=s\epsilon^2 t+O_s(\epsilon^3+\epsilon^4t^2),\quad t=\epsilon x,\quad x\le n/2 .
```

The expansion follows by Taylor's theorem, and beyond this range $`G_x\le m^s`$ is absorbed by exponential decay. In particular $`\|V e_j\|_2=O(\epsilon^2)`$.

Let $`Y`$ be the $`G`$-orthogonal complement of the first $`k`$ samples. We claim that

```math
\inf_{0\ne f\in Y}\frac{E(f)}{\epsilon^2\|f\|_G^2}\ \ge\ \nu_{k+1}-o(1).
```

Take a sequence with unit weighted norm and bounded quotient, along a subsequence realizing its lower limit. Form the step function $`F(t)=f_x/\sqrt\epsilon`$ on $`[\epsilon x,\epsilon(x+1))`$ using the zero extension. Its squared norm is $`1-O(\epsilon^2)`$ since $`\sum V_x|f_x|^2\le E(f)`$. The linear interpolant of the same nodal values differs by $`O(\epsilon)`$ in $`L^2`$ and has bounded derivative norm, by the $`q_1`$ term. Both are zero outside the closed rescaled interval. For $`s>0`$, the lower bound on $`V`$ gives $`\int_0^\infty t|F|^2=O(1)`$. Local compactness and this tail estimate thus give strong $`L^2(\mathbb R)`$ convergence along a subsequence to a unit function $`u`$ in $`H^1(\mathbb R)`$ vanishing off $`\overline J`$. Its traces at the finite endpoints vanish. The sample step functions converge in $`L^2`$ to the zero-extended $`u_j`$, and $`\|V e_j\|_2=O(\epsilon^2)`$, so $`u`$ is orthogonal to the first $`k`$ functions.

For fixed $`r`$, the quotients $`(F(\cdot+r\epsilon)-F)/\epsilon`$ converge weakly in $`L^2`$ to $`ru'`$ by testing against smooth functions and bounding their norms by $`r`$ times the one-step bound. Lower semicontinuity for finitely many jumps and convergence of $`V_x/\epsilon^2`$ to $`st`$ on bounded subintervals give, on increasing the jump and spatial cutoffs, $`\liminf E(f)/\epsilon^2\ge\mathcal E(u)\ge\nu_{k+1}`$. This proves the claim.

## 4. Endpoint errors for the matrix and its transpose

Fix $`j\le k`$ and let $`A`$ be either $`B`$ or $`B^*`$. We prove, uniformly in $`f`$,

```math
|\langle f,(A-\epsilon^2\nu_j G)e_j\rangle|
\le C\big(\epsilon^3\|f\|_2+\epsilon^{3/2}E(f)^{1/2}\big).
```

First continue the samples smoothly across the endpoints. For the sine use the same formula on the line. For the half-line extend to the left by a smooth cutoff of the Airy formula, equal to zero below $`-1`$ and unchanged near zero. Write the extension as $`u_j`$ for this calculation. For either sign of the jump, the full convolution subtracted from the identity gives

```math
\sqrt\epsilon\,\big(u_j(t)-{\bf E}u_j(t\pm\epsilon R)\big)
=-D\epsilon^{5/2}u_j''(t)+d_x,\qquad \|d\|_2=O(\epsilon^3).
```

Indeed the constant and linear terms cancel. For $`s=0`$ the pointwise Taylor remainder is $`O(\epsilon^{7/2}{\bf E}|R|^3)`$ on $`n-1`$ sites. For $`s>0`$ the third derivative along the segment is bounded by $`C e^{-ct+c\epsilon |R|}`$ for some $`c>0`$, and $`\epsilon\sum_{x\ge1}e^{-2c\epsilon x}=O(1)`$. Exponential moments give the stated norm estimate. Adding $`(V-\epsilon^2\nu_j G)e_j`$ now cancels the leading term by the differential equation, up to $`O(\epsilon^3)`$ in norm by the expansion in §3 and exponential decay beyond $`n/2`$ for $`s>0`$.

For the actual truncation the missing samples at indices $`y\le0`$ have size at most $`C\epsilon^{3/2}|y|`$ by the zero at the origin and bounded derivative. Those at $`y\ge n`$ satisfy the analogous estimate with $`y-n`$ for the sine. For the Airy function they are $`O(\sqrt\epsilon\,e^{-c\epsilon n})`$. Thus for some $`0<\gamma<1`$ the added defect at $`x`$ is bounded by

```math
C\epsilon^{3/2}(\gamma^x+\gamma^{n-x}),
```

by summing the exponential jump tails. Telescoping from either endpoint gives $`|f_x|\le\sqrt{\min(x,n-x)/q_1}\,E(f)^{1/2}`$. Summation proves the estimate. For $`f=e_i`$ the same boundary sum is $`O(\epsilon^3)`$, since $`|e_i(x)|\le C\epsilon^{3/2}\min(x,n-x)`$ for the sine and $`|e_i(x)|\le C\epsilon^{3/2} x`$ near the left for Airy, with exponentially small samples on the right half. Thus

```math
\langle e_i,B e_j\rangle=\epsilon^2\nu_j\delta_{ij}+O(\epsilon^3).
```

## 5. Counting eigenvalues

Choose $`\nu_k<d<\nu_{k+1}`$. Use the first $`k`$ samples followed by a basis of $`Y`$, applying the same change of basis to both slots of the pencil. For $`\Re z\le d\epsilon^2`$ the lower block on $`Y`$ is invertible. Indeed §3 gives

```math
\Re\langle f,(B-zG)f\rangle\ge c E(f)\quad(f\in Y)
```

with a fixed $`c>0`$. In the norm $`E^{1/2}`$ on $`Y`$, its inverse takes a functional of dual norm $`a`$ to a vector of norm at most $`a/c`$, by testing the equation on the solution. Each cross term has dual norm $`O(\epsilon^{3/2})`$ by §4 for the matrix and its transpose, since the $`G`$ pairing vanishes and $`\|f\|_2\le C\epsilon^{-1}E(f)^{1/2}`$ on $`Y`$. The product through the inverse therefore costs $`O(\epsilon^3)`$.

Block elimination gives a holomorphic Schur complement for $`\Re z\le d\epsilon^2`$ which, uniformly for $`|z|\le C_0\epsilon^2`$ with any fixed $`C_0`$, equals

```math
{\rm diag}_{1\le j\le k}(\epsilon^2\nu_j-z)+O(\epsilon^3).
```

Here the Gram error contributes $`O(|z|\epsilon)`$. Its determinant has the same zeros with multiplicity as the pencil there, by the block determinant formula and invertible changes of basis. Take $`C_0`$ larger than the sector bound times $`d`$ and larger than $`d`$. Off disks of radius $`A\epsilon^3`$ about the displayed levels, the diagonal inverse times the error has norm less than one for fixed sufficiently large $`A`$. The disjoint circles lie in this region of validity for large $`n`$. On each circle, multiplying the error by a parameter from zero to one preserves invertibility. The argument principle gives one zero counted with multiplicity inside each circle. Conjugation fixes this unique zero. The sector bound excludes any remaining pencil eigenvalue in the half-plane.

These $`k`$ zeros give positive eigenvalues $`1-z`$ in strictly decreasing order. Any competitor of modulus at least that of the last would have $`\Re z\le\epsilon^2\nu_k+O(\epsilon^3)<d\epsilon^2`$ by §2, hence has already been counted. This proves the eigenvalue assertion. Taking the ratio of the second to the first proves the two gap formulas.

## 6. Compact limits

For $`h(j)\to0`$, retain the original order after diagonal conjugation. On $`\ell^2(\{1,2,\ldots\})`$ use

```math
C_{ij}=L p_{i-j+1} h(j).
```

For exponential growth reverse as in §2, divide by $`h(m)`$, and use $`C_{xy}=L p_{y-x+1}\alpha^{1-y}`$ on the same index set. In both cases the finite matrices after these operations are the principal compressions. The convolution factor has norm at most one before multiplication by $`L`$, by zero extension and averaging shifts. The diagonal tends to zero and is a norm limit of finite diagonals. Thus $`C`$ is compact and its principal compressions converge in norm, since the coordinate projections converge strongly to the identity uniformly on compact sets, applied also to the adjoint.

For clarity, nonzero spectral points of a compact operator are isolated eigenvalues of finite algebraic multiplicity, accumulating only possibly at zero. Under norm convergence, a small circle around such a point preserves the total algebraic multiplicity inside it. Indeed, the resolvents converge uniformly there by the Neumann series, hence so do the contour projections, whose ranks agree once their difference has norm below one (each projects injectively onto the other range when restricted to its counterpart). Compact sets of the resolvent stay free of spectrum by the same series, and all spectra here lie in a fixed bounded disk.

Write $`r_C=\rho(C)`$. This is at least $`3`$ by the first diagonal entry and the norm growth of powers. The preceding facts imply convergence of the finite spectral radii to $`r_C`$. Unit nonnegative right and left Perron vectors of the compressions, extended by zero, have convergent subsequences by compactness, the eigenvector equations and $`r_C>0`$. Their limits $`v,u`$ satisfy $`Cv=r_Cv`$, $`C^*u=r_Cu`$ and are strictly positive by the two adjacent diagonals.

If $`Cf=\lambda f`$ with $`|\lambda|=r_C`$, then $`C|f|\ge r_C|f|`$ with equality by pairing with $`u`$. Thus $`|f|`$ is strictly positive, and equality in each triangle inequality forces adjacent entries to have the same phase by the positive diagonal and neighboring entries. Hence $`\lambda=r_C`$. Two independent eigenvectors could be combined to have a zero entry, which is impossible. Pairing with $`u`$ precludes a generalized vector mapping to $`v`$ under $`C-r_C I`$. Thus $`r_C`$ is simple and strictly dominant. Set

```math
b_C=\max\{|\lambda|:\lambda\in{\rm spec}(C),\ \lambda\ne r_C\}.
```

Only one finite eigenvalue lies near $`r_C`$ eventually. For any $`\eta>0`$ the others eventually have modulus at most $`b_C+\eta`$ by resolvent exclusion. If $`b_C>0`$, an eigenvalue attaining it is approximated by finite eigenvalues. This proves $`\Delta_n^h\to1-b_C/r_C>0`$.

Finally, if $`h(j-1)/h(j)\to0`$, the reversed weights divided by $`h(m)`$ equal one at $`x=1`$ and tend uniformly to zero elsewhere, by eventual increase and divergence. The normalized matrices $`M_n^h/h(m)`$ after similarity and zero padding therefore converge in norm to the single-column matrix with entries $`Lp_1=3`$ and $`Lp_0`$ in its first two rows of column one. Its only nonzero eigenvalue is simple and equal to three. The same contour argument proves the assertion.

## 7. Exact finite checks and scope

**Computed.** The standard-library script in [programs/check.py](programs/check.py) verifies positivity through degree 120 and compares the defining polynomial with the determinant by permutation expansion for $`2\le n\le8`$, three weights and $`n+1`$ points per polynomial. It rejects shifting the coefficient index down by one. For a centered asymmetric test law with jumps $`(-1,0,1,2)`$ and masses $`(4,2,2,1)/9`$, it checks both orientations for $`4\le n\le64`$. Applied to $`x(n-x)`$, nine times the killed difference operator gives the interior value 10 with a defect $`-(n+1)`$ at the outgoing end, rejecting the calculation that drops the boundary term.

For $`F=tS`$ the script brackets $`F'`$ at two points of opposite sign and bounds $`L=1/F(\tau)`$, $`D=-\tau^2 F''(\tau)/(2F(\tau))`$. For derivative order $`0\le d\le2`$ the absolute tail from $`k=49`$ on $`0<t\le u\le1/4`$ is bounded by $`2\cdot49^{2+d}u^{49-d}`$ since $`\sigma(k)\le k^2`$ and the successive majorants have ratio at most $`(50/49)^4/4<1/2`$. Since the lower bound for the function is positive throughout the bracket, monotonicity of the auxiliary series in §2 places the bracket before its first crossing of one. Strict convexity in §2 then identifies the critical point. The signed derivative certifies that $`1/5`$ fails the centering condition. The rational bounds are

```math
0.21991178553<\tau<0.21991178554,\qquad
9.722497<L<9.722498,\qquad 1.000870<D<1.000871 .
```

For $`n=64,216`$ and $`s=0,1`$ the script also brackets real roots by signs of $`P_n^{h_s}(-z)`$ using integer arithmetic. For example, at $`n=216`$ set $`b=\epsilon^{-2}(1-z/(9.722497\,m^s))`$. There is a root in each of the intervals $`9.77<b<9.78`$ and $`39.08<b<39.09`$ for $`s=0`$, and in $`2.05<b<2.06`$ and $`3.75<b<3.76`$ for $`s=1`$. The control predicting a sign reversal between $`b=0`$ and $`b=1/2`$ fails in all four cases. These sign checks certify existence only. See [saved output](output/check.txt). The proof uses no numerical tests.

**Open here.** We give no classification for arbitrary positive weights, no higher-order coefficients and no numerical enclosures of the compact limiting gaps. All power-weight estimates are for fixed exponents. The earlier exploratory scripts and floating-point tables were not used as verification. The literature search was incomplete, as detailed in the README.

## References

1. B. Heim and M. Neuhauser, with Appendix B by K. Ono, [Dominant Zeros of Nekrasov–Okounkov Polynomials](https://arxiv.org/abs/2606.15394v2), version 2, 18 June 2026, especially §9.2, Challenge 2.
2. D. Ioffe, S. Shlosman and Y. Velenik, [An invariance principle to Ferrari–Spohn diffusions](https://arxiv.org/abs/1403.5073), especially Theorem 2 in §2.
3. NIST Digital Library of Mathematical Functions, [§9.7](https://dlmf.nist.gov/9.7) and [§9.9](https://dlmf.nist.gov/9.9), Airy asymptotic expansions and zeros.

## Changes

Version 1, 2026-12-27. First version. The proof samples the continuous eigenfunctions directly and estimates the boundary errors in both directions. This gives the error terms in §1. The gap tends to zero for fixed nonnegative powers and has a positive limit for fixed negative powers.
