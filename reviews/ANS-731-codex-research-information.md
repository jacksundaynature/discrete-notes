# ANS-731: An exact refresh threshold for two loss servers

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is a research report, not a review. It is the source of the model, of Theorem 1 and of the method of proof of [AMR-2026-091](../papers/loss-servers-stale-snapshots/paper.md). The programs and result files named in it are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `78482db1e10a1a895d20aa8e4ed6198e0a646b310e1ed039170d5c3cb5b21ac4`.

**PROVED.** For the model defined below, routing by the last observed server occupancies has a smaller stationary loss probability than uniform random routing exactly when
\[
\boxed{\nu(\nu+\mu)>\lambda\mu,}
\]
where \(\lambda\) is the total arrival rate, \(\mu\) is each server’s service rate, and \(\nu\) is the rate of simultaneous observations.

**COMPUTED — literature status.** This exact finite-model formula was **not found in searched literature**. No novelty is claimed. The adverse effects of stale routing information are already well documented.

Labels below distinguish mathematical conclusions (**PROVED**), search and program results (**COMPUTED**), and unproved assertions (**CONJECTURED**). Model specifications are definitions.

## 1. Literature search

**COMPUTED.** Web searching preceded the calculation. Searches were conducted on 2026-12-26, between recorded clock readings of 10:09:54 and 10:12:59 JST. Search strings included:

- `load balancing stale queue information two servers loss system periodic random polling blocking probability`
- `"loss system" "delayed information" routing`
- `"loss systems" "stale"`
- `"blocking probability" "stale" "two" servers`
- `"two-server" "stale" routing`
- `"loss queues" "outdated" information`
- `site:arxiv.org "stale" "loss" "routing"`
- `site:oeis.org "queueing" "loss"`
- `site:github.com/the-omega-institute/trureturing "load balancing"`
- `site:github.com/lefttosolve2/open-math-agents/pull "load balancing"`

No matching threshold theorem was identified in the returned material. The repository searches were limited to web-indexed results.

**COMPUTED — source findings.**

| Source | Relevant existing work |
|---|---|
| Michael Dahlin, *Interpreting Stale Load Information* | Describes the known deterioration caused by repeatedly choosing the apparently least-loaded server, and studies policies that account for information age. [Author’s manuscript](https://www.cs.utexas.edu/~dahlin/papers/tpds-loadBalance00.pdf). |
| Eitan Altman, Richard Marquez, Uri Yechiali, *Admission and routing control with partial information and limited buffers* (2003) | Studies downstream loss servers with delayed information and compares waiting for information against round-robin dispatching. Its controller buffers and delayed completion reports differ from the held-snapshot model below. [Paper, §§3–5](https://www-sop.inria.fr/members/Eitan.Altman/PAPERS/uri-delayed.pdf). |
| Mark van der Boor, Sem Borst, Johan van Leeuwaarden, *Hyper-Scalable JSQ with Sparse Feedback* (2019) | Analyzes sparse synchronous and asynchronous updates, primarily through many-server limits. Its dispatcher increments queue estimates when assigning jobs; the snapshot below remains unchanged between observations. [Paper, §§2–3](https://arxiv.org/pdf/1903.02337). |

**COMPUTED — scope of the search conclusion.** The search supports reporting a small exact calculation with its assumptions stated explicitly. It does not establish that this question was previously open.

## 2. The concrete question and model

There are two identical servers, each with capacity for one job and no waiting space.

1. Jobs arrive according to a Poisson process of total rate \(\lambda>0\).
2. Service times are independent exponential random variables of rate \(\mu>0\).
3. An independent Poisson clock of rate \(\nu>0\) observes both servers simultaneously and replaces the stored occupancy vector by the actual occupancy vector.
4. Between observations, the stored vector remains unchanged, including after assignments, rejections, and service completions.
5. An arrival chooses the server with smaller stored occupancy. A tie is resolved by an independent fair coin.
6. If the chosen server is actually busy, the job is lost immediately. There is no second attempt at the other server.

Call this **snapshot routing**. The comparator, **random routing**, independently chooses either server with probability \(1/2\) at every arrival.

The question is:

> For which positive \((\lambda,\mu,\nu)\) does snapshot routing have a smaller stationary fraction of lost arrivals than random routing?

## 3. Exact answer

**PROVED — theorem.** Define
\[
a=\frac{\lambda}{\mu},\qquad r=\frac{\nu}{\mu},
\]
and
\[
H=(r+1)(a+r+1),\qquad
K=ar+2r^2+3r+1,
\]
\[
D=4(a+1)H+a^2K.
\]
Let \(B(a,r)\) denote the stationary loss probability under snapshot routing. Then
\[
\boxed{
B(a,r)=\frac{a}{a+2}
+\frac{4a\,[a-r(r+1)]}{(a+2)D}.
}
\tag{1}
\]

Consequently,
\[
\begin{aligned}
B(a,r)<B_{\mathrm{random}}&\iff r(r+1)>a,\\
B(a,r)=B_{\mathrm{random}}&\iff r(r+1)=a,\\
B(a,r)>B_{\mathrm{random}}&\iff r(r+1)<a.
\end{aligned}
\tag{2}
\]
The unique crossover observation rate is therefore
\[
\boxed{
\nu_*=\frac{\sqrt{\mu^2+4\lambda\mu}-\mu}{2}.
}
\tag{3}
\]

### Proof

**PROVED — stationary distribution exists uniquely.** After scaling time, service rates are \(1\), the arrival rate is \(a\), and the observation rate is \(r\).

The state is
\[
(x_1,x_2,y_1,y_2)\in\{0,1\}^4,
\]
where \(x\) is actual occupancy and \(y\) is stored occupancy. This is a finite continuous-time Markov chain.

Every state can reach the all-zero state: both jobs can finish without intervening arrivals, followed by an observation. Starting with stored vector \(00\), random tie-breaking permits either actual occupancy vector to be formed and then observed. After an unequal snapshot, the initially busy, unselected server may remain busy or finish, while the initially idle, selected server may remain idle or become busy. Thus every actual occupancy vector is reachable under every stored vector. The chain is irreducible and has a unique stationary distribution.

**PROVED — a balance identity.** Let
\[
p_j=\Pr(x_1+x_2=j),\qquad j=0,1,2,
\]
in stationarity. Flux across the set of states with no busy servers gives
\[
a p_0=p_1.
\tag{4}
\]
Indeed, every arrival is accepted when both servers are idle, while a state with exactly one busy server becomes empty at rate \(1\).

This argument does not assume that the number of busy servers alone is Markovian.

**PROVED — transitions between observations.** Immediately after an observation, the stored vector equals the actual vector. Let \(n_j\) be the probability that both servers are busy at the next observation, conditional on \(j\) busy servers at the current observation.

Write
\[
b=\frac{a}{a+2},\qquad c=1+\frac a2,\qquad d=\frac{a}{a+1}.
\]
For elapsed time \(t\) before the next observation:

- Starting from \(00\), fair routing splits arrivals into independent streams of rate \(a/2\). Each server is busy with probability \(b(1-e^{-ct})\).
- Starting from one busy server, all arrivals go to the initially idle server. Its busy probability is \(d(1-e^{-(a+1)t})\); the initially busy server remains busy with probability \(e^{-t}\).
- Starting from \(11\), arrivals again split fairly. Each server is busy with probability \(b+(1-b)e^{-ct}\).

Conditional on fixed \(t\), the two server evolutions are independent in each case. If \(T\sim\mathrm{Exp}(r)\), then
\[
\mathbb E[e^{-sT}]=\frac r{r+s}.
\]
Integrating the preceding products yields
\[
n_0=\frac{a^2}{(a+r+2)(a+2r+2)},
\tag{5}
\]
\[
n_1=\frac{ar}{(r+1)(a+r+2)},
\tag{6}
\]
\[
n_2=\frac{a^2+3ar+2r^2+2r}
{(a+r+2)(a+2r+2)}.
\tag{7}
\]

**PROVED — solving for occupancy probabilities.** Because the observation clock has state-independent rate \(r\), the stationary rate of observations seeing \(j\) busy servers is \(rp_j\). Thus the distribution at observation epochs is also \((p_0,p_1,p_2)\). Stationarity between consecutive observations gives
\[
p_2=p_0n_0+p_1n_1+p_2n_2.
\tag{8}
\]
Using (4),
\[
\frac{p_2}{p_0}=\frac{n_0+a n_1}{1-n_2}.
\]
Equations (5)–(7) give
\[
1-n_2=
\frac{4(a+r+1)}{(a+r+2)(a+2r+2)}
\]
and hence
\[
\frac{p_2}{p_0}
=\frac{a^2K}{4(r+1)(a+r+1)}
=\frac{a^2K}{4H}.
\]
Together with normalization and (4), this proves
\[
\boxed{
p_0=\frac{4H}{D},\qquad
p_1=\frac{4aH}{D},\qquad
p_2=\frac{a^2K}{D}.
}
\tag{9}
\]

**PROVED — loss probability and comparison.** The accepted arrival rate equals the departure rate:
\[
a(1-B)=p_1+2p_2.
\]
Therefore
\[
B=1-\frac{4H+2aK}{D}.
\tag{10}
\]

Under random routing, each server receives a Poisson stream of rate \(a/2\). Its two-state balance equation gives busy probability \(a/(a+2)\), which is also the arrival loss probability. Thus
\[
B_{\mathrm{random}}=\frac{a}{a+2}.
\tag{11}
\]
Subtracting (11) from (10),
\[
B-\frac a{a+2}
=\frac{2a(2H-K)}{(a+2)D}.
\]
Finally,
\[
2H-K=2[a-r(r+1)],
\]
proving (1). All denominator factors are positive, so (2) follows. Restoring units gives (3). \(\square\)

## 4. Consequences of the same formula

**PROVED — more frequent observations strictly reduce loss.** For fixed \(a>0\),
\[
\frac{\partial B}{\partial r}
=
-\frac{4a(a+2)
\left[(a+1)r^2+(4a+2)r+a^2+3a+1\right]}{D^2}<0.
\tag{12}
\]
Every coefficient inside the brackets is positive.

**PROVED — endpoint limits.** Taking limits in (1),
\[
\lim_{r\downarrow0}B(a,r)
=\frac{a(5a+2)}{5a^2+8a+4},
\tag{13}
\]
\[
\lim_{r\to\infty}B(a,r)
=\frac{a^2}{a^2+2a+2}.
\tag{14}
\]
Equation (14) is the two-server Erlang loss probability with immediate occupancy information. Equation (13) is a limit through positive observation rates; the theorem assumes \(\nu>0\).

## 5. Independent exact computational checks

**COMPUTED — implementation.** Two verification programs were written in the designated working directory:

| File | Purpose |
|---|---|
| `verify_exact.py` | Constructs the full 16-state generator directly from arrival, service, and observation events; solves its stationary equations using Python `Fraction` arithmetic. |
| `verify_symbolic.py` | Constructs separate four-state generators for evolution between observations; checks their exponential-time resolvents and the symbolic identities above using SymPy. |
| `exact_results.json` | Records all 205 exact parameter triples, loss probabilities, and occupancy distributions. |

**COMPUTED — independent generator construction.** For actual vector \(x\) and stored vector \(y\), define
\[
q_i(y)=
\begin{cases}
1/2,&y_1=y_2,\\
1,&y_i<y_{3-i},\\
0,&y_i>y_{3-i}.
\end{cases}
\]
The full generator uses:

- \(x_i:0\to1\) at rate \(\lambda q_i(y)\);
- \(x_i:1\to0\) at rate \(\mu\);
- \(y\to x\) at rate \(\nu\).

Events leaving the state unchanged are omitted from off-diagonal generator entries. The loss reward is
\[
q_1(y)x_1+q_2(y)x_2.
\]
Thus the directly computed loss probability does not use the occupancy-flow formula employed in the proof.

**COMPUTED — exact verification range.** The tested set was the union of:

\[
\lambda,\nu\in
\left\{\frac18,\frac14,\frac12,1,2,4,8,16\right\},
\qquad
\mu\in\left\{\frac12,1,3\right\},
\]
giving 192 grid triples, and the 15 boundary triples
\[
(\lambda,\mu,\nu)=
\bigl(\mu r(r+1),\,\mu,\,\mu r\bigr),
\]
with
\[
r\in\left\{\frac14,\frac12,1,2,4\right\},
\qquad
\mu\in\left\{\frac12,1,3\right\}.
\]
Two boundary triples already belonged to the grid, leaving **205 distinct triples**.

For every triple, exact arithmetic verified:

- positivity and normalization of all 16 stationary probabilities;
- every stationary generator equation;
- the three occupancy probabilities in (9);
- agreement of directly computed loss with (1);
- accepted-arrival/departure rate balance;
- the comparison criterion in (2).

The comparison counts were **70 worse, 15 equal, and 120 better** than random routing. There were no mismatches.

**COMPUTED — examples.** With \(\lambda=2\) and \(\mu=1\), random routing loses exactly \(1/2\) of arrivals:

| Observation rate \(\nu\) | Snapshot loss probability | Difference from \(1/2\) |
|---:|---:|---:|
| \(1/4\) | \(130/233\) | \(27/466\) |
| \(1/2\) | \(42/79\) | \(5/158\) |
| \(1\) | \(1/2\) | \(0\) |
| \(2\) | \(15/32\) | \(-1/32\) |
| \(4\) | \(35/79\) | \(-9/158\) |

**COMPUTED — symbolic verification.** All three resolvent formulas (5)–(7), normalization, the occupancy balance identities, comparison factorization, derivative (12), and limits (13)–(14) passed symbolic checks.

Reproduction commands are:
```sh
python3 verify_exact.py
python3 verify_symbolic.py
```
The exact checker uses the Python standard library; the symbolic checker used SymPy 1.14.0.

**COMPUTED — execution constraints and blocked step.** Computations ran sequentially without `nice`. Recorded peak resident memory was below 55 MB for both verification programs. An optional attempt to impose a 2 GiB virtual-address limit was rejected by the runtime before verification began; that limit was not applied. Some attempted literature mirrors were unavailable, and accessible primary manuscripts were used for the source descriptions above.

## 6. Scope of the result

**PROVED.** The selected finite-model question is completely answered for all positive arrival, service, and observation rates. Snapshot routing improves on uniform random routing precisely above the threshold (3).

**COMPUTED — literature limitation.** The exact threshold was **not found in searched literature**. The result is reported without a novelty claim.

**CONJECTURED.** No extension to unequal service rates, waiting buffers, independently observed servers, or dispatchers that update estimates after assignments is asserted here.
