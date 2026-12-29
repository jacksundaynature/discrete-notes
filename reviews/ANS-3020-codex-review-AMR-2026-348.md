# Referee report on *Residues of minimax rational approximants to the logarithmic Cauchy transform on ellipses*, earlier draft of version 1

> *Editorial note (2026-12-29, added on publication).* Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote this report on an earlier draft of [AMR-2026-348](../papers/minimax-quadrature-residues/paper.md), version 1. A separate OpenAI Codex (model gpt-6.2-sol) session, the same kind of system as the author, checked the sources and overlap with earlier work. The original run log identifies Google Gemini as referee. This batch uses the same filename pattern for both systems. See the reviewer column in the review index. The referee identified errors in the grid average, spacing, Laurent modes and interval norm. The author revised the estimates and programs, retaining the bound of ten times the Gaussian weight for the moment weights. The overlap reviewer checked the repaired bounds and independently recomputed selected examples. The full revision and publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `d54abcd87fd5b0b6ac2449faa4f784bf66dab16feb6454d34215b4191ec43cba`.

GAP

## Summary of Findings (Results First)

The main theorems stated in §1 of paper.md, as well as the constructions in §5–§6 and numerical results in §7, are **true** (all gaps in the main theorem proofs are repairable, as proved below), **except** that the explicit uniform small-degree residue bound $|w_i| \le 10\lambda_i$ (and $|\lambda_i/w_i| > 0.1$) in §4 is unproved for $n \ge 17$ by the paper's method (replaced by $|w_i| \le 17\lambda_i$ in the repaired proof below; whether $|w_i| \le 10\lambda_i$ holds for all $n \ge 1$ under $D \le 1.92$ remains unproved here).

However, the written proof in paper.md contains **five substantive errors/gaps**, including **two literally false inequalities with explicit counterexamples** and **two errors that break the key Rouché inequality $< 1$ in §3** (for $n = 3$ and for all $n \ge 2$).

---

## Claim-by-Claim Referee Verdict

### 1. Source problem alignment (§1) — **CORRECT** (`PROVED` / verified against source)
- **Reason & check:** Verified via web search against Horning & Trefethen, *Quadrature formulas from rational approximations* (arXiv:2507.14971 / IMA J. Numer. Anal. 2026) and Chebfun [`aaa.m`](https://github.com/chebfun/chebfun/blob/master/aaa.m). The open question quoted in §1 matches Horning–Trefethen's §11 word for word (*"When can weights (= residues) be guaranteed to be positive, or at least uniformly summable as $n\to\infty$?"*). The Cauchy transform $C(z) = \int_{-1}^1 (z-t)^{-1}\,dt = \log\frac{z+1}{z-1} = 2F(z)$, the Figure 2 parameter $\rho = (1+\sqrt{21})/\sqrt{20}$, the 200-point ellipse sample, and Chebfun's inverse-square blend `wj = V*(1./s.^2)` for `'sign', 1` match the cited sources.

### 2. Real-coefficient full-ellipse theorem for $\rho \ge 3$ (and general $D(1-\rho^{-2})^{-2} < \rho^2 - 1$) (§1, §2, §3 attainment) — **CORRECT** (`PROVED`)
- **Reason & check:** Checked line-by-line analytically and verified the rational arithmetic bounds $a\rho^{2n}\|F - G_n\|_{\Gamma_\rho} \le 2\frac{1+\rho^{-2}}{1-\rho^{-2}}(0.8 + \frac{2}{\rho^2-1})$ (at $\rho=3$: $2.625$, and $B^2 \cdot 2.625 = 3.322265625 < 8 = \rho^2 - 1$) in verify_paper.py.
- **Details checked:**
  - Attainment on $\Gamma_\rho$ (end of §3): normalizing a minimizing sequence $(P_m, Q_m)$, taking a limit $(P, Q) \ne (0,0)$, canceling $\gcd(P,Q)$, and extending $|FQ_0 - P_0| \le E_*|Q_0|$ by continuity on $\Gamma_\rho$ excludes boundary zeros of $Q_0$ and yields a real minimizer for every $\rho > 1$.
  - For any real $r = P/Q$ finite on $\Gamma_\rho$ with $B^2 D < \rho^2 - 1$: $\delta = 0$, $H = B^2 D$, $\|G - I\|_2 \le H/(\rho^2-1) < 1$, and $G$ is real symmetric (conjugating the contour integral reverses orientation and negates $dz/(2\pi i)$, so $L(p_j p_k) \in \mathbb{R}$), hence positive definite. Invertibility of $G$ forces $\deg Q = n$ and all $n$ poles (with multiplicity) strictly inside $\Gamma_\rho$; otherwise the enclosed-pole polynomial $Q_{\mathrm{in}}$ of degree $< n$ satisfies $L(Q_{\mathrm{in}} v) = 0$ for all $\deg v < n$. Hence $L(qg) = 0$ for all polynomials $g$, making $L(uv)$ an inner product on $\mathbb{R}[z]/(q)$ in which multiplication by $z$ is self-adjoint with minimal polynomial proportional to $q$. Thus all $n$ poles are simple, real, and strictly enclosed, with residues $L(\ell_i^2) > 0$. Finally $|L(1) - 1| \le aE$, so $\sum c_i = 2L(1) \to 2$ uniformly over $\rho \ge 3$ as $n\to\infty$.

### 3. Grid aliasing bound in §2 (`\rho^{2n}\delta \le 2\rho/(\rho^3 - 1) < 0.404`) — **WRONG** (`PROVED`, with counterexample)
- **Claim (§2):** *"For $\rho\ge 5$, $D\le 1.92$, we have $\rho^{2n}\delta \le 2\rho/(\rho^3 - 1) < 0.404$, $H < 2.49$ and $A < 2.78$."*
- **Counterexample (`PROVED` & `COMPUTED`):** Take $n = 1$, $M = 2n+1 = 3$, $\rho = 5$. Then
  $$\rho^{2n}\delta = \frac{2\cdot 5^2}{5^3 - 1} = \frac{50}{124} \approx 0.403226 > \frac{10}{124} \approx 0.080645 = \frac{2\rho}{\rho^3 - 1}.$$
  In fact $\frac{2\rho^{2n}}{\rho^{2n+1}-1} > \frac{2}{\rho} > \frac{2\rho}{\rho^3 - 1}$ for **every** $n \ge 1$ and **every** $\rho \ge 2$ when $M = 2n+1$.
- **Exact fix (`PROVED`):** For $M \ge 2n+1$, $n \ge 1$, $\rho \ge 5$:
  $$\rho^{2n}\delta = \frac{2\rho^{2n}}{\rho^M - 1} \le \frac{2\rho^{2n}}{\rho^{2n+1} - 1} = \frac{2}{\rho - \rho^{-2n}} \le \frac{2}{\rho - \rho^{-2}} = \frac{2\rho^2}{\rho^3 - 1} \le \frac{50}{124} < 0.404.$$
  The missing exponent on $\rho$ in the numerator is an algebraic slip; the numerical conclusions $\rho^{2n}\delta < 0.404$, $H \le (25/24)^2(1.92) + 50/124 = 925/372 \approx 2.48656 < 2.49$, and $A \le H/(1 - H/24) \approx 2.77396 < 2.78$ are all **true** (verified in exact rational arithmetic in verify_paper.py).

### 4. Ratio estimate $|R_1| < 2.08$ in §3 — **GAP** (`PROVED` repaired bound; written deduction fails for $n \ge 17$)
- **Claim (§3):** From the regular-part change bound $th\sum_{j\ne i} \frac{s_j^2}{n(x-x_j)^2(1-t/\sqrt{3})}$, the paper deduces
  $$|R_1| \le \sqrt{\frac{2n-1}{2n+1}}\left[(1 - 1/n)|x| + \frac{Ns}{n}\left(\frac{1}{t} + \frac{t}{3(1 - t/\sqrt{3})}\right)\right] < 2.08.$$
- **Exact missing/broken step (`PROVED` & `COMPUTED`):** Identifying the regular-part change term with $\frac{Ns}{n}\frac{t}{3(1-t/\sqrt{3})}$ requires
  $$\sum_{j\ne i} \frac{s_j^2}{(x-x_j)^2} \le \frac{N^2}{3},$$
  whereas the paper's own identity gives $\sum_{j\ne i} \frac{s_j^2}{(x-x_j)^2} = \frac{(n-1)^2 + x^2/s^2}{3}$ and only $s^2 \sum_{j\ne i}\frac{s_j^2}{(x-x_j)^2} \le n^2/3$ (with an extra $s^2$ factor). At the extreme zeros $x = \pm x_n$, the ratio $\frac{(n-1)^2 + x_n^2/s_n^2}{N^2}$ **exceeds $1$ for every $n \ge 17$**:
  - At $n = 17$: $\frac{(16)^2 + x_{17}^2/s_{17}^2}{3} \approx 102.7681 > 102 = N^2/3$ (ratio $1.007530$).
  - As $n\to\infty$: $N s_n \to j_{0,1} \approx 2.4048256$, so the ratio converges to $1 + j_{0,1}^{-2} \approx 1.17292 > 1$.
  Thus the stated intermediate upper bound on the regular-part change is **false** for all $n \ge 17$. (Computed in verify_paper.py.)
- **Complete proof repairing $|R_1| < 2.08$ (`PROVED`):** For $n = 1$, $|R_1| = \sqrt{2/3}/t < 1.17$. For $n \ge 2$, using $h = s/N$ and $Ns \ge \sqrt{10/3}$:
  $$\frac{th}{n(1-t/\sqrt{3})} \sum_{j\ne i} \frac{s_j^2}{(x-x_j)^2} = \frac{t}{3(1-t/\sqrt{3})}\left(\frac{(n-1)^2}{nN} s + \frac{x^2}{nNs}\right) \le \frac{Ns}{n}\frac{t}{3(1-t/\sqrt{3})} + \frac{t}{3\sqrt{10/3}(1-t/\sqrt{3})}\frac{|x|}{n}.$$
  Since $\frac{0.7}{3\sqrt{10/3}(1 - 0.7/\sqrt{3})} \approx 0.214485 < 1$, the second term is absorbed by the $-|x|/n$ in $(1 - 1/n)|x|$. Hence
  $$|R_1| \le \sqrt{\frac{2n-1}{2n+1}}\left[|x| + \frac{Ns}{n}\left(\frac{1}{t} + \frac{t}{3(1-t/\sqrt{3})}\right)\right] \le \sqrt{1 + \left(\frac{1}{t} + \frac{t}{3(1-t/\sqrt{3})}\right)^2} < \sqrt{1 + 1.821^2} < 2.08$$
  for all $n \ge 2$ (using $x^2 + s^2 = 1$ and $(2n-1)N^2 < (2n+1)n^2$). For $n = 2$, the original bound holds directly since $\frac{1 + x^2/s^2}{6} = 1/4 < 1$, giving $|R_1| < 1.64$.

### 5. Mean-square bound $\rho^{-n}\|V\|_2 < 0.442$ for $n = 3$ in §3 — **WRONG** (written bound) / **GAP** (repaired via §3 fix below) (`PROVED`)
- **Claim (§3):** *"Thus for $n \ge 3$ the total is bounded by $0.909(0.479) + 0.133(5.16)/125 < 0.442$ since $B_l/5^l$ decreases."*
- **Exact error (`PROVED` & `COMPUTED`):** From $B_0 = 1$, $B_1 = 2.08$, $B_{l+1} = 2B_l + B_{l-1}$, we have $B_2 = 5.16$ and **$B_3 = 2(5.16) + 2.08 = 12.40$**. The paper substituted $B_2 = 5.16$ into the $n = 3$ constant term $0.133 B_3 / 5^3$. With the true $B_3 = 12.40$:
  $$0.909(0.479) + 0.133(12.40)/125 = 0.4486046 > 0.442.$$
  Substituting $0.4486046$ into the paper's Rouché display gives $1.92(0.946)(0.4486046) + 0.404(1.007)(0.479) = 1.009680 > 1$. Even replacing $0.479$ by the exact finite sum $\sqrt{\sum_{l=1}^3 B_l^2/25^l}$ and $0.909$ by $0.867 + 1/24$ still yields $0.444688 > 0.442$ and a Rouché right-hand side of $1.000885 > 1$. (For $n \ge 4$, $B_4 = 29.96$ and $0.909(0.479) + 0.133(29.96)/625 = 0.441786 < 0.442$ holds; for $n = 3$, the actual $\max \rho^{-3}\|V\|_2 \approx 0.2461 < 0.442$, verified in verify_paper.py.)

### 6. Interval norm bound $\|q\|_{L^2(\mu)} < 1.007$ and Rouché localization in §3 — **WRONG** (`\|q\|_{L^2(\mu)} < 1.007`, with explicit counterexamples) / **GAP** (Rouché theorem itself is `PROVED` via repair)
- **Claim (§3):** *"The interval norms are bounded by $\sqrt{1 + (2.78/24)^2} < 1.007$ for $q$ and $0.479\rho^n$ for $V$. Applying Cauchy–Schwarz separately on the contour or samples and on the interval gives for $n\ge 2$"*
  $$\left|\frac{q(z) - p_n(z)}{p_n(z)}\right| \le 1.92(0.946)(0.442) + 0.404(1.007)(0.479) < 1.$$
- **Exact error (`PROVED`):** From $|\alpha_i| \le A\rho^{-i} < 2.78\cdot 5^{-i}$, Parseval gives
  $$\|q\|_{L^2(\mu)}^2 = 1 + \sum_{i=1}^n |\alpha_i|^2 \le 1 + A^2 \sum_{i=1}^\infty \rho^{-2i} = 1 + \frac{A^2}{\rho^2 - 1} < 1 + \frac{2.78^2}{24} \approx 1.322017,$$
  so the valid bound is $\sqrt{1 + 2.78^2/24} \approx 1.149790$, **not** $\sqrt{1 + (2.78/24)^2} \approx 1.006686 < 1.007$ (the denominator $24$ was erroneously squared). Substituting $1.149790$ into the paper's Rouché display breaks the $< 1$ bound for **all** $n \ge 2$:
  $$1.92(0.946)(0.442) + 0.404(1.149790)(0.479) = 1.025316 > 1.$$
- **Explicit counterexamples to $\|q\|_{L^2(\mu)} < 1.007$ under $D \le 1.92$ at $\rho = 5$ (`COMPUTED`, verified to 80 digits in verify_final.py):**
  1. **Degree $n = 1$, $M = 3$ grid, $\rho = 5$:**
     $$r(z) = \frac{1}{80} + \frac{21/20}{z - 1/10}.$$
     On the 3-point grid $z_k = J(5 e^{2\pi i k/3})$ ($k = 0,1,2$), $E = \max_k |F(z_k) - r(z_k)| \approx 0.02703489$, so $D = \frac{13}{5}\cdot 25 E \approx 1.757268 \le 1.92$. Its normalized denominator is $q(z) = p_1(z) - \frac{\sqrt{3}}{10}p_0(z)$, with $\|q\|_{L^2(\mu)} = \sqrt{103}/10 \approx 1.014889 > 1.007$.
  2. **Degree $n = 2$, $M = 5$ grid, $\rho = 5$** (explicitly in the $n \ge 2$ range of the Rouché display):
     $$q(z) = p_2(z) + \frac{1}{5}p_1(z), \qquad P(z) = \frac{3470 + 33550 z + 33 z^2}{10000}, \qquad r(z) = \frac{P(z)}{q(z)}.$$
     On the 5-point grid $z_k = J(5 e^{2\pi i k/5})$ ($k = 0,\dots,4$), $E \approx 0.001015880$, so $D = \frac{13}{5}\cdot 5^4 E \approx 1.650805 \le 1.92$, while $\|q\|_{L^2(\mu)} = \sqrt{26}/5 \approx 1.019804 > 1.007$.
- **Complete proof repairing the Rouché inequality for all $n \ge 1$ (`PROVED`):**
  Since $\|V\|_{L^2(\mu)} = \left(\sum_{l=1}^n |R_l|^2\right)^{1/2} \le \rho^n \left(\sum_{l=1}^n |R_l|^2\rho^{-2l}\right)^{1/2} < 0.479\rho^n$, the interval Cauchy–Schwarz term is bounded by
  $$\left|\int qV(d-1)\,d\mu\right| \le \delta \|q\|_{L^2(\mu)} \|V\|_{L^2(\mu)} < (\rho^n \delta) \cdot 1.14979 \cdot 0.479,$$
  where $\rho^n \delta = \rho^{-n}(\rho^{2n}\delta) < 0.404 / 5^n$ (saving a factor $\rho^{-n}$ over the paper's $\rho^{2n}\delta < 0.404$). Using the corrected bound $\rho^{-n}\|V\|_2 < 0.448605$ for $n \ge 3$ (and $< 0.36$ for $n = 2$, $< 0.234$ for $n = 1$) and $\|q\|_{L^2(\mu)} < 1.14979$:
  - For $n \ge 2$ ($\rho^n\delta < 0.404/25 = 0.01616$):
    $$\left|\frac{q(z) - p_n(z)}{p_n(z)}\right| \le 1.92(0.946)(0.448605) + \frac{0.404}{25}(1.14979)(0.479) < 0.8238 < 1.$$
  - For $n = 1$ ($\rho^n\delta < 0.404/5 = 0.0808$):
    $$\left|\frac{q(z) - p_1(z)}{p_1(z)}\right| \le 1.92(0.98)(0.234) + \frac{0.404}{5}(1.14979)(0.479) < 0.4848 < 1.$$
  Rouché's theorem therefore holds for all $n \ge 1$, giving exactly one simple pole in each open disk $|z - x_i| < 0.7 h_i \subset \{|z| < 1\} \subset \mathop{\mathrm{int}}\nolimits(\Gamma_\rho)$, real poles in $(-1,1)$ for real coefficients, and attainment/defect exclusion on both $\Gamma_\rho$ and grids $M \ge 2n+1$ (the attainment argument at the end of §3 is valid once Rouché is repaired).

### 7. Residue lower bound $|\lambda_i/w_i| > 0.1$, $|w_i| \le 10\lambda_i$, and asymptotic weight convergence in §4 — **GAP** (`PROVED` repaired asymptotic theorem & $|w_i| \le 17\lambda_i$; `OPEN` whether paper's explicit $|w_i| \le 10\lambda_i$ holds for all $n$ under $D \le 1.92$)
- **Claim (§4):**
  $$\sum_{j\ne i} \frac{|z - x_i|^2 s_j^2}{s_i^2 |z - x_j|^2} \le \frac{t^2}{3(1 - t/\sqrt{3})^2} < 0.461$$
  *"by the weighted spacing estimate"*, followed by $|\lambda_i/w_i| \ge (1 - 0.461 - 0.170)/1.9^2 > 0.1$, $|w_i| \le 10\lambda_i$, and $\sum_i |c_i - 2\lambda_i| = O\left(\frac{\sqrt{1+\log n}}{n}\right)$, $\sum_i |c_i| \to 2$.
- **Exact missing/broken step (`PROVED` & `COMPUTED`):** Substituting $|z - x_i| \le t s_i/N$ and $|z - x_j| \ge (1 - t/\sqrt{3})|x_i - x_j|$ cancels $s_i^2$, giving
  $$\sum_{j\ne i} \frac{|z - x_i|^2 s_j^2}{s_i^2 |z - x_j|^2} \le \frac{t^2}{N^2(1 - t/\sqrt{3})^2} \sum_{j\ne i} \frac{s_j^2}{(x_i - x_j)^2} = \frac{t^2}{(1 - t/\sqrt{3})^2} \cdot \frac{(n-1)^2 + x_i^2/s_i^2}{3 N^2}.$$
  Just as in §3, the paper drops the $s_i^2$ factor from $s_i^2\sum_{j\ne i}\frac{s_j^2}{(x_i-x_j)^2} \le n^2/3$ and implicitly uses $\frac{(n-1)^2 + x_i^2/s_i^2}{3 N^2} \le \frac{1}{3}$, which **fails for every $n \ge 17$** at $x = \pm x_n$: the right-hand side is $0.463502 > 0.461$ at $n = 17$ and tends to $\frac{(1 + j_{0,1}^{-2})t^2}{3(1 - t/\sqrt{3})^2} \approx 0.539586 > 0.461$ as $n\to\infty$. Even with the asymptotically sharp constant $j_{0,1}$, this spacing method yields only $|\lambda_i/w_i| \ge (1 - 0.539586 - (2.78/24)(1.539586))/1.9^2 \approx 0.07814 < 0.1$, so the explicit bounds $|\lambda_i/w_i| > 0.1$ and $|w_i| \le 10\lambda_i$ are **not proved** for $n \ge 17$. (Numerically, the actual left-hand side $\sum_{j\ne i}\frac{|z-x_i|^2 s_j^2}{s_i^2 |z-x_j|^2}$ stays $\le 0.23$ for $n \le 100$ in verify_paper.py, because the nearest neighbor of $x_n$ is farther than $\sqrt{3}h_n$, so $|w_i| \le 10\lambda_i$ is plausible but unproved.)
- **Complete proof repairing the Theorem's asymptotic weight bounds and grid positivity (`PROVED`):**
  For $n = 1$, the sum is empty ($0$). For $n \ge 2$, using $N^2 s_i^2 \ge 10/3$ gives $\frac{x_i^2}{N^2 s_i^2} \le \frac{3}{10}$, hence
  $$\sum_{j\ne i} \frac{|z - x_i|^2 s_j^2}{s_i^2 |z - x_j|^2} \le \frac{1.3\,t^2}{3(1 - t/\sqrt{3})^2} < 0.59805.$$
  Combined with $\|G^{-1} - I\|_2 \le 2.78/24$ (so $\lambda_i |v^T(G^{-1}-I)v| \le (2.78/24)(1.59805)|\ell(z)|^2 < 0.18511|\ell(z)|^2$) and $|\ell(z)| > 1/1.9$:
  $$\left|\frac{\lambda_i}{w_i}\right| \ge \frac{1 - 0.59805 - 0.18511}{1.9^2} > 0.06006 > 0,$$
  so $|w_i| \le 16.65\lambda_i < 17\lambda_i$ uniformly for all $n \ge 1$, $\rho \ge 5$, and $M \ge 2n+1$.
  Every remaining step of §4 was checked and is **correct**: Christoffel–Darboux $K(z) = (1-z^2)P_n'^2 + n^2 P_n^2$, $|d(z_i)-1| \le 2/(2^M-1)$ (since $|z_i| < 1 \implies |u_{1,2}| < 1+\sqrt{2} < 5/2 \le \rho/2$), real positive definiteness of $G$ on conjugation-invariant grids giving $c_i > 0$ for real coefficients at $\rho \ge 5$, the maximum-principle bound on $\sqrt{\lambda_i}|p_{n-l}(z)|$, the Taylor recurrence for $Y(u)$ (where $2|x_i| \le Ns_i$ follows from $1-|x_i| \ge 2/N^2 \implies (N^2+4)s_i^2 \ge 4(N^2+4)(N^2-1)/N^4 > 4$ for $n\ge 2$), the integral bound on $|\lambda_i K(z_i)-1|$, and $\sum_i \lambda_i/s_i^2 = \sum_{k=1}^n 1/k$. Thus $\sum_i |c_i - 2\lambda_i| = O\left(\frac{\sqrt{1+\log n}}{n}\right)$ and $\sum_i |c_i| \to 2$ hold uniformly as claimed in §1.

### 8. Complex-node family (§5) — **CORRECT** (`PROVED` & `COMPUTED`)
- **Reason & check:** Verified every identity and bound analytically and in exact rational arithmetic in verify_final.py ($D \le 1.913682 < 1.92$ for $n\ge 2$; $D \le 1.678714 < 1.92$ for $n=1$). Independently verified $A_{p_n}/p_n = G_n$, the Casorati identity $\beta_n(p_{n-1}A_{p_n} - p_n A_{p_{n-1}}) = 1$, monotonicity of $\frac{1}{2}\sqrt{2n+1}d_{n-1} \le \sqrt{5}/4$, the tridiagonal eigenvalue characterization with strictly positive imaginary parts, the explicit $n=2$ weights $1 \mp iv/\sqrt{4/3 - v^2}$, and the $O(\rho)$ growth of $D$ at fixed $\eta = 0.01$ and fixed $n$.

### 9. Limits of the conclusions (§6) — **CORRECT** (`PROVED` & `COMPUTED`)
- **Small-disk failure ($n=1, \rho=5, p=9/50$):** Verified in exact rational arithmetic in verify_final.py: $E \le 0.05624835 < 0.05625$, $B^2 D \le 3.967169 < 4$, and $p > h_1/4 = 1/(4\sqrt{2})$.
- **Geometric decay alone:** Verified analytically; for even $n\ge 4$, $P_{n-2}(0) \ne 0$ ensures $\epsilon_n > 0$, all $n$ poles are distinct in $(-1,1)$, error is $O_\rho(\rho^{-2n})$, weight sum is $2$, and absolute weight sum is $2+2n$.
- **Nonreal AAA weight ($\rho=2$, $4$ samples):** Checked every derivative, symmetry $L_-(-z)=L_+(z)$, sign inequality $125(A_0^2+B_0^2) > 272 A_0$, eigenprojector expansion, and $O(u^2)$ perturbation for the inverse-square blend. Independently recomputed in verify_all.py at $u = 10^{-1}, 10^{-2}, 10^{-3}, 10^{-4}$ (including 16 relative phases for the inverse-square blend): all printed values agree to all 10 significant digits (e.g., at $u=0.01$, residue $= 3.067355846 + 0.003250584838i$).

### 10. Numerical checks and saved outputs (§7, `programs/`, `output/`) — **CORRECT** (`COMPUTED`)
- **Reason & check:** Independently re-implemented from the definitions in verify_all.py and verify_fixes_and_all.py using a Legendre-basis linear system (independent of both monomial interpolation in interpolate.py and Hankel moments in moments.py) and Golub–Welsch quadrature at 80 digits. All 12 degrees ($1 \le n \le 12$) for both the $M=2n+1$ grid interpolant and the $\eta = 0.01$ complex perturbation, as well as all AAA outputs, match output/interpolate.txt, output/moments.txt, and the table in §7 of paper.md to all 10 printed significant digits.
- **Minor non-fatal code comment slip:** In moments.py, the comment `# Eliminate Y from Y=b*u+2*u*(X-1)+u*Y.` has `(X-1)` instead of `X`, while the actual code on the next line implements the correct equation $Y = bu + 2uX + uY$.

---

## What Failed

1. **Five proof defects found in paper.md:**
   - §2: $\rho^{2n}\delta \le 2\rho/(\rho^3 - 1)$ fails for every $n\ge 1, \rho\ge 5, M=2n+1$ (should be $2\rho^2/(\rho^3-1)$).
   - §3: The regular-part change bound in $|R_1|$ fails to be bounded by $\frac{Ns}{n}\frac{t}{3(1-t/\sqrt{3})}$ for every $n\ge 17$ at $x = \pm x_n$.
   - §3: The $n\ge 3$ bound on $\rho^{-n}\|V\|_2$ uses $B_2 = 5.16$ instead of $B_3 = 12.40$, breaking both $< 0.442$ and Rouché $< 1$ at $n=3$.
   - §3: The interval norm bound $\|q\|_{L^2(\mu)} \le \sqrt{1+(2.78/24)^2} < 1.007$ is false (counterexamples above for $n=1, M=3$ and $n=2, M=5$ at $\rho=5$ with $D \le 1.92$), and the true bound $\sqrt{1+2.78^2/24} \approx 1.14979$ breaks the paper's Rouché display ($1.0253 > 1$) for all $n\ge 2$.
   - §4: The coordinate-sum bound $< 0.461$ fails to follow from the weighted spacing estimate for every $n\ge 17$ at $x = \pm x_n$, leaving $|\lambda_i/w_i| > 0.1$ and $|w_i| \le 10\lambda_i$ unproved by the paper's method.
2. **Failed initial test constructions during verification:**
   - Testing $r(z) = 1/(z - p)$ without adjusting the constant/residue gave $D > 1.92$ on $\Gamma_5$ for $p \ge 0.07$; moving to the allowed grid $M=2n+1$ (where the interval norm bound is actually used) produced the clean counterexamples above.
   - An initial unguided `mp.findroot` call at $n=12$ jumped to a neighboring root; switching to Newton's method from the Gauss–Legendre nodes matched the release outputs to all printed digits.

---

## What I Did Not Check

1. **Direct execution of run_checks.sh and SHA256SUMS:** I did not execute `run_checks.sh` (which writes temporary directories inside the read-only release folder) or verify the SHA-256 digests in `SHA256SUMS`; instead I read all release files directly and re-derived and re-ran the computations independently in my working folder.
2. **Full PDF text of external references:** I verified the quoted question, equations, Figure 2 parameter, and Chebfun `aaa.m` blend via web search excerpts rather than downloading the full PDF of arXiv:2507.14971v1, the IMA J. Numer. Anal. version (`10.1093/imanum/draf138`), Denisov–Yattselev (arXiv:2608.24611), or Zavalani (arXiv:2607.17851).
3. **Literature coverage claims in §8:** I did not audit the completeness of the December 2026 web/repository search reported in §8.
4. **Numerical computation of continuous minimax approximants:** Like the paper itself (§7), I did not compute true continuous minimax approximants on $\Gamma_\rho$ (nor did I check whether an explicit counterexample to $\|q\|_{L^2(\mu)} < 1.007$ with $D \le 1.92$ also exists on the full ellipse $\Gamma_5$, where $\delta = 0$ makes that bound unused anyway).
5. **Sharpness of $|w_i| \le 10\lambda_i$ for all $n \ge 1$ under $D \le 1.92$:** While the repaired proof establishes $|w_i| \le 17\lambda_i$ and numerical checks of the coordinate sum for $n \le 100$ stay below $0.23$, I did not prove a sharper extreme-zero spacing bound to determine whether $|w_i| \le 10\lambda_i$ holds for all $n \ge 1$.
