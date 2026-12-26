# Referee report on AMR-2026-123

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-123](../papers/chores-expected-costs-ef1/paper.md); the line numbers refer to it. Afterwards the title and the abstract were changed, a definition in Section 4 was completed, the description of the search was corrected, and the text on earlier work was extended; this was not reviewed again. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `09e031e4a726cc70a1102b7de01e749f1b6fa45c0c357fe6a7a2365b376126f6`.

**Overall verdict — CORRECT under expected realized-bundle costs.** The three-agent, four-chore instance works. The optimum is exactly \(1/3\), and four chores are necessary for three agents. The same instance admits an EF1 lottery with every item marginal equal to \(1/3\). The distinction between the two readings of ex-ante EF is therefore essential.

**Two edits are warranted.** Line 86 leaves one orientation of an unordered pair undefined. Line 113 overstates what the cyclic search optimizes. Both are repairable. I would also put *expected bundle costs* in the title and cite the weighted separation lemma in [2].

I checked the frozen `paper.md` and all nine other files against the supplied `SHA256SUMS`. All ten matched. Line references below count blank lines in that `paper.md`. The frozen files were read only.

## 1. What the source asks

The [arXiv submission history](https://arxiv.org/abs/2607.10232) showed only v1, dated 11 July 2026. I checked the version-independent PDF against the quotation in the report.

**Question, §6, printed p. 24, verbatim**

> Going beyond additive utilities, it is not known whether ex-ante EF and ex-post EF1 are compatible or not even for the goods-only or chores-only setting.

**Definition, §2, printed p. 8, verbatim**

> A randomized allocation is said to satisfy some ex-ante property if the fractional allocation it implements satisfies this property, and is said to satisfy some ex-post property if every integral allocation in its support satisfies this property.

The preceding paragraph identifies \(X_{ih}\) with the marginal probability that agent \(i\) receives item \(h\). The same page extends utility by \(v_i(X_i)=\sum_h X_{ih}v_i(h)\), and Definition 2.1 compares \(v_i(X_i)\) with \(v_i(X_j)\). Definition 2.2 gives the integral EF1 test used in the report. [Aziz et al., pp. 8 and 24](https://arxiv.org/pdf/2607.10232)

**Interpretation — judgment.** I think the authors most likely intended expected utility of realized bundles when asking about non-additive utilities. Their introduction describes envy in expectation, and §1.2 cites Feldman et al. for non-additive goods. That paper explicitly compares expected bundle values. Panchapakesan and Vaish make the same convention explicit for non-additive valuations. The formal definition in Aziz et al. does use the marginal matrix. Their additive model makes the two comparisons identical, and §6 gives no rule for choosing between the extensions. The authors’ intent beyond that model remains an inference. [Aziz et al., pp. 2, 7–8, 24](https://arxiv.org/pdf/2607.10232) · [Feldman et al., §2, p. 8](https://arxiv.org/pdf/2304.03706) · [Panchapakesan and Vaish, §2, p. 6](https://arxiv.org/pdf/2610.14994)

**Title and abstract, lines 1, 9–11 — CORRECT with an editorial qualification.** The abstract states the convention before giving the negative answer and explains the marginal lottery immediately afterward. The title is defensible under established usage, but a reader following [1] literally could misread it. I suggest **“Ex-ante envy-freeness in expected bundle costs and ex-post EF1 can conflict for four chores.”** At line 9 I would replace “as usual” with “following [2, 3]” and specify “some ordered pair has expected cost difference at least \(1/3\).” This also identifies the objective precisely.

## 2. Proof audit

All **PROVED** verdicts below have direct arguments independent of the LP.

| Lines | Verdict | Check |
|---|---|---|
| 15–17 | **CORRECT** | The quotation agrees with §6, including “compatible or not” and “goods-only or chores-only setting.” |
| 19–21 | **CORRECT** | For \(i\ne j\), removing \(h\in A_j\) decreases or preserves the other bundle’s cost to \(i\). It cannot cure strict envy. Removing \(h\in A_i\) leaves \(A_j\) intact. The case \(i=j\) is automatic. |
| 23–27 | **CORRECT** | Support-wise EF1 and the expected cost comparisons have the stated signs. For additive costs, linearity gives \(\mathbb E[c_i(A_j)]=\sum_hX_{jh}c_i(\{h\})\). The source specifies no non-additive fractional extension. References [2] and [3] use bundle expectations. |
| 31–35, 37–50 | **CORRECT** | The cardinality term at sizes \(0,1,2,3,4\) is \(0,20,34,42,44\). When \(i\) is present, the corrections are \(-1\) at size one, \(2,3,4\) at size two, \(6,7,8\) at size three, and \(11\) at size four. These give exactly the table. |
| 52 | **CORRECT** | The successive cost ranges are \(0,[19,20],[34,38],[42,50],55\). Each maximum is strictly below the next minimum. This proves even the stronger cardinality comparison. |
| 54 | **CORRECT** | The signed maximum over distinct ordered pairs is exactly \(1/3\). The proof below gives matching certificates. The numerical gap is in the displayed cost units. |
| 58–60 | **CORRECT** | An empty bundle forces a bundle of size at least two. Its owner still incurs positive cost after one deletion and envies the empty bundle. Without empties the sizes must be \(2,1,1\). A singleton owner can delete the singleton. A pair holder \(i\) can leave cost 19 if the pair contains \(i\), while both outside singletons cost 20. Otherwise one outside singleton costs 19 and either remainder costs 20. This proves both directions. |
| 62 | **CORRECT** | There are \(3\) choices of pair holder, \(3\) of partner chore and \(2\) orders of the singletons. Reindexing \(j=i+1\) in the second sum gives the displayed identity. |
| 64–66 | **CORRECT** | A singleton at \(j\) contributes \(-1\) for chore \(j\), \(+1\) for chore \(j-1\), and zero otherwise. |
| 68–70 | **CORRECT** | For \(\{i,i+1\}\), the predecessor’s own chore is absent. The difference is \(36-34=2\). Agent \(i+1\) cannot hold its own singleton. |
| 71 | **CORRECT** | For \(\{i,i-1\}\), agent \(i-1\) sees its own chore and its successor. The difference is \(38-36=2\). Agent \(i-1\) cannot hold its own singleton. |
| 72–74 | **CORRECT** | For \(\{i,d\}\) the difference is \(37-34=3\). The singles contribute at least \(-2\). The three row bounds are \(2-1,2-1,3-2\), all equal to 1. |
| 76, lower bound | **CORRECT** | Taking expectations of \(D\ge1\) gives a sum of three fixed ordered-pair expectations at least 1. At least one is at least \(1/3\). This avoids choosing a different envious pair in each outcome. |
| 76–82, upper bound | **CORRECT** | Each outcome has sizes \(2,1,1\) and the pair holder’s own chore. For evaluator 0 the three rows of differences against owners \(0,1,2\) are \((0,16,16),(0,-15,-1),(0,0,-18)\). Their sum is \((0,1,-3)\). Rotation gives the other two rows printed at line 79. The largest entry after division by three is \(1/3\). |

### Cost classes and minimality

**Line 86 — GAP in notation, repairable.** The line says “let \(b_{xy}=w_i(y)\) if \(x=i\) and \(b_{xy}=0\) if \(i\notin\{x,y\}\).” The later private-weight sum also uses \(b_{xi}\) with \(x\ne i\). Define \(b_{\{i,y\}}=w_i(y)\) for \(y\ne i\) and set every other unordered-pair coefficient to zero. Equivalently, state \(b_{xy}=b_{yx}\) explicitly.

**Line 86, coverage conclusion — CORRECT, PROVED.** The six shared weights are \(3,1,2\) on the pairs incident to \(i\) in successor, predecessor, \(d\) order, and \(6\) on the other three pairs. The private weights in order \(i,i+1,i-1,d\) are \(13,5,7,6\). Summing singleton weights over a set counts a shared feature twice precisely when both endpoints occur. Subtracting its weight once for each contained pair gives the proposed cost. All private weights are positive. Adding an item covers only previously uncovered features, so its marginal cost weakly decreases as the starting set grows. This proves monotonicity and submodularity, and negation gives supermodular utilities.

**Line 88 — CORRECT, PROVED.** Removing the negative quadratic term makes the correction \(6\binom{|S|}{2}\). Its marginal is \(6|S|\ge0\). The resulting cost is modular plus nonnegative pair indicators and hence supermodular. The singleton ranking and strict positivity used in Lemma 1 persist. Each bundle’s added cost is evaluator-independent, so it cancels in the reindexed \(D\). In the upper-bound lottery every agent holds the pair exactly once, giving the same expected correction to each column. Thus the optimum remains \(1/3\). The sentence about Lemma 1 implicitly uses strict positivity of nonempty bundles as well as the singleton ranking.

**Line 90 — CORRECT, PROVED.** Replacing 20 by \(L\) adds \((L-20)|S|\), which preserves strict increase and the singleton ranking, cancels in \(D\), and gives equal expected corrections in the attaining lottery. After division by \(L\), the maximum absolute deviation from \(|S|\) over all agents and subsets is at most \(25/L\) in the coverage version and \(11/L\) in the supermodular-cost version. The normalized optimum is \(1/(3L)>0\). The incompatibility persists while its absolute normalized gap tends to zero.

**Line 92 — CORRECT, PROVED.** For \(0\le m\le n\), choose a uniform injection of the labeled items into the agents. In the chores case remove the evaluator’s singleton if necessary. For goods remove the compared agent’s singleton if necessary. Empty bundles pose no difficulty. Swapping the two recipient labels preserves the injection law, so for each fixed evaluator \(i\) the random bundles \(A_i,A_j\) have identical distributions. This proves ex-ante EF for arbitrary monotone valuations of the indicated sign. For \(n=3\) this covers \(m=0,1,2,3\), and line 54 supplies \(m=4\). The minimality claim is immediate from this elementary construction. It fixes the number of agents at three.

### Marginal probabilities

**Lines 96–104 — CORRECT, PROVED.** The pair holders are \(0,1,2\) in order, each with its own numbered chore. Each agent’s three bundles partition the four chores, proving every marginal is \(1/3\). Identical rows give equality for every single-valued extension used by evaluator \(i\) on both rows.

For a direct check of the distinction, agent 0’s totals over the three outcomes for owners \(0,1,2\) are \(77,76,78\). Thus agent 0 envies agent 1 in expected cost by \(1/3\), despite equal marginals. Rotation gives the same conclusion for the other agents. This second lottery also attains the optimum. It illustrates exactly which information the marginal matrix loses.

**Lines 106–108 — CORRECT as scope statements.** The proof treats chores and three agents. I read “Open here” as describing the report’s scope. The argument supplies no general status determination for goods or for two agents.

## 3. Independent exact LP and controls

**COMPUTED — lines 54, 58, 62, 64, 76–82, 96–104, 112.** I wrote the independent enumeration and rational solver before reading the frozen proof or implementation. My working program is `referee.py`. It enumerates all \(3^4=81\) owner words in item order \(0,1,2,d\). For every ordered pair it tries no deletion and each possible deletion from the union of the two bundles, applying the deletion to both sets. It uses no size or own-chore shortcut.

For the surviving allocations \(a\), write \(B_{ra}=c_i(A_i)-c_i(A_j)\) for \(r=(i,j)\), \(i\ne j\). I solved

\[
\min_{p\ge0,\ \mathbf1^\top p=1} t
\quad\text{subject to}\quad Bp\le t\mathbf1.
\]

I used the transposed packing problem with \(K=1+\max_{r,a} B_{ra}\), maximizing \(\sum_r y_r\) subject to \(\sum_r(K-B_{ra})y_r\le1\) for every \(a\), \(y\ge0\). For objective \(z\), the game value is \(K-1/z\). I used rational simplex pivots, recovered the lottery from the slack prices, and checked both normalized probability vectors and both extremal inequalities directly against the original matrix.

The 18 EF1 columns have the following distribution.

| \(D\) | 1 | 2 | 3 | 4 |
|---|---:|---:|---:|---:|
| Allocations | 9 | 3 | 3 | 3 |

The LP returned the following independent optimal lottery for the coverage costs. The digits give owners in item order.

| Owner word | Probability |
|---|---:|
| `0021` | \(1451/4443\) |
| `0112` | \(7/4443\) |
| `0121` | \(1442/4443\) |
| `2120` | \(1543/4443\) |

The pair weights were \(1/3\) each on \((0,1),(1,2),(2,0)\) and zero elsewhere. The maximum primal difference and minimum weighted column value both equaled \(1/3\). I separately minimized the maximum over the 24 signed deviations \(\pm(3\Pr[h\in A_i]-1)\) on the EF1 support. The optimum was zero, with the three outcomes of lines 100–102.

| Instance or condition | Eligible allocations out of 81 | Exact optimum over distinct pairs |
|---|---:|---:|
| Original coverage costs | 18 | \(1/3\) |
| Delete the negative quadratic term | 18 | \(1/3\) |
| All costs \(|S|\) | 36 | \(0\) |
| \(w_i(d)=0\) | 18 | \(-1\) |
| Replace the own-chore term \(-1\) by \(+1\) | 36 | \(-7/4\) |
| Allow up to two deletions | 54 | \(-3/2\) |
| All allocations allowed | 81 | \(-2\) |

The negative values use the signed difference in line 54. Including self-comparisons would truncate those values at zero.

**Control — PROVED.** For \(|S|\), assign each agent its own numbered chore and give \(d\) to a uniformly random agent. Every outcome is EF1 and all expected sizes coincide. For any lottery, the differences in opposite directions sum to zero, proving the matching lower bound of zero. This tests both the sign and the placement of the maximum outside the expectation.

## 4. Frozen programs and logs

- **Line 112 — CORRECT, COMPUTED.** I reran `verify.py` with bytecode writing disabled. Its output matched `logs/verify.out` byte for byte. The support count, exact optimum, weights and all five controls agree with my separate LP. I also checked the coverage formula on all \(3\cdot16=48\) evaluator–subset combinations. The log label “lottery of Section 4” in `verify.py:128` should say Section 3.
- **Line 113 — CORRECT for the logged outcomes, GAP for the description of the objective.** The statement that the hill climber “maximizes this value” needs qualification. In `search.py:46–52` the cyclic mode samples 41 dual mixing weights and uses a smoothed minimum for fitness. The grid gives a lower bound on the unrestricted dual maximum. In `search.py:54–59` the general mode uses a floating-point LP and a support-count penalty for fitness. The crosscheck exercises general mode. Suggested repair: “The search uses a penalized LP score in general mode and a grid of cyclic dual weights with a smoothed score in cyclic mode. We verify positive candidates exactly.”
- **Line 113 — COMPUTED.** I parsed the three saved positive valuation tables, checked monotonicity on all one-item extensions, enumerated allocations, and solved their full rational games. In log order the two four-chore instances gave \(24\) EF1 allocations and \(5/21\), then \(18\) and \(1687/7289\). The five-chore instance gave \(54\) and \(1/3\) among \(243\) allocations. The cyclic four-chore log reports \(0.233333\ldots\), below the actual \(5/21\). This confirms the distinction above. The negative-run parameters and durations agree with the logs. I did not rerun the timed searches. The positive logs report evaluation counts, so the “within seconds” timing is independently unverified.
- **Line 114 — CORRECT, COMPUTED.** I reran `crosscheck.py`. All 360 comparisons passed at the stated \(10^{-7}\) tolerance, with zero positive random instances. The constructed instance gave \(1/3\) and 18 EF1 allocations. The range was 60 samples for each goods/chores choice and each \((n,m)=(2,4),(3,4),(3,5)\). `crosscheck.py:19–45` uses general mode throughout. The positive search logs supply further positive instances outside that test.

## 5. Prior work and implications

**Lines 120, 124–126 — CORRECT for the cited theorem statements.** The frozen report should give more prominence to [2]’s LP argument.

- **Panchapakesan and Vaish.** Section 2 explicitly takes expectations of bundle values. Lemma 3.1 gives a weighted separating inequality for a failed lottery problem, using negative envy as its sign convention. The cyclic lower bound in this report is an immediate application of the elementary *sufficient* direction of that principle once Lemma 2 is established. Their lemma gives strictly positive weights in its existence statement. Here zero weights on reverse pairs suffice for the direct inequality. Their Theorem 5.1 concerns three agents and four submodular goods and explicitly **admits** an ex-ante EF, ex-post EF1 lottery. Their additive existence results do not cover the costs here. The instance and the sharp \(1/3\) bound do not follow immediately from those theorems. [Best-of-Both-Worlds Fair Division via Subsidies, §§2–5](https://arxiv.org/pdf/2610.14994)
- **Feldman, Mauras, Narayan and Ponitka.** Section 2 uses expected realized-bundle values. Theorem 1 gives ex-ante \(1/2\)-EF, ex-post EF1 and \(1/2\)-EFX for subadditive goods. Proposition A.4 concerns positive approximations to EFX for two monotone goods valuations. That stronger ex-post condition cannot be substituted for EF1 in an impossibility argument. Neither result implies the four-chore obstruction. [Breaking the Envy Cycle, §2, Theorem 1 and Proposition A.4](https://arxiv.org/pdf/2304.03706)
- **Minimality and the cost-class variants.** The small-item result follows immediately from exchangeability of a uniform injection. The coverage representation, the supermodular-cost variant and the limiting statement follow by the elementary identities above. The hard instance-specific step is the positive directed cycle sum on every EF1 allocation.

**Line 118 — GAP in independent coverage of the search record.** I could verify several citing papers and inspect saved DataCite results. I could not reproduce the seven-entry Semantic Scholar list or retrieve the full text of a relevant Zenodo record. This limits the literature assessment. It has no bearing on the direct proofs.

### Search record

I conducted the review on **26 December 2026 JST**. I searched the source title and identifier, combinations of *ex-ante EF*, *ex-post EF1*, *chores*, *non-additive*, *monotone*, *lottery*, *impossibility*, and *best of both worlds*, and checked references and theorem statements in the accessible papers.

**Papers citing [1].** I verified references to [1] in the subsidies paper above, in the temporal mixed-manna paper’s discussion of the non-temporal guarantee, and in the truthful-in-expectation paper’s bibliography. I found no resolution of the expected-cost chore question in those papers. Searches also surfaced work on simultaneous envy and equitability and on randomized online fair division. I could not verify their complete citation context. The live Semantic Scholar and OpenAlex requests were inaccessible, so I cannot certify the count of seven or coverage of the full list. [Temporal Fair Division of Indivisible Mixed Manna, pp. 4 and 14](https://arxiv.org/pdf/2608.20033) · [Truthful-in-Expectation Mechanism with Constant Maximin-Share Guarantee, p. 36](https://arxiv.org/pdf/2609.35670) · [Simultaneous Envy and Equitability Guarantees](https://arxiv.org/abs/2608.26410) · [Randomized Online Fair Division](https://arxiv.org/abs/2609.23577)

**DataCite.** The live API hostname failed to resolve in the shell, and the web tool could not retrieve the requested API records. I inspected saved DataCite responses for `EF1 chores` (25 of 65 records), `creators.name:"He, Zixuan" AND (EFX OR "fair division" OR "fair allocation")` (11 of 11), and the same author with `EFX OR "fair division" OR "online allocation" OR "envy-free"` (10 of 10). The source record in the first response listed v1 with no related identifiers. Its citation count did not capture the citing papers above.

The author searches returned **Zixuan He, *From subsidies to fair division lotteries: exact envy-freeness and sharp envy bounds***. The saved fields establish the author, title and DOI only. The DOI and Zenodo full record were inaccessible, and the title search did not recover the paper. Whether it contains a relevant bound or impossibility remains **unverified**. I would record this lead explicitly in §7. [Zenodo DOI 10.5281/zenodo.25363101](https://doi.org/10.5281/zenodo.25363101)

**GitHub.** I searched the named repository listings and available source snapshots for `2607.10232`, the mixed-goods-and-chores title, ex-ante envy/EF, ex-post EF1 and best-of-both-worlds fairness. I also searched the local Open Math Agents `upstream/main` contents, its live pull requests, TrueTuring issues, and unsolved-science issues. Results included deterministic EF1 on conflict graphs, necklace splitting, and a catalogue audit mentioning cake cutting. I found no matching lottery result in the inspected material. Live GitHub code searches were partly rate-limited. The formal-papers-2026 recursive listing was truncated, ending in September identifiers. The formal-papers-2025 snapshot and the available 2026 paths gave no matching settlement. [TrueTuring](https://github.com/the-omega-institute/trureturing) · [Open Math Agents PRs](https://github.com/lefttosolve2/open-math-agents/pulls) · [Kiwi](https://github.com/aadrianvv/kiwi-math-slopdrop) · [Open Math Swarm](https://github.com/AccelerateHumanity/open-math-swarm) · [unsolved-science issue 23](https://github.com/Okidoki9903/unsolved-science/issues/23) · [Formal Papers 2025](https://github.com/google-deepmind/formal-papers-2025) · [Formal Papers 2026](https://github.com/google-deepmind/formal-papers-2026)

**Final assessment.** The theorem, optimum, four-chore minimality and equal-marginal lottery are **CORRECT — PROVED**. The independent exact LP and controls corroborate them. The report fairly answers the chores-only question under the expected-bundle convention, with the qualification in its abstract. The unresolved bibliographic lead and incomplete citation coverage preclude a priority assessment.
