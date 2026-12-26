# ANS-1022 — Bounded-Density Vertex Deletion parameterized by feedback edge number

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report has the reduction, the membership proof and the algorithm of [AMR-2026-191](../papers/bounded-density-vertex-deletion-feedback-edge/paper.md); it is not a review of it. The published text rewrites the proofs, and Section 7 there checks the reduction with separate programs. The programs named in the report are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `fd3bdc23bd6f635aff75d6207c07476cbdc9a3b044e6108d920ce02f8bfeab54`.

## PROVED — Classification

**Bounded-Density Vertex Deletion is W[1]-complete parameterized by the feedback edge number \(f\).** Hardness holds for \(0<\tau<1\), even on simple graphs of maximum degree three. The reduction uses \(\tau=1-1/c\) with integral \(c\).

For \(f+c\) the problem is FPT. For \(f+k\) the proof below gives W[1] membership. The hardness construction uses an unbounded deletion budget for a fixed number of bins, so it leaves the \(f+k\) classification unresolved.

The construction uses the two-bin subset-sum idea from Section 4 of Hanaka, Lampis, Vasilakis, and Yoshiwatari. The source problem is their Restricted Unary Bin Packing, Theorem 3. The main step is a path made of many consecutive blocks of order \(c+1\). Each block forces one deletion even if both hubs are deleted. The possible deletion positions shift gradually between blocks, allowing the two hubs together to receive an arbitrarily small fraction of \(c\). [Parameterized Vertex Integrity Revisited, Section 4 and Appendix A](https://arxiv.org/pdf/2402.09971v2)

## 1. PROVED — The threshold below one

Assume \(0\le \tau<1\) and put

\[
c=\left\lfloor\frac1{1-\tau}\right\rfloor.
\]

A graph satisfies the density bound on every nonempty subgraph if and only if it is a forest with each component of order at most \(c\).

Indeed, a cycle has density one. A tree of order \(s\) has density \(1-1/s\), which is at most \(\tau\) exactly when \(s\le c\). Conversely, every nonempty subgraph of such a forest is a union of trees of order at most \(c\), and its density is the vertex-count-weighted average of their densities. This also covers isolated vertices. The empty graph satisfies the bound.

In the reduction, a path vertex of positive integer weight \(w\le c\) means an ordinary vertex with a pendant path of \(w-1\) new vertices attached to it. The ordinary vertex is called the **spine vertex**. When it survives with its pendant path, it contributes \(w\) vertices to its component. When it is deleted, its pendant path forms a separate component of order at most \(c-1\).

## 2. PROVED — A path realizing a prescribed set of splits

Let

\[
S=\{0=s_0<s_1<\cdots<s_{r-1}=T\},\qquad T\ge1,\qquad c\ge 2T.
\]

We construct a path with pendant paths, to be joined at its left and right ends to two external hubs. Write \(d\) for the number of blocks constructed below.

The gadget has these properties.

1. Every feasible deletion set uses at least \(d\) vertices inside the gadget, even when both hubs have been deleted.
2. With exactly \(d\) deletions, one can normalize the solution to delete one spine vertex per block. The two ends are then disconnected.
3. Subject to the internal components having order at most \(c\), the possible contributions to the left and right hubs after normalization are exactly

   \[
   \boxed{\{(s_i,T-s_j):0\le j\le i<r\}.}
   \]

In particular, every allowed split \((s,T-s)\) is attainable, and every attainable pair dominates an allowed split coordinatewise.

### Construction

A row is a strictly increasing list of integer boundaries

\[
0=p_0<p_1<\cdots<p_r=c+1.
\]

Its block consists of \(r\) consecutive spine vertices indexed from \(0\) through \(r-1\), with weights

\[
w_i=p_{i+1}-p_i.
\]

Every block has total order \(c+1\). Since \(r\ge2\), every weight is between \(1\) and \(c\).

The first and last rows are respectively

\[
A=(0,s_1,\ldots,s_{r-1},c+1)
\]

and

\[
B=(0,c+1-T+s_0,\ldots,c+1-T+s_{r-2},c+1).
\]

Start with \(A\). For \(i=r-1,r-2,\ldots,1\), increase boundary \(i\) by one repeatedly until it reaches \(B_i\), recording a new row after every unit increase. Include the initial row. Concatenate all the corresponding blocks by joining consecutive spine ends.

This is well defined since

\[
B_i-A_i=c+1-T-(s_i-s_{i-1})\ge c+1-2T\ge1.
\]

When boundary \(i\) moves, its right neighbor is already at its final position and its left neighbor is still at its initial position. Thus every recorded row is strictly increasing. The number of blocks is

\[
d=1+\sum_{i=1}^{r-1}(B_i-A_i)
  =1+(r-1)(c+1-T)-T.
\]

The expanded gadget has exactly \(d(c+1)\) vertices.

### Why the budget is forced

Each block, including its pendant paths, is a connected graph on \(c+1\) vertices. These blocks are vertex-disjoint. Leaving any one untouched violates the component bound, irrespective of deletions outside it.

With exactly one deletion in a block, a deletion on a pendant path can be replaced by deletion of its spine vertex. The restored pendant path becomes isolated and has order at most \(c-1\). Everywhere else the replacement only removes vertices or connections from the surviving components. This proves the normalization, including when the block is at a hub.

### Why the choice propagates

Suppose consecutive rows are \(p,q\), and the deleted indices are \(i,j\), respectively. The intervening component, counting an empty gap as zero, has order

\[
(c+1-p_{i+1})+q_j.
\]

It fits exactly when \(q_j<p_{i+1}\). Since boundaries never decrease, \(j\ge i+1\) implies \(q_j\ge p_{i+1}\). If \(j\le i\), then \(q_j\le q_i<p_{i+1}\). For the last strict inequality, either \(q_i=p_i\), or boundary \(i\) moved by one and strict increase of the new row gives \(q_i<q_{i+1}=p_{i+1}\).

Consequently, the feasible index sequences are precisely the weakly decreasing ones. The first index \(i\) gives prefix order \(A_i=s_i\), and the last index \(j\) gives suffix order \(c+1-B_{j+1}=T-s_j\). Every \(j\le i\) is realizable because there are at least two rows and a decrease of any size is allowed. This proves all three properties.

The capacity count for two cuts misses the effect of the intervening blocks. Here the first row can have all its internal boundaries near zero and the last row can have all of them near \(c+1\). The exact budget prevents hub deletion throughout this shift.

## 3. PROVED — Hardness by feedback edge number

Use Restricted Unary Bin Packing with \(b\) bins. Each positive unary item has two specified eligible bins. Let \(M\) be the total item size. The equal-load target is \(B=M/b\), as in the source reduction. Reject immediately if \(b\nmid M\), and handle the empty instance directly. Equivalently, the construction works with a common upper capacity \(B\) by taking \(c\) sufficiently large for both \(B\) and \(M\). [Hanaka et al., Theorems 3 and 5](https://arxiv.org/pdf/2402.09971v2)

For each unordered pair \(u<v\) with at least one item, let \(T_{uv}\) be the total size of its items and \(S_{uv}\) their set of subset sums. Compute these sets by the usual Boolean subset-sum recurrence, starting at \(\{0\}\) and replacing \(S\) by \(S\cup(S+a)\) for each item \(a\). Unary encoding makes this polynomial.

Choose

\[
c=2M+b+1,\qquad \tau=\frac{c-1}{c}.
\]

For each bin construct a disjoint path on \(c-B\) vertices, called its hub. For each nonempty pair \(u<v\), construct the gadget of Section 2 for \(S_{uv}\) and \(c\), joining its left end to hub \(u\) and its right end to hub \(v\). At each hub use distinct attachment vertices for all incidences. There is room because \(c-B\ge b\). Set

\[
k=\sum_{u<v:\,T_{uv}>0}d_{uv}.
\]

The graph is simple and has maximum degree at most three. Each spine vertex has at most two spine or hub neighbors and at most one pendant-path neighbor. Each hub vertex has at most two path neighbors and at most one gadget neighbor.

### Forward implication

Given a packing, let \(s\in S_{uv}\) be the total assigned to \(u\) from pair \(u,v\). In every block of that gadget delete the spine vertex of the same index corresponding to \(s\). By Section 2 the contributions are \(s,T_{uv}-s\), and all intervening components fit.

Each hub component has order at most \(c-B+B=c\). All gadgets have been cut, so no two hubs are connected. Each hub component is a tree with pendant trees, and the other components are trees as well. The solution uses exactly \(k\) deletions.

### Reverse implication

Every block forces one deletion. The budget therefore leaves all hubs intact and gives exactly one deletion per block. Normalize as in Section 2.

A gadget with first and last indices \(i\ge j\) contributes \(s_i\) to \(u\) and \(T_{uv}-s_j\) to \(v\). Assign to \(u\) any subset witnessing \(s_i\) and to \(v\) its complement. The loads of this assignment satisfy

\[
s_i=s_i,\qquad T_{uv}-s_i\le T_{uv}-s_j.
\]

Thus each bin receives at most the actual contribution to its hub. Its hub already has \(c-B\) vertices, so the bin receives at most \(B\). The item groups are disjoint and cover all items. This gives a packing.

For the equal-load version, summing the capacities also shows that every bin is full and every gadget has \(i=j\).

### Parameter and size bounds

Write \(m'\) for the number of nonempty pairs. Removing one joining edge per gadget leaves a forest, so

\[
f\le m'\le \binom b2.
\]

The pendant paths and the lengths of the gadgets do not affect this bound. Since \(r\le T_{uv}+1\), each gadget has \(O((T_{uv}+1)c^2)\) vertices. The total output size is polynomial in the unary instance size, with isolated unused bins removable or handled directly.

This proves W[1]-hardness by \(f\), even with maximum degree three. It also explains the parameter limitation of the construction. The budget counts every intermediate row, and \(d_{uv}\) can grow with the unary item sizes for a fixed bin count.

## 4. PROVED — An independent source reduction for the split constraints

For completeness, one can derive the required hardness of the split constraints directly from **Multicolored Clique**. This avoids relying on the details of the restricted bin-packing theorem.

Consider a directed graph in which each arc \(e\) must take a value \(z_e\) from a specified finite set of nonnegative integers. Require conservation at every vertex,

\[
\sum_{e\text{ out of }v}z_e=\sum_{e\text{ into }v}z_e.
\]

We first encode a clique and then implement these equations with the same paths.

Let there be \(h\ge2\) nonempty color classes, \(N\) vertices labeled distinctly by \(1,\ldots,N\), and \(d_0=h-1\). We may reject if a pair of colors has no edge. Put

\[
L=(h+2)N^2+1,\qquad a(t)=Lt+t^2.
\]

Use a node \(C_i\) for each color, a node \(P_{ij}\) for each pair of colors, and a common node \(R\). The arcs and their allowed sets are as follows.

| Arc | Allowed values |
|---|---|
| \(R\to C_i\) | \(d_0a(t)\) for vertices \(t\) of color \(i\) |
| \(C_i\to P_{ij}\) and \(C_j\to P_{ij}\) | \(a(t)\) for vertices of the respective tail color |
| \(P_{ij}\to R\) | \(a(t)+a(u)\) for edges \(tu\) between colors \(i,j\) |

At \(C_i\), conservation says that \(d_0\) chosen labels \(t_1,\ldots,t_{d_0}\) satisfy

\[
\sum_\ell a(t_\ell)=d_0a(t)
\]

for some label \(t\) of that color. The sums of squares on both sides are less than \(L\), so comparison modulo \(L\) and then division give \(\sum t_\ell^2=d_0t^2\) and \(\sum t_\ell=d_0t\). Hence \(\sum(t_\ell-t)^2=0\). All occurrences choose the same vertex.

At \(P_{ij}\), equality of two pair sums of codes gives equality of the sums and the sums of squares of the two labels, again by the choice of \(L\). These determine the product and hence the unordered pair. Thus the selected vertices are adjacent. Conversely, a multicolored clique gives a conserved assignment, including at \(R\) by summing the other equations.

For an arc with minimum \(m_e\) and maximum \(M_e\), use the shifted set \(S_e=\{z-m_e\}\) and \(T_e=M_e-m_e\). A constant arc needs no path. For each nonconstant arc, the gadget contributes \(z-m_e\) at the tail and at least \(M_e-z\) at the head, with equality available. Give node \(v\) the capacity

\[
B_v=\sum_{e\text{ into }v} M_e-\sum_{e\text{ out of }v}m_e.
\]

A negative capacity implies infeasibility by conservation and the arc bounds. Choose \(c\) larger than twice the sum of all arc maxima plus the number of arcs plus one, and use hub paths of order \(c-B_v\). Constant arcs are included in the formula for \(B_v\) and contribute zero shifted load.

Under exact splits, the load at \(v\) is

\[
B_v+\sum_{e\text{ out of }v}z_e-\sum_{e\text{ into }v}z_e.
\]

The upper bounds therefore imply conservation, since the imbalances sum to zero. For a general feasible gadget solution, replace each pair of contributions by the dominated exact split from Section 2, preserving all upper bounds. The converse follows from the constant-index cuts.

There are \(h+3\binom h2\) arcs. All values are polynomially bounded in \(h,N\) with an absolute exponent, and the construction of Section 3 applies with the node-specific capacities just given. This is a direct parameterized reduction from Multicolored Clique.

## 5. PROVED — W[1] membership and the \(f+c\) algorithm

Here is a common decomposition for both upper bounds. Let \(n=|V(G)|\), and cap \(c\) at \(n\) for nonempty input graphs. Below one, every surviving component must be a tree of order at most \(c\).

### 5.1 Removing pendant trees

Take the 2-core by repeatedly peeling vertices of degree at most one. The vertices outside it form trees attached at at most one core vertex each, together with separate tree components. Indeed, a cycle or a path between two core attachments would survive the peeling.

Process these trees from the leaves toward the core. At an off-core vertex \(v\), add one to the orders of the surviving child pieces incident to \(v\). If this exceeds \(c\), delete \(v\), charge one to the budget and pass zero upward. Otherwise pass the sum upward.

To justify this rule, work inductively after all earlier greedy deletions have been fixed. When the sum exceeds \(c\), the connected set consisting of \(v\) and the surviving child pieces requires a deletion. If a solution keeps \(v\), replace one deletion in this set by deletion of \(v\). Each child piece before further deletions already has order at most \(c\), and all external connections of the set go through \(v\). The exchange is feasible. At the root of a separate tree, a final piece of order at most \(c\) needs no further action.

Give each core vertex weight one plus the orders passed to it. A core vertex of weight greater than \(c\) can be forced into the solution by the same argument. For any remaining core vertex, a deletion in one of its attached pieces can be replaced by deletion of the core vertex, restoring that piece. Its order is at most \(c\). Thus the remaining problem is a weighted core problem with unit deletion costs and component weight bound \(c\). All cycles lie in the core.

Keep the original core topology for the next step and mark forced core vertices as required deletions. This avoids creating new branch vertices during preprocessing.

### 5.2 A bounded number of paths

In each core component take all vertices of degree at least three as hubs. In a pure cycle choose one arbitrary vertex as a hub. The remaining structure consists of chains between hubs, possibly returning to the same hub, with pairwise disjoint internal vertices. A direct edge has an empty interior.

For a connected core component of feedback edge number \(f_i\),

\[
\sum_v(\deg(v)-2)=2f_i-2.
\]

Hence a component with branching has at most \(2f_i-2\) hubs. Suppression of degree-two vertices preserves the cycle rank, so its chain count is the number of hubs plus \(f_i-1\). A pure cycle contributes one hub and one chain. In total there are \(O(f)\) hubs and chains.

If forced core deletions occur inside chains, one may simply allow only path solutions containing these required vertices. Their weights can be ignored when deleted. Equivalently, one can include every forced core deletion in the fixed budget before computing the minimum number of further internal deletions on each chain.

### 5.3 Polynomial tables for individual chains

For each chain \(e\), compute the minimum number \(t_e\) of internal deletions needed when both hubs are absent, counting required internal deletions. For each possible number \(q\) of internal deletions, record the feasible outcomes:

- for \(q=0\), the total weight of the unbroken interior, provided it fits and contains no required deletion,
- for \(q>0\), the pair \((x,y)\) of surviving prefix and suffix weights, requiring that every intervening run and both end runs have weight at most \(c\).

These tables are polynomial in \(n\). For example, use a directed acyclic graph on the possible deletion positions, together with sentinels before and after the chain. An arc from \(i\) to \(j>i\) is allowed if the open interval has weight at most \(c\) and contains no required deletion. A path between sentinels describes exactly the deleted positions. A dynamic program recording the number of deletions and the first and last deleted positions suffices. Prefix sums give the two end weights. Empty interiors are handled by the direct sentinel arc.

For any deletion set, restricting to the interior of a chain gives a feasible solution when its hubs are removed. Consequently \(\sum_e t_e\) is a lower bound on the remaining cost. Deleting every hub and using all the chain minima is feasible. If the remaining budget is \(K\) and there are \(H\) hubs, we can reject for \(K<\sum_e t_e\) and accept for \(K\ge\sum_e t_e+H\). In all other cases,

\[
0\le K-\sum_e t_e<H.
\]

This bound removes the dependence on a potentially large input budget from the number of guesses.

### 5.4 Guessing the topology

Enumerate the deleted hubs, respecting forced deletions, and for each chain guess \(q_e=t_e+\delta_e\) with \(\delta_e\ge0\). The number of deleted hubs plus \(\sum_e\delta_e\) must be at most \(K-\sum_e t_e\). There are \(f^{O(f)}\) possibilities, using a constant bound for small \(f\).

For each guess, form the multigraph on surviving hubs with an edge for each uncut chain with both hubs surviving. Reject if it contains a cycle, including a loop or a pair of parallel edges forming a cycle. The surviving graph is a forest exactly when this test succeeds, since every other piece is a tree attached at most once or a detached path with attached trees.

For each tree of this multigraph, sum its hub weights and all incident uncut interior weights, counting each such interior once. An uncut chain with one deleted hub contributes its entire interior to the surviving end. An uncut chain with both hubs deleted is detached. For each cut chain, add its prefix and suffix to the components of the corresponding surviving hubs, ignoring ends at deleted hubs. If both ends belong to the same component, both contributions count there.

The remaining problem is to select one table entry per cut chain such that every component sum is at most \(c\). Necessity follows from the decomposition. Conversely, witnesses for the selected table entries have disjoint interiors and glue to precisely the tested components, giving sufficiency.

### 5.5 Two consequences

**FPT for \(f+c\).** Each cut chain has at most \((c+1)^2\) distinct pairs. Enumerate them for the \(O(f)\) chains and check the sums. This gives time

\[
(f+1)^{O(f)}(c+1)^{O(f)}n^{O(1)}.
\]

**W[1] membership for \(f\) alone.** For each topology guess make a finite constraint satisfaction instance. Give each cut chain a variable with domain its table of pairs. For each component, order its incident contributions and use a sequence of partial-sum variables in \(\{0,\ldots,c\}\), starting at the fixed weight found above. Reject an excessive fixed weight. Each update relates the old sum, the chain choice, and the new sum by addition of the appropriate coordinate. The same chain variable can appear twice for a component. There are \(O(f)\) variables and constraints, each of arity at most three, with polynomial-size explicitly enumerable relations.

Reduce this instance to Clique by creating one color class per constraint, with a vertex for every satisfying local assignment. Join vertices from distinct classes exactly when their assignments agree on all shared variables. A clique meeting every class once is equivalent to a consistent global assignment. Add trivial classes to make the target clique size common to all guesses and at least two, then take the disjoint union of their graphs. A target clique must lie in a single guess. The construction has size \(g(f)n^{O(1)}\) and target size \(O(f+1)\).

This proves membership for \(\tau<1\), and also for the combined parameter \(f+k\).

### 5.6 Thresholds at least one

For completeness, the remaining thresholds admit a direct FPT algorithm. The branching-vertex argument for \(\tau>1\) also appears in the discussion after Theorem 2.10 of the source paper. [On the Parameterized Complexity of Bounded-Density Vertex Deletion](https://arxiv.org/pdf/2606.26012v1)

For \(\tau\ge1\), a violating subgraph can be stripped of vertices of degree at most one while retaining a violation. Removing such a vertex decreases \(|E|-\tau |V|\) by at most zero. It follows that pendant trees can be ignored, and pure cycles satisfy the bound.

In the other core components, every violating subgraph of minimum degree at least two that contains an internal chain vertex contains the entire chain and both hubs. Thus an internal deletion can be replaced by deletion of one of its hubs. More explicitly, any minimum-degree-two violation after this replacement would avoid the restored internal vertex, since the chosen hub is absent, and would already have existed before the replacement.

Enumerate the subsets of branching hubs within budget. To test a guess, enumerate subsets of the surviving hubs and of the full chains between them. Count the selected hubs plus the internal vertices of the selected chains, and the edges of those chains. Every tested nonempty choice is a subgraph, and any violation has a minimum-degree-two witness among the choices. This takes \(2^{O(f)}n^{O(1)}\) time. For a negative threshold, if allowed, every surviving singleton violates the bound, so the decision is immediate.

Together with Section 3, this proves the stated classification over the full threshold range.

## 6. COMPUTED — Finite checks

I ran two checks in the working directory.

- **2,044 path instances.** For every \(1\le T\le9\), every subset of \(\{0,\ldots,T\}\) containing both endpoints, and every \(c\in\{2T,2T+1,2T+2,2T+3\}\), I constructed the rows by unit moves. A vertex-by-vertex dynamic program on the weighted spine gave minimum deletion count exactly \(d\). A separate enumeration of transitions using the actual intervening weights gave exactly the predicted endpoint relation in all cases, covering **38,908 distinct endpoint pairs** summed over instances.
- **2,142 bin-packing instances.** I used two through four bins, one through four items, sizes one through three, all unordered pairs of distinct eligible bins, and all item multisets in that range with total divisible by the bin count. I compared exhaustive item assignment with the feasible hub loads obtained by composing the constructed row transitions at \(c=2M+1\). Both tests accepted **298** instances and disagreed on **zero**. This second check used the weighted path representation and the load equations.

The construction and proofs above are independent of these finite checks.

## 7. Scope and sources

The main parameter question is settled by the reduction. The distinction for \(f+k\) arises because the number of rows is part of the deletion budget. The \(f+c\) algorithm bounds the number of distinct end loads directly.

The cited source for the open question is the conclusion on page 14 of [Raupach, Breitkopf, Herrmann, and Nichterlein, arXiv:2606.26012v1](https://arxiv.org/pdf/2606.26012v1). I verified the restricted packing statement and the related construction in [Hanaka, Lampis, Vasilakis, and Yoshiwatari, arXiv:2402.09971v2](https://arxiv.org/pdf/2402.09971v2). I could retrieve the abstract of the [follow-up](https://arxiv.org/abs/2610.20395), but the web reader failed to retrieve its versioned PDF and HTML, so I could not independently verify the page-14 wording. The proof uses no result from that follow-up.
