# Referee report on *Subexponential selection loss for midpoint fast Leja points*, version 1

> *Editorial note (2026-12-29, added on publication).* Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote this report on an earlier draft of [AMR-2026-362](../papers/midpoint-fast-leja/paper.md), version 1. A separate OpenAI Codex (model gpt-6.2-sol) session, the same kind of system as the author, checked the sources and overlap with earlier work and reviewed the repairs. The original run log identifies Google Gemini as referee. This batch uses the same filename pattern for both systems. See the reviewer column in the review index. The overlap reviewer verified both repairs to the mixed energy estimate and the selection loss argument and checked the minimum enclosure through 512. The full revision and publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: \`093ae4c2195aaf1b826306ecd5dddc87cd01d53fbddf7da54d05a83b7156b924\`.

GAP

## Results

- **Main Theorem (Sections 1–5 of paper.md) — PROVED (after repairing two local proof gaps).** For midpoint fast Leja points on $[0,1]$, uniformly over all tie-breaking histories, as $n \to \infty$:
  $$D_n = O\!\left(\sqrt{\frac{\log\log n}{\log n}}\right), \qquad 0 \le \frac{1}{n}\log\frac{1}{R_n} \le \max_{G \in \mathcal G_n}\frac{s_G}{n}\sum_{y\in X_n}\frac{1}{|m_G - y|} = O\!\left(\frac{(\log\log n)^{3/2}}{\sqrt{\log n}}\right),$$
  so the physical mesh obeys the same bound, $R_n^{1/n} \to 1$, Property $(\star)$ of Ma‘u [1, §3] holds, the empirical measures $\mu_n$ converge weakly to the arcsine law $\rho$, and Lagrange interpolation at $X_n$ converges uniformly on $[0,1]$ for every function analytic in a neighborhood of $[0,1]$. The paper's proof as written has two genuine local **GAP**s (in Section 2 for the second bound of (2), and in Section 5 for the intermediate claim $W_N = O(T)$). Both are repaired completely below without changing the main architecture or conclusion.
- **Exact Finite Verification for $2 \le n \le 512$ (Section 6, prefix.py) — COMPUTED.** Independently verified from the definitions in verify_exact.py using exact integer derivative-bracketed quadratic concavity and tangent bisection (a different certification method from prefix.py). Across all tie histories for $2 \le n \le 512$, the tie stages are exactly $\{3,5,7,11,13,15,23,25,27,45,47,49\}$ (each with a symmetric node set and two reflected winners), all $130{,}816$ gaps satisfy $R_n > 0.8154$ for $n \neq 9$, and $R_9 \in (0.815380060, 0.815380061) \subset (0.8153800, 0.8153801)$, with $t_{512} = 249/512$.
- **Floating-Point Exploration for $2 \le n \le 15000$ (Section 6, explore.c) — COMPUTED (uncertified floating-point).** Independently re-implemented in check_explore.c: along the leftmost floating-point path, $R_9 \approx 0.815380060902$, no near-ties within $10^{-9}$ occur for $50 \le n \le 15000$ (minimum log-score gap between 1st and 2nd place is $1.161 \times 10^{-6}$ at $n = 9247$), and all sampled $R_n$ ($n \neq 9$) stay above $0.8214$.
- **Uniform $\tau$-Leja Conjecture ($\inf_n R_n > 1/2$) — OPEN.** Correctly left open by the paper.

---

## Claim-by-Claim Audit

### 1. Definitions, Statement, and Source Alignment (paper.md)
- **Verdict: CORRECT** (PROVED/OPEN as stated).
- **Check:** Checked definitions against Ma‘u (arXiv:2405.05436) and Białas-Cież–Calvi via web search excerpts. The paper explicitly notes its restriction to the midpoint candidate rule (including the first split) whereas [1, pp. 1–2] allows other candidate rules. Property $(\star)$ in [1, §3] is $\lim_{n\to\infty}\max_{1\le j\le n-1} s_n(j)/H_n(j) = 0$ with $s_n(j) = |m_{nj}-\zeta_{nj}|$ and $H_n(j)^{-1} = \frac1n\sum_{k=1}^n |m_{nj}-\zeta_{nk}|^{-1}$, which matches $\max_{G\in\mathcal G_n}\frac{s_G}{n}\sum_{y\in X_n}|m_G-y|^{-1}$ for midpoint candidates. "Good for polynomial interpolation" in [1, Theorem 4.3] is uniform convergence of Lagrange interpolants for all functions analytic in a neighborhood of the interval, matching the theorem statement. The physical-to-angular mesh bound holds since $x'(\theta) = \frac12\sin\theta \le \frac12$.

### 2. Kernel Fourier Identity, Growing Set $K_k$, Crude Energy Bounds, and Equilibrium Inequality (1) (paper.md)
- **Verdict: CORRECT** (PROVED).
- **Check:** Verified analytically line by line:
  - Differentiating $f(v) = \int_0^\infty e^{-rt}(1-\cos(tv))\frac{dt}{t}$ gives $f'(v) = \frac{v}{v^2+r^2} = L_r'(v)$ with $f(0) = 0 = L_r(0)-\log r$; Fubini applies by $|1-\cos(tv)| \le \min(2, \frac12 t^2 v^2)$, giving $\|\eta\|_r^2 = -I_r(\eta) \ge 0$ and Cauchy–Schwarz for signed measures of mass zero.
  - Because every gap is dyadic and $\delta = 2^{-\lceil(\log_2 N)/4\rceil}$ is dyadic, any gap of length $\le \delta$ descends from a dyadic ancestor of length $\delta$ whose closure remains fully covered by gaps of length $\le \delta$; thus $K_k$ is nondecreasing, every component has length $\ge \delta$, and nodes outside $K_k$ are endpoints of gaps of length $> \delta$ (at most $1/(2\delta)$ such gaps, hence at most $1/\delta \le 2/\delta$ outside nodes; nonemptiness holds for $k \ge k_0 \ge \sqrt{N} > 4N^{1/4}$).
  - For $x \in G = (a,b)$ and $y \in X_j$, WLOG $y \le a$, we have $2(m_G - y) = 2(a-y) + (b-a) \ge (a-y) + (b-a) = b-y > x-y$, so $|m_G-y| \ge \frac12|x-y|$. Integrating $\log|x-y| - \log 2$ over $x \in [0,1]$ gives $B_j \ge -1 - 2\log 2$, $P_k \ge -C$, $I_r(\mu_k) \ge P_k + k^{-1}\log r$, and restricting $\mu_k$ to $K_k$ removes pair mass $O(1/(k\delta))$ with $L_r \le \log 2$, yielding $A_k \ge -C$ after renormalization for large $N$.
  - First variation $(1-t)\nu + t\delta_x$ gives $U_{\nu,r} \le A$ on $K_k$ with equality on $\mathop{\mathrm{supp}}\nolimits\nu$, and evaluating at a support point in $J$ gives $\nu(J)\log(1/(d+r)) \le C$ for $d \le 1/4$.
  - For (1), $|L_r'(v)| \le \frac{1}{2r}$ everywhere (so moving $2r$ changes $L_r$ by at most $1 \le 2$) and $|L_r'(v)| \le \frac{2}{\sqrt{r}}$ for $|v| \ge \sqrt{r}-2r$, combined with $\nu([x_0-\sqrt{r}, x_0+\sqrt{r}]) = O(\epsilon)$ and $L_r''(v) = \frac{r^2-v^2}{(v^2+r^2)^2} \le 0$ for $|v| \ge r$, proves $U_{\nu,r}(x) \ge A - C\epsilon$ for all $x \in \mathbb R$.

### 3. Inequalities (2): $B_k \ge A_k - C\epsilon$ and $\|\mu_k - \nu_k\|_r^2 \le Q_k + C\epsilon$ (paper.md)
- **Verdict: GAP** (inequalities are **PROVED** after repair; written justification of the second bound cites the wrong inequality).
- **First bound ($B_k \ge A_k - C\epsilon$): CORRECT.** Verified all three regimes ($|x-y| \ge \sqrt{\delta}$, $2s < |x-y| < \sqrt{\delta}$, $|x-y| \le 2s$) with $s = N^{-1} < \delta$, using $\inf_{y'\in\mathbb R}\int_0^1 \log|u-y'|\,du = -1-\log 2$, $L_r(x-y) \le \frac12\log(4s^2+r^2) < \log(3s)$, local mass $O(\epsilon)$ on $[y-\sqrt{\delta}, y+\sqrt{\delta}]$, and (1) for all $y \in X_k$.
- **Second bound ($\|\mu_k - \nu_k\|_r^2 \le Q_k + C\epsilon$): GAP.**
  - **Exact flaw in paper.md:** The paper states: *"The second bound follows by expansion from (1) and the diagonal estimate above."* Expanding $\|\mu_k - \nu_k\|_r^2 = -I_r(\mu_k - \nu_k)$ yields
    $$\|\mu_k - \nu_k\|_r^2 = -I_r(\mu_k) + 2 I_r(\mu_k, \nu_k) - I_r(\nu_k) \le -P_k - k^{-1}\log r + 2\int U_{\nu_k, r}\,d\mu_k - A_k.$$
    To deduce $Q_k + C\epsilon = A_k - P_k + C\epsilon$, one needs an **upper** bound $\int U_{\nu_k, r}\,d\mu_k \le A_k + C\epsilon$. Equation (1) is the **lower** bound $U_{\nu_k, r}(x) \ge A_k - C\epsilon$, which points in the **opposite direction**.
  - **Counterexample showing $U_{\nu,r} \le A + C\epsilon$ fails outside $K_k$:** Take $K = [0, 1/4] \cup [3/4, 1]$. For the unsmoothed logarithmic potential ($r=0$), the logarithmic capacity of $K$ is $\frac{\sqrt{3}}{8}$, so the equilibrium energy is $A = \log(\sqrt{3}/8) \approx -1.5301$, whereas at $x = 1/2 \notin K$ every $y \in K$ satisfies $|1/2 - y| \ge 1/4$, giving $U_\nu(1/2) \ge -\log 4 \approx -1.3863 > A$. In stress_test.py with $r = 10^{-4}$ on a 200-point discretization of $K$, $A \approx -1.53965$ while $U_{\nu,r}(1/2) \approx -0.98010$, exceeding $A$ by $+0.5596$. (Indeed, Section 4's inequality (5) itself shows $U_{\nu,r} > A$ on large gaps outside $K_k$.)
  - **Exact missing step (complete proof):** Use the variational upper bound $U_{\nu_k, r}(x) \le A_k$ on $K_k$, the kernel bound $U_{\nu_k, r}(x) \le \log 2$ on $[0,1]$, the lower bound $A_k \ge -C_0$, and the outside-node bound $\mu_k([0,1]\setminus K_k) \le \frac{2}{k\delta}$ (all proved earlier in §2):
    $$\int U_{\nu_k, r}\,d\mu_k = \int_{K_k} U_{\nu_k, r}\,d\mu_k + \int_{[0,1]\setminus K_k} U_{\nu_k, r}\,d\mu_k \le A_k\mu_k(K_k) + (\log 2)\mu_k([0,1]\setminus K_k) = A_k + (\log 2 - A_k)\mu_k([0,1]\setminus K_k) \le A_k + \frac{2(\log 2 + C_0)}{k\delta}.$$
    Since $k \ge k_0 \ge \sqrt{N}$ and $\delta > \frac12 N^{-1/4}$, we have $\frac{1}{k\delta} \le 2 N^{-1/4} \ll \epsilon$ and $-k^{-1}\log r = \frac{10\log N}{k} \le \frac{10\log N}{\sqrt{N}} \ll \epsilon$ for large $N$. Substituting into the expansion gives
    $$\|\mu_k - \nu_k\|_r^2 \le -P_k - A_k + 2A_k + C\epsilon = Q_k + C\epsilon.$$

### 4. Telescoping Stage (3) and Arcsine Comparison (4) (paper.md)
- **Verdict: CORRECT** (PROVED).
- **Check:** Verified $(k+1)^2 Q_{k+1} = k^2 Q_k + (k+1)^2(A_{k+1}-A_k) + A_k - 2k(B_k-A_k)$ algebraically from $(k+1)^2 P_{k+1} = k^2 P_k + 2k B_k$. Dividing by $(k+1)^2$, rearranging, shifting $Q_k$ and $B_k - A_k$ up by $C_1\epsilon$ using (2) (valid once the gap in (2) is repaired), and using $-C \le A_k \le \log 2$, $-C \le P_k \le 0$, and $\sum_{k=k_0}^{N-1} 1/k \asymp \log N$ produces $k \in [k_0, N-1]$ satisfying (3). Verified $U_\rho(z) = -\log 4 + \log|w|$ via $\frac{(w-e^{i\theta})(w-e^{-i\theta})}{4w} = z - \frac{1+\cos\theta}{2}$, shell estimates giving $0 \le U_{\rho,r}(x) - a \le C\sqrt{r}$ on $[0,1]$, and $I_r(\nu-\rho) \le 0 \implies A \le 2I_r(\nu,\rho) - I_r(\rho) \le a + 2C\sqrt{r}$.

### 5. Angular Gap Bound (Section 4, Inequality (5) and $D_N$ Bound) (paper.md)
- **Verdict: CORRECT** (PROVED).
- **Check:** Verified every step, including boundary gaps $l=0$ or $b=1$:
  - On $\partial\{z : \mathop{\mathrm{dist}}\nolimits(z,[0,1]) > r\}$, $U_\nu \ge A - C\epsilon$ (horizontal edges equal $U_{\nu,r}(x)$; semicircular caps satisfy $|z-y| \ge |ir-y|$ or $|(1+ir)-y|$ for $y \in [0,1]$) and $U_\rho \le a + C\sqrt{r}$ (triangle inequality $|z-y| \le |x-y|+r$ and outer shell loss $O(2^{-j})$ with mass $O(2^{j/2}\sqrt{r})$, still summable). Note that applying the minimum principle to $U_\nu - U_\rho$ on the unbounded domain uses $A - a - C\epsilon - C\sqrt{r} \le 0 = \lim_{|z|\to\infty}(U_\nu - U_\rho)$, which holds because $A \le a + C\sqrt{r}$ was established at the end of §3.
  - Verified $\cosh(\log|w|) = |z| + |1-z|$ from $z = \frac{1}{4}(R^{1/2}e^{i\phi/2} + R^{-1/2}e^{-i\phi/2})^2$ and $1-z = -\frac{1}{4}(R^{1/2}e^{i\phi/2} - R^{-1/2}e^{-i\phi/2})^2$; verified $|z|+|1-z|-1 \ge \frac{g^2}{768}(\frac{1}{l+g}+\frac{1}{1-b+g})$ on $|\mathop{\mathrm{Im}}\nolimits z| \ge g/16$ (even when $l=0$ or $b=1$), and $d = \int_l^b \frac{du}{\sqrt{u(1-u)}} \le 2\sqrt{2} g((l+g)^{-1/2}+(1-b+g)^{-1/2})$.
  - Verified circle average of radius $g/8$ about $x \in [l+g/4, b-g/4]$ (harmonic on $\overline{D(x,g/8)}$ since $G \cap \mathop{\mathrm{supp}}\nolimits\nu = \emptyset$), yielding (5).
  - Verified uniform measure $\sigma$ on the middle half: Jensen's inequality gives $B_k \ge I_r(\mu_k,\sigma) - 8r^2/g^2$; exact integration gives $\int_0^1\int_0^1\log|s-t|\,ds\,dt = -3/2$ so $I_r(\sigma) \ge \log(g/2)-3/2$ and $\|\sigma-\nu\|_r^2 \le C + \log(1/g)$; note $I_r(\mu_k-\nu,\nu) \ge -C\epsilon$ here uses (1) in the *correct* direction. Combining with (3) gives $d \le C\sqrt{\epsilon\log(e/g)}$ for $g > \epsilon$, while $g \le \epsilon$ (which includes all $g \le \delta$) gives $d = \pi\rho(G) \le C\sqrt{\epsilon}$. Refinement monotonicity $D_N \le D_k$ yields $D_N = O(\sqrt{(\log\log N)/\log N})$ uniformly in ties.

### 6. Section 5 Estimates (6), Inductive Bound on $E_k$, and Deduction of Selection Loss (paper.md)
- **Verdict: GAP** (estimates (6), inductive bound on $E_k$, and final Theorem bound on $W_N$ and $R_N$ are **PROVED** after repair; intermediate claim $W_N = O(T)$ does not follow).
- **Estimates (6) and inductive bound $E_k \le C'(T^2 + k_0/k + (\log N)/k_0)$: CORRECT.**
  - Verified $L_{2u}(v)-L_u(v) = \int_0^\infty (e^{-ut}-e^{-2ut})\cos(tv)\frac{dt}{t}$, bounded by $\log 2$ and $\frac{3u^2}{2v^2}$, $\ge \frac12\log(5/2)$ on $[-u,u]$, and for $u \ge r$ the Cauchy–Schwarz multiplier $\int_0^\infty (e^{-ut}-e^{-2ut})^2 e^{rt}\frac{dt}{t} \le \int_0^\infty (e^{-s}-e^{-2s})^2 e^s\frac{ds}{s} = \log(4/3) < \infty$.
  - Verified $\rho([m-u,m+u]) \asymp u/\sqrt{(m+u)(1-m+u)}$ for $m\in[0,1]$, $u\in(0,1]$, enlargement factor $\le C2^j$ (including when $2^j u > 1$), trigonometric lower bound $|x(\theta)-x(\phi)| \ge \frac{1}{2\pi^2} q(\sin\theta+q)$, radius lower bound $\frac12 D^2 \ge \frac{\pi^2}{2(k_0-1)^2} \gg r$, and dyadic summation yielding $W_k \le C(T + \sqrt{E_k})$.
  - Verified tangent upper bound $a \le B_k + W_k\sum_G b_G$, density log-derivative bound $|(\log\rho')'(v)| \le \pi^2/u_G^2$ on gaps with $\inf_G u > 2D$ (including gaps straddling $\pi/2$), yielding $\sum_G b_G \le CT$ and $B_k \ge a - CT W_k$.
  - Verified $k^2 E_k \le C(k^2 T^2 + k_0^2 + k\log N) + \frac12\sum_{j=k_0}^{k-1} j E_j$ and the induction for $E_k \le C'(T^2 + k_0/k + (\log N)/k_0)$ with $C' = 2C$ (sum contributions strictly $< \frac14, \frac12, \frac14$ of the three terms, base case $k=k_0$ holds since $C = \frac12 C'$).
- **Intermediate claim "$W_N = O(T)$" (paper.md): GAP.**
  - **Exact flaw:** In §5, $D := D_{k_0}$ and $T := D\log(e\pi/D)$. Setting $k = N$ in $E_k \le C'(T^2 + k_0/k + (\log N)/k_0)$ with $k_0 = \lceil\sqrt{N}\rceil$ gives
    $$\sqrt{E_N} \le C''\left(T + \sqrt{\frac{k_0}{N}} + \sqrt{\frac{\log N}{k_0}}\right) \asymp T + N^{-1/4}\sqrt{\log N}.$$
    Section 4 only gives an **upper** bound on $D_{k_0}$, not a lower bound; the only lower bound on $D_{k_0}$ is $\pi/(k_0 - 1) \asymp N^{-1/2}$, allowing $T = O(N^{-1/2}\log N) \ll N^{-1/4}\sqrt{\log N}$. Therefore $E_N \le C'(T^2 + k_0/N + (\log N)/k_0)$ and (6) do **not** yield $W_N = O(T)$.
  - **Concrete numerical counterexample to the domination $T \gtrsim \sqrt{(\log N)/k_0}$:** For actual midpoint fast Leja points (stress_test.py and check_explore.c), $D_{k_0} \approx 5.6/k_0 \asymp N^{-1/2}$:
    - $N = 1000$ ($k_0 = 32$): $D_{32} = 0.17701$, $T = 0.68613$, $\sqrt{(\log N)/k_0} = 0.46462$, ratio $T/\sqrt{(\log N)/k_0} = 1.477$;
    - $N = 4000$ ($k_0 = 64$): $D_{64} = 0.08842$, $T = 0.40410$, $\sqrt{(\log N)/k_0} = 0.35999$, ratio $= 1.123$;
    - $N = 10000$ ($k_0 = 100$): $D_{100} = 0.048604$, $T = 0.251222 < 0.303485 = \sqrt{(\log N)/k_0}$, ratio $= 0.828 \to 0$ as $N \to \infty$.
  - **Exact missing step (complete proof of the Theorem's selection-loss bound):** From (6) and $E_N \le C'(T^2 + k_0/N + (\log N)/k_0)$, conclude instead
    $$W_N \le C\left(T + N^{-1/4}\sqrt{\log N}\right).$$
    Since $D = D_{k_0} = O\big(\sqrt{(\log\log N)/\log N}\big)$ by §4 and $d \mapsto d\log(e\pi/d)$ is increasing on $(0, \pi]$, we have $T = O\big((\log\log N)^{3/2}/\sqrt{\log N}\big)$. Because $N^{-1/4}\sqrt{\log N} = o\big((\log\log N)^{3/2}/\sqrt{\log N}\big)$, it follows directly that
    $$W_N = O\!\left(\frac{(\log\log N)^{3/2}}{\sqrt{\log N}}\right),$$
    and $\log\frac{|p_N(x)|}{|p_N(m_G)|} \le \sum_{y\in X_N}\log(1 + \frac{s_G}{|m_G-y|}) \le N W_N$ completes the proof of the Theorem's selection-loss bound and Property $(\star)$.

### 7. Weak Convergence to $\rho$ and Uniform Analytic Interpolation (paper.md)
- **Verdict: CORRECT** (PROVED).
- **Check:** $E_N \le C'(T^2 + k_0/N + (\log N)/k_0) \to 0$ (independent of Gap #2). Fatou's lemma in the Fourier integral forces $\hat\mu(t) = \hat\rho(t)$ a.e. on $(0,\infty)$ for any weak subsequential limit $\mu$, hence on all of $\mathbb R$ by continuity and conjugate symmetry, hence $\mu = \rho$ by moments/Weierstrass. Uniform continuity on $|w|=b>1$ gives $N^{-1}\log|p_N(z)| \to a+\log b$ uniformly; majorizing by $L_s$ and taking $s \downarrow 0$ via (4) gives $\limsup N^{-1}\log\|p_N\|_\infty \le a$; the Hermite residue formula then gives uniform exponential convergence of $L_N f \to f$ on $[0,1]$.

### 8. Exact Computation for $2 \le n \le 512$ (paper.md, prefix.py)
- **Verdict: CORRECT** (COMPUTED).
- **Check:**
  - Verified mathematically: on a subcell $[a,b]$ inside a single gap, $\log|p_n|$ is concave; writing $x_2 = (1-\lambda)x_1 + \lambda x$ for $x \in [x_2, b)$ gives $\lambda \in (\frac13, 1]$, hence $|p_n(x)| \le \max(v, v^3/u^2)$, and by symmetry $|p_n(x)| \le v^3/\min(u,v,w)^2$ on $[a,b]$; homogeneity of `factor * v**3 < (best * 10**7) * low**2` cancels `GRID**(3*n)`. Verified `offset = (m & -m)//2` recovers $(b-a)/4$ because every dyadic gap midpoint has odd numerator at birth. Verified reflection symmetry induction: if every tie stage has symmetric $X_n$ and two reflected winners, every tie history has the exact same sequence of ratios $R_n$.
  - Independently verified from scratch in verify_exact.py (10.5 s) using dynamically scaled exact integer coordinates (reaching $2^{16}$) and exact integer-bracketed logarithmic derivative / quadratic concavity ($\log(|p_n(x)|/|p_n(m)|) \le \min(q, q^2/4)$) / derivative-sign tangent bisection. Confirmed all 12 symmetric tie stages $\{3,5,7,11,13,15,23,25,27,45,47,49\}$, $n=4$ control ($21/4096$ vs $3/128$), $n=9$ node set $\{0,2,4,6,8,12,14,15,16\}/16$, $n=9$ witness at $38258/10^6$ ($10^7 \cdot 3153150 \cdot 10^{54} < 8153801 \prod_j |16\cdot 38258 - 10^6 j|$), tight certified bracket $0.815380060 < R_9 < 0.815380061$, strict bound $R_n > 0.8154$ for all $2 \le n \le 512$, $n \neq 9$ across all $130{,}816$ gaps, and $t_{512} = 249/512$.

### 9. Floating-Point Exploration for $2 \le n \le 15000$ (paper.md, explore.c)
- **Verdict: CORRECT** (COMPUTED, explicitly labeled uncertified floating-point).
- **Check:** Verified $(\log|p_n(m+t)|)'' \le -\frac{1}{(s+t)^2} - \frac{1}{(s-t)^2} \le -\frac{2}{s^2}$ on $(-s, s)$ by convexity of $u \mapsto u^{-2}$, giving midpoint log gain $\le \min(q, q^2/4)$. Independently ran check_explore.c (10 s): confirmed $R_9 \approx 0.815380060902$, zero near-ties within $10^{-9}$ for $50 \le n \le 15000$, and no violation of the $0.8154$ threshold on sampled steps.

---

## What Failed

Two proof deductions in paper.md failed as written (both are local gaps with simple repairs, and neither invalidates the Main Theorem):
1. **Wrong-sign citation in Section 2 (paper.md):** Citing (1) ($U_{\nu,r} \ge A - C\epsilon$) to prove $\|\mu_k - \nu_k\|_r^2 \le Q_k + C\epsilon$ fails because $+2I_r(\mu_k,\nu_k)$ requires an *upper* bound on $U_{\nu,r}$, which fails outside $K_k$ (e.g., on $K = [0,1/4]\cup[3/4,1]$, $U_\nu(1/2) \ge -\log 4 > \log(\sqrt{3}/8) = A$). Repair: use $U_{\nu_k,r} \le A_k$ on $K_k$ together with $U_{\nu_k,r} \le \log 2$, $A_k \ge -C$, and $\mu_k([0,1]\setminus K_k) \le 2/(k\delta)$.
2. **Invalid intermediate asymptotic bound in Section 5 (paper.md):** Claiming that $E_N \le C'(T^2 + k_0/N + (\log N)/k_0)$ yields $W_N = O(T)$ fails because $\sqrt{(\log N)/k_0} \asymp N^{-1/4}\sqrt{\log N}$ dominates $T = D_{k_0}\log(e\pi/D_{k_0})$ when $D_{k_0} = O(N^{-1/2})$ (numerically verified at $N = 10000$, where $T \approx 0.2512 < 0.3035 \approx \sqrt{(\log N)/k_0}$). Repair: write $W_N = O(T + N^{-1/4}\sqrt{\log N})$ and substitute the §4 upper bound on $D_{k_0}$.

---

## What I Did Not Check

- I did not read the full PDF texts of references [1], [2], or [3] (only web search excerpts of Ma‘u [1] and Białas-Cież–Calvi [2]); in particular, I did not verify page numbers, remark numbering in the journal version of [1], or the contents of [3] and the NZMS abstract.
- I did not execute run_checks.sh directly (it creates a temporary directory inside the read-only release folder) and did not verify SHA256SUMS hashes or run the author's prefix.py / explore.c binaries directly (instead I inspected their source code line by line and wrote independent verifiers).
- I did not perform exact (certified) computations for $n > 512$, nor did I check all intermediate $R_n$ values for $1000 < n \le 15000$ in check_explore.c (only $n \le 1000$ and multiples of $100$ were evaluated for $R_n$, while tie margins were checked at every $50 \le n \le 15000$).
- I did not check non-midpoint candidate rules for fast Leja points, nor did I audit the literature search log in Section 7 of paper.md.
