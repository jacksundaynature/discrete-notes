**Referee report on guaranteed push&pull spreading times**

Reviewed: `NOTE.md`, its four programs and recorded outputs, and the relevant arguments in AMR-2026-049 and AMR-2026-065. Line references below refer to the submitted `NOTE.md` unless another file is named.

**Overall verdict: the three stated theorems are PROVED (CORRECT).** I found no mathematical gap affecting their conclusions. The synchronous treatment of skipped states and the even-\(n\) construction both work. The principal correction is bibliographic: Theorem 1 follows from a known reliability inequality, which actually gives a slightly stronger bound. The informal description of exponential tails should also be made precise.

| Item | Verdict |
|---|---|
| Theorem 1: restart argument and stated quantile bounds | **PROVED (CORRECT)** |
| Lemma 1: every cut has rate at least \(4/n\) | **PROVED (CORRECT)** |
| Lemma 2: every admissible order has reciprocal-rate sum at most \(6(n-1)\) | **PROVED (CORRECT)** |
| Theorem 2, asynchronous and synchronous | **PROVED (CORRECT)** |
| Theorem 3: universal lower bound | **PROVED (CORRECT)** |
| Theorem 3: construction, including even \(n\) and the stage before hub infection | **PROVED (CORRECT)** |
| Double-star asymptotics | **PROVED (CORRECT)** |
| Reported finite checks | **NUMERICAL: reproduced** |
| Reliability attribution, lines 123 and 51 | **GAP in attribution/wording; repaired below** |
| General synchronous mean bound, line 116 | **CONJECTURE**, correctly identified as unproved |

The numerical implementation described below was written anew from the protocol, using the supplied graph data. This was not a blind review.

**1. Theorem 1: restart argument and reliability theory**

**PROVED (CORRECT), lines 43–49.** Fix a starting vertex \(v\), and write
\[
S_v(t)=\Pr(T_v>t).
\]
At time \(s\), the informed set contains \(v\). Conditional on the history, couple the subsequent process with a fresh process started from \(\{v\}\), using the same future calls. Monotonicity gives
\[
S_v(s+t)\le S_v(s)S_v(t).
\]
For the synchronous protocol this assertion is needed only at integer times. The independence of future calls supplies the required restart property.

For the asynchronous proof, a vertex attaining the largest \(1-1/n\) quantile exists because there are finitely many starts. Its completion-time distribution is continuous, so at \(t=\mathrm{gst}_a\),
\[
S_v(t)=1/n.
\]
With \(L=\log n\), \(0<s<t\), and \(m=\lfloor t/s\rfloor\),
\[
S_v(s)^m\ge S_v(ms)\ge S_v(t)=e^{-L}.
\]
Consequently,
\[
\begin{aligned}
\mathbb ET_v
&\ge t\int_0^1\exp\!\left(-\frac{Lu}{1-u}\right)\,du\\
&=t\int_0^\infty\frac{e^{-Lw}}{(1+w)^2}\,dw
\ge\frac{t}{L+2}.
\end{aligned}
\]
The last step uses \((1+w)^2\le e^{2w}\). This proves the stated asynchronous bound.

For the synchronous proof, set \(t=\mathrm{gst}_s-1\). Minimality gives a start with \(S_v(t)>1/n\). Applying the integer restart inequality and integrating the stepwise constant survival function gives exactly the argument at line 49:
\[
\mathrm{gst}_s\le(\log n+2)\mathrm{ast}_s+1.
\]
The rounding directions in that line are correct.

The restart inequality already appears in ACMW, equations (15)–(16); the note uses it more efficiently than ACMW’s Markov-inequality argument. [ACMW, Section 3.1](https://arxiv.org/pdf/1411.0948)

**Known inequality and a stronger bound.** The survival condition is called **new better than used**, or **NBU**, in reliability theory. This is an established name, rather than merely an analogy. [Losidis–Politis–Psarrakos, Section 1](https://vmsta.org/journal/VMSTA/article/315/text)

A directly relevant published bound is
\[
\Pr(X>t)\le \min\{1,e^{\,1-t/\mu}\},
\qquad \mu=\mathbb EX,
\]
for NBUE distributions. Brown and Cohen state this in Section 5.1, equation (3), attributing it to Brown (2006), Theorem 3.2, equation (3.5). Thus line 123 should be replaced by a definite citation. I inspected the Brown–Cohen paper; the attribution to the precise location in Brown (2006) is their attribution. [Brown–Cohen, *Markov’s inequality: Sharpness, renewal theory, finite samples, reliability theory*](https://lab.rockefeller.edu/cohenje/assets/file/451BrownCohenMarkovsInequalitySharpnessRenewalTheoryFiniteSamplesReliabilityTheoryCommunStatistics2023.pdf)

For completeness, the bound has a short proof here. NBU implies
\[
H(t):=\int_t^\infty S(u)\,du\le\mu S(t).
\]
Hence \(H'=-S\le-H/\mu\) almost everywhere, giving
\[
H(t)\le\mu e^{-t/\mu}.
\]
For \(t\ge\mu\), monotonicity of \(S\) gives
\[
\mu S(t)\le\int_{t-\mu}^{t}S(u)\,du
\le H(t-\mu)\le\mu e^{1-t/\mu}.
\]

The synchronous completion time is also NBUE as a real-valued random variable: at integer age \(k\), restart bounds its conditional mean residual time by \(\mu\); at age \(k+r\), \(0\le r<1\), that residual mean decreases by \(r\). Therefore the same inequality applies.

It follows that the stated Theorem 1 can, if desired, be strengthened to
\[
\boxed{\mathrm{gst}_a\le(\log n+1)\mathrm{ast}_a,\qquad
\mathrm{gst}_s\le
\left\lceil(\log n+1)\mathrm{ast}_s\right\rceil.}
\]
This strengthening is an application of the known reliability bound; no novelty should be claimed for the general inequality.

**GAP in wording only, line 51.** “The tail is no heavier than an exponential” must not mean domination by an exponential having the same mean. That stronger statement is false, even for these spreading times. On \(P_3\), started at an endpoint,
\[
T\overset d=\operatorname{Exp}(3/2)+\operatorname{Exp}(3/2),
\qquad \mathbb ET=4/3,
\]
but
\[
\Pr(T>1)=\tfrac52e^{-3/2}\approx0.557825
>e^{-3/4}\approx0.472367.
\]
Replace the informal sentence by the precise NBU property, or by the exponential-envelope inequality above. The proof of Theorem 1 does not use the false same-mean domination statement.

**2. The cut bound and Lemma 2**

**PROVED (CORRECT), lines 34–35.** For a vertex \(u\in S\) with \(j\ge1\) neighbours outside \(S\), where \(|S|=s\),
\[
d(u)\le s-1+j,\qquad
\frac{j}{d(u)}\ge\frac{j}{s-1+j}\ge\frac1s.
\]
Connectedness provides at least one such vertex on each side. Summing the directed calling contributions gives
\[
A(S)\ge\frac1s+\frac1{n-s}\ge\frac4n.
\]
This applies to every nonempty proper cut, whether or not it can occur as an informed set.

**PROVED (CORRECT), lines 37–38.** Let \(k<\ell\) be consecutive slow indices, and put \(d=d(v_k)\). At cut \(S_k\), at most \(d/4\) neighbours of \(v_k\) lie in \(S_k\), since each contributes at least \(1/d\) to \(A_k\le1/4\). At cut \(S_\ell\), at most \(d/4\) neighbours lie outside \(S_\ell\). Thus
\[
|N(v_k)\cap(S_\ell\setminus S_k)|\ge d/2.
\]
For the last slow index, take \(S_\ell=V\); the argument remains valid.

These gap sets are disjoint and avoid the initial vertex. Therefore
\[
\sum_{\text{slow }k}\frac{d(v_k)}2\le n-1.
\]
Admissibility gives \(A_k\ge1/d(v_k)\), so slow terms contribute at most \(2(n-1)\). Every other reciprocal rate is less than \(4\), and there are at most \(n-1\) terms. Hence
\[
\sum_{k=1}^{n-1}\frac1{A_k}\le6(n-1).
\]

The stronger charge used in the order check is also justified: \(v_k\) itself belongs to its gap set and is not its own neighbour. Thus
\[
|S_\ell\setminus S_k|\ge d(v_k)/2+1,
\]
which proves the strengthened inequality reported at line 110.

**3. Theorem 2 in both models**

**PROVED (CORRECT), lines 55–60: asynchronous model.** For a fixed state, the exponential holding time is independent of the identity of the next informed vertex. Iterating this fact legitimizes conditioning on the entire admissible infection order.

With
\[
\theta=\frac{4(1-\delta)}n,\qquad 0<\delta<1,
\]
the cut bound gives \(0\le\theta/A_k\le1-\delta\). Convexity yields
\[
-\log(1-x)\le
\frac{x\log(1/\delta)}{1-\delta}
\quad(0\le x\le1-\delta).
\]
Lemma 2 then gives, for every admissible order,
\[
\sum_k-\log(1-\theta/A_k)
\le24\log(1/\delta).
\]
Consequently,
\[
\mathbb Ee^{\theta T_v}\le\delta^{-24}
\]
uniformly over graphs and starts.

Taking \(\delta=1/\log n\) proves
\[
\mathrm{gst}_a\le
\frac{n}{4(1-1/\log n)}
\bigl(\log n+24\log\log n\bigr).
\]
Expanding the denominator adds only \(O(1)\) inside the final parentheses, so the asserted uniform asymptotic bound follows.

**PROVED (CORRECT), lines 62–64: synchronous model.** A round produces no new informed vertex exactly when every vertex calls within its current side of the cut. Independent calls therefore give
\[
\pi(S)=\prod_x\left(1-\frac{c(x)}{d(x)}\right)
\le e^{-A(S)}.
\]

Let \(X\) count rounds through and including departure from \(S\), so its support is \(\{1,2,\ldots\}\). Repeated independent rounds make \(X\) geometric and independent of the departing state. Since \(\theta<A(S)\),
\[
\mathbb Ee^{\theta X}
=\frac{e^\theta(1-\pi)}{1-\pi e^\theta}
\le e^\theta\frac{1-e^{-A}}{1-e^{-(A-\theta)}}
\le\frac{e^\theta}{1-\theta/A}.
\]
The last inequality follows from the decrease of \((1-e^{-x})/x\).

The skipped-state argument is valid. Every vertex first informed during a round has a neighbour in the informed set at the beginning of that round. Therefore each batch can be listed in any order to obtain an admissible single-vertex order. Every visited proper informed set is a prefix of this order. Adding the factors for unvisited prefixes increases the product because all factors exceed one.

There are at most \(n-1\) departures, giving
\[
\mathbb Ee^{\theta T_v}\le
e^{\theta(n-1)}\delta^{-24}\le e^4\delta^{-24}.
\]
An explicit synchronous consequence is
\[
\mathrm{gst}_s\le
\left\lceil
\frac{n}{4(1-1/\log n)}
\bigl(\log n+24\log\log n+4\bigr)
\right\rceil.
\]
This proves the stated common asymptotic upper bound. No assumption that synchronous infections occur one at a time is being made.

**4. Theorem 3: universal lower bound**

**PROVED (CORRECT), line 68.** In the two-clock representation, write
\[
q_v=1+\sum_{u\sim v}\frac1{d(u)}.
\]
Then \(\sum_vq_v=2n\). For start \(s\), the first-ring times near different vertices are independent, and every \(v\ne s\) must have a ring before completion. Since \(q_s\ge1\),
\[
\sum_{v\ne s}q_v\le2n-1.
\]
The product bound and Jensen’s inequality give
\[
\Pr(T_s\le t)
\le\prod_{v\ne s}(1-e^{-q_vt})
\le\exp\!\left(-(n-1)e^{-ct}\right),
\quad c=\frac{2n-1}{n-1}.
\]
At the guaranteed time,
\[
(n-1)e^{-ct}\le-\log(1-1/n)\le\frac1{n-1}.
\]
Hence
\[
t\ge
\log(n-1)-\frac{\log(n-1)}{2n-1}
\ge\log n-1.
\]

The last inequality can be shortened: for \(n\ge3\),
\[
\log\frac n{n-1}\le\frac1{n-1}\le\frac12,
\qquad
\frac{\log(n-1)}{2n-1}
\le\frac{n-2}{2n-1}<\frac12.
\]
The argument actually bounds the required quantile for every individual start.

**5. Theorem 3: construction and the stage before hub infection**

**PROVED (CORRECT), lines 70–74.** The construction correctly removes the pendant-vertex obstruction of the earlier even-\(n\) construction.

For odd \(n\), add a universal hub to \(H\). For even \(n\), choose one vertex of \(H\) as the hub and join it to every other vertex. Removing that vertex from the core loses at most one additional neighbour per core vertex. Thus
\[
D-2\le c(v)\le D,\qquad D-1\le d(v)\le D+1.
\]
For a smaller core side of size \(x\), deleting repetitions and then deleting edges to the selected hub loses at most \(2x\) boundary edges relative to the matching multigraph. The resulting bounds are precisely
\[
b\ge(D-6)x
\]
in the small-set range and
\[
b\ge(1-\varepsilon-4/D)D\,\frac{k(M-k)}M
\]
in the larger range. The comparison between the \(N\)-vertex and \(M\)-vertex cut expressions at line 74 has the correct direction.

The existence input is the stated matching-union lemma from AMR-2026-065. The changes required here preserve its useful estimates.

**PROVED (CORRECT), lines 76–83: hub start.** The separate singleton calculation is essential and correct. With
\[
\theta=2-\frac4{D+1},
\]
the exact incident-rate estimate gives
\[
q_v\ge2-\frac3{D+1},\qquad
\frac1{1-\theta/q_v}\le2(D+1).
\]

For the other states, the bounds on \(y_k=\theta/A_k\) give:

| Range | Bound on \(\sum y_k\) |
|---|---|
| \(k\le M/D\) | \(O(1)\) |
| \(M/D<k\le M/2\) | \(\log D+O(1)\) |
| \(k>M/2,\ M-k\ge u_0\) | \(2\log D+O(1)\) |
| \(2\le M-k\le u_0\) | \(\log u_0+O(1)\) |

Here \(\varepsilon\log D=1\) controls the middle-range errors, and \((\log N)/D=O(1)\) controls the small-set error. Uniformly for sufficiently large \(N\), \(y_k\le0.6\) in these ranges and \(\sum y_k^2=O(1)\). The inequality
\[
-\log(1-y)\le y+y^2\quad(0\le y\le0.6)
\]
is valid.

The sums total \(\log n+\log D+O(1)\). Including the final singleton factor gives
\[
\mathbb Ee^{\theta T_h}\le CnD^2.
\]

**PROVED (CORRECT), lines 85–90: core starts.** Set \(J=D^3\) and stop at
\[
\tau=\min\{\text{hub infection time},\text{time when }J
\text{ core vertices are informed}\}.
\]
Eventually \(J\le u_0\). Before \(\tau\), the singleton contributes \(O(D)\), while the terms for \(2\le k<J\) have logarithmic sum at most \(\log J+O(1)\). Therefore
\[
\mathbb Ee^{\theta\tau}\le CDJ=CD^4.
\]

The upper bound on core incident rates is also correct:
\[
q_v\le1+\frac D{D-1}+\frac1{n-1}\le3.
\]
With \(k\) informed core vertices and an uninformed hub, total departure rate is at most \(3k\), whereas hub infection rate is at least \(k/(D+1)\). Conditional on every history, the next infection is the hub with probability at least
\[
p=\frac1{3(D+1)}.
\]
Independence of successive trials is unnecessary. Iterating conditional probabilities gives
\[
\Pr(\text{reach }J\text{ before the hub})
\le(1-p)^{J-1}\le\frac1{2n}
\]
for sufficiently large \(n\).

On the complementary event, the state at \(\tau\) dominates a singleton hub start. Conditional strong Markov and exponential Markov inequalities give
\[
\Pr(T>t)\le\frac1{2n}+CnD^6e^{-\theta t}.
\]
This justifies line 88 without assuming independence between \(\tau\) and the state at that time. Taking
\[
\theta t\ge2\log n+6\log D+O(1)
\]
proves
\[
\mathrm{gst}_a\le
\log n+3\log\log n+O(1).
\]
All bounds are uniform over the core starting vertex. Enlarging the absolute constant covers the finitely many smaller orders.

**6. Double star and sharpness**

**PROVED (CORRECT), lines 27 and 112.** For even \(n\), put
\[
m=n/2-1,\qquad a=1+2/n,\qquad b=4/n.
\]
From a centre,
\[
T=\max\{M,E+M'\},
\]
where \(E\sim\operatorname{Exp}(b)\), and \(M,M'\) are independent maxima of \(m\) rate-\(a\) exponentials, independent also of \(E\). This is the correct formula used by `doublestar.py`.

In particular, \(T\ge E\), so its \(1-1/n\) quantile is at least \((n/4)\log n\). Leaf delays have exponential tails of constant rate, and contribute only \(O(\log n)\) at the required confidence level. Starting from a leaf adds an initial constant-rate exponential delay before its centre is informed. Therefore
\[
\mathrm{ast}_a\sim n/4,\qquad
\mathrm{gst}_a\sim(n/4)\log n.
\]

Synchronously, each round crosses the central edge with probability
\[
p=1-(1-2/n)^2=4/n-4/n^2.
\]
The crossing waiting time is geometric, and the other delays are bounded numbers of rounds. Thus
\[
\mathrm{ast}_s\sim n/4,\qquad
\mathrm{gst}_s\sim(n/4)\log n.
\]
Balanced double stars of odd order have the same leading asymptotics. These double-star asymptotics are already explicitly stated in ACMW, Section 2.4. [ACMW](https://arxiv.org/pdf/1411.0948)

Consequently, the leading coefficient \(1\) in the mean-to-guaranteed comparison and the coefficient \(1/4\) in Theorem 2 cannot be reduced. Together with Theorem 3, the optimal asynchronous lower-bound coefficient is \(1\).

The other table entry concerning the left sides of (1) and (4), line 13, is also correct: the path has guaranteed time asymptotic to its mean in each model, so the leading coefficient there is \(1\).

**7. Finite computations**

**NUMERICAL: the supplied checks were reproduced.** Copies of `small.py`, `orders.py`, and `doublestar.py` were run in the designated working directory. All exited with status zero, and their output files were byte-for-byte identical to the submitted outputs.

The small-graph range is precisely **\(3\le n\le7\)**, with counts
\[
2,\ 6,\ 21,\ 112,\ 853,
\]
totalling 994 supplied graph encodings and 115,148 nonempty proper cuts.

| Test | Failures | Deliberately false control: failures |
|---|---:|---:|
| \(A(S)\ge4/n\) | 0 | \(A(S)\ge4.5/n\): 28 |
| \(\pi(S)\le e^{-A(S)}\) | 0 | \(\pi(S)\le e^{-1.3A(S)}\): 472 |
| Every-order reciprocal-rate bound | 0 | Replace \(6\) by \(0.7\): 73 |
| Asynchronous Theorem 1 | 0 | Replace \(\log n+2\) by \(\log n-0.25\): 29 |
| Synchronous Theorem 1 | 0 | No supplied control |
| Asynchronous Theorem 3 lower bound | 0 | Replace \(\log n-1\) by \(\log n+1\): 9 |

These counts agree with lines 103–108.

I also ran `independent_checks.py`, which builds rates directly from directed calls. It uses exact rational cut sums, exact dynamic programming for the maximum reciprocal-rate sum over admissible orders, and exact rational synchronous transition probabilities. For **all 726 nonempty proper states on the supplied graphs of orders 3–5**, those transition probabilities were additionally checked by enumerating every possible vector of neighbour calls.

Asynchronous quantiles were computed separately by integrating the finite-state backward equations with relative tolerance \(2\cdot10^{-10}\) and absolute tolerance \(2\cdot10^{-12}\). Synchronous tails were propagated with sparse transition matrices, checking finiteness and probability bounds after every step. The final run exited successfully with empty standard error.

The independent run reproduced all five control counts and found no failures of either cut bound, Lemma 2, Theorems 1 and 3, or the stronger NBUE consequences above. Its asynchronous quantile extrema were:

| \(n\) | Minimum \(\mathrm{gst}_a\) | Maximum \(\mathrm{gst}_a\) |
|---:|---:|---:|
| 3 | 1.144641 | 1.526188 |
| 4 | 1.796779 | 3.047280 |
| 5 | 2.302950 | 4.605901 |
| 6 | 2.706534 | 6.148453 |
| 7 | 3.038368 | 7.665436 |

These agree with the submitted output to its displayed precision. The computations use the supplied graph list; I did not independently regenerate a complete list of isomorphism classes.

**NUMERICAL: order check confirmed.** The supplied run reproduced 1,596 orders, 912 slow indices, zero failures, and control detections \([169,6]\). An additional independent exact check used 160 orders on chains of cliques, containing 406 slow indices. It explicitly checked each charged gap set, including
\[
|S_\ell\setminus S_k|\ge d(v_k)/2+1.
\]
Every interval and total-bound assertion passed.

**NUMERICAL: double-star integration confirmed independently.** An incomplete-beta evaluation, using no quadrature, gave:

| \(n\) | Centre-start quantile | Ratio to \((n/4)\log n\) | Difference |
|---:|---:|---:|---:|
| 100 | 119.552486 | 1.038420 | 4.423231 |
| 1,000 | 1733.719368 | 1.003926 | 6.780548 |
| 10,000 | 23034.943749 | 1.000395 | 9.092819 |
| 100,000 | 287834.533414 | 1.000040 | 11.396790 |

This confirms line 112. These are centre-start quantiles, as correctly labelled, rather than a computation maximizing over starts.

I inspected `fast.py` but did not rerun its 40,000-trial simulations. Its samples concern the hub and one other start on one graph of each tested order. Line 114 correctly treats this evidence as weak; it does not establish a worst-start quantile or an asymptotic constant.

**CONJECTURE, line 116.** The synchronous mean maximum was reproduced as
\[
(4/3)n-2
\]
for every tested order \(3\le n\le7\). This does not prove the proposed general upper bound.

The independent programs and outputs are retained as `independent_checks.*`, `independent_orders.*`, and `independent_doublestar.*` in the working directory. The environment rejected the requested `nice` priority adjustment; the invoked programs nevertheless executed and completed successfully.

**8. Literature, attribution, and recommended revisions**

**PROVED as a textual observation:** the note explicitly disclaims novelty at line 3 and discusses the limited search at lines 120–123. It should retain that position.

The literature search in this review was performed on **2026-12-25 JST**. I inspected ACMW’s version-2 PDF, including Open problem 3, the restart argument, the two-clock representation, and the double-star calculation. Searches included guaranteed spread/spreading time with “constant,” “\(1/4\),” and “fastest”; NBU/NBUE survival and quantile bounds; and site-restricted queries for OEIS, `the-omega-institute/trureturing`, and Left to Solve pull requests. I also searched filenames in the local Left to Solve `upstream/main` tree for rumour/spreading/push–pull terms.

These searches did not locate a matching prior universal \(1/4\) upper bound or the fast guaranteed-time construction. They were not an exhaustive literature, repository-content, or pull-request audit, and do not establish novelty.

The abstract of Giakkoupis–Nazari–Woelfel concerns comparisons between synchronous and asynchronous spreading times. An abstract inspection supports that description, but does not justify a categorical assertion that the full paper contains no relevant constant result. Line 122 should preserve that distinction. [Giakkoupis–Nazari–Woelfel, *How Asynchrony Affects Rumor Spreading Time*](https://research.vu.nl/en/publications/how-asynchrony-affects-rumor-spreading-time/)

The required revisions are therefore limited:

1. **Lines 123 and 120–122:** add the definite NBU/NBUE attribution and the Brown–Cohen reference. The general tail-to-mean principle is established literature.
2. **Line 51:** replace the informal exponential comparison by the precise survival inequality or exponential envelope. Same-mean exponential stochastic domination is false.
3. **Optional improvement to lines 22 and 45–49:** replace the stated bounds by the stronger \(\log n+1\) bounds proved above, with attribution.
4. **Line 122:** qualify negative statements about papers inspected only through abstracts.

The claimed leading constants survive these revisions. The three main theorems have complete mathematical arguments; the finite checks support them in their stated ranges; and the synchronous mean conjecture and the second-order questions remain unproved.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a working note in Japanese (`NOTE.md`) for [AMR-2026-066](../papers/push-pull-guaranteed-time/paper.md), not about the English text. Theorems 1, 2, 3 and Lemmas 1, 2 of the note are Theorems 1.1, 1.2, 1.3 and Lemmas 2.1, 2.2 of the paper. The note had the factor log n + 2 in Theorem 1; the paper has the form with log n + 1 and its proof from Section 1 of the report. The other revisions that the report asks for were also made. `fast.py` is `simulate.py` in the paper, and `small.py` was changed to test the new form. The programs written for the review are not included. The request number was removed, one internal name of a version was removed, and the word “frozen” was replaced three times; nothing else was changed. SHA-256 of the original report: `0fa4f068e9d2991e7a663cc50020d9f6aa281c430f0b7c844a75a9053ecb7f6a`.
