# Independent referee report on *Local volume near equality in the warped Steklov bound*

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-330](../papers/steklov-local-volume/paper.md), version 1, in a separate session of the same kind of system as the author. The original verdict concerns the draft before the repairs. The [confirmation review](ANS-2057-codex-review-AMR-2026-330.md) checked both repairs and returned CORRECT. The local link to the reviewer’s unpublished audit program is rendered as a filename. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is placed above the verdict. The verdict and line numbers refer to the draft reviewed. This note and a final newline where needed are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `c9cc941dac2d2f2ec6342516e341d4913c136b51060a44f365158545f54afa15`.

GAP

**PROVED — CORRECT for all four mathematical results.** The abstract, Theorems 1–3 and Proposition 4 survive the review. The two issues are a missing dimension qualification in the attribution on `paper.md:20` and an incorrect finite-check description in `README.md:11`. The latter changes the reported control count from 60 to 88 when the program integrates the stated shell correctly. Both issues are repairable. Neither affects the analytic proofs.

**COMPUTED — WRONG for the advertised cutoff experiment.** I reproduced the saved output exactly and independently computed the energy of the stated ramp. All 324 main comparisons pass. The supplied program and the stated experiment disagree on 56 individual control decisions. The flux and network checks agree with my independent calculations.

## 1. Results and proofs

### 1.1. Source question, definitions and abstract — CORRECT, PROVED

`paper.md:9,13–22,230–232`. The source asks whether a quantitative stability improvement analogous to its two-dimensional result is available for arbitrary fiber dimension. It leaves the choice of a suitable improvement open. The manuscript identifies the comparison level it uses and distinguishes a fixed upper constraint from the integral bound. Its collapse example concerns the absolute difference from the latter. This agrees with the scope of the question. [Original paper, Theorem 1.4 and Remark 1.5](https://arxiv.org/pdf/2512.15416#page=4)

The metric, positivity and smoothness of the warping function, connectedness assumptions, outward normal, zero-based indexing and multiplicities agree with the sources. The determinant of the fiber metric contributes \(h^n\) to volume and boundary area, and its inverse contributes \(h^{-2}\) to the fiber gradient energy. Consequently the integral comparison under \(h|_{\partial\Omega}=1\) is precisely \(\lambda_k\int_\Omega h^{n-2}/|\partial\Omega|\). For \(n=2\) this is fixed and sharp. For \(n\ne2\) the integral depends on \(h\). [Original paper, Theorem 1.2(i)](https://arxiv.org/pdf/2512.15416#page=3) · [Successor, Theorem 1.2 and Corollary 1.7](https://arxiv.org/html/2610.13738v1#S1.SS1)

The source attribution for the weighted trial calculation is accurate. The first paper's Proposition 3.1 uses the general weights. The successor's Proposition 4.3 states a boundary normalization with \(h^2\) and computes the denominator with \(h^n\). Both integrals equal \(|\partial\Omega|\) here. The manuscript attributes local divergence to the two-dimensional theorems without relying on identical printed constants. [Original paper, §3.2](https://arxiv.org/pdf/2512.15416#page=16) · [Successor, §4.3](https://arxiv.org/html/2610.13738v1#S4.SS3)

The abstract's sharpness claims have the existential scope specified in Theorem 3. The interval realizes the inverse cube root with comparison level tending to zero. The cylinder realizes reciprocal growth with comparison integral tending to one. The collapse example has connected boundary. The strip example uses two boundary components, which the abstract permits.

### 1.2. Scope of the citation for \(n=1\) — GAP, PROVED and repaired

`paper.md:20` says “extended to \(n=1\) in [2, Theorem 1.2].” The cited theorem requires \(N=d+n\ge3\). The manuscript allows \(d=n=1\), including its example in §4.1. The citation therefore covers \(n=1,\ d\ge2\). The proof at lines 33–48 supplies the remaining case. [Successor, Theorem 1.2](https://arxiv.org/html/2610.13738v1#S1.SS1)

A precise replacement is “For \(n=1\), [2, Theorem 1.2] covers \(d\ge2\). The argument below also proves the bound for \(d=n=1\).”

### 1.3. Theorem 1 and its consequences — CORRECT, PROVED

`paper.md:26–64`. Let \((\phi_j)\) be an orthonormal fiber eigenbasis. For \(u=\sum_j u_j\phi_j\), integration in the fiber gives

\[
\mathcal E_h(u)=\sum_j\int_\Omega
  \left(h^n|\nabla u_j|^2+\lambda_jh^{n-2}|u_j|^2\right),
\qquad
\|\mathop{\mathrm{Tr}}u\|^2=\sum_j\int_{\partial\Omega}h^n|u_j|^2 .
\]

Here \(h^n=1\) on the boundary in the main setting. In general write \(B=\int_{\partial\Omega}h^n\). Harmonic extension minimizes energy at fixed trace. Expanding traces in Steklov eigenfunctions therefore gives the upper bound from any \(k+1\) dimensional space with injective trace. Conversely, the span of the first \(k+1\) eigenfunctions meets the kernel of any \(k\) scalar trace conditions nontrivially. A lower quotient bound on that kernel gives a lower bound on \(\sigma_k\). These arguments allow ties.

For \(A=B(q,s)\subset D=B(q,r)\), put \(a=r-s\) and

\[
f(x)=\min\{1,(r-d(q,x))_+/a\}.
\]

Every boundary point has distance at least \(r\), including when the closure of \(D\) meets the boundary. Thus \(f\) has zero trace. It equals one on \(A\), is \(1/a\)-Lipschitz, and has gradient zero almost everywhere on its zero set. This reasoning also works at the cut locus.

Take the products of \(1-tf\) with \(\phi_0,\ldots,\phi_k\). Their traces are independent, and the largest quotient uses \(\lambda=\lambda_k\). For \(0\le t\le1\), \(2tf-t^2f^2\ge0\) everywhere. With \(m=\int_A h^{n-2}\) and \(V=\int_D h^n\) one obtains

\[
B\delta\ge \lambda m(2t-t^2)-t^2V/a^2 .
\]

The maximum occurs at \(t=\lambda m/(\lambda m+V/a^2)\in(0,1)\). Hence

\[
B\delta\ge\frac{\lambda^2a^2m^2}{V+\lambda a^2m}>0,
\qquad
V\ge\frac{\lambda^2a^2m^2}{B\delta}-\lambda a^2m .
\]

The cutoff properties alone suffice for the stated measurable-set extension. The trace calculation above proves the boundary-weight extension as well.

For fixed \(V>0\), the derivative of \(m^2/(V+\lambda a^2m)\) is \(m(2V+\lambda a^2m)/(V+\lambda a^2m)^2>0\). This gives all three consequences.

- For \(n=1\), Cauchy–Schwarz on \(A\) gives \(mV\ge |A|^2\). Substitution yields
  \[
  V^3+\lambda a^2|A|^2 V\ge\frac{\lambda^2a^2|A|^4}{B\delta}.
  \]
  Thus \(V\to\infty\). Dividing the left side by \(V^3\) gives the stated lower limit for \(\delta^{1/3}V\).
- For \(n=2\), \(m=|A|\). In any dimension a uniform \(m\ge m_0>0\) gives \(V\ge\lambda^2a^2m_0^2/(B\delta)-\lambda a^2m_0\).
- For \(n\ge3\), solving \(\lambda^2m^2-B\delta\lambda m-B\delta V/a^2\le0\) gives the positive root in lines 58–62. Bounded \(V\) and \(\delta\to0\) imply \(m\to0\). Cover a compact interior set by finitely many inner balls whose outer balls lie in the given domain, and sum the estimates.

Finally \(B\delta=\rho\lambda M\) gives line 64 directly. All subsequent rates use \(\delta\).

### 1.4. Theorem 2, including the prescribed and divergent limits — CORRECT, PROVED

`paper.md:68–100`. Use the disk with \(0\le t\le2\), angular period \(2\pi\), metric \(dt^2+g(t)^2d\theta^2\), and

\[
P(x)=\begin{cases}e^{-1/x}&x>0,\\0&x\le0,\end{cases}
\quad
F(x)=\frac{P(x)}{P(x)+P(1-x)},\quad
g(t)=1+(1-t)F(2t-2).
\]

The denominator is positive. The metric has \(g=1\) up to \(t=1\), then interpolates between \(1\) and \(2-t\), and has \(g=2-t\) for \(t\ge3/2\). The center is smooth and the only boundary is the circle at \(t=0\).

For \(n\ge3\) choose \(A_0=c/\lambda\) or \(A_0=L^{(n-2)/2}\). Set

\[
\ell=A_0L^{2-n},\qquad \epsilon=L^{-3n},\qquad
b=\epsilon^{1/(n-2)},\quad
h=1+(L-1)F(t/\epsilon)-(L-b)F((t-\epsilon-\ell)/\epsilon).
\]

In either case \(\ell+2\epsilon\to0\). The function has boundary value one, a plateau of height \(L\) on \([\epsilon,\epsilon+\ell]\), and constant value \(b\) past the second transition. In particular it is smooth at the center. The plateau contributes \(BA_0\) to \(M\), the two transitions at most \(2B\epsilon L^{n-2}\), and the remainder at most \(|\Omega|\epsilon\).

Kill the \(k\) traces with angular frequency zero and fiber indices \(0,\ldots,k-1\). Every remaining mode with nonzero trace has \(L^2j^2+\lambda_i\ge\lambda\) once \(L^2\ge\lambda\). This includes both signs of every nonzero angular frequency and any surviving modes tied at \(\lambda_k\). On the plateau a coefficient starting at \(v\) costs at least the minimum of

\[
\int_0^\ell (L^n|u'|^2+\lambda L^{n-2}|u|^2)\,dx,\qquad u(0)=v.
\]

The solution with \(u'(\ell)=0\) is \(v\cosh((\ell-x)\sqrt\lambda/L)/\cosh(\ell\sqrt\lambda/L)\). Integrating against the equation gives minimum \(\tau |v|^2\), where \(\tau=L^{n-1}\sqrt\lambda\,\tanh(\ell\sqrt\lambda/L)\). The cross term with any variation vanishing at zero is zero. The first transition costs at least \(|u(0)-v|^2/\epsilon\) in exterior coordinates since \(h\ge1\) there. Minimizing the sum gives \(\tau/(1+\epsilon\tau)\) times the exterior squared value. Discarding the other nonnegative terms, summing and applying the trace conditions proves the claimed lower bound.

Now \(0\le x-\tanh x=\int_0^x\tanh^2z\,dz\le x^3/3\), so \(\tau\le\lambda A_0\) and

\[
0<\delta\le
\lambda(2\epsilon L^{n-2}+|\Omega|\epsilon/B)
+\frac{\lambda^2 A_0^3}{3L^{2n-2}}+\epsilon\lambda^2A_0^2.
\]

For the growing choice the last two powers of \(L\) are \(-(n+2)/2\) and \(-2n-2\), both negative even at \(n=3\). It follows that \(\sigma_k=\lambda A_0+o(1)\). Every fixed compact interior set eventually lies where \(h=b\to0\). This proves both alternatives on a single fixed base.

### 1.5. Theorem 3(1), interval and eigenvalue ordering — CORRECT, PROVED

`paper.md:104–120`. For \(d=n=1\), \(s(x)=\int_0^x h^{-1}\) changes each energy to \(\int_0^S(|u_s|^2+\lambda_j|u|^2)\,ds\), with \(S=M\) and the two endpoint masses equal to one. The affine zero mode gives eigenvalues \(0,2/S\). For \(\mu=\sqrt{\lambda_j}>0\), the solutions \(\cosh(\mu(s-S/2))\) and \(\sinh(\mu(s-S/2))\) have outward flux ratios \(\mu\tanh(\mu S/2)\) and \(\mu\coth(\mu S/2)\). They span the two endpoint traces in that mode.

The first expression increases with \(\mu\), and \(x\coth x\ge1\) makes every second-branch value at least \(2/S\). Since \(\sqrt\lambda\tanh(\sqrt\lambda S/2)\le\lambda S/2<2/S\) when \(\lambda S^2<4\), index \(k\) is on the first branch with multiplicities included. Thus

\[
\delta=\sqrt\lambda\int_0^{\sqrt\lambda S/2}\tanh^2z\,dz
      =\lambda^2S^3/24+O(S^5),
\]

where \(0\le z^2-\tanh^2z\le2z^4/3\) follows by factoring the difference of squares.

On \([0,1]\) take \(h=1+(H-1)F(H^4x)F(H^4(1-x))\). The two exceptional intervals have total length at most \(2H^{-4}\), and \(1\le h\le H\). Hence \(S=H^{-1}+O(H^{-4})\) and \(|V-H|D||\le2H^{-3}\), including balls whose closure reaches an endpoint. In particular \(\delta^{1/3}V\to |D|(\lambda^2/24)^{1/3}\).

### 1.6. Theorem 3(2), strips and transport estimates — CORRECT, PROVED

`paper.md:122–164`. On the flat unit cylinder use integer \(H\ge16\), \(w=H^{1-2n}\), \(\eta=H^{-1}\), \(\epsilon=w/H^2\). In every cell of length \(\eta\) put a central interval of length \(w\eta\), with union \(C\). For its center \(z\) and length \(l\), the bump \(F(2(y-z+l)/l)F(2(z+l-y)/l)\) equals one on the interval and vanishes outside the doubled interval. The supports fit strictly inside their cells since \(2w<1\). Let \(v\) sum these bumps, \(e(t)=1-F((t-\epsilon-w)/w)\) and \(\chi(t)=F(t/\epsilon)F((1-t)/\epsilon)\). Then

\[
h=1+(H^2-1)\chi(t)[1-(1-v(y))(1-e(t))(1-e(1-t))]
\]

is smooth, has the prescribed end values and equals \(H^2\) on the stated columns and rows. The exceptional area is at most \(2w+2(\epsilon+2w)\le8w\). Multiplication by \(H^{2n}\) gives \(\int h^n\le1+8H\). For \(n=1\) the potential difference from one is at most one on this set. For \(n\ge2\) it is at most \(H^{2n-4}\). This proves (2), including \(n=2\) where the difference vanishes.

For a smooth \(L^2(\Sigma)\)-valued function, write \(E=\int h^n\|\nabla_\Omega u\|^2\) and \(b=\frac12\int_{\partial\Omega}u\). On any vertical segment the squared jump is bounded by the product of its resistance \(\int h^{-n}\) and its weighted line energy. The segment from an end into its row has resistance at most \(\epsilon+wH^{-2n}\le1/H\). Averaging with uniform circle coordinate therefore costs at most \(E/H\). Across the row, integrate the horizontal derivative over length at most one and average the slice over width \(w\). This costs at most \(E/(wH^{2n})=E/H\), independently of the chosen horizontal endpoints. On a column the full resistance is at most \(2\epsilon+H^{-2n}\le2w/H\). Uniform averaging over \(C\) costs at most \(2E/H\).

For independent uniform boundary points the five jumps have total expected squared cost at most \(6E/H\). Cauchy–Schwarz gives \(30E/H\) for the squared endpoint difference. Its expectation equals \(\int_{\partial\Omega}\|u-b\|^2\) since the boundary has measure two. This proves the first bound with room to spare.

For a uniform interior point the horizontal movement to a uniform central point in its cell costs at most \(\eta^2E\) after integration, by the one-dimensional Cauchy–Schwarz inequality on each cell and \(h\ge1\). The selected column is marginally uniform on \(C\). The column, row and exit jumps cost at most \(4E/H\) together. The four-jump estimate gives \(4(\eta^2+4/H)E\le22E/H\). Jensen's inequality over the independent boundary endpoint proves the second bound in (3). For each fixed \(H\), smooth positive weights on the compact cylinder give the usual density and trace convergence. No uniform approximation constant in \(H\) is needed.

### 1.7. Theorem 3(2), spectral comparison and both growth inequalities — CORRECT, PROVED

`paper.md:166–182`. Impose the \(k\) conditions on \(b\) and use the projection \(P\) in the paper. With \(p=\min(1,h^{n-2})\), \(Q=\int p\), one has \(Pb=b\), \(Q\le1\), and \(0\le M-Q\le8/H^3\). In dimension one \(M=Q\) exactly. Expanding \(Pu=b+P(u-b)\), dropping the nonnegative square and using (3) gives

\[
\mathcal E_h(u)\ge E+\lambda Q\|b\|^2
 -2\lambda\|b\|\sqrt{22E/H}
 \ge E/2+(\lambda Q-44\lambda^2/H)\|b\|^2 .
\]

The trace norm squared is at most \(2\|b\|^2+32E/H\). Put \(c=\lambda Q/2-22\lambda^2/H\). If \(c>0\), then \(32c/H\le16\lambda/H\le1/2\) for \(H\ge32\lambda\). If \(c\le0\), the lower bound follows from nonnegative energy. Thus \(\sigma_k\ge c\) and \(0<\delta\le22\lambda^2/H+4\lambda/H^3\).

Equation (2) implies \(M\to1\) and \(m\to|A|>0\) for every fixed inner ball. Consequently (1) gives \(V\ge c_D/\delta\) eventually. The upper estimate \(\delta\le C/H\) implies \(H\le C/\delta\), so \(V\le1+8H=O(\delta^{-1})\). The same sequence works for each fixed ball, with constants allowed to depend on the ball. This verifies the abstract's reciprocal-growth assertion in every fiber dimension.

### 1.8. Proposition 4, fixed ceiling — CORRECT, PROVED

`paper.md:186–220`. The stated sharp levels and dimension ranges agree with the successor's Theorems 1.4–1.5. For \(n=1\) the exclusion of \(d=1\) matters. For the endpoint \(R=1\), the proof of Theorem 1.5 starts with \(R>1\), but its construction works with starting function \(h=1\) and the same homogenization argument. Proposition 3.3 decreases the starting function and its construction is supported away from the boundary. Taking the added potential sufficiently large pushes the first positive fiber branch above the targeted base eigenvalue by Lemma 4.2. Monotonicity in \(\lambda_j\) then handles every positive fiber branch. [Successor, Theorems 1.4–1.5](https://arxiv.org/html/2610.13738v1#S1.SS1) · [Proposition 3.3](https://arxiv.org/html/2610.13738v1#S3.SS2) · [Proofs of the sharp levels](https://arxiv.org/html/2610.13738v1#S4.SS2)

For the stability implication let \(U\) be the specified trial space, normalized with unweighted product trace norm one. Constant warping \(R\) multiplies the squared trace norm by \(R^n\). For the lifted base space the fiber gradient vanishes and the energy is \(R\) times the base energy after fiber normalization. Thus \(\int e_u\le S\) in both cases. The base energy decreases by at least \(\int(1-h/R)d_u\), since \((h/R)^n\le h/R\). The fiber term decreases for \(n\ge2\) and is zero on the lifted space for \(n=1\).

To justify strict positivity almost everywhere, suppose \(d_u=0\) on a set of positive measure. Smoothness implies that all base derivatives of first order vanish there for each fiber point, hence for every coefficient \(v_j\). At an interior density point of that set, any nonzero leading homogeneous Taylor term of a component of \(\nabla v_j\) would be bounded away from zero on a patch of the unit sphere after rescaling. A cone of positive relative volume would then be excluded from the zero set. Thus all positive-order derivatives of \(v_j\) vanish at this point. Harmonicity for the constant product gives \(\Delta_{\mathrm{div}}v_j=(\lambda_j/R^2)v_j\), forcing the positive-mode values to vanish there as well. For the zero mode subtract its value at the point. The resulting functions vanish to infinite order and solve smooth locally elliptic equations with bounded lower-order coefficients on relatively compact charts. Strong unique continuation, propagated through the connected interior, gives identically zero for each such function. In dimension one ordinary uniqueness suffices. Hence \(u\) is constant, a contradiction. [Aronszajn, theorem and coefficient hypotheses, pp. 235–236](https://sites.math.washington.edu/~blwilson/Nodal/Aronszajn.pdf)

The unit-trace subset with \(\int e_u\ge S/2\) is compact in the finite-dimensional trial space, with uniformly convergent densities along convergent subsequences. It is nonempty because a top trial eigenfunction has energy \(S>0\). If \(j(s)=0\), a limiting density is positive almost everywhere by the preceding argument. Choose \(\alpha>0\) with \(|\{d_u<\alpha\}|<s/2\). Eventually the approximating densities are at least \(\alpha/2\) on the complement, so every set of measure at least \(s\) has integral at least \(\alpha s/4\). This contradicts the infimum zero.

Finally let \(T=\int(1-h/R)>0\). The integral outside \(\{1-h/R\ge T/(2|\Omega|)\}\) is at most \(T/2\); the integrand is at most one. The set has measure at least \(T/2\). Trial functions of energy below \(S/2\) already lose at least \(S/2\) from the ceiling. The other trial functions lose at least \(Tj(T/2)/(2|\Omega|)\). Taking the maximum quotient on \(U\) proves line 217. Monotonicity of \(j\) forces \(T\to0\) at saturation, and \(\int|R-h|^p\le R^pT\) proves every stated finite-\(p\) limit. For \(T=0\), continuity gives \(h=R\) everywhere.

## 2. Finite checks and the failed comparison

### 2.1. Saved output and file integrity — CORRECT, COMPUTED

`SHA256SUMS`, `run_checks.sh:1–7`, `output/check.txt:1–4`, `paper.md:224`. I recomputed the five listed SHA-256 digests and executed the supplied Python source with captured stdout. All digests matched, and stdout matched the saved text exactly. I wrote an independent rational-arithmetic program, `audit.py`, from the ramp, differential equation and graph definitions.

| Check | Main cases passing | Supplied control rejections | Independent control rejections |
|---|---:|---:|---:|
| Ramp with shell gradient volume | 324/324 | 60 | 88 |
| Half-interval | 4/4 | 4 | 4 |
| Plateau | 80/80 | 80 | 80 |
| Network | 30/30 | 15 | 15 |

### 2.2. Cutoff energy — WRONG, PROVED and COMPUTED

`README.md:11`, `programs/check.py:15–20,58–66`, `output/check.txt:1`. The offending call is

```python
gap = save(lam*m, lam*mass, volume/width**2)
```

For core height \(c\), shell height \(s\), width \(a\), and core trial value \(z\), the shell profile is \(z+(1-z)x/a\) for \(0\le x\le a\). Direct integration gives

\[
E(z)=p z^2+q(1+z+z^2)/3+g(1-z)^2,\qquad
p=\lambda c^{n-2},\quad q=\lambda a s^{n-2},\quad g=s^n/a.
\]

The program uses \(q=\lambda s^{n-2}\). The saving is

\[
E(1)-\min_z E(z)=\frac{(p+q/2)^2}{p+g+q/3}.
\]

For a complete example take \(n=1,\ c=1,\ s=2,\ \lambda=1,\ a=2\). Then \(p=g=1\), and the doubled-width threshold used by the code is \(p^2/(p+g/4)=4/5\). The code takes \(q=1/2\), giving \(75/104<4/5\). The physical shell has \(q=1\), giving \(27/28>4/5\). This reverses the decision.

The other direction occurs for \(n=1,\ c=1/3,\ s=1/4,\ \lambda=1,\ a=1/5\). Here \(p=3,\ g=5/4\), and the threshold is \(144/53\). The code gives \(300/67>144/53\); the integrated energy gives \(3468/1355<144/53\).

**COMPUTED.** For the full Cartesian product of `README.md:11`, the supplied and corrected rejection counts respectively are \(36,78\) at \(a=1/5\) and \(24,10\) at \(a=2\). There are 42 changed decisions at the first width and 14 at the second. I also ran the one-line correction in memory and obtained 88 rejections.

Replace the call with

```python
gap = save(lam*m, lam*mass*width, volume/width**2)
```

Update the saved count and affected checksums. The code uses only shell volume in the gradient estimate. This is valid and stronger because the core has zero gradient. State this convention in the README. If the control is intended to use the literal full \(V=c^n+as^n\) of (1), the independent counts are 324 main passes and 50 doubled-width rejections. The distinction matters for reproducing the control count.

**PROVED.** The omitted width cannot invalidate Theorem 1. For any \(q\ge0\), the saving at \(z=1-t\), \(0\le t\le1\), is \(p(2t-t^2)-gt^2+q(t-t^2/3)\). Dropping the last term and maximizing gives \(p^2/(p+g)\). This explains why the main comparison passes even with the wrong shell weight.

### 2.3. Flux checks — CORRECT, COMPUTED

`README.md:12`, `programs/check.py:26–45,69–77`, `output/check.txt:2–3`. At height \(L\), length \(\ell\), and \(\lambda=1\), the free-end flux for unit initial value is \(L^{n-1}\sinh(\ell/L)/\cosh(\ell/L)\). I bounded the numerator and denominator separately using ten terms of each parity and twice the first omitted term as the respective remainder bound. All arguments were at most one, so the successive same-parity ratios in the tail are below \(1/2\).

For \(h=4,8,16,32\), \(L=h,\ell=1/2,n=1\), all four scaled losses lay strictly between \(1/24-1/(240h^2)\) and \(1/24\), excluding \(1/12\). For \(L=h^2,\ n=3,\ldots,12,\ A_0\in\{1,h^{n-2}\},\ \ell=A_0/L^{n-2}\), all 80 fluxes were strictly between zero and \(A_0\). All satisfied the transition-adjusted loss bound in lines 39–40. The supplied exponential-tail method also works because the term ratios after degree 15 are bounded by \(x/16<1\).

### 2.4. Network — CORRECT, COMPUTED

`README.md:13`, `programs/check.py:48–55,80–102`, `output/check.txt:4`. I formed the scalar band matrix in the order \(x_1,y_1,\ldots,x_H,y_H\). At row \(i\) put \(d_i=2\) below the top and \(d_H=1\). For longitudinal conductances \(a,b\), the diagonal entries are

\[
d_i a+H-wL_i,\qquad d_i b+H-(1-w)L_i,\qquad
L_i=d_i/44+\mathbf 1_{i=H}H/32.
\]

The within-row entry is \(-H\) and the two longitudinal entries are \(-a,-b\). These follow by expanding the edge squares and using trapezoidal endpoint weights. I eliminated one scalar variable at a time with exact fractions. Positive pivots are equivalent to positive definiteness by completing squares. The supplied block elimination has the same signs, including the off-diagonal update \(ab\,b_{\rm prev}/\det\) with \(b_{\rm prev}\) the preceding block's off-diagonal entry.

For \(H=4,8,16,32,64,128\) and \(n=1,2,3,5,10\), every reinforced matrix passed. The weakened matrices failed for exactly \(H=32,64,128\) in all five dimensions. The continuum estimates have their own proof in lines 149–182.

## 3. What failed and what remains unchecked

**PROVED — GAP.** The attribution at line 20 omits \(d+n\ge3\) from the successor's theorem. The manuscript's direct argument covers the missing surface case.

**PROVED and COMPUTED — WRONG.** The cutoff program omits the shell width in the potential energy. The corrected shell-volume comparison gives 88 control rejections. The stored 60 accurately records the supplied implementation.

**OPEN — What I did not check.** I did not determine the optimal constants in (1) or characterize all sequences of vanishing deficit. I checked the cited statements and relevant proof passages, including the unique-continuation hypotheses, without independently rebuilding the successor's full homogenization theory. I did not audit the search history at line 226, the provenance statements, or the review history. I verified the digests and Python output separately and did not execute the shell wrapper itself. I did not compute a continuum spectrum numerically or formally verify the analytic proofs.
