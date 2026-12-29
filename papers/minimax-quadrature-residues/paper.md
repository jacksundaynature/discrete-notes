# Residues of minimax rational approximants to the logarithmic Cauchy transform on ellipses

2026-12-27 (version 1)

> **Status.** AMR-2026-348, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is analytic. The computer-assisted checks are supplementary. Nothing in Lean. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) ([ANS-3020](../../reviews/ANS-3020-codex-review-AMR-2026-348.md)) reviewed an earlier draft of version 1 and returned GAP. A separate OpenAI Codex session, the same kind of system as the author, checked the repairs and overlap with earlier work. The referee identified errors in the grid average, spacing, Laurent modes and interval norm. The author revised the estimates and programs, retaining the bound of ten times the Gaussian weight for the moment weights. The overlap reviewer checked the repaired bounds and independently recomputed selected examples. The full revision and publication edits received no further referee review. No human has checked anything. There is no formal proof or claim of novelty.

## 1. Question and answer

In §11, p. 18 of [Quadrature formulas from rational approximations](https://arxiv.org/pdf/2507.14971v1#page=18), Andrew Horning and Lloyd N. Trefethen ask

> When can weights (= residues) be guaranteed to be positive, or at least uniformly summable as $`n\to\infty`$?

We take uniform summability to mean $`\sup_n\sum_j|c_{j,n}|<\infty`$. In (2.4) and §3 their transform for unit weight on $`[-1,1]`$ is

```math
C(z)=\int_{-1}^1\frac{dt}{z-t}=\log\frac{z+1}{z-1}=2F(z),
\qquad d\mu(t)=dt/2,\qquad F(\infty)=0.
```

We use the branch determined by the integral. Write $`r=P/Q`$, with both degrees at most $`n\ge1`$, for an approximation to $`F`$. In (2.6)–(2.10) the approximation to $`C`$ is then $`2r`$. If it has $`n`$ distinct finite poles $`z_i`$ enclosed by the positively oriented contour, the constant term at infinity integrates to zero against analytic test functions and the quadrature rule is $`\sum_i c_i f(z_i)`$, with $`c_i=2\,{\rm Res}_{z_i} r`$. For functions analytic on and inside the contour its error is at most the contour length times $`\|f\|_\infty\|C-2r\|_\infty/(2\pi)`$.

Put $`J(w)=(w+w^{-1})/2`$, $`a=(\rho+\rho^{-1})/2`$, $`\rho>1`$. Use either the full Bernstein ellipse $`\Gamma_\rho=J(\{|w|=\rho\})`$ or the samples $`J(\rho e^{2\pi i k/M})`$, $`0\le k<M`$, $`M\ge2n+1`$. Let $`E`$ be the maximum of $`|F-r|`$ on the chosen set, requiring finite values there. Minimax means minimizing this error over the indicated coefficient field. Let $`x_i,\lambda_i`$ be the Gauss–Legendre nodes and weights for $`\mu`$, and put $`N=\sqrt{n(n+1)}`$, $`s_i=\sqrt{1-x_i^2}`$, $`h_i=s_i/N`$.

Index each pole by the disk containing it when the disk estimates apply.

**Theorem (proved).** Minimizers exist in each case below.

* For $`\rho\ge5`$, every complex minimizer on either set has exactly one pole in each open disk $`|z-x_i|<0.65h_i`$. All are simple and enclosed. Uniformly over the choices of minimizers, parameters and allowed grids,

```math
\sum_i |c_i-2\lambda_i|=O\left(\frac{\sqrt{1+\log n}}{n}\right),
\qquad \sum_i|c_i|\longrightarrow 2.
```

* Every real-coefficient minimizer on either set for $`\rho\ge5`$ has real poles in $`(-1,1)`$ and strictly positive weights. On the full ellipse for $`\rho\ge3`$ it has simple real enclosed poles and strictly positive weights with sum tending to two.

The disk and weight estimates and the real-coefficient positivity assertion for $`\rho\ge5`$ hold for every approximant with $`D=a\rho^{2n}E\le1.92`$. For real coefficients on the full ellipse, simple real enclosed poles and positive weights follow whenever $`D(1-\rho^{-2})^{-2}<\rho^2-1`$. The proof makes no symmetry or pole assumptions on complex minimizers. The error on the grid alone suffices for the grid theorem. An AAA fit meeting the degree and error hypotheses inherits the corresponding conclusions. In the disk regime we also prove $`|w_i|\le10\lambda_i`$ for the moment weights defined in §4. For real minimizers in the stated ranges the quadrature sums are uniformly bounded in absolute weight as well. The parameter $`(1+\sqrt{21})/\sqrt{20}`$ in Figure 2 and a general guarantee for greedy AAA remain open here.

## 2. Gaussian comparison and moment equations

Use $`P_k(1)=1`$ for Legendre polynomials, $`p_k=\sqrt{2k+1}P_k`$, $`d_k=4^{-k}\binom{2k}{k}`$. We recall the elementary identities used below. Rodrigues' formula $`P_k=(d/dt)^k(t^2-1)^k/(2^k k!)`$ gives leading coefficient $`2^kd_k`$ and orthogonality to lower degrees by integration by parts. The squared norm for $`\mu`$ is $`d_k\int(1-t^2)^k d\mu=1/(2k+1)`$ by integration by parts. Orthogonality forces $`k`$ distinct sign changes in the open interval by testing against the product of the sign-change factors. Integrating the cardinal polynomials at the zeros of $`P_n`$ gives the Gaussian weights. Division by $`P_n`$ proves exactness through degree $`2n-1`$, so integrating the squares of the cardinal polynomials gives the same weights, all positive.

By leading coefficients, parity and orthogonality,

```math
t p_k=\beta_{k+1}p_{k+1}+\beta_k p_{k-1},\qquad
\beta_k=k/\sqrt{4k^2-1}\quad(k\ge1),\qquad \beta_0=0.
```

The recurrence gives the generating function $`(1-2tu+u^2)^{-1/2}=\sum P_k(t)u^k`$ by differentiation in $`u`$ and coefficient comparison. Factoring at $`t=J(w)`$ gives

```math
P_k(J(w))=\sum_{l=0}^k d_l d_{k-l}w^{k-2l}.
```

Every Laurent coefficient for $`p_k`$ is at most one since $`d_j\le1/\sqrt{2j+1}`$ by the ratio $`d_{j+1}/d_j=(2j+1)/(2j+2)`$ and $`(2l+1)(2k-2l+1)\ge2k+1`$. Thus $`|p_k|\le B\rho^k`$ on the ellipse, $`B=(1-\rho^{-2})^{-1}`$.

For $`G_n(z)=\sum_i\lambda_i/(z-x_i)`$ use $`T_j(\cos\theta)=\cos(j\theta)`$ and the geometric series

```math
\frac{wJ'(w)}{J(w)-t}=1+2\sum_{k\ge1} T_k(t)w^{-k}.
```

The Gaussian error on $`T_{2n}`$ is $`1/[2(2n+1)d_n^2]`$ by subtracting the multiple of $`P_n^2`$ with the same leading term. This is at most $`\pi/4<0.8`$ since $`(2n+1)d_n^2`$ decreases to $`2/\pi`$ by the ratio and Wallis' formula (equivalently integrate powers of sine on $`[0,\pi/2]`$ and squeeze the even power between its odd neighbors). Odd terms vanish by symmetry and all later errors are at most two. Therefore

```math
a\rho^{2n}\|F-G_n\|_{\Gamma_\rho}
\le 2\frac{1+\rho^{-2}}{1-\rho^{-2}}
\left(0.8+\frac{2}{\rho^2-1}\right).
```

This is below $`1.92`$ for $`\rho\ge5`$, and after multiplication by $`B^2`$ is below $`8`$ for $`\rho\ge3`$.

Let $`L(g)`$ average $`r(J(w))g(J(w))wJ'(w)`$ over the circle in angle or over the grid. In the first case it is also $`\oint rg\,dz/(2\pi i)`$. For any polynomial of degree at most $`2n-1`$ replacing $`rg`$ the average vanishes. The Laurent degrees on the grid are bounded in magnitude by $`2n<M`$ and the constant coefficient vanishes by applying $`w\,d/dw`$ to a primitive composed with $`J`$. With $`F`$ replacing $`r`$ and $`\deg g\le2n-1`$, division by $`z-t`$ and the geometric series give $`\int g(t)d(t)\,d\mu(t)`$, where

```math
d=1\ \text{in the full contour case},\qquad
d(t)=1+2\sum_{l\ge1}\rho^{-lM} T_{lM}(t)\ \text{for the grid}.
```

Write $`\delta=0`$ or $`2/(\rho^M-1)`$ respectively, so $`|d-1|\le\delta`$ on the interval. Put $`H=B^2D+\rho^{2n}\delta`$. For $`0\le j,k\le n`$, $`j+k<2n`$, the contour factor is bounded by $`a`$, and Cauchy–Schwarz handles the term with $`d-1`$. Hence

```math
|L(p_jp_k)-\delta_{jk}|\le H\rho^{j+k-2n}.
```

For $`G=(L(p_jp_k))_{j,k<n}`$ this implies $`\|G-I\|_2\le H/(\rho^2-1)`$ by the rank-one majorant $`Huu^T`$, $`u_k=\rho^{k-n}`$. If this is below one, $`L(Qv)=0`$ for $`\deg v<n`$ forces $`\deg Q=n`$, since otherwise $`Q`$ gives a nonzero null vector. Scale $`Q`$ to

```math
q=p_n+\sum_{i=1}^n\alpha_i p_{n-i},\qquad
|\alpha_i|\le A\rho^{-i},\qquad
|(G^{-1}-I)_{jk}|\le A u_j u_k,\qquad
A=\frac{H}{1-H/(\rho^2-1)}.
```

Indeed expand the inverse by the Neumann series and use the same majorant for every power, with right side bounded entrywise by $`Hu`$. For $`\rho\ge5`$, $`D\le1.92`$, we have

```math
\rho^{2n}\delta\le\frac{2}{\rho-\rho^{-2n}}
\le\frac{2\rho^2}{\rho^3-1}\le\frac{50}{124}<0.404,
\qquad H\le(25/24)^2(1.92)+50/124<2.49,
\qquad A<\frac{2.49}{1-2.49/24}<2.78.
```

The first bound uses $`M\ge 2n+1`$ on grids and is automatic on the full contour.

On the full contour invertibility also forces all poles inside. Otherwise the polynomial of degree below $`n`$ formed from enclosed poles with multiplicities annihilates $`L`$ against all polynomials. For real coefficients $`G`$ is real by conjugate symmetry of the angular average, hence symmetric positive definite under the norm bound. On real polynomials modulo $`q`$, $`L(uv)`$ gives an inner product since $`L(qg)=0`$ for all polynomials on the contour. Multiplication by the variable is self-adjoint with minimal polynomial proportional to $`q`$ (apply to one). Thus all roots are simple and real. Their residues are $`L(\ell_i^2)>0`$ for their cardinal polynomials $`\ell_i`$. The normalized mass differs from one by at most $`aE`$. For minimizers with $`\rho\ge3`$, §2 gives $`aE\le 2.625\,3^{-2n}`$ uniformly. This proves the real continuous estimates, with attainment justified in §3.

## 3. Localizing the complex poles

Fix a zero $`x=x_i`$, and abbreviate $`s=s_i`$, $`h=h_i`$, $`t=0.65`$. We use

```math
(1-z^2)P_n'=n(P_{n-1}-zP_n),\qquad
P_{n-1}'=zP_n'-nP_n,\qquad
((1-z^2)P_n')'=-N^2P_n.
```

The first two follow by differentiating the generating function and comparing coefficients, and the third follows by substitution. On $`[-1,1]`$ the Laurent formula gives $`|P_k|\le1`$ since the coefficients sum to one. Telescoping $`P_{k+1}'-P_{k-1}'=(2k+1)P_k`$ gives $`|P_n'|\le N^2/2`$, hence $`1-|x|\ge2/N^2`$, $`Ns\ge\sqrt2`$ and $`th<1-|x|`$ since $`t(1+|x|)<Ns`$. For $`n\ge2`$, $`Ns\ge\sqrt{4-4/N^2}\ge\sqrt{10/3}`$.

The logarithmic derivative of $`P_n(z)/(z-x)`$ and its derivative at $`x`$ give

```math
\sum_{j\ne i}\frac1{x-x_j}=\frac{x}{s^2},\qquad
\sum_{j\ne i}\frac1{(x-x_j)^2}
=\frac{N^2-2}{3s^2}-\frac{5x^2}{3s^4}\le\frac1{3h^2}.
```

Indeed the second sum equals $`(P_n''/(2P_n'))^2-P_n'''/(3P_n')`$ there, so the differential equation and its derivative give the formula. Each summand is bounded by the whole sum. Thus the disks are disjoint by the spacing $`\sqrt3\max(h_i,h_j)`$ or greater. Also, expanding $`s_j^2=s^2+2x(x-x_j)-(x-x_j)^2`$ gives

```math
\sum_{j\ne i}\frac{s_j^2}{(x-x_j)^2}
=\frac{(n-1)^2+x^2/s^2}{3}.
```

For $`n\ge2`$ put $`U=((n-1)^2+x^2/s^2)/N^2`$. Since $`N^2s^2\ge10/3`$, we have $`U\le1+3/10=1.3`$. For $`n=1`$ the sum is empty and $`U=0`$.

**Ratio estimate.** On $`|z-x|=th`$ put $`R_l=p_{n-l}(z)/p_n(z)`$. Partial fractions give $`P_{n-1}/P_n=\sum_j s_j^2/[n(z-x_j)]`$ by the first derivative identity. The regular part at $`x`$ is $`(1-1/n)x`$ by the first reciprocal sum and $`\sum_j x_j=0`$. Since $`|z-x_j|\ge(1-t/\sqrt3)|x-x_j|`$ for $`j\ne i`$, its change is bounded by

```math
\frac{th}{n(1-t/\sqrt3)}\sum_{j\ne i}\frac{s_j^2}{(x-x_j)^2}
=c\left(\frac{(n-1)^2s}{nN}+\frac{x^2}{nNs}\right),
\qquad c=\frac{t}{3(1-t/\sqrt3)}<0.347.
```

For $`n\ge2`$ the second term including $`c`$ is at most $`|x|/n`$ since $`Ns>1`$. Adding the principal part and restoring normalization gives

```math
|R_1|\le\sqrt{\frac{2n-1}{2n+1}}
\left[|x|+\frac{Ns}{n}(1/t+c)\right]
\le\sqrt{1+(1/t+0.347)^2}<2.14,
```

using $`x^2+s^2=1`$ and $`(2n-1)N^2<(2n+1)n^2`$. For $`n=1`$, $`|R_1|=\sqrt{2/3}/t<1.26`$.

Set $`B_0=1,B_1=2.14,B_{l+1}=2B_l+B_{l-1}`$. Since $`|z|<1`$ and $`\beta_k`$ decreases to $`1/2`$, solving the recurrence for $`p_{k-1}`$ gives $`|R_l|\le B_l`$. We use

```math
\left(\sum_{l\ge1}B_l^2/25^l\right)^{1/2}<0.492,\qquad
\sum_{l\ge1}B_l/5^l<0.836.
```

Indeed $`\sum B_l u^l=(1+0.14u)/(1-2u-u^2)`$ starting at zero. At $`u=1/25`$, $`X=\sum_{l\ge1}B_l^2u^l`$, $`Y=\sum_{l\ge1}B_l B_{l-1}u^l`$ satisfy $`X=B_1^2u+4uX+4uY+u^2(1+X)`$, $`Y=B_1u+2uX+uY`$, yielding the stated bound. Convergence follows from the recurrence roots $`1\pm\sqrt2`$.

**Mean-square comparison.** Let $`\|\cdot\|_2`$ denote root mean square on the chosen set and $`V(y)=\sum_{l=1}^n R_l p_{n-l}(y)`$. The Fourier modes from $`-n`$ to $`n`$ are orthogonal even on the grid since $`M>2n`$. The squared norm of $`p_k/\rho^k`$ is at most $`(2k+1)d_k^2+1/624`$ by summing the squared Laurent coefficients after the leading mode, with tail bounded by $`\sum_{j\ge1}25^{-2j}`$. For $`k\ge2`$ the leading square is at most $`45/64`$ by §2. For $`k\ge1`$ it is at most $`3/4`$. The scaled norm is at most one for all $`k`$ including zero. Thus for $`n\ge2`$

```math
\rho^{-n}\|q\|_2\le\sqrt{45/64+1/624}+2.78\sum_{l\ge1}\rho^{-2l}<0.96.
```

For $`n=1`$ use $`\sqrt{3/4+1/624}+2.78/24<0.99`$. For each Laurent layer $`j\ge0`$ of $`V/\rho^n`$, the indices $`l`$ with $`n-l\ge j`$ give distinct modes $`n-l-2j`$. Their coefficients are bounded in modulus by $`\rho^{-2j}|R_l|\rho^{-l}`$. Orthogonality within each layer and the triangle inequality across layers yield

```math
\rho^{-n}\|V\|_2\le B\left(\sum_{l=1}^n |R_l|^2\rho^{-2l}\right)^{1/2}
< (25/24)(0.492)<0.513.
```

For $`n=1`$ the constant $`V=R_1`$ gives the sharper scaled bound $`1.26/5=0.252`$.

Now $`L(qV)=0`$ whereas $`\int qV\,d\mu=(q(z)-p_n(z))/p_n(z)`$. Orthonormality gives

```math
\|q\|_{L^2(\mu)}^2=1+\sum_{l=1}^n|\alpha_l|^2\le1+2.78^2/24<1.15^2,
\qquad \|V\|_{L^2(\mu)}<0.492\rho^n.
```

Apply the identity for $`F`$ in §2 to $`qV`$ of degree at most $`2n-1`$. Cauchy–Schwarz on each set gives

```math
\begin{aligned}
\left|\frac{q(z)-p_n(z)}{p_n(z)}\right|
&\le aE\|q\|_2\|V\|_2+\delta\|q\|_{L^2(\mu)}\|V\|_{L^2(\mu)}\\
&\le D(\rho^{-n}\|q\|_2)(\rho^{-n}\|V\|_2)+
\frac{0.404}{5^n}(1.15)(0.492).
\end{aligned}
```

Here the interval term uses $`\rho^n\delta\le0.404/5^n`$. For $`n\ge2`$ the bound is at most $`1.92(0.96)(0.513)+(0.404/25)(1.15)(0.492)<0.955`$. For $`n=1`$ it is at most $`1.92(0.99)(0.252)+(0.404/5)(1.15)(0.492)<0.53`$.

Rouché's theorem gives one zero counted with multiplicity per disk. Each disk is inside the unit disk and hence inside the ellipse since its semiminor axis is at least $`12/5`$. These $`n`$ roots exhaust $`q`$. A common factor of the pair would violate the degree conclusion of §2 after reduction. For real coefficients uniqueness in each conjugation-invariant disk gives reality.

To justify attainment, normalize coefficient pairs in a minimizing sequence to unit Euclidean norm and take a convergent subsequence. The limit satisfies $`|FQ-P|\le E_*|Q|`$ on the chosen set for the infimum $`E_*`$. If $`Q=0`$ identically then $`P`$ vanishes at more than $`n`$ points, impossible. On the contour cancel common factors and extend the bound by continuity, since a genuine boundary pole violates boundedness nearby. On a grid give common zeros the temporary value $`F`$. The relation $`rQ=P`$ holds there too, so the moment and disk arguments apply to this pair, forcing full denominator degree and excluding zeros at samples. A common factor anywhere would contradict the degree argument after cancellation. This proves existence and excludes defects, also for real pairs.

## 4. From poles to residues

Let $`v(z)=(p_0(z),\ldots,p_{n-1}(z))^T`$, $`K(z)=v(z)^Tv(z)`$ with ordinary transpose. Telescoping the recurrence in two variables gives

```math
v(y)^Tv(z)=n\frac{P_n(z)P_{n-1}(y)-P_{n-1}(z)P_n(y)}{z-y},
\qquad K(z)=(1-z^2)P_n'(z)^2+n^2P_n(z)^2
```

by taking the diagonal limit and using the derivative identities. Gaussian exactness gives $`\sum_j\lambda_j v(x_j)v(x_j)^T=I`$. The square matrix with columns $`\sqrt{\lambda_j}v(x_j)`$ is orthogonal, so $`\lambda_i^{-1}=s_i^2P_n'(x_i)^2`$.

Write $`b_i=c_i/2`$, $`w_i=b_i d(z_i)`$. Polynomial division at the poles and the same grid average as in §2 give

```math
G=\sum_i w_i v(z_i)v(z_i)^T,\qquad
\frac{1}{w_i}=v(z_i)^TG^{-1}v(z_i).
```

Here the two roots of $`u^2-2z_i u+1=0`$ have modulus at most $`1+\sqrt2`$ since $`|z_i|<1`$. The mean of their two $`k`$th powers is $`T_k(z_i)`$, justifying the series at complex nodes and giving $`|d(z_i)-1|\le2/(2^M-1)`$. Indeed each partial fraction contributes a polynomial quotient of degree at most $`2n-3`$ and an evaluation term, and the constant part of $`r`$ contributes zero. The inverse identity follows by inverting the evaluation matrix, nonsingular by interpolation. For real coefficients on the conjugation-invariant grid, $`G`$ is real positive definite and $`d(z_i)>0`$, proving positivity.

We first bound the reciprocal away from zero to handle complex cancellation. For $`|z-x_i|\le th_i`$ let $`\ell(z)=P_n(z)/[(z-x_i)P_n'(x_i)]`$. The product over other nodes gives

```math
|\log\ell(z)|\le \frac{t}{Ns_i}+\frac{t^2}{6(1-t/\sqrt3)}<0.573,\qquad
1/1.8<|\ell(z)|<1.8.
```

Use the branch zero at $`x_i`$ and sum the linear terms by the first reciprocal sum in §3, then bound the remaining terms by the second sum, using $`\sum_{k\ge2}r^k/k\le r^2/[2(1-r)]`$ for $`0\le r<1`$. The exponential bound follows from $`e^{0.573}\le 1+0.573+0.573^2/[2(1-0.573/3)]<1.8`$. Expand $`v(z)`$ in the real orthonormal basis $`\sqrt{\lambda_j}v(x_j)`$. Its coordinates are the cardinal polynomials divided by $`\sqrt{\lambda_j}`$ since they have the required values on the Gaussian nodes. Substituting the cardinal polynomial formula and the derivative formula for the weights cancels the derivatives. Relative to coordinate $`i`$ the sum of squared moduli of all others is

```math
\sum_{j\ne i}\frac{|z-x_i|^2 s_j^2}{s_i^2|z-x_j|^2}
\le \frac{t^2}{N^2(1-t/\sqrt3)^2}
\sum_{j\ne i}\frac{s_j^2}{(x_i-x_j)^2}
=\frac{t^2 U}{3(1-t/\sqrt3)^2}<0.47.
```

The first inequality uses $`|z-x_j|\ge(1-t/\sqrt3)|x_i-x_j|`$, and the last uses $`U\le1.3`$ from §3. Thus $`|\lambda_i K(z)-\ell(z)^2|\le0.47|\ell(z)|^2`$ and $`\lambda_i\|v(z)\|_2^2\le1.47|\ell(z)|^2`$. Since $`\|G^{-1}-I\|_2\le2.78/24`$ by the entrywise bound, at $`z=z_i`$ we obtain

```math
|\lambda_i/w_i|\ge \frac{1-0.47-(2.78/24)(1.47)}{1.8^2}>0.1.
```

For convergence we need a smaller error away from the endpoints. In the disk the maximum principle applied to $`p_{n-l}(z)/(P_n(z)/(z-x_i))`$ gives

```math
\sqrt{\lambda_i}|p_{n-l}(z)|\le
1.8t B_l\sqrt{2n+1}/N .
```

Consequently $`\lambda_i |v^T(G^{-1}-I)v|\le 2.78(1.8t\cdot0.836)^2(2n+1)/N^2`$. To estimate $`K`$, use $`Y(u)=P_n(x_i+h_i u)/(h_iP_n'(x_i))=\sum e_j u^j`$. The differential equation gives $`e_0=0,e_1=1`$ and, for $`0\le j\le n-2`$,

```math
e_{j+2}=\frac{2x_i(j+1)}{Ns_i(j+2)}e_{j+1}
-\frac{N^2-j(j+1)}{N^2(j+1)(j+2)}e_j.
```

Here $`2|x_i|\le Ns_i`$ by the endpoint bound for $`n\ge2`$ and directly for $`n=1`$. The sum of absolute multipliers is at most $`(j+1+1/(j+1))/(j+2)\le1`$. Hence $`|e_j|\le1`$ and $`|Y|\le t/(1-t)`$, $`|Y'|\le(1-t)^{-2}`$ in the scaled disk. Integrating $`K'=2zP_n'^2-2nP_nP_n'`$ along the segment gives

```math
|\lambda_i K(z_i)-1|
\le\frac{2t}{Ns_i(1-t)^4}+
\frac{2t^2}{(n+1)(1-t)^3}.
```

Since $`Ns_i\le n+1`$ and $`(2n+1)/N^2\le 3/(n+1)`$, the estimates give $`|\lambda_i/w_i-1|=O(1/(Ns_i))`$. Multiplying by $`|w_i|\le10\lambda_i`$ yields $`|w_i-\lambda_i|=O(\lambda_i/(Ns_i))`$. Finally

```math
\sum_i\lambda_i/s_i^2
=\int \frac{1-P_n(y)}{1-y}\,d\mu(y)=\sum_{k=1}^n 1/k.
```

For the first equality use $`1/(1-y^2)=(1/(1-y)+1/(1+y))/2`$ at the symmetric nodes, then apply Gaussian exactness to the polynomial in the integral. For the second, $`k(P_k-P_{k-1})=(y-1)(P_k'+P_{k-1}')`$ by the derivative identities, so integration gives each increment by the endpoint values. Cauchy–Schwarz gives $`\sum_i\lambda_i/s_i\le\sqrt{1+\log n}`$ since $`\sum_i\lambda_i=1`$. This proves the discrepancy estimate since replacing $`w_i`$ by $`b_i`$ costs $`O(2^{-M})`$ in total on grids. The reverse triangle inequality gives $`|\sum_i|c_i|-2|\le\sum_i|c_i-2\lambda_i|`$. The constants are absolute. In particular $`|w_i|\le10\lambda_i`$ gives a uniform bound even in small degrees.

## 5. A family with complex nodes

**Proved.** For $`\rho\ge5`$ take $`\eta=1/(20\rho)`$, $`q=p_n-i\eta p_{n-1}`$ and

```math
A_g(z)=\int\frac{g(z)-g(y)}{z-y}\,d\mu(y),\qquad r=A_q/q.
```

These pass $`D\le1.92`$ on the full ellipse. Indeed $`A_{p_n}/p_n=G_n`$ by Gaussian exactness. Applying $`A`$ to the recurrence adds the mean of $`p_k`$ on the left, zero for $`k\ge1`$. Thus $`\beta_n(p_{n-1}A_{p_n}-p_nA_{p_{n-1}})=1`$ by induction from $`n=1`$, giving $`r-G_n=i\eta/(\beta_n p_n q)`$.

For $`n\ge2`$, $`|p_n|\rho^{-n}>0.773`$ on the ellipse. The leading Laurent coefficient is at least $`\sqrt{2/\pi}>0.7977`$ (use $`\pi<22/7`$), the next is at most $`\sqrt5/4<0.56`$ since the ratio of successive second coefficients $`\sqrt{2n+1}\,d_{n-1}/2`$ has square $`(2n+3)(2n-1)^2/[(2n+1)4n^2]<1`$, and subsequent terms cost at most $`1/600`$ in total. Hence $`|q|\rho^{-n}>0.770`$ by §2. For $`n=1`$ use $`0.83,0.827`$ respectively by $`p_1=\sqrt3 z`$. Further,

```math
F-G_n=p_n(z)^{-2}\int\frac{p_n(y)^2}{z-y}\,d\mu(y),
```

by exactness on the difference quotient of $`p_n^2`$. The mean of $`T_2 p_n^2`$ is $`2(\beta_n^2+\beta_{n+1}^2)-1`$, between zero and $`0.05`$ for $`n\ge2`$ and $`0.2`$ for $`n=1`$. Thus the even series in §2 and $`a\eta\le0.026`$ give

```math
D\le\frac{13}{12}\frac{1+2(0.05)/25+1/300}{0.773^2}
+\frac{0.052}{0.773\cdot0.770}<1.92
```

for $`n\ge2`$. For $`n=1`$ substitute $`0.2,0.83,0.827`$ for $`0.05,0.773,0.770`$. The difference $`r-G_n`$ precludes cancellation at zeros of $`q`$ by the constant determinant identity. The determinant recurrence identifies the poles as eigenvalues of the tridiagonal matrix with zero diagonal except for last entry $`i\eta\beta_n`$ and symmetric off-diagonals $`\beta_1,\ldots,\beta_{n-1}`$. For any eigenvector the imaginary part of the eigenvalue equals $`\eta\beta_n`$ times the fraction of squared norm in the last coordinate, strictly positive by backward substitution. For $`n=2`$ set $`v=2\eta\sqrt3/(3\sqrt5)`$. Then $`2r=2(z-iv)/(z^2-ivz-1/3)`$ has weights $`1\mp iv/\sqrt{4/3-v^2}`$. Fixing $`\eta=0.01`$ preserves the pole and residue conclusions by using $`\rho=5`$ once. For that fixed perturbation the difference from $`G_n`$ has order $`z^{-2n}`$ at infinity with nonzero leading coefficient, so $`D`$ grows without bound as $`\rho\to\infty`$ at fixed degree.

## 6. Limits of the conclusions

**A small-disk test fails (proved).** For $`n=1,\rho=5`$ take $`r(z)=1/(z-p)`$, $`p=9/50`$. Its pole is farther than $`h_1/4=1/(4\sqrt2)`$ from zero. Yet $`B^2D<4`$ on the full ellipse. Indeed $`|z|\ge b=12/5`$ and expansion at infinity gives

```math
E\le \frac{p}{b^2}+\frac{1/3-p^2}{b^3}
+\frac{p^3}{b^4(1-p/b)}
+\frac1{5b^5(1-b^{-2})}<0.05625.
```

Thus a degree-independent localization argument with that smaller radius and that error threshold would be false.

**Geometric decay alone (proved).** At every fixed $`\rho>1`$, for even $`n\ge4`$ let $`\epsilon_n`$ be the minimum of $`\rho^{-2n}/(10n)`$ and half the smallest absolute zero of $`P_{n-2}`$, positive by parity and simplicity. Use

```math
2G_{n-2}(z)+\frac n{z-\epsilon_n}-\frac n{z+\epsilon_n}.
```

The two added poles are distinct from the Gaussian ones and lie in the interval. With $`d_*`$ the positive distance from the ellipse to the interval the perturbation has norm at most $`2n\epsilon_n/d_*^2`$. Section 2 therefore gives error $`O_\rho(\rho^{-2n})`$ for $`C`$, with weight sum two and absolute sum $`2+2n`$. Use $`2G_n`$ at the remaining degrees.

**Nonreal AAA weight (proved).** For $`C`$ take $`\rho=2`$, $`a=5/4`$, $`b=3/4`$. Sample $`a,-a,ib,a\sin u+ib\cos u`$ for sufficiently small $`u>0`$. Start at the mean, add supports by maximum absolute residual and stop at two supports. We consider the smallest right singular vector and also the inverse-square blend below. These are exact-arithmetic rules before cleanup or Lawson iteration. [Chebfun source](https://github.com/chebfun/chebfun/blob/master/aaa.m#L119-L157)

Let $`A_0=\log9`$, $`B_0=2\arctan(4/3)`$ in this paragraph. The limiting data are $`A_0,-A_0,-iB_0,-iB_0`$. The endpoints win the first comparison since $`\sqrt{A_0^2+B_0^2/4}>B_0/2`$, and the opposite endpoint wins next since $`2A_0>\sqrt{A_0^2+B_0^2}`$ and the one-support fit is constant. Both comparisons persist. Order supports as $`a,-a`$ and let $`L_\pm(z)=(C(z)\mp A_0)/(z\mp a)`$. At $`ib`$ the row is $`(X+iY,X-iY)/D_0`$ with $`D_0=a^2+b^2`$, $`X=aA_0-bB_0`$, $`Y=bA_0+aB_0`$. We have $`0<X/Y<3/5`$ from $`2<A_0<5/2`$, $`3/2<B_0<2`$ (use the exponential series and $`\pi/4<\arctan(4/3)<1`$, the latter by the alternating sine and cosine series).

Let $`L`$ contain the two nonsupport rows, $`w`$ a unit smallest right singular vector, $`d_*=(w_+-w_-)/(w_++w_-)`$. The limiting null vector gives $`d_*=iX/Y`$ in the limit. Dividing the barycentric numerator $`A_0(w_+/(z-a)-w_-/(z+a))`$ by the denominator $`w_+/(z-a)+w_-/(z+a)`$ gives pole $`-ad_*`$ and residue $`A_0a(1-d_*^2)`$. The limiting pole is strictly enclosed.

For $`H_*=L^*L`$, the derivative of its diagonal difference at zero is

```math
4a\,\Re(\overline{L_+(ib)} L_+'(ib))
=\frac{4a}{D_0}\left(\frac{a(A_0^2+B_0^2)}{D_0}-\frac{2A_0}{a^2}\right)>0.
```

Indeed $`C'(ib)=2/a^2`$, $`L_-(-z)=L_+(z)`$, and conjugation relates the two derivatives. The bounds above give $`a^3(A_0^2+B_0^2)>2A_0D_0`$. The smaller eigenprojector is $`(\lambda_{\max} I-H_*)/(\lambda_{\max}-\lambda_{\min})`$ with nonzero limiting gap. Thus $`\Re d_*=(|w_+|^2-|w_-|^2)/|w_++w_-|^2`$ has nonzero derivative while $`\Im d_*`$ tends to a positive number. The residue is nonreal. Replacing $`w`$ by $`w+(\sigma_{\min}/\sigma_{\max})^2v_{\max}`$ for a unit largest right singular vector changes the ratio by $`O(u^2)`$ for any phases, since testing the limiting null vector gives $`\sigma_{\min}=O(u)`$. This proves the same assertion for the blend. Coincident samples were used only as a limit.

## 7. Numerical checks and controls

**Computed.** At $`\rho=5`$, $`1\le n\le12`$, both programs reproduced the $`2n+1`$ point grid interpolant. It is a discrete minimizer in exact arithmetic since the equations $`P=FQ`$ have a nonzero solution by dimension, and §3 excludes sample defects at zero error. One program solves these equations and takes residues by differentiation. The other solves for the monic denominator using sampled monomial moments of $`F`$, then computes masses from those moments and divides by $`d`$. For the grid series it sums the two geometric series from §4. Both programs also compute §5 with $`\eta=0.01`$, by divided differences with Gaussian integration and by complex matrix diagonalization, respectively. The shifts below are the maxima of $`|z_i-x_i|/h_i`$ over the nodes. The grid discrepancy is the sum of absolute weight differences in §1 and the last column sums the absolute weights for $`C`$.

| Degree | Grid shift | Grid weight discrepancy | Complex shift | Complex absolute sum |
|---:|---:|---:|---:|---:|
| 1 | 0.00452552 | 0.0000585157 | 0.00816497 | 2.00000000 |
| 2 | 0.000182861 | 0.0000234606 | 0.00774599 | 2.00002000 |
| 12 | 1.88364e-18 | 1.87684e-20 | 0.00990497 | 2.00000085 |

For §6 both a direct SVD and a two-column Gram calculation gave ordinary AAA residue $`3.067355846+0.003250584838i`$ at $`u=0.01`$. Both tested $`u=10^{-k}`$, $`1\le k\le4`$, and the first also tested one choice of blend phases. Replacing the upper pair by $`ib,-ib`$ defeated the ordinary nonreal-weight test in both runs, with residue $`2.746530722`$. This symmetric control is specific to the ordinary vector. Arbitrary phases in a blend can break the symmetry. Adding one to the first residue of $`r`$ failed the grid error test at every tested degree in both programs. The second program also checks the small-disk counterexample, the constants in §§2–4 and the examples in Changes by rational arithmetic.

The displayed contour errors in the logs use finite samples. In particular the interpolant's scaled error at additional points can exceed $`1.92`$ even when the grid error vanishes. These checks do not compute a continuous minimizer or certify the contour maximum. The proofs above are analytic.

## 8. Scope and checks

Classical Gaussian positivity uses a positive functional. Here the sampling error gives a complex symmetric moment matrix. Even an invertible such matrix can arise from a multiple pole, as $`L(g)=g'(0)`$ on the basis $`1,z`$ shows. The disk comparison controls pole multiplicity and the reciprocal weight estimate controls cancellation.

The question and algorithm reference follow the supplied draft. For this revision we read that draft, both programs, their saved output and the review. We did not independently read the external papers or software sources, audit the earlier literature search, or run the original 200-sample experiment, cleanup or Lawson iteration. Section 6 specifies the exact rules analyzed. The ellipses of §1 give sufficient conditions. Uniform summability at $`\rho=(1+\sqrt{21})/\sqrt{20}`$ and for general greedy AAA remains open here.

## 9. Changes

2026-12-27 (version 1). The following corrections address an earlier draft. All five objections to the derivations are valid.

* **§2, grid average.** The numerator in the bound is $`2\rho^2`$. At $`n=1,M=3,\rho=5`$ the left side is $`50/124`$, whereas the former $`2\rho/(\rho^3-1)`$ gives $`10/124`$.
* **§§3–4, weighted spacing.** The bounds used for both the regular part and the coordinate sum implicitly required $`U\le1`$. At $`n=17`$, the recurrence in §2 gives $`P_{17}(4951/5000)<-0.024`$ by rational substitution. Since $`P_{17}(1)=1`$, the largest zero has $`x^2/s^2>50`$ and $`U>(256+50)/306=1`$. This invalidates both deductions. The actual coordinate sum can be smaller than its spacing majorant. We retain the endpoint term, absorb it in the ratio estimate and work at radius $`0.65h_i`$ throughout. This proves $`|\lambda_i/w_i|>0.1`$ for every degree and implies the former $`0.7h_i`$ localization as well since those larger disks are still disjoint.
* **§3, Laurent modes.** The former degree-three estimate used $`B_2=5.16`$ in place of $`B_3=12.40`$ for the former $`B_1=2.08`$. The corrected substitution gives $`0.909(0.479)+0.133(12.40)/125>0.442`$. The layer estimate now includes the constant mode with its full coefficient at every degree.
* **§3, interval norm.** The geometric sum contributes $`1/24`$ to the squared coefficient bound. The former $`1.007`$ norm bound is false. Take $`n=1,M=3,\rho=5`$ and $`r(z)=1/80+(21/20)/(z-1/10)`$. Then $`q=p_1-\sqrt3/10`$ has norm $`\sqrt{1.03}>1.007`$. At $`z=13/5`$, $`(-13\pm12i\sqrt3)/10`$, substitution gives $`|\sum_{k=0}^4 z^{-2k-1}/(2k+1)-r(z)|<0.0271`$ (square both sides). The remaining series is bounded by $`(5/12)^{11}/[11(1-(5/12)^2)]<0.00001`$, so $`D<65(0.02711)<1.92`$. The new comparison uses norm below $`1.15`$ and retains $`\rho^{-n}`$ in the interval error.
* **Programs.** Corrected the recurrence comment for $`Y`$ and replaced the obsolete numerical comparisons. The positivity and summability results in §1 and the bound $`|w_i|\le10\lambda_i`$ in §4 hold in the stated ranges. Uniform summability for the Figure 2 parameter and general greedy AAA output remains unresolved here.
