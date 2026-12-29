# Referee report on *Sphere support for monomial approximation and the product of squares*, version 1

> *Editorial note (2026-12-29, added on publication).* Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote this report on an earlier draft of [AMR-2026-364](../papers/monomial-sphere-support/paper.md), version 1. A separate OpenAI Codex (model gpt-6.2-sol) session, the same kind of system as the author, checked the sources and overlap with earlier work and reviewed the repairs. The original run log identifies Google Gemini as referee. This batch uses the same filename pattern for both systems. See the reviewer column in the review index. The overlap reviewer verified the replacement for the incorrect expectation argument and the revised norm bound. The full revision and publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: \`a71fe17e88952cfc73b3748b8f03b726e7c557f5ab262ce2d4753c5d7d86f5ce\`.

GAP

## Summary of Referee Results (Per Claim)

Target reviewed: paper.md, fibers.py, simplex.py, fibers.txt, simplex.txt, run_checks.sh, SHA256SUMS.

| Claim | Paper Proof Verdict | Status | Key Finding |
|---|---|---|---|
| **Abstract** (paper.md) | **GAP** | **PROVED** (after repairing Theorem 3) | Matches Sections 1–4 accurately, but inherits the proof gap in Theorem 3 ("prove the simplex norm inequality in Xu's Conjecture 4.4"). |
| **Sec. 1: Positivity $E_S>0$ ($d\ge2$), signature existence, equivalence of sphere-supported ball signature with $E_B=E_S$, agreement with every best ball residual, and $x^2$ / $d=1$ counterexamples** (paper.md) | **CORRECT** | **PROVED** | Verified line by line, including summable infinite-support weights and boundary cases ($d=1$ vs $d\ge2$). |
| **Sec. 2: Theorem 1 (pair differing by $\le 2$ gives $E_B=E_S$; positive pair gives universal sphere support)** (paper.md) | **CORRECT** | **PROVED** | Verified algebraically for all $\delta\in\{0,1,2\}$, $b\ge 0$ (existence) and $b\ge 1$ (universal support), including $d=2$, $m=2,3$, $u=0$, and unused $z$-coordinates; independently tested symbolically on 70 monomial–$\delta$ pairs over 49 rational points on $S^2$ in verify_all.py. |
| **Sec. 2: Other reductions ($a\in\{0,1\}$, disk formula for $x^a y^b$, first uncovered triple $(2,5,8)$, cubic obstruction)** (paper.md) | **CORRECT** | **PROVED** | Verified analytically and computationally for $1\le a,b\le 6$ in verify_all.py. |
| **Sec. 3: Theorem 2 (exact error $1/r_d$ for $(x_1\cdots x_d)^2$ on $B,S$ and $\prod t_i$ on solid simplex and face, $d\ge2$)** (paper.md) | **CORRECT** | **PROVED** | Verified analytically; independently checked $r_d$ for $d=1\dots 25$ (verify_sec34.py) and explicit $2^j$-signed sphere measure $M$ against all monomials of degree $<2d$ for $d=2,3,4$ (verify_sec3_sphere.py). |
| **Sec. 4: Identity $T_d=(-1)^d[P_d-2(1-s)(1-2s)]$, lower bound $(-1)^d T_d\ge -1$, and inductive bound $D_n(s)\ge c_n s^2$ on $[0, n/(n+1)]$** (paper.md, #L169-L170) | **CORRECT** | **PROVED** | Verified analytically and computationally for $d=3\dots 25$ in verify_sec34.py. |
| **Sec. 4: Claimed expectation identity $2(1-s)(2s-1)=\mathbb E\frac{2(n-J)(2J-n)}{n(n-1)}$** (paper.md) | **WRONG** | **PROVED** (disproved; exact counterexample below) | False for every $n\ge 2$ and $s\ne 1$; RHS equals $2(1-s)(2s-1)-\frac{2(1-s)}{n-1}$. |
| **Sec. 4: Theorem 3 ($\|T_d\|_{C(T^d)}=1$ for $d\ge 3$, proving Xu's Conjecture 4.4 for $d\ge 6$)** (paper.md) | **GAP** | **PROVED** (statement true; complete repaired proof supplied below) | The paper's upper bound proof only yields $(-1)^d T_d \le 1 + \frac{2(1-s)}{n-1}$, and replacing the false identity with the true Bernstein expectation breaks the pointwise comparison at every $n\ge 2$ (and even for exact $D_j(j/n)$ at $n=3,j=2$). |
| **Sec. 5 & Release scripts (`run_checks.sh`, `fibers.py`, `simplex.py`)** (paper.md) | **CORRECT** | **COMPUTED** | `run_checks.sh` passes all SHA256 and exact output checks; code logic matches claims in Section 5 (one harmless comment typo `(-1)^n T_d` instead of `(-1)^d T_d` in simplex.py). |
| **General sphere-support conjecture for arbitrary active exponents (e.g., $(2,5,8)$)** | N/A (stated open) | **OPEN** | Correctly left open in the paper. |

---

## Detailed Per-Claim Analysis, Counterexamples, and Complete Proofs

### 1. Section 4 — WRONG Identity and GAP in Theorem 3 (with Complete Repaired Proof)

#### A. Disproof of the Claimed Identity (WRONG, PROVED)
In paper.md, for $n\ge 2$ and $J\sim \mathrm{Bin}(n,s)$, the paper asserts:
$$2(1-s)(2s-1) = \mathbb{E}\frac{2(n-J)(2J-n)}{n(n-1)}.$$
This identity is **false** for every $n\ge 2$ and every $s\ne 1$.

**Proof / Exact Computation.** Using $\mathbb{E}[J]=ns$ and $\mathbb{E}[J(J-1)]=n(n-1)s^2$:
$$(n-J)(2J-n) = -2J^2 + 3nJ - n^2 = -2J(J-1) + (3n-2)J - n^2,$$
so
$$\begin{aligned}
\mathbb{E}\frac{2(n-J)(2J-n)}{n(n-1)}
&= \frac{2}{n(n-1)}\Big(-2n(n-1)s^2 + (3n-2)ns - n^2\Big) \\
&= -4s^2 + \frac{6n-4}{n-1}s - \frac{2n}{n-1} \\
&= (-4s^2 + 6s - 2) - \frac{2(1-s)}{n-1} \\
&= 2(1-s)(2s-1) - \frac{2(1-s)}{n-1}.
\end{aligned}$$

**Concrete Counterexamples.**
- At $n=2, s=0$: LHS $= 2(1)(-1) = -2$, whereas RHS $= \frac{2(2)(-2)}{2\cdot 1} = -4$.
- At $n=2, s=1/2$: LHS $= 2(\frac12)(0) = 0$, whereas $\Pr(J=0,1,2)=(\frac14,\frac12,\frac14)$ gives RHS $= \frac14(-4) + \frac12(0) + \frac14(0) = -1$.

Verified in exact rational arithmetic for $n=2\dots 7$ in verify_sec34.py.

#### B. Consequent Gap in the Paper's Proof of Theorem 3 (GAP, PROVED)
The paper's subsequent chain for $1\le j<n$ and $a=j/n$,
$$D_j(a) \ge c_j a^2 \ge \frac{n}{2(n-1)}a^2 \ge \frac{2n}{n-1}(1-a)(2a-1) = \frac{2(n-j)(2j-n)}{n(n-1)},$$
along with $D_0(0)=0\ge -\frac{2n}{n-1}$ and $D_n(1)=1-(-1)^n\ge 0$, is algebraically valid on its own, **but** taking expectations only establishes
$$D_n(s) \ge 2(1-s)(2s-1) - \frac{2(1-s)}{n-1}, \qquad\text{i.e.,}\qquad (-1)^d T_d(s/n,\ldots,s/n) \le 1 + \frac{2(1-s)}{n-1},$$
which does **not** prove $(-1)^d T_d \le 1$ on $s\in[0,1)$.

Moreover, this cannot be fixed simply by substituting the true degree-$n$ Bernstein representation
$$2(1-s)(2s-1) = \mathbb{E}[g_n(J)], \qquad g_n(j) := \frac{2(n-j)(2j-n+1)}{n(n-1)}$$
(verified directly: $-4J(J-1)+6(n-1)J-2n(n-1) = 2(n-J)(2J-n+1)$):
1. The intermediate pointwise bound $c_j(j/n)^2 \ge g_n(j)$ **fails for every $n\ge 2$**:
   - $n=2, j=1$: $c_1(1/2)^2 = \frac14 < 1 = g_2(1)$.
   - $n=3, j=2$: $c_2(2/3)^2 = \frac13 < \frac23 = g_3(2)$.
   - Generally, for $n=3k, j=2k$: $c_{2k}(2/3)^2 = \frac{2}{9} + \frac{1}{9k} < \frac{2}{9} + \frac{8}{27k-9} = g_{3k}(2k)$.
2. Even the exact pointwise comparison $D_j(j/n) \ge g_n(j)$ **fails at $n=3, j=2$**:
   $$D_2(2/3) = 2\cdot\frac23\cdot\frac13 = \frac49 < \frac23 = g_3(2),$$
   so the degree-$3$ Bernstein coefficient of $1 - (-1)^3 T_3(s/3,s/3,s/3)$ at $j=2$ is $-\frac29 < 0$ (which explains why the author's own simplex.py needed midpoint subdivision, leaf count `2`, at $n=3$ in simplex.txt).

#### C. Complete Repaired Proof of Theorem 3 (PROVED)
Theorem 3's statement ($\|T_d\|_{C(T^d)} = 1$ for all $d\ge 3$, proving Xu's Conjecture 4.4 for $d\ge 6$) **is true**. Using only the valid results already established in Sections 3–4 of the paper ($D_n(s)=\mathbb{E}[D_J(J/n)]$, $0\le D_n(s)\le 2s$, $D_n(s)\ge c_n s^2$ on $[0,1]$ for odd $n\ge 1$ and on $[0, n/(n+1)]$ for even $n\ge 2$, and the even-$n$ surplus bound $D_{n-1}((n-1)/n) \ge \frac{n-1}{2n} + c_n = 1$), the missing upper bound
$$D_n(s) \ge 2(1-s)(2s-1) \qquad (n\ge 0,\; s\in[0,1])$$
is proved directly without Bernstein expansion of the correction:

- **$n=0$ ($s=0$):** $D_0(0) = 0 > -2 = 2(1-0)(0-1)$.
- **$n=1$:** $D_1(s) - 2(1-s)(2s-1) = 2s + 2(1-s)(1-2s) = (2s-1)^2 + 1 \ge 1 > 0$.
- **$n=2$:** $F_2(s) = 1 - 2s + 2s^2$, so $D_2(s) = 2s(1-s)$, and $D_2(s) - 2(1-s)(2s-1) = 2(1-s)^2 \ge 0$.
- **Odd $n\ge 3$, all $s\in[0,1]$:** Since $D_n(s) \ge c_n s^2$ holds on all of $[0,1]$ and $c_n = \frac{n+1}{2n} > \frac12$,
  $$D_n(s) - 2(1-s)(2s-1) \ge \frac12 s^2 - (-4s^2 + 6s - 2) = \frac12(3s-2)^2 \ge 0.$$
- **Even $n\ge 4$, $s\in[0, n/(n+1)]$:** Again $D_n(s) \ge c_n s^2 > \frac12 s^2$, so $D_n(s) - 2(1-s)(2s-1) \ge \frac12(3s-2)^2 \ge 0$.
- **Even $n\ge 4$, $s\in(n/(n+1), 1]$:** Since $D_j(j/n)\ge 0$ for all $j$, retaining only the $J=n-1$ term in $D_n(s)=\mathbb{E}[D_J(J/n)]$ gives
  $$D_n(s) \ge \Pr(J=n-1)\, D_{n-1}\!\left(\frac{n-1}{n}\right) = n s^{n-1}(1-s)\, D_{n-1}\!\left(\frac{n-1}{n}\right).$$
  By the paper's valid even-$n$ surplus inequality (paper.md), at $v=(n-1)/n$,
  $$D_{n-1}(v) \ge \frac{v}{2} + c_n = \frac{n-1}{2n} + \frac{n+1}{2n} = 1.$$
  We claim $n s^{n-1} > 2$ for $s > n/(n+1)$ and even $n\ge 4$:
  - For $n=4$: $4 s^3 > 4(4/5)^3 = \frac{256}{125} > 2$.
  - For $n\ge 6$: by the binomial theorem,
    $$\left(1+\frac1n\right)^{n-1} < \left(1+\frac1n\right)^n = \sum_{k=0}^n \binom{n}{k}\frac{1}{n^k} \le 1 + 1 + \sum_{k=2}^n \frac{1}{k!} < 2 + \sum_{k=2}^\infty \frac{1}{2^{k-1}} = 3,$$
    hence $n s^{n-1} > n\left(\frac{n}{n+1}\right)^{n-1} = \frac{n}{(1+1/n)^{n-1}} > \frac{n}{3} \ge 2$.
  Since $1-s\ge 0$ and $2s-1 \le 1$ on $[0,1]$,
  $$D_n(s) \ge n s^{n-1}(1-s) \ge 2(1-s) \ge 2(1-s)(2s-1).$$

Together with the paper's valid lower bound $F_n(s) - 2(1-s)(1-2s) \ge -(1-2s)^2 \ge -1$, the fixed-sum extremum lemma (Section 3), and $T_d(1/d,\ldots,1/d)=1$, this proves $\|T_d\|_{C(T^d)} = 1$ for every $d\ge 3$. $\square$

---

### 2. Section 1 — Preliminaries and Equivalence (CORRECT, PROVED)

- **$E_S>0$ for $d\ge 2$:** Division of a vanishing residual $R(p)=p^\alpha-q(p)$ by the monic-in-$p_d$ polynomial $\|p\|_2^2-1$ yields $R(p)=(\|p\|_2^2-1)Q(p)+a(p')p_d+b(p')$. Over the open unit ball in $\mathbb{R}^{d-1}$ (nonempty for $d\ge 2$), vanishing at $(p',\pm\sqrt{1-\|p'\|_2^2})$ forces $a\equiv b\equiv 0$, so $\sum_{i=1}^d p_i^2$ divides $p^\alpha$, impossible upon evaluating at $(1,\ldots,1,i\sqrt{d-1})\in\mathbb{C}^d$ (where $d\ge 2$ ensures $i\sqrt{d-1}\ne 0$, and $0^0=1$ even if $\alpha_d=0$).
- **Existence of finite extremal signature:** Since $E_K\ge E_S>0$ for $d\ge 2$, $\sigma(p)=R(p)/E_K$ is continuous on the compact nonempty contact set $C$. The signed evaluation set $A\subset\mathbb{R}^N$ is compact, its convex hull is compact by Carathéodory's theorem, and $0\notin\mathop{\mathrm{conv}}\nolimits(A)$ yields via the nearest point $c\in\mathop{\mathrm{conv}}\nolimits(A)$ a polynomial $g\in V$ strictly matching the signs on $C$, allowing $\|R-\varepsilon g\|_{\infty,K}<E_K$ for small $\varepsilon>0$.
- **Equivalence $E_B=E_S \iff$ existence of a sphere-supported ball signature, and universal agreement:** Verified for both finite and summable infinite supports: for any normalized extremal signature $L$ with $\tau_p>0$, $\sum\tau_p=1$, $L(V)=0$, and any best ball residual $R$, $E_B = L(f) = L(R) = \sum_p \tau_p \sigma_p R(p) \le E_B$ forces $\sigma_p R(p)=E_B$ at every atom $p$.
- **Counterexample for unused coordinates ($f=x^2$ on $B^2$) and $d=1$:** Verified directly ($R=x^2-1/2$, $E_B=1/2$, $L=\frac14\delta_{(1,0)}+\frac14\delta_{(-1,0)}-\frac12\delta_{(0,0)}$ kills $\Pi_1$ and returns $1/2$ on $x^2$; replacing $-\frac12\delta_{(0,0)}$ by $-\frac14\delta_{(0,1)}-\frac14\delta_{(0,-1)}$ gives a sphere signature; for $d=1$, $E_B=1/2$ while $E_S=0$).

---

### 3. Section 2 — Theorem 1 and Other Reductions (CORRECT, PROVED)

- **Existence ($E_B=E_S$ for $0\le\delta\le 2$, $b\ge 0$):** Parity projection kills all terms of degree $m-1$, leaving degree $\le m-2$; for $\delta=0$, exchange averaging ($Y\mapsto -Y$) also eliminates odd $Y$-powers. Replacing $X^2\mapsto C+2w$, $Y^2\mapsto C-2w$, and $XY\mapsto 2u-C$ in the approximant alone preserves both sphere values and degree $\le m-2$, giving residuals $A(w,z)$, $xA(w,z)+yB(w,z)$, $A(w,z)+uB(w,z)$ with leading form $f$. For fixed $(w,z)$ on $B$, $(X,Y)$ lies in the rectangle $[-\sqrt{C+2w},\sqrt{C+2w}]\times[-\sqrt{C-2w},\sqrt{C-2w}]$ whose corners all lie on $S$ with product $w$, and $u\in[t_-,t_+]$ lies between the roots of $t(C-t)=w^2$, both attained at corners (including collapsed cases $C\pm 2w=0$). Thus $\|R\|_{\infty,B}\le \|R\|_{\infty,S}\le E_S\le E_B$. Independently verified in verify_all.py by expanding $((X+Y)/2)^p((X-Y)/2)^q$ for all $p+q\le 8$ and $\delta\in\{0,1,2\}$ (70 pairs) on 49 rational points of $S^2$.
- **Universal sphere support ($b\ge 1$):**
  - Equation (1): $L((1-\|p\|_2^2)Q)=0$ for $\deg Q\le m-3$ holds (even for summable infinite supports since $Q$ is bounded on $B$).
  - *$\delta=1$:* In $\mathop{\mathrm{int}}\nolimits(B)$, $X^2<C+2w$ and $Y^2<C-2w$ strictly, so $(X,Y)$ is strictly interior to a nondegenerate rectangle; local extremality of a linear form forces $A=B=0$, contradicting $E>0$.
  - *$\delta=0$:* In $\mathop{\mathrm{int}}\nolimits(B)$, $2|w|\le x^2+y^2<C$, so $w\in(-C/2,C/2)$ with all $\tilde w\in[-C/2,C/2]$ realized in $B$ by $(\sqrt{|\tilde w|},\mathop{\mathrm{sgn}}\nolimits(\tilde w)\sqrt{|\tilde w|},z)$. Induction on $k$ using $\deg(\partial_w^{2k}A(xy,z))\le m-4k\le m-3$ and (1) kills all positive-order $w$-derivatives at every interior atom. For $m=2$ ($f=xy$), $A(w)=w-c$ has slope $1$, impossible. For $m\ge 3$, $H(z)=A(0,z)$ has $\deg H\le m-2$ (since $b\ge 1$ kills the target at $w=0$), and at every interior atom $(x,y,z)$ we have $(0,0,z)\in\mathop{\mathrm{int}}\nolimits(B)$, $H(z)=\sigma_p E$, and $\nabla_z H(z)=0$.
  - *$\delta=2$:* Here $b\ge 1\implies m\ge 4$, and $H(w,z)=A(w,z)$ has weighted degree $\le m-2$ (since $f=uw^bz^\beta$ lies in $uB$). At an interior atom with $u>0$, $u(C-u)>w^2$ strictly, forcing $B(w,z)=0$, $A(w,z)=\sigma_p E$, and (via smooth local chart $(\tilde w,\tilde z)\mapsto(\sqrt{\tilde u},\tilde w/\sqrt{\tilde u},\tilde z)\in\mathop{\mathrm{int}}\nolimits(B)$ for an open interval of $\tilde u$ around $u$) $\nabla_{w,z}(A+\tilde u B)=0$, hence $\nabla_{w,z}A(w,z)=0$. At an interior atom with $u=0$, $w=0$, $(0,0,z)\in\mathop{\mathrm{int}}\nolimits(B)$, $A(0,z)=\sigma_p E$, and $\nabla_z A(0,z)=0$ (and $2wA_w=0$ automatically).
  - *Shared Euler operator:* $Q=(m-2)H-2wH_w-z\cdot\nabla_z H$ cancels weighted degree $m-2$, giving $\deg_{(x,y,z)}Q\le m-3$ (valid for all $m\ge 3$ and also $d=2$ where $z$ is empty) and $\sigma_p Q=(m-2)E>0$ at every interior atom, contradicting (1). Checked also when other variables have exponent $0$ (e.g. $x^2 y^2$ on $B^3$): the proof never requires $\beta_i>0$, and universal sphere support holds there too.
- **Other reductions:**
  - $a\in\{0,1\}$: Parity projection and $x^2\mapsto 1-\|z\|_2^2$ in the approximant yields $R=x^a H(z)$ with unchanged top term and $\|R\|_{\infty,B}=\|R\|_{\infty,S}\le E_S$; for $a=1$, $|x|<\sqrt{1-\|z\|_2^2}$ in $\mathop{\mathrm{int}}\nolimits(B)$ and $E_B>0$ give $|R|<E_B$ throughout $\mathop{\mathrm{int}}\nolimits(B)$, proving universal support.
  - Disk formula for $x^a y^b$ ($a,b>0$, $m=a+b$): Checked analytically and symbolically/numerically for $1\le a,b\le 6$ in verify_all.py (exact leading form $x^a y^b$, Cauchy–Schwarz bound $\le 2^{1-m}$, circle average kills $\Pi_{m-1}$ and yields $2^{1-m}$ on $x^a y^b$).
  - Minimum uncovered degree in $d\ge 3$: sorted exponents $\ge 2,5,\ldots,3d-1$ sum to $d(3d+1)/2$, first triple $(2,5,8)$, and $Cx-wy-x^3 = 1/4$ at $(1/2,1/2,0)$.

---

### 4. Section 3 — Theorem 2 (CORRECT, PROVED & COMPUTED)

- **Fixed-sum extremum lemma:** On $\Delta_s=\{t\ge 0:\sum t_i=s\}$, a minimal-support extremizer cannot have $t_1^*>t_2^*>0$, since holding $\sum_{i>2}t_i^*$ and $a=t_1^*+t_2^*$ fixed makes $Q$ affine in $t_1t_2\in[0,a^2/4]$ with $t_1^*t_2^*\in(0,a^2/4)$ interior, forcing constancy and allowing $(t_1^*,t_2^*)\mapsto(a,0)$ to reduce support. Works identically after adding any function of $s$.
- **Probabilistic interpolation (2) and $|P_d|\le 1$:** Taking i.i.d. $X_i\in\{0,1/n\}$ with $\Pr(X_i=1/n)=s$ gives $F_n(s)=P_n(\mathbb{E}X)=\mathbb{E}P_n(X)=\mathbb{E}F_J(J/n)$ with $J\sim\mathrm{Bin}(n,s)$; induction with $F_0=1$ and $|F_n(1)|=|(-1)^n|=1$ gives $|F_n(s)|\le 1$, hence $|P_d|\le 1$ on the solid simplex.
- **Signed measure $M$ and $r_d=d\sum_{j=1}^d\binom{d}{j}j^{d-1}$ ($d\ge 2$):** Odd powers cancel by sign symmetry; for even $x^{2\gamma}$ with $|\gamma|<d$ and support size $h\le |\gamma|$, the moment is $\Delta^{d-h}(j\mapsto j^{d-1-|\gamma|})(h)=0$ since $d-h > d-1-|\gamma|$ (and for $h=0$, the $j=0$ term vanishes because $d\ge 2\implies d-1\ge 1$; note $d=1$ gives $r_1=2\ne 1$, matching the paper's $d\ge 2$ hypothesis). On $f=(x_1\cdots x_d)^2$, $M(f)=1/d$, while $(-1)^d P_d(x_1^2,\ldots,x_d^2)$ equals the mass sign on every atom, giving $H = M((-1)^d P_d) = r_d/d$, hence $E_B=E_S=1/r_d$ and the same error on the solid simplex and its face $s=1$.
- **Independent computations:**
  - verify_sec34.py: verified $r_d$ from $P_j(1/j,\ldots,1/j)=(-1)^j$ against $d\sum_{j=1}^d\binom{d}{j}j^{d-1}$ for $d=2\dots 25$ (including $r_6=283392$, $H=47232$).
  - verify_sec3_sphere.py: explicitly constructed all $2^j$-signed atoms of $M$ on $S^{d-1}$ for $d=2,3,4$ ($8, 26, 80$ atoms), verified annihilation of all $10, 56, 330$ monomials (odd and even) of total degree $<2d$, verified $M(f)=1/d$, and verified $(-1)^d P_d(x_1^2,\ldots,x_d^2)=\mathop{\mathrm{sgn}}\nolimits(\text{weight})$ at every atom.

---

### 5. Section 4 (Valid Parts) & Section 5 Release Checks (CORRECT, PROVED & COMPUTED)

- **Xu's $T_d$ formula:** Expanding $(-1)^3[P_3-2(1-s)(1-2s)] = 72e_3-8e_2+4s^2-4s+1 = T_3$ and noting $(-1)^d[P_d-2(1-s)(1-2s)] + (-1)^{d-1}[P_{d-1}-2(1-s)(1-2s)] = r_d e_d$ with value $1$ at $(1/d,\ldots,1/d)$ (where $s=1$) proves $T_d=(-1)^d[P_d-2(1-s)(1-2s)]$. Verified against Definition 4.1 directly for $d=3\dots 25$ in verify_sec34.py.
- **Inductive lower bound $D_n(s)\ge c_n s^2$ on $[0, n/(n+1)]$:** Verified line by line, including $\mathbb{E}[J(J+1)/(2n^2)] = c_n s^2 + s(1-s)/n$, the boundary check $j/n\le j/(j+1)$ for $1\le j<n$, exact equality in the surplus bound at $n=2,4$, the rearrangement to $(1+1/(n-1))^{n-3}\le (3n-4)/(n+2)$ and geometric tail bound for $n\ge 6$, and $\Pr(J=n-1)\ge\Pr(J=n)$ on $[0,n/(n+1)]$. Numerically cross-checked for $n=1\dots 12$ in verify_sec34.py.
- **Release verification script:** Running run_checks.sh passed all SHA256 checks in SHA256SUMS and matched fibers.txt and simplex.txt identically. Minor non-functional code note: simplex.py comments `(-1)^n T_d` where the expression is `(-1)^d T_d`.

---

## What Failed

1. **False expectation identity in Section 4 (paper.md):** $2(1-s)(2s-1) = \mathbb{E}\frac{2(n-J)(2J-n)}{n(n-1)}$ failed by $\frac{2(1-s)}{n-1}$ for all $n\ge 2$ and $s\ne 1$.
2. **Naive fix via true Bernstein coefficients failed:** Substituting the true identity $2(1-s)(2s-1) = \mathbb{E}\frac{2(n-J)(2J-n+1)}{n(n-1)}$ failed the paper's intermediate bound $c_j(j/n)^2 \ge g_n(j)$ for every $n\ge 2$ and failed even the exact pointwise inequality $D_j(j/n) \ge g_n(j)$ at $n=3, j=2$ ($4/9 < 2/3$). (A different direct proof repairing Theorem 3 succeeded and is given above.)

---

## What I Did Not Check

- **Raw PDF inspection of cited sources [1] and [2]:** I verified the conjecture quote, Definition 1, Theorem 2, Proposition 3, Theorem 6 of Dressler et al. (arXiv:2405.10438) and Definition 4.1, Theorem 4.3, Conjecture 4.4 of Xu (arXiv:math/0401416) via web-search summaries/excerpts rather than reading the raw PDF files directly. Consequently, I did not independently verify exact page numbers (`p. 3`, `p. 5`, `p. 6`, `p. 16` in [1]), the exact wording of Section 2.3 in [1], or the exact printed factor `r_d^{-2}` in [2, Theorem 4.3] (mentioned in paper.md).
- **References [3] and "Search limits" claims:** I did not inspect OEIS A210627, the linked Lean proof, or any of the external repositories/archives mentioned in the "Search limits" paragraph.
- **Exhaustive numerical optimization for uncovered cases (e.g. $(2,5,8)$ on $B^3$):** Not attempted, as these cases are explicitly left open by the paper.
- **Formal machine-checked proof:** All proofs were verified mathematically by hand and supplemented by exact rational Python checks (verify_sec34.py, verify_all.py, verify_sec3_sphere.py); no formal proof assistant (Lean/Coq/Isabelle) was used.
