# GEM-020: review of AMR-2026-199

> *Editorial note (2026-12-27; added on publication, not part of the report).* The report is by Google Gemini (model gemini-4-neon-high) and is about [AMR-2026-199](../papers/nash-welfare-friends-constant-factor/paper.md), version 1. The programs in `scratch/` that it mentions are not included. In this copy a title and this note are added, and progress messages before the verdict are left out. A command in formulas is replaced. Nothing else was changed. SHA-256 of the original report: `5c43c6c30b6f4cca96a53b170815d7a06d4bd740c93c9c5a23cb7a014d84316b`.

CORRECT

### Statements assumed from cited work

The following quoted results from external papers/reports were assumed without inspecting those sources:
- `[PS, Theorem 4]` and `[PS, Section 8]` (lines 11, 25, 88): Pagano and Schlenga give a polynomial-time $2n$-approximation for symmetric appreciation of friends games (and $n-1$ for aversion to enemies games) and leave open whether these ratios are tight.
- `[AMR-2026-181, Corollary 2]` (line 25): no FPTAS exists for symmetric appreciation of friends games unless $\mathrm{P}=\mathrm{NP}$.

---

### Detailed checks

- **Model and feasibility characterization (lines 15–21): CORRECT**
  - *Method:* Checked by proof and by own program on all 1043 non-isomorphic graphs without isolated vertices for $2 \le n \le 7$.
  - *Reason:* Expanding $n d_C(v) - (|C| - 1 - d_C(v))$ gives $(n+1)d_C(v) - |C| + 1 = h d_C(v) - |C| + 1$. An isolated vertex has $u_v(C) = -(|C|-1) \le 0$ in every coalition, so every individually rational partition has Nash welfare $0$ and singletons are optimal. Without isolated vertices, the grand coalition is feasible, every feasible partition satisfies $u_v(C) \ge h - n + 1 = 2 > 0$, and any agent with $d_C(v)=0$ has $u_v(C) \le 0$; hence individually rational partitions with positive Nash welfare coincide with feasible partitions.

- **Lemma 2 (lines 29–33): CORRECT**
  - *Method:* Checked by proof, by own program (exhaustively on all 1043 graphs for $2 \le n \le 7$ over the BCH sample space with both minimum-index and maximum-index component roots, and on 25 larger structured/random graphs with $10 \le n \le 20$), and by rerunning `programs/verify.py` and `programs/check.py`.
  - *Reason:* Every connected component intersects $R$ (either via a happy vertex or via its chosen root), so graph distance from $R$ is finite everywhere. Happy vertices have distance $0$ and do not move; by symmetry of friendship, every neighbor of a happy vertex $v$ on $v$'s side in $x$ is also happy and does not move, yielding $f_v \ge b_v \ge 1$. Unhappy vertices have $b_v=0$ and all neighbors on the opposite side in $x$; if $\mathrm{dist}(v,R)=k \ge 1$, a shortest-path neighbor has distance $k-1$ (opposite parity), so exactly one flips and they end on the same side; if $\mathrm{dist}(v,R)=0$, $v$ is the unique root of a component without happy vertices, has a neighbor (no isolated vertices) which necessarily has distance $1$ (no self-loops, unique root in the component), and only the neighbor flips, giving $f_v \ge 1$.

- **Tied equivalence relation and Lemma 3 (lines 37–43): CORRECT**
  - *Method:* Checked by proof, by own program (both claims exhaustively on all 1043 graphs for $2 \le n \le 7$), and partially by rerunning `programs/verify.py` (which checks the second claim).
  - *Reason:* "Same coalition in every feasible partition" is an equivalence relation. For distinct $v,w$, letting $A = N(v)\setminus\{w\}$ and $B = N(w)\setminus\{v\}$, no distinct $y \in A, y' \in B$ exist iff $A=\emptyset$, $B=\emptyset$, or $A=B=\{y\}$. Each case forces $v,w$ to be tied (for $A=\emptyset$, $N(v)=\{w\}$ since there are no isolated vertices; for $A=B=\{y\}$ and $v,w$ non-adjacent, $N(v)=N(w)=\{y\}$; for $A=B=\{y\}$ and $v,w$ adjacent, putting $v,y$ together without $w$ leaves $w$ without either friend $v$ or $y$). Conversely, if tied $v\neq w$ both have degree $\ge 2$, then any four distinct $v,w,y,y'$ with $y\in N(v), y'\in N(w)$ allow a split with $x_v=x_y=0$, $x_w=x_{y'}=1$, which by Lemma 2 repairs to a feasible partition separating $v$ and $w$. Hence no such $y,y'$ exist; since $d_v, d_w \ge 2$ rules out $A=\emptyset$, $B=\emptyset$, and $v,w$ non-adjacent, we must have $N(v)=\{w,y\}$ and $N(w)=\{v,y\}$. Any third vertex $z$ of degree $\ge 2$ in the same class is similarly adjacent to $v$, forcing $z=y$, so at most three vertices of degree $\ge 2$ lie in any class.

- **Lemma 4 (lines 45–47): CORRECT**
  - *Method:* Checked by proof, by own program (all three inequalities exhaustively on all 1043 graphs for $2 \le n \le 7$), and by rerunning `programs/verify.py` (which checks tied separation, $P(\text{separated}) \ge 1/8$, and $\mathbb{E}\mu \ge q/16$).
  - *Reason:* By Lemma 2 the repaired sides form a feasible partition (or grand coalition if one side is empty), so a class of size $s$ lies on one side, leaving $\le n-s=q$ agents on the other side, hence $\mu \le q$ always. For any untied pair $(v,w)$ (which requires $n \ge 4$ by Lemma 3), 4-wise independence of uniform bits gives $P(x_v=x_y \neq x_w=x_{y'}) = 2/16 = 1/8$, in which case $v,w$ are happy and stay separated. The number of untied ordered pairs is $n^2 - \sum_j s_j^2 \ge n^2 - s\sum_j s_j = nq$, while a split with sides $\mu$ and $n-\mu$ separates $2\mu(n-\mu) \le 2n\mu$ ordered pairs; taking expectations gives $2n\mathbb{E}\mu \ge nq/8$, i.e. $\mathbb{E}\mu \ge q/16$. For $q > 0$, with $p = P(\mu \ge q/32)$, splitting by the event $\mu \ge q/32$ and using $\mu \le q$ yields $q/16 \le \mathbb{E}\mu \le pq + (1-p)q/32$, so $31p \ge 1$, i.e. $p \ge 1/31$.

- **Lemma 5 (lines 51–57): CORRECT**
  - *Method:* Checked by proof and by own program (high-precision arithmetic for all numerical inequalities, exact evaluation over all 1043 graphs for $2 \le n \le 7$, and exact worst-case conditional expectation over all events of probability $\ge 1/31$ on 25 graphs with $10 \le n \le 20$ including vertices of degree $d_v = 13$ over the full BCH space).
  - *Reason:* By Lemma 2, $\log_2(d_v/f_v) \le X := \log_2(d/\max(1,b_v)) \le 3 + \max(X-3,0)$, and $\max(X-3,0) \ge 0$ implies $\mathbb{E}[X \mid F] \le 3 + P(F)^{-1}\mathbb{E}\max(X-3,0) \le 3 + 31\,\mathbb{E}\max(X-3,0)$. For $d \le 8$, $X \le \log_2 8 = 3 < 4.22$. For $d > 8$, $X > 3$ implies $b_v < d/8$, and $X - 3 \le \log_2(d/8)$ always. Because $v \notin N(v)$, 5-wise independence of $\{x_u\}$ makes the $d$ indicators $\mathbf{1}[x_w = x_v]$ ($w \in N(v)$) uniform and 4-wise independent, so $\mathbb{E}[(b_v - d/2)^4] = (3d^2 - 2d)/16 \le 3d^2/16$. Markov's inequality on $(b_v - d/2)^4$ gives $P(b_v < d/8) \le (3d^2/16)/(3d/8)^4 = 256/(27 d^2)$, hence $\mathbb{E}\max(X-3,0) \le 256\log_2(d/8)/(27 d^2)$. On $(8,\infty)$, $\ln(d/8)/d^2$ has unique global maximum at $d = 8\sqrt{e} \approx 13.18977$, where the bound equals $\frac{256}{27}\cdot\frac{1}{2\ln 2}\cdot\frac{1}{64e} = \frac{2}{27 e \ln 2} \approx 0.03931391 < 0.03935$, and $3 + 31 \times 0.03935 = 4.21985 < 4.22$.

- **Sample space construction (line 61): CORRECT**
  - *Method:* Checked by proof and by own program (verifying irreducibility of all polynomials in `programs/verify.py`, independent irreducible polynomial search, exact 5-wise independence across all $\binom{n}{5}$ subsets for $n \in \{5,6,7,8,12,15\}$, and linear independence of all $\le 5$-subsets of $(1, a_v, a_v^3)$ in $\mathbb{F}_{32}^\times$).
  - *Reason:* Choosing $2^m$ minimal with $2^m > n$ gives $n \le 2^m - 1$ distinct non-zero elements in $\mathbb{F}_{2^m}$ and $2^m \le 2n$, so the sample space has $2\cdot 4^m \le 8n^2$ splits. Over $\mathbb{F}_2$, an odd sum of vectors $(1, a_v, a_v^3)$ has first coordinate $1$; two distinct $a_v, a_w$ have $a_v + a_w \neq 0$; four distinct $a,b,a',b'$ summing to $0$ with $a^3+b^3+a'^3+b'^3=0$ satisfy $\sigma = a+b = a'+b' \neq 0$ and $\sigma(\sigma^2+ab) = a^3+b^3 = a'^3+b'^3 = \sigma(\sigma^2+a'b')$, so $ab = a'b'$, making $\{a,b\}$ and $\{a',b'\}$ the root set of the same quadratic $T^2+\sigma T + ab$ over $\mathbb{F}_{2^m}$, contradiction. Linear independence of any $\le 5$ rows over $\mathbb{F}_2$ implies surjectivity of the evaluation map and hence uniform 5-wise independence (and full $n$-wise independence when $n < 5$, and in fact for $n \le 7$). Note that finding an irreducible degree-$m$ polynomial over $\mathbb{F}_2$ deterministically takes $\mathrm{poly}(n)$ time by brute force because $2^m \le 2n$.

- **Algorithm and polynomial runtime (lines 63–65): CORRECT**
  - *Method:* Checked by proof.
  - *Reason:* Checking isolated vertices, constructing $\mathbb{F}_{2^m}$ ($2^m \le 2n$), enumerating $\le 8n^2$ splits, running BFS repair ($O(n^2)$ per split, with a deterministic tie-breaking rule for roots), and computing exact integer products $\prod_v u_v$ (each $2 \le u_v < n^2$, so the product has $O(n\log n)$ bits) all run in deterministic polynomial time in $n$.

- **Theorem 1 and proof (lines 23, 67–82): CORRECT**
  - *Method:* Checked by proof and by own program (verifying all numerical constants to 50 decimal digits and checking the per-vertex inequality $\log_2(u^*_v/u_v) \le \log_2(d_v/f_v) + e_v$ for every vertex, every split in $F$, and every graph for $2 \le n \le 7$).
  - *Reason:* The isolated-vertex case is exact (line 21, line 63). Without isolated vertices, an optimal partition is feasible. If $q=0$, all vertices are tied, so the grand coalition is the unique feasible partition and the algorithm is exact; this covers all $n \le 3$ ($K_2, P_3, K_3$). If $q > 0$, under $F = \{\mu \ge q/32\}$ every side has size $\le n-\mu$, giving $u_v \ge h f_v - n + \mu + 1 = h(f_v-1) + \mu + 2$ and $u^*_v \le h d_v$. All four exhaustive cases for $(f_v, v \in T, d_v)$ hold:
    - $f_v \ge 2$: $u_v \ge h(f_v-1) \ge h f_v/2$, so $u^*_v/u_v \le 2 d_v/f_v$, and $e_v \ge 1$ in all three branches ($\log_2(n+1) \ge \log_2 3 > 1$ and $n/q > 1$).
    - $f_v=1, v \in T, d_v=1$: the optimal coalition of $v$ contains $T$, so $u^*_v \le h-s+1 = q+2$ and $u_v \ge q/32+2$, ratio $\le 32 = 2^5$.
    - $f_v=1, v \in T, d_v \ge 2$: $u_v \ge 2$, so $u^*_v/u_v \le d_v(n+1)/2 < (d_v/f_v)(n+1)$.
    - $f_v=1, v \notin T$: $u^*_v/u_v \le 32 d_v (n+1)/(q+64) \le 32 d_v (n/q)$, valid since $q(n+1) = qn+q \le qn+64n = n(q+64)$ as $q < n$.
    By Lemma 3 at most $3$ vertices lie in the second branch of $e_v$, and $q$ vertices lie in the third, giving $\sum_v e_v \le 5n + 3\log_2(n+1) + q\log_2(n/q)$. Maximizing $-t\log_2 t$ on $(0,1)$ at $t=1/e$ gives $q\log_2(n/q) \le n(\log_2 e)/e \approx 0.530738\,n < 0.531\,n$. Combining with Lemmas 4 and 5 yields $\frac{1}{n}\mathbb{E}[\sum_v \log_2(u^*_v/u_v) \mid F] < 4.22 + 5 + 0.531 + \frac{3\log_2(n+1)}{n} = 9.751 + \frac{3\log_2(n+1)}{n} < 9.76 + \frac{3\log_2(n+1)}{n}$. Since $P(F) \ge 1/31 > 0$, some split in the sample space achieves at most this average, giving ratio $< 2^{9.76}(n+1)^{3/n}$. For $n \ge 4$, $(n+1)^{3/n}$ strictly decreases (since $\frac{d}{dx}\frac{\ln(x+1)}{x} = \frac{x/(x+1)-\ln(x+1)}{x^2} < 0$ for $x \ge 1$), $(n+1)^{3/n} \le 5^{3/4} \approx 3.34370 < 3.35$, $2^{9.76} \approx 867.0672 < 868 < 870$, and $2^{9.76}\cdot 5^{3/4} \approx 2899.21 < 3000$ (also $868 \times 3.35 = 2907.8 < 3000$), with limit $2^{9.76} < 870$ as $n \to \infty$.

- **Remark on constants and directed games (line 84): CORRECT**
  - *Method:* Checked by proof.
  - *Reason:* In a directed graph where $v \to w$ and $w \to z$ (with no reverse edge $w \to v$) and $x_v = x_w = 0, x_z = 1$, $v$ is happy while her friend $w$ is unhappy and can move to side $1$, falsifying Lemma 2 in its stated form.

- **Numerical claims in Abstract and Section 7 (lines 11, 92–101): CORRECT**
  - *Method:* Checked by own program and by rerunning `run_checks.sh` (`programs/verify.py`).
  - *Reason:*
    - Number of non-isomorphic graphs without isolated vertices for $n=2,\dots,7$: $1+2+7+23+122+888 = 1043$ (matching $g(n)-g(n-1)$).
    - Worst ratio of the algorithm on all graphs with $n \le 7$: $1.0000$ for $n \le 5$ (and exact on graphs with isolated vertices), $(3/2)^{2/3} \approx 1.310371 < 1.32$ for $n=6$ (achieved by $3K_2$, which rounds up to $1.32$), and $1.211998$ for $n=7$.
    - Minimum separation probability of untied pairs: $0.125 = 1/8$ (attained for $n=4,5,6,7$).
    - Minimum $\mathbb{E}\mu / q$: $0.125$ (at $n=4$), then $0.15625, 0.171875, 0.20625$ for $n=5,6,7$, all $\ge 1/16$.
    - All 32 larger tests (8 families $\times$ $n \in \{20,60,180,540\}$): all generated graphs have no isolated vertices; the upper bound `ub(n, adj)` is mathematically valid for every graph without isolated vertices (each leaf and its hub must share a coalition with all leaves attached to that hub, and every non-leaf shares a coalition with its attached leaves, lower-bounding coalition size by $c$); the largest unrounded quotient across all 32 tests is $1.987565 < 2$ (for $K_{2,538}$).

- **Program `programs/verify.py` and `run_checks.sh` (lines 94–101): CORRECT**
  - *Method:* Checked by code inspection, rerunning `sh run_checks.sh` (reproduced `output/verify.txt` identically and printed `ALL OK`), and independent reimplementation in `scratch/referee_check.py`.
  - *Reason:* Implements graph isomorphism orbits, exact set-partition optimum, BCH 5-wise independent sample space with verified irreducible polynomials over $\mathbb{F}_2$, and the 32 larger family benchmarks faithfully. One minor omission in the assertions (not affecting correctness of any mathematical claim): line 55 asserts $f_v \ge \max(1, b_v)$ from Lemma 2 but discards `hap` rather than explicitly asserting that happy vertices do not change sides (which is enforced directly by `dist[v]=0` in `repair`, asserted in `programs/check.py`, and verified in our independent script). Also, for $n \le 7$, the BCH space is full $n$-wise uniform, so the $n \le 7$ results are independent of vertex numbering and root selection; the genuine non-full 5-wise test is $n=12$.

- **Program `programs/check.py` (imported by `programs/verify.py`): CORRECT**
  - *Method:* Checked by code inspection and by rerunning `python3 programs/check.py`.
  - *Reason:* `repair` faithfully implements Section 2 (BFS from all happy vertices, then BFS from the smallest-index vertex of each remaining unvisited component, flipping odd-distance vertices). Its `__main__` block verifies both parts of Lemma 2 on 20,000 random graphs ($2 \le n \le 39$) and compares repaired splits against exact optima on small random graphs.

---

### What I did not check

- The external papers `[PS]` (arXiv:2605.19030v1) and `[AMR-2026-181]`, including whether the model definition or quoted bounds match those texts verbatim.
- The earlier review `[ANS-1035]` and the draft revision history reported in Section 8 (lines 5, 103–105).
- The literature search statements in Section 6 (line 90).
- Exhaustive exact optima for graphs with $n \ge 8$ vertices (exact optima were verified exhaustively only for $2 \le n \le 7$; larger tests for $n \in \{10,12,15,16,20\}$ tested Lemmas 2 and 5 over the BCH space, and $n \in \{20,60,180,540\}$ compared against the proved upper bound).
