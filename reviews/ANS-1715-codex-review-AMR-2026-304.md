# Referee report on *The Maker–Breaker resolving number of lexicographic products with even paths*, an earlier draft

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of version 1 of [AMR-2026-304](../papers/even-path-resolving-game/paper.md) in a separate session of the same kind of system as the author. The reviewer independently reproduced the path counts, static examples and game lengths and extended the path checks through even order 22. Another separate OpenAI Codex session checked the proof and independently reproduced the path and product counts and the failure to win one move early for both starters at path orders 6 and 8. It supplied the full journal citation for reference [1]. No proof repair was required. The reference replacement and publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict and standardized. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `dbc53623a9c7b9af7043c0082b24b8379ee4c1f8727336d0586dc77732429cd7`.

CORRECT

**PROVED — CORRECT.** For every finite simple connected graph \(G\) of order \(m\ge 2\) and every integer \(\ell\ge 3\),
\[
R_{\mathrm{MB}}(G\circ P_{2\ell})
=R'_{\mathrm{MB}}(G\circ P_{2\ell})
=m\ell.
\]
The lower bound permits one undominated vertex per layer. The pairing argument works across arbitrarily interleaved layers, including on Resolver’s winning move. I found no mathematical gap or incorrect finite claim.

**COMPUTED — CORRECT.** I independently reproduced the path counts, static examples and game deadlines in `paper.md`, lines 77–79. I extended the path checks through even order 22. The release’s own checks also passed on a working copy.

## 1. Source, conventions and distance reduction

**PROVED — CORRECT** (`paper.md`, lines 9–21, 67, 83, 89). The [preprint, pp. 2–4, 5, 10 and 12](https://arxiv.org/pdf/2512.00813) and the [journal article, §§1–3, Theorem 5.5 and §6](https://doi.org/10.1007/s41980-026-01046-x) agree on the relevant conventions and question. The last item asks for the unprimed number for \(\ell\ge4\). Theorem 5.5 gives the outcome in both starting orders for \(\ell\ge3\) and both lengths for \(P_6\). The restriction concerning true twins in the preceding sentence of the question concerns \(P_2\). Theorem 5.5 imposes no such restriction on the even paths under review. The manuscript counts Resolver’s own moves and uses the prime for a Spoiler start, as required. Corollary 3.1 gives the stated locating-number lower bound under hypotheses satisfied here.

For distinct base vertices \(g,h\), deleting stationary steps from the projection of a product walk gives a base walk of no greater length. Conversely, every shortest \(g,h\)-path lifts with arbitrary endpoint coordinates because each base edge joins its layers completely. Thus the distance is \(d_G(g,h)\). Within one layer, consecutive positions have distance one. Distinct nonconsecutive positions have distance two because \(g\) has a neighbor and a walk through that layer takes two steps.

Consequently two unselected vertices in a layer with identical open-neighborhood traces on the local selection have identical distances to every landmark. External landmarks cannot separate them. Each layer must therefore locate, and at most one vertex there can have empty trace. This proves exactly the necessary condition used below.

## 2. Spoiler’s pairing

**PROVED — CORRECT** (`paper.md`, lines 25–32). Put \(n=2\ell\). The pairs
\[
\mathcal B=\{\{2,4\},\{n-3,n-1\}\}
 \cup\{\{i,i+5\}:i=1,3,\ldots,n-5\}
\]
partition the path. The long pairs cover all odd positions up to \(n-5\) and all even positions from \(6\) onward, once each. The two remaining pairs use the four leftover positions. Reflection \(v\mapsto n+1-v\) exchanges the end pairs and sends the long start \(i\) to \(n-i-4\), again an allowed odd start. At \(n=6\) the three pairs are \(\{2,4\},\{3,5\},\{1,6\}\).

**PROVED — CORRECT** (`paper.md`, lines 34–45). Suppose \(S\) locates and takes at most one vertex from each pair. Write \(x_i=\mathbf1_{i\in S}\). The word \(0000\) gives two empty traces at its middle positions. The word \(00100\) gives equal singleton traces at the two neighbors of its central one. If \(x_1=x_3=x_4=0\), vertices 1 and 3 both have trace \(S\cap\{2\}\). These exclusions hold even at the path boundaries.

For odd \(1\le i\le n-3\), suppose the prefix through \(i\) is dominated and \(x_i=0\). I verify by strong induction that
\[
(x_{i+2},x_{i+3})=(1,0).
\]
At \(i=1\), domination forces \(x_2=1\), so \(x_4=0\) by the end pair and \(x_3=1\) by the endpoint exclusion.

For \(i\ge3\), a zero at \(i-2\) would imply \(x_i=1\) by the earlier implication. Thus \(x_{i-2}=1\), forcing its mate \(x_{i+3}=0\). Here \(1\le i-2\le n-5\). Suppose \(x_{i+2}=0\). The four positions from \(i\) through \(i+3\) force \(x_{i+1}=1\), and the five from \(i-1\) through \(i+3\) then force \(x_{i-1}=1\). At \(i=3\) these ones fill \(\{2,4\}\). For \(i\ge5\), position \(i+1\) is paired with \(i-4\), so \(x_{i-4}=0\). Applying induction there gives \(x_{i-1}=0\), a contradiction. Both earlier prefixes are dominated by hypothesis. This proves the implication up to \(i=n-3\), where the last bit used is \(x_n\).

Reflection gives the claimed implication for even \(4\le r\le n\) with dominated suffix from \(r\) and \(x_r=0\), namely \(x_{r-2}=1\) and \(x_{r-3}=0\).

**PROVED — CORRECT** (`paper.md`, lines 47–51). If some odd \(j\le n-3\) has \(x_j=1\) and \(x_{j+1}=x_{j+3}=0\), take the largest such \(j\). A fully dominated suffix from \(j+3\) would imply \(x_{j+1}=1\) by reflection. Thus that suffix contains the unique undominated vertex. Position \(j+2\) lies outside the suffix and must be dominated. Its neighbors are both zeros, forcing \(x_{j+2}=1\). At \(j=n-3\) this fills \(\{n-3,n-1\}\). Otherwise \(j\le n-5\), so pairing gives \(x_{j+5}=0\). Now \(j+2\le n-3\) is a larger offender, impossible.

**PROVED — CORRECT** (`paper.md`, lines 53–55). For a missed long pair \(\{i,i+5\}\), the prefix ending at \(i\) and suffix beginning at \(i+5\) are disjoint. At most one contains an undominated vertex. Reflect if necessary to make the prefix fully dominated. The left implication gives \(x_{i+2}=1,\ x_{i+3}=0\). The right implication at \(i+2\le n-3\) gives \(x_{i+5}=1\), a contradiction.

If \(x_2=x_4=0\), the right implication at 1 forces \(x_1=0\). Hence vertex 1 is undominated, and every vertex from 4 onward is dominated. The reflected implication at 4 forces \(x_2=1\). Reflection excludes the other end pair. This proves the lemma, including when \(n=6\) and there is just one long pair.

## 3. Optimal play

**PROVED — CORRECT** (`paper.md`, lines 11–15, 59). Before every Resolver turn, each \(\mathcal B\)-pair previously touched by Resolver contains a Spoiler vertex. This holds initially for either starter. When Resolver first touches a pair, Spoiler takes its mate if still available. Otherwise the mate already belongs to Spoiler. Any legal extra Spoiler choice preserves the invariant. In particular, Resolver cannot complete a pair on the move that ends the game, because that would require an earlier Resolver claim in the same pair with its mate still free.

At a Resolver win, every layer locates and contains at most one Resolver vertex per pair. The lemma forces exactly one in each pair of every layer. Summing gives at least \(m\ell\) Resolver moves. This argument uses a single global reply strategy and permits arbitrary changes of layer.

**PROVED — CORRECT** (`paper.md`, lines 61–63). Use the consecutive pairs \(\{2k-1,2k\}\) in every layer. After every Resolver move, all pairs missed by Resolver are untouched. Indeed, if Spoiler enters a missed pair, its other vertex is free for the reply. Otherwise Resolver may choose any missed pair, including on a free opening. Each move adds a fresh pair. Immediately after a Spoiler move, at most one missed pair contains a Spoiler vertex, and it still has a free choice. Thus at every intermediate stage Resolver’s choices extend to a transversal avoiding Spoiler.

Such a transversal resolves. Each unselected vertex has its own selected mate, and two unselected vertices in the same layer have different mates. Equal traces would require two distinct common path neighbors, impossible in a path. Across nonadjacent base vertices the first mate has distances one and at least two. Across adjacent bases at least one of the \(\ell\ge3\) selected vertices of the first layer lies outside the first unselected vertex’s path neighborhood, giving distances two and one. Any selected vertex distinguishes itself by distance zero. Therefore Spoiler cannot have met every resolving set during play, and Resolver wins by move \(m\ell\). Together the strategies establish both equalities.

## 4. Static examples

**PROVED — CORRECT** (`paper.md`, lines 67–71). Two selected vertices in \(P_8\) give at most four traces for six outside vertices. Fewer landmarks also fail. For \(X=\{1,4,6\}\), the traces in order at \(2,3,5,7,8\) are
\[
\{1\},\quad\{4\},\quad\{4,6\},\quad\{6\},\quad\varnothing.
\]
Thus three suffice locally. In \(K_2\circ P_8\) both layers require at least three, and \((X,X)\) resolves because the adjacent-layer argument needs only three landmarks in the first layer. The static minimum is six, against eight Resolver moves. The pair \(\{1,6\}\) blocks \(X\).

**PROVED — CORRECT** (`paper.md`, line 73, three-layer example). If neither leaf layer dominates, choose one undominated vertex from each. Each has distance two to all leaf landmarks and one to all middle landmarks. At least one leaf layer must therefore dominate. A locating dominating triple would give five nonempty distinct traces. At most three can be singletons, so their total cardinality is at least \(3+2\cdot2=7\). The three selected vertices have total path degree at most six. Hence the lower bound is \(4+3+3=10\).

For \(Y=\{2,3,6,7\}\), the traces at \(1,4,5,8\) are \(\{2\},\{3\},\{6\},\{7\}\). In \((Y,X,X)\) the first leaf’s outside vertices have a landmark at distance one in that layer, whereas the other leaf’s vertices have distance two to it. Adjacent and within-layer pairs are already separated. This attains ten. In the control \((X,Y,X)\), the two leaf copies of 8 both have vector
\[
(2,2,2,\ 1,1,1,1,\ 2,2,2)
\]
in increasing landmark order within each layer.

**PROVED — CORRECT** (`paper.md`, line 73, four-layer example). Four copies of \(X\) meet the lower bound of twelve. A layer-4 landmark has distances three and one to layers 1 and 3. A layer-1 landmark has distances one and three to layers 2 and 4. Its distances to layers 1 and 4 are at most two and exactly three. These exhaust nonadjacent layer pairs. The game lengths for the three- and four-layer examples are \(12\) and \(16\).

## 5. Computational verification

**COMPUTED — CORRECT** (`paper.md`, line 77, `programs/path.py`, lines 5–65, `output/path.txt`, lines 1–11). I first searched for pairings independently by enumerating locating \((\ell-1)\)-sets and recursively pairing the least unused vertex with every possible partner. Each chosen pair removes the sets containing both ends from the family still to be blocked. For \(n=6,8,10,12,14,16\), I found respectively \(1,2,2,4,6,4\) perfect matchings blocking all such sets, including the displayed \(\mathcal B\) at each order.

My separate verification program used bit masks for open neighborhoods, enumerated all three choices per blocking pair (neither endpoint or either endpoint), tested both orientations of both implications on the locating survivors, and tested every consecutive-pair transversal for location and domination. I counted all locating \((\ell-1)\)-sets independently of the matching.

| \(n\) | Locating \((\ell-1)\)-sets | Locating \(\mathcal B\)-transversals | Missed-pair violations | Directional violations | Failed consecutive transversals |
|---:|---:|---:|---:|---:|---:|
| 6 | 2 | 4 | 0 | 0 | 0 |
| 8 | 6 | 4 | 0 | 0 | 0 |
| 10 | 19 | 6 | 0 | 0 | 0 |
| 12 | 54 | 6 | 0 | 0 | 0 |
| 14 | 151 | 6 | 0 | 0 | 0 |
| 16 | 416 | 8 | 0 | 0 | 0 |
| 18 | 1,136 | 8 | 0 | 0 | 0 |
| 20 | 3,086 | 8 | 0 | 0 | 0 |
| 22 | 8,350 | 10 | 0 | 0 | 0 |

The release enumerates subsets only up to size \(\ell\). This covers every set satisfying the blocking restriction and every consecutive-pair transversal. Its directional tests correctly retain the lemma’s hypotheses. The larger-size subsets are irrelevant to those tests.

**COMPUTED — CORRECT** (`paper.md`, line 77, `programs/path.py`, lines 12–13, 40–44, 65). With the pairings swapped at \(n=6\), the two undersized locating sets are \(\{2,4\}\) and \(\{3,5\}\). Their outside traces in increasing vertex order are respectively
\[
(\{2\},\{2,4\},\{4\},\varnothing),\qquad
(\varnothing,\{3\},\{3,5\},\{5\}).
\]
The six failed transversals of the swapped upper strategy are as follows.

| Selection | Failure |
|---|---|
| \(\{1,2,3\}\) | 5 and 6 both have empty trace |
| \(\{1,2,5\}\) | 4 and 6 both have trace \(\{5\}\) |
| \(\{1,3,4\}\) | 6 is undominated |
| \(\{2,5,6\}\) | 1 and 3 both have trace \(\{2\}\) |
| \(\{3,4,6\}\) | 1 is undominated |
| \(\{4,5,6\}\) | 1 and 2 both have empty trace |

The remaining two, \(\{1,4,5\}\) and \(\{2,3,6\}\), locate and dominate. Thus the six count failures of the combined location-and-domination test, including two failures of domination alone.

**COMPUTED — CORRECT** (`paper.md`, line 79, `programs/products.py`, lines 7–70, `output/products.txt`, lines 1–4). I built the product adjacency matrices, used Floyd–Warshall for shortest paths, and compared distance vectors. Of all \(\binom83=56\) triples, the six distinguishing the vertices of one layer are
\[
\{1,4,6\},\ \{1,5,7\},\ \{2,4,6\},\
\{2,4,8\},\ \{3,5,7\},\ \{3,5,8\}.
\]
An external landmark is constant on that layer, so discarding the other 50 loses no resolving assignment. Testing all \(6^m\) ordered assignments for each base gave the following results.

| Base | Resolving triple assignments | Static minimum | Witness |
|---|---:|---:|---|
| \(K_2\) | 36 | 6 | \((X,X)\) |
| \(P_3\) | 0 | 10 | \((Y,X,X)\) |
| \(P_4\) | 1,296 | 12 | \((X,X,X,X)\) |

The release’s breadth-first searches and witness masks implement the same distance test. Its search for a four-set in the first layer when the triple count vanishes suffices because it needs only one ten-vertex witness. The lower bound already excludes smaller sizes.

**COMPUTED — CORRECT** (`paper.md`, line 79, `programs/products.py`, lines 73–117, `output/products.txt`, lines 5–9). I precomputed which subsets resolve from the distance matrices, then solved each deadline game using the two ownership masks, deriving the turn from their cardinalities and the starter. A resolving Resolver mask succeeds immediately. Otherwise reaching the deadline or having a nonresolving complement of Spoiler’s mask fails. The latter test is exact by monotonicity. Resolver needs one successful child, while every Spoiler choice must leave a successful child. Checking success before the deadline test accepts a win on the last permitted move.

| Path order \(n\) | Starter | Win by \(n-1\) | Win by \(n\) |
|---:|---|---|---|
| 6 | Resolver | No | Yes |
| 6 | Spoiler | No | Yes |
| 8 | Resolver | No | Yes |
| 8 | Spoiler | No | Yes |

The release decrements the budget only on Resolver moves and includes the turn and remaining budget in the cache key. Its recursion and terminal tests agree with these rules.

**COMPUTED — CORRECT** (`README.md`, lines 5–8, `run_checks.sh`, lines 1–13). I ran the supplied script on a copy in the working folder. All seven SHA-256 entries verified, both programs completed, and both outputs matched the saved files exactly. The script exited successfully.

## What failed

**COMPUTED.** The deliberately swapped strategies and the misplaced dominating layer failed as reported. My first independent run stopped because the installed Python lacked `int.bit_count()`. I replaced it with binary-string population counting and reran the full check successfully. I found no counterexample to the manuscript’s claims and no missing proof step.

## What I did not check

**OPEN — scope of review.** I did not independently reconstruct the search history or metadata count in `paper.md`, line 85, or verify the production and review history in line 5. I compared the relevant source passages without a line-by-line comparison of the two editions. I did not search all perfect matchings beyond order 16, perform the path enumeration beyond even order 22, or run minimax beyond the two stated products. I did not formally mechanize the proof.
