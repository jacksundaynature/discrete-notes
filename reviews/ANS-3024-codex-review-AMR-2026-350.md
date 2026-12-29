# Referee report on *The Cauchy–Szegő function at the center of an ellipse and at infinity*, version 1

> *Editorial note (2026-12-29, added on publication).* Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote this report on a draft of [AMR-2026-350](../papers/ellipse-cauchy-szego/paper.md), version 1. A separate OpenAI Codex (model gpt-6.2-sol) session, the same kind of system as the author, checked the sources and overlap with earlier work. The original run log identifies Google Gemini as referee. This batch uses the same filename pattern for both systems. See the reviewer column in the review index. The reviewer checked the derivative estimates and the expansion. The overlap reviewer also verified the fourth-order coefficient. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `d8ca91b431056c528abd28ab8ff8fe61d4fd6ff3ac87fc48000d918235192a87`.

CORRECT

## Per-Claim Review and Verification Results

We reviewed paper.md, README.md, run_checks.sh, SHA256SUMS, programs/bounds.py, programs/geometry.py, output/bounds.txt, and output/geometry.txt, together with both source versions of Barrett and Edholm (2407.13033.pdf, preprint; 2025_BarEdh_JFA.pdf, *J. Funct. Anal.* 289 (2025) 110980). We also wrote independent exact and numerical verification scripts from the definitions: referee_exact.py and referee_numeric.py.

---

### Claim 1 — Source Definitions, Normalization, and Power Series (§1, §2)
- **Verdict:** CORRECT (**PROVED** and **COMPUTED**)
- **Statement:** For $\mathcal{E}_r = \{a+ib : a^2/r^2 + b^2 = 1\}$ ($r \ge 1$), $t = (r-1)/(r+1)$, $x = t^2$,
  $$C(r)^2 = \frac{A(x)}{B(x)}, \qquad I(r)^2 = L(x),$$
  where $A(x) = \sum_{n\ge 0} a_n^2 x^n$, $L(x) = \sum_{n\ge 0} b_n^2 x^n$, $B(x) = \sum_{m\ge 0,\, j\in\mathbb{Z}} x^{m(m+1)+j^2} = \sum_{n\ge 0} c_n x^n$, $b_n = \binom{1/2}{n}$, $a_n = \sum_{k=0}^n b_k$, with $C(1)=I(1)=1$, $L(1)=\sum_{n\ge 0} b_n^2 = 4/\pi$, and $a_n^2/c_n = 9/8, 121/64, 529/512$ for $n=1,2,3$.
- **Proof & Verification:**
  - Checked directly against both 2407.13033.pdf and 2025_BarEdh_JFA.pdf: all equation numbers `(1.2b)`, `(1.7)`, `(5.12b,c)`, `(5.25)`, `(5.28a,b)`, and `Remark 5.30` match identically in both versions. Remark 5.30 literally states $\Lambda(\mathcal{E}_r,0) > \Lambda(\mathcal{E}_r,\infty)$ for $r \ge 1$ (overstating strict inequality at the circle $r=1$); paper.md notes this explicitly and states the exact result ($C(1)=I(1)=1$, $C(r)>I(r)$ for $r>1$).
  - From $\kappa(\mathcal{E}_r) = (r+1)/2$ (independently confirmed via the exterior Joukowski map $\Phi(w) = \frac{r+1}{2}w + \frac{r-1}{2}w^{-1}$), $1-t = 2/(r+1)$, and $\sqrt{r^2-1} = 2\sqrt{t}/(1-t)$, (5.25) and (5.12b,c) give $2\pi S_+(0,0) = (1-t)B(x)$ for $r>1$, agreeing with the unit-disk kernel $2\pi S_+(0,0)=1$ at $r=1$.
  - Parametrizing $\mathcal{E}_r$ by $\zeta(\phi) = (e^{i\phi}+te^{-i\phi})/(1-t) = r\cos\phi + i\sin\phi$ gives $|\zeta| = |1+te^{-2i\phi}|/(1-t)$ and $|d\zeta/d\phi| = |1-te^{-2i\phi}|/(1-t)$. Conjugation and the shift $e^{i\theta} = -e^{2i\phi}$ preserve the uniform average over a full turn, giving $\int_{\mathcal{E}_r} |\zeta|^{-2} d\sigma = 2\pi(1-t)A(x)$ and $\sigma(\mathcal{E}_r) = \frac{2\pi}{1-t}L(x)$, hence $C^2 = A/B$ and $I^2 = L$.
  - For $0 \le t < 1$, $\sqrt{1+tz} = \sum_{n\ge 0} b_n t^n z^n$ and $\sqrt{1+tz}/(1-tz) = \sum_{n\ge 0} a_n t^n z^n$ converge uniformly on $|z|=1$; Parseval's identity yields $L(x) = \sum b_n^2 x^n$ and $A(x) = \sum a_n^2 x^n$. Boundedness of $a_n, b_n$ and $c_n \le n+1$ give radius of convergence $1$, hence local uniform convergence of the series and all derivatives on $[0,1)$, and continuity at $r=1$. Uniform continuity of $(t,\theta)\mapsto |1+te^{i\theta}|$ on $[0,1]\times[0,2\pi]$ and monotone convergence give $\sum b_n^2 = L(1) = \langle 2|\cos(\theta/2)| \rangle = 4/\pi$.
  - Independent numerical check in referee_numeric.py: we computed $S_+(0,0)$ directly from the $L^2(\mathcal{E}_r, d\sigma)$ Hardy space definition via Cholesky decomposition on the Gram matrix of normalized Chebyshev polynomials $T_{2k}(\zeta/\sqrt{r^2-1})/\cosh(2k\alpha)$ (explicitly checking odd–even orthogonality to $<10^{-13}$), and evaluated Barrett–Edholm's elliptic-integral formulas `(5.27a,b)` directly from `(5.11a–c)`. Across $r \in \{1.01, 1.1, 1.5, 2, 3, 5, 10\}$:
    - $|S_{\mathrm{def}}(0,0) - S_{(5.25)}(0,0)| \le 2.78 \times 10^{-16}$,
    - $|C_{\mathrm{def}} - C_{\mathrm{paper}}| \le 6.66 \times 10^{-16}$,
    - $|C_{(5.27\mathrm{b})} - C_{\mathrm{paper}}| \le 6.66 \times 10^{-16}$,
    - $|I_{(5.27\mathrm{a})} - I_{\mathrm{paper}}| \le 2.22 \times 10^{-16}$.
  - Exact ratios $a_n^2/c_n$ for $n=1,2,3$ verified in referee_exact.py: $(9/4)/2 = 9/8$, $(121/64)/1 = 121/64$, $(529/256)/2 = 529/512$.

---

### Claim 2 — Strict Monotonicity of $I(r)$ and Limit $\lim_{r\to\infty} I(r) = 2/\sqrt{\pi}$ (§1, §2, §6)
- **Verdict:** CORRECT (**PROVED**)
- **Statement:** $I'(r) > 0$ for all $r > 1$, $I$ is strictly increasing on $[1,\infty)$ with $I(1)=1$, and $\lim_{r\to\infty} I(r) = 2/\sqrt{\pi}$.
- **Proof & Verification:**
  - Since $I(r) = \sqrt{L(x)} > 0$, $x'(r) = 4(r-1)/(r+1)^3 > 0$ for $r>1$, and $L'(x) = \sum_{n\ge 1} n b_n^2 x^{n-1} \ge b_1^2 = 1/4 > 0$, we have $I'(r) = L'(x)x'(r)/(2I(r)) > 0$ for all $r>1$.
  - Continuity at $r=1$ gives strict monotonicity on $[1,\infty)$, and $I(r) \to \sqrt{L(1)} = 2/\sqrt{\pi}$ as $r\to\infty$ ($x \uparrow 1$).

---

### Claim 3 — Strict Monotonicity of $C(r)$ and $C(r) > I(r)$ Near the Circle ($0 < x \le 9/20$) (§3)
- **Verdict:** CORRECT (**PROVED** and **COMPUTED**)
- **Statement:** For $0 < x \le X = 9/20$, $D(x) = x(A'B - AB') > 0$ and $G(x) = A - BL > 0$, hence $C'(r) > 0$ and $C(r) > I(r)$.
- **Proof & Verification:**
  - Since $B(x) > 0$ and $x'(r) > 0$ for $r > 1$, $(C^2)'_x = D/(x B^2) > 0 \implies C'(r) > 0$, and $C^2 - I^2 = G/B > 0 \implies C > I$.
  - Coefficient formulas $d_n = \sum_{i=0}^n (n-2i)c_i a_{n-i}^2$ and $g_n = a_n^2 - \sum_{i=0}^n c_i b_{n-i}^2$ follow by Cauchy multiplication of absolutely convergent power series on $|x|<1$, with $d_0=g_0=g_1=0$, $d_1=1/4$, $g_2=3/8$.
  - The enumeration range $0 \le m \le 3$, $-3 \le j \le 3$ covers every solution to $m(m+1)+j^2 = n \le 15$ because $4\cdot 5 = 20 > 15$ and $4^2 = 16 > 15$.
  - For all $n \ge 0$: the terms $b_k$ ($k\ge 1$) strictly alternate in sign and strictly decrease in magnitude since $b_{k+1}/b_k = (1-2k)/(2k+2) \in (-1,0)$, so $1 \le a_n \le a_1 = 3/2$ and $a_n^2 \le 9/4$. For $c_n$, each $j$ with $|j|\le \lfloor\sqrt{n}\rfloor$ determines at most one $m \ge 0$, so $c_n \le 2\lfloor\sqrt{n}\rfloor + 1 \le n+1$ for $n \ge 2$, and directly $c_0 = 1 \le 1$, $c_1 = 2 \le 2$.
  - Hence for all $n \ge 1$:
    $$-d_n \le \sum_{i: 2i > n} (2i-n)c_i a_{n-i}^2 \le \frac{9}{4} n \sum_{i=0}^n (i+1) = \frac{9}{8} n(n+1)(n+2),$$
    $$-g_n \le \sum_{i=0}^n c_i b_{n-i}^2 \le (n+1) \sum_{k=0}^\infty b_k^2 = (n+1)\frac{4}{\pi} < \frac{4}{3}(n+1).$$
  - For $n \ge 16$, the ratios of successive terms in the majorants multiplied by $X^{n-s}$ are $\frac{n+3}{n} X \le \frac{19}{16}\cdot\frac{9}{20} = \frac{171}{320} < \frac{176}{320} = \frac{11}{20}$ (for $D$) and $\frac{n+2}{n+1}X < \frac{19}{16}X < \frac{11}{20}$ (for $G$), giving geometric sum factor $(1 - 11/20)^{-1} = 20/9$.
  - Independently computed in exact rational arithmetic in referee_exact.py from the definition $b_n = \prod_{k=0}^{n-1}(\frac{1}{2}-k)/n!$:
    - Exact negative-coefficient ceilings $\lceil -1000 d_n\rceil$ through $n=15$: `(4, 912), (7, 7983), (11, 2849), (12, 140)`. Sum $\sum k X^{n-1}/1000 \approx 0.1503865153 < 151/1000$.
    - Exact negative-coefficient ceilings $\lceil -1000 g_n\rceil$ through $n=15$: `(3, 219), (4, 570), (6, 1068), (7, 743), (9, 32), (10, 527), (11, 528), (13, 287), (15, 35)`. Sum $\sum k X^{n-2}/1000 \approx 0.2729304358 < 273/1000$.
    - Using the rounded paper bounds $151/1000$ and $273/1000$:
      $$\frac{D}{x} \ge \frac{1}{4} - \frac{151}{1000} - \frac{20}{9}\cdot\frac{9}{8}\cdot 16\cdot 17\cdot 18 X^{15} \approx 0.0220924238 > 0,$$
      $$\frac{G}{x^2} \ge \frac{3}{8} - \frac{273}{1000} - \frac{20}{9}\cdot\frac{4}{3}\cdot 17 X^{14} \approx 0.1012966843 > 0.$$
    - Both inequalities hold strictly on all of $(0, 9/20]$.

---

### Claim 4 — Rescaled Representation and Range Overlap for Elongated Ellipses ($0 < u \le 2/5$) (§4)
- **Verdict:** CORRECT (**PROVED** and **COMPUTED**)
- **Statement:** With $u = -\log t$, the range $0 < u \le 2/5$ overlaps $0 < x \le 9/20$. Moreover, $H = u e^{-u/2} A = f - u\langle R\rangle$ with $f = u\sqrt{M}/\sinh u$, $M = \cosh u$, $R = \frac{1}{2}(\sqrt{M} + \sqrt{(M-\cos\theta)/2})^{-1}$, and $u e^{-u/2} B = \frac{\pi}{4} W^2$ with $W = 1 + 2\sum_{n\ge 1}(-1)^n e^{-\pi^2 n^2/u}$, so $C^2 = \frac{4}{\pi} \frac{H}{W^2}$.
- **Proof & Verification:**
  - Overlap: $\sum_{k=0}^4 (4/5)^k/k! = 1389/625 = 2.2224 > 20/9 = 2.2222\ldots$, so $e^{4/5} > 20/9$ and $e^{-4/5} < 9/20$. Thus $(0, 9/20] \cup [e^{-4/5}, 1) = (0, 1)$, covering all $r > 1$.
  - Algebraic check of $H$: $|1\pm t e^{i\theta}|^2 = 2t(M \pm c)$ ($c = \cos\theta$), so shifting $\theta \mapsto \theta+\pi$ gives $u e^{-u/2} A = \frac{u}{\sqrt{2}}\langle \sqrt{M-c}/(M+c)\rangle$. Writing $\sqrt{M-c} = \sqrt{2M} - \frac{M+c}{\sqrt{2M}+\sqrt{M-c}}$ and using $\langle 1/(M+c)\rangle = 1/\sinh u$ (verified by $s = \tan(\theta/2)$) yields $H = f - u\langle R\rangle$.
  - Lattice bijection & Poisson summation for $B$: letting $S = \sum_{k\in\mathbb{Z}} e^{-u(k+1/2)^2}$, the bijection $(k,\ell)\mapsto (p,q) = (k+\ell+1, k-\ell)$ maps $\mathbb{Z}^2$ onto opposite-parity pairs in $\mathbb{Z}^2$ with $(k+1/2)^2+(\ell+1/2)^2 = (p^2+q^2)/2$. Writing the odd integer as $2m+1$ ($m\in\mathbb{Z}$, pairing $m$ and $-1-m$) and the even as $2j$ ($j\in\mathbb{Z}$) gives $2e^{-u/2}B(e^{-2u})$ per parity choice, hence $S^2 = 4e^{-u/2}B$. By Fourier expansion of the smooth $1$-periodic function $s \mapsto \sum_{k\in\mathbb{Z}} e^{-u(k+s)^2}$ evaluated at $s=1/2$, $S = \sqrt{\pi/u}\, W$, yielding $u e^{-u/2} B = \frac{\pi}{4}W^2$ and $C^2 = \frac{4}{\pi} H/W^2$.
  - Verified numerically in referee_numeric.py to $\le 6.66 \times 10^{-16}$.

---

### Claim 5 — Strict Monotonicity of $C(r)$ for Elongated Ellipses ($0 < u \le 2/5$) (§5)
- **Verdict:** CORRECT (**PROVED** and **COMPUTED**)
- **Statement:** On $0 < u \le 2/5$, $H'(u) < -0.06$, $W(u) > 1/2$, $|W'(u)| < 10^{-6}$, $0 < H(u) < 1.05$, hence $(C^2)'_u = \frac{4}{\pi W^2}(H' - 2HW'/W) < 0$ and $C'(r) > 0$.
- **Proof & Verification:**
  - Bounds $25/8 < \pi < 22/7$: independently verified in referee_exact.py via 4 and 5 terms of $4(\arctan(1/2)+\arctan(1/3))$ ($3.14085056 > 3.125$ and $3.14174120 < 3.14285714$).
  - Hyperbolic bounds on $0 < u \le 2/5$: $\sinh u/u \le 1 + \frac{u^2}{6(1-u^2/20)} \le 1 + 5/186 < 1.03$; integrating gives $M = \cosh u \le 1 + 1.03u^2/2 \le 1.0824 < 1.09$; hence $f < \sqrt{M} < \sqrt{1.09} < 1.05$.
  - $f'/f = \frac{1}{2}\tanh u - \frac{M-\sinh(u)/u}{\sinh u} \le (\frac{1}{2} - \frac{1}{3\cdot 1.03})u = \frac{109}{618}u < 0.18 u$ (using $M-\sinh(u)/u = \sum_{k\ge 1} \frac{2k}{(2k+1)!}u^{2k} \ge u^2/3$ and $\tanh u \le u$), so $f' < 1.05\cdot 0.18\cdot 0.4 = 0.0756 < 0.08$.
  - For $R$: $M - c \ge M - 1 = 2\sinh^2(u/2) > 0$ on $(0,2/5]$, so $R$ is $C^\infty$ on $(0,\infty)\times\mathbb{R}$ and differentiation under the integral sign is valid on every compact subinterval of $(0,\infty)$. Bound:
    $$0 \le -\frac{R'}{R} \le \frac{1}{2}\tanh u + \frac{\sinh u}{2\sqrt{2M}\sqrt{M-1}} = \frac{1}{2}\tanh u + \frac{\cosh(u/2)}{2\sqrt{M}} \le \frac{u}{2} + \frac{\cosh(u/2)}{\sqrt{2}} < 0.94$$
    (minor observation: the exact simplification $\frac{\cosh(u/2)}{2\sqrt{M}}$ is tighter than $\frac{\cosh(u/2)}{\sqrt{2}}$ by a factor of $\sqrt{2M} > \sqrt{2}$, so the paper's bound holds strictly; also $\cosh(u/2) = \sqrt{(M+1)/2} < \sqrt{1.045}$, giving $0.2 + \sqrt{1.045/2} \approx 0.9228 < 0.94$).
  - Since $M - c \le M + 1 < 2M$, $R > \frac{1}{4\sqrt{M}} > \frac{1}{4\sqrt{1.09}} \approx 0.2395 > 0.23$, so $(uR)' = R(1 - u(-R'/R)) > 0.23(1 - 0.94\cdot 0.4) = 0.14352 > 0.14$, giving $H' = f' - \langle (uR)'\rangle < 0.08 - 0.14 = -0.06$.
  - For $W$: $Y = \pi^2/u > (25/8)^2/(2/5) = 3125/128 > 24$, $p = e^{-Y} < e^{-24} < 16^{-8} < 1/16$ (from $e^3 > \sum_{k=0}^4 3^k/k! = 16.375 > 16$). Alternating convergence gives $1/2 < 1-2p \le W \le 1$, and uniform convergence of the derived series on $(0,2/5]$ gives
    $$|W'| \le \frac{2Y^2}{\pi^2}\sum_{n\ge 1} n^2 p^n = \frac{2Y^2 p(1+p)}{\pi^2(1-p)^3} < \frac{2\cdot 24^2\cdot 16^{-8}\cdot(17/16)}{(25/8)^2(15/16)^3} \approx 3.54 \times 10^{-8} < 10^{-6}.$$
  - Since $0 < H \le f < 1.05$, $H' - 2HW'/W < -0.06 + 4.2\times 10^{-6} < 0$. As $du/dr = -2/(r^2-1) < 0$, $C'(r) > 0$.
  - Every intermediate inequality was also checked numerically on a 400-point grid of $u \in (0,2/5]$ in referee_numeric.py.

---

### Claim 6 — Comparison $C(r) > I(r)$ on $0 < u \le 2/5$ and Limits as $r\to\infty$ (§6)
- **Verdict:** CORRECT (**PROVED** and **COMPUTED**)
- **Statement:** For $0 < u \le 2/5$, $C(r)^2 > L(x) = I(r)^2$; as $u \downarrow 0$ ($r\to\infty$), $C(r) \to 2/\sqrt{\pi}$ and $I(r) \to 2/\sqrt{\pi}$; consequently $1 < I(r) < C(r) < 2/\sqrt{\pi}$ for all $r > 1$.
- **Proof & Verification:**
  - $R(u,\theta) \le R(0,\theta) = \frac{1}{2(1+|\sin(\theta/2)|)} \le 1/2$ decreases in $u$ for every $\theta$. With $v=\theta/2$, $\langle R(0,\theta)\rangle = \frac{1}{\pi}\int_0^{\pi/2}\frac{dv}{1+\sin v} = \frac{1}{\pi}[\tan v - \sec v]_0^{\pi/2} = \frac{1}{\pi} < \frac{8}{25}$.
  - Squaring the §5 bound $\sinh u/u \le 1 + \frac{125}{744}u^2$ on $0 < u \le 2/5$ gives $(\sinh u/u)^2 \le 1 + \left(\frac{250}{744} + \left(\frac{125}{744}\right)^2\frac{4}{25}\right)u^2 = 1 + \frac{47125}{138384}u^2 < 1 + \frac{7}{20}u^2$ (note: this step is verified in referee_exact.py; it was not separately asserted in bounds.py).
  - Expanding $((1+u^2/16)^2(1+7u^2/20) - 1)/u^2 = \frac{19}{40} + \frac{61}{1280}u^2 + \frac{7}{5120}u^4$, this increasing polynomial evaluates to $0.48266 < 1/2$ at $u^2 = 4/25$, so $(1+u^2/16)^2(1+7u^2/20) \le 1+u^2/2 \le M$, giving $f \ge 1 + u^2/16$ and $H \ge 1 + u^2/16 - 8u/25$.
  - Since $b_n^2 \ge 0$ and $x^n \le x^2$ for $n\ge 2$, $L \le 1 + x/4 + (4/\pi - 5/4)x^2$. As $0 < W \le 1$ and $1 + x/4 - 5x^2/4 = (1-x)(1+5x/4) \ge 0$ on $[0,1]$, replacing $\pi$ by $22/7$ in $\frac{\pi}{4}(1+x/4-5x^2/4)+x^2$ gives $\frac{\pi}{4}W^2 L \le \frac{11}{14} + \frac{11}{56}e^{-2u} + \frac{1}{56}e^{-4u}$.
  - Setting $J(u) = 1 + \frac{u^2}{16} - \frac{8}{25}u - \frac{11}{14} - \frac{11}{56}e^{-2u} - \frac{1}{56}e^{-4u}$, we verified $J(0)=0$, $J''(u) = \frac{1}{8} - \frac{11}{14}e^{-2u} - \frac{2}{7}e^{-4u} \le \frac{1}{8} - \frac{11}{70} - \frac{2}{175} < 0$ on $[0,2/5]$ (via $e^{-2u} \ge 1-2u \ge 1/5$), and substituting $e^{-4/5} < 9/20$ gives $J(2/5) > 479/112000 > 0$ (exact equality for the substituted value verified in referee_exact.py). Strict concavity on $[0,2/5]$ yields $J(u) > 0$ for all $u \in (0,2/5]$, hence $C^2 > L$.
  - As $u \downarrow 0$: $f \to 1$, $0 \le u\langle R\rangle \le u/2 \to 0$, and $1-2e^{-\pi^2/u} \le W \le 1 \implies W \to 1$, so $C(r) \to 2/\sqrt{\pi}$. Together with strict increase from $1$ on $[1,\infty)$ and $I(r)<C(r)$ for $r>1$, this completes the Theorem in §1.

---

### Claim 7 — Corrected Fourth-Order Expansion at the Circle (§7)
- **Verdict:** CORRECT (**PROVED** and **COMPUTED**)
- **Statement:** With $\delta = r - 1$,
  $$C(1+\delta) = 1 + \frac{\delta^2}{32} - \frac{\delta^3}{32} + \frac{9}{256}\delta^4 + O(\delta^5), \qquad I(1+\delta) = 1 + \frac{\delta^2}{32} - \frac{\delta^3}{32} + \frac{3}{128}\delta^4 + O(\delta^5).$$
  The fourth-order coefficient $9/256$ exceeds the printed $7/200$ in Barrett–Edholm `(5.28b)` (both preprint p. 26 and journal p. 35) by $1/6400$; the local comparison $9/256 > 3/128$ still holds.
- **Proof & Verification:**
  - Formal power series verified both by hand and in referee_exact.py (through $\delta^6$):
    - $A(x) = 1 + \frac{9}{4}x + \frac{121}{64}x^2 + O(x^3)$, $B(x) = 1 + 2x + x^2 + O(x^3)$,
    - $C^2(x) = 1 + \frac{1}{4}x + \frac{25}{64}x^2 + O(x^3)$, $C(x) = 1 + \frac{1}{8}x + \frac{3}{16}x^2 + O(x^3)$,
    - $I(x) = \sqrt{L(x)} = 1 + \frac{1}{8}x + 0\cdot x^2 + \frac{1}{512}x^3 + O(x^4)$,
    - Substituting $x = \delta^2/(2+\delta)^2 = \frac{1}{4}\delta^2 - \frac{1}{4}\delta^3 + \frac{3}{16}\delta^4 + O(\delta^5)$ yields
      $$C(1+\delta) = 1 + \frac{1}{32}\delta^2 - \frac{1}{32}\delta^3 + \frac{9}{256}\delta^4 - \frac{5}{128}\delta^5 + \frac{1021}{32768}\delta^6 + O(\delta^7),$$
      $$I(1+\delta) = 1 + \frac{1}{32}\delta^2 - \frac{1}{32}\delta^3 + \frac{3}{128}\delta^4 - \frac{1}{64}\delta^5 + \frac{321}{32768}\delta^6 + O(\delta^7),$$
      with $\frac{9}{256} - \frac{7}{200} = \frac{225-224}{6400} = \frac{1}{6400}$.
  - Independent numerical check directly from the Hardy space Gram–Schmidt computation in referee_numeric.py: evaluating $(C(1+\delta) - (1 + \delta^2/32 - \delta^3/32 + c_4\delta^4))/\delta^5$ at $\delta = 0.05, 0.02, 0.01, 0.005$ gives:
    - With $c_4 = 9/256$: $-0.03753433, -0.03844418, -0.03875344, -0.03893774 \to -5/128 = -0.03906250$.
    - With $c_4 = 7/200$: $-0.03440933, -0.03063168, -0.02312817, -0.00767386$ (diverging as $+\frac{1}{6400\delta}$).

---

### Claim 8 — Abstract, Reproducibility Package, and Negative Controls (§8)
- **Verdict:** CORRECT (**COMPUTED**)
- **Verification:**
  - Every sentence in the Abstract is supported by the proved results (for noncircular ellipses in general, similarity maps any ellipse to $\mathcal{E}_r$ with $r>1$, preserving $\Lambda$ by Möbius invariance in Theorem 1.8(3) of the source).
  - Read-only verification confirmed all 7 entries of SHA256SUMS, exact stdout match of programs/bounds.py with output/bounds.txt and programs/geometry.py with output/geometry.txt, and all three negative controls (`multiplicity`, `printed`, `nome`) failing with the exact expected `AssertionError` messages.

---

## What Failed

No claim, proof step, quantifier, boundary estimate, source reference, or computation failed. (Two benign observations were noted above: in §5 the upper bound $\frac{\sinh u}{2\sqrt{2M}\sqrt{M-1}} \le \frac{\cosh(u/2)}{\sqrt{2}}$ is looser than the exact $\frac{\cosh(u/2)}{2\sqrt{M}}$ by $\sqrt{2M}$ while remaining strictly true; and in §6 the elementary squaring step $(\sinh u/u)^2 \le 1 + 7u^2/20$ is not separately asserted in bounds.py but holds with margin $47125/138384 < 7/20$.)

## What I Did Not Check

1. **In-place execution of run_checks.sh:** Because the release directory is read-only and `run_checks.sh` creates a temporary directory (`.check.XXXXXXXX`) inside it, I did not execute `run_checks.sh` directly; instead I performed the equivalent SHA-256, output-diff, and negative-control checks read-only (`python3 -B`) from the working folder.
2. **Source paper's general background theorems:** I did not re-prove Barrett and Edholm's general theorems on Lipschitz domains (Theorem 1.8 / 3.22 Möbius invariance, Theorem 3.3 continuity at $\infty$, Proposition 2.12 Szegő transformation law) or Jacobi's identity $\vartheta_1'(0,q) = \vartheta_2(0,q)\vartheta_3(0,q)\vartheta_4(0,q)$ cited from Whittaker and Watson, although I did independently verify both $\kappa(\mathcal{E}_r) = (r+1)/2$ analytically and $S_+(0,0)$ in `(5.25)` both analytically (via the ellipse-to-disk conformal map) and numerically to $\le 2.8 \times 10^{-16}$ from the $L^2(\mathcal{E}_r, d\sigma)$ definition.
3. **Literature search logs in §8:** I did not audit the external repository, archive, or OEIS search records described in §8.
4. **Formal machine-checked proof:** No Lean/Coq/Isabelle formalization was attempted or checked.
