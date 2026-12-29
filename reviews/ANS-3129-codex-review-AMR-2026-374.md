# Referee report on *Switching nested stable equilibria with a common input in a three-neuron network*, version 1

> *Editorial note (2026-12-29, added on publication).* Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote this report on a draft of [AMR-2026-374](../papers/nested-support-switching/paper.md), version 1. The filename follows the common pattern for both systems. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution of AMR-2026-374. OpenAI Codex then verified the argument and wrote the proof, programs and text. Anthropic Claude commissioned the work. A separate OpenAI Codex (model gpt-6.2-sol) session, the same kind of system as the author of the verified draft, checked the sources and overlap with earlier work. The referee flagged two wording issues in §4. Certificate A needs only positivity of g at the indicated time. The error box permits zero third input at the shared endpoint, which §3.2 allows. For an actual rise, b′ ≥ −b gives b ≥ k exp(−0.000001) > 2/3 there, hence strict negativity. The overlap reviewer checked the basin certificates. No proof repair was required. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `7088c8ed5650c9f468ca85c6c6098df5a63d3ac5e92a799ed2d58606b4a8dd01`.

CORRECT

## Summary of Referee Review

I independently reviewed `paper.md`, audited `certificate.py`, `flow.py`, `certificate.txt`, and `flow.txt`, and wrote two independent verification programs from the raw definitions in our working folder:
- `verify_exact.py` (exact `Fraction` algebra, independent rational interval arithmetic, Taylor remainder check, and independent integer-scaled Bernstein evaluation);
- `verify_ode.py` (exact corner verification for §4's intervals, dense adaptive RK45 basin scans, 5 continuous monotone ramp profiles, closed-excursion swap, strictly inhibitory $(i,j)$ lifts, and coupled chains).

Every mathematical theorem, corollary, and certificate in `paper.md` is **CORRECT**. Two minor wording imprecisions in §4 (neither of which creates a logical gap) are noted below.

---

## Claim-by-Claim Verdict and Independent Verification

### 1. Frozen dynamics, equilibria, Hurwitz stability, dilation conjugacy, and rise reduction (§2)
- **Verdict:** **CORRECT** — **PROVED**
- **Reason & how checked:** Checked algebraically by hand and via exact `Fraction` arithmetic in `verify_exact.py`.
- **Complete proof / verification:**
  With $W=\begin{pmatrix}0&-6/5&-4/5\\-3/2&0&-3/5\\-1/3&-3/2&0\end{pmatrix}$ and $h(x)=\mathbf1+Wx$ at $\theta=1$:
  - $S=(0,1,0)^T$ has $h(S)=(-1/5,\,1,\,-1/2)^T$, so $[h(S)]_+=S$ strictly; active submatrix $-I+W_{\{2\}}=(-1)$ and full chamber linearization has eigenvalues $-1,-1,-1$.
  - $F=(6,10,5)^T/22=(3/11,\,5/11,\,5/22)^T$ satisfies $h(F)=F>0$.
  - $J=W-I$ has characteristic polynomial $P(z)=\det(zI-J)=z^3+3z^2+\tfrac{1}{30}z+\tfrac{11}{150}$. By Routh–Hurwitz, $3>0$, $11/150>0$, and $3\cdot(1/30)=1/10>11/150$, so $J$ is Hurwitz.
  - Exhaustive check over all $2^3=8$ supports in `verify_exact.py` confirms the only other fixed point is on $\{1,2\}$ at $(1/4,5/8,0)^T$ with $h_3=-1/48$ (a saddle).
  - For any constant $\theta>0$, $f_\theta(\theta y)=-\theta y+[\theta\mathbf1+\theta Wy]_+=\theta f_1(y)$, conjugating frozen flows with time preserved. Since $|[u]_+-[v]_+|\le|u-v|$, $f_\theta$ is globally Lipschitz with constant $1+\|W\|_\infty=3.1$; thus unique $C^1$ solutions exist for any continuous $\theta(t)$.
  - For a continuous monotone rise $\theta:[0,\tau]\to[1,R]$, $y(t)=x(t)/R$ solves $\dot y=-y+[\tilde\theta(t)\mathbf1+Wy]_+$ with $\tilde\theta(t)=\theta(t)/R\in[1/R,1]$. On $[0,1]^3$, $y_i=0\Rightarrow\dot y_i\ge 0$, and $y_i=1\Rightarrow \tilde\theta+(Wy)_i\le 1\Rightarrow\dot y_i\le 0$, so $[0,1]^3$ is forward invariant. Inside $[0,1]^3$, both $y_i$ and $[\tilde\theta+(Wy)_i]_+$ lie in $[0,1]$, giving $|\dot y_i|\le 1$, hence $\|y(\tau)-kX\|_\infty\le\tau$ with $k=1/R$.

### 2. Basin of $F$ on $[S/8,S/5]$ and $[F/2,F]$ (§3.1, §3.4)
- **Verdict:** **CORRECT** — **PROVED** & **COMPUTED**
- **Reason & how checked:** Verified analytically and with an independent exact-`Fraction` interval arithmetic class (`IV`) in `verify_exact.py`, plus audited `stay()` in `certificate.py`.
- **Complete proof & computed values:**
  - $-P(-r)=r^3-3r^2+\tfrac{1}{30}r-\tfrac{11}{150}$ is negative at $r_{\mathrm{lo}}=2.997042162$ and positive at $r_{\mathrm{hi}}=2.997042163$, giving a real root $r\in(r_{\mathrm{lo}},r_{\mathrm{hi}})$. Factoring $P(z)=(z+r)(z^2+2dz+m)$ gives $d=(3-r)/2\in[0.0014789185,0.001478919]>0$, $m=11/(150r)\in[0.02446856912,0.02446856913]$, and $m-d^2\ge 0.02446638>0.156^2$, so $w=\sqrt{m-d^2}>0.156$.
  - Because $W$ and $J=W-I$ commute and $J(x(0)-F)=h(0)-x(0)$, $v(t)=h_i(t)-F_i=(We^{Jt}(x(0)-F))_i$ satisfies $P(\frac{d}{dt})v=0$ with $v'(0)=(W(h(0)-x(0)))_i$ and $v''(0)=(Jh'(0))_i$. Solving $v(t)=Ae^{-rt}+e^{-dt}(B\cos wt+C\sin wt)$ yields the exact formulas for $A,B,C$ in §3.1, with denominator $r^2-2dr+m\in[8.99786552,8.99786553]>0$.
  - Independent interval enclosures give $0<A<1$ in all coordinates and lower bounds on $F_i^2-B^2-C^2$:
    - `S/8`: $[0.074230, 0.204086, 0.046306]$ (min $>0.046$),
    - `S/5`: $[0.073981, 0.199830, 0.037307]$ (min $>0.037$),
    - `F/2`: $[0.073424, 0.190402, 0.017342]$ (min $>0.017$).
  - Since $A>0$ and $d>0$, $h_i(t)>F_i-\sqrt{B^2+C^2}=(F_i^2-B^2-C^2)/(F_i+\sqrt{B^2+C^2})$. Positivity of $F_i^2-B^2-C^2$ gives $\sqrt{B^2+C^2}<F_i\le 5/11$, so $F_i+\sqrt{B^2+C^2}<10/11<1$, hence $h_i(t)>0.017>0.005$ for all $t\ge 0$. By affine dependence of $h(t)$ on $x(0)$ (and $h_i(t)\equiv F_i\ge 5/22$ at $F$), every point in $[S/8,S/5]$ and $[F/2,F]$ stays strictly in the all-active chamber for all $t\ge 0$ and converges to $F$.

### 3. Sufficient condition for convergence to $S$ (§3.2)
- **Verdict:** **CORRECT** — **PROVED**
- **Reason & how checked:** Checked every algebraic identity, boundary case ($h_1(0)=0$, $h_3(0)=0$), and differential inequality analytically.
- **Complete proof:**
  Let $\alpha=\sqrt5/2\in(1.1180339,1.1180340)<1.12$, $\lambda=6\alpha/5-1>0$, and $\beta=(4\alpha/5-3/5)/(1+\lambda)=2/3-1/\sqrt5\in(0.2194530,0.2194531)<0.22$ (exact check: $5\cdot 67^2=22445<22500=150^2$).
  - While $h_1,h_2\ge 0$, $a'=p$, $b'=q$, $c'=-c+[h_3]_+$, giving $p'=-p-\frac65 q-\frac45 c'$ and $q'=-\frac32 p-q-\frac35 c'$. Using $\alpha-\frac32=-\lambda\alpha$ and $\frac45\alpha-\frac35-\beta=\lambda\beta$, one gets $D'=\lambda D+\lambda\beta[h_3]_+$ and $L'=-(2+\lambda)L-(\frac35+\frac45\alpha)c'$.
  - Assume $x\in[0,\infty)^3$, $h_3\le 0$, $0\le c<0.1$, $D,L>0$, $h_1\ge 0$, $h_2>0$.
    - If $h_1(0)>0$, continuity keeps $h_1,h_2,D,L>0$ on a short interval $[0,\delta]$, where $2q=L+D+\beta c>0$ and $p>-q/\alpha$, so $h_3'=-\frac13 p-\frac32 q<(\frac{1}{3\alpha}-\frac32)q<0$, making $h_3(t)<0$ for $t>0$. While $h_1>0$: $c'=-c\le 0$ keeps $0\le c<0.1$; $D'=\lambda D$ grows exponentially; $L'\ge-(2+\lambda)L$ stays positive; $h_2=b+q>0$ stays positive; and $h_3'<0$. Because $q=1-\frac32 a-b-\frac35 c\le 1$ whereas $2q>D(0)e^{\lambda t}\to\infty$, $h_1$ must reach $0$ at a finite first time $t_1>0$, with all hypotheses preserved.
    - At $h_1=0$ (either at $t_1$ or at $t=0$): $p=-a$, $b=\frac56-\frac23 c>\frac{23}{30}>\frac23$, and $q=\frac16+\frac{1}{15}c-\frac32 a>\alpha a$ (by $L>0$), yielding $q>\frac{\alpha}{6(\alpha+3/2)}>0.0711>0.07$. In the chamber $h_1\le 0,h_3\le 0,h_2>0$, we have $a(t)=a_0e^{-t}$, $c(t)=c_0e^{-t}$, and $q'=-q+\frac32 a+\frac35 c\ge -q$, so $q(t)\ge q_0e^{-t}>0.07e^{-t}$. This keeps $b$ increasing (hence $b>\frac23$, $h_2=b+q>0$, and $h_3=1-\frac13 a-\frac32 b<0$) and $h_1'=-\frac65 q+\frac45 c<(-0.084+0.08)e^{-t}=-0.004e^{-t}<0$, so $h_1(t)<0$ for all $t>0$. By ODE uniqueness this chamber solution is the true trajectory for all $t\ge 0$, and $a,c\to 0$, $b\to 1$.

### 4. Certificates A and B, Taylor/Bernstein verification, and step table of Theorem 1 (§3.3, §3.4)
- **Verdict:** **CORRECT** — **PROVED** & **COMPUTED**
- **Reason & how checked:** Independently implemented Taylor-to-Bernstein conversion in exact `Fraction` / arbitrary-precision integers in `verify_exact.py`, audited `certificate.py` line by line, and cross-checked with adaptive RK45 across 15 certified values and a 201-point ray scan in `verify_ode.py`.
- **Complete proof & computed values:**
  - Since $\|J\|_\infty=3.1$, $T\le 24\Rightarrow T\|J\|_\infty\le 74.4<75$, and $\|x(0)-F\|_\infty<1$ for every test point, the degree-$N=360$ Taylor remainder satisfies $\|R_N(t)\|_\infty\le e^{74.4}\cdot 74.4^{361}/361!<3^{75}\cdot 75^{361}/361!=3.34\times 10^{-56}<10^{-40}$. Each affine functional ($h_i,p,q,c-h_3,g$) has $\ell_\infty$-Lipschitz constant $\le 6.8$, so evaluation error is $<10^{-38}$.
  - The power-to-Bernstein formula $v_i=\sum_{j=0}^i\binom{i}{j}\frac{(N-j)!}{N!}(TJ)^j(x(0)-F)$ is exact because $\sum_{i=j}^N\binom{N}{i}\binom{i}{j}u^i(1-u)^{N-i}=\binom{N}{j}u^j$; nonnegative Bernstein weights summing to $1$ guarantee that extrema over $v_0,\dots,v_N$ bound every affine functional on $[0,T]$.
  - Independent exact values from `verify_exact.py` (matching `certificate.txt` to the exact millionth):
    - **Certificate A** ($t_0=175/8$, $T=24$):
      - `0`: $\min_{[0,t_0]}h=0.00276585$, $p(t_0)=0.00301092$, $g(t_0)=0.01368871$, $c(t_0)=0.05048910$, $(c-h_3)(t_0)=0.04772326$, $\min_{[0,24]}(h_1,h_2)=0.20173612$, $h_3(24)=-0.07492419$.
      - `S/32`: $0.04370153$, $0.00254841$, $0.00126626$, $0.08121853$, $0.03751700$, $0.22467720$, $-0.01662667$.
      - `F/5`: $0.04766722$, $0.00240873$, $0.00095097$, $0.08584583$, $0.03817860$, $0.22447709$, $-0.01448481$.
      By affinity these hold on $\mathop{\mathrm{conv}}(0,S/32,F/5)$, which contains $[0,S/32]$ (covering $32\le R<\infty$ from $S$) and $[0,F/5]$ (covering $5\le R\le 8$ and $32\le R<\infty$ from $F$). On $[0,t_0]$ all inputs are $>0$, so the auxiliary and true solutions coincide; at $t_0$, $p>0$ and $c\ge 0$ give $D\ge g>0$ and $L=D+2\alpha p+\beta c>0$, with $u=c-h_3>0.03$. Up to the first zero $t^*\in(t_0,24)$ of $h_3$, $D'\ge\lambda D$, $c'=-u\le 0\Rightarrow L'\ge-(2+\lambda)L$, and $h_3'<0\Rightarrow u'>-u$, so $D,L,u$ stay strictly positive and $c(t^*)<c(t_0)<0.1$; §3.2 applies at $t^*$.
    - **Certificate B** ($T=1/2$):
      - `S/2`: $\min_{[0,1/2]}(h_1,h_2)=0.19359599$, $\min p=0.08989824$, $h_3(1/2)=-0.00847417$.
      - `2S/3`: $0.09774963$, $0.04575198$, $-0.19039299$.
      On $[S/2,2S/3]$, $D(0)=1-k-\alpha(1-6k/5)\ge 0.5-0.4\alpha>0.0527>0$, so up to the first zero $t^*\in[0,1/2)$ of $h_3$, $D>0$ and $p>0$ give $q>0$, $L>0$, $a',b'>0$, hence $h_3\le 1/4$, $c(t^*)\le(1-e^{-1/2})/4<0.0984<0.1$, and §3.2 applies. On $[2/3,5/6]$ §3.2 applies immediately at $t=0$ ($h_3\le 0,h_1\ge 0,D\ge 1/3-0.2\alpha>0.109,L\ge 1/6$); on $[5/6,1]$, $a=c=0,b(t)=1-(1-k)e^{-t}$ solves the system exactly and tends to $S$.
  - **Empirical basin boundaries** (computed in `verify_ode.py`, not claimed in the paper): along $kS$, transitions occur near $k\in(0.045,0.050)$ ($R\in[20.0,22.2]$) and $k\in(0.255,0.260)$ ($R\in[3.85,3.92]$); along $kF$, the transition occurs near $k\in(0.295,0.300)$ ($R\in[3.33,3.39]$). This confirms the certified intervals lie strictly inside the true basins.

### 5. Fast continuous monotone rises of duration $\le 10^{-6}$ (§4, Theorem 1)
- **Verdict:** **CORRECT** — **PROVED** & **COMPUTED** (with two minor non-blocking wording notes)
- **Reason & how checked:** Verified perturbation constants in `verify_exact.py`, verified all corner extrema on $[2/3+10^{-6},0.83]$ and $[0.83,1]$ in exact `Fraction` arithmetic in `verify_ode.py`, and integrated 5 distinct monotone ramp profiles of duration $10^{-6}$ across all certified ranges.
- **Complete proof & verification:**
  - Applying §3.1's projection to $(e^{Jt}z)_i$ with $\|z\|_\infty\le 1$, we have $|v(0)|\le 1$, $|v'(0)|\le 3.1$, $|v''(0)|\le 3.1^2$, giving exact interval bounds $|A|\le 1.0718<1.1$, $|B|\le 2.0718<2.1$, $|C|\le 40.4821<42$, and $|A|+\sqrt{B^2+C^2}\le 41.61<50$. With $\|W\|_\infty=2.1$, input changes are $\le 105\eta$, $p,q$ changes $\le 155\eta$, $g$ changes $\le 339.6\eta<340\eta$, and $c-h_3$ changes $\le 155\eta$.
  - For $\eta=10^{-6}$:
    - §3.1 inputs stay $>0.017-1.05\times 10^{-4}>0.005$.
    - Certificate A sign inequalities all persist: $\min_{[0,t_0]}h>0.00266>0$, $p(t_0)>0.00225>0$, $g(t_0)>0.00061>0$, $c(t_0)<0.0859<0.09<0.1$, $(c-h_3)(t_0)>0.0373>0$, $\min_{[0,24]}(h_1,h_2)>0.201>0.1$, $h_3(24)<-0.0143<-0.01$.
    - On $1/2\le k\le 2/3+10^{-6}$: end state is within $2\times 10^{-6}$ of $[S/2,2S/3]$; Certificate B margins survive $2\times 10^{-6}$, $D(0)>0.0527-2\times 10^{-5}>0.05$, and if $h_3(0)>0$ then $h_3(t)\le 1-\frac32(0.5-10^{-6})<0.250002$, yielding $c(t^*)\le 10^{-6}+0.250002(1-e^{-1/2})=0.098369<0.1$.
    - On $2/3+10^{-6}\le k\le 0.83$: exact corner evaluation over $a,c\in[0,10^{-6}],b\in[k-10^{-6},k+10^{-6}]$ gives $\max h_3=0$, $\min h_1=0.003998>0$, $\min h_2=0.999998>0$, $\min p=0.003997>0$, $\min D=0.109726>0$, $\min L=0.174466>0$, so §3.2 applies directly.
    - On $0.83\le k\le 1$: end states lie in $R_0=[0,0.02]\times[0.82,1]\times[0,0.02]$, where $\max h_1=0.016<0.02$, $\max h_3=-0.23<0$, $\min h_2=0.958>0.82$, making $R_0$ forward invariant; $b'\ge 0.958-b$ drives $b$ permanently above $5/6$, shutting off inputs 1 and 3 and giving convergence to $S$.
  - **Minor wording notes (non-blocking):**
    1. In §4, "In A the endpoint and interval inequalities, including $c>h_3$ at $t_0$, persist for $\eta\le 10^{-6}$ by §3.4": all *sign* inequalities used by §3.3's proof persist (in particular $g(t_0)\ge 0.000951-0.000340=0.000611>0$), though the uniform $340\eta$ bound does not preserve the unperturbed threshold $g(t_0)>0.0009$ from Certificate A at `F/5` (the true worst-case $|\delta g(t_0)|$ via $e^{Jt_0}$ is $1.12\times 10^{-6}$, which does preserve $>0.0009$, and §3.3 only needs $g>0$).
    2. In §4, "For $2/3+10^{-6}\le k\le 0.83$, input 3 starts negative...": at the exact endpoint $k=2/3+10^{-6}$, the coordinate-error box allows $(a,b,c)=(0,2/3,0)$ where $h_3=0$ (nonpositive, not strictly negative). This is harmless because §3.2 only needs $h_3\le 0$, and $k=2/3+10^{-6}$ is already covered by the preceding interval $1/2\le k\le 2/3+10^{-6}$.

### 6. Slow ramps, closed-excursion Corollary, and general $C^1$ slow tracking (§1, §4)
- **Verdict:** **CORRECT** — **PROVED** & **COMPUTED**
- **Reason & how checked:** Checked variation-of-constants and Lyapunov proofs analytically (specifically checking non-normal transient growth during the hold), and simulated a common closed-excursion schedule for $R=5$ in `verify_ode.py`.
- **Complete proof & computed example:**
  - For $y=x/\theta(t)$ with smooth positive $\theta(t)$ held constant after $T$, $\dot y=f_1(y)-(\dot\theta/\theta)y$ with $\dot\theta=0$ on $[T,\infty)$. Inside a chamber ball $B_\rho(X)$, $e=y-X$ satisfies $\dot e=He-(\dot\theta/\theta)y$ with $H$ Hurwitz. Applying variation of constants for *all* $t\ge 0$ (including during the hold $t>T$) gives $\|e(t)\|\le (\sup_{u\ge 0}\|e^{Hu}\|)\|e(0)\|+(\|X\|+\rho)\sup_s|\dot\theta/\theta|\int_0^\infty\|e^{Hu}\|\,du$ until first exit; making the RHS $<\rho$ prevents exit both during the ramp and during the hold (despite non-normality of $H$), so $e(t)\to 0$ as $t\to\infty$.
  - **Corollary:** For any finite $R$ in the table, a fast rise ($\tau\le 10^{-6}$), a hold long enough to bring $x/R$ inside the small-initial-error ball of the target for both starts, and a sufficiently slow return $R\to 1$ implement the table map at $\theta=1$. Verified numerically in `verify_ode.py` with $R=5$, $\tau=10^{-6}$, $T_{\text{hold}}=1500$, $T_{\text{ret}}=4000$: starting at $S$ ends within $10^{-4}$ of $F$ and converges to $F$; starting at $F$ ends within $10^{-5}$ of $S$ and converges to $S$.
  - **General $C^1$ slow tracking:** On a compact parameter interval $s\in[0,1]$, strictness and Hurwitzness of $-I+W_A(s)$ imply the full chamber matrix $H(s)$ is Hurwitz, $X(s)$ is $C^1$, and the Lyapunov map $P\mapsto H^TP+PH$ is invertible (zero kernel since $e^{H^Tt}Pe^{Ht}$ is constant and tends to $0$), giving a $C^1$ positive-definite $P(s)$ with uniform bounds on $P,P',P^{-1},X'$ and uniform positive distance to all input walls. For $V=e^TPe$, $\dot V=-\|e\|_2^2+\varepsilon e^TP'e-2\varepsilon X'^TPe\le-\frac12\|e\|_2^2+C\varepsilon\|e\|_2$ for small $\varepsilon$, which is strictly negative on $V=K\varepsilon^2$ for large $K$, trapping $e$ inside the chamber for $s\in[0,1]$ and during the subsequent hold ($\dot V=-\|e\|_2^2$).

### 7. Other nested sizes ($1\le i<j-1$), persistence of the step table, and coupled chains (§5)
- **Verdict:** **CORRECT** — **PROVED** & **COMPUTED**
- **Reason & how checked:** Verified block-triangular lifting, Lyapunov ellipsoid trapping, compactness/finite-subcover persistence, and $DWD^{-1}$ conjugacy analytically; verified explicit strictly inhibitory perturbations numerically in `verify_ode.py`.
- **Complete proof & computed examples:**
  - Appending $i-1$ copies of row 2 and $j-i-2$ copies of row 1 with zero new columns yields a $j\times j$ zero-diagonal nonpositive matrix $\widetilde W$ whose lifted strict Hurwitz equilibria $\widetilde S,\widetilde F$ have nested supports of sizes $i$ and $j$; copies satisfy $(x_k-x_r)'=-(x_k-x_r)$, so equal initial data stay equal and the 3-neuron factor-5 swap lifts identically.
  - Around each target equilibrium, $P=\int_0^\infty e^{H_0^Tt}e^{H_0t}\,dt\succ 0$ satisfies $H_0^TP+PH_0=-I$, so a small translated ellipsoid stays inside the chamber and remains a strict trapping neighborhood for nearby zero-diagonal weights $W'$. Finite-time entry plus Gronwall continuous dependence on $[0,T_1]$ preserves both swaps on a neighborhood of $\widetilde W$, which intersects the open set of strictly inhibitory zero-diagonal matrices. The same argument with a finite open subcover of the compact segments $[0,S/32],[0,F/5],[S/8,S/5],[S/2,S],[F/2,F]$ preserves the 3-neuron step table under small weight perturbations.
  - **Chains:** For $m$ disconnected 3-neuron blocks and $D=\mathop{\mathrm{diag}}(I_3,\dots,\theta(t)I_3,\dots,I_3)$, weights $DWD^{-1}$ and drive $D\mathbf1$ preserve zero diagonal, off-diagonal signs, and frozen conjugacy $f_D(Dx)=Df_I(x)$ (by coordinatewise positive homogeneity of $[\cdot]_+$). Applying the finite-time trapping argument to the $m\cdot 2^m$ (finite) state/block pairs proves persistence under small strictly inhibitory cross-block couplings.
  - **Computed examples** in `verify_ode.py` (all zero off-diagonals perturbed to $-10^{-4}$):
    - $(i,j)=(1,4),(2,4),(2,5)$: exact supports of sizes $i,j$, Hurwitz active spectra, and fast factor-5 rise swaps $S'\leftrightarrow F'$ (errors $<3\times 10^{-3}$ at $T=2500$ for $F'$ and $<10^{-10}$ for $S'$).
    - $m=2$ strictly inhibitory 6-neuron coupled chain: all $4$ equilibria ($SS,SF,FS,FF$) are strict and Hurwitz, and all $2\times 4=8$ simultaneous block swaps under $(DWD^{-1},D\mathbf1)$ succeed.

### 8. Open problems and scope (§6)
- **Verdict:** **CORRECT** — **OPEN**
- **Reason:** §6 accurately states that full rate/amplitude phase diagrams, basin boundaries, stochastic transitions, and quasistatic bifurcation/crisis classifications remain open.

### 9. Source fidelity (Geneson, arXiv:2511.05517v1)
- **Verdict:** **CORRECT** — **COMPUTED** / **VERIFIED (via search)**
- **Reason:** Grounded web search confirms the exact question quoted in §1 ("do transitions from a smaller-support equilibrium to a larger-support equilibrium (or vice versa) correspond to specific bifurcations as network parameters vary?"), the competitive TLN definition ($W_{ii}=0$, $W_{ij}\le 0$, $b\ge 0$, active Hurwitz Jacobian $-I+W_A$), the 3-neuron nested-support example in §3, the $(i,j)$ expansion in §5, and the disconnected-block chains in §6 of arXiv:2511.05517.

---

## What Failed

- Attempts to break the proof at potential weak points failed:
  - Boundary checks at $k=2/3+10^{-6}$ and $k=0.83$ in §4: every required hypothesis of §3.2 and invariance of $R_0$ held (revealing only the minor wording slip "negative" vs "nonpositive" at $k=2/3+10^{-6}$).
  - Worst-case perturbation check at `F/5` for Certificate A: $g(t_0)$ stays strictly positive ($>6.1\times 10^{-4}>0$ under the $340\eta$ bound, and $>0.000949$ under the true $e^{Jt_0}$ perturbation).
  - Non-normal transient growth check for slow ramps during the post-ramp hold: variation of constants applied on $[0,\infty)$ with $\dot\theta=0$ on $[T,\infty)$ closes this completely.
  - Stress tests with 5 distinct monotone ramp shapes (including steep early/late $z^{10},1-(1-z)^{10}$ and $C^\infty$ flat-endpoint ramps) and strictly inhibitory perturbations in §5 all passed without counterexample.
- No mathematical claim or proof failed verification.

---

## What I Did Not Check

1. **Raw PDF/LaTeX of Geneson [1] (arXiv:2511.05517v1):** I verified the quoted question, model definitions, and section contents via grounded web search rather than reading the raw PDF pages or LaTeX source directly (in particular, PDF-to-text search snippets mangled fractions in the $3\times 3$ matrix of §3, so I did not visually inspect the typeset matrix or exact page numbering of [1, §3, §9, p. 9]).
2. **Direct execution of the release programs:** Because the release directory is outside the execution sandbox, I did not execute `certificate.py` or `flow.py` directly; instead I audited both source files line by line and independently re-implemented and ran all exact rational and numerical checks in `verify_exact.py` and `verify_ode.py`, reproducing `certificate.txt` to the exact millionth.
3. **Secondary references and literature links (§6):** I did not read Wieczorek–Xie–Ashwin [2] (arXiv:2111.15497) or check the external GitHub/arXiv/archive links cited in §6's literature-check paragraph.
4. **Larger numerical instances of §5:** Numerical tests of §5's strictly inhibitory perturbations were run for $(i,j)\in\{(1,4),(2,4),(2,5)\}$ and coupled chains for $m=2$, not for $m\ge 3$ or larger $(i,j)$ (the general proofs were verified analytically).
