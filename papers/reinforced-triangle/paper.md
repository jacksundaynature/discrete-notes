# The two possible limits of the edge-reinforced branching random walk on a triangle

2026-12-27 (version 1)

> **Status.** AMR-2026-387, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The probability proof uses Theorems 1 and 3 of the source. The computer checks are supplementary. Nothing in Lean. A separate OpenAI Codex session ([ANS-3187](../../reviews/ANS-3187-codex-review-AMR-2026-387.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee checked the vertex and balanced-edge arguments. The overlap reviewer confirmed that the draft follows the source equations where the prose reverses a direction. No further proof repair was required. The publication edits received no further referee review. The overlap reviewer did not recheck the full probabilistic proof. [Schapira](https://arxiv.org/abs/2607.16707) studies vertex reinforcement. No human has checked anything. There is no formal proof or claim of novelty.

## 1. Result and model

**Theorem (proved below).** Under the hypotheses of Giordano Giambartolomei and Nadia Sidorova [1], scenarios (2), (4) and (5) each have probability zero. Almost surely the limiting edge frequencies are all positive with the population at equilibrium, or exactly one vanishes and the population approaches an equilibrium two-cycle of positive amplitude. Both alternatives have positive probability by [1, §1.1, following Theorem 2].

The conjecture in [1, p. 3, immediately after Theorem 2] reads

> We also conjecture that the remaining scenarios (2), (4) and (5) almost surely do not occur, and that in particular $`\mathbb P(D)=0`$.

Edge $`i`$ is opposite vertex $`i`$. Start with deterministic nonnegative integer counts of positive total and strictly positive real edge weights. Each parent independently produces $`Z\ge1`$ children with mean $`1<\mu<\infty`$ and finite second moment. All reproduction variables have this law and are independent of the past. Given the offspring, each child independently chooses an incident edge proportionally to its current weight and crosses it. Add the generation's crossing counts to the weights simultaneously. Write $`N,T`$ for total population and total weight, $`\pi,p=(x,y,z)`$ for the respective proportions (so $`p=\Theta_n`$), and

```math
\rho=1-\mu^{-1},\quad r=\rho/2,\quad c=1-r,\quad
q_i=(1-p_i)/2,\quad v=\pi-q,\quad d_i=\pi_i/(1-p_i).
```

We use two theorems of [1]. By Theorem 1, almost surely $`p`$ converges. A simplex vertex limit is full dominance $`D`$ (scenarios 4 and 5). At a nonvertex boundary limit, say $`(0,t,1-t)`$, either $`v\to0`$ (scenario 2) or its parity limits are opposite nonzero multiples of $`(-1,1-t,t)/2`$ (scenario 3). An interior limit entails $`v\to0`$ (scenario 1). By Theorem 3 every raw edge weight eventually exceeds every fixed power of the generation index.

We prove that a putative balanced limit on an open edge forces two specific rates. Near a vertex we track the ratio of the two small weights, interchanging their names at each step. In both analyses, changes to the crossing counts in a single generation separate two copies of the process. We show that both copies cannot follow the required asymptotics indefinitely.

## 2. Estimates for one generation

Primes denote the next state. A hat denotes the deterministic map obtained using fractions $`p_k d_i`$ for moves from $`i`$ to $`j`$, where $`i,j,k`$ are distinct, and mixing the old edge proportions with the crossing fractions in proportions $`1-\rho,\rho`$. Write $`w_i=d_j+d_k-1`$. Then

```math
\widehat p_i'=p_i(1+\rho w_i),\quad
\widehat\pi_i'=p_kd_j+p_jd_k,\quad
\widehat v_i'=-v_i-cp_iw_i. \qquad (1)
```

Indeed the fraction crossing edge $`i`$ is $`p_i(1+w_i)=1-\pi_i-\widehat\pi_i'`$. With $`M`$ the column transition matrix, $`Mq=q`$ and $`\widehat v'=cMv-rv`$. Any two columns overlap at their common destination by at least $`\min p_i`$. Splitting a zero-sum vector into two equal masses of opposite signs and averaging column differences thus gives $`\|Mv\|_1\le(1-\min p_i)\|v\|_1`$.

Here are the almost sure error bounds used below. Write $`\mathcal F_n`$ for the history through generation $`n`$ before the next branching. The population martingale $`N_n/\mu^n`$ converges to a positive limit. Its increment variances are summable by finite variance, giving convergence in $`L^2`$. For one ancestor the probability of zero limit solves $`u=\mathbb E u^Z`$ and is below one by preservation of the mean, hence zero. Sum over ancestors. Write $`q_n^*=N_n/T_n`$. Since $`T'=T+N'`$,

```math
N'-\rho T'=N-\rho T+\mu^{-1}(N'-\mu N).
```

Orthogonality gives $`\mathbb E(N_n-\rho T_n)^2=O(\mu^n)`$. Thus $`\sqrt{N_n}(q_n^*-\rho)`$ is tight and $`q_n^*-\rho`$ decays exponentially almost surely by Chebyshev and Borel–Cantelli.

A parent contributing to a directed count with probability per child $`p_*`$ gives mean $`\mu p_*`$ and variance $`\mu p_*(1-p_*)+p_*^2\,{\rm Var}(Z)`$. The six counts therefore have errors about their means of order $`O(n\sqrt N)`$ eventually almost surely, by conditional Chebyshev. This gives exponentially small absolute errors in (1). For any group of moves with expected count at most $`C T p_i`$, its count error is eventually $`O(n\sqrt{T p_i})`$ on that region, by the same argument restricted to those histories (take integer $`C`$). Consequently wherever $`d_j+d_k`$ stays bounded,

```math
p_i'/p_i=1+\rho w_i+e_{i,n},\qquad e_{i,n}=o(n^{-m})\quad(m>0). \qquad (2)
```

Indeed divide the updated raw weight by $`T+N'`$, using $`N'/N=\mu+O(n/\sqrt N)`$ and Theorem 3. The same estimate applies to a group of arrivals with its corresponding weight bound. Below $`e_n`$ denotes a nonnegative error decreasing faster than every inverse power in the sense of (2), enlarged finitely often. Summing the contraction following (1) with the absolute errors gives

```math
\sum_n(\min_i p_{i,n})\|v_n\|_1<\infty. \qquad (3)
```

## 3. A balanced open edge

Assume $`x\to0`$, $`t=y/(1-x)\to t_0\in(0,1)`$ and $`v\to0`$. Put $`a=v_1,\ b=v_2+(1-t)a`$. Write $`w=w_1`$, so

```math
w=-\left(\frac{1-t}{x+z}+\frac{t}{x+y}\right)a+
\left(\frac1{x+z}-\frac1{x+y}\right)b.
```

Directly from (1), using $`\widehat\pi_2'=(1-t)\pi_1+xd_3`$,

```math
\begin{aligned}
\widehat x'&=x(1+\rho w),& \widehat a'&=-a-cxw,\\
\widehat t'&=t+\rho t(1-t)(d_3-d_2)/(1-\rho xw/(1-x)),\\
\widehat b'&=-rb+cx(d_3-1/2)+(\widehat t'-t)a+(1-\widehat t')(\widehat a'+a).
\end{aligned}
```

Since $`d_3-d_2=O(x|a|+|b|)`$, we have $`|b'|\le r_0|b|+Cx|a|+O(e^{-\gamma n})`$ eventually for some $`r_0<1,\gamma>0`$. By (3), $`\sum x|a|<\infty`$, hence $`\sum |b|<\infty`$. Also $`\sum|a'+a|<\infty`$, so the partial sums of $`a`$ are bounded. Now $`x'/x\to1`$ and

```math
\log(x'/x)=-2\rho a-2\rho^2a^2+O(|a|^3+x|a|+|b|+e_n).
```

Thus $`\sum a^2=\infty`$. Arbitrarily late we have $`|a|\ge1/n,\ |b|\le |a|`$, since the complementary indices contribute a finite square sum. Starting there, $`|a'|\ge\nu_0|a|,\ |b'|\le|a'|`$ and the sign of $`a`$ reverses at every step, for any fixed $`\max(r_0,e^{-\gamma})<\nu_0<1`$ and late enough start. Indeed $`x`$ is small and the exponential error divided by the geometric lower bound stays small. Thus $`|a'|/|a|\to1`$. Both $`x,|a|`$ decay subexponentially, so absolute exponential errors are negligible compared with any fixed power of their product. Dividing the contraction for $`b`$ by $`x'|a'|`$ gives $`b=O(x|a|)`$.

Define

```math
k=2\rho^2,\quad h=4c,\quad
\lambda(t)=\frac{\rho}{1+r}\left(\frac1{1-t}-\frac1t\right),\qquad
P=h x e^{-\rho a+\lambda(t)b},\quad Q=k a^2.
```

The deterministic updates have the form $`P'=P-PQ+R_1,\ Q'=Q-PQ+R_2`$. Here and in later expansions a listed monomial may be multiplied by a smooth function with bounded derivatives on a compact neighborhood. The lists for $`R_1/P`$ and $`R_2`$ respectively are

```math
a^3,\ xa,\ ab,\ xb,\ b^2;\qquad x^2a^2,\ xa^3,\ xab,\ x^2b^2.
```

Indeed at $`x=0`$ the map sends $`(a,b,t)`$ to $`(-a,-rb-\rho ab,t-\rho b)`$. At $`x=b=0`$ the extended ratio $`P'/P`$ is $`(1-2\rho a)e^{2\rho a}`$, its linear $`b`$ coefficient at the origin vanishes by the choice of $`\lambda`$, and the ratio is one along $`a=b=0`$. For $`Q'`$ expand $`k(a+cxw)^2`$ using $`w=-2a+O(xa)+O(b)`$ in the smooth sense. In particular the losses are $`k a^2`$ in the edge ratio and $`h x`$ in the squared imbalance ratio.

On our paths,

```math
Q-Q'=(1+o(1))PQ,\qquad P-P'=(1+o(1))PQ+O(P^2\sqrt Q).
```

Thus $`Q`$ eventually decreases and $`\sum_{j\ge n}P_j\sqrt{Q_j}=O(\sqrt{Q_n})`$ by differencing the square roots. Summing the two losses to infinity gives $`|P_n-Q_n|\le o(1)Q_n+C(\sup_{j\ge n}P_j)\sqrt{Q_n}`$. Taking tail suprema first gives $`\sup_{j\ge n}P_j\le 2Q_n`$ eventually, then $`P_n/Q_n\to1`$. As $`1/Q'-1/Q\to1`$,

```math
nP_n,nQ_n\longrightarrow1,\qquad nx_n\to1/h,\qquad na_n^2\to1/k,\qquad b_n=O(n^{-3/2}). \qquad (4)
```

## 4. Resolving the corner of the simplex

Suppose $`x\to1`$. Interchange labels 2 and 3 after every transition, so the alternating population difference has a limit by [1, Theorem 1]. Use

```math
s=y+z,\quad t=y/s,\quad R=t-1/2,\quad f=t(1-t),\quad
H=d_1,\quad L=H-1/2,\quad B=d_2,\quad C=d_3,\quad d=C-B,
\quad u=tC+(1-t)B,\quad w=H+u-1.
```

Then $`d\to d_0`$ with $`|d_0|\le1`$. The arrivals at 1 have predicted fraction $`su`$ with $`B,C\le1/x`$. Their count error divided by the next population is $`O(se_n)`$ by §2. Since $`s'/s\ge1-q_{n+1}^*`$, this bounds $`H`$ eventually. Both small edges now satisfy (2). In particular the error in log odds $`\xi=\log(t/(1-t))`$ is $`O(e_n)`$, even for very unequal weights.

For the deterministic update write $`G=\widehat s'/s`$. Suppressing hats in deterministic identities, normalization and (1) give

```math
\begin{aligned}
B+C-1&=-sw/x,\qquad w=(L+Rd)/(1+s/(2x)),\qquad G=1+\rho w,\\
G L'&=cRd-rL-csw/(2x),\\
G R'&=-(1+\rho L)R-\rho d/4+\rho sRw/(2x),\\
d'&=\frac{xC+zH}{1-y'}-\frac{xB+yH}{1-z'},\\
\xi'&=-\xi-\log\frac{1+\rho(H+C-1)}{1+\rho(H+B-1)}. \qquad (5)
\end{aligned}
```

The density denominators use the **unpermuted** updates $`y'=y(1+\rho(H+C-1)),\ z'=z(1+\rho(H+B-1))`$. Indeed $`GH'=u`$, and $`GR'=(z'-y')/(2s)`$. On actual paths the errors in these scaled equations are $`O(e_n)`$.

We first prove

```math
\sum s f|d|<\infty,\qquad \sum s|w|<\infty,\qquad \sum f d^2=\infty. \qquad (6)
```

The first sum follows from (3) since $`sf\le\min(y,z)`$ and $`|d|\le C_1\|v\|_1`$. To see the other two assertions, let $`T_*=t+\rho f d/G`$ be the updated ratio **before** relabelling. The next density for vertex 2 before relabelling is

```math
\frac{C+\zeta(H-C)}{1+\rho(B+C-1+\zeta(H-C))},\qquad \zeta=z/(x+z),
```

by (5) and normalization. Interchange $`B,C`$ and $`y,z`$ for the other one. Thus the next $`u`$ equals

```math
T_* B+(1-T_*)C+O(s|w|+sf|d|+e_n)
=1-u-\rho f d^2/G+O(s|w|+sf|d|+e_n).
```

Indeed $`T_*=O(t),\ 1-T_*=O(1-t)`$ and $`|H-B|+|H-C|=O(|w|+|d|)`$. The minus sign comes from the interchange of the two densities. Adding $`H'=u/G+O(e_n)`$ yields

```math
G w'=-\rho u w-\rho f d^2+O(s|w|+sf|d|+e_n). \qquad (7)
```

Multiplication by $`s`$ gives a contraction for $`s|w|`$ with summable forcing since $`\rho u\le\rho/x`$. Also $`\rho u/G\le\rho u/(1-\rho+\rho u)`$ is eventually bounded above by a constant strictly less than one. Consequently on any late interval $`[n,m]`$,

```math
\sum_{j=n}^m |w_j|\le C_2\left(|w_n|+\sum_{j=n}^m(f_jd_j^2+s_j f_j|d_j|+e_j)\right).
```

If the last series in (6) were finite, $`\sum|\log(s'/s)|`$ would be finite, contradicting $`s\to0`$.

### 4.1. Positive limiting imbalance

By swapping the initial labelling take $`d_0=D_*>0`$. In the limit $`B,C`$ tend to $`b_*=(1-D_*)/2,\ c_*=(1+D_*)/2`$. Put

```math
U(\xi)=b_*+D_*\frac{e^\xi}{1+e^\xi},\quad
J(H)=\log\frac{1+\rho(H+c_*-1)}{1+\rho(H+b_*-1)},\quad
V(\xi,H)=\frac{U(\xi)}{1-\rho+\rho H+\rho U(\xi)}.
```

Then $`(\xi',H')=(-\xi-J(H),V(\xi,H))+o(1)`$ uniformly along the tail. We show that $`\xi`$ is bounded. If $`\xi_n\to+\infty`$ on a subsequence, at any fixed number of steps in either direction the log odds tend alternately to positive and negative infinity, since $`J`$ is bounded. The alternating limiting updates for $`H`$ are $`H\mapsto u/(1-\rho+\rho H+\rho u)`$ with inputs $`c_*,b_*`$. They have a unique bounded nonnegative two-sided orbit. For $`b_*>0`$ outputs lie in a compact positive interval for bounded inputs and the absolute derivative in log coordinates is $`\rho H/(1-\rho+\rho H+\rho u)<1`$ uniformly there. Iterating from the remote past proves uniqueness, and shifting by two proves periodicity (existence here follows by subsequence extraction). For $`b_*=0`$ the low input resets the output to zero. The high input gives a strictly higher output than the low one, by cross multiplication of the two cycle equations, which gives $`(1-\rho)(H_{\rm high}-H_{\rm low})=c_*-b_*-\rho(c_* H_{\rm high}-b_* H_{\rm low})`$ with the mixed products cancelled.
Indeed if $`H_{\rm high}\le H_{\rm low}`$, the right side is at least $`(c_*-b_*)(1-\rho H_{\rm high})>0`$, since the outputs are at most one.

Thus at large positive log odds the current $`H`$ is low and the next high. Since $`J`$ decreases strictly, $`\xi''-\xi=J(H)-J(H')+o(1)`$ is uniformly positive beyond a sufficiently high threshold at late times by the subsequence argument. At the negative extreme it is uniformly negative. Reaching either threshold sufficiently late would give linear escape on that parity and hence on both in absolute value. This makes $`\sum f`$ finite, violating (6).

Choose a fixed point $`(\xi_*,H_*)`$ of the limiting map. Substitution of $`\xi_*=-J(H_*)/2`$ gives a continuous self-map of $`[0,1]`$ in $`H`$. In any two-sided subsequential limit orbit, $`H`$ is bounded away from zero by bounded odds. If the differences from the fixed point in $`\xi,\log H`$ have opposite signs, both reverse and the absolute odds-coordinate gap increases by $`|J(H)-J(H_*)|`$. This contradicts boundedness since a persistent positive odds gap forces a mass gap bounded below at the next step, by strict increase of $`V`$ in $`\xi`$ and decrease in $`H`$. A single zero difference also gives opposite signs at the next step.

If both differences have the same sign, the new absolute differences are bounded by the old maximum, with strict contraction in the second coordinate. Indeed the Jacobian in $`(\xi,\log H)`$ has rows $`(-1,A),(B_*, -C_*)`$, with all three positive entries in magnitude strictly below one uniformly on the compact rectangle. Here $`A=-HJ'(H)<1`$ by taking the difference of the two logarithmic derivatives, $`B_*=(1-\rho V)U'/U<1`$ and $`C_*=\rho H/(1-\rho+\rho H+\rho U)<1`$. Each subtraction of like-signed terms is bounded by the larger magnitude. Over two steps the maximum contracts strictly and uniformly since the second gap then already has a strict bound at the intermediate step. Iterating from the past forces equality with the fixed point. Thus all limit points agree.

Consequently $`s'/s\to g_*=1-\rho+\rho H_*+\rho U(\xi_*)`$. Since all terms on the left and right have limits, (7) gives $`w_*<0`$, and $`1/\mu<g_*<1`$. The Jacobian just found has an eigenvalue strictly below $`-1`$ since its characteristic polynomial at $`-1`$ is $`-AB_*<0`$. The other is between $`-1`$ and one by the positive value at one. This strict instability will suffice in §7.

### 4.2. Vanishing imbalance

Now $`d\to0`$, hence $`w,L\to0`$ by (7). We show $`R\to0`$. Without the interchange, the ratio first moves by $`\rho fd/G`$. Repeating after interchange gives, with the labels back in their initial order,

```math
R''-R=2\rho^2 f R d^2+O(|d w|+sf|d|+s|w|+e_n). \qquad (8)
```

Indeed (5) gives $`d'-d=O(s(|w|+|d|))+O(e_n)`$ by the density fractions. With $`G_y,G_z`$ the two individual weight multipliers we have $`f'=fG_yG_z/G^2+O(e_n)`$, so the main difference is $`\rho f d(GG'-G_yG_z)/(G^2G')`$. By (7) and $`B+C-1=-sw/x`$, the numerator in parentheses is $`2\rho R d G+O(|w|+sf|d|+e_n)`$. Replacing the remaining factors by one costs $`O(|dw|+sf|d|+s|w|+e_n)`$ by (7).

For any $`\epsilon>0`$, on late intervals where $`|R|\ge\epsilon`$, sum the increments of $`R_j^2+R_{j+1}^2`$ using (8). The result is at least $`c_\epsilon\sum f_jd_j^2-o(1)`$, uniformly in the right endpoint, since $`\sup_{j\ge n}|d_j|\to0`$ times the interval bound after (7) absorbs the mixed term. Also $`R_{j+1}^2-R_j^2\to0`$. Hence reaching $`|R|\ge2\epsilon`$ sufficiently late prevents a subsequent drop below $`\epsilon`$, and then (6) contradicts boundedness. This proves $`R\to0`$.

We can now use exponential errors in all scaled equations since $`s'/s\to1`$ and $`t\to1/2`$. From (5),

```math
d'=d+s[-cd/2+O(|L|+(s+|R|+|d|)|d|)]+O(e^{-\gamma n}),\qquad
L'=(-r+o(1))L+O(Rd)+O(e^{-\gamma n}).
```

For the first expansion, the coefficient of $`s`$ at $`s=0`$ is
$`(1-\rho C)(1-t)(H-C)-(1-\rho B)t(H-B)+\rho w d`$
with the sign of the common normalization term obtained from $`B+C-1=-sw/x`$ in the two density fractions. At zero imbalance and equal weights within the small pair, the derivative of this coefficient in the signed difference is $`-c/2`$, while its derivatives in the ratio offset and in the mass offset vanish.


By (6) we have $`\sum d^2=\infty`$. For any small fixed $`\epsilon>0`$, there are arbitrarily late indices with $`|d|\ge1/n,\ |L|\le\epsilon|d|`$. Otherwise the $`L`$ recursion gives $`|L'|\le r_1|L|+O(1/n)`$ for $`r_1<1`$, whence $`|L|+|d|=O(1/n)`$. Here the exponential rate in the population errors can be reduced if necessary, since the total small frequency decays subexponentially. The geometric induction of §3, with a lower factor between the larger of the contraction and exponential error factors and one, now preserves $`|L|\le\epsilon|d|`$ and gives $`d'/d\to1`$ with constant sign. Dividing the $`L`$ recursion by $`|d'|`$ gives $`L=o(d)`$. In particular

```math
d'/d=1-(c/2+o(1))s,\qquad \sum_{j\ge n}s_j|d_j|=O(|d_n|).
```

To bound $`R`$, (5) gives $`R'=-R+O(|d|)`$. Iteration of $`|L'|\le r_1|L|+C|R d|+O(e^{-\gamma n})`$ gives $`L=O(|R d|+d^2)`$. Explicitly, going $`i`$ steps back on the tail, $`|d_{n-i}|\le A^i|d_n|`$ for $`A>1`$ with $`r_1 A^2<1`$, and $`|R_{n-i}|\le |R_n|+C i A^i|d_n|`$. The initial and exponential terms are negligible since the signed difference decays subexponentially. Substituting in (5) gives

```math
L'+R'd'=-r(L+Rd)+O(d^2+s|d|),\qquad
L=-Rd+O(d^2+s|d|).
```

The second estimate follows by geometric summation since successive ratios of $`s,|d|`$ tend to one. The log-odds increment in (5) after removing the sign reversal is
$`J_d(L)=\log((1+\rho L+\rho d/2)/(1+\rho L-\rho d/2))`$ up to $`O(s|d|+e^{-\gamma n})`$. Its $`L`$ derivative is $`-\rho^2d(1+O(|L|+d^2))`$. Using $`L'-L=2Rd+O(d^2+s|d|)`$ and differencing twice gives

```math
R''=(1+( \rho^2/2+o(1))d^2)R+O(|d|^3+s|d|).
```

Here the derivative of the inverse log-odds map tends to $`1/4`$. Iterate backwards on each parity. The inverse products tend to zero since both parity square sums diverge. The $`s|d|`$ tail is $`O(|d_n|)`$, and the weighted cubic tail is also $`O(|d_n|)`$ since $`|d|`$ decreases and the sum of $`d_j^2`$ times the inverse products through $`j`$ is bounded by telescoping. Hence $`R=O(d)`$ and $`L=O(d^2)`$.

Set $`\alpha=\rho/8,\ l=\rho/(1+r),\ A=2l\alpha`$. Then $`R'=-R-2\alpha d+o(d)`$. The stable recursion for $`L`$ now gives

```math
L=-d(R+\alpha d)-\frac{c\alpha}{1+r}d^2+o(d^2),\qquad
w=-\frac{2\alpha}{1+r}d^2+o(d^2).
```

Indeed substituting the first expression leaves an error multiplied by $`-r+o(1)`$ plus $`o(d^2)`$, and $`d'/d\to1`$. Thus $`s'/s=1-(A+o(1))d^2`$ and $`(d'/d)^2=1-(c+o(1))s`$. The losses of $`cs`$ and $`A d^2`$ are each asymptotic to their product. Summing to infinity and differencing reciprocals as in §3 yields $`ncs,nA d^2\to1`$.

For the comparison we need a coordinate whose update has very small derivatives in the other directions. Put

```math
\begin{aligned}
P&=cs e^{l L},\qquad Q=A d^2,\\
F&=R+\alpha d-2\alpha\rho Ld/c-\alpha^2\rho d^3/2+\alpha c s d/4.
\end{aligned}
```

Give $`R,d`$ weight one and $`s,L`$ weight two. Write $`O_i`$ for a sum of smooth multiples of monomials of weight at least $`i`$ near zero. The deterministic equations are

```math
\begin{aligned}
P'&=P-PQ+2l P F d+O_5,\qquad Q'=Q-PQ+O_5,\\
F'&=-(1+2\rho\alpha d^2)F+\rho d F^2+O_4,\\
L'&=-rL+c(F-\alpha d)d+O_4. \qquad (9)
\end{aligned}
```

For clarity, $`d'=d-csd/2+O_4`$ since $`d'-d`$ has a factor $`s`$ and its $`s`$ coefficient above has linear part $`-cd/2`$. The logarithmic increment of $`P`$ is $`2l R d+O_4`$. For $`F=R+\alpha d+B_0Ld+C_0d^3+E_0sd`$, the terms of weight at most three in $`GF'+F`$ are

```math
-\rho LR+\alpha[\rho(L+Rd)d-csd/2]+B_0(cRd+cL)d+2C_0d^3+2E_0sd .
```

Substitute $`R=F-\alpha d+O_3`$ and divide by $`G`$ to obtain (9) with the displayed coefficients. These Taylor statements follow from smooth rational maps with denominators bounded away from zero. Along actual paths $`F' = -(1+2\rho\alpha d^2-\rho d F)F+O(d^4)`$.
Applying this twice cancels the quadratic term, since $`d'-d=O(d^3)`$ and $`F'=-F+O(d^3)`$. Thus $`F''=(1+4\rho\alpha d^2)F+O(d^4)`$. Iterating backwards from infinity with inverse factors at most one shows $`F_n=O(1/n)`$ by summing $`O(j^{-2})`$. We have proved the necessary conditions

```math
nP_n,nQ_n\to1,\qquad F_n,L_n=O(1/n),\qquad d_n\text{ eventually of fixed sign}. \qquad (10)
```

## 5. Two deterministic comparisons with errors

Here we prove the estimates that prevent two continuations from sharing (4) or (10). Use closed rectangular boxes at generation $`j`$ with $`0.9/j\le P,Q\le1.1/j`$. For (4) fix the alternating sign of $`a`$, $`|b|\le M j^{-3/2}`$ and $`t`$ in a compact interval within $`(0,1)`$. For (10) fix the sign of $`d`$ and $`|F|,|L|\le M/j`$. In either case take $`M`$ fixed. Coordinates are recovered smoothly for each sign by the displayed definitions. All derivatives below refer to the deterministic map in those coordinates. Segment estimates use the convex boxes, with the map smoothly extended to their neighborhoods.

### 5.1. Open edge

For the variables of §3 the absolute derivative bounds, retaining signed diagonals, are

```math
\begin{array}{c|cccc}
 &P&Q&b&t\\ \hline
R_1,R_2&O(j^{-3/2})&O(j^{-3/2})&O(j^{-3/2})&O(j^{-5/2})\\
b'&O(j^{-1/2})&O(j^{-1/2})&-r+O(j^{-1/2})&O(j^{-3/2})\\
t'&O(j^{-1/2})&O(j^{-1/2})&O(1)&1+O(j^{-3/2})
\end{array}
```

This follows by differentiating the monomial lists of §3, with $`a_Q=O(\sqrt j),\ x_Q=O(j^{-1/2}),\ x_t=O(j^{-5/2})`$, and using $`t'-t=O(b)+O(xa),\ b'+rb=O(xa)+O(xb)+O(ab)+O(b^2)`$ with smooth coefficients.

Let $`\Delta`$ mean first path minus second. Write $`D_1=\Delta P,\ D_2=-\Delta Q,\ S=D_1+D_2,\ I=D_1-D_2`$. Consider

```math
S>0,\qquad |I|\le2S,\qquad |\Delta b|\le S,\qquad |\Delta t|\le K j S. \qquad (11)
```

For fixed sufficiently large $`K`$, small $`\eta>0`$ and large $`j`$, this is preserved if the differences of update errors are bounded by $`\eta S/j`$ for each of $`P,Q`$ and $`\eta S`$ for each of $`b,t`$. Indeed with bars denoting averages,

```math
S'=S+E_1,\quad I'=(1-\bar P-\bar Q)I+(\bar P-\bar Q)S+E_2,\quad
|E_i|\le O_K(j^{-3/2})S+2\eta S/j .
```

Thus $`S'\ge(1-1/(4j))S`$ and $`|I'|\le2S'`$ by the box bounds. The last rows give at most $`(r+\eta+o(1))S`$ and $`(Kj+C+\eta+o(1))S`$, respectively. Choose $`\eta<(1-r)/4`$ sufficiently small and $`K>4(C+1)`$. Then (11) persists. This is impossible forever, since the product of the lower factors from $`m`$ to $`j-1`$ is bounded below by a positive constant times $`(m/j)^{1/4}`$ by summing logarithms, whereas $`S=O(1/j)`$.

### 5.2. Vertex with vanishing imbalance

Use $`S=|\Delta F|,\ U=\max(|\Delta P|,|\Delta Q|),\ V=|\Delta L|`$. In the boxes of (10) the deterministic differences satisfy

```math
\begin{aligned}
S'&\ge (1+0.85/j) S-C(U+V)/j,\\
U'&\le (1+0.2/j+Cj^{-3/2})U+Cj^{-3/2}(S+V),\\
V'&\le r_1 V+C U+Cj^{-1/2}S,\qquad r<r_1<1. \qquad (12)
\end{aligned}
```

The signed estimate underlying the first row also gives $`|\Delta F'+\Delta F|\le C(S+U+V)/j`$ using the upper derivative bounds. To check these estimates, in (9) a derivative in $`P,Q,L,F`$ costs at most $`2,2,2,1`$ units of weight respectively since $`d_Q=O(\sqrt j)`$, $`s_P=O(1)`$, $`s_L=O(1/j)`$ and $`R`$ is recovered polynomially in $`F,d,L,s`$. A smooth remainder of weight $`i`$ is $`O(j^{-i/2})`$ before differentiation. The first two rows of the $`P,Q`$ map begin with $`(1-Q,-P),(-Q,1-P)`$, giving absolute row sums at most $`1+0.2/j+O(j^{-3/2})`$. The $`F`$ diagonal is $`-1-(1+r)Q+O(j^{-3/2})`$ since $`F=O(1/j)`$, giving the first row of (12).

For large fixed $`K`$, then sufficiently large $`K_1`$, use

```math
S>0,\qquad U\le K S/\sqrt j,\qquad V\le K_1 S/\sqrt j. \qquad (13)
```

Allow differences of errors at most $`\eta S/j`$ in $`F`$, $`\eta S/j^{3/2}`$ in $`P,Q`$ and $`\eta S/\sqrt j`$ in $`L`$. Then $`S'\ge(1+0.8/j)S`$ for small $`\eta`$ and large $`j`$. The available multiplier for the other bounds is at least $`1+0.29/j`$ since $`\sqrt{j/(j+1)}(1+0.8/j)\ge1+0.29/j`$ eventually.
Thus take $`0.08K>C+\eta`$ and $`(1-r_1)K_1>C(K+1)+2\eta`$. The $`V`$ term in the middle row costs only $`O(K_1 S/j^2)`$. This proves preservation, contradicting $`F\to0`$ if both paths stay forever.

## 6. Conditional separation and future noise

In each case take a fixed event $`E`$ of staying in the indicated boxes from a fixed time onward. We may impose further bounds on the original coordinates that follow from those boxes. For §4.1 take a small fixed neighborhood of the limiting state in $`(s,\xi,H,d)`$ with $`s>0`$, and require $`s_{j+1}\ge\zeta s_j`$ for $`1/\mu<\zeta<g_*`$. The neighborhoods there can be chosen from a countable base as explained below. In the two rate cases put $`s=x`$ for §3 only, and also require $`s_{j+1}\ge\zeta s_j`$ for $`1/\mu<\zeta<1`$. In all cases require $`s_j\ge C_0^{-1}\zeta^j`$ and $`N_j\ge\nu^j`$ with $`1/\zeta<\nu<\mu`$. All such tail requirements hold with suitable countably many choices on the events studied. All constants below are fixed on a chosen event.

Suppose $`\mathbb P(E)>0`$. By tightness in §2, for all large deterministic $`n`$, on a subset of $`E`$ of probability at least $`\mathbb P(E)/2`$ we have $`|q_n^*-\rho|\le C_1/\sqrt{N_n}`$ for a fixed $`C_1`$. We work conditionally on any such history through time $`n`$, writing

```math
N=N_n,\qquad \delta=(Ns_n)^{-1/2},\qquad m=n+1 .
```

Thus $`\delta`$ is exponentially small. We will give a coupling with both marginal future laws correct and conditional probability bounded below uniformly that at least one continuation misses $`E`$. This contradicts convergence of $`\mathbb P(E\mid\mathcal F_n)`$ to one on $`E`$ by the bounded martingale convergence theorem, since $`E`$ is determined by the full history.

### 6.1. Future errors

Suppose the first step has $`N_m\ge\nu N,\ |q_m^*-\rho|\le C_2/\sqrt N`$. Fix $`(\nu\zeta)^{-1/2}<\lambda<1`$. With conditional probability at least $`3/4`$ all subsequent update errors while the path stays in its prescribed region are bounded by the following quantities times a fixed constant, writing $`i=j-m\ge0`$ for the transition from $`j`$.

- Open edge, in $`(P,Q,b,t)`$: $`\delta\lambda^i(n^{-1},n^{-1},n^{-1/2},n^{-1/2})`$.
- Vertex, in $`(s,\xi,H,d)`$: $`\delta\lambda^i(s_j,1,1,\sqrt{s_j})`$. In the boxes of (10) this gives $`\delta\lambda^i(j^{-1},j^{-1},1,1)`$ in $`(P,Q,F,L)`$.

For the open edge the scale of a rare crossing fraction is $`\sqrt{s_n/N}=s_n\delta\asymp\delta/n`$, while a usual fraction has scale $`1/\sqrt N\asymp\delta/\sqrt n`$.

Here is a conditional variance proof. Stop on exit or on failure of the required growth bounds. At generation $`j`$, impose errors at most $`C_3 N_j (\lambda\sqrt\zeta)^i/\sqrt N`$ for offspring totals at each vertex and ordinary movements centered given the offspring. For the two rare moves (crossings of edge 1 in §3, arrivals at 1 in §4), impose instead $`C_3 N_j s_j\delta\lambda^i`$ on conditionally centered movements. At a vertex also impose the latter bound on the offspring total at 1 and its split, since $`\pi_1=O(s_j)`$. The respective variances, averaging conditional movement variances over offspring, are $`O(N_j),O(N_js_j)`$. By conditional Chebyshev the total failure probability is at most

```math
C C_3^{-2}\sum_{i\ge0}(\nu\zeta\lambda^2)^{-i}.
```

Here $`N_j s_j\ge N s_n(\nu\zeta)^{j-n}`$ until exit. Take $`C_3`$ large. The bounds ensure $`N_{j+1}\ge\nu N_j`$ for large $`n`$. The recursion $`q_{j+1}^*=g q_j^*/(1+g q_j^*)`$, $`g=N_{j+1}/N_j`$, has derivative in $`q^*`$ equal to $`1/\mu<\lambda\sqrt\zeta`$ at $`(\mu,\rho)`$. Thus $`q_{j+1}^*=\rho+O((\lambda\sqrt\zeta)^i/\sqrt N)`$ by iteration. Errors in the ordinary departure proportions affect rare move fractions with the additional factor $`O(s_j)`$ since their movement probabilities are $`O(s_j)`$. At a vertex both small edge updates and the arrival fraction at 1 therefore have errors $`O(s_j\delta\lambda^i)`$. Division by $`s'`$ costs $`O(1/s_j)`$ and the error in $`d'`$ is $`O((\lambda\sqrt\zeta)^i/\sqrt N+s_j\delta\lambda^i)`$. Now $`\zeta^{i/2}\sqrt{s_n}=O(\sqrt{s_j})`$. At an open edge the errors in $`a',b',t'`$ are ordinary and that in $`x'`$ is $`O(s_j\delta\lambda^i)`$. In both rate cases squaring an imbalance costs a derivative $`O(j^{-1/2})`$, and the exponential corrections have bounded derivatives and a prefactor of order $`1/j`$. These observations give the asserted bounds on transitions staying in the boxes. They also follow on the segments to the deterministic outputs, since the exponentially small errors are uniformly smaller than every fixed inverse power of $`j`$.

### 6.2. The split at the first step

Share the three offspring totals. At the open edge share the split out of vertex 1 and take independent splits out of 2 and 3 between copies. At a vertex share the splits out of 2 and 3 and take independent splits out of 1. Thereafter take independent futures. Each marginal has the required law. With probability at least $`1/2`$ the offspring totals differ from their means by at most $`C_4\sqrt N`$, using $`C_4\sqrt{Ns_n}`$ at origin 1 in the vertex case. This ensures the hypotheses at $`m`$ with fixed $`C_2`$. No control on the shared movements is needed.

Fix large $`K_0`$ and put $`W=K_0\delta`$. In each independent split take the count of crossings of edge 1 for the open edge, or crossings of edge 2 from vertex 1 for the vertex. Require the first copy above and the second below the conditional mean by between $`Ws_n`$ and $`2Ws_n`$ as fractions of the new population. At the open edge each group has size comparable to $`N`$ and success probability comparable to $`s_n`$. At a vertex the group size is comparable to $`Ns_n`$ since $`H`$ is bounded away from zero in both vertex regions, and $`t`$ stays in a compact subinterval of $`(0,1)`$. Thus all variances are comparable to $`Ns_n`$. Each standardized interval has length bounded below and endpoints in a fixed compact set. The binomial normal approximation is uniform here as the variance diverges: the sum of centered absolute third moments divided by the variance to power $`3/2`$ is at most the reciprocal standard deviation, so the Berry–Esseen inequality applies. Independence gives a uniform positive probability for the simultaneous split, including deterministic offspring laws.

If both copies stay in the boxes, the following hold at $`m`$. At an open edge let $`e\asymp s_n W`$ be the difference of the total crossing fractions on edge 1. Then $`\Delta x=q_m^* e,\ \Delta a=-(1-q_m^*/2)e`$ since every extra crossing removes one arrival at 1. Thus

```math
D_1=(h\rho+o(1))e,\qquad |D_2|=O(e/\sqrt n),\qquad
|\Delta b|+|\Delta t|=O(e).
```

At a vertex let $`e\asymp s_n W`$ be the difference of the fractions from 1 crossing edge 2. The two continuations share the next $`s,H`$ exactly. After relabelling,

```math
\Delta R_m=-q_m^* e/s_m,\qquad \Delta d_m=O(e).
```

Thus $`|\Delta \xi_m|\asymp W`$, and in (10) we have $`|\Delta F_m|\asymp W,\ U_m=O(W/n),\ V_m=0`$. The constants here are independent of fixed $`K_0`$ for sufficiently large $`n`$.

### 6.3. An initial interval for noise

Conditional on the split, both copies obey the later bounds of §6.1 up to exit with probability at least $`1/2`$ by a union bound. Assume both stay. For the two rate cases write $`J=m+\lceil C_5\log m\rceil`$, taking $`C_5`$ such that $`\lambda^{J-m},\kappa^{J-m}\le m^{-5}`$ with $`\max(r,\lambda)<\kappa<1`$. All constants in what follows are independent of $`K_0`$ and limits are at fixed $`K_0`$.

At an open edge put $`D=|D_1|+|D_2|,\ V=|\Delta b|,\ Y=|\Delta t|,\ \omega=\delta/n`$. For $`m\le j<J`$, §5.1 and §6.1 give

```math
\begin{aligned}
|\Delta_{\rm time}D_1|+|\Delta_{\rm time}D_2|
 &\le C(D/n+V/n^{3/2}+Y/n^{5/2}+\omega\lambda^i),\\
V'&\le r_1 V+C(D/\sqrt n+Y/n^{3/2}+\sqrt n\,\omega\lambda^i),\\
Y'&\le (1+C/n^{3/2})Y+C(D/\sqrt n+V+\sqrt n\,\omega\lambda^i)
\end{aligned}
```

where $`\Delta_{\rm time}`$ is the next value minus the current one and $`r<r_1<\kappa`$. With stars for interval maxima and $`l_0=J-m`$, summing the last two rows gives

```math
Y_*+\sum_{j=m}^J V_j\le C[(K_0+\sqrt n)\omega+l_0D_*/\sqrt n].
```

Indeed sum the geometric $`V`$ bound first and absorb $`O(l_0/n^{3/2})Y_*`$. The first row then gives $`D_*=O((K_0+1)\omega)`$ by absorbing $`O(l_0/n)D_*`$. Thus the total change in $`D_1,D_2`$ is at most $`C_6\omega+o(K_0\omega)`$. Iterating the $`V`$ recursion at the endpoint gives

```math
V_J\le C[\kappa^{l_0}(K_0+\sqrt n)\omega+D_*/\sqrt n+Y_*/n^{3/2}]=o(K_0\omega)
```

by geometric convolution. Taking $`K_0`$ large and then $`n`$ large gives (11) at $`J`$ with $`S_J`$ bounded below by a fixed positive multiple of $`K_0\omega`$: the initial positive difference dominates the total change by a factor of at least ten. From then on $`j S_j`$ increases as long as the comparison holds, so the error conditions hold inductively. Indeed $`\sup_{j\ge J}j^2\lambda^{j-m}/J=O(J m^{-5})`$ and $`\sup_{j\ge J}(j/J)\sqrt n\,\lambda^{j-m}=O(\sqrt n\,m^{-5})`$. This contradicts §5.1.

In the vanishing-imbalance vertex boxes, (12) and the error bounds give, using stars again,

```math
\begin{aligned}
V_*&\le C(U_*+S_*/\sqrt n+\delta),\\
U_*&\le C[(K_0+1)\delta/n+l_0(S_*+V_*)/n^{3/2}],\\
\max_{m\le j\le J}|\Delta F_j-(-1)^{j-m}\Delta F_m|
&\le C\delta+C l_0(S_*+U_*+V_*)/n .
\end{aligned}
```

These follow by geometric summation, iteration of the middle row with bounded product and summation of the signed first-row estimate, respectively. Absorption gives $`S_*+V_*=O((K_0+1)\delta),\ U_*=O((K_0+1)\delta/n)`$. Geometric summation at the endpoint improves the first bound for $`V`$ to
$`V_J\le C(U_*+S_*/\sqrt n+\kappa^{l_0}\delta)`$.
Thus $`S_J`$ is at least a fixed multiple of $`K_0\delta`$ for sufficiently large $`K_0`$. We can take $`K_1`$ in (13) large enough for this last bound on $`V_J`$ as well. The errors from $`J`$ on satisfy §5.2 by induction since $`S`$ increases and $`\sup_{j\ge J}j^{3/2}\lambda^{j-m}=O(J^{3/2}m^{-5})`$. Again perpetual residence is impossible.

## 7. The strictly unstable vertex and conclusion

In §4.1 use coordinates $`(\xi,\log H,d,\log s)`$. The derivative of the map as $`s\to0`$ at the limiting triple is block triangular with diagonal blocks the two-dimensional Jacobian in §4.1, one and one, since $`d'=d`$ at the face and $`\log s'=\log s+\log G`$. All entries extend continuously in $`s`$ there. The eigenvalue below $`-1`$ is simple. Its left eigenvector is nonzero in the $`\xi`$ component: the last component vanishes and the positive lower left entry of the two-dimensional block rules out a zero first component.

Use linear coordinates $`(u_*,v_*)`$ given by projection on this left eigenvector and a complementary invariant splitting. For the limiting derivative the first coordinate is multiplied by $`-\Lambda`$ with $`\Lambda>1`$, and there is a norm on the complement with induced norm below $`1+(\Lambda-1)/4`$ by rescaling Jordan blocks. Fix $`K`$ large enough to contain all the initial differences of §6.2 in $`\|\Delta v_*\|\le K|\Delta u_*|`$ with slack, since $`\Delta\log H=\Delta\log s=0`$ and $`\Delta d=O(s_nW)`$ while $`|\Delta\xi|\asymp W`$. For the derivative sufficiently close, this inequality persists and $`|\Delta u_*|`$ grows by a factor at least $`1+(\Lambda-1)/2`$, even with errors bounded by a sufficiently small constant times $`|\Delta u_*|`$. Indeed each row incurs at most the derivative perturbation norm times $`(1+K)|\Delta u_*|`$ plus the error. Integration along segments in a sufficiently small rectangular neighborhood in these coordinates gives the same bounds for differences. Here the rectangle is in $`(\xi,\log H,d,\log s)`$, with the last coordinate bounded above only. The errors of §6.1 are $`O(\delta\lambda^i)`$ in these coordinates. Choosing $`K_0`$ large ensures the required smallness from $`m`$ onward, since $`|\Delta u_{*,m}|\asymp K_0\delta`$. Exponential growth contradicts bounded differences in the first three original coordinates and at most linear growth of the log-weight difference by the lower ratio bound.

For countability one may use rational rectangles small enough for the derivative and initial direction estimates about a particular limiting point, keeping the splitting for that rectangle fixed, and rational growth thresholds. Choose one witness splitting for each admissible rectangle. Together with integer bounds and starting indices, compact rational intervals and the sign choices in the rate cases, these give countably many tail events covering the excluded limits up to a null set. On each, the shared first step, the specified binomial deviations and the subsequent error bounds have joint conditional probability at least some $`p_0>0`$ independent of the late starting history. On their intersection at least one copy misses the event. Thus each marginal conditional probability is at most $`1-p_0/2`$, the contradiction described in §6. Permuting the three edges finishes the proof. In particular $`\mathbb P(D)=0`$ and the only surviving scenarios are (1) and (3).

## 8. Exact checks and scope

**Computed.** The six directed moves were summed with rational arithmetic for edge triples proportional to all triples in $`\{1,\dots,5\}^3`$, population triples proportional to all triples in $`\{1,2,3\}^3`$ and mixing fractions $`1/7,1/2,9/10`$. All 10,125 tests passed. Removing the arrival correction failed in every split test. Omitting the negative square in §4 failed in all 9,252 unequal-density cases. Separate symbolic checks recover the two loss coefficients, the scaled vertex updates and the cubic cancellation. For $`\mu=2`$, (4) requires $`nx\to1/3,\ na^2\to2`$ on the hypothetical balanced paths. Swapping the constants fails the coefficient test for all integer means from 2 through 101. See [saved outputs](output/). These checks concern identities and specified finite ranges. The probability argument is analytical.

**Sources and limits of checking.** We use [1, Theorems 1 and 3] as stated in the preprint without independently verifying their proofs. We checked the model and the conjecture against pages 1–3. No convergence probabilities were simulated. We used fresh programs and did not rerun the preliminary programs.

[1] Giordano Giambartolomei and Nadia Sidorova, [*Edge-reinforced branching random walk on a triangle*](https://arxiv.org/pdf/2509.17777v1#page=3), arXiv:2509.17777v1, §1.1, (1.1)–(1.6) and Theorems 1–3.

On 2026-12-29 JST we searched for the arXiv identifier, title, authors, triangle, reinforcement, dominance and conjecture terms. We checked the arXiv record, search results including the earlier thesis, and the introduction of [a paper about vertex reinforcement](https://arxiv.org/abs/2607.16707). We searched public pages and available indexes for [the requested proof library](https://github.com/the-omega-institute/trureturing), [Conjecture Lab](https://github.com/RyGuy108/conjecture-lab) and the [Luminary probability archive](https://research.luminaryoddities.org/list/math/probability), and checked indexed OEIS results and [Left to Solve pull requests](https://github.com/lefttosolve2/open-math-agents/pulls) including a saved identifier search. We found no resolution in this material. The search did not cover every branch, unindexed work, all pull request discussions or the full thesis. The repository tree listing for the requested proof library was truncated. The report date is the requested version date, earlier than this search.

## Changes

Version 1, 2026-12-27. First draft.
