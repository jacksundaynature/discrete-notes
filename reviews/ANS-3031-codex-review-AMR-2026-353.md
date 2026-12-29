# Referee report on *Geodesics in hyperbolic distance sublevels on multiply connected plane domains*, earlier draft of version 1

> *Editorial note (2026-12-29, added on publication).* Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote this report on an earlier draft of [AMR-2026-353](../papers/hyperbolic-distance-sublevels/paper.md), version 1. A separate OpenAI Codex (model gpt-6.2-sol) session, the same kind of system as the author, checked the sources and overlap with earlier work. The original run log identifies Google Gemini as referee. This batch uses the same filename pattern for both systems. See the reviewer column in the review index. The reviewer found a missing factor in the midpoint identity and an empty interval in the core example. The author corrected both. The overlap reviewer checked the revised identity and interval. The full revision and publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `a903700849c21763fc8ac7c9fe5a44813c3d2b348bf679e4147fbce723cb8d9a`.

WRONG

*Summary:* All main theorems stated in the Abstract and Section 1 of paper.md (Sections 2, 3 general failure, 4, 5 positive guarantee and mark-switching example, and 6) are **CORRECT** and proved without logical gaps. The overall verdict is **WRONG** because two explicit displayed mathematical claims in the paper are strictly false:
1. **Section 5 (off-axis obstruction, lines 134–138):** the displayed interval $L/2 < \mu < \frac{1}{2}\log\!\left(\frac{1+e^L}{2}\right)$ is **empty** for every $L > 0$, and its stated equivalence with $\sinh^2 r_* < \tanh(L/2)$ is **false** (the true upper bound is $\cosh^{-1}\!\left(\sqrt{\frac{1+e^L}{2}}\right)$).
2. **Section 3 (concrete ball example on $X_1$, lines 65–72):** the displayed equality $\cosh d_m = \cosh(1)\cosh(0.5)/\cosh a$ is **false** (it omits a factor of $\cosh(0.01)$ and is off by $8.6991258 \times 10^{-5}$).

All independent numerical checks were executed via referee_verify.py, written from scratch from the definitions, and the source paper [1] was read in both preprint (arxiv_2411_10222.pdf) and published (rmi_52381.pdf) versions.

---

## Results (Per-Claim Evaluation)

### 1. Source fidelity, definitions, and Abstract vs. body (Abstract & Section 1)
- **Verdict:** **CORRECT** | **Status:** **PROVED**
- **How checked:** Direct comparison against Efraimidis–Gumenyuk [1], Section 2 (pp. 2–3), Remark 4.5 (p. 11 preprint / p. 660 published), and Problem 5.2 (p. 12 preprint / p. 661 published).
- **Reason & verification:**
  - The hyperbolic metric density $\lambda_{\mathbb{D}}(z) = 2/(1-|z|^2)$ (curvature $-1$), distance $k_{\mathbb{D}}(z,w) = \log\frac{1+\rho_{\mathbb{D}}(z,w)}{1-\rho_{\mathbb{D}}(z,w)}$, sublevel set $\mathcal{D}_\mu(f;D_1,D_2) = \{p \in D_1 : k_{D_1}(p,z_1) - k_{D_2}(f(p),z_2) < \mu\}$, and four convexity conditions (1)–(4) / (i)–(iv) match [1] verbatim.
  - The neighborhood convention for local geodesics (relative neighborhood of each $t_0 \in I$, ruling out corners) matches Footnote 2 of [1] ("in Riemannian geometry ... local geodesics are referred to simply as geodesics") and the uniqueness statement in simply connected domains.
  - The remark that allowing one-sided subintervals at a join would always give condition 1 for nonempty $A$ is proved: along a unit-speed minimizing geodesic $\gamma:[0, L]\to D_1$ from $z_1$ to $p$, for $0 \le s < t \le L$,
    $$g(\gamma(t)) - g(\gamma(s)) = (t-s) - \bigl(k_{D_2}(f(\gamma(t)),z_2) - k_{D_2}(f(\gamma(s)),z_2)\bigr) \ge (t-s) - k_{D_2}(f(\gamma(t)),f(\gamma(s))) \ge 0$$
    by the triangle inequality and Schwarz–Pick. Hence $g(\gamma(s)) \le g(p) < \mu$, so concatenating two minimizing segments via $z_1$ yields a broken path in $A$.
  - Every sentence in the Abstract is supported by a proved section in the body (noting that Section 6's "countable criterion" refers to the $\forall n\exists m$ countable quantifier structure over finite-dimensional tests $E_{n,m}$, clarified in Section 1).

---

### 2. Nonpositive levels: Condition 1 holds for all $\mu \le 0$ (Section 2)
- **Verdict:** **CORRECT** | **Status:** **PROVED** (and independently **COMPUTED** in `test_section2` of referee_verify.py)
- **How checked:** Line-by-line proof audit of both the uniformization reduction to [1, Theorem 4.1 / Remark 4.5] and the self-contained direct disk proof, plus numerical checks of the covariant acceleration bound and differential inequality $H'' \ge H$ across five map families (Blaschke products, automorphisms, constants, polynomials, near-automorphisms).
- **Complete proof verification:**
  - *Reduction to the disk:* Given $p_1, p_2 \in A$ ($p_1 \ne p_2$), fix a lift $a \in \mathbb{D}$ of $z_1$, a holomorphic lift $F:\mathbb{D}\to\mathbb{D}$ of $f$, and $B = \pi_2^{-1}(z_2)$. Choose lifts $\tilde p_1, \tilde p_2$ minimizing $d(\cdot, a)$ (attained because fibers are closed discrete and closed hyperbolic balls are compact). For every $b \in B$, $d(\tilde p_i, a) - d(F(\tilde p_i), b) \le k_{D_1}(p_i, z_1) - k_{D_2}(f(p_i), z_2) < \mu$. Since each factor $\{u : d(u,a) - d(F(u), b) < \mu\}$ is hyperbolically convex in $\mathbb{D}$ by [1, Theorem 4.1, Remark 4.5] (including constant maps, where each factor is an open hyperbolic ball or empty), the geodesic segment $[\tilde p_1, \tilde p_2]_h$ lies in their intersection. At each $u \in [\tilde p_1, \tilde p_2]_h$, attaining $b_u \in B$ minimizing $d(F(u), b)$ preserves strict inequality: $g(\pi_1(u)) \le d(u, a) - d(F(u), b_u) < \mu$. Projection yields a local geodesic in $A$ joining $p_1$ and $p_2$.
  - *Direct disk proof:*
    1. Normalizing $c(t) = \tanh(t/2)$ and $G(0)=0$, expand $G(z) = \alpha z + \beta z^2 + O(z^3)$ ($\alpha = G'(0)$, $\beta = G''(0)/2$). Applying Schwarz–Pick to $Q(z) = G(z)/z$ gives $|\beta| \le 1 - |\alpha|^2$ (equality if $|Q|\equiv 1$). Along $\gamma(t) = G(\tanh(t/2)) = \frac{\alpha}{2}t + \frac{\beta}{4}t^2 + O(t^3)$, we have $\gamma'(0) = \alpha/2$ and $\gamma''(0) = \beta/2$. At $0$, the hyperbolic density is $2$ with vanishing first derivatives (so Christoffel symbols vanish), yielding $v(0) = 2|\gamma'(0)| = |\alpha|$ and $\|\frac{D\gamma'}{dt}(0)\|_h = 2|\gamma''(0)| = |\beta| \le 1 - v(0)^2$.
    2. For $h(s) = \cosh(\max\{s+\mu, 0\})$ with $\mu \le 0$: on $\{s+\mu > 0\}$ (where $s > -\mu \ge 0$), the geodesic polar Hessian eigenvalues are $\cosh(s+\mu)$ (radial) and $\sinh(s+\mu)\coth s$ (transverse); the identity $\sinh(s+\mu)\cosh s - \cosh(s+\mu)\sinh s = \sinh\mu \le 0$ gives $\sinh(s+\mu)\coth s \le \cosh(s+\mu) = h(s)$, and $\|\nabla h\| = \sinh(s+\mu) \le h(s)$. Hence $(h\circ s)'' \le h v^2 + h(1-v^2) = h$.
    3. Regularity: for $\mu = 0$, $h(s) = \cosh s$ is smooth everywhere (including $s = 0$). For $\mu < 0$, $h \equiv 1$ near $s = 0$ (smooth across $b$), and on $\{s > 0\}$, $s(t)$ is smooth while $h'(s) = \sinh(\max\{s+\mu, 0\})$ is locally Lipschitz, so $(h\circ s)'(t)$ is locally Lipschitz (hence locally AC) everywhere. On $E_0 = \{t : s(t)+\mu \le 0\}$, $(h\circ s)'$ vanishes identically, so $(h\circ s)'' = 0 < 1 = h$ at every non-isolated point of $E_0$ where $(h\circ s)''$ exists, i.e., a.e. on $E_0$.
    4. Combining with $(\cosh r)'' = \cosh r$, $H = \cosh r - h(s)$ has locally AC first derivative and $H'' \ge H$ a.e. Membership $r - s < \mu$ is equivalent to $r < \max\{s+\mu, 0\}$ (since $r \ge 0$), i.e., $H < 0$. If $H(t_1), H(t_2) < 0$ and $\max_{[t_1,t_2]} H \ge 0$, at an interior maximum $t_0 \in (t_1,t_2)$ we have $H(t_0) \ge 0$ and $H'(t_0) = 0$. Two integrations by parts on $[t_0, t_2]$ give
       $$H(t_2) = H(t_0)\cosh(t_2-t_0) + \int_{t_0}^{t_2}\sinh(t_2-u)(H''-H)(u)\,du \ge 0,$$
       contradicting $H(t_2) < 0$.
  - *Independent numerical check:* Over 200 random geodesics across 5 map types, $\max(\|\frac{D\gamma'}{dt}\|_h - (1-v^2)) = 5.794 \times 10^{-14}$ and $\max(H - H'') = 6.865 \times 10^{-7}$ (within finite-difference truncation error).

---

### 3a. Failure of minimizing convexity (Conditions 2–4) at every level for every fixed marked pair (Section 3, paragraphs 1–4)
- **Verdict:** **CORRECT** | **Status:** **PROVED**
- **How checked:** Analytic verification of completeness, topology of multiply connected planar domains, cut-locus gradient perturbation, and local uniqueness of minimizers.
- **Complete proof verification:**
  - Constant maps $f \equiv w$ produce open balls $B_{D_1}(z_1, \mu + k_{D_2}(w, z_2))$. Because $D_2 \subsetneq \mathbb{C}$ is connected, noncompact, and complete (covered by $\mathbb{D}$), Hopf–Rinow implies $k_{D_2}(\cdot, z_2)$ maps $D_2$ onto $[0, \infty)$, so every radius $R > \max(0, \mu)$ is realized.
  - Because $D_1 \subset \mathbb{C}$ is multiply connected, $\widehat{\mathbb{C}}\setminus D_1$ is disconnected, so a Jordan curve $J \subset D_1$ encloses a point $b \notin D_1$. Given any compact ball $K = \overline{B}_{D_1}(z_1, R_0)$, connect $J$ and $K$ by a path $\beta \subset D_1$, choose $\chi \in C_c^\infty(D_1)$ with $0 \le \chi \le 1$ and $\chi \equiv 1$ on $C = J \cup K \cup \beta$, pick a regular value $c \in (0,1)$ by Sard's theorem, and let $U$ be the component of $\{\chi > c\}$ containing $C$. Then $\partial U$ is a finite disjoint union of smooth Jordan curves in $D_1 \setminus K$; the unique component $\Gamma_0 \subset \partial U$ with $U \subset \mathop{\mathrm{Int}}\nolimits(\Gamma_0)$ satisfies $J \subset \mathop{\mathrm{Int}}\nolimits(\Gamma_0) \implies b \in \mathop{\mathrm{Int}}\nolimits(\Gamma_0)$ (since $b \notin D_1 \supset \Gamma_0$), so $\Gamma_0$ has winding number $\pm 1$ around $b$ and is essential in $D_1$ outside $K$.
  - If every point outside $K$ had a unique closest lift to $a \in \pi_1^{-1}(z_1)$, compactness of closed balls would make that closest lift a continuous section $\sigma: D_1 \setminus K \to \mathbb{D}$, forcing $\Gamma_0$ to lift to a closed (hence nullhomotopic) loop in $\mathbb{D}$, contradiction.
  - Thus there is a point $p$ at distance $R > \max(0, \mu)$ with at least two distinct closest lifts $a_1 \ne a_2$ of $z_1$ to a lift $\tilde p$ of $p$. Their unit gradients $u, v \in T_{\tilde p}\mathbb{D}$ satisfy $a_1 = \exp_{\tilde p}(-Ru) \ne \exp_{\tilde p}(-Rv) = a_2$, hence $u \ne v$ and $1 - \langle u, v \rangle > 0$. Along $\tilde\gamma(t) = \exp_{\tilde p}(t(u-v))$, $(d(\cdot,a_1)\circ\tilde\gamma)'(0) = 1-\langle u,v\rangle > 0$ and $(d(\cdot,a_2)\circ\tilde\gamma)'(0) = -(1-\langle u,v\rangle) < 0$. Taking $t > 0$ small enough that $2t\|u-v\| < \frac{1}{4}\mathop{\mathrm{sys}}\nolimits(p)$ gives distinct points $p_\pm = \pi_1(\tilde\gamma(\pm t)) \in B_{D_1}(z_1, R)$ whose unique minimizing geodesic in $D_1$ is $\pi_1(\tilde\gamma([-t,t]))$, which passes through $p \notin B_{D_1}(z_1, R)$. This refutes condition 2, hence 3 and 4.

---

### 3b. Concrete ball calculation on $X_1$ (Section 3, paragraph 5, lines 65–72)
- **Verdict:** **WRONG** | **Status:** **PROVED** (and **COMPUTED** to 60 digits in `test_section3` of referee_verify.py)
- **Exact error & counterexample:**
  In paper.md, for $L=1$, center $(0,0)$, radius $1.15$, and endpoints $p = (1, 0.49)$, $q = (1, 0.51)$ with half-segment length $a$ satisfying $\cosh^2 a = 1 + \cosh^2(1)\sinh^2(0.01)$, the paper asserts the equality:
  $$\cosh d_m = \cosh(1)\cosh(0.5)/\cosh a.$$
  **This equality is false.** Let $\gamma: [-a, a] \to \mathbb{H}$ be the unit-speed lifted segment from $p$ to $q$ with midpoint $\gamma(0) = m$. Since $y(\tau) = \cosh d(\gamma(\tau), (0,0))$ satisfies $y'' = y$, we have $y(-a) + y(a) = 2 y(0) \cosh a$. Here $y(-a) = \cosh(1)\cosh(0.49)$ and $y(a) = \cosh(1)\cosh(0.51)$, whose average is
  $$\frac{\cosh(1)\cosh(0.49) + \cosh(1)\cosh(0.51)}{2} = \cosh(1)\cosh(0.5)\cosh(0.01),$$
  *not* $\cosh(1)\cosh(0.5)$. Therefore the exact identity is
  $$\cosh d_m = \frac{\cosh(1)\cosh(0.5)\cosh(0.01)}{\cosh a}.$$
  (As a sanity check, setting $r=0$ instead of $r=1$ gives $m=(0,0.5)$ and $a=0.01$; the true formula gives $\cosh d_m = \cosh(0.5)\cosh(0.01)/\cosh(0.01) = \cosh(0.5)$, whereas the paper's formula gives $\cosh(0.5)/\cosh(0.01) < \cosh(0.5)$.)
- **High-precision computation (60-digit `Decimal` + direct UHP geodesic midpoint):**
  - $\cosh d_e = \cosh(1)\cosh(0.49) = 1.732063737075314\ldots$ ($d_e = 1.146224977271\ldots$)
  - $\cosh(1.15) = 1.737414839534410\ldots$
  - Paper's false formula $\cosh(1)\cosh(0.5)/\cosh a = 1.739810662678713\ldots$ ($\cosh^{-1} = 1.151684539587\ldots$)
  - Exact $\cosh d_m = \cosh(1)\cosh(0.5)\cosh(0.01)/\cosh a = 1.739897653936770\ldots$ ($d_m = 1.151745639252\ldots$, matching output/geometry.txt)
  - Difference: $8.6991258057667 \times 10^{-5}$.
  - Note that the strict inequalities $\cosh d_e < \cosh(1.15) < \cosh d_m$ and the three stated enclosures $(1.731, 1.733)$, $(1.737, 1.738)$, $(1.739, 1.740)$ do hold for the exact values (and for the lower bound obtained by dropping $\cosh(0.01) > 1$), so the geometric conclusion of the example remains valid once the equality is corrected.

---

### 4. Positive-level failure on round annuli ($0 < \mu < R_b$) and all marked punctured disks (Section 4)
- **Verdict:** **CORRECT** | **Status:** **PROVED** (and independently **COMPUTED** in `test_section4` of referee_verify.py)
- **How checked:** Algebraic verification of all coordinate, metric, and distance formulas; boundary-case checks for $\mu < b$, $\mu = b$, $b < \mu < R_b$, the covering map $\zeta \mapsto \zeta^2: X_L \to X_{L/2}$, and all $k \ne 0$ in the punctured disk; numerical checks across multiple parameter tuples.
- **Complete proof verification:**
  - *Section 4.1 (Round annuli):* With $w = e^{t+i\theta}$, $\sinh r = \cot\theta$, $\zeta = \exp(2\pi i(\log w - i\pi/2)/L)$, the annulus is $e^{-\pi^2/L} < |\zeta| < e^{\pi^2/L}$, the metric is $ds^2 = dr^2 + \cosh^2 r\,dt^2$, and $\cosh d_L((r,t),(s,u)) = \cosh(r-s) + \cosh r \cosh s (\cosh\delta - 1)$. Along geodesics, $r'' = \sinh r \cosh r (t')^2$, so $(r^2)'' = 2(r'^2 + (r\sinh r)\cosh r (t')^2) \ge 0$, proving convexity of bands $|r| < c$. For $z_1=(b,0)$ ($b\ge 0$) and $0<\mu<R_b=\cosh^{-1}(\cosh b\cosh(L/2))$:
    - If $\mu \le b$, $x=(b-\mu, 0)$ has unique nearest center lift $(b,0)$ at distance $\mu$; on $t=\pm L/2$ for $|r| \le r_x = b-\mu$, $b-r \ge \mu$ and $\cosh r\cosh b(\cosh(L/2)-1) > 0$, giving $d_L > \mu$.
    - If $b < \mu < R_b$, $x=(0, t_0)$ with $\cosh t_0 = \cosh\mu/\cosh b$ ($0 < t_0 < L/2$) has unique nearest lift $(b,0)$ at distance $\mu$; at $(0, \pm L/2)$, $d_L = R_b > \mu$.
    - Compactness extends the excess to $|r| \le r_x + \rho$ on $t = \pm L/2$. Taking $f(\zeta) = z_2 + \epsilon(\zeta - \zeta_x)$ with target image inside $B_{D_2}(z_2, \eta)$ ($\eta$ below the meridian excess) excludes $x$ and the meridian portion $|r|\le r_x+\rho$, $t=\pm L/2$. Taking tangent endpoints $p_\pm$ at distance $h \downarrow 0$ puts $p_\pm \in A$ (since source distance is $\mu + O(h^2)$ and target distance is $ch + o(h)$ with $c > 0$) inside $|r|<r_x+\rho$, $|t|<L/2$. Band convexity keeps all translates $[p_-, p_+ + (0,kL)]_h$ inside $|r|<r_x+\rho$; $k=0$ hits $x$ and every $k \ne 0$ crosses $t = \pm L/2$.
    - For $b = \mu$ and $f(\zeta) = \zeta^2: X_L \to X_{L/2}$, $\zeta^2$ lifts to the identity $w \mapsto w$, so it is a 2-to-1 local isometry mapping both $(0,0)$ and $(0,L/2)$ to $z_2 = 1$, with core target distance $|t|$ for $|t|\le L/4$.
  - *Section 4.2 (Punctured disk):* Rotating so $iy_0$ covers $z_1$ under $w \mapsto e^{2\pi i w}$, setting $Y = e^\mu y_0$, $iY$ has unique nearest lift $iy_0$ at distance $\mu$. The tangent geodesic $|w|=Y$ has endpoints $p_\pm = \pm h + i\sqrt{Y^2-h^2}$ ($0 < h < \min(Y, 1/8)$). For every $k \in \mathbb{Z}\setminus\{0\}$, the orthogonal semicircle joining $p_-$ to $p_+ + k$ is centered at $c = k/2$, which lies strictly between $-h$ and $k+h$ (since $h < 1/8 < |k|/2$), and has top height $R$ satisfying
    $$R^2 = Y^2 - h^2 + \frac{(k+2h)^2}{4} = Y^2 + \frac{k^2}{4} + kh > Y^2 + \frac{1}{8}$$
    (exact cancellation of $h^2$; for $k=-1$, $1/4 - h > 1/8$; for $k \ge 1$ or $k \le -2$, $k^2/4 + kh > 1/4$). Hence the source distance at the top is at least $\log(\sqrt{Y^2+1/8}/y_0) > \mu$ for every lift $m + iy_0$. Choosing $\eta$ below this excess and $f(\zeta) = z_2 + \epsilon(\zeta - e^{-2\pi Y})$ blocks every winding.

---

### 5a. Positive guarantee on $X_L \to X_T$ ($T > L$, $z_1=(0,0)$) and mark-switching example (Section 5, paragraphs 1–5)
- **Verdict:** **CORRECT** | **Status:** **PROVED** (and independently **COMPUTED** in `test_section5` of referee_verify.py)
- **How checked:** Independent re-derivation of every inequality (homotopy degree $k=0$, Schwarz–Pick speed bound, exact vertical-ray derivative, tie-breaking via local absolute continuity, $w\mapsto -1/w$ symmetry, limiting-ray convergence, and hand bounds for $L=1/2, T=2, \mu=2$), plus explicit numerical verification on a nontrivial nullhomotopic holomorphic map $X_{1/2} \to X_2$ with endpoints outside $|r| < r_*$.
- **Complete proof verification:**
  - Any lift $F:\mathbb{H}\to\mathbb{H}$ satisfies $F(e^L w) = e^{kT} F(w)$ for some $k \in \mathbb{Z}$; evaluating at $w = i$ gives $|k|T \le d_{\mathbb{H}}(F(i), e^{kT}F(i)) \le d_{\mathbb{H}}(i, e^L i) = L < T$, so $k = 0$ and $F(e^L w) = F(w)$.
  - Conjugating $w \mapsto 0$ and $F(w) \mapsto 0$ in $\mathbb{D}$ produces $G(0) = G(z_1) = 0$ with $|z_1| = \tanh(d(w, e^L w)/2) > 0$. Then $Q(z) = G(z)/z$ maps $\mathbb{D}$ strictly into $\mathbb{D}$ (since $Q(z_1) = 0$), and Schwarz–Pick between $0$ and $z_1$ gives $\|df(w)\|_h = |G'(0)| = |Q(0)| \le |z_1| = \frac{S\cosh R}{\sqrt{1+S^2\cosh^2 R}}$ ($S=\sinh(L/2)$, $R=|r|$).
  - Along the unit-speed vertical ray $w(\tau) = X + i Y_0 e^\tau$, $\sinh R(\tau) = \sinh R(0) e^{-\tau}$ decreases to $r_*/2$ in finite time. For any active lift $ia$ ($a = e^{jL}$, $|\log(a/|w|)| \le L/2$), differentiating $\cosh d = (X^2 + Y^2 + a^2)/(2aY)$ and using $4a^2 Y^2 \sinh^2 d = N^2 + 4X^2 Y^2$ where $N = X^2 + a^2 - Y^2 = |w|^2 + a^2 - 2Y^2 \ge |w|^2(1 + e^{-L} - 2\mathop{\mathrm{sech}}\nolimits^2 R)$ gives $-d' = N/\sqrt{N^2 + 4X^2 Y^2}$. Under the hypothesis $1+e^{-L}-2\mathop{\mathrm{sech}}\nolimits^2 r_* \ge 2S$, for all $R \ge r_*$ we have $N \ge 2S|w|^2$ and $N/(2|X|Y) \ge S\frac{\cosh R}{\tanh R} > S\cosh R$, hence $-d' \ge \|df\|_h$.
  - Locally, $d_L(\gamma(\tau), z_1)$ is a minimum of finitely many smooth functions, hence locally Lipschitz, with derivative equal to $d_j'(\tau)$ for an active lift $j$ at every point of differentiability; $k_{X_T}(f(\gamma(\tau)), z_2)$ is locally Lipschitz with derivative $\ge -\|df\|_h$ a.e. Thus $g\circ\gamma$ is nonincreasing while $R \ge r_*$, and $\{|r| < r_*\} \subset A$ automatically. By $w \mapsto -1/w$ (which preserves the orbit of $i$, $R$, and $F\circ J(e^L w) = F\circ J(w)$), the same holds along rays toward $0$.
  - For $p, q \in \pi_1^{-1}(A)$, the segments $[p, e^{nL} q]_h$ converge on bounded initial lengths to the ray from $p$ to $\infty$, and in reverse (after $e^{-nL}$) to the ray from $q$ to $0$. For sufficiently large $n$, both initial and terminal portions stay in the open set $\pi_1^{-1}(A)$ and reach $\{|r| < r_*\}$, while band convexity keeps the middle in $\{|r| < r_*\} \subset \pi_1^{-1}(A)$.
  - For $L = 1/2, T = 2, \mu = 2$, the hand estimates $\cosh(1/4) < 32/31 < 1.04$, $\cosh 2 > 3$, $2\sinh(1/4) < 0.52$ hold and give $1 + e^{-1/2} - 2\mathop{\mathrm{sech}}\nolimits^2 r_* > 1 - 2(1.04/3)^2 > 0.75 > 0.52 > 2\sinh(1/4)$. Moving $z_1$ to $(2,0)$ falls into Section 4.1 ($\mu = 2 < R_2$), switching Condition 1 from Yes to No on the same domains and level.

---

### 5b. Off-axis obstruction on $X_L$ ("Why the radial bound alone fails", Section 5, lines 134–165)
- **Verdict:** **WRONG** (displayed $\mu$-interval and equivalence are false; the underlying proof under $\sinh^2 r_* < \tanh(L/2)$ is **CORRECT**) | **Status:** **PROVED** (and **COMPUTED** in `test_section5` of referee_verify.py)
- **Exact error & counterexample:**
  In paper.md, the paper claims:
  > "In fact for the same core mark and **any** marked target, condition 1 fails for some map whenever
  > $$L/2 < \mu < \tfrac12\log\!\left(\frac{1+e^L}{2}\right).$$
  > Equivalently $\sinh^2 r_* < \tanh(L/2)$, since $\cosh^2(L/2)(1+\tanh(L/2)) = (1+e^L)/2$."
  1. **Empty interval (proved):** For every $L > 0$, $e^L > 1$, so $\frac{1+e^L}{2} < e^L$, whence
     $$\frac{1}{2}\log\!\left(\frac{1+e^L}{2}\right) < \frac{1}{2}\log(e^L) = \frac{L}{2}.$$
     Thus the displayed interval $L/2 < \mu < \frac{1}{2}\log\!\left(\frac{1+e^L}{2}\right)$ is **empty** for every $L > 0$.
  2. **False equivalence (proved + counterexample):** Using $\cosh\mu = \cosh r_* \cosh(L/2)$ and the paper's own (correct) identity $\cosh^2(L/2)(1+\tanh(L/2)) = (1+e^L)/2$, for $\mu > L/2$ we have:
     $$\sinh^2 r_* < \tanh(L/2) \iff \cosh^2 r_* < 1 + \tanh(L/2) \iff \cosh^2\mu < \frac{1+e^L}{2} \iff \mu < \cosh^{-1}\!\left(\sqrt{\frac{1+e^L}{2}}\right).$$
     (The paper mistakenly inverted $\cosh^2\mu$ as if it were $e^{2\mu}$.) Since $\cosh^2(L/2) = \frac{e^L+2+e^{-L}}{4} < \frac{1+e^L}{2}$ for all $L > 0$, the corrected interval $L/2 < \mu < \cosh^{-1}(\sqrt{(1+e^L)/2})$ is always nonempty.
     - *Explicit counterexample to the stated equivalence:* Take the paper's own example at line 161: $L = 1/2$, $\cosh\mu = \cosh(0.30)\cosh(1/4)$, i.e., $\mu \approx 0.392882$ and $r_* = 0.30$. Here $\sinh^2(0.30) \approx 0.09273 < 0.24492 \approx \tanh(1/4)$ and $0.25 < 0.392882 < 0.542519 \approx \cosh^{-1}(\sqrt{(1+e^{1/2})/2})$, whereas the paper's displayed upper bound is $\frac{1}{2}\log((1+e^{1/2})/2) \approx 0.140465 < 0.25 = L/2$.
- **Check of the rest of the proof (lines 139–165):** Replacing the misprinted upper bound by $\cosh^{-1}(\sqrt{(1+e^L)/2})$, the proof itself uses $\sinh^2 r_* < \tanh(L/2)$ directly and is completely rigorous:
  - The derivative formula $y'(0) = \frac{\cosh r}{\sinh D}[\sinh t \sinh u - \sinh^2 r \cosh t(\cosh u - 1)]$ is exact, uniformly positive on $u \in [L, \infty]$ (with vertical-ray limit $\frac{\cosh t}{\cosh r}(\tanh t - \sinh^2 r) > 0$).
  - Taking $0 < s < \min(L/2 - t, L)$, $|t'| \le \mathop{\mathrm{sech}}\nolimits r \le 1$ keeps the initial segment of length $s$ inside $t \in (-L/2, L/2)$, so quotient distance equals $d(\cdot, i)$ and exceeds $\mu$ uniformly at time $s$.
  - Via $T_p(q/\lambda) = \frac{q - \lambda p}{q - \lambda\bar p}$ ($\lambda = e^{-u} \in [0, e^{-L}]$), the point at arclength $s$ depends continuously on $(p, q, \lambda)$ up to $\lambda = 0$, giving uniform excess over a neighborhood of $x$ and all $k \ge 1$; reversing and translating by $e^{|k|L}$ handles $k \le -1$; $k=0$ hits $x$.
  - The hand bounds at the end ($\cosh(0.30) < 1.05$, $\sinh(0.30) < 0.315$, $\tanh(0.30) > 0.30/1.05 > 0.26 > \sinh(1/4)$, $\tanh(1/4) > 0.25/1.05 > 0.315^2 > \sinh^2(0.30)$) are all correct.

---

### 6. Fixed-data countable criterion (Section 6)
- **Verdict:** **CORRECT** | **Status:** **PROVED** (and Step 3 independently **COMPUTED** for complex nodes against the Hermitian Pick matrix in `test_section6` of referee_verify.py)
- **How checked:** Line-by-line verification of orbit finiteness ($4R$ bound), complex Schur–Nevanlinna–Pick recursion (including boundary-value / Blaschke cases and coincident nodes), Montel compactness, diagonal extraction, equivariance from density, and both directions of the equivalence; numerical cross-check of complex Schur recursion vs. Pick-matrix positive semidefiniteness on 100 complex test instances (including degree-2 Blaschke products hitting the boundary).
- **Complete proof verification:**
  - *Orbit bound:* For $u, v \in B_R$, if $\gamma$ realizes $\Delta_j(u, v)$, then $d(u, \gamma v) \le d(u, v) \le 2R$, so $d(0, \gamma 0) \le d(0, u) + d(u, \gamma v) + d(\gamma v, \gamma 0) \le 4R$. Since $x, y \in B_n$, $u_j \in B_{n+d(0,\gamma_j 0)}$, and $s_i, \gamma_j s_i$ are fixed, all nodes for a given $(n, m)$ lie in a fixed ball $B_{R_{n,m}}$ and all values lie in $B_{n + R_{n,m}}$, so only finitely many elements of $\Gamma_1, \Gamma_2$ enter $E_{n, m}$.
  - *Step 3 (Schur recursion):* Since $d(0, w_v) \le n + d(0, v) < \infty$, all initial values lie strictly in $\mathbb{D}$, and coincident nodes have equal values, so after deduplication $\phi_a(v) \ne 0$ for all $v \ne a$. By Schwarz's lemma and the maximum modulus principle, $F:\mathbb{D}\to\mathbb{D}$ satisfies $F(v) = w_v$ iff $Q = (\phi_b \circ F)/\phi_a$ maps $\mathbb{D}$ into $\overline{\mathbb{D}}$ with $Q(v) = \phi_b(w_v)/\phi_a(v)$, where hitting $\partial\mathbb{D}$ forces $Q \equiv c \in \partial\mathbb{D}$ (all remaining updated values equal $c$, and conversely $\phi_b^{-1}(\phi_a \cdot c)$ maps $\mathbb{D}$ into $\mathbb{D}$ because $|b|<1$ and $|\phi_a(z)|<1$).
  - *Equivalence:*
    - ($\Rightarrow$ contrapositive): A counterexample $f$ with lift $F$ and distinct lifts $x, y$ fixes $n \ge \max(d(0,x), d(0,y), d(0,F(0)), \Delta_1(x,y)^{-1}, (\mu-g(\pi_1(x)))^{-1}, (\mu-g(\pi_1(y)))^{-1})$. Witnesses $u_j \in [x, \gamma_j y]$ outside $\pi_1^{-1}(A)$ and values $w_v = F(v)$ (satisfying $d(0, F(v)) \le d(0, F(0)) + d(0, v) \le n + d(0, v)$ by Schwarz–Pick) solve $E_{n, m}$ for every $m \ge 1$.
    - ($\Leftarrow$ contrapositive): If $E_{n, m}$ is feasible for all $m \ge 1$ at one $n$, interpolating maps $F_m:\mathbb{D}\to\mathbb{D}$ satisfy $d(0, F_m(0)) \le n$, so Montel's theorem and the maximum modulus principle yield a locally uniformly convergent subsequence $F_{m_k} \to F:\mathbb{D}\to\mathbb{D}$. Compactness of $B_n$ and $B_{n+d(0,\gamma_j 0)}$ yields converging endpoints $x^{(m_k)} \to x$, $y^{(m_k)} \to y$ and diagonal witnesses $u_j^{(m_k)} \to u_j \in [x, \gamma_j y]$ (preserved by continuity of distance and triangle equality). Continuity of $\Delta_2$ gives $\Delta_2(F(s_i), F(\gamma_j s_i)) = 0$ for all $i, j$, so $\pi_2 \circ F$ is $\Gamma_1$-invariant by density of $\{s_i\}$ and descends to holomorphic $f: D_1 \to D_2$. Locally uniform convergence gives $\Delta_1(x, y) \ge 1/n > 0$, $\pi_1(x), \pi_1(y) \in A$, and $\pi_1(u_j) \notin A$ for every $j \ge 1$, refuting Condition 1.
  - *Independent numerical check:* 100/100 exact matches between Step 3 complex Schur recursion and Hermitian Pick-matrix PSD testing.

---

### 7. Release scripts, hashes, and Section 7 numerical summary
- **Verdict:** **CORRECT** | **Status:** **COMPUTED**
- **How checked:** Executed `sh run_checks.sh` (verifying all 7 SHA-256 digests in SHA256SUMS and exact diff match of programs/geometry.py and programs/disk.py against output/geometry.txt and output/disk.txt), and audited both scripts line by line.
- **Note on script scope:** The release scripts accurately report what Section 7 claims (and explicitly state that proofs do not rely on the finite numerical checks). Note that programs/disk.py only tests Schur interpolation on real rational lists; complex interpolation was independently verified in referee_verify.py.

---

## What Failed

1. **Section 5, lines 134–138 (paper.md):** The displayed inequality $L/2 < \mu < \frac{1}{2}\log\!\left(\frac{1+e^L}{2}\right)$ defines the empty set for every $L > 0$, and the stated equivalence with $\sinh^2 r_* < \tanh(L/2)$ is false. **Fix:** replace $\frac{1}{2}\log\!\left(\frac{1+e^L}{2}\right)$ with $\cosh^{-1}\!\left(\sqrt{\frac{1+e^L}{2}}\right)$.
2. **Section 3, line 68 (paper.md):** The displayed identity $\cosh d_m = \cosh(1)\cosh(0.5)/\cosh a$ omits the factor $\cosh(0.01)$ arising from $(\cosh(0.49)+\cosh(0.51))/2 = \cosh(0.5)\cosh(0.01)$ and is false by $8.6991258 \times 10^{-5}$. **Fix:** write $\cosh d_m = \cosh(1)\cosh(0.5)\cosh(0.01)/\cosh a$ (or write $>$ if dropping $\cosh(0.01)$ intentionally as a lower bound).

---

## What I Did Not Check

- **Formal proof assistant verification:** No proof was formalized in Lean, Coq, or Isabelle.
- **Literature search claims in Section 7:** I did not audit or reproduce the literature/repository searches listed in Section 7 (TrureTuring, Conjecture Lab, Luminary, Left to Solve, OEIS, or Reference [2]).
- **Foundational theorems cited as background:** I did not re-prove the Riemann/Poincaré uniformization theorem, Hopf–Rinow theorem, Sard's theorem, Jordan curve theorem, Montel's theorem, or Solynin's / Efraimidis–Gumenyuk's [1] proofs of Theorem 4.1 (though I did verify the paper's self-contained direct proof of the disk convexity statement in Section 2).
- **Computational implementation of $E_{n, m}$:** Beyond verifying the complex Schur interpolation subroutine (Step 3), I did not implement a semialgebraic solver for the full feasibility test $E_{n, m}$ of Section 6.
