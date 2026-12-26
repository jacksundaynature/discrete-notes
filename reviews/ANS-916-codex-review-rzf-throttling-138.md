# Referee report on AMR-2026-138, frozen version 1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-138](../papers/randomized-zero-forcing-throttling/paper.md); the line numbers refer to it. The three corrections it asks for were made afterwards and not reviewed again. The programs of the reviewer are not included; in this copy a link to one of them is replaced by its name. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `7a5a573305eff6f868217470081217cb7d35bb258ac54d81a08422f6687df2a4`.

**Theorem 1, Theorem 2 and Proposition 3 are CORRECT.** The extremal unweighted tree constant is **1** in units of \(\sqrt{n\ln n}\). The factor \(\sqrt2\) in the earlier summary table was erroneous. The frozen paper corrects it. The tree bounds hold for fixed incoming-weight ratio \(C\), with factors \(\sqrt C\) for throttling and \(C\) for the prescribed-budget time.

I found two repairable **GAP**s in the exposition. Line 44 uses an equality after replacing waiting times by stochastic upper bounds. Line 23 cites a complete-graph protocol that allows self-calls. Both conclusions survive. Line 99’s description of floating-point computations as exact is **WRONG** literally. The stored numerical results reproduced.

I verified the requested `SHA256SUMS` prefix `ac7475b1` and all six entries. Line numbers below refer to the frozen `paper.md` unless a program is named.

## 1. Source, definitions and scope

**CORRECT — lines 9, 13, 105.** I checked the locally supplied PDF of Geneson, Hicks, Lichtenberg, Moon and Robles, *Randomized Zero Forcing*, against the frozen text. The quotation at line 13 agrees with the paper after normalizing mathematical typesetting and spacing. The following transcriptions retain the source wording. [Definitions 1.1–1.2, pp. 2–3](https://arxiv.org/pdf/2602.16300v1#page=2) · [Section 8, p. 28](https://arxiv.org/pdf/2602.16300v1#page=28)

> **Definition 1.1 (Randomized zero forcing process).** Let \(G\) be a directed graph with nonnegative edge weights \(\{w_{uv}\}\), and let \(B_0\subseteq V(G)\) be the initial set of blue vertices. For each integer \(t\ge0\), suppose the current blue set is \(B_t\).
>
> For each white vertex \(w\notin B_t\), define
> \[
> p_t(w):=
> \begin{cases}
> \displaystyle\frac{\sum_{u\in B_t}w_{uw}}{\sum_{u\in V(G)}w_{uw}},
> &\text{if }\sum_{u\in V(G)}w_{uw}>0,\\
> 0,&\text{if }\sum_{u\in V(G)}w_{uw}=0.
> \end{cases}
> \]
> At round \(t+1\), each white vertex \(w\notin B_t\) independently becomes blue with probability \(p_t(w)\), and blue vertices remain blue forever. That is,
> \[
> B_{t+1}=B_t\cup
> \{w\notin B_t:w\text{ succeeds in an independent Bernoulli trial with parameter }p_t(w)\}.
> \]
> The resulting sequence \((B_t)_{t\ge0}\) is a time-inhomogeneous Markov chain on subsets of \(V(G)\) with absorbing states.

Definition 1.2 calls the expectation for a prescribed \(X\) the expected propagation time and assigns \(+\infty\) when completion is impossible. Its graph-only \(\operatorname{ept}_{\rm rzf}(G)\) minimizes over **single vertices**. The definition used for throttling appears separately in §8.

> For example, one can define an RZF throttling number by
> \[
> \operatorname{th}_{\rm rzf}(G):=
> \min_{S\subseteq V(G)}
> \bigl(|S|+\operatorname{ept}_{\rm rzf}(G,S)\bigr),
> \]
> or consider constrained variants such as minimizing \(\operatorname{ept}_{\rm rzf}(G,S)\) subject to \(|S|\le k\), or minimizing \(|S|\) subject to \(\operatorname{ept}_{\rm rzf}(G,S)\le T\).

> It would be especially interesting to determine \(\operatorname{th}_{\rm rzf}(G)\) (or sharp bounds for it) on the same families studied here (paths, cycles, trees, complete graphs), and to compare how the optimal tradeoff depends on directionality and (in the weighted setting) on the distribution of incoming weights.

**PROVED — interpretation of lines 9–21.** The objective is a sum. Preassign an independent incoming-neighbour choice to every vertex in every round. Its probability of hitting blue is exactly the displayed fraction. At zero total incoming weight use a null choice. This last convention should be added to line 13 if it is meant to describe all of [1]. Every vertex in the main results has positive incoming total for \(n\ge2\). Put \(\tau_V=0\) and \(\tau_\varnothing=\infty\) on nonempty graphs.

The same choices couple all starting sets monotonically, by induction on the round. Thus for integer \(1\le k\le n\),

\[
b_k(T)=\min_{|S|=k}\mathbb E\tau_S,\qquad
\operatorname{th}_{\rm rzf}(T)=\min_{1\le k\le n}\{k+b_k(T)\}.
\]

All choices of \(S\) precede the random trials. Neither an expectation of a realization-dependent minimum nor an interchange of \(\max_T\) and \(\min_k\) is justified or needed. The lower-bound tree for Theorem 1 works for every seed count simultaneously. The tree for Theorem 2 can depend on \(k\).

**CORRECT — line 15, with a wording refinement.** At \(C=1\) all incoming weights at a given vertex are equal. They can differ between vertices, but normalization gives exactly the unweighted dynamics. Say “induces the unweighted process” if weighted trees are distinguished as objects. The maxima in lines 17 and 19 exist. Normalize the incoming weights at each vertex to sum to one. The ratio condition then defines a compact set with each entry at least \(1/(C\deg v)\). For each nonempty \(S\), the finite-state first-step recurrence has positive exit probability at every proper nonempty blue set, and hence continuous expected times. Take finite minima over \(S\) and finite maxima over tree shapes. The extremal results concern bidirected trees with positive weights and fixed \(C\). Arbitrary orientations and unrestricted weights are outside their scope.

## 2. Tree upper bounds — PROVED

### Lemma 1, lines 29–33 — CORRECT

The degree sum gives \(\sum_v(\deg v-1)=n-2\). At a processed vertex the accumulated mass is precisely the original mass in its descendant subtree still connected to it after the cuts below it. This invariant follows by adding the uncut child contributions. A cut removes that entire accumulated mass from future consideration, so the charges are disjoint. Every surviving component has a unique shallowest vertex. Its mass is that vertex’s final uncut subtotal, strictly less than \(R\). This supplies the component conclusion omitted from the last sentence of line 33. All masses use degrees in the original tree.

### Lemma 2, lines 35–50 — CORRECT bound, GAP in one equality

**Lines 35–40 — CORRECT.** Since masses are nonnegative and \(B\subseteq S\), each surviving component \(U\) has \(W_U<R\). If \(q\) edges leave \(U\), then

\[
W_U=2(|U|-1)+q-|U|=|U|-2+q\ge |U|-1.
\]

Here \(q\ge1\) uses connectedness and \(S\ne\varnothing\). The parent-only process is slower under the same choices, by induction. Its parent waiting times are independent despite their random starting rounds. Expose the independent vertex streams in parent-before-child order. Conditional on all earlier streams, the parent’s blue time is fixed and the next wait in the fresh stream has its original geometric law. The conditional law is constant, proving joint independence. The other \(w_v=\deg v-1\) incoming edges each weigh at most \(C\) times the parent edge.

**Lines 40–44 — GAP, repairable.** The text says “\(X_v=Y_v-1\) is dominated by a geometric variable … and we may take independent \(X_v\) of this kind,” then uses “\(\sum_{v\in U}Y_v=|U|+Z_U\).” The displayed MGF is for the dominating variables. The equality is for the actual ones. For example, an unweighted degree-two vertex with the allowed bound \(C=3\) has actual mean wait \(2\) and dominating mean wait \(4\).

Keep \(Y_v\) for the actual parent wait. Couple \(Y_v-1\le X_v\) by independent quantile couplings, with \(X_v\) geometric on the nonnegative integers of mean \(Cw_v\). Replace the equality by

\[
\tau_U\le\sum_{v\in U}Y_v\le |U|+\sum_{v\in U}X_v.
\]

The first inequality holds because each completion time is a root-to-vertex sum of nonnegative waits. Equivalently, retain the original \(X_v=Y_v-1\) and change the first MGF equality to \(\le\). For \(w_v=0\) the excess wait is identically zero.

**Lines 42–48 — CORRECT with that repair.** The geometric generating function gives \(1/[1-Cw_v(e^\theta-1)]\). Its denominator is at least \(\delta\). The chord of the convex negative logarithm gives the claimed bound. Independence within \(U\) gives \(\mathbb E e^{\theta Z_U}\le\delta^{-W_U/D}\). Pointwise,

\[
e^{\theta\max_U Z_U}-1
\le \sum_U(e^{\theta Z_U}-1).
\]

Subtracting 1 before summing is essential. Applying the second convex chord gives

\[
\mathbb E e^{\theta\max_U Z_U}
\le 1+\frac{n-2}{R}(\delta^{-R/D}-1)
\le (1+n/R)\delta^{-R/D}.
\]

Taking logs and using Jensen proves line 37. If \(S=V\), handle \(\tau_S=0\) directly or set the empty maximum of nonnegative delays to zero. Line 50 follows from \(\ln(1+x)\ge x/(1+x)\).

### Theorem 1 upper bound, lines 52–61 — CORRECT

**Lines 52–55.** For every integer \(0\le j<M\), the definition of \(M\) yields \(C\lambda w_{j+1}\ge M-j\). The sum of the left-endpoint rectangles of \((M-x)_+\) dominates its integral \(M^2/2\), even for nonintegral \(M\). The total available mass is \(n-2\). Thus

\[
M^2\le 2C\lambda(n-2)=C(n-2)\ln n.
\]

This is where the earlier factor \(\sqrt2\) disappears.

**Lines 56–61.** The union costs at most \(j+(n-2)/R+1\) seeds, even with ties or overlap. Every unseeded mass is at most \(w_{j+1}\). Uniformly for fixed \(C\),

\[
\frac{\sqrt n}{\lambda}\le D=O_C(\sqrt{n/\lambda}),\quad
R/D\le 2\lambda,\quad
\ln(1+n/R)=\lambda+O(n^{-1/2}).
\]

For sufficiently large \(n\), \(0<\delta=\lambda^{-1/4}<1\). The first error in line 57 is \(O_C(D\lambda\delta+D)=o(\sqrt{n\lambda})\). The second is \(O_C(\sqrt n\ln\lambda)\), also \(o(\sqrt{n\lambda})\). The additive 1 in line 50 contributes \(O(\lambda\ln\lambda)\). The cut, component-size term and floor imposed on \(D\) together cost \(O_C(\sqrt n)\). These estimates use only \(n,C\), so maximizing over trees preserves the error. The resulting bound is \(M+o(\sqrt{n\ln n})\).

### Theorem 2 upper bound, lines 63–67 — CORRECT

For integer \(k\to\infty\), \(k=o(n)\), eventually \(R=D=(n-2)/k>0\) and \(R\to\infty\). The cut uses at most \(k\) seeds. If empty, one seed suffices for the construction. Each remaining individual mass is less than \(D\). Using \(kR=n-2\) in the second chord gives \(1+k(\delta^{-1}-1)\), bounded by \(1+k/\delta\). For \(\delta=(\ln k)^{-1/2}\),

\[
\ln(1+k/\delta)=\ln k+\tfrac12\ln\ln k+o(1).
\]

The relative errors are \(O_C((\ln k)^{-1/2}+\ln\ln k/\ln k+k/n)\). The additive \(R+1\) is negligible. The estimate works even if \(k\) diverges very slowly or \(n/k\) diverges very slowly. It gives no sharp fixed-\(k\) or positive-density assertion.

## 3. Tree lower bounds — PROVED

**Hub construction, line 71 — CORRECT.** The weight ratio is at most \(C\) at each hub and 1 at the root and leaves. In each untouched group expose the first round in which the hub samples the root, starting at round 1 whether or not the root is blue. Those first choices are independent across hubs. The hub’s actual blue time is at least this first-choice time, since the private leaves cannot initiate infection. This supplies a pathwise lower bound even when the root is initially white. The actual hub infection times can share a root delay. For unequal leaf counts, thin to a common minimum count or couple by quantiles before using Lemma 3.

**Lemma 3, lines 73–75 — CORRECT.** For \(d>1\), \(\Pr(\lceil E\rceil>t)=e^{-rt}=(1-1/d)^t\) at integers \(t\ge0\). The expected exponential maximum equals

\[
\int_0^\infty[1-(1-e^{-rt})^m]\,dt
=\frac1r\int_0^1\frac{1-z^m}{1-z}\,dz=\frac{H_m}{r}.
\]

Ceiling increases the maximum, and \(r=\ln(1+1/(d-1))\le1/(d-1)\). The \(d=1\) case is immediate. This also follows directly from [1, Lemma 3.10](https://arxiv.org/pdf/2602.16300v1#page=16).

**Theorem 1 lower bound, lines 77–81 — CORRECT.** The sum of the unfloored private-leaf counts is \(h(h-1)/(2C\lambda)\), so the tree fits and root leaves absorb all slack. The positive quadratic root is \(\sqrt{2C\lambda n}+O_C(\lambda+1)\), and integer rounding costs at most one. Hence \(h\sim\sqrt{Cn\ln n}\). For \(m=\lceil h/\lambda\rceil\),

\[
m=o(h),\qquad H_m=\ln m+O(1)=\lambda+O_C(\ln\ln n).
\]

If \(s+m>h\), seed cost alone exceeds \(h-m\). Otherwise each seed touches at most one group, leaving at least \(m\) untouched among the first \(s+m\). Their leaf counts have the stated common lower bound. Even when the floor is zero the inequality remains valid. Explicitly,

\[
s+\mathbb E\tau_S
\ge h-m+(h-s-m)(H_m/\lambda-1)-CH_m
\ge h-m-h|H_m/\lambda-1|-CH_m.
\]

The loss is \(o(h)\) independently of \(s\) and of the placement of \(S\). The same tree therefore defeats every deterministic seed set in the minimum. This proves the constant in line 17 without optimizing the worst-budget formula across different trees.

**Theorem 2 lower bound, line 83 — CORRECT.** Here \(h/k=1+O(1/\ln k)\), \(hd\le n-1\), and \(d-1\sim n/k\) because \(k=o(n)\). Attach the spare vertices as leaves of the root. At least \(\lceil k/\ln k\rceil\) groups survive any budget-\(k\) placement, and their harmonic factor is \(\ln k-\ln\ln k+O(1)\). The relative loss is \(O_C(\ln\ln k/\ln k+k/n)\). The tree depends on \(n,k,C\) only. The quantifiers in line 19 are correct.

## 4. Paths and cycles — PROVED

**Line 87 — CORRECT.** Given a fixed nonempty \(S\), different runs use disjoint streams of white-vertex choices. An interior run of size \(d\ge2\) loses \(\operatorname{Bin}(2,1/2)\) vertices each round until its size reaches 0 or 1. At size 1 it loses one deterministically. The expected loss while active is exactly 1. Summing the expected losses through round \(t\) gives \(\mathbb E[d-D_t]=\mathbb E[T\wedge t]\), where \(D_t\) is the remaining size and \(T\) the clearance time. Absorption follows from the positive chance of progress at every positive size. Passing to the limit gives \(\mathbb ET=d\). This works on a cycle with a single seed, where the two bounding blue vertices coincide. The end run has \(d-1\) successive mean-2 waits and one deterministic round.

**Line 89 — CORRECT.** Include zero gaps and take \(1\le k\le n\). For \(k=n\) the bounds are immediate. The cycle has \(k\) gaps totalling \(n-k\). The path has two end gaps, each at most \((t+1)/2\), and \(k-1\) interior gaps, each at most \(t\). Consequently \(n-k\le kt+1\). Both AM–GM steps follow. Only \(\mathbb E\max T_i\ge\max\mathbb ET_i\) is used.

**Lines 91–95 — CORRECT.** For the asymptotic argument take \(n\ge3\), split the \(n-1\) path edges or the \(n\) cycle edges into nearly equal integer spacings, and preassign unused coins after the two-front phase stops. If \(d-1\) successes have occurred by round \(t\), at most one further round is needed. For \(t=\lfloor D_0+x\rfloor\), \(t\ge d+x\). Hoeffding on \(\operatorname{Bin}(2t,1/2)\) gives the stated bound after a union bound. This choice of \(t\) settles the nonintegral \(D_0\).

For \(x_0\le x\le D_0\), the summand is at most \(n e^{-x_0^2/(2D_0)}\le n^{-1}\), costing \(O(D_0/n)=o(1)\). For \(x>D_0\) use \(ne^{-x/2}\), with exponentially small sum. The rounding allowance in line 95 suffices. Adding the seed cost proves line 21. The proof concerns equal incoming weights. Neither orientation nor arbitrary weights are implicit in the constant 2.

## 5. PULL and earlier results

**Lines 9, 13 — CORRECT.** For equal incoming weights, this is synchronous unrestricted PULL from \(S\) with uniform choice among actual in-neighbours. Several vertices may successfully call the same informed vertex in one round. The identity is immediate from the transition law.

**Line 23 — CORRECT asymptotic, GAP in the direct citation.** The proof of Doerr–Kostrygin Theorem 52 uses \(p_k=k/n\), allowing self-calls. The loopless RZF complete graph uses \(k/(n-1)\). For example, at \(n=2\) the two expected times from one seed are 2 and 1, respectively. The asymptotic follows readily from their general results. [Doerr and Kostrygin, §§3–4 and Theorem 52](https://arxiv.org/pdf/2303.11150#page=41) · [Source, Theorem 3.4](https://arxiv.org/pdf/2602.16300v1#page=15)

Here is a repair. Modify only the last state with one uninformed vertex to have failure probability \(1/n\). This adds at most \(1/(n-1)\) in expectation. The growth probability for \(k<n-1\) is \(\gamma_n k/n\), \(\gamma_n=n/(n-1)\), with zero pairwise covariance. For \(2\le u\le n/2\) uninformed vertices, the failure probability is \((u-1)/(n-1)\), between \(u/(2n)\) and \(u/n\). These bounds also hold at \(u=1\) after the modification. Thus the growth and double-exponential shrinking estimates of [2, Theorems 1 and 3](https://arxiv.org/pdf/2303.11150#page=9) apply with exponent 2. For the lower bound use their Lemma 5 to stop growth at a small fixed fraction without overshooting a larger fixed fraction except with probability \(O(1/n)\). For the upper bound the intervening fixed fractions take \(O(1)\) expected rounds by Lemma 4. Monotonicity in the count follows by coupling the binomial updates, and \(\log_{1+\gamma_n}n=\log_2 n+o(1)\). This gives the asserted singleton expectation. Line 23 itself gives no optimized complete-graph throttling formula.

**Line 25 — CORRECT.** Jelassi, Portier and Sarkar’s Theorem 1.2 gives the connected-graph \(O(\sqrt n)\) result for probabilistic zero forcing. The receiver-side randomized rule has a different transition kernel. Taking \(C=1\) in Theorem 1 disproves that universal order for RZF. [Jelassi, Portier and Sarkar, v2, Theorem 1.2](https://arxiv.org/pdf/2512.01429v2#page=2)

**What follows immediately from the sources checked.**

- The one-run means in line 87 follow from the bidirected cycle calculation and the endpoint path calculation in [1, §§3.3–3.4](https://arxiv.org/pdf/2602.16300v1#page=12). An interior run is the complement of a contiguous blue arc. An end run is a path started at its endpoint. Proposition 3 is a short consequence of those known means, a spacing argument and standard concentration. It requires control of the slowest gap.
- Lemma 3 is immediate from [1, Lemma 3.10](https://arxiv.org/pdf/2602.16300v1#page=16). The parent waiting-time comparison already appears in [1, proof of Theorem 2.1](https://arxiv.org/pdf/2602.16300v1#page=4). The geometric MGF and chord argument have a close precedent in [Janson, Theorem 2.1, equations (2.4)–(2.8)](https://arxiv.org/pdf/1709.08157#page=2).
- **Neither sharp tree extremum follows immediately from the PULL results I located.** The homogeneous-count assumption of Doerr–Kostrygin fails even on a three-vertex path. With the centre alone blue, both whites succeed surely. With a leaf alone blue, the centre succeeds with probability \(1/2\) and the other leaf with probability zero. Standard PUSH–PULL expansion results also allow transmission from informed callers, which bypasses the untouched-hub obstruction. Restricted PULL limits the number of requests a vertex can serve. [Doerr–Kostrygin, §3](https://arxiv.org/pdf/2303.11150#page=7) · [Giakkoupis on PUSH–PULL](https://arxiv.org/abs/1302.6243) · [Rumor Spreading with Bounded In-Degree](https://arxiv.org/abs/1506.00828)
- The distinction in the upper bound is the use of **total excess degree** to sum the exponential moments minus one. A plain union bound over \(n\) vertices can introduce \(\ln n\) in place of \(\ln k\). The choice of the degree cutoff in lines 52–61 and the single decreasing hub profile in lines 77–81 are additional extremal arguments. The source’s \(2n-3\) worst finite tree time in Corollary 4.5 maximizes over a specified singleton start. It does not perform this optimization. [Source, §4](https://arxiv.org/pdf/2602.16300v1#page=19)

## 6. Independent finite checks — COMPUTED

I wrote an independent rational-arithmetic checker `check916.py` (the reviewer's program, not included). It enumerates a full map \(f\) in which every vertex chooses an incoming neighbour, including choices ignored at blue vertices. Each map has integer multiplicity \(\prod_v w_{f(v),v}\). For blue mask \(S\), aggregate the maps by \(A=S\cup f^{-1}(S)\), with multiplicities \(c_{SA}\) and total \(L\). I solved in descending mask order,

\[
E_V=0,\qquad
E_S=\frac{L+\sum_{A\supsetneq S}c_{SA}E_A}{L-c_{SS}}.
\]

The expectations are rational. The logarithms in Lemma 2 and square-root comparisons used floating point. No frozen program supplied the transitions or the graph generator.

**Trees.** Successive attachment of one leaf at every possible vertex, deduplicated by the minimum rooted parenthesis representation over all roots, gave \(1,1,2,3,6,11,23\) shapes for \(n=2,\ldots,8\). For every shape I used \(C=1,3\), assigning incoming weight \(C\) to the largest-labelled neighbour at each recipient and 1 to every other neighbour. These are two assignments per representative. I tested all nonempty proper \(S\), taking \(B=S\), \(R=\max_U W_U+1/2\), \(D=\max(1/2,\max_{v\notin S}w_v)\) and \(\delta=1/2\). With these parameters the mass condition holds directly, and the moment proof needs only that condition.

| Test | Cases | Violations | Negative control | Control violations |
|---|---:|---:|---|---:|
| Lemma 2 component bound | 15,452 | 0 | Divide the upper bound by 4 | 2,937 |
| Untouched groups, \(C=1\) | 1,093 | 0 | Double the harmonic lower bound | 24 |
| Untouched groups, \(C=3\) | 1,093 | 0 | Double the harmonic lower bound | 474 |

The hub leaf-count lists were \((1,1),(2,1,0),(2,2,1),(3,2,1),(2,1,1,0)\). I used all nonempty sets leaving at least one group untouched, and tested \(C\min_i\ell_i\,H_m\) over those groups. The two equal one-leaf groups with only the root blue gave \(11/3\) at \(C=1\) and \(47/7\) at \(C=3\). Analytically their times are \(1+\max(G_1,G_2)\), with success probability \(p=1/(1+C)\), giving \(1+2/p-1/(2p-p^2)\). This checks the geometric support and the extra leaf round.

**Seed optimization.** The following entries maximize over the enumerated unweighted tree shapes after minimizing over sets in each tree.

| \(n\) | \(\max_T b_1(T)\) | \(\max_T b_2(T)\) | \(\max_T b_3(T)\) | \(\max_T\operatorname{th}_{\rm rzf}(T)\) |
|---:|---:|---:|---:|---:|
| 3 | 1 | 1 | 0 | 2 |
| 4 | 3 | 1 | 1 | 3 |
| 5 | \(11/3\) | 1 | 1 | 3 |
| 6 | \(47/9\) | \(5/2\) | 1 | 4 |
| 7 | \(163/27\) | \(11/3\) | 1 | 4 |
| 8 | \(67/9\) | \(381/100\) | \(5/2\) | 5 |

**Paths and cycles.** For every \(3\le n\le11\) I evaluated all nonempty masks on each graph. Endpoint path times were \(2n-3\), singleton cycle times were \(n-1\), and both line 89 lower bounds held. The best singleton values for \(P_4,\ldots,P_7\) were \(3,11/3,47/9,163/27\), matching [1, Table 1](https://arxiv.org/pdf/2602.16300v1#page=15). The exact throttling values were

| \(n\) | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| \(P_n\) | 2 | 3 | 3 | 4 | 4 | 5 | 5 | 6 | 6 |
| \(C_n\) | 3 | 3 | 4 | 4 | 5 | 5 | \(197/35\) | 6 | \(7646029/1157625\) |

The fractional cycle values also provide a control against replacing expected completion time by the largest run mean. On \(C_9\), three equally spaced seeds give three length-two gaps, each of expected time 2. Replacing the expectation of their maximum by 2 would give cost 5, below the actual optimum \(197/35\).

### Frozen programs, line 99

**CORRECT — numerical outputs.** I reran both programs read-only with bytecode generation disabled. Both outputs matched their stored files byte for byte. `check_trees.py` lines 6–23 implement the correct synchronous transition recurrence with self-loop elimination. Lines 71–97 sample trees and check cuts and the upper bound. Lines 100–123 use inclusion–exclusion for the expected geometric maximum. Lines 125–132 minimize cost over masks. The reproduced counts were 26,382 upper tests with 3,859 failures at \(0.3\) of the bound, and 6,441 hub tests with 5,375 failures at twice the geometric-maximum bound.

**WRONG — line 99, “computes expected times exactly (in floating point) over all blue sets.”** For example, \(11/3\) has no finite binary floating-point representation. Replace this with “solves the exact first-step recurrence in floating point for all nonempty blue sets.” The empty set is initialized to infinity. The small-tree sample takes 600 after shuffling at lines 72–74. The comment at line 70 suggesting exhaustive coverage should be updated.

**CORRECT with qualifications — `check_random_large.py`, lines 4–42.** The generator labelled `uniform` chooses a uniform earlier parent, producing a random recursive tree. It does not sample uniformly from all labelled trees. The program uses the Section 2 seed construction, with a valid residual degree bound and \(\delta=1/2\) for Lemma 2. It uses 400 trials for each of six individual trees. The reproduced means were \(16.96,10.28,29.10,24.24,47.12,54.63\) for the two models at \(n=100,400,1600\), respectively. Each was below its displayed bound. These finite tests establish no asymptotic constant.

## 7. Prior-work screen and coverage

**Search record — 26 December 2026 JST.** I checked the source version, PULL literature, citation indexes, available DOI records and the requested repositories. The findings below describe the records reached. **No novelty claim.**

- **Source and citing papers.** The arXiv history listed v1. I searched the exact title, `2602.16300`, author names, `RZF`, `throttling`, paths, cycles, trees and expected propagation time, including arXiv PDF/HTML searches excluding the source. The source, a thesis on the process and related zero-forcing papers surfaced. The ResearchGate record displayed zero resolved citations. Live OpenAlex and Semantic Scholar responses were inaccessible, so the statement at line 101 that OpenAlex listed zero citing works remains independently unverified. I found no citing paper establishing the three estimates. [Source history](https://arxiv.org/abs/2602.16300) · [Citation record](https://www.researchgate.net/publication/400930495_Randomized_Zero_Forcing) · [Rice thesis](https://repository.rice.edu/bitstreams/17aa171d-44a5-44e2-a5ef-25a02df15760/download)
- **DataCite and He, Zixuan.** I attempted live DataCite queries for the title, identifier, multiple-source rumor spreading and `creators.name:"He, Zixuan"` combined with `"randomized zero forcing"`, `throttling` or `"2602.16300"`. Shell DNS failed and the web API responses were inaccessible. Indexed DataCite, Zenodo and Figshare topic/author searches gave no applicable hit. I searched cached DataCite records, including the first 100 of 2,096 matches for the creator with `graph*`, and the Open Math Swarm archive of 10,291 He records by title and abstract. The archive had zero matches for the exact title, identifier, `throttl`, `rumor spreading`/`rumour spreading` or `pull protocol`. Its two `Geneson` hits were about metric dimension. I inspected the zero-forcing topic hits as well. The live creator-plus-topic check remains incomplete. [DataCite title query](https://api.datacite.org/dois?query=%22randomized%20zero%20forcing%22) · [Creator and topic query](https://api.datacite.org/dois?query=creators.name%3A%22He%2C%20Zixuan%22%20AND%20%28%22randomized%20zero%20forcing%22%20OR%20throttling%20OR%20%222602.16300%22%29) · [Archive search description](https://github.com/AccelerateHumanity/open-math-swarm/blob/main/cloud/prior.py)
- **PULL.** I searched both spellings of rumor, PULL-only, trees, paths, cycles, several or multiple sources, initially informed sets, optimal seeds, source selection, geometric waiting times, degree, broadcast time, burning and throttling. I checked Doerr–Kostrygin’s assumptions and Theorem 52, the source’s single-start and run calculations, the PZF comparison, general geometric tail bounds, and the model distinctions in the expansion and bounded-in-degree papers cited above. The complete-graph estimate is an immediate adaptation. The run means and geometric maximum estimate are already available in [1]. I found no theorem giving the two optimized worst-tree formulas directly.
- **GitHub issues and pull requests.** I searched the requested repositories for `"randomized zero forcing"`, `"2602.16300"`, `"zero forcing" throttling` and `"rumor spreading" pull`, including separate Left to Solve PR and Unsolved Science issue queries. Broader control searches located other zero-forcing problems. I found no pertinent solution in the returned issues or PRs. [TrureTuring](https://github.com/the-omega-institute/trureturing) · [Open Math Agents PRs](https://github.com/lefttosolve2/open-math-agents/pulls?q=is%3Apr+%222602.16300%22) · [Kiwi Math](https://github.com/aadrianvv/kiwi-math-slopdrop) · [Open Math Swarm](https://github.com/AccelerateHumanity/open-math-swarm) · [Unsolved Science issues](https://github.com/Okidoki9903/unsolved-science/issues?q=is%3Aissue+%222602.16300%22)
- **GitHub files.** I searched default-branch code for the exact title and dotted and underscored identifier, and checked available local snapshots, the Open Math Agents upstream statements, reductions and proofs, the Swarm batch records and the formal-paper tree listings. The 2026 listing contained a different hypergraph zero-forcing paper, arXiv:2602.13149. The direct lookup of `arxiv/2602.16300/README.md` returned 404 while the repository README and a control search were accessible. The local 2026 listing was partial. No matching formalization or solution surfaced in the material reached. [Formal Papers 2025](https://github.com/google-deepmind/formal-papers-2025) · [Formal Papers 2026](https://github.com/google-deepmind/formal-papers-2026) · [Control result](https://github.com/google-deepmind/formal-papers-2026/tree/main/arxiv/2602.13149)

**Final disposition.** The mathematical results at lines 17, 19 and 21 are **CORRECT / PROVED**. Repair the domination notation at lines 40–44, explain the self-call convention at line 23, and correct the computational wording at line 99. The proof of the tree constant is uniform in the tree for each fixed \(C\), and its lower bound holds against every seed set on one tree of each order. The prior-work screen is incomplete for live citation and DataCite records.
