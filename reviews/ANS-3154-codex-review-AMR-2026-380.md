# Referee report on *A discontinuous Maker–Breaker transition with leaves hidden among winning branches*, version 1

> *Editorial note (2026-12-30, added on publication).* Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote this report on a draft of [AMR-2026-380](../papers/hidden-leaves/paper.md), version 1. The filename follows the common pattern for both systems. Google Gemini (model gemini-4-neon-high, via Antigravity CLI) wrote the first solution of AMR-2026-380. OpenAI Codex then repaired the strategy argument and narrowed the continuity claim and wrote the proof, programs and text. Anthropic Claude commissioned the work. A separate OpenAI Codex (model gpt-6.2-sol) session, the same kind of system as the author of the verified draft, checked the sources and overlap with earlier work. The draft referee noted a minor point about completing the simulated strategy after a loss. The separate Codex reviewer checked the hidden-leaf argument, the capped ranks and the jump estimates. No proof repair was required. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `d3aad77646662c08dfd2b6152691e5dadbe53823573380e11ceb5ff953061c92`.

CORRECT

## Results and Per-Claim Verdicts

Independent review of [paper.md](../papers/hidden-leaves/paper.md), [positions.py](../papers/hidden-leaves/programs/positions.py), [check.py](../papers/hidden-leaves/programs/check.py), and [check.txt](../papers/hidden-leaves/output/check.txt), using independent scripts `referee_verify.py` and `referee_extra_check.py`.

| Claim | Referee Verdict | Status | Reason & Method of Verification |
|---|---|---|---|
| **Source alignment & game setup** (ternary GW tree $N\in\{0,3\}$ with $\mathbb{P}(N=3)=r\in(1/3,1]$, signal $I(v)$, Vilkas §7 question) | **CORRECT** | **PROVED** | Verified game rules, internal/external vertices, Lemma 4.1 & Corollary 4.2, and the §7 open question via arXiv:2412.08334 excerpts; confirmed $I(v)$ is a well-defined function of the rooted descendant subtree $T_v$ strictly coarser than $T_v$. |
| **Full-information benchmark** ($u_{n+1}=ru_n^2(3-2u_n)$, $r_*=8/9$, $s=(3+\sqrt{9-8/r})/4$ for $r\ge r_*$, $p_{\rm full}=1-s$, $\bar p_{\rm full}=1-r+r(1-s)^3$, $p=\bar p=1$ below $r_*$) | **CORRECT** | **PROVED** & **COMPUTED** | Proved analytically from binary rank recursion, fixed-point monotonicity, lexicographic finite-rank defense, and countable union over addresses; numerically checked in `referee_verify.py`. |
| **Reduction to the game on star groups** (local defense of ordinary vertices, posterior $d/(s+ud)$, exact equivalence of full and reduced game values) | **CORRECT** | **PROVED** & **COMPUTED** | Proved analytically via Bayes update on adaptive symmetric-information play and bidirectional strategy-lifting couplings; verified posteriors across all action triples and 3 parameters, 490 ordinary rank profiles, exact expanded-vs-reduced minimax ($h=1,\dots,4$), and 255 direct random-tree simulations in `referee_verify.py` and `referee_extra_check.py`. |
| **Theorem 1 — survival & jump** ($p,\bar p\le 3/4$ on $[r_*,1]$) | **CORRECT** | **PROVED** & **COMPUTED** | Proved analytically via $c\le 5/18$, $h\ge 27/31$, and the stopped supermartingale $(2/3)^S$ (step factor $\le 59/62<1$); verified algebraically at 7 rational $s\in[3/4,1]$ and tightened via horizon-10 upper bounds at $r=8/9$. |
| **Theorem 1 — strict gap from full information** ($p(r_*)\ge \frac14+\frac1{18}$, $\bar p(r_*)\ge \frac18+\frac1{243}$, strict gaps on $[r_*,1)$) | **CORRECT** | **PROVED** & **COMPUTED** | Proved analytically on disjoint events using uniform cuts on fresh triples (gains $se/3=rs^2(1-r)>0$ and $se^2/9=r^2s^3(1-r)^2>0$); confirmed by independent exact minimax bounds at $r=8/9$ and $r=9/10$. |
| **Theorem 1 — right-continuity at $r_*$, value, and optimal infinite strategies** | **CORRECT** | **PROVED** | Proved analytically: uniform convergence $0\le V_n-V\le z^L+(1-\eta^L)^{\lfloor n/L\rfloor}$ on $[r_*,1]$ gives continuity on $[r_*,1]$; Maker's optimal strategy follows from diagonal extraction on closed safety events; Breaker's optimal strategy follows from the limiting Bellman supermartingale + optional stopping at $\tau_L$. |
| **Theorem 2 — capped-rank comparison** (continuous transition at unique $r_K$ solving $3r_K u_{K-1}(r_K)(2-u_{K-1}(r_K))=2$, $r_K\uparrow 8/9$ strictly from $2/3$, convergence to $p_{\rm full},\bar p_{\rm full}$ as $K\to\infty$) | **CORRECT** | **PROVED** & **COMPUTED** | Proved analytically via frontier conditional independence, exact reduction to the $Y-2$ random walk, exact mean formula, martingale/exponential extinction bounds, lower-semicontinuity at $r_K$, and $K\to\infty$ weak convergence; verified by exact bucket enumeration ($K=1,\dots,6$), 60-digit threshold bracketing, and closed-form exact extinction probabilities $p^{(K)},\bar p^{(K)}$ in `referee_verify.py`. |
| **Numerical checks & saved outputs** ([positions.py](../papers/hidden-leaves/programs/positions.py), [check.py](../papers/hidden-leaves/programs/check.py), [check.txt](../papers/hidden-leaves/output/check.txt)) | **CORRECT** | **COMPUTED** | Independently reproduced every number, horizon 1–9 bound, 7 threshold brackets, and all 4 rejected controls from scratch in `referee_verify.py`; audited the directed integer rounding in [check.py](../papers/hidden-leaves/programs/check.py). |

---

## Complete Proofs and Examples

### 1. Full-Information Benchmark and Subcritical Regime (**PROVED**)

For a rooted tree $T$ with vertex degrees in $\{0,3\}$, let $R(v)\in\mathbb{Z}_{\ge 0}\cup\{\infty\}$ be the supremum of heights of complete binary subtrees rooted at $v$. Since a vertex is a leaf iff it has $0$ children and every non-leaf has $3$ children each of rank $\ge 0$, we have $R(v)=0$ iff $v$ is a leaf, and for a non-leaf with child ranks $r_1\ge r_2\ge r_3$,
$$R(v)=1+r_2.$$
Hence $R(v)\ge n+1$ iff $v$ has at least two children of rank $\ge n$, and $R(v)=\infty$ ("good") iff $v$ has at least two good children (by finite branching, $\sup<\infty$ if $r_2<\infty$). Iterating gives an infinite complete binary subtree rooted at $v$, and conversely such a subtree forces $R(v)=\infty$.

Let $u_n=\mathbb{P}(R(0)\ge n)$ and $s=\mathbb{P}(R(0)=\infty)$. Then $u_0=1$ and
$$u_{n+1}=r\bigl(3u_n^2(1-u_n)+u_n^3\bigr)=ru_n^2(3-2u_n)=:f_r(u_n).$$
On $[0,1]$, $f_r'(x)=6rx(1-x)\ge 0$ and $f_r(1)=r\le 1$, so $u_n$ decreases monotonically to the largest fixed point $s\in[0,1]$ of $f_r$. The nonzero fixed points satisfy $2rx^2-3rx+1=0$, with discriminant $r(9r-8)$. Thus:
- For $r<r_*:=8/9$, $s=0$. By a countable union over all Ulam–Harris addresses $v\in\{1,2,3\}^*$, almost surely no vertex of $T$ is good. Under $I(v)$, every $\star$ is then almost surely a leaf (rank $0$), so Breaker's finite-rank defense applies to both starts and $p(r)=\bar p(r)=1$.
- For $r\in[r_*,1]$, both roots $\frac{3\pm\sqrt{9-8/r}}{4}$ lie in $[1/2,1]$, so $s=\frac{3+\sqrt{9-8/r}}{4}\in[3/4,1]$, strictly increasing and continuous in $r$. Under full information (Vilkas Lemma 4.1 & Corollary 4.2), Breaker wins iff the root is not good (Breaker first: $p_{\rm full}=1-s$) or has no good children (Maker first: $\bar p_{\rm full}=1-r+r(1-s)^3$). At $r_*=8/9$, $s=3/4$, giving $p_{\rm full}=1/4$ and $\bar p_{\rm full}=1/9+(8/9)(1/4)^3=1/8$.

### 2. Local Defense, Posterior Law, and Game Reduction (**PROVED**)

Set $d=1-r$ and $b=r-s$, so the three vertex types (good, leaf, ordinary) have unconditional probabilities $(s,d,b)$ summing to $1$.

1. **Local defense of ordinary vertices.** When Maker opens an ordinary vertex $v$ of finite rank $m=R(v)\ge 1$, its children $w_1,w_2,w_3$ become external and reveal $I(w_i)$. Because $I(v)=(R(v),T_v^{(2)})$ displays $v$'s tree through grandchildren with identifiable child edges, Breaker sees each $w_i$'s degree ($0$ or $3$):
   - $I(w_i)=\star$ with degree $0 \implies w_i$ is a leaf ($R(w_i)=0$);
   - $I(w_i)=\star$ with degree $3 \implies w_i$ is good ($R(w_i)=\infty$);
   - $I(w_i)=(R(w_i),T_{w_i}^{(2)}) \implies w_i$ is ordinary with known finite rank $R(w_i)\ge 1$.
   Since $m=1+r_2<\infty$, at most one child has $R(w_i)\ge m$ (in particular at most one is good). Cutting a child of maximum inferred rank leaves only children of finite rank $<m$. If Maker later opens a surviving known leaf, Breaker takes an extra cut elsewhere. Between successive star openings, the finite frontier-count vector $(c_M,\dots,c_0)\in\mathbb{Z}_{\ge 0}^{M+1}$ of non-star/known-leaf vertices strictly decreases in the well-ordered lexicographic order, so only finitely many such moves can occur between star openings or after all stars are exhausted.

2. **Conditional offspring law and posterior inside a star triple.** Conditioned on a good parent (probability $s$), independence of child subtrees gives
   $$c=\frac{3rs^2 b}{s}=3rsb,\qquad e=\frac{3rs^2 d}{s}=3rsd,\qquad j=\frac{rs^3}{s}=rs^2,$$
   with $c+e+j=rs(3(1-s)+s)=rs(3-2s)=1$. At $r_*=8/9$, $(s,b,d)=(3/4,5/36,1/9)$ and $(c,e,j)=(5/18,2/9,1/2)$.

   Conditioned on the children's types, each good child's subtree is an independent fresh GW tree conditioned on goodness, and any ordinary child's entire signal is independent of the good subtrees. In a star triple (the event of $3$ starred children, probability $e+j$), the four ordered type assignments $(G,G,G),(L,G,G),(G,L,G),(G,G,L)$ have weights proportional to $s^3,s^2d,s^2d,s^2d$. Because both players observe the same public history and players' private randomizations are conditionally independent of hidden types given the public history, unseen cuts leave the posterior unchanged. After opening $3-u$ good slots (with $u\in\{1,2,3\}$ slots never opened, including unseen cuts), the consistent assignments have weights proportional to $s^u$ for all-good and $ds^{u-1}$ for each of the $u$ unopened positions of a single leaf. Thus any available star in the group is a leaf with probability
   $$\frac{d}{s+ud}\le\frac{d}{s+d},$$
   and once a leaf is opened, all remaining slots in that group are good (leaf probability $0$). Hence every available star in the reduced groups is good with conditional probability at least $h:=s/(s+d)$.

3. **Reduction equivalence.**
   - A leaf root or ordinary root with $0$ good children loses for Maker under local defense.
   - At an ordinary root with $1$ good child $v_1$, $T_0^{(2)}$ identifies $v_1$ among stars and reveals only $v_1$'s degree ($3$, already forced by goodness), while $R(0)=1+\max(R(v_2),R(v_3))$ reveals nothing further about $T_{v_1}$; hence $T_{v_1}$ is a fresh independent good tree. When Breaker starts, Breaker cuts $v_1$ and wins by local defense. When Maker starts, this corresponds to reduced initial state $((1,0),)$ (one known good star).
   - *Maker lifting:* Given any reduced Maker policy $\mu$, play $\tilde\mu$ solely on reduced star groups; whenever Breaker cuts outside the active simulated stars, simulate that cut as deleting an arbitrary simulated star and ignore it thereafter. Ordinary-branch signals are independent of untouched star interiors, so any full Breaker policy $\tilde\beta$ induces a reduced Breaker policy $\beta$ (simulating ordinary signals privately) with $\mathbb{P}_{\tilde\mu,\tilde\beta}(\text{Maker wins})\ge \mathbb{P}_{\mu,\beta}(\text{Maker wins})$.
   - *Breaker lifting:* Given any reduced Breaker policy $\beta$, lift it to $\tilde\beta$ by defending ordinary openings locally, taking an extra cut on a real star (marked as an unavailable placeholder in the simulation) when Maker opens a known leaf, and redirecting any $\beta$-cut of a placeholder to another real star (marked as a new placeholder). Any full Maker policy $\tilde\mu$ induces a reduced Maker policy $\mu$ (privately simulating side ordinary branches, playing real star openings in the reduced game, and continuing arbitrarily if real stars run out while placeholders remain). Since infinite play in the full game forces infinitely many real star openings (so real stars never run out), $\{\tilde\mu\text{ wins vs }\tilde\beta\}\subseteq\{\mu\text{ wins vs }\beta\}$, giving $\mathbb{P}_{\tilde\mu,\tilde\beta}(\text{Maker wins})\le \mathbb{P}_{\mu,\beta}(\text{Maker wins})$.

### 3. Proof of Theorem 1 (**PROVED**)

Fix $r\in[r_*,1]$, so $s\in[3/4,1]$ and $r=\frac{1}{s(3-2s)}$. Then
$$r-s=\frac{1-3s^2+2s^3}{s(3-2s)}=\frac{(1-s)^2(1+2s)}{s(3-2s)},\qquad c=3rs(r-s)=\frac{3(1-s)^2(1+2s)}{s(3-2s)^2}.$$
On $[3/4,1]$, both $\frac{1-s}{3-2s}$ (derivative $\frac{-1}{(3-2s)^2}<0$) and $\frac{1+2s}{s}$ are positive and decreasing, so $c\le c(3/4)=5/18$. Since $s$ increases and $d=1-r$ decreases with $r$, $h=\frac{s}{s+d}\ge\frac{3/4}{3/4+1/9}=\frac{27}{31}$.

Let $S_t$ be the number of stars at Maker's $t$-th turn in the reduced game, stopped at $0$, and set $z=2/3$. On $\{S_t\ge 1\}$:
- A good opening (prob $p_{\rm good}\ge h$) gives $S_{t+1}-S_t=0$ (prob $c$) or $+1$ (prob $1-c$).
- A leaf opening (prob $1-p_{\rm good}\le 1-h$) gives $S_{t+1}-S_t=-2$ if $S_t\ge 2$ and $-1$ if $S_t=1$; in either case $z^{S_{t+1}-S_t}\le z^{-2}=9/4$.

Since $c+(1-c)z\le \frac{5}{18}+\frac{13}{18}\cdot\frac{2}{3}=\frac{41}{54}<\frac{9}{4}$,
$$\mathbb{E}\bigl[z^{S_{t+1}-S_t}\mid\mathcal{F}_t\bigr]\le h\bigl[c+(1-c)z\bigr]+(1-h)z^{-2}\le \frac{27}{31}\cdot\frac{41}{54}+\frac{4}{31}\cdot\frac{9}{4}=\frac{59}{62}<1.$$
Thus $(z^{S_t})_{t\ge 0}$ is a bounded supermartingale, so $\mathbb{P}(\tau_0<\infty\mid\mathcal{F}_0)\le z^{S_0}$ under *every* star policy for Maker and *every* Breaker policy. For a good root (prob $s\ge 3/4$), $S_0\ge 1$ even after Breaker's initial cut, so Maker's win probability is at least $s(1-z)\ge (3/4)(1/3)=1/4$; hence $p(r),\bar p(r)\le 3/4$ throughout $[r_*,1]$.

**Strict gaps on $[r_*,1)$.** Breaker uses local defense on non-good roots and cuts uniformly at random on fresh star triples:
- *Breaker first:* On the event (prob $se$, disjoint from $\{0\text{ not good}\}$) that the root is good with $2$ good children and $1$ leaf, all $3$ children are indistinguishable stars. Uniform cut removes a good child with prob $2/3$; Maker must then open one of the two remaining symmetric stars, hitting the leaf with prob $1/2$, after which Breaker cuts the last star. Extra win probability: $\ge se/3=rs^2(1-r)>0$ ($1/18$ at $r_*$).
- *Maker first:* On the same initial triple (prob $se$, disjoint from $\{0\text{ has }0\text{ good children}\}$), Maker hits the leaf on turn $1$ with prob $1/3$. Breaker cuts one of the two remaining good stars; Maker must open the sole surviving good child, which independently produces a fresh $(2\text{ good},1\text{ leaf})$ triple with prob $e$, triggering the Breaker-first trap (prob $1/3$). Extra win probability: $\ge se^2/9=r^2s^3(1-r)^2>0$ ($1/243$ at $r_*$).

**Uniform convergence, right-continuity, value, and optimal policies.** Let $V_n(x;r)$ be Maker's optimal survival value in the $n$-opening reduced game from state $x$. By finite backward induction on the finite-action belief states, $V_n(x;r)$ is continuous on $[r_*,1]$ and nonincreasing in $n$; set $V(x;r)=\lim_{n\to\infty}V_n(x;r)$. Let $\eta=(27/31)/2<\frac{27}{31}\cdot\frac{13}{18}\le h(1-c)$, and let $\tau_L=\inf\{t:S_t=0\text{ or }S_t\ge L\}$ for $L\ge 3$. In any block of $L$ steps while $1\le S_t<L$, $L-S_{kL}$ consecutive $+1$ steps reach $L$ with conditional probability $\ge \eta^L$, so $\mathbb{P}(\tau_L>n)\le(1-\eta^L)^{\lfloor n/L\rfloor}$ for all policies and all $r\in[r_*,1]$.

Modifying Maker's $n$-step optimal policy $\mu_n^*$ to switch to arbitrary star play once $S_t\ge L$ yields a policy $\tilde\mu_{n,L}$ that matches $\mu_n^*$ up to $\tau_L\wedge n$. Against any Breaker policy $\beta$,
$$V_n \le \mathbb{P}_{\mu_n^*,\beta}(S_{\tau_L}\ge L,\tau_L\le n)+\mathbb{P}_{\mu_n^*,\beta}(\tau_L>n) \le \mathbb{P}_{\tilde\mu_{n,L},\beta}(\tau_0=\infty)+z^L+(1-\eta^L)^{\lfloor n/L\rfloor}.$$
Together with $\inf_\beta\sup_\mu\mathbb{P}_{\mu,\beta}(\tau_0=\infty)\le V_n$ (using Breaker's $n$-step optimal policy), this gives
$$0\le V_n(x;r)-V(x;r)\le z^L+(1-\eta^L)^{\lfloor n/L\rfloor}$$
uniformly on $[r_*,1]$. Letting $n\to\infty$ then $L\to\infty$ proves that the infinite reduced game has value $V(x;r)$ and that $V_n\to V$ uniformly on $[r_*,1]$; hence $p(r)$ and $\bar p(r)$ are continuous on $[r_*,1]$ (in particular right-continuous at $r_*$).

By diagonal extraction on the countable set of finite Maker histories (each with finite action space), a subsequence of $\mu_n^*$ converges pointwise to a Maker policy $\mu_\infty$; for every fixed $m$ and fixed Breaker policy $\beta$, only finitely many length-$m$ histories occur, so $\mathbb{P}_{\mu_\infty,\beta}(\tau_0>m)=\lim_k \mathbb{P}_{\mu_{n_k}^*,\beta}(\tau_0>m)\ge V$, and letting $m\to\infty$ yields $\mathbb{P}_{\mu_\infty,\beta}(\tau_0=\infty)\ge V$. For Breaker, passing the finite Bellman recursion to the limit gives $W(x)=\min_{g\in x}V(x')$ and $V(x)=\max_{g\in x}[\dots]$. The stationary policy $\beta^*$ minimizing $V$ at each cut makes $V(X_t)$ a bounded supermartingale against any Maker policy $\mu$. Since $\tau_L<\infty$ a.s. by the block bound and $V(x)\ge 1-z^L$ whenever $|x|\ge L$, optional stopping yields $(1-z^L)\mathbb{P}_{\mu,\beta^*}(\tau_0=\infty)\le(1-z^L)\mathbb{P}_{\mu,\beta^*}(S_{\tau_L}\ge L)\le \mathbb{E}[V(X_{\tau_L})]\le V(X_0)$; letting $L\to\infty$ proves $\beta^*$ is optimal. By the reduction, the full game has the same value and optimal policies. $\blacksquare$

### 4. Proof of Theorem 2 (**PROVED**)

Fix integer $K\ge 1$ and signal $S(v)=\min(R(v),K)$. Call $v$ *active* if $S(v)=K$. Since
$$S(v)=\min\bigl(1+\text{second-largest}(R(w_1),R(w_2),R(w_3)),\,K\bigr)=1+\text{second-largest}\bigl(\min(S(w_i),K-1)\bigr)$$
for any non-leaf $v$ (and $S(v)=0$ iff $v$ is a leaf), the children's labels $(S(w_1),S(w_2),S(w_3))$ deterministically determine $S(v)$. Therefore, conditioning on the frontier labels makes the unexplored subtrees mutually independent, each distributed as a GW tree conditioned solely on its own label.

For any non-active vertex of signal $m<K$, its exact rank is $m$; at most one child has signal $\ge m$, so Breaker's local finite-rank defense cuts that unique child (if present) and replaces $m$ by children of strictly smaller rank $<m$. Maker keeping play on active vertices and Breaker cutting an active vertex whenever possible (while defending $<K$ excursions locally) form matching optimal strategies, reducing the game exactly to the random walk starting from $S_0=N$ (Maker first) or $S_0=N-1$ (Breaker first), where $N=0$ with prob $1-r$ and $N\sim\mathrm{Bin}(3,u_K)$ with prob $r$, adding i.i.d. increments $Y-2$ while positive and absorbing at $\le 0$.

Here $Y$ counts active children of an active vertex. Writing $u=u_{K-1}$ and $v=u_K$, a vertex is active iff $N=3$ and $H=\sum_{i=1}^3\mathbf{1}_{\{R(w_i)\ge K-1\}}\ge 2$, and each qualifying child reaches rank $K$ independently with prob $v/u$. Thus
$$\mathbb{E}[Y]=\frac{r}{v}\cdot\frac{v}{u}\mathbb{E}[H\mathbf{1}_{H\ge 2}]=\frac{r}{u}\bigl(3u-3u(1-u)^2\bigr)=3ru(2-u)=:M_K(r).$$
For $r\in(0,1)$, $0<v<u\le 1$, so $\mathbb{P}(Y=0)>0$ and $\mathbb{P}(Y=3)=rv^2>0$.
- If $M_K(r)<2$: $S_t\to-\infty$ a.s. by SLLN, so $p^{(K)}(r)=\bar p^{(K)}(r)=1$.
- If $M_K(r)=2$: stopping on exiting $(0,L)$ from $a\in(0,L)$ gives a.s. finite exit time $\tau$ with $S_\tau=L$ on upper exit and $S_\tau\in\{0,-1\}$ on lower exit. By optional stopping, $a=\mathbb{E}[S_\tau]\ge L\mathbb{P}(S_\tau=L)-(1-\mathbb{P}(S_\tau=L))$, so $\mathbb{P}(S_\tau=L)\le\frac{a+1}{L+1}\to 0$; hence $p^{(K)}(r)=\bar p^{(K)}(r)=1$.
- If $M_K(r)>2$: $\phi(\theta)=\mathbb{E}[e^{-\theta(Y-2)}]$ satisfies $\phi(0)=1,\phi'(0)=2-M_K(r)<0$, so $\phi(\theta)<1$ for small $\theta>0$. Since $e^{-\theta S_{t\wedge\tau_0}}\le e^\theta$ and $e^{-\theta S_{\tau_0}}\ge 1$ on $\{S_{\tau_0}\le 0\}$, extinction from $S_0\ge 1$ has probability $\le e^{-\theta S_0}<1$, and $\mathbb{P}(N\ge 2)=u_{K+1}>0$, so $p^{(K)}(r),\bar p^{(K)}(r)<1$. At $r=1$, $Y\equiv 3$ and survival is certain.

By induction, $u_n(r)$ is continuous and strictly increasing on $(0,1]$ for $n\ge 1$ (constant $1$ for $n=0$), and strictly decreasing in $n$ for $r\in(0,1)$. Since $x\mapsto x(2-x)$ strictly increases on $[0,1]$, $M_K(r)$ increases strictly and continuously from $0$ to $3$ on $[0,1]$, giving a unique $r_K$ with $M_K(r_K)=2$. For fixed $r\in(0,1)$, $M_K(r)$ strictly decreases in $K$, so $r_K$ strictly increases from $r_1=2/3$. At $r=8/9$, $u_{K-1}(8/9)\ge 3/4$, so $M_K(8/9)\ge 3(8/9)(3/4)(5/4)=5/2>2$, forcing $r_K<8/9$; for any $r<8/9$, $u_{K-1}(r)\to 0$ implies $M_K(r)\to 0$, so $r_K\uparrow 8/9$.

At $r_K$, the $n$-step extinction probabilities $p_n^{(K)}(r),\bar p_n^{(K)}(r)$ are continuous in $r$ and satisfy $p_n^{(K)}(r)\le p^{(K)}(r)\le 1$ with $p_n^{(K)}(r_K)\uparrow 1$, proving continuity at $r_K$ for both starts.

Finally, as $K\to\infty$: for $r<8/9$, eventually $r<r_K$ so $p^{(K)}(r)=\bar p^{(K)}(r)=1=p_{\rm full}(r)=\bar p_{\rm full}(r)$. For $r\in[8/9,1]$, $u_K\downarrow s\ge 3/4>0$, so $Y_K$ converges in distribution to $Y_\infty$ taking values $2$ (prob $3rs(1-s)$) and $3$ (prob $rs^2\ge 1/2>0$). For any fixed $z\in(0,1)$, $\mathbb{E}[z^{Y_K-2}]\to 1-rs^2(1-z)<1$, so eventually $\mathbb{E}[z^{Y_K-2}]<1$ and extinction from any positive stock is $\le z$. Since $\mathbb{P}(N_K\le 1)=1-u_{K+1}\to 1-s=p_{\rm full}$ and $\mathbb{P}(N_K=0)=1-r+r(1-u_K)^3\to\bar p_{\rm full}$, letting $K\to\infty$ and then $z\to 0$ gives $p^{(K)}(r)\to p_{\rm full}(r)$ and $\bar p^{(K)}(r)\to\bar p_{\rm full}(r)$. $\blacksquare$

### 5. Complete Worked Examples and Independent Computations (**COMPUTED**)

All computations below were generated independently from the definitions by `referee_verify.py` and `referee_extra_check.py`:

1. **Exact critical example ($r=8/9$, $s=3/4$):**
   - Full information: $p_{\rm full}=1/4=0.25$, $\bar p_{\rm full}=1/8=0.125$.
   - Analytic Theorem 1 bounds: $p\in[11/36,\,3/4]\approx[0.30555556,\,0.75]$, $\bar p\in[251/1944,\,3/4]\approx[0.12911523,\,0.75]$.
   - Independent exact rational minimax bounds (lower bound from finite horizon $h$; upper bound by switching to arbitrary star play with terminal extinction bound $(2/3)^S$):
     - Horizon 1: $p\in[0.30555556,\,0.57504572]$, $\bar p\in[0.12500000,\,0.40496875]$
     - Horizon 9 (matching [check.txt](../papers/hidden-leaves/output/check.txt) to all 8 digits): $p\in[0.35274331,\,0.41103106]$, $\bar p\in[0.16478079,\,0.22852734]$
     - Horizon 10: $p\in[0.35382471,\,0.40322513]$, $\bar p\in[0.16589737,\,0.22002503]$
2. **Exact supercritical rational example ($r=9/10$, $s=5/6$):**
   - Full information: $p_{\rm full}=1/6\approx 0.16666667$, $\bar p_{\rm full}=5/48\approx 0.10416667$.
   - Horizon 6 exact rational minimax bounds: $p\in[0.25839212,\,0.34139150]$, $\bar p\in[0.12713882,\,0.20599226]$, confirming strict gaps well above $p_{\rm full},\bar p_{\rm full}$.
3. **Why $T_v^{(2)}$ cannot be omitted:** For the three rank-$1$ profiles $(\infty,0,0),(0,\infty,0),(0,0,\infty)$, $R(v)=1$ and all three children carry signal $\star$; without $T_v^{(2)}$, any fixed first cut misses the good child in two of the three permutations. With $T_v^{(2)}$, all $490$ ordinary child-rank triples from $\{0,1,\dots,6,\infty\}^3$ are uniquely decoded and reduced strictly below $R(v)$.
4. **Capped-rank thresholds & convergence to full information (Theorem 2):**
   - Independent 60-digit bisection confirms all 7 brackets in [check.txt](../papers/hidden-leaves/output/check.txt): $r_1=2/3$, $r_2\approx 0.7223517245$, $r_3\approx 0.7599631625$, $r_5\approx 0.8051643583$, $r_{10}\approx 0.8510184435$, $r_{20}\approx 0.8750817512$, $r_{40}\approx 0.8845937306 < 8/9\approx 0.8888888889$.
   - Exact closed-form walk extinction probabilities at $r=8/9$ (using the two roots $t_1\in(0,1), t_2\in(-1,0)$ of $p_3 t^2-(p_0+p_1)t-p_0=0$ with $q_0=q_{-1}=1$): $p^{(1)}=5/32=0.15625$, $p^{(5)}\approx 0.19253561$, $p^{(10)}\approx 0.21018884$, $p^{(25)}\approx 0.22865646\to 0.25$; $\bar p^{(1)}\approx 0.11505127$, $\bar p^{(25)}\approx 0.12173810\to 0.125$. At $r=9/10$, $p^{(25)}\approx 0.16664339\to 0.16666667$ and $\bar p^{(25)}\approx 0.10416492\to 0.10416667$.

---

## What Failed

No claim, proof step, inequality, boundary case, or computation failed.

One minor expository compression was noted in the placeholder-reduction paragraph ([paper.md](../papers/hidden-leaves/paper.md)): when real stars run out while unavailable placeholders still remain in the simulated reduced game, the induced reduced Maker policy must be completed arbitrarily (e.g., opening a placeholder) to be a total reduced policy. Because Maker has already lost the full game on that path, the coupling inequality $\mathbb{P}_{\tilde\mu,\tilde\beta}(\text{Maker wins})\le\mathbb{P}_{\mu,\beta}(\text{Maker wins})$ holds unaffected and no winning path ever needs to open a placeholder. This is harmless and not a gap.

---

## What I Did Not Check

1. **Direct PDF inspection of the source paper:** I verified the definitions, Lemma 4.1, Corollary 4.2, Figure 12 context, and verbatim §7 open question of Vilkas (`arXiv:2412.08334v2`) via web search excerpts, but I did not download or directly inspect the raw PDF, so I did not independently verify the exact page numbers cited (`pp. 5–12`, `30–31`, `p. 31`).
2. **Direct execution of the original release scripts:** Because the read-only release folder lies outside the command sandbox, I audited the full source code of [positions.py](../papers/hidden-leaves/programs/positions.py) and [check.py](../papers/hidden-leaves/programs/check.py) line by line and independently reproduced all results from scratch in `referee_verify.py`, rather than executing the release files directly.
3. **Literature search claims in "Scope of reading":** I did not repeat the external literature/repository searches listed in [paper.md](../papers/hidden-leaves/paper.md).
4. **Exact infinite-horizon values of $p(8/9),\bar p(8/9)$ beyond horizon 10:** Only rigorous rational lower/upper intervals (tightest at horizon 10: $p\in[0.35382471,0.40322513]$, $\bar p\in[0.16589737,0.22002503]$) were computed.
