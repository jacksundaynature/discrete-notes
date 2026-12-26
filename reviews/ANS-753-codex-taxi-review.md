**ANS-753 — Referee report on AMR-2026-093, frozen version 1**

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the first text of [AMR-2026-093](../papers/taxi-drive-cover-time/paper.md); the line numbers refer to that text. The changes it asks for were made and are listed in Section 8 of the paper. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Nothing else was changed. SHA-256 of the original report: `cd0be8de97cd9d8e5784b70e0a10bd2f7e26ce18dceafa5ff80b8af92ecbc656`.

**Overall verdict: NEEDS FIX before publication. All requested mathematical statements are PROVED for the vertex-cover stopping time defined in the manuscript.** Theorem 3 has a valid computer-assisted finite part. I found no counterexample to the requested theorems.

The principal correction concerns the comparison with the original simulations: their published code completes the final trip, whereas this manuscript stops immediately upon visiting the last new vertex. This produces different cycle means. There is also a short, repairable logical gap in the nonconcentration sentence.

All manuscript line references below refer to the frozen `papers/taxi-drive-cover-time/paper.md`. Verification timestamp: **2026-12-26 10:42:45 JST**.

| Item | Lines | Verdict |
|---|---:|---|
| Lemma 6, destination-collection identity | 47–57 | **PROVED** |
| Theorem 1, every tree and every start | 17–20, 59 | **PROVED** |
| Theorem 2, path mean and variance | 23–29, 63–89 | **PROVED**; nonconcentration justification needs the repair below |
| Theorem 3, fastest trees | 31, 93–133 | **PROVED**, including the finite computation |
| Lemma 7, Wiener-index bound | 137–149 | **PROVED** |
| Theorem 4(a), maximum over trees | 35, 151–159 | **PROVED** |
| Theorem 4(b), maximum over connected graphs | 37, 161 | **PROVED** |
| Proposition 5, cycle | 41, 163 | **PROVED** |
| Cycle values under the manuscript’s definition | 178 | **ADEQUATE**; independently reproduced |
| Comparison with the original cycle simulations | 178 | **NEEDS FIX** |
| Description of answered open questions | 9, 43, 184; README line 3 | **ADEQUATE after clarifying the stopping convention** |
| Interpretation of the extremal construction | 39 | **NEEDS FIX** |
| Prior-work discussion | 182–189, 197–199 | **ADEQUATE as a limited search**, with additions and limitations below |

**1. Independent counterexample searches and reproduction**

I wrote new programs without importing the submitted implementations. This was a referee review, not a blind review.

The independent checks produced the following results:

- **Exact computation from individual shortest-path steps:** all 47 nonisomorphic trees with \(2\le n\le8\), every starting vertex, agree with Theorem 1. The path mean and variance also agree throughout this range.
- **A separate exact recurrence over remaining leaves:** all 94 nonisomorphic trees with \(2\le n\le9\), every starting vertex, agree with Theorem 1.
- **Tree enumeration using Theorem 1:** all 13,187 nonisomorphic trees with \(2\le n\le15\) satisfy Lemma 7. The unique minimizers, up to isomorphism, are the path for \(4\le n\le9\) and the star for \(10\le n\le15\).
- **Finite inequalities for Theorem 3:** all **79,323** pairs
  \[
  16\le n\le401,\qquad 2\le\ell\le n-2
  \]
  give a strictly positive lower bound for \(\Gamma\), using exact rational arithmetic. The smallest bound is
  \[
  \Gamma\ge\frac{35223}{4004},
  \]
  occurring at \((n,\ell)=(16,2)\).
- **Dumbbell equality:** \(W(D(n,\ell))=U(n,\ell)\) in all 4,850 cases \(4\le n\le100,\ 2\le\ell\le n-1\).
- **Cycles:** all seven exact means for \(3\le n\le9\) in line 178 agree with the independent step-by-step calculation. A separate floating-point calculation reproduces the four reported values for \(n=40,80,120,160\).

The tree enumeration is exhaustive by induction: deleting a leaf reduces any tree to a smaller tree, and the generator adds a leaf at every possible vertex before removing isomorphic duplicates.

I also ran the supplied `run_all.sh`, directing all output into the working folder. It completed with **`ALL OK`**, including comparison with the frozen output files.

The independent checks ran sequentially in one Python process; its measured peak resident memory was **30,752,768 bytes**. The programs are `independent_check.py`, `unit_step_exact.py`, `finite_bounds.py`, `cycle_conventions.py`, and `verify_all.py` in the designated working folder.

These finite checks support the review; the infinite-range conclusions rely on the arguments below.

**2. Lemma 6 and Theorem 1 — PROVED**

The insertion of zero-length trips in line 47 is valid. Removing consecutive repetitions from the iid destination sequence gives exactly the stipulated uniform choice among other vertices, without changing elapsed physical time.

For Lemma 6, let
\[
\tau=\min\{t:M\subseteq\{Y_0,\ldots,Y_t\}\}.
\]
Conditioning on the next iid destination gives
\[
\mathbb E T_M
=\frac1n\mathbb E\sum_{t=0}^{\tau-1}s(Y_t).
\]
For a uniform start, \(\tau+1\) is an integrable stopping time for the iid draws, with mean \(nH_m\). Wald’s identity therefore gives
\[
\mathbb E\sum_{t=0}^{\tau}s(Y_t)=SH_m.
\]
The last collected member of \(M\) is uniform on \(M\), so its expected transmission is \(\bar s_M\). This proves the first formula. A fixed initial vertex outside \(M\) contributes the additional \(s_v\), proving the second formula.

In particular, the proof does **not** incorrectly apply Wald’s identity directly to the dependent trip lengths.

For a tree, a leaf can be reached only as the start or as a destination. The visited subgraph is connected, and a connected subgraph containing every leaf contains the whole tree. Thus coverage occurs exactly when all leaves have been collected. For a fixed start, remove that vertex from the target leaf set if necessary. This proves both formulas of Theorem 1, including \(n=2\).

**3. Theorem 3 — PROVED, including the large-\(n\) inequalities**

The preliminary bounds in lines 99–112 are correct.

For a leaf, the internal vertices contribute at most \(1+\cdots+(e+1)\), and the other leaves each contribute at most \(e+2\). Consequently,
\[
s_v\le\frac{(e+2)(2n-3-e)}2,
\qquad
\bar s_L-(2n-3)\le\frac{\Delta}{2}.
\]

The distance-two pair count follows by concentrating the internal degree excess at one vertex. Counting all remaining ordered pairs at distance at least three gives
\[
S\ge2m^2+\Delta,\qquad
\Delta=e(2m-3-e).
\]
The bound of \(\ell\) vertices per positive distance layer also gives the weaker but sufficient inequality
\[
S\ge\frac{m^2}{2}\left(\frac m\ell+1\right).
\]

For \(\lambda\ge1/6\), the manuscript obtains
\[
\frac{\Gamma}{em}\ge
\left(1+\lambda-\frac3m\right)
\left(H_\ell-\frac12\right)-\frac2{\sqrt\lambda}.
\]
Both
\[
H_m-H_\ell\le\log(1/\lambda)
\quad\text{and}\quad
\log(1/\lambda)\le\frac{1-\lambda}{\sqrt\lambda}
\]
are valid. The product used in line 123 is increasing in both variables on the stated domain.

Its endpoint value is numerically \(2.0239578367\ldots\). More decisively, the elementary bounds
\[
\log(200/3)>4.199,\qquad
\gamma>0.577,\qquad
\sqrt6<2.45
\]
give the rigorous lower bound
\[
\sqrt{\frac16}
\left(\frac76-\frac3{400}\right)
\left(\log(200/3)+\gamma-\frac12\right)
>
\frac{1486979}{735000}>2.02.
\]
I certified the logarithm bounds with rational series and the bound on \(\gamma\) using
\[
\gamma>H_{20}-\log20-\frac1{40}.
\]

For \(\lambda\le1/6\), the monotonicity assertion in line 131 is correct because
\[
\frac{d}{dx}\frac{\log x+\gamma}{x}
=\frac{1-\log x-\gamma}{x^2}<0\qquad(x\ge2).
\]
The resulting lower bound
\[
\log m-3\log6+\gamma+\frac14-\frac3{2m}
\]
is increasing in \(m\). At \(m=400\), rational bounds already give
\[
5.99-3(1.792)+0.577+\frac14-\frac3{800}
=\frac{5749}{4000}>0.
\]

Thus the analytic argument actually covers **\(n\ge401\)**, and in particular the requested range \(n\ge402\). Its overlap with the finite calculation at \(n=401\) is harmless.

For the finite part, filling ordered-pair distance capacities greedily gives a valid lower bound: assigning as many pairs as permitted to the smallest distances can only decrease their total distance. The independent exact checks described above establish every required finite inequality and every small-tree minimum. The strict inequalities establish uniqueness.

**4. Lemma 7 — PROVED**

For an edge \(a\), let \(k_a\) be the smaller component size after deleting it. The standard edge decomposition is
\[
W=\sum_a k_a(n-k_a).
\]
Writing \(E_j=\#\{a:k_a\ge j\}\), telescoping gives
\[
W=(n-1)^2+
\sum_{j=2}^{\lfloor n/2\rfloor}E_j(n-2j+1).
\]

The \(\ell\) leaf edges are excluded when \(j\ge2\), so
\[
E_j\le n-1-\ell.
\]
The qualifying edges form a connected subtree when nonempty. Each of two terminal vertices of that subtree has at least \(j-1\) vertices outside it on its terminal side. These two sets are disjoint. Hence
\[
E_j\le n-1-2(j-1).
\]
Together these are exactly the bound used in \(U(n,\ell)\).

The Riemann-sum estimate is uniform in \(\beta=\ell/n\); the integrands have uniformly bounded slopes. Accounting for \(S=2W\) gives
\[
S\le n^3F(\beta)+O(n^2),\qquad
F(\beta)=\frac13-\frac{\beta^2}{2}+\frac{\beta^3}{6}.
\]
The dumbbell calculation in line 149 has the correct contributions and reproduces this polynomial.

For an exact check on the construction, with
\(a=\lfloor\ell/2\rfloor,\ b=\lceil\ell/2\rceil\),
\[
W(D(n,\ell))
=\ell(n-1)+\sum_{k=a+1}^{n-b-1}k(n-k).
\]
This also supplies a convenient reproducible expression independent of shortest-path enumeration.

**5. Theorem 4 — PROVED**

For the tree upper bound,
\[
F(\beta)\le\frac{1-\beta^2}{3}\qquad(0\le\beta\le1).
\]
Together with Theorem 1, this gives uniformly
\[
\mathbb ET\le
\frac{n^2}{3}
\left(\log n+\log\beta-\beta^2\log n+O(1)\right).
\]
Here the discarded \(\beta^2\log\beta\) term is uniformly bounded, and the Riemann-sum error contributes only \(O(n\log n)\).

The maximization is correct:
\[
\max_{\beta>0}\{\log\beta-\beta^2\log n\}
=-\frac12\log(2\log n)-\frac12.
\]
This proves the required upper bound with the \(-\frac12\log\log n\) term.

For the lower bound, the specified dumbbells have
\[
\ell=\left\lfloor\frac n{\sqrt{\log n}}\right\rfloor,\qquad
S=\frac{n^3}{3}\left(1+O((\log n)^{-1})\right),
\]
and
\[
H_\ell=\log n-\frac12\log\log n+O(1).
\]
The subtraction \(\bar s_L/n=O(n)\) is negligible at the claimed precision. This proves part (a).

For part (b), collecting all vertices as destinations or the start certainly covers them. Lemma 6 bounds the resulting time by \(SH_n/n\). Distances increase on passing to a spanning tree, and the path maximizes the Wiener index among trees:
\[
S\le\frac{n(n^2-1)}3.
\]
Thus
\[
\mathbb ET\le\frac{n^2-1}{3}H_n.
\]
The lower bound from part (a) proves the stated asymptotic maximum.

This determines the extremal **value asymptotically**, not the exact maximizing topology.

**6. Proposition 5 — PROVED**

The count of clockwise destinations at distance in \([n/4,n/2)\) is correct, including \(n=5\). These routes are unique shortest paths, so the argument works under any tie-breaking rule.

Four consecutive trips of this kind advance clockwise by at least \(n\) edges and cover the cycle. Each successive block succeeds with conditional probability at least \(8^{-4}\), regardless of the past. Independence of blocks is unnecessary:
\[
\Pr(B>r)\le(1-8^{-4})^r,\qquad
\mathbb EB\le4096.
\]
Each block costs at most \(2n\), proving the upper bound \(8192n\). The lower bound \(n-1\) is immediate. Hence the mean is **\(\Theta(n)\)**.

**7. Required correction: the original simulation uses a different stopping convention**

Line 178 says:

> “we do not know the reason for the difference.”

There is a definite convention mismatch that should be reported.

In the code cited by the original paper, `taxi_drive_covertime` updates coverage while traversing a path, but never interrupts that traversal when coverage becomes complete. It exits only after reaching the destination. This is visible in [the published `funcs.py`, at its 2019 commit](https://github.com/Khev/the_taxi_drive/blob/2125e6e8f31d428c3812fc7648832668b46b9124/funcs.py#L81-L105).

Let \(\widehat T\) denote this completed-trip stopping time. Then
\[
T\le\widehat T\le T+\operatorname{diam}(G).
\]
On trees, \(T=\widehat T\), because the last uncovered leaf is necessarily the destination. On cycles they can differ.

The independent exact computation gives, for example,
\[
\mathbb ET(C_5)=\frac{29}{4},
\qquad
\mathbb E\widehat T(C_5)=\frac{15}{2}.
\]

Additional **floating-point** calculations give:

| \(n\) | First-coverage mean \(\mathbb ET\) | Completed-trip mean \(\mathbb E\widehat T\) |
|---:|---:|---:|
| 40 | 90.007578288 | 95.544865446 |
| 80 | 185.304735212 | 196.862130640 |
| 120 | 280.592143802 | 298.165711832 |
| 160 | 375.875887776 | 399.464344619 |

The increments per added vertex from \(120\) to \(160\) are approximately \(2.38209\) and \(2.53247\), respectively. Thus an \(O(n)\) discrepancy is present between the two observables. This identifies a concrete reason for much of the numerical difference; it does not establish either limiting constant or reconstruct the published regression.

The main results survive this distinction: the tree formulas are unchanged, and the proofs of Theorem 4(b) and Proposition 5 also bound \(\widehat T\).

The original paper’s informal tourist formulation mentions roads, but its numerical implementation counts vertices. The manuscript should explicitly retain **vertex coverage**. Edge coverage is different: on a triangle the exact vertex-cover mean is \(3\), whereas the edge-cover mean is \(6\).

**8. Scope of the answered open questions**

The original paper explicitly poses the scaling, exact-solution, maximizing-topology, and multiple-coverage questions in its discussion. [Original preprint, Section III and Table I](https://arxiv.org/pdf/1901.08678).

| Question | What this manuscript establishes |
|---|---|
| Quadratic order on the path | **Fully answered**, with an exact uniform-start mean and variance |
| Linear order on the cycle | **Fully answered**, under either stopping convention |
| Exact cycle mean or limiting linear coefficient | **Not answered** |
| Which topology maximizes the mean | **Partly answered**: sharp leading asymptotics over graphs and a finer expansion over trees; an asymptotically extremal family is supplied |
| Exact maximizing graph/tree for each \(n\) | **Not answered** |
| Multiple coverage and preferential return | **Not answered** |

The README’s “answered in full or in part” is therefore adequate. Avoid saying that the maximizing-topology question is completely solved.

Line 39 needs more restrained wording:

> “what hampers the taxi is not a dense part of the graph”

The theorem supplies an asymptotically extremal obstruction; it does not classify every extremizer or exclude dense extremal graphs. Also, “every leaf must be chosen as a destination” has the exception of a leaf used as the start.

Suggested replacement:

> An asymptotically extremal obstruction is a large collection of leaves separated by long distances. Every leaf other than possibly the starting vertex must be chosen as a destination.

**9. A short logical gap outside the requested main statements**

Line 29 infers nonconcentration directly from the variance asymptotic. **GAP as written; repairable.** A nonvanishing normalized variance alone does not exclude convergence in probability.

Here the conclusion is correct. In the iid-destination representation, the number \(N\) of draws needed to collect the two endpoints has a geometric tail on scale \(n\), and
\[
T\le(n-1)N.
\]
Consequently \(\sup_n\mathbb E(T/n^2)^4<\infty\). The squared normalized cover times are therefore uniformly integrable. But
\[
\frac{\operatorname{Var}T}{(\mathbb ET)^2}\longrightarrow\frac59.
\]
Convergence of \(T/\mathbb ET\) to \(1\) in probability would force this variance ratio to vanish, a contradiction. Adding this argument repairs the sentence.

**10. Prior work and citation assessment**

The disclaimer that novelty is not claimed is **ADEQUATE**. The search does not establish priority.

Three distinctions should be added to Section 7:

- **Random target times.** The classical Random Target Lemma concerns stationary-distribution-weighted hitting times of a Markov chain. It is not the same observable as repeated random destinations followed by shortest-path travel and coverage. It provides useful background, but does not itself establish Theorem 1. See [Levin–Peres–Wilmer, Section 10.2](https://documents.epfl.ch/groups/i/ip/ipg/www/2013-2014/Random_Walks/markovmixing.pdf).
- **Wiener index and ordinary random walks.** Georgakopoulos–Wagner’s stated identity relates ordinary random-walk hitting times to distance sums and \(W\). This is relevant prior work, but the process differs from the taxi drive. Replace the search-summary-only description with a precise comparison to their Theorem 1. [Primary preprint](https://arxiv.org/pdf/1302.3212).
- **Covering by shortest paths.** Dumas–Foucaud–Perez–Todinca study structural and algorithmic questions about graphs coverable by a prescribed number of shortest paths. This is related static covering literature, rather than a calculation of the elapsed time of the random sequential process here. Add their *On graphs coverable by \(k\) shortest paths*, *SIAM Journal on Discrete Mathematics* **38**(2), 1840–1862 (2024). [Publication record and preprint](https://arxiv.org/abs/2206.15088).

Earlier graph-based mobility literature also uses random destinations and shortest-path travel, with pauses. This is useful background if discussing the history of the process, rather than only the cover-time questions. An example is Tian et al., *Graph-Based Mobility Model for Mobile Ad Hoc Network Simulation* (2002), Section 2. [Author-uploaded text](https://www.researchgate.net/publication/3946437_Graph-Based_Mobility_Model_for_Mobile_Ad_Hoc_Network_Simulation).

For Wang [W], the verified bibliographic information is *Advances and Applications in Mathematical Sciences* **2**(1), 167–175 (2010). I obtained the institutional abstract and citation, but not the full article; the precise extremal theorem and its original attribution remain unverified in this review. This is a citation limitation, not a gap in Lemma 7’s self-contained proof. [Institutional record](https://digitalcommons.georgiasouthern.edu/math-sci-facpubs/203/).

The searches were conducted on **2026-12-26 JST**. They included taxi-drive cover-time queries, random target times, cover by shortest paths, the named Wiener-index papers, graph-based mobility, and an OEIS-restricted taxi-drive search. Narrow GitHub searches returned no matches for `taxi` in trureturing issues or `"taxi drive"` in Left to Solve pull requests. These negative searches are not exhaustive. I did not independently reproduce the OpenAlex citation count or inspect every citing paper.

The necessary publication changes are therefore: distinguish the two stopping conventions and correct line 178; qualify line 39; add the short nonconcentration argument; and strengthen the prior-work references without claiming priority.
