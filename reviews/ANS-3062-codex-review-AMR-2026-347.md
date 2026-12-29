# Referee report on *Moving a unit hole in an ellipse can increase the second Steklov–Neumann eigenvalue*, version 1

> *Editorial note (2026-12-29, added on publication).* Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote this report on a draft of [AMR-2026-347](../papers/ellipse-unit-hole/paper.md), version 1. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution. OpenAI Codex verified it and drafted the report reviewed here. A separate OpenAI Codex (model gpt-6.2-sol) session, the same kind of system as the author of the verified draft, checked the sources and overlap with earlier work. The original run log identifies Google Gemini as referee. This batch uses the same filename pattern for both systems. See the reviewer column in the review index. The reviewer checked all 20 trial certificates independently. The overlap reviewer repeated the rational calculation. The added table comparison and citations received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `5b6a7b5fbefeb130bb1ad523f73d4ba2d5d8ecaf91ab56885f5aa1e0b8ed2efe`.

CORRECT

Independent referee report on paper.md, check.py, data.txt, cross.py, check.txt, and cross.txt.

---

## Per-claim review

### 1. Problem formulation and match with source (Section 1) — **CORRECT** (**PROVED**)

- **Claim.** On $E_{r,R}=\{(x,y):x^2/r^2+y^2/R^2<1\}$ ($1<r<R$) with removed unit disk $\overline{B_1(p)}\subset E_{r,R}$, Basak and Verma (`arXiv:2412.17124v1`, Conjecture 7.2(1)) ask whether the first positive pure Steklov eigenvalue $\sigma_1$ and second positive mixed Steklov–Neumann eigenvalue $\mu_2$ decrease with respect to the distance between the centers of $E_{r,R}$ and $B_1(p)$, under the semiaxis convention fixed by their Tables 3 and 4 ($E_{3,8.33}$ with displacements up to $1.9$ and $6.5$).
- **Check.** Cross-checked against indexed excerpts of `arXiv:2412.17124` (Basak & Verma, *Bounds for higher Steklov and mixed Steklov Neumann eigenvalues on domains with holes*): Conjecture 7.2(1) states verbatim that $\sigma_1(\Omega(t_1,t_2))$ and $\mu_2(\Omega(t_1,t_2))$ are decreasing with respect to the distance between the centers of $E_{r,R}$ and $B_1(t_1,t_2)$, and Table 3 uses $E_{3,8.33}$ with displacements up to $6.5$ along the major axis and $1.9$ along the minor axis. The rotated-coordinate convention $9w + s/w$ ($|w|=1$) gives $(10\cos\theta, 8\sin\theta)$ for $s=+1$ (real axis = major axis, matching $(0,p)$ in $E_{8,10}$) and $(8\cos\theta, 10\sin\theta)$ for $s=-1$ (real axis = minor axis, matching $(p,0)$ in $E_{8,10}$).

---

### 2. Lower bounds on the third positive eigenvalues: $\mu_3 > 0.13$ for $|p|\le 3$ and $\sigma_3 > 0.13$ for $|p|\le 1$ on $E_{8,10}$ (Section 2) — **CORRECT** (**PROVED**)

- **Reason and check.** Verified analytically step by step and symbolically in verify_symbolic_proofs.py:
  1. *Spectral setup & annulus energy.* For $f(r)\cos(k\theta)$ or $f(r)\sin(k\theta)$ ($k\ge 1$) on $a<|z|<b$, substituting $t=\log(r/a)\in[0,L]$ ($L=\log(b/a)$) yields energy $\pi\int_0^L(\tilde f'^2+k^2\tilde f^2)\,dt$. The harmonic minimizer satisfies $\tilde f''=k^2\tilde f$, giving
     $$E_k/\pi \ge k\left\{\coth(kL)(A^2+B^2)-\frac{2AB}{\sinh(kL)}\right\}.$$
     Minimizing over $A$ gives $k\tanh(kL)B^2$. For $k=0$, $E_0 \ge 2\pi(B-A)^2/L$.
  2. *Mixed ($\mu_3 \ge 12/85 > 0.13$).* Under $\Phi(x,y)=(x,5y/4)$, the annulus $4<|z|<8$ maps onto $E_{8,10}\setminus\overline{E_{4,5}}$. Every center in the table satisfies $1+|p|\le 4$, so $\overline{B_1(p)}\subset\overline{B_4(0)}\subset\overline{E_{4,5}}$, and the open image ring misses the hole while retaining the full outer boundary $\partial E_{8,10}$. Pullback gives $\iint_{\Phi(A)}|\nabla u|^2=\iint_A(\frac{5}{4}v_X^2+\frac{4}{5}v_Y^2)\ge \frac{4}{5}\iint_A|\nabla v|^2$, and outer boundary speed is $|\gamma'(\theta)|\le 10$. Imposing the 3 constraints $\int B=\int B\cos\theta=\int B\sin\theta=0$ on the 4-dimensional span of the first 4 eigenfunctions (whose outer traces are orthonormal, hence linearly independent) yields a nonzero $u$ with $B\ne 0$ and
     $$\mu_3 \ge \frac{4}{5}\cdot\frac{2\tanh(2\log 2)}{10} = \frac{4}{5}\cdot\frac{30/17}{10} = \frac{12}{85} \approx 0.141176 > 0.13.$$
  3. *Pure ($\sigma_3 \ge 38/287 > 0.13$ for $p\in[0,1]$).* For $F(z)=z+p+u(\rho)(s\bar z/9-p)$ with $u(\rho)=\frac{81}{56}\left(1-\frac{100}{(\rho+9)^2}\right)$ on $1\le\rho=|z|\le 9$:
     - $u(1)=0\implies F(e^{i\theta})=e^{i\theta}+p$; $u(9)=1\implies F(9w)=9w+s/w$.
     - $u'(\rho)=\frac{16200}{56(\rho+9)^3}$, so $c(\rho)=(\rho/9+1)u'(\rho)/2=\frac{900}{56(\rho+9)^2}$ is strictly decreasing on $[1,9]$ with $c(1)=\frac{9}{56}$.
     - Exact cancellation holds: $\frac{u(\rho)}{9}+c(\rho)=\frac{9}{56}$ identically. Thus $|F_z-1|\le c\le \frac{9}{56}$ and $|F_{\bar z}|\le \frac{u}{9}+c=\frac{9}{56}$.
     - Extending $G(z)=F(z)-z$ as $p$ on $|z|\le 1$ and $s\bar z/9$ on $|z|\ge 9$ produces a continuous map on $\mathbb{C}$ that is $C^1$ away from $|z|\in\{1,9\}$ with $|G_z|+|G_{\bar z}|\le \frac{18}{56}<1$, so $G$ is $\frac{18}{56}$-Lipschitz and $F$ is a homeomorphism of $\mathbb{C}$ mapping $1<|z|<9$ diffeomorphically onto $\Omega_p$.
     - Since $|F_z|\ge \frac{47}{56}$ and $|F_{\bar z}|\le \frac{9}{56}$, the singular-value ratio satisfies
       $$\frac{\sigma_{\min}}{\sigma_{\max}} = \frac{|F_z|-|F_{\bar z}|}{|F_z|+|F_{\bar z}|} \ge \frac{1-9/47}{1+9/47} = \frac{38}{56} = \frac{19}{28} = 1-\frac{18}{56},$$
       which equals the smaller eigenvalue of $(\det DF)(DF)^{-1}(DF)^{-T}$, so $E_{\text{phys}}\ge \frac{19}{28}E_{\text{ref}}$. Boundary speeds are $1$ on $|z|=1$ and $\le 10=\frac{10}{9}\cdot 9$ on $|z|=9$, so $M_{\text{phys}}\le \frac{10}{9}M_{\text{ref}}$.
     - Setting the 3 lowest outer amplitudes to zero gives mode ratios $E_0/M_0\ge 1/\log 9 \approx 0.4551$, $E_1/M_1\ge \coth(\log 9)=41/40 > 1$, and for $k\ge 2$ the smaller matrix eigenvalue $k\tanh(k\log 9/2)\ge 2\tanh(\log 9)=80/41$ divided by max mass weight $9$, i.e. $80/369\approx 0.2168$. Hence
       $$\sigma_3 \ge \frac{19}{28}\cdot\frac{9}{10}\cdot\frac{80}{369} = \frac{38}{287} \approx 0.132404 > 0.13.$$
     - Independent Galerkin computations (verify_independent_solver.py) confirm $\sigma_3 \in [0.2146, 0.2152]$ and $\mu_3 \in [0.2159, 0.2171]$ across all six centers.

---

### 3. Rational certificates, certified eigenvalue intervals, and $E_{8,10}$ counterexamples (Sections 1 & 3) — **CORRECT** (**PROVED** & **COMPUTED**)

- **Reason and check.**
  1. *Mathematical derivation of the verifier (Section 3).* Checked every identity and bound by hand and symbolically (verify_symbolic_proofs.py):
     - Each trial function $v(z)=a_0+C\log|z|+P_e\sum_{k=1}^{32}a_k[(z/9)^k+e\frac{k+b}{k-b}(9z)^{-k}]$ ($C=-ba_0$, $a_0=0$ for $e=-1$) is harmonic in $\mathbb{C}\setminus\{0\}\supset\overline{\Omega_p}$ and satisfies $-\partial_r v = b v$ identically on $|z|=1$.
     - On the counterclockwise outer ellipse $z=9w+s/w-p=9w(1-T)$ ($|w|=1$, $T=(p/w-s/w^2)/9$, $\ell(T)=(|p|+1)/9\le 4/9$ for all $|p|\le 3$), $H\nu = -i\,dz/d\theta = w\,dz/dw = 9w-s/w$, so for both $P_+=\Re$ and $P_-=\Im$, $H\partial_\nu(P_e f(z)) = P_e(w\,df/dw)$ and $H\partial_\nu(C\log|z|)=\Re(C+C w\frac{d}{dw}\log(1-T))$.
     - *Truncation and rounding bounds.* $\log 9 = 4\sum_{j=0}^\infty 2^{-2j-1}/(2j+1)$ has tail $< \frac{16}{243}2^{-81} < 4\cdot 2^{-81}$. The $\log(1-T)$ tail ($j\ge J=76$) has $\ell^1$ error in $U$ and $G$ summed $\le |C|(1/J+2)t^J/(1-t) < 3|C|t^J/(1-t)$. For $(9z)^{-k}$, the majorant ratio $R(k,j)=\frac{4}{9}\frac{j+k}{j+1}\frac{2j+k+3}{2j+k+1}$ is nonincreasing in $j$ and strictly increasing in $k$ (since $\frac{d}{dk}\big((j+k)+\frac{2(j+k)}{2j+k+1}\big)=1+\frac{2(j+1)}{(2j+k+1)^2}>0$); hence its exact maximum over $1\le k\le 32$, $j\ge 76$ is $R(32,76)=\frac{4}{9}\cdot\frac{108}{77}\cdot\frac{187}{185}=\frac{816}{1295}<\frac{4}{5}$, justifying the geometric factor $5$. Rounding down to multiples of $10^{-30}$ adds at most $M\cdot 10^{-30}$ (valid for both signs under floor division). Speed approximation $H_*$ has $\ell(H-H_*)\le 18(9/8)^2 9^{-21} = \frac{729}{32}9^{-21} < 24\cdot 9^{-21}$.
     - *Spectral enclosure.* With $H\in[8,10]$, $\|H(\partial_\nu v-qv)\|_\infty \le \delta$ implies $\int_{\partial E}(\partial_\nu v-qv)^2\,ds \le 2\pi\delta^2/8$. Having $|c_1(U_{\text{trunc}})|-D>1/2$ gives $|c_1(U)|>1/2$, hence $\|V\|_{L^2(\Gamma_S)}^2 \ge \int_{\partial E}v^2\,ds \ge 8\cdot(\pi/4)=2\pi$. Thus $\|(T-q)V\|_2/\|V\|_2 \le \delta/\sqrt{8} < \delta$. Two disjoint intervals in $(0,0.13)$ combined with $\lambda_3 > 0.13$ uniquely enclose $\lambda_1$ and $\lambda_2$ with multiplicity.
  2. *Independent exact-rational and physical-coordinate verification.* Wrote verify_direct_pde.py from scratch without reusing check.py:
     - **Direct physical $(x,y)$ `mpmath` check (50 digits)** on $E_{8,10}\setminus\overline{B_1(x_0,y_0)}$ across all 20 rows of data.txt: maximum inner-circle residual is $\le 1.38\times 10^{-51}$ on every row, and true $L^2$ eigenvalue residual $\|(T-q)V\|_2/\|V\|_2$ lies in $[1.46\times 10^{-17}, 4.77\times 10^{-15}]$.
     - **Independent `fractions.Fraction` exact-rational verifier** on all 20 rows reproduces every single outward-rounded 13-digit interval in paper.md and check.txt verbatim:

| Center | Certified $\sigma_1$ | Certified $\mu_2$ |
|---|---|---|
| $(0,0)$ | $[0.0908612267109, 0.0908612267110]$ | $[0.1276852558580, 0.1276852558581]$ |
| $(0,4/5)$ | $[0.0907176951711, 0.0907176951712]$ | $[0.1276879061154, 0.1276879061155]$ |
| $(0,1)$ | $[0.0906373016369, 0.0906373016370]$ | $[0.1276893883889, 0.1276893883890]$ |
| $(0,3/2)$ | — | $[0.1276944865083, 0.1276944865084]$ |
| $(0,3)$ | — | $[0.1277205806493, 0.1277205806494]$ |
| $(1,0)$ | $[0.0908530745395, 0.0908530745397]$ | $[0.1276730718085, 0.1276730718087]$ |

  3. *Complete verified counterexamples on $E_{8,10}$:*
     - Same-ray increase of $\mu_2$: $\mu_2(0,0) < \mu_2(0,4/5) < \mu_2(0,1) < \mu_2(0,3/2) < \mu_2(0,3)$, in particular $\mu_2(0,1) < \mu_2(0,3)$ by $>3.119\times 10^{-5}$.
     - Global distance-order counterexample for $\mu_2$: $|(1,0)| = 1 < 3/2 = |(0,3/2)|$, yet $\mu_2(0,3/2) - \mu_2(1,0) \in [0.0000214146997153,\, 0.0000214146998109]$, strictly inside $(0.0000214146996, 0.0000214147000)$, so its 6-significant-figure rounding $0.0000214147$ indeed exceeds the true difference.
     - Global distance-order counterexample for $\sigma_1$: $|(0,4/5)| = 4/5 < 1 = |(1,0)|$, yet $\sigma_1(1,0) - \sigma_1(0,4/5) \ge 0.0001353793683 > 0$.
  4. *Independent PDE solver cross-check:* verify_independent_solver.py (variational harmonic Galerkin solver, unrelated to both check.py and cross.py) matches all 20 certified eigenvalues to 13 decimal digits.
  5. *Code audit of check.py:* Audited lines 1–162; `wanted` enforces coverage of all 10 `(s,p,pure)` cases with $p\le 1$ for pure and $p\le 3$ for mixed, `v, w = sorted(pair.values())` enforces both parities, `fixed` and `interval` perform valid outward rounding, and all 5 negative tests match the description in Section 3.

---

### 4. Analytic counterexamples for families of large near-circular ellipses (Section 4) — **CORRECT** (**PROVED** & **COMPUTED**)

- **Claim.** There exists $\eta_0>0$ (independent of the chosen pair) such that for each $0<\eta<\eta_0$ on $E_{(1-\eta)R,R}$ with a unit hole, for all sufficiently large $R$ depending on $\eta$ and the pair:
  - for $0<d_1<d_2<1-\eta$, $\sigma_1(0,d_1R)<\sigma_1(d_2R,0)$ and $\mu_2(d_1R,0)<\mu_2(0,d_2R)$;
  - for $0\le y_1<y_2<1$, $\mu_2(0,y_1R)<\mu_2(0,y_2R)$.
- **Reason and check.** Checked every analytic step, quantifier, and sign by hand, symbolically (verify_symbolic_proofs.py), and numerically (verify_independent_solver.py):
  1. *Scaling.* Scaling by $1/R$ yields $D_\epsilon = E_{1-\eta,1}\setminus\overline{B_\epsilon(P)}$ ($\epsilon=1/R$) with $\lambda(R D_\epsilon)=\epsilon\lambda(D_\epsilon)$.
  2. *Solid-ellipse splitting and $C^4$ smoothness.* Linear pullback $((1-\eta)X,Y)$ perturbs energy and boundary mass by $1+O(\eta)$ uniformly, isolating the two modes near $1$ as simple eigenvalues in opposite parity classes: (even-$x$, odd-$y$) and (odd-$x$, even-$y$). The pulled-back PDE $((1-\eta)^{-2}\partial_{XX}+\partial_{YY})v=0$, boundary condition $(1-\eta)^{-1}Xv_X+(1-\eta)Yv_Y = \Lambda\sqrt{X^2+(1-\eta)^2Y^2}\,v$, and smooth boundary-norm constraint $\int_0^{2\pi} v^2\sqrt{\cos^2\theta+(1-\eta)^2\sin^2\theta}\,d\theta = 1$ have linearization at $\eta=0$ given by $(h,l)\mapsto(\Delta h, \partial_r h - h - lv_0, 2\int_{\partial B_1} hv_0)$. This operator is a Banach isomorphism from $C^{4,\alpha}_{\text{par}}(\overline{B_1})\times\mathbb{R}$ to $C^{2,\alpha}_{\text{par}}(\overline{B_1})\times C^{3,\alpha}_{\text{par}}(\partial B_1)\times\mathbb{R}$: solving $\Delta h_1=F$ with $h_1|_{\partial B_1}=0$ gives $h_1\in C^{4,\alpha}$; choosing $l=-\int_{\partial B_1}(G-\partial_r h_1)v_0$ and dividing Fourier modes $k\ge 3$ by $k-1$ gives $h_2\in H^1(B_1)$ with $h_2|_{\partial B_1}\in H^4(\partial B_1)\subset C^{3,1/2}(\partial B_1)$, and elliptic/oblique Schauder regularity gives $h_2\in C^{4,\alpha}(\overline{B_1})$. Thus $(v(\eta),\Lambda(\eta))$ depends smoothly on $\eta$ in $C^{4,\alpha}\times\mathbb{R}$.
  3. *First-order perturbation.* Verified symbolically in verify_symbolic_proofs.py:
     - $\Lambda_1 = 1 - \frac{1}{4}\eta + O(\eta^2)$, $\sqrt{\pi}u_1 = y + O_{C^1}(\eta)$, so $u_1(x,0)=0$ by oddness and $u_1(0,y)>0$ on $(0,1)$ uniformly for $0<\eta<\eta_0$.
     - $\Lambda_2 = 1 + \frac{5}{4}\eta + O(\eta^2)$, $\sqrt{\pi}u_2 = x + \eta\{Ax + (x^3-3xy^2)/8\} + O_{C^4}(\eta^2)$ (no derivative is lost mapping back from $(X,Y)$ to $(x,y)$ because the $O(\eta)$ term is a degree-3 polynomial).
     - Setting $g = |\nabla u_2|^2$, $\pi g = 1 + 2A\eta + \frac{3}{4}\eta(x^2-y^2) + O_{C^2}(\eta^2)$, with even-even remainder. Hence $g_{xx} = \frac{3}{2\pi}\eta + O(\eta^2) > 0$ and $g_{yy} = -\frac{3}{2\pi}\eta + O(\eta^2) < 0$ throughout $\overline{D}$ for $0<\eta<\eta_0$ (uniformly, independent of the pair). Combined with $g_x(0,0)=g_y(0,0)=0$, $g(0,y)$ is strictly decreasing on $[0,1]$ and $g(x,0)$ is strictly increasing on $[0,1-\eta]$.
  4. *Small-hole asymptotics.* For fixed $P\in D$ and $\overline{B_a(P)}\subset D$:
     - The polar expansion on $\epsilon<\rho<a$ satisfies $-\partial_\rho v = bv$ on $\rho=\epsilon$ with $D_k=(k+b\epsilon)/(k-b\epsilon)\in[1,3]$ for $b\epsilon<1/2$. Cross terms in annular Dirichlet energy cancel identically, giving $\iint_{\epsilon<\rho<a}|\nabla v|^2 \ge \pi\sum_{k\ge 1}k|A_k|^2(a^{2k}-\epsilon^{2k})$. Poincaré + trace on $D\setminus\overline{B_{a/2}(P)}$ bounds $A_0$. Harmonic filling costs $O(\epsilon^2)$ in energy and inner mass is $2\pi\epsilon A_0^2 + O(\epsilon^3)$.
     - Restricting solid eigenfunctions gives $\lambda_m(D_\epsilon)\le\Lambda_m(D)$ for both pure and mixed problems; harmonic filling + min–max gives $\liminf\lambda_m(D_\epsilon)\ge\Lambda_m(D)$. Simplicity of $\Lambda_1<\Lambda_2$ yields strong $H^1(D)$ convergence $\tilde v_j\to u_j$ ($j=1,2$) after sign choice, hence $A_0\to u_j(P)$ and $A_1\to\nabla u_j(P)$ via the trace on $\partial B_a(P)$.
     - Green's second identity on $D_\epsilon$ gives
       $$(\lambda-\Lambda)\int_{\partial D}uv\,ds = -2\pi b\epsilon A_0 u(P) - \pi\sum_{k\ge 1}(k+b\epsilon)(1+D_k)\epsilon^{2k}A_k\cdot B_k.$$
       Cauchy–Schwarz with weights $k a^{2k}$ bounds the $k\ge 2$ tail by $O(\epsilon^4)$. Dividing by $\int_{\partial D}uv\,ds = 1+o(1)$ yields $\sigma_1(D_\epsilon)=\Lambda_1 - 2\pi\epsilon\Lambda_1 u_1(P)^2 + o(\epsilon)$ and $\mu_2(D_\epsilon)=\Lambda_2 - 2\pi\epsilon^2|\nabla u_2(P)|^2 + o(\epsilon^2)$, proving all three inequalities with the exact quantifiers stated.
     - *Numerical check.* On $E_{0.95,1}$ (verify_independent_solver.py), at $P\in\{0, 0.3i, 0.5i, 0.3\}$ as $\epsilon\in\{0.02, 0.01, 0.005\}$, $(\Lambda_1-\sigma_1)/(2\pi\epsilon\Lambda_1)\to u_1(P)^2$ and $(\Lambda_2-\mu_2)/(2\pi\epsilon^2)\to |\nabla u_2(P)|^2$ (e.g., at $P=0.5i$, $0.353857\to 0.353734\to 0.353703$ vs. $|\nabla u_2(0.5i)|^2 = 0.353693$).

---

### 5. Supplementary numerical cross-checks (Section 5) — **CORRECT** (**COMPUTED**)

- **Claim.** Non-certified numerical values on $E_{8,10}$ agree with the certified intervals to within $10^{-9}$, the annulus $r=1,R=8$ agrees with $63/520$, and on $E_{3,8.33}$ the first two eigenvalues at $(1.9,0), (0,2.5), (1,0), (0,1)$ match the reported values.
- **Check.** Verified independently using two different PDE methods:
  - Variational harmonic Galerkin (verify_independent_solver.py): matches all $E_{8,10}$ values to 13 digits, matches the annulus exact value $63/520$ to $1.35\times 10^{-15}$, and matches $E_{3,8.33}$ at $(0,2.5)$ and $(0,1)$ to all 10 reported digits and $(1,0)$ to 9 digits.
  - Single-layer potential Martensen–Kussmaul Nyström boundary integral solver (verify_sec5.py) for the close-clearance case $E_{3,8.33}$ at $(1.9,0)$ (gap $0.1$): at $N=512$, gives $\sigma_1=0.0636927921$, $\sigma_2=0.1478159971$, $\mu_1=0.0656013490$, $\mu_2=0.2147197937$, converging directly to the values in cross.txt (`0.0636927938`, `0.1478162915`, `0.0656013502`, `0.2147200271`).

---

## What failed

- **No claim in paper.md failed verification.**
- Two compressed steps in the exposition required extra verification to rule out hidden gaps, and both checked out:
  1. In Section 3, Step 2, the paper bounds the majorant ratio $(4/9)\frac{j+k}{j+1}\frac{2j+k+3}{2j+k+1}$ by evaluating at $k=32, j=76$, even though the third factor alone is maximized at $k=1$; however, the product $(j+k)\frac{2j+k+3}{2j+k+1}$ is strictly increasing in $k$, so the stated bound $(4/9)(108/77)(187/185)<4/5$ is indeed the exact maximum.
  2. In Section 4, the $C^{4,\alpha}$ oblique-derivative regularity step passes from the $H^1$ Fourier solution of $\partial_r h_2 - h_2 = \psi\in C^{3,\alpha}(\partial B_1)$ to $C^{4,\alpha}(\overline{B_1})$, which is standard (e.g., via $h_2|_{\partial B_1}\in H^4(\partial B_1)\subset C^{3,1/2}(\partial B_1)$ and Schauder bootstrap).
- In my own verification scripts, initial attempts failed for numerical-conditioning reasons before being corrected: dropping small eigenvalues of the outer mass matrix $M$ in the mixed Galerkin solver failed because high-order hole multipoles decay exponentially on $\partial E$ (fixed by using the shifted symmetric problem $(K+M)^{-1/2}M(K+M)^{-1/2}$), and $N=128$ in the Nyström solver under-resolved the $0.1$ clearance at $(1.9,0)$ on $E_{3,8.33}$ (fixed by running $N=256,384,512$).

---

## What I did not check

- I did not execute the release's own check.py or cross.py in place (shell access outside the working folder is restricted); instead I read both scripts and data.txt in full and ran independent re-implementations from the mathematical definitions.
- I did not inspect the raw PDF of `arXiv:2412.17124v1` or the published journal version (`doi:10.1007/s10231-026-01718-9`); I verified the wording of Conjecture 7.2(1) and the parameters of Tables 3–4 via web search excerpts.
- I did not independently audit the literature search log or external URLs in Section 6.
- I did not investigate same-ray monotonicity of $\sigma_1$ alone (which the paper explicitly leaves open) or Conjecture 7.2(2) concerning $\mu_1$.
