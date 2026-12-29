# Referee report on *Lebesgue constants for three random Leja rules*, version 1

> *Editorial note (2026-12-29, added on publication).* Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote this report on an earlier draft of [AMR-2026-360](../papers/random-leja-bounds/paper.md), version 1. A separate OpenAI Codex (model gpt-6.2-sol) session, the same kind of system as the author, checked the sources and overlap with earlier work and reviewed the repairs. The original run log identifies Google Gemini as referee. This batch uses the same filename pattern for both systems. See the reviewer column in the review index. The referee found an extra distance factor in the tail integral. The overlap reviewer verified the corrected pair integral, proposal budgets and quadrature reduction. The full revision and the added attributions received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: \`119bab40dd1fbf3bb42baea97f1eedc6b8dd17a0a00fb782f9720697b9f1024b\`.

WRONG

## 1. Results and Per-Claim Verdicts

Below are the main referee findings first (each marked **PROVED**, **COMPUTED**, or **OPEN**), followed by per-claim verdicts (**CORRECT** / **GAP** / **WRONG**) covering all claims in paper.md, programs/finite.py, programs/radial.py, output/finite.txt, and output/radial.txt.

### Core Referee Findings

1. **Counterexample to the displayed formula and proof step for $C_n$ in §5.2 — PROVED and COMPUTED (Claim verdict: WRONG).**
   - In paper.md, the displayed formula for the tail constant $C_n$ writes $V(x_{\widehat b})$ instead of $V(x_{\widehat a, \widehat b}) := \prod_{0 \le i < j < n;\, i,j \notin \{a,b\}} |x_j - x_i|$ (with empty product $1$ for $n \le 3$), and paper.md asserts that the scaled density tends to $|v| W(x^{ab}) V(x_{\widehat b}) D_*^2$.
   - This double-counts the factor $D_* = \prod_{k \ne a,b} |x_a - x_k|$ because $V(x_{\widehat b}) = D_* V(x_{\widehat a, \widehat b})$. The true limit of the scaled density is $|v| W(x^{ab}) V(x_{\widehat a, \widehat b}) D_*^2 = |v| W(x^{ab}) V(x_{\widehat b}) D_*$, so the printed formula for $C_n$ is **strictly false for every $n \ge 3$** (it matches only at $n = 2$, where $D_* = 1$).
   - **Concrete counterexample ($n=3$, exact sampling):** §5.2's printed formula gives $C_3^{\text{printed}} = \frac{17}{4} + 12\int_0^1 \frac{y(1+y)^2}{2+y^3}\,dy \approx 11.2123368$, which contradicts the paper's own §5.3 formula $C_3 = 7 + 12\int_0^1 \frac{(1+y)^2}{2+y^3}\,dy \approx 19.1084201$ (where $V(x_{\widehat b}) = |y|$ was silently omitted) and our independent raw Monte Carlo ($t^2\Pr(M_3>t) = 19.20 \pm 2.77$ at $t=400$).
   - **Concrete counterexample ($n=4$, exact sampling):** §5.2's printed formula gives $C_4^{\text{printed}} \approx 18.2277$ ($4 C_4^{\text{printed}} \approx 72.911$), whereas the corrected formula gives $C_4 \approx 83.3366$ ($4 C_4 \approx 333.346$). Direct integration of the exact joint density at $t = 10^5$ yields $t^2\Pr(M_4>t) = 80.31 \pm 1.73$ and $t^2\Pr(\Lambda_4>t) = 332.33 \pm 4.94$, confirming the corrected formula and refuting the printed one by $>35\sigma$.

2. **Repaired formula for $C_n$ and validity of Theorem 3 — PROVED and COMPUTED.**
   - Replacing $V(x_{\widehat b})$ by $V(x_{\widehat a, \widehat b})$ on paper.md and paper.md completely repairs the proof of Theorem 3, preserving finiteness and strict positivity of $C_n$ for all $n \ge 2$, the ratio $4$ between the $\Lambda_n$ and $M_n$ tails, and the moment threshold $p < 2$.

3. **Validity of Theorems 1 and 2, the disproof of Pouchol [1] Lemma 4.2 / Theorem 4.1 / Proposition 4.1, and §5.1 / §5.3 — PROVED and COMPUTED.**
   - Checked line by line against the source paper arXiv:2406.11499v1 (downloaded to pouchol_2406.11499v1.pdf) and via independent scripts verify_section5_bug.py, verify_theorems_1_to_4.py, and verify_all_clean.py.

4. **Polynomial growth of $\Lambda_n$ for Exact and MH rules on the uniform interval — OPEN.**
   - As stated in paper.md, almost-sure polynomial growth of $\Lambda_n$ for exact random Leja points and MH points on $[-1,1]$ remains open.

---

### Per-Claim Verdicts

| Claim / Section | Verdict | Status | Reason and How Checked |
|---|---|---|---|
| **Abstract** (paper.md) | **GAP** | PROVED | Three issues: (1) "We compute its tail constant..." refers to §5.2's formula, which is false for all $n \ge 3$; (2) the first two sentences omit the budget assumption $N_j \ge c_0 j^2\log(j+1)$ for MH and RM on $[-1,1]$ (false for fixed budgets such as $N_j=1$); (3) "For all three rules we give a summable failure probability at a deterministic threshold" is ambiguous—Theorem 2 proves it for MH and RM only on the uniform interval (not general $K$), and for RM the deterministic threshold is $\exp(O(\log^2 n))$, not polynomial. Checked by comparing every sentence against Theorems 1–3. |
| **§1 Definitions & alignment with [1]** (paper.md) | **CORRECT** | PROVED | Verified verbatim against pouchol_2406.11499v1.pdf: §1.4 quote (p. 7), Definition 1.1 (p. 2), Definition 2.1 / (2) (pp. 2, 9), MH (4)/(11) (pp. 3, 12), RM (5)/(12) (pp. 3, 16), and (H1)–(H6) (pp. 7–8, 14). Full support is equivalent to (H2) on compact metric $K$. Tie-breaking by first occurrence for RM legitimately fixes an unstated tie case in [1, p. 16] (e.g., circle centered at $Z_0$). |
| **Theorem 1 (Mesh counterexample)** (paper.md) | **CORRECT** | PROVED & COMPUTED | Verified every bound: $|X|<1$, ratio $b_{k+1}/b_k \le 1/16$ (giving injectivity of sign map and atomlessness), $|X-q_J|\le 2/(J+1)$ (full support), proposal count $< 2^{4m+4}$, Borel–Cantelli tail $2^{4-2m}$, pigeonhole $6m\,2^{\lfloor m/2\rfloor} < 2^m - 1$ for $m \ge 13$, gap bound $\frac{8}{15(4^{h+1})^2 A_{4^{h+1}}} < \frac{1}{(n-1)^2 A_n}$, and Markov's inequality. Independently checked exact rational dyadic inequalities for $m=14\dots 120$ and direct cardinal blow-up in verify_theorems_1_to_4.py. |
| **§2 Comparison with [1] (disproof of Thm 4.1, Prop 4.1, Lemma 4.2, and repair)** (paper.md) | **CORRECT** | PROVED & COMPUTED | Verified directly in pouchol_2406.11499v1.pdf: Lemma 4.2 (p. 15) explicitly calls $\sigma \mapsto e^{-N_n\sigma}$ "concave" (it is convex), reversing Jensen; Theorem 4.1 (p. 16) assumes only (H1),(H2),(H4),(H5),(H6) and Proposition 4.1 (p. 17) assumes only (H2),(H5) on finite unions of intervals, both omitting (H3). Verified the $e^{-1/(1-x)}$ counterexample to Lemma 4.2 analytically and numerically ($j=60,80,100$) in verify_theorems_1_to_4.py, and verified the lower-ball-mass repair $p e^{-cN\delta^s}$. |
| **Theorem 2 & §3.1 (Sampling to product quality)** (paper.md) | **CORRECT** | PROVED | Checked Doeblin minorization $P(x, \cdot) \ge m\pi(\cdot)$ and stationarity $\pi P = \pi$ giving $\Pr(B_j > u \mid \mathcal{F}_j) \le L_j/u + e^{-N_j/L_j}$; RM bound $\mu\{w \ge m/2\} \ge m/2 \ge 1/(2L_j)$; $P^k$ trick giving $\mu\{|P| \ge \frac12 \|P\|\} \ge 1/L_{kj} - 2^{-k} \asymp j^{-r}\log^{-r}(j+1)$ (works also at $r=0$); Borel–Cantelli and exact union bound; uniform interval $H_j = j^2, L_j = 8j^2$. |
| **§3.2 (Whole-prefix probability estimate on $[-1,1]$)** (paper.md) | **CORRECT** | PROVED & COMPUTED | Checked $s_b \le 2j b^{1/j}$ via $\|\pi_j\| \le 2^j$; checked Remez-type bound $1-s_b \ge \frac{1}{16}\min\{1,\log^2(1/b)/j^2\}$ using $t_0=\min E, t_j=\max E$, Chebyshev alternation, and $\cosh x \ge 1+x^2/2$; checked MH last-$k$-proposals stopping-time + invariant-measure induction $\delta_{x_0}P^{m'} \le \delta_{x_0} + m'(w\,d\mu/b)$; checked all three cases ($A\log n \le j$, $j < A\log n \le 2j\log(2j)$, and $> 2j\log(2j)$) plus initial stages including $N_j=0$. Verified numerically on adversarial polynomials and 200 adversarial Markov chains in verify_theorems_1_to_4.py and verify_all_clean.py. |
| **§4 preamble & §4.1 (Deterministic conversion on lines and circles)** (paper.md) | **CORRECT** | PROVED & COMPUTED | Checked Taylor separation $\delta \ge \log(1+1/B)/H \ge 1/(2HB)$, inversion/rotation identity $|1-X/y| = |u-v|/\sqrt{u^2+c^2}$ with $\sqrt{u^2+c^2} \ge \max(1,|u|) \ge \max(1/4,|u|)$, all three phases (including $|u|<1/4$, $v=0$, $\log(3/10) \approx -1.20397 < -6/5$, and $1+v/a \le (v/b)(1+b/a)$), update count $O(\log(4R))$, and deterministic polynomial exponent $D$ when only finitely many $B_j$ exceed a constant. Tested on 640 line and circle configurations (including diameter-1 circles hitting $|u|<1/4$ and $v=0$) with 0 violations in verify_theorems_1_to_4.py. |
| **§4.2 (General planar sets)** (paper.md) | **CORRECT** | PROVED & COMPUTED | Checked $V(F) \le n! B^n V(X)$, Fekete separation $(\log 2)/H > 4\rho$, $|L_k'(F_i)| = D_i/(D_k|F_i-F_k|)$ giving $D_{\max} \le H D_{\min}$, circle interaction bounds $\log\max(\rho,d) \le I(\nu_{z_1},\nu_{z_2}) \le \log\max(2\rho,d)$ (exact $\log d$ for $d \ge 2\rho$, $\log\rho$ for $d=0$), Frullani + Gaussian PSD proof of $-I \succeq 0$ on zero-mass combinations, and Cauchy–Schwarz derivation of $\log|\ell_{i,n}(z)| \le C\sqrt{n}\log(8nHB)$. Verified circle bounds and PSD numerically to $10^{-10}$ in verify_all_clean.py. |
| **Theorem 3 statement & §5.1 (Joint density for Exact and MH with $N_j \ge j+1$)** (paper.md) | **CORRECT** | PROVED & COMPUTED | Checked generalized Hölder bound on $\int w^{-\beta}d\mu$ uniformly over the closed cube $[-1,1]^j$ for $1/(j+1) < \beta < 1/j$, induction $g_k \le C'_k w^{\min(1,k\beta)}$, rejection term vanishing for $k = N_j - 1 \ge j$ since $(j+1)\beta > 1$, $L^{1+\epsilon}$ uniform integrability of $g_k/w$ since $1 - j\beta < 1/(j+1) < 1/j$, and lower bound $g_{N_j}/w \ge 1$ from $\min(1, w(y)/w(x)) \ge w(y)$. |
| **§5.2 (Localization proof & displayed formula for $C_n$)** (paper.md) | **WRONG** | PROVED & COMPUTED | The domination argument, coordinate Jacobians, bounded convergence, and $\epsilon\downarrow 0$ limit are all correct, **except** line 272 wrongly writes the limiting scaled density as $|v| W(x^{ab}) V(x_{\widehat b}) D_*^2$ instead of $|v| W(x^{ab}) V(x_{\widehat a, \widehat b}) D_*^2$, making the displayed formula for $C_n$ on lines 240–244 false for all $n \ge 3$ (extra factor $D_*$ inside every integral). Refuted analytically and numerically at $n=3$ and $n=4$ in verify_section5_bug.py and verify_all_clean.py. |
| **§5.3 (Examples: $n=2$ and $n=3$)** (paper.md) | **CORRECT** | PROVED & COMPUTED | All formulas in §5.3 are individually true ($M_2=1+1/R$, $\Lambda_2=1+2/R$, one-step MH $\Pr(R<s) = s^2(1+\frac12\log(1/s))$, $I_2(y)=(2+|y|^3)/3$, and $C_3 = 7 + 12\int_0^1 \frac{(1+y)^2}{2+y^3}\,dy$), and match our independent calculations and Monte Carlo. However, the $C_3$ calculation silently drops $V(x_{\widehat b}) = |y|$ and therefore contradicts §5.2's displayed formula. |
| **§6 Checks, `programs/`, `output/`, `SHA256SUMS`** (paper.md) | **CORRECT** (minor unstated justification in `radial.py`) | PROVED & COMPUTED | Verified all 7 SHA-256 hashes in SHA256SUMS and reproduced output/finite.txt and output/radial.txt byte-for-byte. Verified the rational bracket for $C_3$, all radial density and quadratic-extrema formulas in §6. Minor gap in programs/radial.py: for `lebesgue=True` at $u=-v$, the code drops the branch $F > (t-1)/2$ from $\Lambda_3 = 1 + 2\max(D,F)$ without explanation; we prove below this is exact for all $t \ge 2$ (hence valid at $t=10^4, 10^6$). |

---

## 2. Complete Proofs and Complete Examples

### 2.1 Disproof of the Printed Formula in §5.2 and Proof of the Corrected Formula (PROVED)

Let $x = (x_0, x_1, \dots, x_{n-1}) \in [-1,1]^n$ with $x_0 = 0$ fixed and $n \ge 2$. Write
$$V(x) = \prod_{0 \le i < j < n} |x_j - x_i|.$$
Fix $0 \le a < b < n$, let $x_{\widehat b}$ denote the $(n-1)$-tuple obtained by deleting $x_b$, let $x_{\widehat a, \widehat b}$ denote the $(n-2)$-tuple obtained by deleting both $x_a$ and $x_b$, and set
$$D_* = \prod_{k \ne a, b} |x_a - x_k|, \qquad V(x_{\widehat a, \widehat b}) = \prod_{\substack{0 \le i < j < n \\ i,j \notin \{a,b\}}} |x_j - x_i|$$
(with the empty product equal to $1$ when $n \le 3$).

Splitting the pairs in $V(x)$ into (i) $\{a,b\}$, (ii) $\{b,k\}$ with $k \notin \{a,b\}$, (iii) $\{a,k\}$ with $k \notin \{a,b\}$, and (iv) $\{i,j\}$ disjoint from $\{a,b\}$ gives the exact identity
$$V(x) = |x_b - x_a| \left(\prod_{k \ne a, b} |x_b - x_k|\right) \left(\prod_{k \ne a, b} |x_a - x_k|\right) V(x_{\widehat a, \widehat b}).$$
Meanwhile, deleting only $x_b$ leaves groups (iii) and (iv):
$$V(x_{\widehat b}) = \left(\prod_{k \ne a, b} |x_a - x_k|\right) V(x_{\widehat a, \widehat b}) = D_* V(x_{\widehat a, \widehat b}).$$
Now set $x_b = x_a + v/t$ with $v \ne 0$ fixed and retained coordinates $x_{\widehat b}$ fixed with distinct entries. As $t \to \infty$, $\prod_{k \ne a, b} |x_b - x_k| \to D_*$, and $t |x_b - x_a| = |v|$, so the scaled joint density satisfies
$$t W(x) V(x) = |v| W(x) \left(\prod_{k \ne a,b} |x_b - x_k|\right) D_* V(x_{\widehat a, \widehat b}) \xrightarrow[t\to\infty]{} |v| W(x^{ab}) V(x_{\widehat a, \widehat b}) D_*^2 = |v| W(x^{ab}) V(x_{\widehat b}) D_*.$$
Comparing with paper.md, which claims the limit is $|v| W(x^{ab}) V(x_{\widehat b}) D_*^2$, the printed expression differs by an extra multiplicative factor $D_*$.

Integrating $|v|$ over $\{|v| < H_*/D_*\}$ (for $M_n$) or $\{|v| < 2H_*/D_*\}$ (for $\Lambda_n$), where $H_* = \|(u - x_a)\prod_{k\ne a,b}(u - x_k)\|_{[-1,1]}$, uses $\int_{-L}^L |v|\,dv = L^2$. The factor $D_*^2$ cancels against $1/D_*^2$, yielding the **corrected formula**
$$C_n = \sum_{0 \le a < b < n} \int_{[-1,1]^{n-2}} W(x^{ab}) V(x_{\widehat a, \widehat b}) \left\|(u - x_a)\prod_{k\ne a,b}(u - x_k)\right\|^2 \prod_{\substack{1 \le k < n \\ k \ne b}} dx_k,$$
and $\lim_{t\to\infty} t^2\Pr(\Lambda_n > t) = 4 C_n$.

Since $W$ is continuous and strictly positive on $[-1,1]^{n-1}$, $V(x_{\widehat a, \widehat b})$ is bounded and strictly positive a.e. on $[-1,1]^{n-2}$, and $H_* \in (0, 2^{n-1}]$, every summand is finite and strictly positive. For every $n \ge 3$, $D_* = \prod_{k \ne a,b} |x_a - x_k|$ is not identically $1$ (in fact on $[-1,1]^{n-2}$ it is positive and strictly differs from $1$ on a set of positive measure; for $n=3$, $D_* = |y| < 1$ a.e. on $[-1,1]$), so the printed formula in paper.md is strictly wrong for every $n \ge 3$ (specifically strictly smaller than $C_3$ at $n=3$ since $|y| < 1$ a.e.). $\square$

---

### 2.2 Complete Concrete Counterexamples and Numerical Confirmations (PROVED and COMPUTED)

#### Example 1: $n = 3$, Exact Random Leja Points on $[-1,1]$ with $Z_0 = 0$
Here $x_0 = 0$, $I_1 = 1$, $I_2(x_1) = (2 + |x_1|^3)/3$, so $W(x_1, x_2) = 3/(2 + |x_1|^3)$. For every pair $(a, b) \in \{(0,1), (0,2), (1,2)\}$, there is a single retained free variable $y \in [-1,1]$, $H_* = \|u(u-y)\|_{[-1,1]} = 1 + |y|$, $V(x_{\widehat a, \widehat b}) = 1$, and $D_* = V(x_{\widehat b}) = |y|$.
- **Printed §5.2 formula** (including $V(x_{\widehat b}) = |y|$):
  - Pair $(0,1)$: $\int_{-1}^1 \frac{3}{2}|y|(1+|y|)^2\,dy = 3\int_0^1 (y + 2y^2 + y^3)\,dy = 3\left(\frac12 + \frac23 + \frac14\right) = \frac{17}{4} = 4.25$.
  - Pairs $(0,2)$ and $(1,2)$ combined: $2 \int_{-1}^1 \frac{3}{2+|y|^3}|y|(1+|y|)^2\,dy = 12\int_0^1 \frac{y(1+y)^2}{2+y^3}\,dy \approx 6.9623368073$.
  - Total: $C_3^{\text{printed}} \approx 11.2123368073$ (41.32% too small).
- **Corrected §5.2 formula (= §5.3 formula, with $V(x_{\widehat a, \widehat b}) = 1$)**:
  - Pair $(0,1)$: $\int_{-1}^1 \frac{3}{2}(1+|y|)^2\,dy = 3\int_0^1 (1+y)^2\,dy = 7$.
  - Pairs $(0,2)$ and $(1,2)$ combined: $12\int_0^1 \frac{(1+y)^2}{2+y^3}\,dy \approx 12.1084200731$.
  - Total: $C_3 = 7 + 12\int_0^1 \frac{(1+y)^2}{2+y^3}\,dy \in (19.108420073080938917,\, 19.108420073080938918)$ (independently verified in exact rational arithmetic in verify_section5_bug.py).
- **Independent raw Monte Carlo** ($4 \times 10^5$ draws by exact piecewise CDF inversion of $|\pi_j|$, no radial simplification):
  - $t = 100$: $t^2\Pr(M_3>t) = 19.93 \pm 0.71$, $t^2\Pr(\Lambda_3>t) = 80.58 \pm 1.42$.
  - $t = 200$: $t^2\Pr(M_3>t) = 18.10 \pm 1.35$, $t^2\Pr(\Lambda_3>t) = 80.50 \pm 2.84$.
  - $t = 400$: $t^2\Pr(M_3>t) = 19.20 \pm 2.77$, $t^2\Pr(\Lambda_3>t) = 72.80 \pm 5.40$ (vs $4 C_3 \approx 76.43$).

#### Example 2: $n = 4$, Exact Random Leja Points on $[-1,1]$ with $Z_0 = 0$
Using $36\times 36$ Gauss–Legendre quadrature over $[-1,1]^2$ in verify_section5_bug.py and direct exact-density integration over the 6 closest-pair cells at $t = 10^5$ ($8{,}000$ samples/pair) in verify_all_clean.py:

| Pair $(a,b)$ | Printed §5.2 (buggy) | Corrected §5.2 | Direct $t^2\Pr_{ab}(M_4>10^5)$ | Direct $t^2\Pr_{ab}(\Lambda_4>10^5)$ |
|---:|---:|---:|---:|---:|
| $(0,1)$ | $3.8241$ | $15.8979$ | $14.92 \pm 0.77$ | $62.39 \pm 2.22$ |
| $(0,2)$ | $3.2800$ | $14.1718$ | $13.41 \pm 0.71$ | $56.19 \pm 2.03$ |
| $(0,3)$ | $3.0074$ | $13.4156$ | $12.87 \pm 0.71$ | $55.90 \pm 2.10$ |
| $(1,2)$ | $2.1014$ | $13.2823$ | $12.44 \pm 0.71$ | $52.49 \pm 2.05$ |
| $(1,3)$ | $3.0074$ | $13.7513$ | $13.59 \pm 0.69$ | $53.38 \pm 1.96$ |
| $(2,3)$ | $3.0074$ | $12.8176$ | $13.08 \pm 0.64$ | $51.98 \pm 1.73$ |
| **Total** | **$18.2277$** | **$83.3366$** | **$80.31 \pm 1.73$** | **$332.33 \pm 4.94$** |

(For $\Lambda_4$: $4 C_4^{\text{corrected}} = 333.346$ vs $4 C_4^{\text{printed}} = 72.911$; raw Monte Carlo at $t=150$, $N=150{,}000$, also gave $t^2\Pr(M_4>150) = 72.15 \pm 3.29$ and $t^2\Pr(\Lambda_4>150) = 271.35 \pm 6.38$, far above the printed values.)

#### Example 3: $n = 2$, MH with $N_1 = 1$ vs $N_1 = 2$ (PROVED and COMPUTED)
For $K=[-1,1]$, $Z_0 = 0$, $w(x) = |x|$, the radial density $g_k(r)$ on $[0,1]$ starts at $g_0(r) = 1$, gives $g_1(r) = \frac32 r - r\log r$ (so $\Pr(|Z_1|<s) = s^2(1 + \frac12\log(1/s))$, confirming §5.3), and for $N_1 = 2 = j+1$:
$$\frac{g_2(r)}{r} = \frac{g_1(r)}{r} \cdot \frac{r}{2} + \int_0^1 \min\!\left(\frac{1}{r},\frac{1}{u}\right) g_1(u)\,du \xrightarrow[r\to 0^+]{} 0 + \int_0^1 \left(\frac{3}{2} - \log u\right) du = \frac{5}{2}.$$
Hence $W(0,0) = \frac{1}{2} \cdot \frac{5}{2} = \frac{5}{4}$ and $C_2^{\text{MH}(N_1=2)} = \frac{5}{4} = 1.25$, confirming the sharpness of $N_j \ge j+1$ in Theorem 3 (numerically matched in verify_section5_bug.py).

---

### 2.3 Verification of the Unstated Omission in `programs/radial.py` (PROVED)

In paper.md, for $n=3$, $u=-v \in (-1,0)$, and $d=(1+s)/s^2$, $\Lambda_3 = 1 + 2\max(D, F)$ with $D = d(1-sv)/v$ and $F = 1/(4v(1+v))$. In programs/radial.py, `edges(s, t, True)` only solves $D > (t-1)/2$ and omits $F > (t-1)/2$.

**Proof that this is valid for all $t \ge 2$:** If $t \ge 2$ and $F = \frac{1}{4v(1+v)} > \frac{t-1}{2} \ge \frac12$, then $v(1+v) < \frac12$, so $v < \frac{\sqrt{3}-1}{2} < \frac12$. For all $s \in (0,1]$ and $v \in (0, \frac12)$, we have $d = \frac{1+s}{s^2} \ge 2$ and $1 - sv > 1 - \frac12 = \frac12$, so
$$D = \frac{d(1-sv)}{v} > \frac{2 \cdot \frac12}{v} = \frac{1}{v} > \frac{1}{4v(1+v)} = F > \frac{t-1}{2}.$$
Thus $\{F > (t-1)/2\} \subseteq \{D > (t-1)/2\}$ for all $t \ge 2$ (including $t = 10^4, 10^6$). $\square$

---

### 2.4 Summary of Independent Verification of Theorems 1 and 2 (PROVED and COMPUTED)

- **Theorem 1 & Lemma 4.2 counterexample:** All inequalities in Theorem 1 hold exactly (including $6m 2^{\lfloor m/2\rfloor} < 2^m - 1$ for $m \ge 13$ and $\frac{8}{15(4^{h+1})^2 A_{4^{h+1}}} < \frac{1}{(n-1)^2 A_n}$ since $2(h+1) \ge m+1 \implies 4^{h+1} \ge 2^{m+1} > n$). For Pouchol's Lemma 4.2 counterexample with density $\propto e^{-1/(1-x)}$ ($C \approx 0.6532877$), at $j=80$ Lemma 4.2 asserts success probability $\ge 0.999996$, whereas hitting $[1-2/j,1]$ in $j^4$ draws has probability $< 10^{-16}$, and on the complement $\frac{1}{2-e^{2/j}}\max_k |P(X_k)| \le 0.3751 < 1 = \|P\|$.
- **§3.2 Remez & MH block bounds:** Taking $t_0 = \min E$, $t_j = \max E$, and $t_k \in E$ at cumulative length $u_k$ gives $t_k \le h+u_k$ and $|t_k - t_r| \ge |u_k - u_r|$, yielding $1-s_b \ge \frac{1}{16}\min\{1,\log^2(1/b)/j^2\}$. In the middle regime $j < A\log n \le 2j\log(2j)$, $\frac{j\log(j+1)}{\log(2j)} \ge 1$ for all $j \ge 1$, so $c_1 c_2 j^2\log(j+1) \ge \frac{c_1 c_2 A}{2}\log n \ge (p+2)\log n$ for $A \ge \frac{2(p+2)}{c_1 c_2}$. For MH, conditioning on the first hit $\tau$ in the last $k$ proposals gives $w(Z^{(\tau)}) \ge b$ unconditionally, and $\delta_{x_0}P \le \delta_{x_0} + w\,d\mu/b$ with invariant $w\,d\mu/b$ gives $\delta_{x_0}P^{m'}(\{w<a\}) \le m' a/b \le k a/b$.
- **§4.1 Online strategy on lines and circles:** Verified all phase transitions and bounds, including $\log(3/10) \approx -1.20397 < -6/5$ for $|u| < 1/4$ and $v=0$ on circles of diameter $1$ ($c=1$); 640 independent numerical trials had 0 step-bound violations and satisfied $\log|\ell_{i,n}(z)| \le \text{bound}$ throughout.
- **§4.2 Planar potential theory:** Verified $4\rho = (4nHB)^{-1} < (\log 2)/H$, exact cancellation of self-terms $\log\rho$ in $I(\nu_z - \nu_{X_i}, \mu_X) \ge \log|\ell_{i,n}(z)|$, and PSD of $-I$ via Frullani's integral + Gaussian monomial expansion.

---

## 3. What Failed

1. **In the reviewed paper:**
   - paper.md and paper.md: **WRONG** — $V(x_{\widehat b})$ appears instead of $V(x_{\widehat a, \widehat b})$, double-counting $D_* = \prod_{k\ne a,b}|x_a - x_k|$ and giving wrong values of $C_n$ for every $n \ge 3$ ($11.2123$ vs $19.1084$ at $n=3$; $18.2277$ vs $83.3366$ at $n=4$).
   - paper.md (Abstract): **GAP** — refers to the faulty §5.2 tail-constant calculation, omits the $N_j \ge c_0 j^2\log(j+1)$ budget requirements for MH/RM on $[-1,1]$, and leaves ambiguous the scope/threshold of "For all three rules we give a summable failure probability at a deterministic threshold."
   - programs/radial.py: omits the $F > (t-1)/2$ condition in `edges(s, t, True)` without proof (harmless for $t \ge 2$, as proved in §2.3).
2. **In my own first verification run (resolved):**
   - In the first run of verify_theorems_1_to_4.py, (a) testing $j=20$ in Lemma 4.2 asserted $1 - 3j^3 e^{-j/3} > 0.99$ before asymptotic onset ($j \ge 60$ is needed), (b) evaluating $s_b$ at $b = 10^{-8}, j = 1$ on a $40{,}001$-point grid suffered grid quantization ($2.5\times 10^{-5}$ vs $2\times 10^{-8}$), and (c) 2D $96\times 96$ trapezoidal quadrature at $d=0$ had $O(1/M)$ error on the diagonal $\log$ singularity. All three were fixed in verify_all_clean.py, after which every independent check passed.

---

## 4. What I Did Not Check

- I did not read references [2] (Andrievskii–Nazarov, arXiv:2111.04607) or [3] (Pouchol, arXiv:2607.01836v2), nor did I verify the bibliography/search-scope claims in paper.md.
- I did not check the numerical experiments or grid computations in Section 5 of Pouchol [1].
- I did not run direct numerical simulations of MH tails for $n \ge 3$ (I numerically tested MH tails only at $n=2$ for $N_1 = 1, 2$, and exact tails at $n = 3, 4$).
- I did not run long-horizon ($n \gg 100$) simulations of the infinite processes (Exact, MH, RM) or numerically test §4.2's $\sqrt{n}\log n$ bound on explicit 2D Fekete point sets for large $n$ (only the circle interaction bounds and PSD kernel $-I$ were numerically tested for §4.2).
- I did not check whether the condition $N_j \ge j+1$ in Theorem 3 is sharp for $j \ge 2$ (only proved sharpness at $j = 1$, where $N_1 = 1$ diverges logarithmically and $N_1 = 2$ converges to $C_2^{\text{MH}(2)} = 5/4$).
- No formal proof assistant (Lean/Coq/Isabelle) verification was performed.
