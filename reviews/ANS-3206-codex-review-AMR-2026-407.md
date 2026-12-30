# Referee report on *Strict loss from sharing inputs in quiver Brascamp–Lieb inequalities*, version 1

> *Editorial note (2026-12-30, added on publication).* Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote this report on an earlier draft of [AMR-2026-407](../papers/shared-quiver-inputs/paper.md), version 1. The filename follows the common pattern for both systems. OpenAI Codex (model gpt-6.2-sol) prepared this publication copy. A separate OpenAI Codex session, the same kind of system as the author, reviewed the arguments and checked the sources and overlap with earlier work. The overlap reviewer checked both proofs and identified the earlier stability and shear arguments. The abstract and attributions have been revised. The publication edits received no further referee review. The referee’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This copy adds the publication heading, this note and a final newline where needed. The heading replaces the original heading where present. Progress lines are omitted where present, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `4c303c3692139b2d86851d059696216ab811b91892596f995652a741f34c3a9e`.

CORRECT

Independent referee report on [paper.md](../papers/shared-quiver-inputs/paper.md), [README.md](../papers/shared-quiver-inputs/README.md), [areas.py](../papers/shared-quiver-inputs/programs/areas.py), [check.py](../papers/shared-quiver-inputs/programs/check.py), [areas.txt](../papers/shared-quiver-inputs/output/areas.txt), and [check.txt](../papers/shared-quiver-inputs/output/check.txt), checked against Hu (arXiv:2402.14291) and our independent verification script `verify_referee.py`.

---

## Results and Per-Claim Review

### 1. Problem Setup and Match with Source (`Section 1`, [paper.md](../papers/shared-quiver-inputs/paper.md))
- **Verdict:** `CORRECT` — **PROVED**
- **How checked:** Checked Hu's definitions (Definitions 1.1, 1.5, 1.6, 1.8; equations (1.8), (1.11); Theorems 1.7 and 1.11; Section 4) via web-indexed text of arXiv:2402.14291, and verified measure-theoretic equivalence of the input classes.
- **Reason and proof:**
  - Hu's quiver Brascamp–Lieb setup uses a finite bipartite quiver with nontrivial finite-dimensional real Hilbert spaces, surjective linear maps $B_a:H_i\to H^j$, target exponents $p_j\in[1,\infty]$, and target indegrees $\alpha_j=\sum_i |A_{ij}|$. By Tonelli's theorem, $\int_{\prod_i H_i}\prod_{i,j}\prod_{a\in A_{ij}} f_a(B_a x_i)\,dx=\prod_i \int_{H_i}\prod_{a:i\to j} f_a(B_a x_i)\,dx_i$.
  - Restricting to nonnegative measurable functions of positive finite $L^{p_j}$ norm gives the same supremum as allowing all measurable $f_a:H^j\to[0,\infty]$: if $\|f_a\|_{p_j}=0$, then $f_a=0$ a.e. on $H^j$, and surjectivity of $B_a$ ensures $B_a^{-1}(\{f_a>0\})$ is Lebesgue-null in $H_i$, so the LHS vanishes; if $\|f_a\|_{p_j}=\infty$ while all other norms are positive, the RHS is $\infty$; and indicator functions of unit balls yield positive finite denominator and strictly positive integral, so the constant cannot be $0$.
  - Isolated targets ($\alpha_j=0$) contribute no factors and $0^0=1$, so omitting them does not change ${\rm BL}$, ${\rm BLCD}$, or $\prod_j \alpha_j^{\alpha_j}$.
  - Hu's Section 4 explicitly asks: *"For instance, can the inequalities in Theorem 1.11 be strict?"* and gives a 2-arrow example for the second inequality.

---

### 2. Theorem 1 — Four Arrows at Two Scales ([paper.md](../papers/shared-quiver-inputs/paper.md))
- **Claim 2a (`BL` value, lower bounds, and unit-scale equality):** For $d\ge1$, $\lambda>0$, source $\mathbb{R}^{2d}$, target $\mathbb{R}^d$, exponent $p=2$, and maps $x, y, \lambda(x+y)/\sqrt{2}, \lambda(y-x)/\sqrt{2}$, we have ${\rm BL}=\lambda^{-d}$, $\max\{\frac14, (\frac{2\lambda}{1+\lambda^2})^d\}\le R\le 1$, and $R=1$ at $\lambda=1$.
  - **Verdict:** `CORRECT` — **PROVED** and **COMPUTED**
  - **How checked:** Line-by-line analytic proof below, plus independent 2D midpoint quadrature (not using determinant formulas) in `verify_referee.py`.
  - **Complete proof:** Write $z=(x,y)\in\mathbb{R}^{2d}$, $Uz=((x+y)/\sqrt2,(y-x)/\sqrt2)$, and $Tz=\lambda Uz$. Each of the four maps is surjective since $\lambda>0$. Because $\|Uz\|^2=\frac12\|x+y\|^2+\frac12\|y-x\|^2=\|x\|^2+\|y\|^2=\|z\|^2$, $U$ is orthogonal, so $|\det T|=\lambda^{2d}$. Setting $F_{12}(z)=f_1(x)f_2(y)$ and $F_{34}(z)=f_3(x)f_4(y)$, Cauchy–Schwarz and $w=Tz$ give
    $$\int_{\mathbb{R}^{2d}} F_{12}(z)F_{34}(Tz)\,dz \le \|F_{12}\|_2 \left(\lambda^{-2d}\|F_{34}\|_2^2\right)^{1/2} = \lambda^{-d}\prod_{a=1}^4 \|f_a\|_2,$$
    so ${\rm BL}\le \lambda^{-d}$. For $g_a(t)=(2a^2)^{d/4}\exp(-\pi a^2\|t\|^2)$, $\|g_a\|_2^2=(2a^2)^{d/2}\int_{\mathbb{R}^d} e^{-2\pi a^2\|t\|^2}\,dt = 1$. Taking $(f_1,f_2,f_3,f_4)=(g_\lambda,g_\lambda,g_1,g_1)$ gives $F_{12}(z)=(2\lambda^2)^{d/2}e^{-\pi\lambda^2\|z\|^2}$ and $F_{34}(Tz)=2^{d/2}e^{-\pi\|Tz\|^2}=2^{d/2}e^{-\pi\lambda^2\|z\|^2}=\lambda^{-d}F_{12}(z)$, attaining equality and proving ${\rm BL}=\lambda^{-d}$. At $\lambda=1$, all four inputs equal $g_1$, so $R=1$.
    For the shared lower bounds:
    1. $f=(g_\lambda^2+g_1^2)^{1/2}$ satisfies $f\ge g_\lambda$ and $f\ge g_1$ pointwise, so $\int f(x)f(y)f(B_3z)f(B_4z)\,dz \ge \lambda^{-d}$, while $\|f\|_2^2=\|g_\lambda\|_2^2+\|g_1\|_2^2=2$, giving $\|f\|_2^4=4$ and $R\ge \frac14$.
    2. $f=g_1$ has $\|g_1\|_2=1$ and $\int g_1(x)g_1(y)g_1(B_3z)g_1(B_4z)\,dz = 2^d\int_{\mathbb{R}^{2d}} e^{-\pi(1+\lambda^2)\|z\|^2}\,dz = 2^d(1+\lambda^2)^{-d}$, dividing by $\lambda^{-d}$ gives $R\ge \left(\frac{2\lambda}{1+\lambda^2}\right)^d$.
    Finally $R\le 1$ since shared inputs are a subset of independent inputs.

- **Claim 2b (Dimension-independent strict upper bound for $\lambda\neq 1$):** With $c=1+\sqrt2$, $s=\max(\lambda,\lambda^{-1})>1$, and $K=1$ if $s\ge \sqrt2\,c^2$ else $K=2\lceil\log c/\log s\rceil$, we have $R\le \sqrt{1-(2K+1)^{-2}}<1$.
  - **Verdict:** `CORRECT` — **PROVED** and **COMPUTED**
  - **How checked:** Checked every step, null-set boundary, and scale-threshold boundary analytically; verified every lemma numerically (501×501 trig grid, cone inclusion and boundary sharpness in $d\in\{1,2,3,5\}$, ball-product inclusion at exact and near-boundary scales $s\in\{\sqrt2 c^2, \sqrt2 c^2(1-10^{-9}), c, c(1-10^{-9}), c^{1/2}, c^{1/3}, 1.01, 10\}$ for both $\lambda=s$ and $\lambda=s^{-1}$ in $d\in\{1,2,4\}$); ran adversarial projected-gradient optimization on discretized $f\ge0$ at $\lambda\in\{0.1,0.2,0.5,0.8,1.0,2.0,10.0\}$ in `verify_referee.py`.
  - **Complete proof:**
    1. *Probability comparison:* Fix $f\ge0$ measurable with $\|f\|_2=1$, $F(z)=f(x)f(y)$. Then $F$ and $\lambda^d F\circ T$ are nonnegative unit vectors in $L^2(\mathbb{R}^{2d})$, so $r=\langle F,\lambda^d F\circ T\rangle\in[0,1]$ and $\delta=\sqrt{1-r^2}\in[0,1]$. Define $P(E)=\int_E F^2$ and $Q(E)=\int_E \lambda^{2d}(F\circ T)^2 = P(TE)$. For any measurable $E$, set $a=\sqrt{P(E)}=\sin\alpha$ and $b=\sqrt{Q(E)}=\sin\beta$ with $\alpha,\beta\in[0,\pi/2]$. Splitting the integral on $E$ and $E^c$ and applying Cauchy–Schwarz gives $r\le ab+\sqrt{1-a^2}\sqrt{1-b^2}=\cos(\alpha-\beta)$. Since $|\alpha-\beta|\in[0,\pi/2]$, $\sin|\alpha-\beta|\le \sqrt{1-r^2}=\delta$. For $0\le\alpha\le\beta\le\pi/2$:
       $$\sin\beta-\sin\alpha = \cos\alpha\sin(\beta-\alpha)-(1-\cos(\beta-\alpha))\sin\alpha \le \sin(\beta-\alpha)\le \delta,$$
       $$\sin^2\beta-\sin^2\alpha = \sin(\alpha+\beta)\sin(\beta-\alpha) \le \sin(\beta-\alpha)\le \delta.$$
       By symmetry, $|\sqrt{P(E)}-\sqrt{P(TE)}|\le\delta$ and $|P(E)-P(TE)|\le\delta$. Replacing $E$ by $T^{-1}E$ yields the same bounds comparing $P(E)$ and $P(T^{-1}E)$.
    2. *Comparable radii:* Let $C=\{(x,y): c^{-1}\|y\|<\|x\|<c\|y\|\}$ and $u=P(C)$. Its boundary $\partial C=\{\|x\|=c^{-1}\|y\|\}\cup\{\|x\|=c\|y\|\}$ has $2d$-dimensional Lebesgue measure $0$ (by Tonelli, every slice for fixed $y$ is a sphere or point of $d$-measure $0$, including $d=1$), hence $P(\partial C)=0$. On the open exterior $\mathop{\mathrm{ext}}\nolimits(C)=\{\|x\|<c^{-1}\|y\|\}\cup\{\|y\|<c^{-1}\|x\|\}$, assume w.l.o.g. $\|x\|<c^{-1}\|y\|$ (so $\|y\|>0$). Using $(1+c^{-1})/(1-c^{-1})=\sqrt{2}/(2-\sqrt{2})=1+\sqrt{2}=c$, triangle inequalities give
       $$\|x+y\| \le \|y\|+\|x\| < (1+c^{-1})\|y\| = c(1-c^{-1})\|y\| < c(\|y\|-\|x\|) \le c\|y-x\|,$$
       and identically $\|y-x\|<c\|x+y\|$. Scaling by $\lambda/\sqrt2>0$ puts $T(x,y)\in C$, so $\mathop{\mathrm{ext}}\nolimits(C)\subseteq T^{-1}C$. Thus $1-u=P(\mathop{\mathrm{ext}}\nolimits(C))\le P(T^{-1}C)\le u+\delta$, giving $u\ge (1-\delta)/2$. Under $P$, $\|x\|$ and $\|y\|$ are i.i.d. with law $\mu$ satisfying $\mu(\{r\})=0$ for all $r\ge0$ (spheres have $d$-measure $0$), so $u=\int_{(0,\infty)}\mu((t/c,ct))\,d\mu(t)$. Since $\mu((0,\infty))=1$, there exists $t>0$ with $\mu((t/c,ct))\ge u$ (otherwise the integral would be strictly less than $u$; and if $u=0$, any $t>0$ works).
    3. *Change of scale:* Let $E_b=\{\max(\|x\|,\|y\|)\le b\}$; independence gives $\sqrt{P(E_b)}=\mu([0,b])$. Choose $S=T$ if $\lambda>1$ and $S=T^{-1}$ if $\lambda<1$, so $S$ has scale $s>1$.
       - If $s\ge \sqrt2\,c^2$ ($K=1$): both $S^{-1}=s^{-1}U^{-1}$ and $S^{-1}=s^{-1}U$ satisfy $\|S^{-1}z\|_{\max}\le \frac{\|x\|+\|y\|}{s\sqrt2}\le \frac{\sqrt2}{s}\|z\|_{\max}\le c^{-2}\|z\|_{\max}$, so $S^{-1}E_{ct}\subseteq E_{t/c}$, i.e. $E_{ct}\subseteq S E_{t/c}$ (holding with equality at the boundary $s=\sqrt2\,c^2$ since $E_b$ is closed).
       - If $1<s<\sqrt2\,c^2$ ($K=2m$, $m=\lceil\log c/\log s\rceil\ge1$): $U^2(x,y)=(y,-x)$ and $(U^{-1})^2(x,y)=(-y,x)$ both preserve $\|\cdot\|_{\max}$, so $\|S^{-K}z\|_{\max}=s^{-K}\|z\|_{\max}\le c^{-2}\|z\|_{\max}$ since $s^K=s^{2m}\ge c^2$. Hence $E_{ct}\subseteq S^K E_{t/c}$.
       Since spheres have $\mu$-measure $0$, telescoping the square-root probability comparison along $E_{t/c}, S E_{t/c}, \dots, S^K E_{t/c}$ gives
       $$\frac{1-\delta}{2}\le u \le \mu([0,ct])-\mu([0,t/c]) = \sqrt{P(E_{ct})}-\sqrt{P(E_{t/c})} \le \sqrt{P(S^K E_{t/c})}-\sqrt{P(E_{t/c})} \le K\delta.$$
       Therefore $\delta\ge \frac{1}{2K+1}$, so $r\le \sqrt{1-(2K+1)^{-2}}$ uniformly in $f$, proving the claim.

- **Claim 2c (Explicit $d=1,\lambda=1/10$ bound and $N$-copy product bound):** For $d=1,\lambda=1/10$, ${\rm BLCD}\le 20\sqrt2/3<10={\rm BL}$; for $N$ disjoint copies with distinct targets, ${\rm BLCD}_N/{\rm BL}_N\le (2\sqrt2/3)^N$.
  - **Verdict:** `CORRECT` — **PROVED** and **COMPUTED**
  - **How checked:** Algebraic check: $\sqrt2\,c^2 = 4+3\sqrt2 < 10$ since $6^2=36>18=(3\sqrt2)^2$, so $K=1$, $R\le \sqrt{1-1/9}=2\sqrt2/3$, and ${\rm BLCD}=10R\le 20\sqrt2/3\approx 9.428090415821 < 10$. For $N$ disjoint copies with distinct targets, both independent inputs $(f_{i,a})$ and shared inputs $(f_i)$ decouple across components $i=1,\dots,N$, so suprema multiply and $R_N=R_1^N\le (2\sqrt2/3)^N$.
  - **Concrete examples (computed in `verify_referee.py`):**
    - At $d=1,\lambda=0.1$: single Gaussian $g_1$ gives $R=20/101\approx 0.19801980$; $(g_{0.1}^2+g_1^2)^{1/2}$ gives $R\approx 0.48583844\ge 1/4$; two-Gaussian sum $g_1+g_{0.1}$ gives $R\approx 0.49074603$; adversarial discretized optimization reaches $R\approx 0.531765$, well below $2\sqrt2/3\approx 0.942809$.
    - Contrast example (without rotation): for $(x,y,10x,10y)$ in $d=1,p=2$, the integral factors as $(\int f(x)f(10x)\,dx)^2$, and the Cesàro Gaussian test $g_{100}=\sum_{j=0}^{99} U^j h$ gives $R\ge 0.991265\to 1$, strictly exceeding $2\sqrt2/3$.

---

### 3. Theorem 2 — Minimum Number of Arrows with One Target ([paper.md](../papers/shared-quiver-inputs/paper.md))
- **Claim 3a (Three arrows suffice):** With source and target $\mathbb{R}^2$, $p=3$, and maps $I, A(x,y)=(x+3y,y), B(x,y)=(x,y+3x)$, we have ${\rm BL}=1$ and ${\rm BLCD}\le (2+\sqrt{15})/6<1$.
  - **Verdict:** `CORRECT` — **PROVED** and **COMPUTED**
  - **How checked:** Verified analytically step-by-step; verified shear inclusions on $10{,}000$ unit-circle angles, independent ${\rm BL}=1$ by 2D quadrature, 50,000 random 2D centered Gaussians (best ratio $0.33332547$), and 6 non-Gaussian 2D test functions (best $0.367984$), all strictly below $(2+\sqrt{15})/6\approx 0.97883056$ in `verify_referee.py`.
  - **Complete proof:** $\det I=\det A=\det B=1$, so all three maps are surjective isomorphisms. Hölder's inequality with $(3,3,3)$ and unit-Jacobian change of variables give $\int f_1(z)f_2(Az)f_3(Bz)\,dz\le \|f_1\|_3\|f_2\|_3\|f_3\|_3$, with equality for $(g,g\circ A^{-1},g\circ B^{-1})$ (any nonzero $g\in L^3_+$); thus ${\rm BL}=1$.
    For shared $f\ge0$ with $\|f\|_3=1$, let $h=f^{3/2}$ ($\|h\|_2=1$), $P(E)=\int_E h^2$, and $D_M=\sup_E|P(ME)-P(E)|$ for $M\in\{A,B\}$. Substituting $E'=M^{-1}E$ gives $|P(M^{-1}E)-P(E)|\le D_M$. Let $V=\{|x|<|y|\}$ and $H=\{|x|>|y|\}$. For $(x,y)\in V$, $y\neq 0$ and $|x/y|<1$, so $A(x,y)=(x+3y,y)$ satisfies $(x+3y)/y\in(2,4)$ and $A^{-1}(x,y)=(x-3y,y)$ satisfies $(x-3y)/y\in(-4,-2)$. Thus $AV$ and $A^{-1}V$ are disjoint subsets of $H$, yielding $2P(V)-2D_A\le P(AV)+P(A^{-1}V)\le P(H)$. Exchanging coordinates gives $2P(H)-2D_B\le P(V)$. Since $\mathbb{R}^2\setminus(V\cup H)=\{|x|=|y|\}$ has 2D Lebesgue measure $0$, $P(V)+P(H)=1$. Adding gives $2-2(D_A+D_B)\le 1$, so $D_A+D_B\ge 1/2$, hence $D_M\ge 1/4$ for some $M\in\{A,B\}$. Since $|\det M|=1$, $h$ and $h\circ M$ are unit vectors in $L^2$ with squares defining $P$ and $E\mapsto P(ME)$, so the probability comparison gives $D_M\le \sqrt{1-\langle h,h\circ M\rangle^2}$, hence $\langle h,h\circ M\rangle\le \sqrt{15}/4$. Letting $N$ be the other shear and applying AM–GM to $(f(f\circ M))^{3/2}, (f(f\circ M))^{3/2}, (f\circ N)^3$ pointwise gives
    $$\int_{\mathbb{R}^2} f(f\circ A)(f\circ B) \le \frac{2\int h(h\circ M) + \int (f\circ N)^3}{3} = \frac{1+2\langle h,h\circ M\rangle}{3} \le \frac{2+\sqrt{15}}{6} < 1.$$

- **Claim 3b (At most two arrows cannot suffice):** For any single-target datum with $\le 2$ arrows and ${\rm BL}<\infty$, we have ${\rm BLCD}={\rm BL}$.
  - **Verdict:** `CORRECT` — **PROVED** and **COMPUTED**
  - **How checked:** Exhausted all quiver topologies (0, 1, or 2 arrows; any number of sources; $p\in[1,\infty]$ including boundary $p=1$ and $p=\infty$) analytically; independently verified the $k>0, p>1$ blowup example ($H_1=\mathbb{R}^3, H^1=\mathbb{R}^2, p=4/3$) and the Cesàro construction $g_m=\sum_{j=0}^{m-1} U^j h$ across 8 diverse invertible matrices $M\in GL_d(\mathbb{R})$ (scaling, negative scaling, hyperbolic, shear, rotation, scaled rotation, reflection-shear, 3D Jordan block) in `verify_referee.py`.
  - **Complete proof (all cases):**
    1. *Isolated source:* Any source $H_i$ ($\dim H_i\ge 1$) with outdegree $0$ contributes $\int_{H_i} 1\,dx = \infty$, while all other arrows can take positive Gaussians, forcing ${\rm BL}=\infty$.
    2. *0 or 1 arrow:* With $0$ arrows and $0$ sources, both empty products equal $1$. With $1$ arrow and $1$ source, there is only one input function, so ${\rm BLCD}={\rm BL}$.
    3. *2 arrows, 2 sources ($B_1:H_1\to H^1$, $B_2:H_2\to H^1$):* Take $f_1=f_2=\mathbf{1}_{B_1(0)}$ on $H^1$ ($0<\|f_i\|_p<\infty$ for all $p\in[1,\infty]$). If $\ker B_i\neq\{0\}$, then $B_i^{-1}(B_1(0))=\ker B_i\times E_i$ has infinite volume while the other integral is positive, contradicting ${\rm BL}<\infty$. Hence $B_1,B_2$ are isomorphisms. Change of variables gives $\int f_1(B_1 x_1)\int f_2(B_2 x_2)=|\det B_1\det B_2|^{-1}\|f_1\|_1\|f_2\|_1$. Testing $\mathbf{1}_{B_R(0)}$ gives ratio $|\det B_1\det B_2|^{-1}(c_d R^d)^{2-2/p}$ (with $1/\infty=0$); finiteness as $R\to\infty$ forces $2-2/p=0$, i.e. $p=1$. At $p=1$, every input yields $|\det B_1\det B_2|^{-1}$, so ${\rm BLCD}={\rm BL}$.
    4. *2 arrows, 1 source ($B_1,B_2:H_1\to H^1$, $\dim H_1=n\ge1$, $\dim H^1=d\ge1$):* Testing $f_1=f_2=\mathbf{1}_{B_R(0)}$ scales the integral as $R^n$ (with positive prefactor since $B_1,B_2$ are continuous and vanish at $0$) and the denominator as $R^{2d/p}$ (with $2d/\infty=0$). Finiteness as $R\to 0^+$ and $R\to\infty$ forces $n=2d/p$, ruling out $p=\infty$. If $K=\ker B_1\cap\ker B_2\neq\{0\}$, the set $\{\|B_1 x\|\le 1,\|B_2 x\|\le 1\}$ is $K$-invariant and contains a neighborhood of $0$, hence has infinite volume, contradicting ${\rm BL}<\infty$; thus $(B_1,B_2)$ is injective.
       - If $p=1$: $n=2d=\dim(H^1\oplus H^1)$, so $(B_1,B_2)$ is an isomorphism and every input yields ratio $|\det(B_1,B_2)|^{-1}$, giving ${\rm BLCD}={\rm BL}$.
       - If $p>1$: suppose $k=\dim\ker B_1>0$. By joint injectivity, $W=B_2(\ker B_1)\subseteq H^1$ has $\dim W=k$. Choose $r=\min(\|B_1\|^{-1},\|B_2\|^{-1})>0$ and $C>\|B_2\|$. Let $f_1=\mathbf{1}_{B_1(0)}$ and $f_2=\mathbf{1}_{U_R}$ where $U_R=\{y\in H^1:\mathop{\mathrm{dist}}\nolimits(y,B_W(0,CR))\le 1\}$. For $x=v+w\in \ker B_1\oplus^\perp(\ker B_1)^\perp$ with $\|v\|\le R$ and $\|w\|\le r$, we have $\|B_1 x\|=\|B_1 w\|\le 1$ and $\mathop{\mathrm{dist}}\nolimits(B_2 x, B_W(0,CR))\le \|B_2 w\|\le 1$ (since $B_2 v\in B_W(0,CR)$), so $f_1(B_1 x)f_2(B_2 x)=1$. Thus the integral is $\ge c_k R^k\cdot c_d r^d$. Meanwhile $U_R\subseteq B_W(0,CR+1)\times B_{W^\perp}(0,1)$, so $\mathop{\mathrm{vol}}\nolimits(U_R)=O(R^k)$ and $\|f_1\|_p\|f_2\|_p=O(R^{k/p})$. The ratio grows as $\Omega(R^{k(1-1/p)})\to\infty$ as $R\to\infty$, contradicting ${\rm BL}<\infty$. Hence $k=0$, so $n=d$, both $B_1,B_2$ are isomorphisms, and $p=2$.
       - With $B_1,B_2$ isomorphisms and $p=2$: set $M=B_2 B_1^{-1}$ and $(Ug)(y)=|\det M|^{1/2}g(My)$. Then $U$ is unitary on real $L^2(H^1)$ and preserves nonnegativity. Changing variables $y=B_1 x$ gives $\int f_1(B_1 x)f_2(B_2 x)\,dx = |\det B_1\det B_2|^{-1/2}\langle f_1,Uf_2\rangle$, so ${\rm BL}=|\det B_1\det B_2|^{-1/2}$ (attained at $f_1=Uf_2$) and ${\rm BLCD}/{\rm BL}=\sup_{g\ge0,\,0<\|g\|_2<\infty}\langle g,Ug\rangle/\|g\|_2^2$. For any nonnegative unit vector $h\in L^2(H^1)$ and integer $m\ge1$, $g=\sum_{j=0}^{m-1}U^j h\ge0$ satisfies $\|g\|_2^2=\sum_{j=0}^{m-1}\|U^j h\|_2^2+\sum_{j\neq k}\langle U^j h,U^k h\rangle \ge m$, and $\|g-Ug\|_2=\|h-U^m h\|_2\le 2$. By unitarity, $\|g-Ug\|_2^2 = 2\|g\|_2^2 - 2\langle g,Ug\rangle$, so
         $$\frac{\langle g,Ug\rangle}{\|g\|_2^2} = 1 - \frac{\|g-Ug\|_2^2}{2\|g\|_2^2} \ge 1 - \frac{2}{m} \xrightarrow[m\to\infty]{} 1,$$
         proving ${\rm BLCD}={\rm BL}$.
    *(Note: By Hu's Theorem 1.11, ${\rm BL}=\infty \iff {\rm BLCD}=\infty$, so strictness is also impossible when ${\rm BL}=\infty$; hence the abstract's phrasing without repeating "finite independent constant" is not stronger than Theorem 2.)*

---

### 4. Section 4, `README.md`, and Release Programs/Outputs ([areas.py](../papers/shared-quiver-inputs/programs/areas.py), [check.py](../papers/shared-quiver-inputs/programs/check.py))
- **Claim 4a ($\liminf_{\lambda\downarrow 0} R \ge 1/4$ for fixed $d$):** Immediate from $R\ge 1/4$ in Theorem 1.
  - **Verdict:** `CORRECT` — **PROVED**
- **Claim 4b (Finite numerical/exact checks in [areas.txt](../papers/shared-quiver-inputs/output/areas.txt), [check.txt](../papers/shared-quiver-inputs/output/check.txt), and [README.md](../papers/shared-quiver-inputs/README.md)):**
  - **Verdict:** `CORRECT` — **COMPUTED**
  - **How checked:** Independently implemented exact rational half-plane polygon clipping (`Fraction`) and Gaussian-mixture determinant integration from the definitions in `verify_referee.py`, reproducing all 5 exact rational squared ratios in [areas.txt](../papers/shared-quiver-inputs/output/areas.txt) (`1/128`, `1/512`, `1404225/78675968`, `8978/59049`, `49/13530402`), all 8 Gaussian values in [check.txt](../papers/shared-quiver-inputs/output/check.txt), and the `README.md` values (`400/10201 ≈ 0.03921184`, `0.34709816`). Also verified algebraically the reciprocal identity $I(\lambda)=\lambda^{-2}I(1/\lambda)$ used in [areas.py](../papers/shared-quiver-inputs/programs/areas.py) (via $w=Tz$ followed by swapping the dummy variables $u\leftrightarrow v$, which holds even for non-even $f$). The proof itself does not depend on any of these finite checks.
- **Claim 4c (Remaining questions in Section 4):** Exact value of ${\rm BLCD}$ for the four maps at $\lambda\neq 1$, exact small-scale limit $\lim_{\lambda\downarrow 0} R$, and attainment of ${\rm BLCD}$.
  - **Verdict:** `CORRECT` — **OPEN** (appropriately stated as unresolved).

---

## Minor Editorial Note (Not a Gap or Error)

- In the Abstract ([paper.md](../papers/shared-quiver-inputs/paper.md)), *"For four maps from $\mathbb R^{2d}$ to one copy of $\mathbb R^d$, a common input incurs a dimension-independent relative loss whenever the two pairs of maps have different scales"* is an existential summary referring to Theorem 1's specific rotated family; it omits mentioning the $45^\circ$ rotation between the two pairs (as shown by our non-rotated contrast example $(x,y,\lambda x,\lambda y)$, scale difference alone without rotation yields $R=1$).

---

## What Failed

- No claim, lemma, boundary estimate, quantifier, or computed output in the release failed verification.
- During our own adversarial discretization run in `verify_referee.py`, an initial coarse-grid ($M=161$) evaluation at $\lambda=1$ produced a $0.2\%$ discretization overshoot ($1.001985 > 1$); re-evaluating the continuous piecewise-linear maximizer on a $4\times$ finer midpoint grid removed the artifact ($0.999177 \le 1$), and all $\lambda\neq 1$ tests stayed well below Theorem 1's upper bound.

---

## What I Did Not Check

1. **Direct execution of [run_checks.sh](../papers/shared-quiver-inputs/run_checks.sh) and [SHA256SUMS](../papers/shared-quiver-inputs/SHA256SUMS):** I inspected all files in the release directory via read-only file reads and reproduced their computations independently in `verify_referee.py`, but did not execute `run_checks.sh` or verify the SHA-256 hashes on disk (sandboxed shell access to the read-only release directory was not permitted).
2. **Raw PDF / exact page numbers of Hu (arXiv:2402.14291v2):** I verified Hu's definitions, Theorem 1.7, Theorem 1.11, equations (1.8)/(1.11), and the verbatim Section 4 strictness question via web-indexed excerpts of arXiv:2402.14291, but did not inspect the raw PDF to confirm exact page numbers (`pp. 4–5`, `p. 10`) or the cited passage of Hu's dissertation.
3. **Literature search claims ([paper.md](../papers/shared-quiver-inputs/paper.md)):** I did not audit the external catalogs, GitHub repositories, or search logs referenced in the final paragraph.
4. **High-dimensional adversarial optimization:** Adversarial grid optimization for Theorem 1 was run in $d=1$, and for Theorem 2 on 2D Gaussians and structured 2D test functions; higher-dimensional non-Gaussian optimization was not run (both upper bounds are proved analytically for all $d\ge1$ and all measurable functions).
