# Referee report on *Global solvability of the central bounded-kurtosis tail system*, version 1

> *Editorial note (2026-12-30, added on publication).* Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote this report on an earlier draft of [AMR-2026-406](../papers/kurtosis-tail-system/paper.md), version 1. The filename follows the common pattern for both systems. OpenAI Codex (model gpt-6.2-sol) prepared this publication copy. A separate OpenAI Codex session, the same kind of system as the author, reviewed the arguments and checked the sources and overlap with earlier work. The overlap reviewer checked the proof, tested five budgets by rational bisection and identified the earlier catalog entries. The text now credits them and records the search update. The publication edits received no further referee review. The referee’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This copy adds the publication heading, this note and a final newline where needed. The heading replaces the original heading where present. Progress lines are omitted where present, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `e29e1a231ca24521f27c0771e4e2e3f8402b6dd714e8da5bb46952d2212c0a06`.

CORRECT

## Summary of Referee Verdicts (Results First)

Reviewed artifacts (read-only): [paper.md](../papers/kurtosis-tail-system/paper.md), [README.md](../papers/kurtosis-tail-system/README.md), [run_checks.sh](../papers/kurtosis-tail-system/run_checks.sh), [SHA256SUMS](../papers/kurtosis-tail-system/SHA256SUMS), [check.py](../papers/kurtosis-tail-system/programs/check.py), [raw.py](../papers/kurtosis-tail-system/programs/raw.py), [check.txt](../papers/kurtosis-tail-system/output/check.txt), [raw.txt](../papers/kurtosis-tail-system/output/raw.txt).

Source consulted: [arxiv_2607_05226v2.pdf](https://arxiv.org/pdf/2607.05226v2) (Li, Han, Jiang, and Gao, *The Exact Worst-Case Tail Probability under Bounded Kurtosis*, arXiv:2607.05226v2, 7 July 2026).

Independent referee scripts written from the definitions:
- `referee_symbolic.py` (direct algebraic elimination from the raw equations of (S), symbolic identities, direct lexicographic Gröbner elimination in $(c,b,V)$, and exhaustive real-root enumeration inside, on, and outside the feasible set).
- `referee_numerical.py` (17,732-point regime-equivalence grid check, 60-digit scalar inversion and residual verification at 56 interior and boundary points, corner-limit and $t\downarrow 0$ sweeps, and independent primal linear programs via `scipy.optimize.linprog`).

| Claim | Verdict | Status | Summary of check |
|---|---|---|---|
| **C0. Source fidelity (Section 1 & Section 4 citations to [1])** | **CORRECT** | **PROVED** | Checked verbatim against [arxiv_2607_05226v2.pdf](https://arxiv.org/pdf/2607.05226v2): Assumption 2.1 (p. 8), $\S2$ notation (p. 9), Theorem 3.1(IIIb) (p. 10), System (S) and Proposition 3.5 ($\S3.4$, p. 13), open global-solvability remark ($\S6$, p. 20), Appendix D.4 and Proposition D.6 (pp. 35–38), and Table 7 (p. 55) all match identically. |
| **C1. Quartic reduction & unique negative atom $c$ (Section 2.1)** | **CORRECT** | **PROVED** | Proved analytically below and verified directly from $q'(b)=0, q(t)=q(b)=1$ without assuming the factorization in `referee_symbolic.py`. No extraneous branches exist under $0<t<b<c, \lambda_4>0$. |
| **C2. Lagrange weights & admissible interval $[a,d]$ (Section 2.2)** | **CORRECT** | **PROVED** | Proved analytically below and verified symbolically. Infeasibility for $t \ge 1/\sqrt{2}$ holds because $b>t$ is strict in (S), forcing $tc > 2t^2 \ge 1$ and hence $w_2 < 0$. |
| **C3. Strict increase of $K(t,b)$ & endpoint values $L(t), U(t)$ (Section 2.3)** | **CORRECT** | **PROVED** | Proved analytically below and verified symbolically and numerically; extending $\tau$ to $\ell \ge 1$ avoids any circularity in locating $\ell \in (\kappa_0, 3/2)$. |
| **C4. Main Theorem: exact feasibility set, uniqueness of (S), strict positivity = IIIb, endpoint zeros, $k_2>0$, tail equality set $\{t,b\}$, unique maximizing law with value $1-w_0$ (Section 1 & 2.4)** | **CORRECT** | **PROVED** | Proved analytically below (including uniqueness of the maximizing law at both boundary edges $\kappa=L(t)$ and $\kappa=U(t)$), cross-checked on 17,732 grid points, 56 high-precision solves ($<10^{-45}$ residual), exhaustive algebraic root checks, and 6 independent primal LPs in `referee_numerical.py`. |
| **C5. Regularity & boundary limits: real analyticity in IIIb, noncorner edge limits $C/s$ and $1/(1+t^2)$, corner $(1/\sqrt{2}, 3/2)$ bound & limits, $t\downarrow 0$ limit for $\kappa>\kappa_0$ (Section 2.4)** | **CORRECT** | **PROVED** | Proved analytically below and verified symbolically and numerically; corner limit carefully avoids claiming direction-independent limits for $(w_1, w_2)$. |
| **C6. Exact & numerical checks, irreducible sextics, Table 7 9-decimal values, and 7-equation solves (Section 3, `check.py`, `raw.py`, `output/`)** | **CORRECT** | **COMPUTED** | All `SHA256SUMS` pass; [check.py](../papers/kurtosis-tail-system/programs/check.py) and [raw.py](../papers/kurtosis-tail-system/programs/raw.py) reproduce [check.txt](../papers/kurtosis-tail-system/output/check.txt) and [raw.txt](../papers/kurtosis-tail-system/output/raw.txt) byte-for-byte. All three degree-6 irreducible polynomials were independently re-derived via direct lexicographic Gröbner elimination in $(c,b,V)$ without $r$-substitution in `referee_symbolic.py`, matching [check.txt](../papers/kurtosis-tail-system/output/check.txt) and [1, §3.4] character-for-character. |
| **C7. Abstract matches proved claims** | **CORRECT** | **PROVED** | Every sentence in the Abstract is directly supported by the Theorem and proof with no overstatement. |

---

## Complete Independent Proofs of Claims C1–C5

### C1. Quartic reduction and unique negative atom (`PROVED`)

Suppose $(w_0, w_1, w_2, b, c, k_2, \lambda_4)$ satisfies the quartic conditions of (S) with $0 < t < b < c$, $k_2 \ge 0$, $\lambda_4 > 0$:
$$q(x) = \lambda_4\big[(x^2 - c^2)^2 + k_2(x+c)^2\big], \qquad q(t) = q(b) = 1, \qquad q'(b) = 0.$$

1. **Necessity.** Direct differentiation gives
   $$q'(x) = 2\lambda_4(x+c)\big[2x(x-c) + k_2\big].$$
   Since $\lambda_4 > 0$ and $b + c > 0$, $q'(b) = 0$ holds if and only if $k_2 = 2b(c-b)$. Because $0 < b < c$, this forces $k_2 > 0$ strictly. Substituting $k_2 = 2b(c-b)$ into $q(t) - q(b)$ factors identically (verified in `referee_symbolic.py`) as
   $$q(t) - q(b) = -\lambda_4(b-t)^2\big(2c(c-b) - (b+t)^2\big).$$
   Since $\lambda_4 > 0$ and $b > t$, $q(t) = q(b)$ holds if and only if $2c(c-b) = (b+t)^2$. Equivalently, $q(x)-1$ has degree $4$, leading coefficient $\lambda_4$, zero $x^3$-coefficient, double root at $b$, and root at $t \neq b$, so $q(x)-1 = \lambda_4 f(x)$ where $f(x) = (x-b)^2(x-t)(x+2b+t)$ (the fourth root is $-(2b+t)$ because the roots sum to $0$). Differentiating gives $f'(x) = 2(x-b)(2x^2 + 2bx - (b+t)^2)$; since $(x+c)^2 \mid q(x)$, $q'(-c) = 0$, and $-c < 0 < b$, again $2c(c-b) = (b+t)^2$.

   The quadratic $g(y) = 2y(y-b) - (b+t)^2$ has $g(0) = -(b+t)^2 < 0$, $g(b+t) = t^2 - b^2 < 0$, and $g(2b+t) = (b+t)(3b+t) > 0$. Thus it has a unique positive root
   $$c = \frac{b + \sqrt{b^2 + 2(b+t)^2}}{2},$$
   which satisfies $b + t < c < 2b + t$. Finally, $q(-c) = 0$ and $q(x)-1 = \lambda_4 f(x)$ give
   $$\lambda_4 = -\frac{1}{f(-c)} = \frac{1}{(b+c)^2(c+t)(2b+t-c)} > 0.$$

2. **Sufficiency.** Conversely, for any $0 < t < b$, define $c, k_2, \lambda_4$ by the formulas above and set $P(x) = (x^2-c^2)^2 + k_2(x+c)^2$. Both $P$ and $f$ are monic quartics with zero cubic coefficient, so $\deg(P - f) \le 2$ and $\deg(P - f)' \le 1$. By construction $(P - f)'$ vanishes at the two distinct points $-c < 0 < b$, so $(P - f)' \equiv 0$, hence $P(x) - f(x) \equiv P(-c) - f(-c) = -f(-c) = 1/\lambda_4$. Multiplying by $\lambda_4$ yields $q(x) - 1 = \lambda_4 (x-b)^2(x-t)(x+2b+t)$. Thus:
   - $q(t) = q(b) = 1$ and $q'(b) = 0$;
   - for $x \ge t$, $x + 2b + t > 0$, so $q(x) \ge 1$ with equality on $[t, \infty)$ if and only if $x \in \{t, b\}$;
   - since $k_2 > 0$ and $\lambda_4 > 0$, $q(x) \ge 0$ on $\mathbb{R}$ with $q(x) = 0$ if and only if $x = -c$. $\square$

---

### C2. Lagrange weights and admissible interval (`PROVED`)

For any $0 < t < b < c$, the nodes $(-c, t, b)$ are strictly distinct. Applying the linear functional $p \mapsto \sum_{i=0}^2 w_i p(x_i)$ with moments $(m_0, m_1, m_2) = (1, 0, 1)$ to the quadratic Lagrange basis polynomials gives the unique solution
$$w_0 = \frac{1+tb}{(c+t)(c+b)}, \qquad w_1 = \frac{bc-1}{(c+t)(b-t)}, \qquad w_2 = \frac{1-ct}{(b+c)(b-t)}.$$
Since $c, b, t > 0$ and $b > t$, we always have $w_0 > 0$, while
$$w_1 \ge 0 \iff bc \ge 1, \qquad w_2 \ge 0 \iff tc \le 1,$$
with strict inequalities corresponding to $bc > 1$ and $tc < 1$.

Fix $t > 0$ and extend $c(t, b) = \frac{1}{2}\big(b + \sqrt{b^2 + 2(b+t)^2}\big)$ continuously to $b \ge t$, giving $c(t, t) = 2t$. Implicit differentiation of $2c^2 - 2bc = (b+t)^2$ gives
$$c_b = \frac{b+c+t}{2c-b}, \qquad c_b - 1 = \frac{2b+t-c}{2c-b} > 0 \quad (b \ge t),$$
since $2c - b = \sqrt{b^2 + 2(b+t)^2} > 0$ and $2b+t-c > 0$ (both for $b > t$ from C1 and at $b = t$ where $2b+t-c = t > 0$). Hence $b \mapsto c(t, b)$ is strictly increasing from $2t$ to $\infty$, and both $b \mapsto bc(t, b)$ and $b \mapsto tc(t, b)$ increase continuously and strictly from $2t^2$ to $\infty$.

- If $t \ge 1/\sqrt{2}$ (i.e., $2t^2 \ge 1$), then every $b > t$ has $tc(t, b) > 2t^2 \ge 1$, so $w_2 < 0$ and (S) has no solution.
- If $0 < t < 1/\sqrt{2}$ (i.e., $2t^2 < 1$), there exist unique $a > t$ and $d > t$ satisfying $a c(t, a) = 1$ and $t c(t, d) = 1$. At $b = a$, $t c(t, a) < a c(t, a) = 1 = t c(t, d)$, so $t < a < d$. Thus $w_0, w_1, w_2 \ge 0$ holds on $(t, \infty)$ if and only if $b \in [a, d]$, with all three weights strictly positive if and only if $b \in (a, d)$, only $w_1 = 0$ at $b = a$, and only $w_2 = 0$ at $b = d$. $\square$

---

### C3. Strict monotonicity of $K(t, b)$ and endpoint identification (`PROVED`)

Set $D = c - b - t$. On the support $\{-c, t, b\}$, $(X+c)(X-t)(X-b) = 0$ expands to
$$X^3 = -D X^2 + [c(b+t) - bt]X - cbt.$$
Taking expectations against the weights $(w_0, w_1, w_2)$ gives $m_3 = -D - cbt$. Multiplying by $X$ and taking expectations gives the fourth moment
$$K(t, b) = D(D + cbt) + c(b+t) - bt = b^2 + bt + t^2 + c(1 + bt)D,$$
where the second equality uses $D^2 + c(b+t) - bt = (c-b-t)^2 + c(b+t) - bt = c(c-b-t) + b^2 + bt + t^2$.

For fixed $t > 0$ and $b > t$: $D > 0$ (since $c > b+t$), $D_b = c_b - 1 > 0$, $c > 0$, $c_b > 0$, $1+bt > 0$, and $\partial_b(1+bt) = t > 0$. Therefore $\partial_b[c(1+bt)D] > 0$, so
$$K_b(t, b) > 2b + t > 3t > 0 \qquad (b > t).$$

At either endpoint $b \in \{a, d\}$, the two surviving atoms are $\{-1/y, y\}$ with $y = a$ at $b=a$ (where $c=1/a, w_1=0$) and $y = t$ at $b=d$ (where $c=1/t, w_2=0$). Their weights are $y^2/(1+y^2)$ and $1/(1+y^2)$, giving fourth moment $y^2 - 1 + y^{-2}$. Hence:
- Upper endpoint: $K(t, d) = t^2 - 1 + t^{-2} = U(t)$.
- Lower endpoint: let $\ell = K(t, a) = a^2 - 1 + a^{-2}$. Since $0 < a < c = 1/a$, we have $a < 1 < c$, so $\ell > 1$, $c - a = \sqrt{\ell - 1} = u(\ell)$, and $c + a = \sqrt{\ell + 3} = s(\ell)$, whence $a = B(\ell)$ and $c = C(\ell)$. Substituting into $(a+t)^2 = 2c(c-a) = u(\ell)(s(\ell)+u(\ell))$ and taking positive square roots yields
  $$t = \sqrt{u(\ell)(s(\ell)+u(\ell))} - B(\ell) = \tau(\ell),$$
  where $\tau(x) = \sqrt{u(x)(s(x)+u(x))} - B(x)$ is extended to all $x \ge 1$. On $[1, \infty)$, $u$ and $s$ strictly increase, so $B = 2/(s+u)$ strictly decreases and $\sqrt{u(s+u)}$ strictly increases; hence $\tau$ is continuous and strictly increasing on $[1, \infty)$. At $\kappa_0 = (3\sqrt{3}-3)/2$, $(s/u)^2 = (3\sqrt{3}+3)/(3\sqrt{3}-5) = 21+12\sqrt{3} = (3+2\sqrt{3})^2$, so $s/u = 3+2\sqrt{3}$, giving $(s+u)/u = 4+2\sqrt{3} = (s/u - 1)^2/4 = B^2/u^2$, hence $\tau(\kappa_0) = 0$. At $x = 3/2$, $u = 1/\sqrt{2}, s = 3/\sqrt{2}$, giving $B(3/2) = \tau(3/2) = 1/\sqrt{2}$. Since $0 < t < 1/\sqrt{2}$, $\ell = L(t)$ is the unique solution of $\tau(x) = t$ in $(\kappa_0, 3/2)$. $\square$

---

### C4. Main Theorem: feasibility, uniqueness, regime equivalence, and unique maximizing law (`PROVED`)

By C1–C3, for $t \ge 1/\sqrt{2}$ no solution of (S) exists. For $0 < t < 1/\sqrt{2}$, $b \mapsto K(t, b)$ maps $[a, d]$ continuously and strictly increasingly onto $[L(t), U(t)]$. Therefore (S) has a solution if and only if $0 < t < 1/\sqrt{2}$ and $L(t) \le \kappa \le U(t)$, and when solvable all 7 unknowns $(w_0, w_1, w_2, b, c, k_2, \lambda_4)$ are uniquely determined. All remaining qualitative statements of the Theorem ($w_1=0$ only at $\kappa=L(t)$, $w_2=0$ only at $\kappa=U(t)$, $k_2>0$, tail equality set $\{t, b\}$) follow immediately from C1–C2.

**Equivalence of strict feasibility and IIIb.** For $0 < t < 1/\sqrt{2}$: $L(t) \in (\kappa_0, 3/2)$, $U(t) > U(1/\sqrt{2}) = 3/2$ (as $U$ strictly decreases on $(0, 1]$), and $B(U(t)) = t$.
- If $0 < t < 1/\sqrt{2}$ and $L(t) < \kappa < U(t)$: when $\kappa > 3/2$, $B(\kappa) > B(U(t)) = t > 0$; when $\kappa \le 3/2$, $\kappa_0 < L(t) < \kappa \le 3/2$ and $\tau(\kappa) > \tau(L(t)) = t > 0$. Thus $(t, \kappa) \in \mathrm{IIIb}$.
- Conversely, if $\kappa > 3/2$ and $0 < t < B(\kappa)$, then $t < B(\kappa) < B(3/2) = 1/\sqrt{2}$, $U(t) > U(B(\kappa)) = \kappa$, and $L(t) < 3/2 < \kappa$. If $\kappa_0 < \kappa \le 3/2$ and $0 < t < \tau(\kappa)$, then $t < \tau(\kappa) \le \tau(3/2) = 1/\sqrt{2}$, $L(t) < \kappa$ (by strict increase of $\tau$), and $\kappa \le 3/2 < U(t)$. Thus strict feasibility coincides exactly with IIIb.

**Optimality and uniqueness of the maximizing law.** Write $q(x) = \lambda_0 + \lambda_1 x + \lambda_2 x^2 + \lambda_4 x^4$ (no $x^3$ term). By C1, $q(x) \ge 1_{[t,\infty)}(x)$ for all $x \in \mathbb{R}$, with equality if and only if $x \in \{-c, t, b\}$. For any $X \in \mathcal{C}(\kappa)$ ($EX=0, EX^2=1, EX^4 \le \kappa$), $X \in L^4$, so
$$\Pr(X \ge t) \le E q(X) = \lambda_0 + \lambda_2 + \lambda_4 E X^4 \le \lambda_0 + \lambda_2 + \lambda_4 \kappa.$$
The law $\mu = w_0 \delta_{-c} + w_1 \delta_t + w_2 \delta_b$ lies in $\mathcal{C}(\kappa)$ with $E_\mu X^4 = \kappa$ and attains $\Pr_\mu(X \ge t) = w_1 + w_2 = 1 - w_0 = E_\mu q(X) = \lambda_0 + \lambda_2 + \lambda_4 \kappa$. For any $\nu \in \mathcal{C}(\kappa)$ attaining $\Pr_\nu(X \ge t) = 1 - w_0$, we must have $E_\nu[q(X) - 1_{[t,\infty)}(X)] = 0$, hence $\nu(\{-c, t, b\}) = 1$. Since $-c < t < b$ are three distinct points (even at both boundary edges $\kappa = L(t)$ and $\kappa = U(t)$), the moments $(1, 0, 1)$ uniquely determine the masses on $\{-c, t, b\}$ to be $(w_0, w_1, w_2)$. Thus $\nu = \mu$. $\square$

---

### C5. Real analyticity, boundary limits, corner, and $t \downarrow 0$ (`PROVED`)

1. **Real analyticity and noncorner edges.** On $\{(t, b) \in \mathbb{R}^2 : (t, b) \neq (0, 0)\}$, $b^2 + 2(b+t)^2 > 0$, so $c(t, b)$ and $K(t, b)$ are real analytic. Since $K_b(t, b) > 0$ on $\{0 < t < b\}$, the real-analytic implicit function theorem implies that $b(t, \kappa)$ is real analytic in an open neighborhood of the entire feasible set $\{0 < t < 1/\sqrt{2},\; L(t) \le \kappa \le U(t)\}$. Because $c+t, c+b, b-t, 2b+t-c$ are strictly positive throughout this set, all parameters $(w_0, w_1, w_2, b, c, k_2, \lambda_4)$ and $V_1 = 1 - w_0$ are real analytic in IIIb and extend continuously (indeed real-analytically) to both noncorner edges, with limiting values $1 - B^2/(1+B^2) = 1/(1+B^2) = C/s$ on $\kappa = L(t)$ and $1 - t^2/(1+t^2) = 1/(1+t^2)$ on $\kappa = U(t)$.
2. **Corner $(t, \kappa) \to (1/\sqrt{2}, 3/2)$.** On the feasible set, $K(t, t) = 3t^2$ and $K_b(t, s) > 2s + t > 3t$ for $s \in (t, b)$, so integrating over $[t, b]$ gives $\kappa - 3t^2 > 3t(b-t)$, i.e. $0 < b - t < (\kappa - 3t^2)/(3t)$. As $(t, \kappa) \to (1/\sqrt{2}, 3/2)$ within the feasible set, $(\kappa - 3t^2)/(3t) \to 0$, so $b - t \to 0$, $b \to 1/\sqrt{2}$, $c(t, b) \to 2/\sqrt{2} = \sqrt{2}$, and $1 - w_0 = 1 - (1+tb)/((c+t)(c+b)) \to 1 - (3/2)/(9/2) = 2/3$.
3. **Limit $t \downarrow 0$ for fixed $\kappa > \kappa_0$.** At $t = 0$ and $b > 0$, $c(0, b) = \frac{1+\sqrt{3}}{2} b$, $K(0, b) = \frac{3}{2}b^2$, and $K_b(0, b) = 3b > 0$. Setting $b_0 = \sqrt{2\kappa/3}$ gives $K(0, b_0) = \kappa$, $b_0 c(0, b_0) = \frac{1+\sqrt{3}}{3}\kappa > 1$ (since $\kappa > \kappa_0 = \frac{3}{1+\sqrt{3}}$), and $0 \cdot c(0, b_0) = 0 < 1$. By the implicit function theorem at $(0, b_0)$, there is a unique real-analytic branch $\tilde b(t)$ solving $K(t, \tilde b(t)) = \kappa$ near $t = 0$ with $\tilde b(0) = b_0$. For all sufficiently small $t > 0$, continuity gives $t < \tilde b(t)$, $\tilde b(t)c(t, \tilde b(t)) > 1$, and $t c(t, \tilde b(t)) < 1$, so $\tilde b(t) \in (a(t), d(t))$ coincides with the unique feasible solution $b(t, \kappa)$. Evaluating $1 - w_0$ at $(t, b, c) = (0, b_0, c_0)$ yields $1 - 1/(c_0(c_0 + b_0)) = 1 - (2\sqrt{3}-3)/\kappa$, matching [1, Proposition 3.5]. $\square$

---

## Complete Explicit Examples (`COMPUTED`)

### 1. Exact rational interior solution ($R = (b+t)/c = 4/5,\; c = 3/2$)
$$(t, \kappa) = \left(\frac{9}{50}, \frac{89451}{50000}\right), \quad (b, c) = \left(\frac{51}{50}, \frac{3}{2}\right), \quad (k_2, \lambda_4) = \left(\frac{612}{625}, \frac{390625}{3000564}\right),$$
$$(w_0, w_1, w_2) = \left(\frac{2959}{10584},\; \frac{1325}{3528},\; \frac{1825}{5292}\right), \qquad V_1(t, \kappa) = 1 - w_0 = \frac{7625}{10584}.$$
All inequalities hold strictly ($0 < \frac{9}{50} < \frac{51}{50} < \frac{3}{2}$, $w_i > 0$, $k_2 > 0$, $\lambda_4 > 0$), all four moment equations and contact equations hold exactly, and $\lambda_0 + \lambda_2 + \lambda_4 \kappa = \frac{7625}{10584}$.

### 2. Exact boundary solutions ($R = 4/5$)
- **Lower (plateau) boundary** ($bc = 1$, $w_1 = 0$):
  $$(t, \kappa) = \left(\frac{3\sqrt{17}}{85},\; \frac{489}{425}\right), \quad (b, c) = \left(\frac{\sqrt{17}}{5},\; \frac{5\sqrt{17}}{17}\right), \quad (k_2, \lambda_4) = \left(\frac{16}{25},\; \frac{180625}{592704}\right),$$
  $$(w_0, w_1, w_2) = \left(\frac{17}{42},\; 0,\; \frac{25}{42}\right), \qquad V_1(t, \kappa) = \frac{25}{42} = \frac{C(\kappa)}{\sqrt{\kappa+3}}.$$
- **Upper (Cantelli) boundary** ($tc = 1$, $w_2 = 0$):
  $$(t, \kappa) = \left(\frac{\sqrt{3}}{5},\; \frac{559}{75}\right), \quad (b, c) = \left(\frac{17\sqrt{3}}{15},\; \frac{5\sqrt{3}}{3}\right), \quad (k_2, \lambda_4) = \left(\frac{272}{75},\; \frac{625}{65856}\right),$$
  $$(w_0, w_1, w_2) = \left(\frac{3}{28},\; \frac{25}{28},\; 0\right), \qquad V_1(t, \kappa) = \frac{25}{28} = \frac{1}{1+t^2}.$$

### 3. The three IIIb rows of [1, Table 7] ($t = 1/2$, independently re-derived via lex Gröbner basis and cross-checked with 60-digit bisection and primal LP)
- **$\kappa = 3/2$**: $V_1 = 0.667242151565062\ldots$ (rounds to `0.667242152`; primal LP on 2,000+ atoms gives `0.667241447`), $b = 0.802864291719702\ldots$, $c = 1.406357739647164\ldots$, irreducible minimal polynomial
  $$87975 V^6 - 142072150 V^5 + 668462167 V^4 - 1237494312 V^3 + 1127645824 V^2 - 506373120 V + 89731072 = 0.$$
- **$\kappa = 2$**: $V_1 = 0.726255878543278\ldots$ (rounds to `0.726255879`; primal LP gives `0.726255613`), $b = 0.951522202773994\ldots$, $c = 1.607046643664411\ldots$, irreducible minimal polynomial
  $$98875 V^6 - 73824030 V^5 + 345341355 V^4 - 642400008 V^3 + 592968512 V^2 - 271538688 V + 49352704 = 0,$$
  identical to [1, §3.4, p. 13].
- **$\kappa = 3$**: $V_1 = 0.789626514736675\ldots$ (rounds to `0.789626515`; primal LP gives `0.789626506`), $b = 1.190061457670440\ldots$, $c = 1.930027145912711\ldots$, irreducible minimal polynomial
  $$22113063 V^6 - 1461878806 V^5 + 6489504343 V^4 - 11813656872 V^3 + 10793374912 V^2 - 4927099392 V + 897642496 = 0.$$

### 4. Infeasible outside-region examples (verified exhaustively across all real algebraic roots of $\{2c(c-b)=(b+t)^2,\; K(t,b)=\kappa\}$ in `referee_symbolic.py`)
- $(t, \kappa) = (1/2, 5/4)$ ($\kappa < L(1/2)$): 0 feasible solutions; the positive branch with $b > t$ gives $w_1 \approx -0.196575 < 0$.
- $(t, \kappa) = (1/2, 4)$ ($\kappa > U(1/2) = 13/4$): 0 feasible solutions; the positive branch gives $w_2 \approx -0.030410 < 0$.
- $(t, \kappa) = (4/5, 2)$ ($t > 1/\sqrt{2}$) and corner $(t, \kappa) = (1/\sqrt{2}, 3/2)$: 0 feasible solutions with $0 < t < b < c$ and $w_i \ge 0$.

---

## What Failed

- **Adversarial search for errors/counterexamples:** No error, missing case, wrong quantifier, boundary failure, source discrepancy, or overstatement was found in [paper.md](../papers/kurtosis-tail-system/paper.md), [check.py](../papers/kurtosis-tail-system/programs/check.py), [raw.py](../papers/kurtosis-tail-system/programs/raw.py), or their saved outputs.
- **Minor tooling issues during my own script development (resolved):** In initial runs of `referee_symbolic.py`, (i) SymPy's `simplify` did not automatically denest `s(kap0)/u(kap0)` (fixed by checking equality of squares plus positivity), (ii) `nroots` failed to converge on a non-squarefree resultant at the Cantelli boundary $\kappa = U(1/2) = 13/4$ (fixed by taking `sqf_part()` first), and (iii) calling `Poly(eq, c).resultant(...)` after substituting $t = 1/\sqrt{2}$ triggered a SymPy `EX`-domain rational-function bug (fixed by computing the resultant symbolically in $(t, b, \kappa)$ first and then specializing). After these fixes, all symbolic and numerical checks passed completely.

---

## What I Did Not Check

1. **Formal proof assistant verification:** No machine-checked formalization (e.g., Lean, Coq, or Isabelle) was constructed; the analytical proofs were checked by hand and corroborated symbolically/numerically.
2. **External repository and prior-work references in Section 4 of [paper.md](../papers/kurtosis-tail-system/paper.md):** I did not inspect the companion repository `xiaoyulics/lemmaforge` README, GitHub issue `the-omega-institute/trureturing#26224`, Conjecture Lab, Luminary Research Archive, or Machina Mathematica (`kurtosis-tail` / K19), nor did I audit the literature search paragraph in Section 4.
3. **Unrelated parts of the source paper [1]:** I did not audit proofs or code in [arxiv_2607_05226v2.pdf](https://arxiv.org/pdf/2607.05226v2) outside the definitions, Theorem 3.1(IIIb), $\S3.4$, Proposition 3.5, $\S6$, Proposition D.6, and Table 7 that [paper.md](../papers/kurtosis-tail-system/paper.md) directly depends on or cites.
4. **Lower-left corner $(t, \kappa) \to (0, \kappa_0)$:** [paper.md](../papers/kurtosis-tail-system/paper.md) makes no claim about joint limits at $(0, \kappa_0)$ (its $t \downarrow 0$ analysis is explicitly for fixed $\kappa > \kappa_0$), and I did not analyze joint convergence at $(0, \kappa_0)$.
