# Referee report on *Minimum degree for Fourier decay of powers of a finite Blaschke product*, version 1

> *Editorial note (2026-12-29, added on publication).* Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote this report on a draft of [AMR-2026-349](../papers/minimum-blaschke-degree/paper.md), version 1. A separate OpenAI Codex (model gpt-6.2-sol) session, the same kind of system as the author, checked the sources and overlap with earlier work. The original run log identifies Google Gemini as referee. This batch uses the same filename pattern for both systems. See the reviewer column in the review index. The reviewer checked the construction and decay argument. The overlap reviewer expanded all 48 examples independently. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `1d1b4bae7db43031963799d69d175e6d7d46c785e6836e197be61849d0bc7b95`.

CORRECT

## Verdict by Claim

1. **Source match and problem statement (Section 1 & Section 6)** — **CORRECT** (**PROVED** / verified against source)
   - **Reason:** The quoted question, definition of finite Blaschke product ($B(z) = \prod_{j=1}^m (z-\lambda_j)/(1-\bar\lambda_j z)$ with $0 < |\lambda_j| < 1$, counting repetitions, unimodular factor irrelevant), norm $\|\widehat{B^n}\|_{\ell^\infty}$, estimate (2.1), and summary of Theorem 2 match Borichev–Fouchet–Zarouf 2401.17520.pdf (pp. 1–5) verbatim. Substituting delay $\Delta = m + 2a$ and order $m$ into J. O. Smith's Thiran all-pass formula gives $r_k$ verbatim.
   - **How checked:** Downloaded and read pages 1–6 and Section 5 of `arXiv:2401.17520v1` directly; checked the Thiran coefficient formula from Smith's *Physical Audio Signal Processing*.

2. **Phase-contact characterization $\|\widehat{B^n}\|_{\ell^\infty} \asymp n^{-1/M}$ (Section 2)** — **CORRECT** (**PROVED**)
   - **Reason:** Both the upper bound (arc decomposition at zeros of $\psi''$ and midpoints, sublevel-set measure bound, integration by parts with monotone reciprocal derivative) and the Fejér-kernel lower bound are complete and hold for all $n \ge 1$ with no boundary failures. Nonmonomials satisfy $M \ge 3$ and match the index of [1, Theorem 1]; monomials have constant phase speed and Fourier supremum $1$.
   - **How checked:** Verified every analytic step and constant by hand (including the integration-by-parts bound $2/(n\delta) \le 3/(n\delta)$, automatic $h < \pi$, Fejér tail bound $\pi/(Jh) \le 1/12$, and vanishing of negative frequencies by analyticity).

3. **Degree lower bound $m \ge \lfloor N/2 \rfloor$ and equality-case invariant $I = \Im(c_0 c_2 \overline{c_1}^2) = 0$ (Section 3)** — **CORRECT** (**PROVED**)
   - **Reason:** The representation $B = P/P^*$ (valid even with zeros at the origin), the phase identity $\psi(\theta+t) - \psi(\theta) - \beta t = 2\arg G(t)$, the Vandermonde bound $L(\theta) \le q - 1 \le 2m + 1$, and the even-derivative Vandermonde inversion forcing $d_k \in \mathbb{R}$ and hence $I = 0$ whenever $L(\theta) = 2m+1$ ($m \ge 2$) are airtight.
   - **How checked:** Re-derived every identity by hand and checked edge cases (coinciding frequencies $\pm(k+b)$, zeros at $0$, monomials, $m \ge 2$).

4. **Main Theorem: attainment $m_{\min}(N) = \lfloor N/2 \rfloor$ for all $N \ge 6$ (Sections 1 & 4)** — **CORRECT** (**PROVED**)
   - **Reason:** For $m = \lfloor N/2 \rfloor \ge 3$ (indeed for all $m \ge 2$, covering $N \ge 4$), $u = 2m+1-N \in \{0,1\}$, and $a = 2^{-m-3}$, Rouché's theorem places all $m$ roots of $P$ in $\mathbb{D}$, $c_m \ne 0$ excludes $0$, the Lagrange-interpolation moment identities yield $G(0) > 0$ and $L(0) = 2m+1-u = N$, and for $u = 1$ the identity $I = -2x_1 r_2 r_1^2 \ne 0$ excludes $L(\theta) = 2m+1$ globally, giving $M = N$.
   - **How checked:** Re-proved every algebraic identity and inequality by hand; independently verified all identities for $1 \le m \le 12$ in exact rational arithmetic, verified $\psi'(t)$ by direct formal power series (without Cayley transform or $G(t)$) for $2 \le m \le 10$, found high-precision roots and scanned $0, 2\pi)$ for $2 \le m \le 4$, and computed $\|\widehat{B^n}\|_{\ell^\infty}$ directly via FFT for $N \in \{4, 5, 6, 7\}$ in [verify_independent.py.

5. **Explicit cubics $P_6, P_7$ at $m = 3, a = 1/4$ (Section 4)** — **CORRECT** (**PROVED** and **COMPUTED**)
   - **Reason:** The scaled integer polynomials $P_6, P_7$ match the formula for $m = 3, a = 1/4, u \in \{1, 0\}$; the rounded tail bounds $1461 < 1716 = \Re c_0 < |c_0|$ and $187 < 429$ rigorously prove both disk containment and $G(0) > 0$, while the moment and invariant-$I$ arguments apply verbatim.
   - **How checked:** Verified exact coefficients, integer square-root bounds, exact derivatives $\psi'(0) = 7/2$ and $|\psi^{(N)}(0)| = 27027/512$, exact roots in $\mathbb{D}\setminus\{0\}$, exact over-$\mathbb{Q}$ squarefreeness of the residual factor of $\psi''$, and direct FFT decay of $\|\widehat{B^n}\|_{\ell^\infty}$ up to $n = 2048$.

6. **Exact computational checks (Section 5, check.py, check.txt)** — **CORRECT** (**COMPUTED**)
   - **Reason:** Every algebraic formula in Section 5 (Cayley transform, $V/W$, reciprocal coordinate $s^{4m-2}(V'W-VW')(1/s)$ at infinity, Gauss's-lemma mod-$p$ squarefreeness criterion, ceiling-sqrt dominance check) is mathematically valid and faithfully implemented in `programs/check.py`. The finite checks are not used in the proof.
   - **How checked:** Audited every line of `programs/check.py`, verified primality of its three moduli ($10^9+7, 10^9+9, 998244353$), and independently re-implemented and passed all 48 cases ($2 \le m \le 24$, both parities, plus both extra cubics) using independent primes in verify_m24.py and exact over-$\mathbb{Q}$ `sympy` squarefree factorization for $2 \le m \le 8$ plus the cubics.

---

## Complete Proofs (Verified)

### 1. Equivalence of (2.1) with $M = N$ (**PROVED**)

Let $B(z) = \eta \prod_{j=1}^m \frac{z-\lambda_j}{1-\bar\lambda_j z}$ with $|\eta| = 1$ and $|\lambda_j| < 1$. Write $B(e^{it}) = e^{i\psi(t)}$ with continuous real $\psi$. Then $\psi'(t) = \sum_{j=1}^m \frac{1-|\lambda_j|^2}{|e^{it}-\lambda_j|^2} > 0$ is real analytic and $2\pi$-periodic, and $\psi''$ is real analytic, $2\pi$-periodic, and has mean zero. If $\psi'' \equiv 0$, then $\psi'(t) = m$ identically, so $B(e^{it}) = e^{i\psi(0)} e^{imt}$ on $|z|=1$ and hence $B(z) = e^{i\psi(0)} z^m$ by the identity theorem, giving $\|\widehat{B^n}\|_{\ell^\infty} = 1$.

Otherwise $\psi''$ is non-identically-zero with finitely many (at least two) zeros per period. Define $L(\theta) = \mathop{\mathrm{ord}}\nolimits_{t=0}[\psi(\theta+t) - \psi(\theta) - t\psi'(\theta)]$ and $M = \max_\theta L(\theta) \ge 3$; at a zero of $\psi''$ of multiplicity $s \ge 1$ we have $L(\theta) = s + 2$, and elsewhere $L(\theta) = 2$.

- **Upper bound:** Split $[0, 2\pi]$ at all zeros of $\psi''$ and one interior point between each consecutive pair. Each resulting compact arc $I$ has exactly one zero $\xi$ of $\psi''$ (at one endpoint), so $\psi'$ is strictly monotone on $I$. Near $\xi$, $|\psi''(t)| = |t-\xi|^s g(t)$ with $s \le M-2$ and $g > 0$ continuous on $I$. Since $|t-\xi| \le |I|$, there exists $c_1 > 0$ with $|\psi''(t)| \ge c_1 |t-\xi|^{M-2}$ on $I$. For any subinterval $[u, u+h] \subset I$ (translating $\xi$ to $0$ and reflecting if needed),
  $$|\psi'(u+h) - \psi'(u)| = \int_u^{u+h} |\psi''(t)|\,dt \ge \frac{c_1}{M-1}\bigl((u+h)^{M-1} - u^{M-1}\bigr) \ge \frac{c_1}{M-1} h^{M-1}.$$
  For any $k \in \mathbb{Z}$ and $\delta > 0$, monotonicity implies $E = \{t \in I : |\psi'(t) - k/n| \le \delta\}$ is empty or a closed interval of length $h$ satisfying $\frac{c_1}{M-1} h^{M-1} \le 2\delta$, hence $|E| \le C \delta^{1/(M-1)}$. Its complement $I \setminus E$ consists of at most two intervals $[a, b]$ on which $\phi'(t) = n\psi'(t) - k$ is monotone, of constant sign, and satisfies $|\phi'(t)| \ge n\delta$. Integrating by parts,
  $$\left|\int_a^b e^{i\phi(t)}\,dt\right| \le \frac{1}{|\phi'(b)|} + \frac{1}{|\phi'(a)|} + \int_a^b \left|\frac{d}{dt}\frac{1}{\phi'(t)}\right|\,dt = \frac{1}{|\phi'(b)|} + \frac{1}{|\phi'(a)|} + \left|\frac{1}{\phi'(b)} - \frac{1}{\phi'(a)}\right| \le \frac{2}{n\delta} < \frac{3}{n\delta}.$$
  Summing over the finitely many arcs and setting $\delta = n^{-(M-1)/M}$ gives $\|\widehat{B^n}\|_{\ell^\infty} \lesssim n^{-1/M}$ for all $n \ge 1$.

- **Lower bound:** Pick $\theta$ with $L(\theta) = M$, and let $k \in \mathbb{Z}_{\ge 0}$ be a nearest integer to $n\psi'(\theta)$, so $|n\psi'(\theta) - k| \le \frac{1}{2}$. By Taylor's theorem, with $A = \frac{1}{M!}\max_{\mathbb{R}}|\psi^{(M)}| > 0$,
  $$|\Phi(t)| := |n(\psi(\theta+t) - \psi(\theta)) - kt| \le n A |t|^M + \tfrac{1}{2}|t|.$$
  Fix $c > 0$ small enough that $A c^M + \frac{1}{2} c \le \pi/3$ (which automatically implies $c < 2\pi/3 < \pi$). For $n \ge 1$ and $h = c n^{-1/M} < \pi$, $|\Phi(t)| \le \pi/3$ on $[-h, h]$. Let $J = \lceil 12\pi / h \rceil$ and consider the Fejér kernel
  $$K_J(t) = J^{-1}\left|\sum_{r=0}^{J-1} e^{irt}\right|^2 = \sum_{|j| < J}\left(1 - \frac{|j|}{J}\right) e^{ijt} = J^{-1}\frac{\sin^2(Jt/2)}{\sin^2(t/2)}.$$
  Its normalized mass is $\frac{1}{2\pi}\int_{-\pi}^\pi K_J(t)\,dt = 1$. Since $|\sin(t/2)| \ge |t|/\pi$ on $[-\pi, \pi]$, $K_J(t) \le \pi^2/(Jt^2)$, so
  $$\frac{1}{2\pi}\int_{h \le |t| \le \pi} K_J(t)\,dt \le \frac{1}{\pi}\int_h^\pi \frac{\pi^2}{Jt^2}\,dt = \frac{\pi}{J}\left(\frac{1}{h} - \frac{1}{\pi}\right) < \frac{\pi}{Jh} \le \frac{1}{12}.$$
  Because $\cos\Phi(t) \ge \frac{1}{2}$ on $[-h, h]$ and $\cos\Phi(t) \ge -1$ elsewhere,
  $$\mathop{\mathrm{Re}}\nolimits\left(\frac{1}{2\pi}\int_{-\pi}^\pi e^{i\Phi(t)} K_J(t)\,dt\right) \ge \frac{1}{2}\cdot\frac{11}{12} - \frac{1}{12} = \frac{3}{8} > \frac{1}{3}.$$
  On the other hand, expanding $K_J$ and substituting $s = \theta + t$ gives
  $$\left|\frac{1}{2\pi}\int_{-\pi}^\pi e^{i\Phi(t)} K_J(t)\,dt\right| = \left|\sum_{|j|<J}\left(1 - \frac{|j|}{J}\right) e^{i(k-j)\theta} \widehat{B^n}(k-j)\right| \le J\|\widehat{B^n}\|_{\ell^\infty},$$
  since $\widehat{B^n}(\ell) = 0$ for $\ell < 0$ by holomorphicity of $B^n$ on $\overline{\mathbb{D}}$ and $\sum_{|j|<J}(1 - |j|/J) = J$. Thus $\|\widehat{B^n}\|_{\ell^\infty} > 1/(3J) \gtrsim n^{-1/M}$. Hence $\|\widehat{B^n}\|_{\ell^\infty} \asymp n^{-1/M}$, so (2.1) holds iff $M = N$.

### 2. Lower bound $m \ge \lfloor N/2 \rfloor$ and equality-case invariant (**PROVED**)

Write $B = P/P^*$ up to a unimodular constant, where $P(z) = \sum_{k=0}^m c_k z^{m-k}$ has all $m$ roots in $\mathbb{D}$ (allowing zeros at $0$), $c_0 \ne 0$, and $P^*(z) = \sum_{k=0}^m \bar c_k z^k = z^m \overline{P(1/\bar z)}$. On $|z|=1$, $P(e^{is}) \ne 0$ and $B(e^{is}) = e^{ims} F(s)/\overline{F(s)}$ (up to a unimodular constant) with $F(s) = e^{-ims}P(e^{is}) = \sum_{k=0}^m c_k e^{-iks}$.

Fix $\theta \in \mathbb{R}$, set $\beta = \psi'(\theta)$ and $b = (\beta - m)/2 \in \mathbb{R}$, and choose $|\eta| = 1$ so that $G(0) > 0$, where
$$G(t) = \eta e^{-ibt} F(\theta+t) = \sum_{k=0}^m d_k e^{-i(k+b)t}, \qquad d_k = \eta c_k e^{-ik\theta}.$$
Then $e^{i(\psi(\theta+t) - \psi(\theta) - \beta t)} = \frac{B(e^{i(\theta+t)})}{B(e^{i\theta})} e^{-i(m+2b)t} = \frac{G(t)}{\overline{G(t)}} = e^{2i\arg G(t)}$ near $t = 0$. Since both sides vanish continuously at $t = 0$, $\psi(\theta+t) - \psi(\theta) - \beta t = 2\arg G(t) = 2\arctan(\Im G(t)/\Re G(t))$ near $t = 0$. Because $\Re G(0) = G(0) > 0$ and $\Im G(0) = 0$, $\mathop{\mathrm{ord}}\nolimits_{t=0}(2\arg G) = \mathop{\mathrm{ord}}\nolimits_{t=0}(\Im G)$.

If $\Im G \equiv 0$, then $\psi'' \equiv 0$ locally and hence everywhere by real analyticity, so $B$ is a monomial. Otherwise $\Im G(t) = \frac{1}{2i}\sum_{k=0}^m (d_k e^{-i(k+b)t} - \bar d_k e^{i(k+b)t})$ is a nonzero exponential sum with $q \le 2m+2$ distinct frequencies among $\pm(k+b)$ ($0 \le k \le m$) and nonzero coefficients. If derivatives of orders $0, \dots, q-1$ vanished at $0$, the coefficients would satisfy a homogeneous $q \times q$ Vandermonde system with distinct nodes, contradiction. Hence $L(\theta) \le q - 1 \le 2m + 1$ for every $\theta$, giving
$$N = M \le 2m + 1 \implies m \ge \lceil(N-1)/2\rceil = \lfloor N/2 \rfloor.$$

If $L(\theta) = 2m+1$ at some $\theta$, then necessarily $q = 2m+2$, so all $2m+2$ frequencies $\pm(k+b)$ are distinct, which implies the $m+1$ numbers $(k+b)^2$ ($0 \le k \le m$) are pairwise distinct. Taking even derivatives of $\Im G(t) = \sum_{k=0}^m ((\Im d_k)\cos((k+b)t) - (\Re d_k)\sin((k+b)t))$ at $t = 0$ gives
$$0 = (-1)^j (\Im G)^{(2j)}(0) = \sum_{k=0}^m (\Im d_k)\bigl((k+b)^2\bigr)^j \qquad (0 \le j \le m).$$
By Vandermonde invertibility, $\Im d_k = 0$ for all $0 \le k \le m$. For $m \ge 2$, since $d_0 d_2 \overline{d_1}^2 = |\eta|^4 c_0 c_2 \overline{c_1}^2 = c_0 c_2 \overline{c_1}^2$, this forces $I := \Im(c_0 c_2 \overline{c_1}^2) = 0$.

### 3. Attainment for all $N \ge 6$ (and $N \ge 4$) (**PROVED**)

Let $m = \lfloor N/2 \rfloor \ge 2$ and $u = 2m + 1 - N \in \{0, 1\}$. Set $a = 2^{-m-3}$, $x_k = k + a$, $y_k = x_k^2$,
$$r_k = (-1)^k \binom{m}{k} \prod_{j=0}^m \frac{j+2a}{k+j+2a}, \qquad c_k = r_k(1 + i u x_k), \qquad P(z) = \sum_{k=0}^m c_k z^{m-k}.$$
Then $r_0 = 1$, $|c_0| \ge \Re c_0 = 1$, and $c_m \ne 0$ (all factors in $r_m$ are positive).

- **Zeros in $\mathbb{D} \setminus \{0\}$:** For $k \ge 1$, the $j \ge 1$ factors in $r_k$ lie in $(0,1)$, so $|r_k| \le \binom{m}{k}\frac{2a}{k+2a}$. Since $|1 + i u x_k| \le 1 + x_k = 1 + k + a \le 2k + a < 2(k + 2a)$, we get $|c_k| \le 4a\binom{m}{k}$ and
  $$\sum_{k=1}^m |c_k| \le 4a(2^m - 1) = 2^{-m-1}(2^m - 1) < \frac{1}{2} < 1 \le |c_0|.$$
  By Rouché's theorem on $|z|=1$, all $m$ roots of $P$ lie in $\mathbb{D}$, and $P(0) = c_m \ne 0$ excludes $0$. Reflection sends the roots of $P^*$ outside $\overline{\mathbb{D}}$, so $B = P/P^*$ has exact degree $m$ and all zeros in $\mathbb{D}\setminus\{0\}$ (up to the unimodular factor $c_0/\bar c_0$).

- **Exact contact $L(0) = N$:** Let $w_k = \prod_{j \ne k}(y_k - y_j)^{-1}$. Factoring $y_k - y_j = (k-j)(k+j+2a)$ gives
  $$w_k^{-1} = (-1)^{m-k} k!(m-k)!\,\frac{\prod_{j=0}^m(k+j+2a)}{2x_k}, \qquad \frac{w_k}{w_0} = \frac{w_0^{-1}}{w_k^{-1}} = \frac{x_k}{a} r_k,$$
  so $r_k x_k = a w_k / w_0$. Comparing the coefficient of $Y^m$ in the Lagrange interpolation of $Y^j$ ($0 \le j \le m$) at $y_0, \dots, y_m$ gives $\sum_{k=0}^m w_k y_k^j = \delta_{jm}$. Therefore $S_j := \sum_{k=0}^m r_k x_k^{2j+1} = \frac{a}{w_0}\sum_{k=0}^m w_k y_k^j$ satisfies $S_j = 0$ for $0 \le j < m$ and $S_m = a/w_0 \ne 0$.

  Set $G(t) = \sum_{k=0}^m c_k e^{-ix_k t}$, removing the candidate slope $m + 2a$. Since $S_0 = 0$ and $\sum_{k=1}^m |r_k| \le \sum_{k=1}^m |c_k| < \frac{1}{2} < r_0 = 1$, we have $\Im G(0) = u S_0 = 0$ and $\Re G(0) > \frac{1}{2} > 0$. For $H(t) = \Im G(t) = \sum_{k=0}^m r_k(u x_k \cos(x_k t) - \sin(x_k t))$,
  $$H^{(2j)}(0) = (-1)^j u S_j, \qquad H^{(2j+1)}(0) = (-1)^{j+1} S_j.$$
  Thus $H^{(r)}(0) = 0$ for $0 \le r < 2m + 1 - u$ and $H^{(2m+1-u)}(0) \ne 0$. Since $\psi(t) - \psi(0) - (m+2a)t = 2\arg G(t)$ near $t = 0$ vanishes to order $2m + 1 - u = N \ge 4$, differentiating once confirms $\psi'(0) = m + 2a$, and hence $L(0) = N$.

- **Global maximum $M = N$:** For $u = 0$, $L(0) = 2m+1$ attains the universal upper bound of Section 3. For $u = 1$, the only possible larger value elsewhere is $L(\theta) = 2m+1$, which would require $I = \Im(c_0 c_2 \overline{c_1}^2) = 0$. Because $x_0 = x_1 - 1$ and $x_2 = x_1 + 1$,
  $$(1+ix_0)(1+ix_2) = (1+ix_1)^2 + 1 \implies (1+ix_0)(1+ix_2)(1-ix_1)^2 = (1+x_1^2)^2 + 1 - x_1^2 - 2ix_1.$$
  Using $r_0 = 1$, we obtain $I = -2 x_1 r_2 r_1^2 \ne 0$ (since $m \ge 2$ implies $r_1, r_2 \ne 0$ and $x_1 = 1 + a > 0$). Thus $L(\theta) \le 2m$ everywhere, so $M = N$.

---

## Complete Examples and Independent Computational Verification (**COMPUTED**)

### Explicit degree-3 examples for $N = 6$ and $N = 7$ ($m = 3, a = 1/4$)

With $m = 3$ and $a = 1/4$, the Thiran weights are $(r_0, r_1, r_2, r_3) = (1, -1/3, 1/11, -5/429)$. Scaling by $1716$ ($u = 1$) and $429$ ($u = 0$) gives:
$$P_6(z) = (1716 + 429i)z^3 - (572 + 715i)z^2 + (156 + 351i)z - (20 + 65i),$$
$$P_7(z) = 429z^3 - 143z^2 + 39z - 5.$$

- **Disk and $G(0) > 0$ bounds (verified exact):**
  - For $P_6$: $|-572-715i| = 143\sqrt{41} < 143\cdot 7 = 1001$, $|156+351i| = 39\sqrt{97} < 39\cdot 10 = 390$, $|-20-65i| = 5\sqrt{185} < 5\cdot 14 = 70$, sum $1461 < 1716 = \Re c_0 < |c_0|$, and $G(0) = 1280 > 0$.
  - For $P_7$: $143 + 39 + 5 = 187 < 429 = c_0$, and $G(0) = 320 > 0$.
- **Direct phase-derivative series** (verify_independent.py):
  - $P_6$: $\psi'(0) = 7/2$, $\psi''(0) = \dots = \psi^{(5)}(0) = 0$, $\psi^{(6)}(0) = 27027/512 \ne 0$; exact over-$\mathbb{Q}$ Cayley check gives $\mathop{\mathrm{ord}}\nolimits_0 = 4$, $\mathop{\mathrm{ord}}\nolimits_\infty = 0$, and squarefree residual polynomial.
  - $P_7$: $\psi'(0) = 7/2$, $\psi''(0) = \dots = \psi^{(6)}(0) = 0$, $\psi^{(7)}(0) = -27027/512 \ne 0$; exact over-$\mathbb{Q}$ Cayley check gives $\mathop{\mathrm{ord}}\nolimits_0 = 5$, $\mathop{\mathrm{ord}}\nolimits_\infty = 1$, and squarefree residual polynomial.
- **Direct root-based & FFT verification** ($n \in \{64, 128, 256, 512, 1024, 2048\}$, negative-frequency aliasing $< 10^{-12}$):
  - $P_6$: roots have moduli in $[0.257768, 0.481694]$, 2 other simple zeros of $\psi''$ on $(0, 2\pi)$ with $\min|\psi'''| \approx 1.067$, and $n^{1/6}\|\widehat{B^n}\|_{\ell^\infty} \in [0.469, 0.531]$ (consistent with the stationary-phase value $0.456$ at $k = 7n/2$).
  - $P_7$: roots have moduli in $[0.183764, 0.251841]$, 1 other simple zero of $\psi''$ on $(0, 2\pi)$ with $|\psi'''| \approx 0.857$, and $n^{1/7}\|\widehat{B^n}\|_{\ell^\infty} \in [0.613, 0.628]$ (consistent with $0.557$ at $k = 7n/2$).

### Independent family verification summary

- verify_independent.py: verified all Section 4 identities in exact rational arithmetic for $1 \le m \le 12$ ($u=0$ for $m=1$, $u \in \{0,1\}$ for $m \ge 2$), independent formal power series of $\psi'(t)$ for $2 \le m \le 10$, exact over-$\mathbb{Q}$ squarefreeness of the residual factor of $\psi''$ for $2 \le m \le 8$, 50-digit root finding and circle scans for $2 \le m \le 4$, and direct FFT decay for $N \in \{4, 5, 6, 7\}$.
- verify_m24.py: independently verified all 48 cases ($2 \le m \le 24$, both parities, plus both extra cubics) from scratch using exact integer arithmetic and independent primes ($10^9+21, 10^9+33, 10^9+87$) in 0.13 s.

---

## What Failed

Nothing failed. No error, missing case, faulty quantifier, boundary failure, or source discrepancy was found in paper.md or check.py.

## What I Did Not Check

1. **Journal full text of [1]:** Checked the source against `arXiv:2401.17520v1` (2401.17520.pdf), not the paywalled IMRN publication (`10.1093/imrn/rnae199`).
2. **In-place execution of `run_checks.sh` and `SHA256SUMS`:** Did not execute `run_checks.sh` in the read-only release directory (it creates a temporary directory `./verify.XXXXXXXX` in place) and did not recompute the SHA-256 checksums in `SHA256SUMS` on disk; instead audited `programs/check.py` line by line and independently reproduced all 48 cases in our working folder.
3. **Literature-search claims (Section 6):** Did not re-run or verify the literature/archive search scope reported in Section 6.
4. **Scope of independent computations beyond $m \le 24$:** Direct exact over-$\mathbb{Q}$ squarefreeness was run for $2 \le m \le 8$, direct formal power series of $\psi'(t)$ for $2 \le m \le 10$, numerical root finding and circle scans for $2 \le m \le 4$, FFT Fourier-coefficient decay for $N \in \{4, 5, 6, 7\}$ up to $n = 2048$, and independent mod-$p$ squarefree checks for $2 \le m \le 24$ (plus the two extra cubics).
5. **Formalization:** No machine-checked formal proof (e.g., Lean/Coq) was constructed.
