# Referee report on *Stronger once-reinforcement can destroy recurrence*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of version 1 of [AMR-2026-390](../papers/once-reinforced-rays/paper.md), version 1 in a separate session of the same kind of system as the author of the verified draft. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer independently checked the recurrence argument and the crossing formulas at all 191 parameters. No further proof repair was required. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `f35ba09008f433e4a2958bf2928be2bffc336523f79c2930cf4c088adac59608`.

CORRECT

**PROVED.** Theorem 1 gives a negative answer to the cited question. On the planar ray, simple random walk is recurrent and the once-reinforced walk is almost surely transient for every fixed \(\delta>1\). On the two-ray graph, recurrence holds exactly at \(\delta=1\). The more general criterion in Theorem 2 is also correct. I found no gap in the stopping argument, including the excursion that triggers a threshold violation and the selection of successive trials.

**COMPUTED.** Independent exact arithmetic reproduced the crossing formulas at all 191 stated parameters, the three sets of 16 initial edge masks, the four 96-step certificates and cutoffs, and the three finite-chain checks. Both supplied programs also reproduced their saved outputs byte for byte.

**OPEN.** The proof leaves bounded degree and comparisons with both parameters strictly on the same side of one unresolved, as stated at `paper.md:120`.

## PROVED — Source, construction and abstract

**CORRECT — `paper.md:13–15,124`.** Huang, Liu and Xiang specify connected locally finite undirected graphs on p. 1. Their equation (2.1) on p. 4 uses the number of traversals of the undirected edge at indices \(i<n\), giving weight one for zero traversals and \(\delta>0\) otherwise. The finite-graph hypothesis in §2.1 applies to the stopping-time results. The question immediately following the proof of Corollary 2.4 on p. 6 explicitly asks about an infinite connected graph and assumes only \(\delta_1<\delta_2\) within the positive parameter domain. Thus \(\delta_1=1\) is admissible, and local finiteness permits the unbounded junction degrees. The quotation agrees with the source. [Huang, Liu and Xiang, pp. 1, 4 and 6](https://arxiv.org/pdf/2505.05284#page=6)

**CORRECT — `paper.md:9,17–25,133`.** Each copy has its own \(a,b\), so identifying the terminals creates neither loops nor duplicate edges. An interior junction on the original ray has degree \(m_n+2m_{n-1}=3n+1\) for \(n\ge1\). All degrees are finite. In a strip between consecutive junctions, draw \(m_n\) internally disjoint arcs from \(L\) to \(R\), mark \(a\) on each, and draw the detour \(a,b,R\) alongside its own \(aR\) segment in a disjoint narrow sector. Consecutive strips meet only at their common junction. The second ray can use the opposite half-plane. This proves the claimed graph properties. The abstract’s parameter and starting-point claims follow from the argument below.

**CORRECT — `paper.md:27`.** For fixed \(d=\delta>0\), put \(u=\min(1,d)\) and \(w=\max(1,d)\). Given any past ending at \(x_0\), a specified path \(x_0,\ldots,x_\ell\) has conditional probability at least
\[
p=\prod_{i=0}^{\ell-1}\frac{u}{w\deg(x_i)}>0.
\]
For distinct endpoints, start attempts at visits to \(x_0\) at least \(\ell\) steps apart. At each attempt the preceding failures are measurable. Successive conditioning bounds the probability that \(k\) attempts occur and all fail by \((1-p)^k\). Starting this argument after each deterministic time shows that infinitely many visits to \(x_0\) almost surely entail infinitely many visits to \(x_\ell\). The graph is countable by connectedness and local finiteness, so this holds simultaneously for every ordered pair. In a finite region, take the maximum length and minimum positive probability over one absorbing path from each possible starting vertex. Iteration in blocks of that length proves almost sure absorption. In particular, every excursion used in the junction process ends in finite time almost surely.

## PROVED — Fresh crossing lemma

**CORRECT — `paper.md:31–49`.** I derived the three conditional probabilities by following the first two edges. After entering the interior, any continued motion avoiding both terminals must alternate along \(ab\). Once that edge has been crossed, its weight is \(d\) and the weights stay fixed until absorption.

Write \(h=1+3d+d^2\). After \(La,ab\) or \(Ra,ab\), the incident totals at \(a,b\) are \(1+2d,1+d\). The determinant is \((1+2d)(1+d)-d^2=h\). From \(b\), the probability of reaching the desired terminal first is
\[
\frac{d\,t_a+(1+2d)t_b}{h},
\]
where \(t_a,t_b\) are the respective direct weights to that terminal. For \(La,ab\) these are \(1,1\), giving \((1+3d)/h\). For \(Ra,ab\) they are \(1,0\), giving \(d/h\).

After \(Rb,ba\), the totals are \(2+d,2d\). The target is \(L\), so the probability from \(a\) is
\[
\frac{2d}{(2+d)2d-d^2}=\frac{2}{4+d}.
\]
Both determinants are positive for every \(d>0\). Including direct successes on the second step and summing first-edge contributions gives
\[
\begin{aligned}
A&=\frac{1+(1+3d)/h}{2+d}
  =\frac{2+6d+d^2}{(2+d)h},\\
D&=\frac{1+d/h}{2+d}+\frac{2}{(1+d)(4+d)}
  =\frac{1+4d+d^2}{(2+d)h}+\frac{2}{(1+d)(4+d)}.
\end{aligned}
\]
The first edge from \(R\) is uniform over two choices. Multiplication by \(d_R=2\) cancels the averaging factor. Subtracting gives numerator
\[
(1+2d)(1+d)(4+d)-2(2+d)h=d(d-1)
\]
over \((1+d)(2+d)(4+d)h\). Thus the sign reverses precisely at \(d=1\) in the positive domain. Interchanging terminals exchanges \(A,D\).

## PROVED — Theorem 2 and its application

**CORRECT — Recurrence, `paper.md:53–62`.** At \(d=1\), reverse each finite terminal-to-terminal path with no intermediate terminal visit, allowing repeated interior vertices. Its probability multiplied by the departure degree is the product of reciprocal degrees at its interior visits. Reversal preserves this product and pairs all successful paths, so \(A=D>0\) by connectedness.

At junction \(r\ge1\), the probabilities of moving up and down at the next junction observation are \(m_r A/\deg(v_r)\) and \(m_{r-1}A/\deg(v_r)\). Returns to the same junction contribute zero to the increment of \(s_r=\sum_{i<r}1/m_i\), whose conditional mean increment is
\[
\frac{A}{\deg(v_r)}
\left(m_r\frac1{m_r}-m_{r-1}\frac1{m_{r-1}}\right)=0.
\]
Stopping at \(0,N\) gives a bounded martingale with almost surely finite absorption time by the finite-region argument. The probability of hitting \(N\) first is \(s_r/s_N\). Avoiding zero forever requires hitting \(N\) first almost surely for each \(N>r\), and this probability tends to zero. From an interior start the first junction is reached almost surely. On two rays the same argument applies separately until hitting their common origin. Repeating after each departure and using line 27 proves recurrence from every start.

**CORRECT — First crossing and drift, `paper.md:64–86`.** Choose \(M\) beyond the starting vertex and any layer containing it on the selected ray. Before the first hit of \(v_M\), no edge in layers \(n\ge M\) can have been crossed, since access goes through \(v_M\). Conditional on that hit, the next excursion crosses outward with probability at least
\[
\frac{m_M A}{d_Lm_M+w d_Rm_{M-1}}\ge \frac{A}{d_L+w d_R}=c_1.
\]
Each fresh first edge has probability \(1/W\), where \(W\) is the total incident weight. After entering a copy the walk stays there until reaching a terminal. Thus a successful first excursion leaves exactly one touched copy at layer \(M\) and none beyond.

With the paper’s \(\eta,a_0,b_0,\theta,c\), positivity of \(D\) and \(A>D\) give \(0<\eta<1/2\) and
\[
a_0-b_0=A-D-\eta(A+d_Rw)=(A-D)/2>0.
\]
Before the stop, at \(r>M\) at least \((1-\eta)m_r\) forward copies are fresh. Behind, the fresh copies contribute at most \(m_{r-1}D\) to \(Wp_-\), and the touched copies at most \(\eta m_{r-1}d_Rw\). Hence
\[
Wp_+\ge m_r a_0,\qquad
Wp_-\le m_{r-1}b_0,\qquad
W\le (d_L+d_R)wm_r.
\]
Monotonicity of \(m_r\) yields \(p_+\ge c\) and \(p_-\le\theta p_+\). These inequalities condition on the entire past. They include transitions causing the stop.

For \(0<\theta<1\), the conditional relative increment of \(\theta^{Y_k}\) before stopping is
\[
(1-\theta)(p_-/\theta-p_+)\le0.
\]
Starting at \(r>j\ge M\), freeze at the first hit of \(j\) or at \(T\), whichever comes first. At horizon \(k\), the contribution from hits of \(j\) by both \(T\) and \(k\) is \(\theta^j\) times their probability, bounded by \(\theta^r\). Letting \(k\) increase proves the bound \(\theta^{r-j}\), including a hit simultaneous with the stop. This argument also works conditionally at visit times, since it applies to every finite observed history.

**CORRECT — Visit counts and threshold boundary, `paper.md:88–101`.** At each pre-stop visit to \(r>M\), an upward move occurs with probability at least \(c\). If it stops the process there is no further pre-stop visit. Otherwise the conditional chance of returning to \(r\) by the stop is at most \(\theta\). Thus the chance of a further pre-stop visit is at most \(\beta=1-c(1-\theta)\). Inducting from \(\Pr(L_r>0)\le1\) gives \(\Pr(L_r>j)\le\beta^j\). No independence of visits or layers is required.

The excursion that causes a finite stop departs at observation \(T-1\), so its departure is counted. For layer \(M\), a violation implies
\[
L_{M+1}>\eta m_M-1\ge\eta m_M/2.
\]
For \(n>M\), a violation implies \(L_n+L_{n+1}>\eta m_n\). Either \(L_{n+1}>\eta m_n/2\) or \(L_n>\eta m_n/2\ge\eta m_{n-1}/2\). Thus the strict inequality and the index \(r-1\) in line 97 are correct even when \(\eta m_M=2\). The total violation probability is bounded by
\[
\sum_{r>M}\beta^{\lfloor\eta m_{r-1}/2\rfloor}
\le \beta^{-1}\sum_{n\ge M}e^{-s m_n},
\qquad s=\tfrac12\eta\log(1/\beta)>0.
\]
This tends to zero by the second series condition. For sufficiently large \(M\), the probability of a finite stop is at most \(\theta+(1-\theta)/2\), including any overlap. On \(T=\infty\) there is no return to \(v_M\), because every junction visit is observed. Including the first crossing gives the uniform escape probability \(\varepsilon=c_1(1-\theta)/2\).

**CORRECT — Repeated trials, `paper.md:103`.** After a return, the largest junction index visited so far is finite and known. The next higher junction has never been visited, and its outward layers are fresh. The first hit of that history-dependent level is a stopping time, possibly infinite. Given the history at a trial start, starting another trial requires a later return, of probability at most \(1-\varepsilon\). Iterating gives \(\Pr(\text{at least }k\text{ starts})\le(1-\varepsilon)^{k-1}\). Infinite visits to the origin force infinite visits to every junction on a common probability-one event, including every level chosen by this rule. Hence infinite visits to the origin have probability zero. By line 27 and countability, almost surely every vertex is visited only finitely often. This also covers an arbitrary second ray satisfying the stated hypotheses.

**CORRECT — Theorem 1 and examples, `paper.md:23–25,105,120`.** For \(m_n=n+1\) the reciprocal sum is harmonic and the exponential sum geometric. For \(\lceil\log^2(n+2)\rceil\), eventually \(m_n\le n\) and \(s m_n\ge2\log n\) for each fixed \(s>0\). The series tests follow. The original ray has \(A>D\) for \(d>1\), and the reversed ray has the outward inequality for \(0<d<1\). Theorem 2 therefore supplies all asserted parameter cases. In particular \(d_1=1,d_2=2\) on the single ray is a complete counterexample, with \(A-D=1/396\) at \(2\). At constant multiplicity the summands in the threshold bound are a fixed positive number, so the bound diverges and cannot decide the event.

## COMPUTED — Programs and saved results

**CORRECT — `paper.md:109`, `programs/crossings.py:6–48,65–90`.** My independent program `referee.py` solved a rational linear system on the 32 states \((x,S)\) with \(x\in\{a,b\}\) and \(S\subseteq E\). I used terminal values \(0,1\) at \(L,R\). For every incident edge \(xy\), the transition uses its current weight divided by the incident total and changes the mask to \(S\cup\{xy\}\). I solved for the probability of hitting \(R\) by elimination, took its complement for hitting \(L\), and summed the first-edge contributions with their current weights. This independently checks the supplied program’s two-step loop summation.

All 191 distinct \(i/j\), \(1\le i\le25,\ 1\le j\le12\), agreed with all three formulas. For example,

| \(d\) | \(A\) | \(D\) | \(A-D\) |
|---|---:|---:|---:|
| \(1/2\) | \(42/55\) | \(1142/1485\) | \(-8/1485\) |
| \(1\) | \(3/5\) | \(3/5\) | \(0\) |
| \(2\) | \(9/22\) | \(161/396\) | \(1/396\) |
| \(3\) | \(29/95\) | \(403/1330\) | \(3/1330\) |
| \(5\) | \(57/287\) | \(1529/7749\) | \(10/7749\) |

With bits in order \(La,aR,ab,bR\), the signs for masks \(0,\ldots,15\) were

```text
1/2   - - + - - - + - + - + + + - + 0
2     + + - + + + - + - + - - - + - 0
5     + + - + + + - + - + - - - + - 0
```

For example, at \(2\), mask \(2\) gives \(19/35\) forward and \(89/132\) backward. The fully used block gives \(3d/5\) each way, since every edge has the common weight \(d\). Frozen unit weights give \(3/5\) each way. The square with opposite terminals gives \(2/3\) each way at \(2\), from two first-edge choices each having success probability \(1/3\). Reversal at \(2\) negates \(1/396\). These values account for all six rejected controls. The mask calculation concerns assignments of initial weights, with no reachability assumption needed in the proof.

**CORRECT — `paper.md:111–118`, `programs/bounds.py:8–72`.** I independently calculated the unresolved mass by counting alternating interior moves. In the three rows \(La,Ra,Rb\) of the crossing lemma, after two steps the unresolved degree-weighted masses are \(1/(2+d),1/(2+d),1/(1+d)\). The next 94 steps require 47 complete oscillations to remain unresolved. The two-step survival factors are \(d^2/((1+2d)(1+d))\) in the first two rows and \(d/(2(2+d))\) in the third. Put
\[
x=\frac1{2+d}\left(\frac{d^2}{(1+2d)(1+d)}\right)^{47},
\qquad
y=\frac1{1+d}\left(\frac{d}{2(2+d)}\right)^{47}.
\]
The exact unresolved contributions to eventual success are \(x(1+3d)/h\) forward and \(xd/h+2y/(4+d)\) backward. Subtracting each from its exact weight gives its lower bound. Adding \(x\) or \(x+y\), respectively, to that lower bound gives its upper bound. This reproduces the 96-step intervals without propagating the supplied program’s traversal counts. With just one step both intervals start at zero and extend to the departure degree, so neither orientation separates.

For outward lower bound \(a\) and inward upper bound \(b\), let \(g=a-b\). With the corresponding \(\eta,\theta,c\) of the paper, \(1-\beta=c(1-\theta)=g/(6w)\) since the degrees sum to three. I obtained the following exact integer results. The margin column gives a strict lower bound for \(10^9g\).

| \(d\) | Outward terminal | Margin | \(K\) | \(H\) | \(j\) | Sufficient \(M\) |
|---|---|---:|---:|---:|---:|---:|
| \(1/2\) | \(R\) | 5,387,205 | 1,314 | 1,114 | 30 | 43,913,880 |
| \(2\) | \(L\) | 2,525,252 | 6,985 | 4,753 | 35 | 1,161,989,675 |
| \(3\) | \(L\) | 2,255,639 | 11,182 | 7,981 | 36 | 3,212,767,512 |
| \(5\) | \(L\) | 1,290,489 | 31,612 | 23,248 | 39 | 28,661,715,264 |

**CORRECT — Tail grouping, `paper.md:111–118`, `programs/bounds.py:45–54`.** For \(n\ge KHj\), \(\lfloor\eta(n+1)/2\rfloor\ge\lfloor(n+1)/K\rfloor\ge Hj\). Each quotient occurs at most \(K\) times. Summing the geometric series gives \(K\beta^{Hj}/(1-\beta)\). Since \(\beta^{-1}\ge1+(1-\beta)\), Bernoulli’s inequality gives \(\beta^{-H}\ge1+H(1-\beta)\ge2\). I checked in each row that
\[
2^{j-1}\le\frac{2K}{(1-\theta)(1-\beta)}<2^j.
\]
Thus the stated \(j\) is the first positive integer satisfying the strict test for the simplified bound. Also \(M\ge K\) ensures \(\eta m_M\ge2\).

**CORRECT — Harmonicity, `paper.md:118`, `programs/bounds.py:75–100`.** Subtract the left endpoint voltage from all values in a block with increment \(t\). The interior averaging equations give \(3a=t+b,\ 2b=a+t\), hence \(a=3t/5,\ b=4t/5\). Each copy carries current \(3t/5\) at both ends. The junction equation therefore requires \(m_nt_n=m_{n-1}t_{n-1}\). I checked this with rational arithmetic for widths \(1,\ldots,40\), \((1,2,2,5,9)\), and \(1^2,\ldots,20^2\). In all three, \(t_n=1/m_n\) works. For \(t_n=1\) the first interior junction already has current imbalance \(3/5,3/5,9/5\), respectively.

**CORRECT — Release consistency.** All seven entries in `SHA256SUMS` matched. I ran the two supplied Python programs sequentially with `-I -B` and compared their captured outputs with `output/crossings.txt` and `output/bounds.txt`. Both exited successfully and matched byte for byte.

## What failed and what I did not check

**PROVED — CORRECT, `paper.md:125,129`.** The changing-environment abstract describes a transient walk allowing one conductance change per edge. That restriction alone leaves the timing of a change unspecified. The six later abstracts cited in line 129 support the paper’s broad subject descriptions. [Amir et al.](https://arxiv.org/abs/1504.04870) · [2509.04318](https://arxiv.org/abs/2509.04318) · [2601.17972](https://arxiv.org/abs/2601.17972) · [2602.10721](https://arxiv.org/abs/2602.10721) · [2610.00090](https://arxiv.org/abs/2610.00090) · [2610.36790](https://arxiv.org/abs/2610.36790) · [2612.32408](https://arxiv.org/abs/2612.32408)

**COMPUTED.** The attempted counterchecks produced no discrepancy. Partially used blocks can reverse the local bias, and the one-step truncation cannot certify it. Both failures are accurately reported. The attempt to lower scheduling priority for the first small rational calculation was denied by the environment. The calculation itself completed.

**OPEN — Unchecked scope.** I did not audit the historical search activity in `paper.md:127–129`, independently prove the cited papers’ research results, run prior simulations, or simulate walks to the stated cutoffs. I did not execute `run_checks.sh` itself because lines 5–6 create temporary files in the read-only release directory. I verified its checksum, program runs and output comparisons separately. I did not resolve the extensions listed at line 120.
