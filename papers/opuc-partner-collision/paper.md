# A counterexample to first-order pairing of spurious OPUC zeros and electrostatic partner zeros

2026-12-27 (version 1)

> **Status.** AMR-2026-352, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is analytic. The computer-assisted checks are supplementary. Nothing in Lean. A separate OpenAI Codex session ([ANS-3030](../../reviews/ANS-3030-codex-review-AMR-2026-352.md)), the same kind of system as the author, reviewed the revised draft of version 1 and returned CORRECT. The author strengthened phase convergence and the estimate against every partner. The referee and a separate overlap reviewer checked the revised argument and reproduced the six counts and four numerical examples. The publication edits received no further referee review. No human has checked anything. There is no formal proof or claim of novelty.

## 1. Question and result

For orthogonal polynomials on the unit circle (OPUC), choose distinct $`a_j\in\mathbb T=\{z:|z|=1\}`$. Let $`f(z)=\prod_{j=1}^m(z-a_j)`$ and put $`w=|f|^2`$ on the circle. This is (19) of [1] with all exponents $`\alpha_j=1`$. Write $`\Phi_n`$ for the monic degree $`n`$ orthogonal polynomial for $`w(e^{i\theta})\,d\theta/(2\pi)`$. Scaling the paper's $`\varphi_n`$ to be monic preserves its roots and scales the determinant (26) by a nonzero constant. Write $`S_n`$ for the monic electrostatic partner defined by that determinant. Spurious roots are the exceptional zeros staying away from the circle in the open disk, considered along subsequences as in [1, pp. 20–21].

Conjecture 1 of [1, p. 20] asks for equal cardinalities of the spurious roots and the interior partner roots that do not accumulate on the circle, with a pairing satisfying

```math
\xi_{n,k}=s_{n,k}-\frac{s_{n,k}}{n}+o(1/n),
```

“for any of these pairs.” Separation enters the discussion after (33). The conjecture itself allows collisions.

**Theorem.** For one fixed weight of type (24) with two conjugate pairs of simple nodes, there are infinitely many degrees for which two spurious roots and two partner roots approach $`r=1/2`$. In the coordinate $`t=N(z-r)`$, $`N=n+4`$, their respective limits along these degrees are

```math
\{-1,1\},\qquad \{(1-\sqrt5)/2,(1+\sqrt5)/2\}.
```

For each of the two spurious roots $`\xi`$, along the selected degrees,

```math
\min_{S_n(s)=0}|n(\xi-s)+s|\longrightarrow \sqrt5/2-1>0 .
```

Eventually all zeros of $`\Phi_n`$ and $`S_n`$ are simple along this subsequence. Exactly three zeros of each polynomial stay in a compact subdisk. All remaining OPUC zeros approach the circle uniformly in modulus. The third pair has a common simple limit near zero and satisfies the proposed formula. Thus the first-order assertion of Conjecture 1 is false. The example leaves the general counting question open.

## 2. Two exact zero equations

Put $`N=n+m`$, $`K_N(x)=\sum_{k=0}^{N-1}x^k`$. Solve

```math
\sum_j K_N(a_i/a_j)c_j=a_i^N,\qquad
P(z)=z^N-\sum_j c_j K_N(z/a_j).
```

The matrix is a Gram matrix of independent Vandermonde rows. The monic polynomial $`P`$ vanishes at the nodes. For $`0\le k<n`$, $`z^kf`$ has degree below $`N`$ and vanishes there too. In normalized unweighted arc measure it is orthogonal to $`z^N`$ and to each kernel by coefficient evaluation. Hence $`P/f=\Phi_n`$ by weighted orthogonality and uniqueness. Set

```math
H=N\sum_j\frac{c_j}{1-z/a_j},\qquad
J=\sum_j\frac{c_ja_j^{-N}}{1-z/a_j},\qquad U=f(1+J),\quad V=fH.
```

The geometric sums give $`P=z^N(1+J)-H/N`$. Thus

```math
Q=f^2\Phi_n=z^NU-V/N,\qquad \deg U=m,\quad\deg V\le m-1.
```

In particular $`U`$ is monic and $`V\ne0`$ by the residues and the nonzero right side of the system.

On the circle $`\overline{t-a_j}=-(t-a_j)/(ta_j)`$, so $`w(t)=\gamma t^{-m}f(t)^2`$ with $`\gamma=\prod_j(-1/a_j)`$. By (21)–(22) of [1] the contour density is proportional to $`W=t^{-N}f^2`$, with $`A=zf`$ and $`B_n/A=W'/W=2f'/f-N/z`$. The identity for $`w`$ makes the multiplier constant even for nodes without conjugate symmetry. For $`|z|>1`$ the second-kind integral is proportional to

```math
\oint_{\mathbb T}\frac{U(t)-t^{-N}V(t)/N}{t-z}\,dt
=\frac{2\pi i}{N}z^{-N}V(z),
```

since $`U(t)/(t-z)`$ is analytic inside and the residue of $`t^{k-N}/(t-z)`$ at zero is $`-z^{k-N}`$ for $`0\le k\le m-1<N`$. Use $`q=z^{-N}V`$ after rescaling. With $`\doteq`$ denoting equality up to a nonzero constant, (7) and (26) now give

```math
\begin{aligned}
S_n &\doteq A(\Phi_n q'-\Phi_n' q)-B_n\Phi_n q\\
&=\frac{z^{1-N}}{f}(QV'-Q'V)\\
&=\frac{z(UV'-U'V)-NUV}{f}.
\end{aligned}
```

Indeed $`Q=Q'=0`$ at the nodes, so the last numerator is divisible by $`f`$. Writing $`V=v_l z^l+\cdots`$ with $`v_l\ne0`$, the highest term of the numerator is $`(l-m-N)v_l z^{m+l}`$. Thus the quotient is nonzero of degree $`l\le m-1`$. In a compact subdisk the divisor $`f`$ never vanishes.

For uniformly separated nodes the diagonal of the kernel matrix is $`N`$ and all off-diagonal entries are bounded by the geometric sum formula. Inverting after division by $`N`$ gives $`Nc_j=a_j^N+O(N^{-1})`$. Consequently $`J=O(N^{-1})`$ and $`H=O(1)`$ locally uniformly in the disk, also for any fixed derivative. On each compact subdisk, for large $`N`$, the equations for $`\Phi_n`$ and $`S_n`$ respectively are therefore

```math
F=H-Nz^N(1+J)=0,\qquad
G=H-\frac zN\left(H'-H\frac{J'}{1+J}\right)=0.
```

In fact $`F=-Nf\Phi_n`$ and the partner quotient in the determinant equals $`-Nf(1+J)G`$. These equations preserve multiplicities.

## 3. A double zero with two adjustable real parameters

Take $`m=4`$, $`r=1/2`$, $`d=1-r^2`$. Use the conjugate pairs $`e^{\pm i\theta_j}`$ for $`j=1,2`$. Temporarily replace their powers $`e^{\pm iN\theta_j}`$ by independent phases $`e^{\pm i\psi_j}`$ in the leading term of $`H`$, obtaining

```math
h_{\theta,\psi}(z)=\sum_{j=1}^2\sum_{\epsilon=\pm1}
\frac{e^{i\epsilon\psi_j}}{1-ze^{-i\epsilon\theta_j}} .
```

Let $`\psi^0=(\pi/4,3\pi/4)`$, $`b_j=e^{i\psi_j^0}`$ and $`\theta_j^0=\arg((1+rb_j)/(b_j+r))\in(-\pi,0)`$. The Möbius map $`a(b)=(1+rb)/(b+r)`$ sends the four roots of $`b^4=-1`$ to four distinct unimodular nodes. With $`u=(z-r)/(1-rz)`$,

```math
h_{\theta^0,\psi^0}(z)
=\frac{1}{1-rz}\sum_{b^4=-1}\frac{b+rb^2}{1-bu}
=\frac{-4u^2(u+r)}{(1-rz)(1+u^4)} .
```

Only powers of $`b`$ divisible by four survive the geometric expansion and $`b^4=-1`$. Thus $`r`$ is a double zero with $`C_0=h''(r)/2=-4r/d^3=-128/27`$. The remaining zero is simple at the origin since $`u+r=dz/(1-rz)`$.

The map $`(\theta,\psi)\mapsto(h(r),h'(r))`$ is real. At the reference point the two rows of its phase derivative are the imaginary parts of $`b+rb^2`$ and $`(b+rb^2)(b+r)`$ at $`b_1,b_2`$, multiplied by $`-2/d`$ and $`-2/d^2`$ respectively. After removing these factors and subtracting $`r`$ times the first row from the second, the matrix becomes

```math
\begin{pmatrix}q+r&q-r\\1+rq&-1+rq\end{pmatrix},
\qquad q=1/\sqrt2,\qquad \det=-2q(1-r^2)\ne0 .
```

The implicit function theorem gives phases $`\psi(\theta)`$ near $`\theta^0`$ keeping both entries zero. Choose a small open ball $`D`$ there with separated nodes, invertible phase derivative and $`|C(\theta)-C_0|<|C_0|/4`$, where $`C(\theta)=h_{\theta,\psi(\theta)}''(r)/2`$. Keep the third zero simple and near zero. This follows by Rouché on a small circle about zero, disjoint from a closed neighborhood of $`r`$. There are no further zeros since $`fh`$ has degree at most three.

## 4. One weight for infinitely many degrees

Return to the actual powers and write $`C_N=H''(r)/2`$. We show that in every open ball in $`D`$ and for all sufficiently large $`N`$ there is a point satisfying

```math
|N^2H(r)+C_N|<1/N,\qquad |NH'(r)|<1/N,\qquad
|C_N-C_0|<|C_0|/3.
```

Fix a point $`\theta^*`$ in the ball. Choose $`k_N\in\mathbb Z^2`$ by rounding so that

```math
\theta_N(v)=\frac{2\pi k_N+\psi(\theta^*)+v}{N},
\qquad \|\theta_N(0)-\theta^*\|_\infty\le\pi/N .
```

On a fixed small closed ball of real $`v`$ about zero, $`\theta_N(v)`$ tends uniformly to $`\theta^*`$ and the phases are exactly $`\psi(\theta^*)+v`$ modulo $`2\pi`$. At these angles the map

```math
M_N(v)=(H(r)+C_N/N^2,H'(r))
```

converges in $`C^1`$ to $`M(v)=(h(r),h'(r))`$ for $`h=h_{\theta^*,\psi(\theta^*)+v}`$. Indeed the off-diagonal entries of the normalized matrix are $`(1-(a_i/a_j)^N)/(N(1-a_i/a_j))`$. Writing $`a_i=e^{i\epsilon_i\theta_{p_i}}`$, the power $`(a_i/a_j)^N`$ is the exponential of $`i[\epsilon_i(\psi(\theta^*)+v)_{p_i}-\epsilon_j(\psi(\theta^*)+v)_{p_j}]`$. Its first partial derivatives have modulus at most two, even within a conjugate pair. The factor $`1-a_i/a_j`$ stays away from zero and has derivatives $`O(1/N)`$. For the normalized matrix $`R`$ this gives $`R-I=O(1/N)`$ in $`C^1`$. The same holds for $`R^{-1}-I`$ by $`\partial R^{-1}=-R^{-1}(\partial R)R^{-1}`$. Multiplying by the exact lifted phase vector gives $`Nc_i=a_i^N+O(1/N)`$ in $`C^1`$. The remaining rational factors and their first two $`z`$ derivatives converge in $`C^1`$ in $`v`$ on compact subdisks. Conjugation symmetry makes $`M_N`$ real.

Now $`M(0)=0`$ and $`L=DM(0)`$ is invertible. On a sufficiently small closed ball about zero the derivative norm of $`v-L^{-1}M_N(v)`$ is below $`1/2`$ for large $`N`$. Its value at zero tends to zero, so it maps this ball into itself and has a fixed point $`v_N`$ with $`\|v_N\|\le2\|L^{-1}M_N(0)\|\to0`$. There $`M_N=0`$ and $`C_N\to C(\theta^*)`$, which proves the three strict inequalities.

Start with a closed ball of positive radius inside $`D`$. At stage $`j`$ take $`\theta^*`$ in the preceding interior. Choose $`N=N_j>N_{j-1}`$ (start with $`N_0=4`$) large enough that the constructed point $`\theta_N(v_N)`$ lies in that interior, satisfies the three inequalities and also satisfies

```math
\max_{p=1,2}|e^{iN\theta_p}-e^{i\psi_p(\theta)}|<1/j .
```

Indeed $`v_N\to0`$ and $`\psi(\theta_N(v_N))\to\psi(\theta^*)`$. By continuity choose a closed ball of positive radius about this point within the preceding interior, of diameter below $`2^{-j}`$, preserving all four strict inequalities throughout the ball for $`N=N_j`$. The nested balls have a unique common point $`\widehat\theta`$, giving the single weight

```math
w(z)=\prod_{j=1}^2 |z-e^{i\widehat\theta_j}|^2 |z-e^{-i\widehat\theta_j}|^2 .
```

The construction proves existence in every such starting ball. No numerical angle needs to be specified.

## 5. The two limiting quadratics

At $`\widehat\theta`$ along the entire selected sequence, Section 2 and the phase condition give $`H\to h_{\widehat\theta,\psi(\widehat\theta)}`$ locally uniformly with derivatives. Hence $`C_N\to C(\widehat\theta)=C\ne0`$. For $`z=r+t/N`$ and $`|t|\le T`$, Taylor expansion with the uniform third derivative bound gives

```math
\begin{aligned}
N^2H(z)&=N^2H(r)+NH'(r)t+C_Nt^2+O_T(N^{-1}),\\
NH'(z)&=NH'(r)+2C_Nt+O_T(N^{-1}).
\end{aligned}
```

Thus the first two inequalities in Section 4 yield the following limits locally uniformly in $`t`$

```math
N^2H(z)\to C(t^2-1),\qquad NH'(z)\to 2Ct .
```

For fixed $`r<\rho<1`$, eventually $`|z|\le\rho`$ on each such set. Hence $`N^3z^N(1+J)=O(N^3\rho^N)`$ and $`NzHJ'/(1+J)=O_T(N^{-2})`$. It follows that

```math
N^2 F(z)\to C(t^2-1),\qquad
N^2 G(z)\to C(t^2-2rt-1).
```

Rouché's theorem on small disjoint circles about the four distinct limiting roots gives one simple root of the corresponding equation inside each circle. Taking arbitrarily small radii gives convergence. Applying it also on $`|t|=3`$ counts exactly two roots of each kind inside that circle. For $`\sigma,\tau\in\{-1,1\}`$,

```math
N(\xi_\sigma-r)\to\sigma,\qquad
N(s_\tau-r)\to r+\tau\sqrt{1+r^2},\qquad
n(\xi_\sigma-s_\tau)+s_\tau\to\sigma-\tau\sqrt{1+r^2}.
```

Put $`X=N(\xi_\sigma-r)`$ and $`Y=N(s-r)`$ for any partner zero. Then

```math
n(\xi_\sigma-s)+s=\frac nN X-\frac{n-1}{N}Y+r .
```

For each sign $`\sigma`$, the smaller of the two limiting absolute errors is $`\sqrt5/2-1`$. For every other partner $`|Y|\ge3`$, so the absolute error is at least $`3(n-1)/N-(n/N)|X|-r\to3/2`$. This uniform bound covers matchings that vary with the degree.

Both $`F`$ and $`G`$ converge locally uniformly in the unit disk to $`h=h_{\widehat\theta,\psi(\widehat\theta)}`$. Choose disjoint small closed disks about the third zero and $`r`$ inside the unit disk with zero-free boundaries. By Rouché the first disk contains one simple zero of each kind. Together with the two scaled partner zeros this exhausts the partner degree bound. On the complement of the disk interiors in any compact subdisk, $`h`$ is bounded away from zero. Rouché on the fixed circle about $`r`$ counts exactly two zeros of each kind there, already accounted for by the scaled zeros. Hence the remaining OPUC zeros leave every compact subdisk.

To check simplicity, let $`\xi`$ be any zero of $`\Phi_n`$ and put $`p=\Phi_n/(z-\xi)`$. Orthogonality to $`p`$ gives

```math
\xi=\frac{\int_{\mathbb T} t|p(t)|^2 w(t)\,|dt|}{\int_{\mathbb T}|p(t)|^2 w(t)\,|dt|}.
```

The measure has positive density except at finitely many points, so $`|\xi|<1`$. The compact exclusion above therefore implies uniform convergence in modulus to one for the remaining zeros. At a multiple zero, both $`Q`$ and $`Q'`$ vanish, forcing $`S_n(\xi)=0`$ by Section 2. Every partner lies in one of the two fixed disks, where all OPUC zeros are simple. This verifies the simplicity assumption of [1, Theorem 4.1] for large selected degrees.

In (33) the nearby zero contributes $`1/(\xi_+-\xi_-)\sim N/2`$ at $`\xi_+`$. The separation assumption used after (33) thus matters at first order.

## 6. Separated limits and the three-node example

Suppose $`a_j^N\to u_j`$ along a subsequence for fixed nodes. Both $`F,G`$ tend locally uniformly to $`h=\sum_j u_j/(1-z/a_j)`$, which has distinct poles with nonzero residues. Rouché gives equal local counts with multiplicity on any closed disk inside the open unit disk whose boundary avoids the zeros of $`h`$. At a simple zero $`\lambda`$ let $`\xi`$ be the unique nearby OPUC zero. Then $`H(\xi)=O(N\rho^N)`$ for some $`\rho<1`$ and $`H'(\xi)\to h'(\lambda)\ne0`$. Taylor expansion gives, uniformly for bounded $`t`$,

```math
\frac{N G(\xi+t/N)}{H'(\xi)}\longrightarrow t-\lambda .
```

Indeed $`NH(\xi)=o(1)`$, the Taylor increment of $`NH`$ is $`tH'(\xi)+O(1/N)`$, and the derivative term contributes $`-\xi H'(\xi)+o(1)`$ after multiplication by $`N`$. Rouché on arbitrarily small circles about $`t=\lambda`$ now gives $`N(s-\xi)\to\lambda`$. Since $`n/N\to1`$ and $`s\to\lambda`$, this proves $`n(\xi-s)+s\to0`$, including at $`\lambda=0`$. It applies in particular to the third pair of Section 5.

For [1, Fig. 3, pp. 21–22] take $`a=e^{i\pi/3}`$ and nodes $`a,a^2,a^{-1}`$. Write $`j=N\bmod6`$ with $`N=n+3`$ and $`p_j=a^j+a^{2j}+a^{-j}`$. Clearing the three denominators in $`h`$ gives

```math
P_j(z)=p_j+[p_{j-1}-(1-a)p_j]z-ap_{j+1}z^2,
```

since the reciprocal sum is $`1-a`$ and the product of the nodes is $`a^2`$. Each center in the table has a disk of radius $`1/100`$ containing exactly one zero.

| $`j`$ | $`n\bmod6`$ | First center | Second center | Interior count |
|---:|---:|---:|---:|---:|
| 0 | 3 | $`2.036-1.254i`$ | $`-0.036+1.254i`$ | 0 |
| 1 | 4 | $`0.156+1.503i`$ | $`-0.156-0.349i`$ | 1 |
| 2 | 5 | $`-1.725+1.573i`$ | $`0.725+0.159i`$ | 1 |
| 3 | 0 | $`-0.316+0.289i`$ | $`1.316+0.289i`$ | 1 |
| 4 | 1 | $`0.068+0.658i`$ | $`-1.068-2.390i`$ | 1 |
| 5 | 2 | $`0.356-0.219i`$ | $`-0.023+0.797i`$ | 2 |

Here are exact checks for the table. Reduce with $`a^2=a-1`$ to obtain the coefficient triples in increasing powers

```math
(3,2a-2,1-a),\ (a,2,2a-1),\ (-1-a,2,a),\
(-1,-2a,1+a),\ (a-2,-2a,-1),\ (1-a,2a-2,-3a).
```

At each decimal rational center $`c`$ one has $`|P_j(c)|^2<1/40000`$ and $`|P_j'(c)|^2>4`$. To reproduce these bounds substitute $`a=(1+i\sqrt3)/2`$, multiply each value by its conjugate, reduce $`(\sqrt3)^2=3`$ and bound the resulting affine expression at $`1732050807568/10^{12}`$ and $`1732050807569/10^{12}`$ (their squares straddle three). The quadratic coefficient has modulus at most three. On each boundary the linear Taylor term exceeds $`0.02`$ in modulus while the remainder including the constant is below $`0.0053`$. The disks in each row are disjoint and each center has modulus below $`0.99`$ or above $`1.01`$. Rouché proves the counts. Every subsequential limit in the open disk must be one of these zeros by local convergence. Thus the proposed pairing holds in all six classes for this example.

## 7. Computational checks

**Exact.** `programs/disks.py` expands the polynomials directly from the three nodes and verifies all twelve disks by rational bounds. Conjugating the last center causes rejection.

**Numerical.** `programs/collision.py` solves the eight linear conditions $`Q(a_j)=Q'(a_j)=0`$ for the coefficients of monic $`U`$ and of $`V`$ at 85 decimal digits. Indeed double vanishing makes $`Q/f^2`$ a monic polynomial of degree $`n`$. Its weighted moment against $`z^k`$ equals $`\gamma`$ times the coefficient of $`z^{m+k}`$ in $`Q`$, zero for $`0\le k<n`$. Uniqueness of $`\Phi_n`$ then fixes both disjoint coefficient blocks. Starting with nearest phase lifts at the reference point, it solves $`H(r)=-C_0/N^2`$, $`H'(r)=0`$ separately at each degree. This finite test varies the angles. Section 4 supplies the fixed weight.

With $`X=N(\xi-r)`$, $`Y=N(s-r)`$ and $`E`$ the minimum absolute scaled error over the four matches, the computed values are

| $`n`$ | $`X_-`$ | $`X_+`$ | $`Y_-`$ | $`Y_+`$ | $`E`$ |
|---:|---:|---:|---:|---:|---:|
| 200 | −1.004315 | 0.981605 | −0.621616 | 1.620625 | 0.118546 |
| 400 | −0.983149 | 0.972409 | −0.602860 | 1.602785 | 0.120168 |
| 800 | −1.001932 | 0.996121 | −0.619691 | 1.619304 | 0.118068 |
| 1600 | −1.001853 | 0.998933 | −0.619656 | 1.619448 | 0.117958 |

At $`n=200`$ a separate calculation builds the monic polynomials successively by adding a multiple of the reverse polynomial to $`z\Phi_k`$ to enforce orthogonality to one. Reversal gives orthogonality to powers one through $`k`$ for the added term. The program verifies all 200 moments, evaluates (26) from the exterior series at four points, interpolates the cubic and checks a fifth point. All four scaled roots agree within $`10^{-50}`$. At exterior points two and three the undivided numerator fails proportionality to the determinant, while division by $`f`$ restores it. At $`r`$ the ratio $`Q/\Phi_n`$ rejects a single factor $`f`$ in place of $`f^2`$. Reversing the derivative sign or replacing $`U`$ by $`f`$ in the partner equation fails the $`10^{-9}`$ scaled-root test. The latter changes the first scaled root from $`-0.621616352720`$ to $`-0.621604279347`$. All runs are in `run_checks.sh`. The floating-point values are uncertified. The existence proof is analytic.

## 8. Sources and scope

1. Ramón Orive, Joaquín Sánchez-Lara and Daniel Seco, *Optimal polynomial approximants and orthogonal polynomials on the unit circle. An electrostatic approach*, [arXiv:2507.15488v1](https://arxiv.org/pdf/2507.15488v1#page=20), especially (7), (19), (21), (22), (24), (26), §5 and Figure 3. [Journal article](https://doi.org/10.1016/j.cam.2026.117757).
2. A. Martínez-Finkelshtein, K. T.-R. McLaughlin and E. B. Saff, [Asymptotics of orthogonal polynomials with respect to an analytic weight with algebraic singularities on the circle](https://arxiv.org/pdf/math/0605715), Theorems 1(i) and 6.

The leading interior expansion in [2] has an $`O(1/n)`$ remainder inside its scaled sum. Here one needs control through order $`N^{-2}`$ in that sum and a simultaneous partner equation. Theorem 6 there concerns accumulation points. Neither statement gives the finite-degree adjustment at a double zero or the partner limits.

For this revision we checked the conjecture, the separation discussion, the weight and determinant formulas and the Figure 3 example in [1], and the relevant statements in [2]. We did not read the full journal article, audit the proofs in [2], verify the earlier literature search or certify the floating-point calculations. The construction gives no explicit numerical angles certified at infinitely many degrees. Equal local counts here leave the general counting assertion of Conjecture 1 open.

## Changes

- 2026-12-27 (version 1). Made phase convergence part of the nested-ball construction and proved the scaled error bound separately for each colliding zero against every partner. Expanded the residue, simplicity, simple-limit and moment arguments. Removed the unverified search history. The counterexample and all six counts by residue class are unchanged.
