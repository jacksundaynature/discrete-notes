# Referee report on *Strongly extreme points in quotients of Hardy spaces*, version 1

> *Editorial note (2026-12-29, added on publication).* Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote this report on a draft of [AMR-2026-351](../papers/hardy-strong-extremity/paper.md), version 1. A separate OpenAI Codex (model gpt-6.2-sol) session, the same kind of system as the author, checked the sources and overlap with earlier work. The original run log identifies Google Gemini as referee. This batch uses the same filename pattern for both systems. See the reviewer column in the review index. The referee compared both interpolation calculations. The overlap reviewer checked all 102 signed tests independently. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `3308f1b6dd361525ebacd218fe2706118f12e84ab218464053c81bc88c910a1e`.

CORRECT

## Results (Claim-by-Claim Referee Verdict)

All claims in paper.md were audited against the source preprint (`arXiv:2603.29103v1`, K. M. Dyakonov, *Extreme points in quotients of Hardy spaces*, extracted to source_text.txt), proved line by line from the definitions, and tested with an independent Python verification suite verify_all.py.

---

### 1. Source fidelity, definitions, and Abstract — **CORRECT (PROVED)**

- **Reason & how checked:** Compared paper.md directly against Section 1 and Section 5 of Dyakonov (`arXiv:2603.29103v1`, source_text.txt).
- **Verification of definitions and source match:**
  1. $H^1_0 = \{u \in L^1(\mathbb{T}, m) : \widehat{u}(k) = 0 \text{ for all } k \le 0\}$ matches Dyakonov's definition; under $\langle g, u \rangle = \int_{\mathbb{T}} g u \, dm$, $(H^1_0)^\perp = H^\infty$ and ${}^\perp H^\infty = H^1_0$, giving the isometric predual $L^1/H^1_0$ of $H^\infty$.
  2. Strong extremity ($\forall \varepsilon > 0\,\exists \delta > 0: \|x \pm y\| < 1 + \delta \implies \|y\| < \varepsilon$, equivalently $\|x \pm y_n\| \le 1 + o(1) \implies y_n \to 0$) matches Dyakonov's definition word for word.
  3. Dyakonov's Theorem 1.3 applies to any proper weak-star closed subspace $E \subsetneq H^\infty$ (explicitly listing $\theta H^\infty$ as an example), and his Section 1 conjecture asks whether a norm-$1$ coset $f + E \in H^\infty/E$ is strongly extreme iff $\mathcal{M}(f; H^\infty, E)$ "contains exactly one function, which is inner."
  4. Every sentence of the Abstract is supported by the proofs. In particular, for the displacement claim in the Abstract ("with both endpoint norms tending to one"), $\|Q_B B\| = 1$ and $\|Q_B B \pm Q_B d_{a_j}\| \le 1 + e_{a_j}$ imply via the triangle inequality
     $$\|Q_B B \pm Q_B d_{a_j}\| \ge 2\|Q_B B\| - \|Q_B B \mp Q_B d_{a_j}\| \ge 1 - e_{a_j},$$
     so both endpoint norms lie in $[1 - e_{a_j}, 1 + e_{a_j}]$ and tend to $1$.
  5. Section 1 preliminaries (proximinality of weak-star closed $E$ by Banach–Alaoglu; weak-star closedness of $P H^\infty = \{g \in H^\infty : \int \zeta^n \overline{P} g \, dm = 0\ \forall n \ge 1\}$; divisibility by a Blaschke product via norm-preserving division by finite partial products and Riemann removable singularities) are completely sound.

---

### 2. Section 2.1: General inner $U$ modulo $zUH^\infty$ — **CORRECT (PROVED)**

- **Claim:** For every inner $U$, the coset $Q_U U \in H^\infty / zUH^\infty$ has unique inner minimizer $U$, is extreme, and is strongly extreme if and only if $U$ is a finite Blaschke product (allowing unimodular constants).
- **Complete proof check:**
  1. *Norm, uniqueness, extremity:* Any lift has the form $U(1 + zh)$ ($h \in H^\infty$). Since $|U| = 1$ a.e. on $\mathbb{T}$, $\|U(1+zh)\|_\infty = \|1+zh\|_\infty \ge |(1+zh)(0)| = 1$ (valid even if $U(0) = 0$). Equality forces $1 + zh \equiv 1$ by the maximum modulus principle, hence $h \equiv 0$ and $\mathcal{M}(U; H^\infty, zUH^\infty) = \{U\}$. If $\|Q_U U \pm y\| \le 1$, proximinality gives contractive lifts $g_\pm$ whose midpoint $(g_+ + g_-)/2$ is a contractive lift of $Q_U U$, hence equals $U$. Strict convexity of $\overline{\mathbb{D}}$ at $|U(\zeta)| = 1$ forces $g_+ = g_- = U$ a.e., so $y = 0$.
  2. *Finite Blaschke $U$:* Restriction to the zero jets of $zU$ (with multiplicities) has kernel $zUH^\infty$ and embeds $H^\infty / zUH^\infty$ linearly into $\mathbb{C}^{1 + \deg U}$. In a finite-dimensional normed space, any sequence with $\|x \pm y_n\| \le 1 + o(1)$ satisfies $\|y_n\| \le 1 + o(1)$ and has convergent subsequences, whose limits satisfy $\|x \pm y\| \le 1$, forcing $y = 0$ by extremity; thus $y_n \to 0$.
  3. *Non-finite inner $U$:* If $|U|$ were bounded below on $\{\rho \le |z| < 1\}$, $U$ would have only finitely many zeros (all in $\{|z| \le \rho\}$). Dividing by their finite Blaschke product $F$ leaves a zero-free inner function $V = U/F$ bounded below on both $\{\rho \le |z| < 1\}$ and the compact disk $\{|z| \le \rho\}$. Then $\log|V|$ is a bounded harmonic function with radial limit $0$ a.e., hence $\log|V| \equiv 0$, so $V$ is a unimodular constant and $U = cF$ is finite Blaschke, contradiction. Thus there exists $\lambda_n \in \mathbb{D}$ with $r_n := |\lambda_n| \to 1$ ($r_n > 0$ eventually) and $U(\lambda_n) \to 0$.
  4. *Perturbation estimate:* For $0 < r < 1$, let $b_r(z) = (r - z)/(1 - rz)$, $p_r = (1+b_r)/2$, $d_r = (1 - p_r)^2/2 = (1 - b_r)^2/8$, $e_r = (1-r)/2$. By the parallelogram law, $|p_r|^2 + |1-p_r|^2 = (1 + |b_r|^2)/2 \le 1$, hence
     $$|p_r| + |d_r| \le |p_r| + \frac{1 - |p_r|^2}{2} = 1 - \frac{(1 - |p_r|)^2}{2} \le 1.$$
     Also $p_r(0) + e_r = (1+r)/2 + (1-r)/2 = 1$, and $\|d_r\|_\infty = 1/2$. Rotating by $e^{-i\arg \lambda_n}$ gives $p_n, d_n$ with $p_n(0) + e_{r_n} = 1$ (so $U(p_n + e_{r_n}) - U \in zUH^\infty$), $\|Q_U U \pm Q_U d_n\| \le \|U(p_n + e_{r_n}) \pm d_n\|_\infty \le 1 + e_{r_n} \to 1$, and $d_n(\lambda_n) = d_{r_n}(r_n) = 1/8$. For a minimum-norm lift $d_n + zUh$ of norm $D_n = \|Q_U d_n\|$, isometry gives $\|h\|_\infty = \|zUh\|_\infty \le D_n + \|d_n\|_\infty \le D_n + 1/2$. Evaluating at $\lambda_n$ yields
     $$\frac{1}{8} = |d_n(\lambda_n)| \le D_n + |\lambda_n| |U(\lambda_n)| \|h\|_\infty \le D_n + |U(\lambda_n)|(D_n + 1/2),$$
     so $\liminf_{n \to \infty} D_n \ge 1/8$.
- **How checked:** Analytic proof above plus numerical checks in verify_all.py (maximum $|p_r(z)| + |d_r(z)| = 1.000000000000000$ across grid; explicit singular inner example $U(z) = \exp(-(1+z)/(1-z))$ at $\lambda_n = 1 - 1/n$ giving $U(\lambda_n) = e^{-(2n-1)} \to 0$ and $D_n$ lower bound $\to 0.125$).

---

### 3. Section 2.2: Interpolation for $(a_j)$ and Sufficiency Lemma — **CORRECT (PROVED)**

- **Claim A (Direct interpolation proof for $a_0 = 0$, $a_j = 1 - 2^{-j}$ for $j \ge 1$):**
  - *Complete proof check:* With $t_j = 2^{-j}$ and $|j - k| = l \ge 1$,
    $$|b_{a_k}(a_j)| = \frac{|t_j - t_k|}{t_j + t_k - t_j t_k} > \frac{|t_j - t_k|}{t_j + t_k} = \frac{1 - 2^{-l}}{1 + 2^{-l}}.$$
    At most two indices $k \ge 1$ lie at distance $l$ from $j$, so $|B_j(a_j)| \ge c := \prod_{l \ge 1} \left(\frac{1-2^{-l}}{1+2^{-l}}\right)^2 > 0$ (deficits are $\frac{4 \cdot 2^{-l}}{(1+2^{-l})^2} \le 4 \cdot 2^{-l}$, summable). The functions $L_j(z) = \frac{B_j(z)}{B_j(a_j)} \frac{1-z}{t_j} \left(\frac{1 - a_j^2}{1 - a_j z}\right)^2 \in H^\infty$ satisfy $L_j(a_k) = \delta_{jk}$ for $j, k \ge 1$. For $z \in \mathbb{D}$ and $s = |1 - z| > 0$:
    - $|1 - a_j z| \ge 1 - a_j |z| > t_j$,
    - $s = |1 - z| = |(1 - a_j z) - t_j z| < |1 - a_j z| + t_j < 2 |1 - a_j z|$,
    - $1 - a_j^2 = t_j(2 - t_j) \le 2 t_j$, hence $|L_j(z)| \le \frac{4}{c} \frac{s t_j}{|1 - a_j z|^2} \le \frac{16}{c} \min(s/t_j, t_j/s)$.
    Splitting $\{j \ge 1\}$ into $t_j \le s$ and $t_j > s$ gives two geometric series of ratio $1/2$, each bounded by $2$, so $\sum_{j \ge 1} |L_j(z)| \le 64/c$ with locally uniform convergence on $\mathbb{D}$ (since $s$ is bounded below on compact subsets). Thus $G = \sum_{j \ge 1} w_j L_j$ interpolates $(w_j)_{j \ge 1}$ with $\|G\|_\infty \le \frac{64}{c}\|w\|_\infty$, and $G + (w_0 - G(0))B/B(0)$ fits $a_0 = 0$ as well (since $B(0) = \prod_{j\ge 1}(1-2^{-j}) > 0$).
  - *Numerical check (verify_all.py):* $c \approx 0.014671073764$, $\min_{1 \le j \le 30} |B_j(a_j)| \approx 0.014671076211 \ge c$, $\max s/|1 - a_j z| \approx 1.3331 \le 2$, and $\sum |L_j(z)| \le 405.63 \le 64/c \approx 4362.33$.
- **Claim B (Lemma):** On any infinite interpolating sequence $(s_j)$ with Blaschke product $P$, uniqueness of a contractive interpolant $f$ and $|f(s_j)| \to 1$ imply strong extremity of $Qf \in H^\infty / PH^\infty$.
  - *Complete proof check:* Note $\|Qf\| = \|f\|_\infty = 1$ automatically because $1 = \lim |f(s_j)| \le \|Qf\| \le \|f\|_\infty \le 1$. By the open mapping theorem applied to $H^\infty / PH^\infty \to \ell^\infty$, $\sup_j |g(s_j)| \le \|Qg\| \le K \sup_j |g(s_j)|$. If $\|f \pm d\|_\infty \le 1$, then $|f|^2 + |d|^2 \le 1$, so $|d|^2/2 \le (1 - |f|^2)/2 \le 1 - |f|$, hence $\|f \pm P d^2/2\|_\infty \le 1$ with identical values on $(s_j)$; uniqueness forces $P d^2 = 0$, so $d \equiv 0$. Now suppose $\|Qf \pm y_n\| \le 1 + \epsilon_n$ ($\epsilon_n \to 0^+$), and lift $Qf \pm y_n$ to $u_n, v_n$ of norms $\le 1 + \epsilon_n$; set $g_n = (u_n + v_n)/2$ (so $g_n(s_j) = f(s_j)$) and $d_n = (u_n - v_n)/2$ (so $Qd_n = y_n$). If $d_n(s_{j_0}) \not\to 0$ for some fixed $j_0$, Montel's theorem yields a subsequence $u_{n_k} \to u$, $v_{n_k} \to v$ locally uniformly with $\|u\|_\infty, \|v\|_\infty \le 1$ and $u(s_{j_0}) \ne v(s_{j_0})$; their midpoint $(u+v)/2$ is a contractive interpolant, hence equals $f$, contradicting the $d \equiv 0$ conclusion above. Thus $d_n(s_j) \to 0$ for every fixed $j$. At every node,
    $$|d_n(s_j)|^2 = \frac{|u_n(s_j)|^2 + |v_n(s_j)|^2}{2} - |f(s_j)|^2 \le (1 + \epsilon_n)^2 - |f(s_j)|^2.$$
    Given $\eta > 0$, choose $N$ so $1 - |f(s_j)|^2 < \eta^2/2$ for $j > N$, then $n$ large enough that $(1+\epsilon_n)^2 - 1 < \eta^2/2$ and $|d_n(s_j)| < \eta$ for all $j \le N$. Then $\sup_j |d_n(s_j)| \le \eta$, so $\|y_n\| \le K \eta \to 0$.

---

### 4. Section 2.3 and Theorem 1: Unique invertible noninner interpolant — **CORRECT (PROVED)**

- **Claim:** In $H^\infty / \theta H^\infty$ ($\theta = zB$, $a_0 = 0$, $a_j = 1 - 2^{-j}$), $QB$ has unique inner minimizer $B$, is extreme, and is not strongly extreme; while for $I = \{\zeta \in \mathbb{T} : \Re\zeta > 0\}$ and
  $$f(z) = \exp\left(-\log(2) \int_{\mathbb{T} \setminus I} \frac{\zeta + z}{\zeta - z} \, dm(\zeta)\right),$$
  $Qf$ is strongly extreme with unique minimizer $f$, which is invertible and noninner.
- **Complete proof check:**
  1. Writing $u(z) = \int_{\mathbb{T}\setminus I} \frac{1-|z|^2}{|\zeta - z|^2} dm(\zeta)$, we have $0 < u(z) < 1$ on $\mathbb{D}$, $u^* = \mathbf{1}_{\mathbb{T}\setminus I}$ a.e. on $\mathbb{T}$, so $1/2 \le |f| \le 1$ on $\mathbb{D}$ (invertible in $H^\infty$), $|f^*| = 1$ a.e. on $I$ and $|f^*| = 1/2$ a.e. on $\mathbb{T}\setminus I$ (noninner). At $a_j > 0$ and $\zeta \in \mathbb{T}\setminus I$ ($\Re\zeta \le 0$), $|\zeta - a_j|^2 = 1 + a_j^2 - 2a_j\Re\zeta \ge 1 + a_j^2 > 1$, so $P_{a_j}(\zeta) \le 1 - a_j^2$, giving $u(a_j) \le \frac{1}{2}(1-a_j^2) \to 0$ and $|f(a_j)| \to 1$. (In closed form on $(-1, 1)$, $u(x) = \frac{1}{2} - \frac{2}{\pi}\arctan x$.)
  2. For any contractive interpolant $g$ of $f$ on $(a_j)_{j\ge 0}$, $h = g/f \in H^\infty$ satisfies $h(a_j) = 1$ ($j \ge 1$), $|h^*| \le 1$ a.e. on $I$, and $|h^*| \le 2$ a.e. on $\mathbb{T}\setminus I$. Since $a_1, \dots, a_N \in (0, 1)$ are distinct, $q_N(z) = \prod_{j=1}^N (1 - a_j z)^{-1}$ is a proper rational function with simple poles at $1/a_j$, hence a linear combination of the Cauchy kernels $(1 - a_j z)^{-1}$. Because $(h-1)q_N \in H^2$ vanishes at $a_1, \dots, a_N$, $\langle (h-1)q_N, q_N \rangle_{H^2} = 0$, which yields
     $$\int_{\mathbb{T}} |h - 1|^2 |q_N|^2 \, dm = \int_{\mathbb{T}} (|h|^2 - 1)|q_N|^2 \, dm.$$
     On $I$, $|h|^2 - 1 \le 0$; on $\mathbb{T}\setminus I$, $|h|^2 - 1 \le 3$ and $|1 - a_j \zeta| \ge \sqrt{1 + a_j^2} > 1$ so $|q_N(\zeta)| \le 1$; hence the integral is at most $3/2 \le 3$.
  3. On $J = \{\zeta \in \mathbb{T} : |1 - \zeta| < 1/4\} \subset I$, for every $j \ge 1$ we have $a_j \ge 1/2$ and $|1 - a_j\zeta| \le (1-a_j) + a_j|1-\zeta| < 1 - \frac{3}{4}a_j \le \frac{5}{8} < \frac{3}{4}$, so $|q_N(\zeta)| \ge (4/3)^N$ on $J$. Therefore $\int_J |h-1|^2 dm \le 3(3/4)^{2N} \to 0$, so $h = 1$ a.e. on $J$. Since $m(J) > 0$, Jensen's inequality (after factoring out any zero at $0$) forces $h \equiv 1$, i.e. $g = f$.
  4. Applying Section 2.1 to $U = B$, Section 2.2 (interpolation and Lemma), and Section 2.3 completes Theorem 1.
- **How checked:** Analytic verification above plus numerical checks in verify_all.py (Poisson integral against $u(x) = \frac{1}{2} - \frac{2}{\pi}\arctan x$, all boundary modulus estimates, and $H^2$ orthogonality verified to relative error $7.86 \times 10^{-16}$).

---

### 5. Section 3: Theorem 2 (Thin interpolating sequences) — **CORRECT (PROVED)**

- **Claim:** Let $P$ be a Blaschke product with infinitely many simple zeros $(s_j)$ forming a thin interpolating sequence ($\beta_j = |(P/b_{s_j})(s_j)| \to 1$). A unit coset modulo $PH^\infty$ with contractive lift $f$ is strongly extreme iff the contractive interpolant is unique and $|f(s_j)| \to 1$.
- **Complete proof check:**
  1. *Sufficiency:* Immediate from the Section 2.2 Lemma.
  2. *Necessity of uniqueness:* If $f_1 \ne f_2$ are contractive lifts, $g = (f_1+f_2)/2$ and $d = (f_1-f_2)/2 \not\equiv 0$ satisfy $|d|^2/2 \le 1 - |g|$. Dividing $d^2/2$ by $b_{s_1}^k$ where $k \ge 0$ is its order of vanishing at $s_1$ gives $h \in H^\infty$ with $|h^*| = |d^*|^2/2$ a.e. and $h(s_1) \ne 0$. Then $\|g \pm h\|_\infty \le 1$ and $Qh \ne 0$, contradicting extremity.
  3. *Necessity of $|f(s_j)| \to 1$:* Since $(s_j)$ is infinite, $0 < \beta_j < 1$ for all $j$. If $|f(s_j)| \not\to 1$, pass to a subsequence with $|c_j| = |f(s_j)| \le 1 - \gamma$ ($\gamma \in (0, 1]$). Choose unimodular $\omega_j$ so $W_j = \omega_j P/b_{s_j}$ satisfies $W_j(s_j) = \beta_j$. Since $|W_j| < 1$ on $\mathbb{D}$, $\Re(1 - W_j) > 0$ on $\mathbb{D}$. For late $j$ ($\beta_j > 1 - e^{-1}$), $L = \log(1/(1-\beta_j)) > 1$, $\alpha = L^{-1/2} \to 0^+$, and $p = \exp(\alpha \log(1 - W_j)) \in H^\infty$ (principal branch) satisfies $p(s_k) = 1$ for $k \ne j$ and $p(s_j) = e^{-\sqrt{L}} \to 0$. Writing $p = \rho e^{i\varphi}$ with $0 < \rho < 2^\alpha$ and $|\varphi| < \pi\alpha/2$:
     $$|p| + |1 - p| \le \rho + |1 - \rho| + \rho|1 - e^{i\varphi}| \le 1 + 2(2^\alpha - 1) + 2^\alpha \frac{\pi \alpha}{2} = 1 + o(1).$$
     Since $|c_j \pm \gamma/2| \le 1 - \gamma/2 < 1$ and $|f| \le 1$, the functions $F_\pm = pf + (1-p)(c_j \pm \gamma/2)$ satisfy $\|F_\pm\|_\infty \le 1 + o(1)$, have midpoint $pf + (1-p)c_j$ agreeing with $f$ at every $s_k$, and half-difference $(1-p)\gamma/2$ whose value at $s_j$ is $(1 - e^{-\sqrt{L}})\gamma/2 \to \gamma/2 > 0$, contradicting strong extremity.
  4. *Explicit thin example ($s_j = 1 - 2^{-j^2}$, $j \ge 1$):* Subsequence of $(a_n)$, hence interpolating. With $u_j = 1 - s_j = 2^{-j^2}$, for $u_j < u_k$ one has $1 - |b_{s_k}(s_j)| = \frac{u_j(2-u_k)}{u_k + u_j(1-u_k)} \le 2 u_j/u_k$, and symmetrically $1 - |b_{s_k}(s_j)| \le 2\min(u_j/u_k, u_k/u_j)$ for all $k \ne j$. Since $u_{m+1}/u_m = 2^{-(2m+1)} \le 1/2$, geometric summation on both sides gives $1 - \beta_j \le \sum_{k \ne j} (1 - |b_{s_k}(s_j)|) \le 4(u_j/u_{j-1} + u_{j+1}/u_j) \to 0$. Adjoining $0$ multiplies late $\beta_j$ by $s_j \to 1$.
- **How checked:** Analytic proof above plus numerical verification of $s_j = 1 - 2^{-j^2}$ ($j = 2, \dots, 10$) and the $|p| + |1-p|$ bound in verify_all.py.

---

### 6. Section 4: Theorem 3 (Predual criterion for all proper weak-star closed subspaces) — **CORRECT (PROVED)**

- **Claim:** For any proper weak-star closed $E \subsetneq H^\infty$ and $f$ with $\|f\|_\infty = \|Qf\| = 1$, $Qf$ is strongly extreme iff $\forall \eta > 0\,\exists C < \infty\,\forall w \in A$ with $\|w\|_1 \le 1$, $\exists u, v \in A$ with $(u-v)/2 - w \in H^1_0$, $(\|u\|_1 + \|v\|_1)/2 \le C$, and $(D_f(u) + D_f(v))/2 < \eta$, where $A = {}^\perp E \subset L^1$ and $D_f(u) = \int_{\mathbb{T}} (|u| - \Re(fu))\,dm$.
- **Complete proof check:**
  1. *Isometric duality:* Since $H^1_0 = {}^\perp H^\infty \subset A$, $Y = A/H^1_0$ is a closed subspace of $Z = L^1/H^1_0$ with $Y = {}^\perp E \subset Z$ and $Y^\perp = E$ in $Z^* = H^\infty$ (by weak-star closedness of $E$). By Hahn–Banach extension, $X = H^\infty / E \cong Y^*$ isometrically; every representative $u \in L^1$ of a coset in $Y = A/H^1_0$ automatically belongs to $A + H^1_0 = A$.
  2. *Minimax identity:* For $r > 1$ and $\psi \in Y$,
     $$S_r(\psi) := \sup_{\|x \pm y\| \le r} \Re y(\psi) = \inf_{\phi \in Y} \left(rM - \Re x(\phi)\right), \qquad M = \tfrac{1}{2}(\|\phi+\psi\|_Y + \|\phi-\psi\|_Y).$$
     - *Upper bound:* Averaging $\Re((x\pm y)(\phi\pm\psi)) \le r\|\phi\pm\psi\|_Y$ gives $\Re x(\phi) + \Re y(\psi) \le rM$.
     - *Lower bound:* Let $K = \{((a+b)/2, \Re[(a-b)(\psi)/2]) : \|a\|, \|b\| \le r\} \subset X_{w^*} \times \mathbb{R}$. By Banach–Alaoglu and Tychonoff, $B_r \times B_r$ is weak-star compact and convex, so its continuous $\mathbb{R}$-linear image $K$ is compact and convex in the locally convex Hausdorff real TVS $X_{w^*} \times \mathbb{R}$. For $t > S_r(\psi)$, $(x, t) \notin K$, so Hahn–Banach strict separation yields $(\phi, c) \in Y \times \mathbb{R}$ with $\sup_{(z, s) \in K} (\Re z(\phi) + cs) < \Re x(\phi) + ct$. Because $(x, 0) \in K$ (taking $a = b = x$, $\|x\| = 1 < r$) and $t > S_r(\psi) \ge 0$, we have $\Re x(\phi) < \Re x(\phi) + ct$, forcing $c > 0$; normalize $c = 1$. Writing $\Re\frac{a+b}{2}(\phi) + \Re\frac{a-b}{2}(\psi) = \frac{1}{2}\Re a(\phi+\psi) + \frac{1}{2}\Re b(\phi-\psi)$ and maximizing independently over $\|a\|, \|b\| \le r$ yields $rM < \Re x(\phi) + t$. Letting $t \downarrow S_r(\psi)$ proves equality.
  3. *Forward direction:* Given $\eta > 0$, strong extremity provides $\delta > 0$ such that $\|x \pm y\| < 1 + \delta \implies \|y\| < \eta/4$; set $r = 1 + \delta/2 > 1$. For any $w \in A$ with $\|w\|_1 \le 1$, $\psi = [w]$ has $\|\psi\|_Y \le 1$, so $S_r(\psi) \le \eta/4 < \eta/2$. Pick $\phi \in Y$ with $rM - \Re x(\phi) < \eta/2$. Since $\|\phi\|_Y \le M$ and $\|x\| = 1$, $(r-1)M \le rM - \Re x(\phi) < \eta/2$, so $M < \eta/(2(r-1))$. Choose representatives $u, v \in A$ of $\phi + \psi, \phi - \psi$ with $(\|u\|_1 + \|v\|_1)/2 < M + \eta/2 < C := \eta/(2(r-1)) + \eta/2$. Then $[(u-v)/2] = \psi = [w]$ and
     $$\frac{D_f(u) + D_f(v)}{2} = \frac{\|u\|_1 + \|v\|_1}{2} - \Re x(\phi) < M + \frac{\eta}{2} - \Re x(\phi) \le rM - \Re x(\phi) + \frac{\eta}{2} < \eta.$$
  4. *Converse:* If $\|x \pm y\| \le 1 + \delta$, every $\psi \in Y$ with $\|\psi\|_Y < 1$ has a representative $w \in A$ with $\|w\|_1 \le 1$. Averaging $\Re((x+y)([u])) \le (1+\delta)\|u\|_1$ and $\Re((x-y)([v])) \le (1+\delta)\|v\|_1$ gives
     $$\Re y(\psi) = \Re y([w]) \le \frac{D_f(u) + D_f(v)}{2} + \delta\frac{\|u\|_1 + \|v\|_1}{2} < \eta + \delta C.$$
     Because $\{\psi \in Y : \|\psi\|_Y < 1\}$ is rotationally invariant, $\|y\| = \sup_{\|\psi\|_Y < 1} \Re y(\psi) \le \eta + \delta C$. Given $\varepsilon > 0$, choosing $\eta = \varepsilon/3$ and then $\delta = \varepsilon/(3(C+1))$ yields $\|y\| < \varepsilon$.
- **How checked:** Analytic proof above, explicit boundary check for $E = \{0\}$ (inner $f$ satisfies the criterion with $u, v = \bar{f}(R|w| \pm fw)$), and numerical verification of the minimax identity in verify_all.py on $\ell^\infty_2$ and $\ell^2_2$ (exact match to 6+ digits).

---

### 7. Section 5: Exact finite checks, Pick/Schwarz proof, and proved controls — **CORRECT (PROVED & COMPUTED)**

- **Claim A (Pick matrix–Schwarz reduction equivalence, paper.md) — PROVED:**
  - Scaling by $R'$ and checking diagonal entries first rules out $|w_i| > 1$ (negative diagonal) and handles $|w_i| = 1$ (zero diagonal forces the entire row to vanish, matching constant data). Otherwise all $|w_i| < 1$, so $1 - v w_i > 0$ and $1 - t s_i > 0$, making the diagonal congruence from $1 - b_t(s) b_t(z) = \frac{(1-t^2)(1-sz)}{(1-ts)(1-tz)}$ well-defined and invertible. Subtracting the first row/column of ones yields the lower block $\tilde{s}_i \tilde{s}_j \frac{1 - (\tilde{w}_i/\tilde{s}_i)(\tilde{w}_j/\tilde{s}_j)}{1 - \tilde{s}_i \tilde{s}_j}$, congruent via $\mathrm{diag}(\tilde{s}_i)$ to the reduced Pick matrix.
- **Claim B (Proved controls, paper.md) — PROVED:**
  - At bound $1$, both signs cannot pass together by extremity of $Q_{B_m} B_m$ (Section 2.1) and $d_r(a_m) = 1/8 \ne 0$.
  - For $+1$ at $z = 0$: $B_m(0) = \frac{1}{2}\prod_{j=2}^m (1-2^{-j}) \ge \frac{1}{2}(1 - \sum_{j=2}^m 2^{-j}) > \frac{1}{4} > 2^{-m-1} = R - 1$ for $m \ge 2$.
  - For $-1$: $z B_m h \perp B_m$ and $z B_m h \perp 1$ in $H^2$, so $\|B_m - 1 + zB_m h\|_2^2 \ge \|B_m - 1\|_2^2 = 2 - 2B_m(0) \ge 2 - 2 \cdot \frac{3}{8} = \frac{5}{4}$. For $m \ge 3$, $R^2 \le (17/16)^2 = 289/256 < 5/4$. For $m = 2$, $R = 9/8$ and the normalized values at $0, 1/2$ are $-5/9, -8/9$, whose pseudohyperbolic distance is $\frac{3/9}{1 - 40/81} = 27/41 > 1/2$, violating Schwarz–Pick.
- **Claim C (Exact rational computations for $2 \le m \le 18$) — COMPUTED:**
  - Verified all checksums in SHA256SUMS (`OK` for all 7 files).
  - Reproduced programs/minors.py and programs/disks.py into minors_recheck.txt and disks_recheck.txt, matching output/minors.txt and output/disks.txt byte for byte.
  - Audited both programs for edge-case bugs: Bareiss elimination in `minors.py` preserves leading-minor signs under positive diagonal congruence and positive row scaling, and safely aborts on zero leading minors; `disks.py` preserves $|w| > 1$ even through projective infinity (`den == 0`) with `b >= 0` always.
  - Independently computed the Pick matrix feasibility from the definitions for $m = 1, \dots, 20$ in verify_all.py using three independent exact rational methods (symmetric pivoted $LDL^T$ on the unscaled Pick matrix, forward Schur reduction, and reverse Schur reduction):
    - Every method agrees on all $m \in [1, 20]$: $d_r(r) = 1/8$, `allowed` $= \text{YY}$, `const` $= \text{NN}$, and `unit` $= \text{NY}$ ($m=1$), $\text{YN}$ ($m=2$), $\text{NY}$ ($m=3$), $\text{NN}$ ($4 \le m \le 20$), with no singular PSD matrices encountered for $2 \le m \le 18$.

---

### 8. Unresolved question noted in Section 6 — **OPEN**

- As explicitly noted in paper.md, the necessity of the tail condition $|f(s_j)| \to 1$ for strong extremity on arbitrary (non-thin) infinite interpolating sequences is left open.

---

## What Failed

- **In the reviewed paper and release artifacts:** Nothing failed. No mathematical error, missing case, quantifier mistake, boundary failure, source discrepancy, or computational discrepancy was found.
- **In our own verification harness (resolved during testing):** Two numerical-precision artifacts occurred in initial runs of verify_all.py and were fixed: (i) float64 underflow in $1 - (1 - 2^{-64})$ for $s_8 = 1 - 2^{-64}$ (fixed by computing $|b_{s_k}(s_j)|$ directly in terms of $u_j = 2^{-j^2}$); (ii) coarse angular sampling missing the sharp cusp $(0, \sqrt{r^2-1})$ of the $\ell^2_2$ lens (fixed by sampling the exact arc range and including the cusps).

---

## What I Did Not Check

1. **PDF pagination of Dyakonov [1] and Garnett [2, p. 145]:** I read the official arXiv HTML version of `arXiv:2603.29103v1` (arxiv_2603_29103v1.html, source_text.txt) and verified Theorem 1.3, Section 1 paragraph 17, and Section 5, but did not download the PDF to verify that the conjecture falls specifically on page 5, nor did I inspect Garnett [2, p. 145] directly.
2. **External web/archive search log in Section 6:** I did not audit the third-party search targets cited in Section 6 (Emergent Mind, TrureTuring, Conjecture Lab, Luminary Research Archive, Left to Solve, OEIS).
3. **Executing run_checks.sh in place:** Because the release folder is read-only and `run_checks.sh` creates a temporary directory (`mktemp -d ./recheck.XXXXXXXX`) inside it, I instead read `run_checks.sh` and performed all of its checks read-only (`shasum -a 256 -c SHA256SUMS`, running `minors.py` and `disks.py`, and diffing outputs written to my working folder).
4. **Formal proof-assistant verification:** All analytic proofs were verified by hand and cross-checked numerically, not formalized in a theorem prover.
