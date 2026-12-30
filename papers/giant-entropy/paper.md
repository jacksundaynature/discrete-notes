# The maximal entropy random walk on the Erdős–Rényi giant has no local limit

2026-12-27 (version 1)

> **Status.** AMR-2026-389, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is analytic. Exact finite tests and numerical Fourier comparisons supplement it. Nothing in Lean. A separate OpenAI Codex session ([ANS-3193](../../reviews/ANS-3193-codex-review-AMR-2026-389.md)), the same kind of system as the author, reviewed an earlier draft and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work and reviewed the revisions. The referee flagged an ambiguity between the ratio of Poisson masses and the growth of the selected graph sizes. The overlap reviewer verified the revised growth bound, path and phase estimates and coupling argument and reproduced the corrected finite counts and numerical rows. The publication edits received no further referee review. Hiesmayr and McKenzie [2, Theorems 1.2–1.4] analyze localization near high-degree vertices. Van den Esker, van der Hofstad and Hooghiemstra [3] study integer-scale distance fluctuations. No human has checked anything. There is no formal proof or claim of novelty.

## Abstract

**Proved.** For each fixed $`c>1`$ the answer to Question 4 of Abert, Arras and Kim is **no**. Along two deterministic subsequences a bounded continuous function of the marked radius-one ball, averaged over the giant, converges in probability to different constants. Almost sure convergence fails under every coupling, and even the averaged rooted laws fail to converge. For $`c=100`$ a test at degree two suffices.

We choose sizes at which several vertices share the maximum degree with high probability. Their second neighborhoods single out one vertex. From a uniform vertex of the giant the walk approximately takes the first step of a uniform shortest path to the selected center. The integer spacing of the distance layers leaves a detectable oscillation in how often shortest paths divide equally among neighbors.

## 1. Question and conventions

Abert, Arras and Kim [1, §1, printed p. 12] ask

> **Question 4.** For $`c>1`$ let $`G_n`$ be the giant component of the Erdos-Renyi graph $`G(n,c/n)`$. Does $`\mathrm{MERW}(G_n)`$ Benjamini-Schramm converge a.s.?

Use independent edges of probability $`p=c/n`$, and take a largest component with any fixed tie rule. As in the finite Doob transform in [1, §1], if $`f`$ is a positive adjacency Perron vector of this component with eigenvalue $`\lambda`$, the mark from $`x`$ to a neighbor $`y`$ is

```math
 P(x,y)=f(y)/(\lambda f(x)).
```

We use a uniform vertex of the component and the local topology with the underlying balls fixed up to rooted isomorphism and both directed marks varying continuously, including zero in a limit. This extends the bounded-degree rooted setting of [1, §2] to the locally finite setting indicated before Question 4. The test below uses only outgoing marks. The identity $`P(x,y)P(y,x)=\lambda^{-2}`$ does not specify the division of probability between several forward edges. Exceptional graphs with a singleton largest component may be assigned an arbitrary rooted law.

Fix a phase $`a>0`$. For each integer $`k`$ sufficiently large put $`\pi_k=e^{-c}c^k/k!`$ and $`b_k=(\log k)/\pi_k`$. Choose the least integer $`L=L_k\ge1`$ with $`kc^{L-1}/a\ge b_k`$ and set $`n=n_k=\lceil kc^{L-1}/a\rceil`$. By Stirling's formula $`\log b_k\sim k\log k`$, so eventually $`L>1`$. Minimality and rounding give

```math
 b_k\le kc^{L-1}/a<cb_k,\qquad b_k\le n_k<cb_k+1.
```

In particular $`n\pi_k\asymp\log k`$, $`\log n\sim k\log k`$ and, writing $`t_r=kc^{r-1}/n`$, we have $`t_L\to a`$ since rounding adds less than one. The sizes eventually increase strictly because

```math
 \frac{n_{k+1}}{n_k}\ge\frac{b_{k+1}}{cb_k+1}
 =\frac{k+1}{c^2}\frac{\log(k+1)}{\log k}
   \frac{cb_k}{cb_k+1}\longrightarrow\infty.
```

All high-probability estimates below refer to these sizes. For a specified vertex conditioned to have degree $`k`$, its neighbors are a uniform subset and the rest of the graph has independent edges. A conditional failure probability $`o(1/\log k)`$ suffices to exclude failure at *any* such vertex by the first moment. We use this rule without conditioning on which vertex wins the spectral comparison.

## 2. Selecting the vertex

**Lemma 1.** With high probability the full adjacency matrix $`A`$ has norm $`\lambda`$ and there is a vertex $`h`$ of degree $`k`$ with

```math
 \sqrt k\le\lambda\le2\sqrt k,\qquad
 \|A_{V\setminus\{h\}}\|\le\lambda-k^{-2}.
```

Here subscripts indicate principal restrictions. We prove the gap since even a small error in a localized eigenvector can be large relative to its value at a typical vertex.

**Proof.** For degrees up to $`2k`$ the binomial point masses with $`n-O(1)`$ trials are $`(1+O_c(k^2/n))\pi_j`$ by the product formula. Above $`k`$ successive binomial masses have ratio $`O_c(1/k)`$. Thus the maximum is at most $`k`$ with high probability. The degree-$`k`$ count has mean of order $`\log k`$ and variance at most its mean plus $`o(1)`$. Indeed the covariance for a pair is $`p(1-p)(b_{k-1}-b_k)^2`$ by conditioning on their edge, where $`b_j`$ are the masses with $`n-2`$ trials. Hence there is at least one candidate with high probability.

Put $`H=\{v:\deg v\ge0.9k\}`$ and $`b=\lfloor\delta\log n\rfloor`$ for a sufficiently small constant $`\delta>0`$. With high probability the centers in $`H`$ have pairwise distances greater than $`b`$ and their radius-$`b`$ balls are trees. Indeed after forcing a bounded number of incident edges the degree tail is at most $`n^{-0.9+o(1)}`$ by the binomial bound $`(\mathrm e\mu/u)^u`$ at threshold $`u`$ above the mean $`\mu`$. Count simple paths of length at most $`b`$ between centers, conditioning also on their possible mutual edge to separate the remaining degree tests. The expectation is at most $`n^{1-1.8+o(1)}\sum_{i=1}^b c^i`$. A non-tree ball supplies a path from the center to a cycle with total length at most $`3b+1`$ by a breadth-first tree and one extra edge. This witness has equally many edges and vertices and forces at most three center edges. Its expected count summed over shapes is at most $`O((b+1)^2)c^{3b+1}n^{-0.9+o(1)}`$. Both bounds vanish for small $`\delta`$.

We need $`\|B\|\le0.97\sqrt k`$ for $`B=A_{V\setminus H}`$. For a large fixed integer $`D`$ the union bound for some $`s`$ vertices spanning at least $`Ds`$ edges is

```math
 \left[\mathrm e(\mathrm ec/(2D))^D(s/n)^{D-1}\right]^s.
```

Choose the constant factor below $`1/2`$ and sum separately below and above $`\sqrt n`$. Removing successively a vertex of degree at most $`2D`$ orients the graph with outdegree at most $`2D`$ with high probability. Thus any subgraph of maximum degree $`d`$ has norm at most $`2\sqrt{2Dd}`$ by the row and column sums of the oriented matrix.

With high probability fewer than $`q=\lceil k^{1/3}\rceil`$ other vertices of degree at least $`k^{4/5}`$ are within distance two of each vertex. Otherwise the union of paths to $`q`$ witnesses is connected with at most $`2q+1`$ vertices. Counting identifications of the path positions, embeddings and required edges costs at most $`n\exp(O_c(q\log q))`$ since each new vertex costs at least one edge. Each endpoint independently needs at least $`k^{4/5}-2q-1`$ edges outside this set, giving a total factor $`\exp(-\Omega(qk^{4/5}\log k))`$. Also no pair has three common neighbors with high probability by $`O(n^5p^6)`$. Split $`B`$ at this degree threshold in the original graph. The low and high diagonal blocks have norms $`O_c(k^{2/5})`$ and at most $`q`$. The cross block $`C`$ with high vertices as rows satisfies $`\|CC^T\|\le0.9k+2q`$ by row sums. Adding the diagonal block norm to $`\|C\|`$ proves the bound.

Let $`d_i`$ be the degree and $`N_j(i)`$ the size of sphere $`j`$ at $`i\in H`$. Write $`l_v=\deg v-1`$ for its neighbors. With high probability simultaneously

```math
\begin{aligned}
 N_2(i)&\le k\log k,\quad N_3(i)\le k\log^2 k,\\
 N_2(i)&=cd_i+O(k^{3/4}),\quad
 \max_{v\sim i}l_v\le\log^4 k\qquad(d_i\ge k-\log^2 k).
\end{aligned}
```

Indeed outgoing fresh edge counts from the first two layers are successively dominated by binomials with $`kn`$ and $`\lceil k\log k\rceil n`$ trials on the preceding size bounds. The stated upper tails are $`o(1/n)`$ since $`\log n\sim k\log k`$. There are in expectation at most $`\exp(O(\log^3 k))`$ candidates for the second line by mass ratios. Given the neighbor set, its outgoing edge count to fresh vertices is binomial with mean $`cd_i+o(1)`$ and equals $`N_2(i)`$ on the tree event. The binomial deviation bound costs $`\exp(-\Omega(\sqrt k))`$ and the neighbor cutoff costs at most $`k\exp(-\Omega(\log^4 k\log\log k))`$.

For two specified vertices expose just their incident stars. If both have degree $`k`$, are nonadjacent and have disjoint neighbor sets, the counts from each neighbor set to the exterior of their union and the centers are independent binomials with $`k(n-2k-2)`$ trials. On the good events these are the two second-sphere sizes, since a cross edge between the neighbor sets would give distance three. The maximum point mass is $`O_c(k^{-1/2})`$ by Stirling's formula. Before imposing the good events the expected number of such candidate pairs is $`O(\log^2 k)`$ by the covariance calculation. Thus the probability of a pair on the good events with difference at most $`k^{1/4}`$ is $`O_c(k^{-1/4}\log^2 k)=o(1)`$.

Select $`h`$ maximizing $`N_2`$ among degree-$`k`$ vertices. Let the matrix $`E`$ have neighbor columns $`e_i={\bf1}_{N(i)}`$ for all $`i\in H`$ on the complement of $`H`$. Its columns are disjointly supported, so $`\|E\|\le\sqrt k`$. For $`z\ge\sqrt k-k^{-2}`$ the Schur complement of $`zI-A`$ on $`H`$, multiplied by $`z`$, is

```math
 z^2I-D(z),\qquad D(z)=E^T(I-B/z)^{-1}E .
```

For $`R=\lceil\log^2 k\rceil`$ the terms of orders below $`R`$ in the inverse series for $`D(z)`$ give diagonal matrices by separation. The off-diagonal part has operator norm at most $`O(k\,0.98^R)`$ since removing the diagonal at most doubles the tail norm. The local trees give zero first and third moments against $`e_i`$, second moment $`N_2(i)`$ and fourth moment $`\sum_{v\sim i} l_v^2+N_3(i)`$ by counting two-step endpoints from the neighbor set. Bounding all higher moments by the fourth times powers of $`\|B\|`$ gives

```math
 D_{ii}(z)=d_i+N_2(i)/z^2+
 O\left(k^{-2}\left(\sum_{v\sim i}l_v^2+N_3(i)\right)\right).
```

This is $`d_i+O(\log k)`$ since $`\sum l_v^2\le kN_2(i)`$. In the upper degree band the remainder is $`O(\log^5 k/k)`$. The star subgraph gives $`\lambda\ge\sqrt k`$, and positive semidefiniteness and singularity at $`\lambda`$ give $`\lambda^2=\lambda_{\max}(D(\lambda))=k+O(\log k)`$. Throughout $`[\sqrt k-k^{-2},2\sqrt k]`$ the winning diagonal exceeds every other by at least $`k^{-3/4}/8`$ for large $`k`$. Equal degrees use the second-sphere spacing, smaller degrees in the band have correction differing by $`o(1)`$ from the winner's, and lower degrees lose at least $`\log^2 k-O(\log k)`$.

Lowering $`z`$ from $`\lambda`$ by $`k^{-2}`$ changes $`z^2`$ and $`D_{hh}`$ by $`O(k^{-3/2})`$ since the derivative of the resolvent has norm $`O(k^{-1/2})`$. At the lowered value the Schur complement with row and column $`h`$ removed is positive definite by $`\lambda^2\ge D_{hh}(\lambda)`$ and the off-diagonal bound. This proves Lemma 1 by symmetry and nonnegativity. ∎

## 3. Distance layers with multiplicities

Let $`Z_i`$ count generation $`i`$ and let $`W`$ be the limit of $`Z_i/c^i`$ for a Poisson-$`c`$ branching process from one particle. This mean-one martingale has expected squared increments $`c^{-i-1}`$ from generation $`i`$ to $`i+1`$, by conditional variance. It converges almost surely and in mean square, with $`\mathbb E W^2=B_*=c/(c-1)`$. Write $`\phi(x)=\mathbb E e^{-xW}`$ and $`F(y)=\exp(c(y-1))`$. The branching property gives $`\phi(cx)=F(\phi(x))`$. Thus $`\mathbb P(W=0)`$ is the smaller fixed point of $`F`$ in $`[0,1]`$ by convexity and $`\mathbb EW=1`$. Iteration from zero gives the extinction probability, so survival has probability $`\rho=1-\phi(\infty)>0`$.

From any degree-$`k`$ center use breadth-first layers. Let $`U_r`$ be the fraction of all vertices at distance greater than $`r`$ (including infinity), and $`S_{r,m}`$ the fraction at distance $`r`$ with exactly $`m`$ shortest paths to the center. Put $`S_r=\sum_{m\ge1}S_{r,m}`$.

**Lemma 2.** For each fixed integer $`j`$, at $`r=L+j`$ the following limits hold in probability, uniformly over the candidates, with $`t=ac^j`$

```math
 U_r\to u(t)=\phi(B_*t),\qquad
 S_{r,m}\to s_m(t)=\mathbb E\left[e^{-B_*tW}(tW)^m/m!\right]
 \quad(m\ge1),
```

with convergence of the vector in $`\ell^1`$. The component of every candidate is the giant with high probability and has size $`(\rho+o_{\mathbb P}(1))n`$.

**Proof.** Condition on degree $`k`$ at a specified center. At layer $`r`$ the edges from this layer to unseen vertices are fresh. Call the neighbors in this layer parents of the newly reached vertex. The new vertex sums their shortest-path counts. For $`0\le z\le1`$ set

```math
 G_r(z)=U_r+\sum_{m\ge1}S_{r,m}z^m,\qquad
 D_r=U_r/F(G_r(1)).
```

In particular $`G_{r+1}(1)=U_r`$. With $`\mathcal F_r`$ the exploration so far, independence gives

```math
 \mathbb E[G_{r+1}(z)\mid\mathcal F_r]
 =U_r\prod_{m\ge1}(1+p(z^m-1))^{nS_{r,m}}
 = D_r F(G_r(z))+O_c(S_r/n).
```

The error follows by expanding the logarithm. The conditional variance is at most $`cS_r/n`$ since a tested contribution differs from one only upon finding a parent and the trials for different vertices are independent. Also $`\mathbb E S_r\le t_r`$ by the union bound for a parent, starting at $`S_1=k/n`$.

Write $`\eta_{r+1}(z)=G_{r+1}(z)-D_r F(G_r(z))`$. For fixed $`z`$ and $`N=L+j`$,

```math
 \mathbb E\sum_{r=1}^{N-1}\frac{|\eta_{r+1}(z)|}{t_{r+1}}
 \le C_c\sum_{r=1}^{N-1}\left((kc^{r-1})^{-1/2}+1/n\right)
 =O_c(k^{-1/2}).
```

The same holds at zero. Since $`D_{r+1}-D_r=\eta_{r+1}(0)/F(U_r)`$ and $`F(U_r)\ge e^{-c}`$, summing the geometric weights yields

```math
 \sum_{r<N}\frac{|D_r-D_1|}{t_{r+1}}
 \le C_c\sum_{r<N}\frac{|\eta_{r+1}(0)|}{t_{r+1}}.
```

Here $`D_1=(1-(k+1)/n)e^{c/n}<1`$ for large $`k`$. The map $`y\mapsto D_1F(y)`$ is $`c`$-Lipschitz on $`[0,1]`$. It follows by iteration, dividing errors by $`t_{r+1}=ct_r`$, that at time $`N`$ replacing the process by this deterministic iteration from $`G_1(z)`$ costs expected absolute error $`O_{a,c,j}(k^{-1/2})`$. For any fixed tolerance, Markov’s inequality makes the failure probability $`O_{a,c,j}(k^{-1/2})`$ with a constant depending also on the tolerance. This suffices for the candidate union bound.

For clarity we evaluate the iteration including its small initial drift. Put $`\delta_0=-\log D_1/(c-1)=t_1/(c-1)+O_c(n^{-1}+t_1^2)`$ and $`y_r=\phi((B_*-z)t_r)`$. Then $`F(y_r)=y_{r+1}`$ and

```math
 D_1F(y_r+\delta_0)=e^{\delta_0}y_{r+1}
 =y_{r+1}+\delta_0+O_c(\delta_0 t_{r+1}+\delta_0^2).
```

By the second moment of the branching limit, $`y_1+\delta_0=1-(1-z)t_1+O_c(n^{-1}+t_1^2)`$ and $`G_1(z)=1-1/n-(1-z)t_1`$. The comparison curve is at most $`1+\delta_0`$, so each amplification is bounded by $`ce^{\delta_0}`$. As $`N=O(\log n)`$, the accumulated error divided by $`t_N`$ is

```math
 O_c\left(e^{N\delta_0}\left(1/k+t_1+N\delta_0+\delta_0^2/t_1\right)\right)=o(1).
```

Since $`t_N\to ac^j`$ and $`\delta_0\to0`$, this gives the desired generating function $`\phi((B_*-z)t)`$ including at zero and one. The coefficients follow by expanding the exponential under the expectation. Convergence on a countable dense set including the endpoints suffices. Along any subsequence extract a further one with simultaneous almost sure convergence there of the maximum errors. Any offending choice of centers has a coefficientwise convergent subsubsequence by compactness. The tail for $`z<1`$ beyond index $`m`$ is at most $`z^{m+1}`$, so uniqueness of power series identifies all coefficients. Convergence at one gives convergence of total masses, hence convergence in $`\ell^1`$. This proves the uniform assertion.

Writing $`S(t)=\sum_{m\ge1}s_m(t)`$, we obtain

```math
 S(t)=\phi(t/(c-1))-\phi(B_*t),\qquad
 \sum_{j\in\mathbb Z}S(ac^j)=\rho,\qquad
 u(t)=\exp(-c(1-u(t)-S(t))).
```

The sum telescopes. Thus for arbitrarily small fixed error the layers $`[L-M,L+M]`$ contain at least $`(\rho-\text{error})n`$ vertices with high probability for sufficiently large fixed $`M`$.

For the matching upper bound, the fraction of vertices in components of size at least a fixed $`K`$ converges in probability to the probability of total branching progeny at least $`K`$. Stop a search immediately at $`K`$ discoveries or exhaustion. Fresh binomial counts capped at the remaining capacity converge to the corresponding capped Poisson counts since at most $`K`$ vertices are removed. For a second uniform root the chance of starting inside the first search or reaching it before stopping is at most $`(K+cK^2)/n`$ by testing at most $`K^2`$ possible cross edges, some already known absent. Edges internal to the remaining graph are fresh. This gives vanishing variance. Letting $`K`$ increase gives $`\rho`$ by survival. Taking errors below $`\rho/4`$ proves uniqueness of the largest component containing each center and the size assertion. In particular the fraction of the giant outside the window vanishes in the iterated limit, first $`k\to\infty`$ then $`M\to\infty`$. ∎

## 4. Relative accuracy of the first step

**Lemma 3.** On the giant, let $`Q_x`$ be the first-step law of a uniform shortest path from $`x`$ to $`h`$ for $`x\ne h`$. Assign any row at $`h`$. Then

```math
 n^{-1}\sum_{x\in G_n}\|P_x-Q_x\|_{\rm TV}\ \longrightarrow\ 0
 \quad\text{in probability}.
```

**Proof.** Work on the events of §2–3 where $`h`$ is in the giant and Lemma 1 holds. Normalize $`f(h)=1`$ and extend by zero. For vertex sets $`T`$ avoiding $`h`$ put $`g_T(v)=[(I-A_T/\lambda)^{-1}]_{vv}`$. For each simple path $`\gamma=(v_0=x,\ldots,v_\ell=h)`$ put

```math
 T_i=V\setminus\{h,v_0,\ldots,v_{i-1}\},\qquad
 w(\gamma)=\lambda^{-\ell}\prod_{i<\ell}g_{T_i}(v_i).
```

The boundary equation with value one at $`h`$ sums walks stopped on first hitting $`h`$ with weight $`\lambda^{-\text{length}}`$ by the convergent inverse series. Split a walk at its last visit to $`x`$. The prefix is any closed walk at $`x`$ avoiding $`h`$, with sum $`g_{T_0}(x)`$. After the next step repeat with $`x`$ deleted. This gives $`f(x)=\sum_{\gamma} w(\gamma)`$. The total weight starting with neighbor $`y`$ is $`f(y)/\lambda`$, also for $`y=h`$. Dividing by $`f(x)`$ gives $`P(x,y)`$. Under the normalized walk weights the first deleted prefix is empty with probability $`1/g_{T_0}(x)`$ by factorization. Thus grouping the path weights by first step changes the law by at most $`1-1/g_{T_0}(x)`$ in total variation.

We compare paths at a uniform vertex $`x`$ of the full graph. For a specified degree-$`k`$ center the expected count to it of simple paths of length $`\ell\ge1`$ is at most $`kc^{\ell-1}/(n-1)`$ by choosing the last neighbor and ordering distinct intermediate vertices. All estimates using this count impose the simultaneous spectral and geometric events only as indicators. In the path estimates the center plays the role of $`h`$ when selected, and we charge failures over all candidates.

**Long paths.** For every $`T`$ above, $`1\le g_T(v)\le2k^{5/2}`$ by Lemma 1. If the distance from $`v`$ to $`H`$ exceeds $`R`$ then

```math
 g_T(v)\le 1+C\deg(v)/k+k^{-10}.
```

Indeed closed walks through order $`2R`$ stay outside $`H`$. The terms there starting at order two are bounded by $`\deg(v)/(\lambda^2(1-\|B\|/\lambda))`$ using the second moment. The full tail from order $`2R`$ is at most $`2k^{5/2}\|(A_T/\lambda)^R{\bf1}_v\|_2^2\le2k^{5/2}(0.97)^{2R}`$ since the first $`R`$ steps avoid $`H`$. Here $`{\bf1}_v`$ is the coordinate vector.

Partition a simple path into pieces of length at most $`\lfloor b/4\rfloor`$. Within a piece all vertices at distance at most $`R`$ from $`H`$ must be near the same center by separation. The intervening subpath lies in its tree ball of radius $`b`$ and has length at most $`2R`$ by uniqueness there. Thus

```math
 \log\prod_{i<\ell}g_{T_i}(v_i)
 \le C\log^3 k(1+\ell/\log n)+
 Ck^{-1}\sum_{i<\ell}\deg(v_i)+\ell k^{-10}.
```

Condition on the prescribed path edges and the degree of its center. Path edges and possible incidences to the center cost at most $`3\ell`$ incidences, with at most $`n\ell`$ other independent trials contributing at most two each. Hence

```math
 \mathbb E\left[\exp\left(\frac Ck\sum_{i<\ell}\deg(v_i)\right)
 \mathrel{\Big|}\text{path present, center degree } k\right]
 \le e^{3C\ell/k}(1+p(e^{2C/k}-1))^{n\ell}\le e^{C'\ell/k}.
```

Fix a window half-width $`M`$ and put $`J=\lfloor k^{1/5}\rfloor`$. On the good event, the expected sum of weights at lengths above $`L+J`$ times $`\lambda^{L+M}`$ for the selected center, counting zero on failure, is bounded by

```math
 C_a\log k\sum_{j>J}c^j k^{-(j-M)/2}
 \exp\left(C\log^3 k(1+(L+j)/\log n)+C'(L+j)/k+(L+j)k^{-10}\right).
```

For $`\ell=L+j`$ the path count per candidate is at most $`t_Lc^j n/(n-1)`$ in expectation. Sum over candidates using their expected number $`O(\log k)`$ and use $`\lambda^{M-j}\le k^{(M-j)/2}`$ for $`j>J>M`$. The first term vanishes since $`J\log k`$ dominates $`\log^3 k+L/k`$ and the ratio is eventually at most $`2c/\sqrt k`$. One shortest path at distance at most $`L+M`$ already weighs at least $`\lambda^{-L-M}`$.

**Short paths.** For a prescribed path of length at most $`L+J`$ remove the center and view the other $`\ell`$ vertices as a forced line. All non-line edges in this remaining graph are independent before further tests. With failure probability at most

```math
 O_c(\mathrm{poly}(k)/n)+\exp(-\Omega_c(k^{1/3}\log k))
```

its radius-12 neighborhood is a tree and all degrees through that radius in the remaining graph are at most $`k^{1/3}`$. To see this, search from the line, stopping at the first collision or degree violation. There are only polynomially many vertices and pair tests between discovered vertices before stopping since the radius is fixed and $`\ell=O(k\log k)`$. An unforced edge to an already discovered vertex has conditional probability at most $`p`$. Before such a collision a tested degree is dominated by two plus a fresh binomial with $`n`$ trials. Include tests for edges within the boundary.

Write $`a_i=\deg_{T_i}(v_i)`$. Without chords $`\sum a_i`$ counts the $`\ell-1`$ line edges once and all edges from the line to its exterior excluding the center. The latter unfiltered count is binomial with $`\ell(n-1-\ell)`$ trials. Thus except with additional probability $`\exp(-\Omega_c(k^{1/2}/\log k))`$,

```math
 \sum a_i=(1+c)\ell+O(k^{3/4}).
```

All these exceptions vanish after multiplication by the expected path count summed to $`L+J`$ and over candidates, $`O_{a,c}(c^J\log k)`$.

In $`T_i`$ the radius-12 tree ball has norm at most $`2k^{1/6}`$ by orienting toward the root. Its walks determine the diagonal moments through order 24. The first and third vanish and the fourth is at most $`a_i^2+a_i k^{1/3}`$. Bound orders four through 23 by a geometric series from the fourth moment with ratio $`2k^{1/6}/\lambda`$. The tail from order 24 is bounded as before by $`2k^{5/2}(4k^{-2/3})^{12}`$ using the first twelve steps. Taking logs therefore gives

```math
 \log g_{T_i}(v_i)=a_i/\lambda^2+
 O((a_i^2+a_i k^{1/3})/k^2+k^{-5}).
```

Since $`\ell=O(k\log k)`$ and $`a_i\le k^{1/3}`$, the accumulated remainder is $`o(1)`$. Uniformly on the surviving paths the product is $`\exp((1+c)\ell/\lambda^2+o(1))`$ and the initial factor is $`1+o(1)`$.

Now at distance $`r\in[L-M,L+M]`$ all shortest paths have weights agreeing up to relative $`o(1)`$. For any extra $`j\ge1`$ with $`r+j\le L+J`$ the ratio per path to one shortest path is at most $`(1+o(1))k^{-j/2}`$ since $`(J+M)/k=o(1)`$. The expected counts weighted by this bound, summed over the possible $`r`$ and candidates, cost $`O_{a,c,M}(\log k\sum_{j\ge1}(c/\sqrt k)^j)=o(1)`$. Together the two length ranges and the initial-prefix estimate give vanishing error in probability at the uniform vertex within the window, treating error outside it as zero. Boundedness gives vanishing expectation. Markov's inequality for the empirical average and Lemma 2's window tail prove the claim. ∎

## 5. Detecting the phase

**Theorem.** For every $`c>1`$ there are a fixed integer $`d\ge2`$ and $`\epsilon>0`$ such that the averages over vertices of the giant of

```math
 T_{d,\epsilon}(x)={\bf1}_{\{\deg x=d\}}
 \left(1-\epsilon^{-1}\max_{y\sim x}|P(x,y)-1/d|\right)_+
```

have two distinct subsequential limits in probability, each constant. Set the test to zero off degree $`d`$. At $`c=100`$ one can take $`d=2`$ and phases $`1,1/10`$.

**Proof.** First use $`Q`$. At distance $`r+1`$ the parents of a vertex are its neighbors in layer $`r`$. The row gives each parent mass proportional to its path count. For degree $`d`$ it is uniform on all neighbors exactly if there are $`d`$ parents with identical counts and no additional neighbors. Given $`\mathcal F_r`$ the expected number of such vertices divided by $`n`$ is

```math
 U_r\sum_{m:nS_{r,m}\ge d}
 {nS_{r,m}\choose d}p^d(1-p)^{nS_r-d+nU_r-1}.
```

Take this as zero for an empty unseen set. Edges to older layers are absent by exploration. The last $`nU_r-1`$ exclusions test edges within the unseen set. Indicators for two distinct tested vertices share only their mutual edge, so their conditional covariance is bounded in absolute value by $`p`$ by conditioning on its presence. Conditional variance for the fraction is $`O_c(1/n)`$. For fixed layers relative to $`L`$ this allows simultaneous concentration at all candidates. At $`t=ac^j`$ the resulting prefactor simplifies to $`u(t)e^{-c(S(t)+u(t))}=e^{-c}`$ by Lemma 2.

More generally the degree-$`d`$ sorted rows have limiting finite measures at each phase, normalized per vertex of the giant. Indeed at each fixed layer offset a tested unseen vertex has independent binomial counts of neighbors of the various parent types and of other unseen neighbors. For finitely many types these converge conditionally in probability to the product Poisson law with means $`cs_m(t)`$ and $`cu(t)`$, by the binomial formula. The chance of a parent beyond type $`K`$ is at most $`c\sum_{m>K}S_{r,m}`$ and the same covariance bound applies to any specified count event. Keep at least one parent and total degree $`d`$, normalize the parent counts into transition probabilities, pad by zeros for other neighbors, sort, and weight the law by $`u(t)`$. Here each parent of type $`m`$ contributes $`m`$ to the normalization. Sum over offsets and divide by $`\rho`$ using the window tail in Lemma 2. These truncations give convergence in probability against bounded continuous tests and identify the limiting measure, including its atom at the uniform row

```math
 A_d(a)=\frac{e^{-c}c^d}{d!\rho}
 \sum_{j\in\mathbb Z}\sum_{m\ge1}s_m(ac^j)^d.
```

By Lemma 3 every fixed Lipschitz test on these rows has the same limit for $`P`$ since sorting cannot increase the sup distance. We use the atom only in the limiting measures.

Suppose every $`A_d`$ for $`d\ge2`$ were constant in $`a`$. The finite measures

```math
 \sum_{j\in\mathbb Z,\ m\ge1}s_m(ac^j)^2\,\delta_{s_m(ac^j)}
```

on $`[0,1]`$ have masses at most $`\rho`$ by telescoping and would have identical moments of all nonnegative integer orders. Polynomial approximation gives equality of the measures. But $`s_1(a)`$ is positive and continuous for $`a>0`$ and tends to zero at zero. Each $`s_1(a)`$ is an atom from the term $`j=0,m=1`$. Its range contains a nondegenerate interval by continuity, whereas a finite measure has only finitely many atoms of mass at least $`1/q`$ for each positive integer $`q`$. This contradiction gives two phases with different masses for some $`d`$. As $`\epsilon\downarrow0`$ the displayed continuous tests decrease to the uniform-row indicator at that degree, so some fixed $`\epsilon`$ separates the two limits.

**Explicit comparison.** Put $`c=100`$ and write $`E(a)=\sum_{j\in\mathbb Z}\sum_{m\ge1} s_m(ac^j)^2`$. At phase one use $`t=1`$ and Jensen with the probability measure $`W\,d\mathbb P`$ to get

```math
 E(1)\ge s_1(1)^2\ge e^{-2B_*^2}>129/1000.
```

At phase $`1/10`$ the layers through $`t=1/10`$ cost at most $`0.01/(1-10^{-4})`$ since $`S(t)\le t`$. The layers from $`t=1000`$ cost at most $`\phi(1000/99)`$ by telescoping. For $`x\ge0`$,

```math
 \phi(x)=F(\phi(x/100))\le \exp(-x+x^2/198)
```

by $`e^{-v}\le1-v+v^2/2`$ for $`v\ge0`$. In particular taking $`x=99(0.3)`$ in the exponential Markov bound yields $`\mathbb P(W<0.7)\le e^{-4.455}`$.

Only $`t=10`$ remains. Conditional on $`W`$, write $`y=10W`$ and $`p_m(y)=e^{-y}y^m/m!`$. By Jensen the contribution is at most $`\mathbb E[e^{-2y/99}\sum_{m\ge0}p_m(y)^2]`$. For $`y\ge7`$ orthogonality of the exponential series gives

```math
 \sum_{m\ge0}p_m(y)^2
 =\frac1\pi\int_0^\pi e^{-2y(1-\cos v)}\,dv
 \le\frac{\sqrt\pi}{4\sqrt{2y}}+e^{-2y}.
```

On the first half use $`1-\cos v=2\sin^2(v/2)\ge4v^2/\pi^2`$ by the chord bound for sine up to $`\pi/4`$, then integrate the Gaussian to infinity. On the second half use $`\cos v\le0`$. On $`y<7`$ bound the collision probability by one. Thus with $`x=1000/99`$

```math
 E(1/10)\le
 \frac{0.01}{1-10^{-4}}+e^{-4.455}
 +e^{-14/99}(0.119+e^{-14})+e^{-x+x^2/198}<125/1000.
```

Here $`\pi<22/7`$ gives $`\sqrt{\pi}/(4\sqrt{14})<0.119`$. Both strict comparisons follow by replacing $`e^{-v}`$ by its degree-79 Taylor polynomial at zero for a lower bound and degree 80 for an upper bound, by the sign of the remainder. The common multiplier for degree two is $`e^{-100}100^2/(2\rho)>0`$.

The test is bounded and continuous on marked radius-one balls. Its expectations tend to the respective constants by boundedness, so the averaged rooted laws fail to converge. Under any coupling, on each of the two subsequences choose increasing indices so that the probability of deviation from its constant by more than $`1/i`$ at the $`i`$th chosen index is below $`2^{-i}`$. By the first Borel–Cantelli lemma both extracted sequences attain their distinct limits almost surely. Thus the probability of Benjamini–Schramm convergence is zero. ∎

## 6. Checks and scope

**Exact checks.** The proof is analytic. `programs/bounds.py` checks the two Taylor comparisons with rational arithmetic. `programs/graphs.py` fixes the neighbors of vertex zero to be vertices one and two and enumerates all 1,024 graphs on the other five vertices, weighted with edge probability $`1/3`$. Averaged over all graphs at each update, direct simple-path enumeration agrees with the prediction from the conditional generating function before Poisson approximation at $`z=0,1/2,1`$ for updates from layers 1 through 4. The expected numbers of degree-two vertices with uniform shortest-path rows at distances 2 through 5 are $`4/27,68/2187,0,0`$ by enumeration and the conditional formula.

For the walk identity the program uses spectral parameter six, above the maximum degree. The product of diagonal resolvent factors along each path telescopes by the cofactor formula, canceling the powers of six and leaving the determinant of $`6I-A`$ off the path divided by the determinant off the center. The sums satisfy all 5,120 nonboundary equations with boundary value one. This tests the walk expansion at a fixed parameter.

The first three controls give 312 disagreements on replacing parent multiplicities by one in the generating function at $`z=1/2`$ (graph and layer pairs), 48 unequal splits with two parents and 576 equal splits with extra neighbors (graph and vertex pairs). For the fourth control write $`f_6`$ for the exact solution above and $`q_6(v)=\sum_{\gamma:v\to0}6^{-\ell(\gamma)}`$ over simple paths. In 4,728 of the 5,120 cases $`6q_6(v)\ne\sum_{u\sim v}f_6(u)=6f_6(v)`$. The program keeps the exact neighbor sum on the right, so this counts errors in the values themselves.

**Numerical checks.** Dropping just the exclusion of unseen neighbors gives a different quantity, the frequency per original vertex of exactly two positive shortest-path entries, both half. Its limit follows from the same conditional calculation and the window bound

```math
 H(a)=\frac{c^2}{2}\sum_{j\in\mathbb Z} e^{-c(1-u(ac^j))}
               \sum_{m\ge1}s_m(ac^j)^2 .
```

`programs/phase.py` uses $`-6\le j\le5`$, replaces $`W`$ by $`Z_{20}/c^{20}`$ and averages the squared modulus of $`\phi((B_*-z)t)-\phi(B_*t)`$ at 1,024 equally spaced midpoints on the unit circle. This approximates the sum of squares by Fourier orthogonality. The finite-generation transform is $`F`$ iterated 20 times from $`\exp(-x/c^{20})`$. The last column replaces the sum of squares by $`S(t)^2`$, counting unequal pairs too.

| Mean | Phase | Sum of squares over layers | Two equal positive entries | Any two parents |
|---|---|---|---|---|
| 10 | 1 | 0.14032510 | 0.15181269 | 0.18100459 |
| 10 | $`1/\sqrt{10}`$ | 0.11989881 | 0.16306301 | 0.21516722 |
| 100 | 1 | 0.17086708 | 0.17938581 | 0.18120327 |
| 100 | 1/10 | 0.07833998 | 0.00727164 | 0.00756422 |

Each computed column changed by less than $`10^{-10}`$ on comparison with depth 12 and grid 512. Mistaking the last column for the preceding one fails at tolerance $`10^{-5}`$ in every row. The checks give no certified truncation error. Run `sh run_checks.sh` to verify the manifest and reproduce the saved output serially.

**Scope.** The argument determines the limiting distribution of outgoing rows at each fixed degree along the chosen sizes. The full marked-ball laws along these sequences and the other possible subsequential limits remain unclassified. No simulation at the asymptotic sizes or formal verification was performed.

## 7. Prior work and reading limits

Hiesmayr and McKenzie study the spectral edge and localization at high-degree vertices [2]. Van den Esker, van der Hofstad and Hooghiemstra study distances between two uniform vertices [3]. The transition probability here requires ratios of tiny eigenvector entries at a uniform vertex, followed by shortest-path multiplicities to a vertex selected using the graph. Localization in square norm and ordinary two-point distances alone give neither calculation. Sections 2–5 supply the estimates directly.

The question and conventions follow [1]. An earlier review checked the relevant passages in [1] and the descriptions of [2] and [3]. The revision used that review and the manuscript. The three references were not read again and the literature searches were not repeated. The full proofs of [2] and [3] and the earlier search record were not audited.

## References

1. Miklos Abert, Adam Arras and Jaelin Kim, [The Uniform Random Walk on graphs, loop processes and graphings](https://arxiv.org/pdf/2512.09166v1#page=12), Question 4. [Introduction and walk formula](https://arxiv.org/html/2512.09166v1#S1).
2. Ella Hiesmayr and Theo McKenzie, [The Spectral Edge of Constant Degree Erdős-Rényi Graphs](https://arxiv.org/abs/2309.11007).
3. Henri van den Esker, Remco van der Hofstad and Gerard Hooghiemstra, [Universality for the distance in finite variance random graphs: Extended version](https://arxiv.org/abs/math/0605414).

## Changes

Version 1, 2026-12-27. The answer is negative for every fixed $`c>1`$ under uniform rooting on the giant with directed transition marks. At $`c=100`$ degree two suffices.

- **Section 1.** The ratio $`\pi_k/\pi_{k+1}`$ belongs to the Poisson masses. The lower bound for $`n_{k+1}/n_k`$ now accounts for the integer layer and ceiling. Indeed, for $`c=2,a=1`$ and $`k=3\cdot2^m`$, exact sizes $`n_k=k2^{L_k-1}`$ give $`(n_{k+1}/n_k)/((k+1)/2)=2^{L_{k+1}-L_k+1-m}/3`$, which lies outside $`(2/3,4/3)`$. Even asymptotic equality would be false.
- **Sections 3–5.** Made the candidate error bound, first-step normalization, long-path estimate, atom argument and almost sure conclusion explicit.
- **Section 6.** Specified the averaging and the exact right-hand side used for the 4,728 disagreements. The Fourier comparisons remain numerical diagnostics.
- **Section 7.** Removed the unverified search history dated after the version date and stated the limits of the source check.
