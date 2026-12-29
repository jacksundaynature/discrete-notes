# Referee report on *Which corners maximize the Morrow–Patterson Lebesgue function?*, version 1

> *Editorial note (2026-12-29, added on publication).* Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote this report on an earlier draft of [AMR-2026-363](../papers/morrow-patterson-corners/paper.md), version 1. A separate OpenAI Codex (model gpt-6.2-sol) session, the same kind of system as the author, checked the sources and overlap with earlier work and reviewed the repairs. The original run log identifies Google Gemini as referee. This batch uses the same filename pattern for both systems. See the reviewer column in the review index. The overlap reviewer verified the repaired boundary coefficients and differentiated estimates and repeated the finite checks through degree 20. The full revision and publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: \`667b535f689c736bd908fc7c9dc30e21a77437c6ab14d1769e513757276d03b3\`.

GAP

> **Overall verdict: GAP** (one minor, immediately repairable algebraic error in an intermediate boundary-line formula in §4, referenced by §5; every main theorem, asymptotic constant, hand proof, and finite exact certificate is true and independently verified).

---

## 1. Results Summary (Marked PROVED / COMPUTED / OPEN)

1. **Corner comparison & disproof of origin symmetry / four-corner attainment (paper.md, Theorem 1 & §2) — PROVED** (`CORRECT`)
   - For every positive even degree $n$ ($a=n+2$, $b=n+3$), $\lambda_n(\pm 1,-1)=n+1 < \lambda_n(\pm 1,1)=L_n$, where
     $$L_n=\frac{2}{ab}\sum_{(i,j)\in I}\frac{(1-x_i^2)(1-y_j^2)}{(x_i-y_j)^2}\left|2a+1-\frac{2(2+x_i+y_j)}{x_i-y_j}\right|.$$
   - Consequently $\lambda_n(1,1)\neq \lambda_n(-1,-1)$, answering both open problems in Beberok–Białas-Cież–De Marchi [1, §7.1, p. 25] negatively for every positive even $n$.
   - Also independently **COMPUTED** from the raw node definition via 50-digit Vandermonde linear solves (no kernel formula) for $n=2,4,6,8$ in verify_part2.py, agreeing with Theorem 1 to $<10^{-35}$.

2. **Exact degree-2 maximum & hand certificate (paper.md, §3) — PROVED** (`CORRECT`)
   - For $n=2$, the unique maximizers of $\lambda_2$ on $[-1,1]^2$ are $(\pm 1,1)$ with $\Lambda_2=\sqrt{10}+6\sqrt{5}/5 \approx 5.84555923 < 6$, contradicting the numerical value $(n+1)(n+2)/2=6$ reported in [1, §7, p. 24].

3. **Eventual uniqueness of upper-corner maximizers and asymptotic constant (paper.md, Theorem 2 eventual part, §§4–7) — PROVED (computer-assisted, with one-line repair to §4)** (`GAP` in §4/§5 text; `CORRECT` in §§6–7)
   - For all sufficiently large even $n$, the only maximizers of $\lambda_n$ on $[-1,1]^2$ are $(\pm 1,1)$, $\Lambda_n=L_n$, and
     $$\frac{\Lambda_n}{(n+2)^2}\longrightarrow J_0=\frac{4}{\pi}\int_0^\infty\left|\sin t\sin(t/2)\int_0^1 z(1-z)\cos(t(z-1/2))\,dz\right|dt > \frac{1}{2}$$
     (numerically $J_0\approx 0.51663582$).
   - The proof in §4 contains a false formula for the sine coefficients of $\delta H$ on the boundary line $p+q=a$ (see §2 below for the counterexample and complete repaired proof); repairing that single line restores full rigor to §§4–5 and Theorem 2.

4. **Finite-degree uniqueness for even $2\le n\le 18$ (paper.md, Theorem 2 finite part, §8) — COMPUTED** (`CORRECT`)
   - For every even $n\in\{2,4,6,8,10,12,14,16,18\}$, $(\pm 1,1)$ are the sole maximizers of $\lambda_n$ on $[-1,1]^2$ and $\Lambda_n=L_n$. At $n=20$ the 8-box tensor-Bernstein certificate is rejected with gap $\approx -4.720175$.
   - Independently re-certified from scratch using Machin's $\pi$, alternating Taylor series for $\sin$, exact rational Bernstein multiplication/degree elevation, and rigorous fixed-point interval arithmetic in verify_boxes_indep.py (reproducing every integer in output/boxes.txt with interval widths $<10^{-25}$).

5. **All-degree upper-corner attainment ($n\ge 20$ even), explicit threshold for §7, odd degrees, and scaled nodes (paper.md, §9) — OPEN** (`CORRECT`)
   - Accurately reported as open in the paper.

---

## 2. Claim-by-Claim Referee Audit

### Claim A: Source fidelity & Abstract (paper.md)
- **Verdict: CORRECT**
- **How checked:** Read the source preprint 2412.14595.pdf (Beberok, Białas-Cież, De Marchi, arXiv:2412.14595v1).
- **Reason:**
  - The node definition on p. 1 and p. 7 of [1] ($x_m=\cos(m\pi/(n+2))$ for $m=1,\dots,n+1$; $y_k=\cos(2k\pi/(n+3))$ for odd $m$ and $\cos((2k-1)\pi/(n+3))$ for even $m$, $k=1,\dots,n/2+1$, $n$ positive even) is identical to $I=\{(i,j):1\le i<a,\,1\le j<b,\,i+j\text{ odd}\}$ with $a=n+2$, $b=n+3$. (Note: [1, eq. (1), p. 3] swaps $n+2$ and $n+3$ in the Lissajous parametrization, a typo in [1] itself; the paper's actual grid, cubature formula Theorem 2 on pp. 9–10, and Lemma 1 on p. 11 match `paper.md` exactly.)
  - The quotation in §1 matches [1, §7.1, p. 25] verbatim, as do the origin-symmetry open problem (`λ(x,y)=λ(-x,-y)`) on p. 25 and the numerical claim `(n+1)(n+2)/2` on p. 24.
  - Every sentence of the Abstract matches what is proved/computed, including the explicit caveat that no starting degree is given for the eventual result.

### Claim B: Kernel formula, generating-function identity, and Theorem 1 (paper.md, §2)
- **Verdict: CORRECT** (**PROVED** / **COMPUTED**)
- **How checked:** Complete hand proof verification plus direct 50-digit Vandermonde linear solves in verify_part2.py for $n=2,4,6,8$ and numerical evaluation through $n=200$ in verify_part1.py.
- **Complete verification proof:**
  1. *Orthogonality:* With $\phi_{pq}(i,j)=\sqrt{8/(ab)}\sin(pu_i)\sin(qv_j)$ ($p,q\ge 1$, $p+q\le a$), the indicator of either parity class is $\frac{1\pm(-1)^{i+j}}{2}$. Since $\sum_{i=1}^{a-1}\sin(pu_i)\sin(p'u_i)=\frac{a}{2}\delta_{p,p'}$ and $(-1)^i\sin(pu_i)=-\sin((a-p)u_i)$, the alternating sum contributes only when $p'=a-p$ and $q'=b-q$, which forces $p'+q'=2a+1-(p+q)\ge a+1$, impossible in the triangle $p'+q'\le a$. Both grids have cardinality $a(a-1)/2$, matching the basis dimension, so $(\phi_{pq}(i,j))$ is square orthogonal and $\ell_{ij}=w_{ij}K_{ij}$.
  2. *Generating function:* With $Q_x=1-2xt+t^2$, $\sum_{a\ge 0}(T_{a+1}(x)+T_a(x))t^a=\frac{(1-t)(1+x)}{Q_x}$, so
     $$\sum_{a\ge 0}\frac{P_a(x)-P_a(y)}{x-y}t^a=\frac{(1-t)(1+t)^2}{Q_xQ_y}.$$
     Applying $\partial_x\partial_y$ gives $\frac{4t^2(1-t)(1+t)^2}{Q_x^2Q_y^2}=\frac{4}{1-t}\cdot\frac{t(1-t^2)}{Q_x^2}\cdot\frac{t(1-t^2)}{Q_y^2}$. Since $\sum_{p\ge 1}pU_{p-1}(x)t^p=\frac{t(1-t^2)}{Q_x^2}$, matching $t^a$ coefficients gives $4K_{ij}(1,1)=\left.\partial_x\partial_y\frac{P(x)-P(y)}{x-y}\right|_{x_i,y_j}$. Coprimality $\gcd(a,a+1)=1$ ensures $x_i\neq y_j$ and $x_i+y_j\neq 0$.
  3. *Evaluation & sign test:* With $\sigma=(-1)^i$, $\tau=(-1)^j$, direct evaluation yields $P(x_i)=\sigma(1+x_i)$, $P(y_j)=\tau(1+y_j)$, $P'(x_i)=b\sigma$, $P'(y_j)=-a\tau$. On the odd grid ($\tau=-\sigma$), $4K_{ij}(1,1)=\frac{\sigma}{(x_i-y_j)^2}\bigl(2a+1-\frac{2(2+x_i+y_j)}{x_i-y_j}\bigr)$. On the even grid ($\tau=\sigma$), $4K_{ij}(1,1)=\frac{-\sigma}{(x_i-y_j)^2}$, and reflecting $j\mapsto b-j$ ($y_{b-j}=-y_j$) gives $\ell_{ij}(1,-1)=(-1)^{i+1}\frac{w_{ij}}{4(x_i+y_j)^2}$ for $(i,j)\in I$.
  4. *Strict inequality:* $U_n(X)\in\mathcal{P}_n^2$ satisfies $U_n(x_i)=(-1)^{i+1}$ and $U_n(1)=n+1$, so $\sum_I (-1)^{i+1}\ell_{ij}(1,Y)=n+1$. At $Y=-1$ every summand is strictly positive, so $\lambda_n(1,-1)=n+1$. At $Y=1$, for every even $n\ge 2$ ($a\ge 4$, $b\ge 5$), $(a-1,2)\in I$ (odd $+$ even), $x_{a-1}=-\cos(\pi/a)<0<\cos(2\pi/b)=y_2$, and $2+x_{a-1}+y_2>0$, so $2a+1-\frac{2(2+x_{a-1}+y_2)}{x_{a-1}-y_2}>2a+1>0$, making $(-1)^{(a-1)+1}\ell_{a-1,2}(1,1)<0$. Hence $\lambda_n(1,1)>n+1$. Reflection $X\mapsto -X$ preserves $I$ and gives $\lambda_n(-1,\pm 1)=\lambda_n(1,\pm 1)$.

### Claim C: Degree-2 hand certificate (paper.md, §3)
- **Verdict: CORRECT** (**PROVED** / **COMPUTED**)
- **How checked:** Re-derived the Bernstein basis transformation matrices, node coefficient formula, and all 9 entries analytically and to 60-digit precision in verify_part1.py.
- **Complete example (all 9 entries verified to $<10^{-58}$):** With $d=\sqrt{5}$, the $3\times 3$ matrix of node-summed absolute Bernstein coefficients on $[0,1]\times[-1,1]$ is:
  $$\begin{pmatrix}
  1+d & 11d/5 & d \\
  1+d & 11d/5 & 4d/5+\sqrt{10}/2 \\
  3 & 11d/5 & \sqrt{10}+6d/5
  \end{pmatrix}
  \approx
  \begin{pmatrix}
  3.236068 & 4.919350 & 2.236068 \\
  3.236068 & 4.919350 & 3.369993 \\
  3.000000 & 4.919350 & 5.845559
  \end{pmatrix}.$$
  Every entry except $(2,2)$ is strictly below $5$, while the $(2,2)$ entry equals $\lambda_2(1,1)=\sqrt{10}+6\sqrt{5}/5\in(5,6)$ and has Bernstein weight $X^2((Y+1)/2)^2$, which equals $1$ on $[0,1]\times[-1,1]$ solely at $(1,1)$. By $X$-reflection, $(\pm 1,1)$ are the unique maximizers.

### Claim D: Localization (paper.md, §4)
- **Verdict: GAP** (false intermediate formula on $p+q=a$; the localization estimate itself is **PROVED** after a one-line repair)
- **Exact error and counterexample:**
  Line 118 of paper.md asserts:
  > *"On the two lines $p+q=a,a+1$ the remaining coefficients are, up to sign, $(A_{p-1}B_q-A_pB_{q-1})/2$."*
  
  This is **false** on the line $p+q=a$ whenever $(s,r)\neq(0,0)$.
  - **Explicit counterexample** (verified by discrete sine transform in check_sec4_coeff.py): take $n=2$ ($a=4,b=5$), $s=2$, $r=1$, so $X=\cos(1/2)$, $Y=\cos(1/4)$. For $(p,q)=(1,3)$ on $p+q=a=4$:
    - True $\sin(u)\sin(3v)$ coefficient of $\delta H$ is $\frac{1}{2}(A_1 B_4 - A_2 B_3) \approx -0.71728358$.
    - The paper's stated formula gives $\pm\frac{1}{2}(A_0 B_3 - A_1 B_2) = \mp\frac{1}{2}B_2 \approx \mp 0.96891242$.
    - Likewise at $(2,2)$: true $+0.40196121$ vs paper $\pm 0.09132986$; at $(3,1)$: true $+1.06760389$ vs paper $\pm 0.87758256$.
- **Complete repaired proof of $\sum w_{ij}\delta^2 K_{ij}^2 = O(a^3)$:**
  Using $2x\sin(pu)=\sin((p+1)u)+\sin((p-1)u)$, $2XA_p=A_{p+1}+A_{p-1}$ ($A_0=0$), and the corresponding identities in $y,Y,B_q$, direct reindexing of $2(x-X)H$ and $2(-y+Y)H$ cancels all interior modes $p+q\le a-1$ and leaves:
  $$\delta H = \sum_{\substack{p,q\ge 1\\p+q=a}}\frac{A_p B_{q+1}-A_{p+1}B_q}{2}\sin(pu)\sin(qv)
  + \sum_{\substack{p,q\ge 1\\p+q=a+1}}\frac{A_{p-1}B_q-A_p B_{q-1}}{2}\sin(pu)\sin(qv).$$
  (Note $p=a,q=1$ vanishes on the grid since $\sin(au_i)=0$; all remaining frequencies lie in $\{1,\dots,a-1\}\times\{1,\dots,b-1\}$.)
  On $p+q=a$, rewrite $A_p B_{q+1}-A_{p+1}B_q = A_p(B_{q+1}-B_q)-(A_{p+1}-A_p)B_q$. Since $|A_p|\le p$, $|B_q|\le q$, and for $\theta=s/a\in[0,\pi/2]$, $|A_{p+1}-A_p|=|\cos((p+1/2)\theta)/\cos(\theta/2)|\le 1/\cos(s/(2a))\le\sqrt{2}$ (and similarly $|B_{q+1}-B_q|\le\sqrt{2}$), the coefficient on $p+q=a$ has magnitude at most $\frac{\sqrt{2}}{2}(p+q)=\frac{\sqrt{2}}{2}a=O(a)$. The same identity $A_{p-1}(B_q-B_{q-1})-(A_p-A_{p-1})B_{q-1}$ bounds the $p+q=a+1$ coefficients by $\frac{\sqrt{2}}{2}(a-1)=O(a)$. Full-grid sine orthogonality gives $\sum_{i=1}^{a-1}\sum_{j=1}^{b-1}(\delta H)^2=\frac{ab}{4}\cdot O(a^3)$, and multiplying by $8/(ab)$ gives $\sum w_{ij}\delta^2 K_{ij}^2=O(a^3)$.
- **Remaining steps of §4:** All checked by hand and valid:
  - In $2\sum_{p=1}^m A_p\sin u\sin(pu)=\sum_{k=0}^{m-1}A_{k+1}\cos(ku)-\sum_{k=2}^{m+1}A_{k-1}\cos(ku)$, every coefficient except $k=m,m+1$ is bounded by $2$ ($A_1=1$, $A_2=2\cos(s/a)$, $A_{k+1}-A_{k-1}=2\cos(ks/a)$), while $|A_{m-1}|,|A_m|=O(a/(1+s))$. Cosine orthogonality on the doubled periodic grid gives $\sum w_{ij}\sin^2 u\,K_{ij}^2=O(a^4+a^5/(1+s)^2)$, and identically for $(v,r)$.
  - For $1\le j\le b-2$, $\sin(v_j+\frac{\pi}{2b})\ge\frac{3}{4}\sin v_j$ (checked down to $j=b-2$) and $\sin(\frac{\pi}{2b})\ge 1/b$, giving $y_j-y_{j+1}\ge\frac{3}{2b}\sin^2 v_j$ and hence $\sum\sin^2 v_j=O(bh+1)$ on any $y$-interval of length $h$.
  - Restricted strip bound $\sum_{|\delta|\le M/a}w_{ij}/\sin^2 u=O((N/a)(M+1)/a)$, dyadic complement bound $\sum_{|\delta|>M/a}w_{ij}/\delta^2=O(a/M)$, and Cauchy–Schwarz give $\|F_a(s,r)\|_1\to 0$ as $a,\max(s,r)\to\infty$.

### Claim E: Corner profiles & Profile Lemma (paper.md, §5)
- **Verdict: GAP** (inherits the §4 boundary-formula slip via *"The differentiated boundary and cosine estimates of §4 follow with these bounds"*; **PROVED** once §4's $p+q=a$ formula is replaced as above, and numerically **COMPUTED** in verify_part2.py)
- **How checked:**
  - Verified the telescoping sum $2(X-x)\sum_{l=1}^m A_l\sin(lu)=A_{m+1}\sin(mu)-A_m\sin((m+1)u)$ and exact row formula for $2(X-x)H$ by hand.
  - Verified all signs, factors of 2, Riemann-sum prefactor $\frac{8}{\pi}\sin^2 u\cdot\frac{\sin(u/2)}{2(1-\cos u)}=\frac{4}{\pi}\sin u\cos(u/2)$, and the single-cover tiling of $(0,\infty)$ by $|t|=|k\pi-u|$ for odd $k$ (giving $J_+$) and even $k$ (giving $J_-$).
  - Verified the concavity inequality $|x-y|=2\sin\frac{u+v}{2}\sin\frac{|u-v|}{2}\ge \sin u\,|u-v|/\pi$ and $a(v-u)=k\pi-v$, giving the $|k|>D$ strip bound and exact parameter order ($M\to\infty$, then $D\to\infty$, then $\eta\to 0$, after $a\to\infty$).
  - For the residual limit ($\rho=S+R\to 0^+$, $S/\rho\to\alpha$): with the repaired $p+q=a$ formula $\frac{1}{2}(A_p B_{q+1}-A_{p+1}B_q)$, differentiating in $S$ or $R$ produces $\frac{1}{2}(\dot{A}_p B_{q+1}-\dot{A}_{p+1}B_q)=\frac{1}{2}[\dot{A}_p(B_{q+1}-B_q)-(\dot{A}_{p+1}-\dot{A}_p)B_q]=O(a)$ (and symmetrically in $R$, with $q+1\le a$). Together with $\|\partial_S\delta\cdot H\|_{\ell_2}=O(a^{-2}\cdot a^3)=O(a)\ll O(a^{3/2})$, both $\partial_S K_{ij}$ and $\partial_R K_{ij}$ satisfy $\sum w_{ij}\delta^2(\partial K_{ij})^2=O(a^3)$ and $\sum w_{ij}\sin^2 u\,(\partial K_{ij})^2=O(a^5)$. Using $t$-independent strips $|x-y|\le M/a$ (valid since $|X-Y|=O(a^{-2})$) and Minkowski's integral inequality completes the proof.
  - Independent numerical check in verify_part2.py: at $(s,r)=(1.5,2.5)$, $J_+\approx 0.330677$, $J_-\approx 0.059813$ vs $a=160$ norms $0.330376$, $0.063159$; residual limit $J_+(g_{\mathrm{res}})\approx 0.107706$ vs $(a,\rho)=(160,0.002)$ values $0.104009$ ($\alpha=0$), $0.104229$ ($\alpha=0.3$), $0.107609$ ($\alpha=1$).

### Claim F: Strict comparison of profiles (paper.md, §6)
- **Verdict: CORRECT** (**PROVED** & **COMPUTED**)
- **How checked:** Hand proof of all analytic steps plus completely independent exact-rational verification in verify_part1.py.
- **Key verified bounds:**
  - Plancherel on the centered zero extension gives $\int_0^\infty(t^2+16)|C_g(t)|^2dt=\pi E(g_+)^2$ (and similarly for $S_g,g_-$) whenever $g(0)=g(1)=0$ (which holds for $f_{s,r}$, $f_0$, $H_{ij}$, and $g_\alpha$). The complementary Cauchy–Schwarz constants are $\sqrt{\frac{1}{2}(1-e^{-8}\mp\frac{e^{-4}-e^{-12}}{2})}$, equal to $0.703743<1/\sqrt{2}$ (for $J_+$) and $0.710218<0.711$ (for $J_-$; using $e^4>54$, $\frac{1}{2}(1+\frac{1}{108})=\frac{109}{216}<0.711^2$).
  - Fourier inversion at $w=1/2,3/2$ gives $\int_0^\infty\sin t\sin(t/2)C_{f_0}(t)\,dt=0$. On $[0,\pi]$, $C_{f_0}(t)\ge 1/6-t^2/240>0$, and $\int_0^\pi\sin t\sin(t/2)(1/6-t^2/240)\,dt=\frac{2}{9}-\frac{4\pi^2/3-224/27}{240}$. Since $\frac{8}{\pi}(\frac{104}{405}-\frac{\pi^2}{180})$ is strictly decreasing in $\pi>0$, substituting $\pi<22/7$ gives $J_0\ge\frac{16028}{31185}\approx 0.513965>\frac{1}{2}$.
  - Large angles ($\max(s,r)\ge 4$): by symmetry take $s\ge 4$. Both $\int_0^1 f^2\le \frac{1}{6s^2}-\frac{2s-\sin(2s)}{8s^5}$ and $\int_0^1 f'^2\le\frac{1}{6}+\frac{1}{4s^2}+\frac{1}{8s^3}+\frac{2}{s^2}$ hold (the cross term $-\frac{1}{s}\int_0^1\sin(2sz)\frac{\sin(2r(1-z))}{2r}\,dz$ is bounded by $1/s^2$ via integration by parts since $g(z)=\frac{\sin(2r(1-z))}{2r}$ has $g(1)=0$, $|g(0)|\le 1$, $|g'|\le 1$). Even dropping $-\frac{2s-\sin(2s)}{8s^5}\le 0$, $E(f)^2\le\frac{1}{6}+\frac{59}{12s^2}+\frac{1}{8s^3}\le\frac{731}{1536}\approx 0.475911<0.48$ for all $s\ge 4$, and $0.711\sqrt{0.48}\approx 0.492595<1/2<J_0$.
  - Bounded angles ($0\le s,r\le 4$): independent exact `Fraction` polynomial integration in verify_part1.py confirms $4E((H_{ij})_+-c_{ij}f_0)^2\le(1-c_{ij})^2$ and $4E((H_{ij})_-)^2\le 1$ for all $0\le i,j\le 7$, with maxima $0.1004509<101/1000$ at $(4,5)/(5,4)$ and $0.1594967<160/1000$ at $(0,7)/(7,0)$, and zero energy at $(0,0)$. Verified $1-c_{ij}=\min(1,4(i+j)/35)\ge(i+j)/14\implies 1-c\ge(d+e)/2$, Taylor remainder $<1/4000$ ($2.166\times 10^{-4}$), absolute series bounds $\sinh(4)/4<7$ and $\cosh(4)<28$, energy error $\le\frac{7}{2720}(d+e)<0.003(d+e)$, and $0.711\cdot 0.506=0.359766<1/2<J_0$.
  - Residual symmetric part: verified algebraically that $((H_{10})_+-c_{10}f_0)/(1-c_{10})=f_0-\frac{5}{3}[z^3(1-z)+z(1-z)^3]=(g_\alpha)_+$ identically for all $\alpha\in[0,1]$, with energy norm $\le 1/2$.

### Claim G: From limits to exact eventual attainment (paper.md, §7)
- **Verdict: CORRECT** (given repaired §§4–5 and §6) (**PROVED**)
- **How checked:** Line-by-line logical audit of the compactness/subsequence contradiction argument.
- **Reason:** Reflection maps any $(X_n,Y_n)\in Q\setminus\{(\pm 1,1)\}$ with $\lambda_n\ge L_n$ into $[0,1]^2$ with fixed parity on a subsequence; §4 bounds $(s_n,r_n)$; §5 + §6 rule out even parity and all $(s,r)\neq(0,0)$ on the odd grid; hence $Y_n\ge 0$ and $(|X_n|,Y_n)\neq(1,1)$, guaranteeing $\rho_n=s_n^2+r_n^2>0$ with $\rho_n\to 0^+$. Along a subsequence with $s_n^2/\rho_n\to\alpha\in[0,1]$, $F_{a_n}(s_n,r_n)=(1-\rho_n/20)F_{a_n}(0,0)+(\rho_n/20)R_n$ is a strict convex combination for large $n$ with $\|R_n\|_1\to J_+(g_\alpha)\le 0.711/2<J_0$ while $\|F_{a_n}(0,0)\|_1\to J_0$, contradicting $\|F_{a_n}(s_n,r_n)\|_1\ge\|F_{a_n}(0,0)\|_1$.

### Claim H: Finite-degree certificates for even $2\le n\le 18$ and control at $n=20$ (paper.md, §8 & programs/boxes.py)
- **Verdict: CORRECT** (**COMPUTED**)
- **How checked:**
  1. Verified every factor in the §8 a-posteriori error bound by hand and in verify_part2.py: $|U_p|\le p+1\le 21$, $|U_p'|\le p^2(p+1)\le 8400$, $8/(ab)\le 2/5\le 1$, Bernstein coefficient bound $|b_{r,h,p}|\le 3^p$ (proved by induction via Vandermonde convex-combination multiplication and degree elevation), $231$ nodes $\times$ $231$ basis terms, giving error $\le 231^2\cdot 3^{20}\cdot 2(42+8400)\cdot 21 / 2^{112} \approx 1.2705\times 10^{-14}<10^{-12}$, so the gap error is $<2.6\times 10^{-14}\ll 1$.
  2. Audited programs/boxes.py line by line and executed run_checks.sh (`SHA256SUMS` + all 4 programs passed byte-for-byte against `output/*.txt`).
  3. Wrote a completely independent rigorous interval-arithmetic certificate verify_boxes_indep.py (Machin's formula for $\pi$, alternating Taylor series for $\sin(p u_i),\sin(q v_j)$, exact rational Bernstein multiplication/elevation with no monomial conversion, and fixed-point interval propagation at scale $2^{100}$). Complete output:

| $n$ | `upper_x1e6` (rigorous interval) | `gap_x1e6` (rigorous interval) | Interval width | Result |
|---:|---|---|---:|---|
| 2 | `[5845559, 5845559]` | `[1237783, 1237783]` | $1.2\times 10^{-28}$ | PASS |
| 4 | `[14840835, 14840835]` | `[4489871, 4489871]` | $4.8\times 10^{-28}$ | PASS |
| 6 | `[28025027, 28025027]` | `[11163890, 11163890]` | $1.5\times 10^{-27}$ | PASS |
| 8 | `[45387845, 45387845]` | `[21813237, 21813237]` | $4.2\times 10^{-27}$ | PASS |
| 10 | `[66918451, 66918451]` | `[30360294, 30360294]` | $7.2\times 10^{-27}$ | PASS |
| 12 | `[92608813, 92608813]` | `[36999632, 36999632]` | $1.5\times 10^{-26}$ | PASS |
| 14 | `[122453161, 122453161]` | `[38878440, 38878440]` | $2.6\times 10^{-26}$ | PASS |
| 16 | `[156452769, 156452769]` | `[36079593, 36079593]` | $3.9\times 10^{-26}$ | PASS |
| 18 | `[194605814, 194605814]` | `[21448056, 21448056]` | $5.9\times 10^{-26}$ | PASS |
| 20 | `[236900953, 236900953]` | `[-4720175, -4720175]` | $9.3\times 10^{-26}$ | REJECT |

Every integer matches output/boxes.txt identically.

---

## 3. What Failed

1. **Boundary-line coefficient formula in §4 (paper.md):** The stated coefficient $\pm(A_{p-1}B_q-A_pB_{q-1})/2$ fails on the line $p+q=a$ when $(s,r)\neq(0,0)$ (counterexample: $a=4,s=2,r=1,(p,q)=(1,3)$ gives true coefficient $-0.71728358$ vs stated $\mp 0.96891242$). The true coefficient on $p+q=a$ is $(A_p B_{q+1}-A_{p+1}B_q)/2$, which yields the exact same $O(a)$ bound in §4 and §5.
2. **8-box Bernstein certificate at $n=20$ (expected negative control):** Confirmed that the 8-box certificate fails at $n=20$ with rigorous gap $-4.720175\ldots < 0$, leaving $n=20$ undecided by this subdivision.

---

## 4. What I Did Not Check

- The published journal version of [1] (*Constructive Approximation* 63 (2026), 31–65); only the arXiv v1 preprint 2412.14595.pdf was read.
- References [2] (Beberok, *J. Approx. Theory* 311, 2025), [3] (arXiv:2605.23299), and the Matlab script `Leb_MP.m` referenced in [1, §7].
- The literature/repository search record in §9 (arXiv, GitHub, Zenodo, OEIS, and external archives).
- Finer box subdivisions for $n\ge 20$, odd degrees, or scaled (Extended) Morrow–Patterson points.
- Machine-checked formalization (e.g., Lean/Coq); all proofs were checked by hand and by independent Python programs (verify_part1.py, verify_part2.py, verify_boxes_indep.py, check_sec4_coeff.py).
