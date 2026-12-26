# Feedback vertex set hardness for \(s\)-Club Cluster Edge Deletion

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is the answer to the task of choosing an open question and settling it. It is the source of the reduction in [AMR-2026-169](../papers/s-club-cluster-edge-deletion-fvs/paper.md), not a review of it. The programs it mentions are not included. In this copy every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `7dca9dd2469e537d72a06a4444a07783073cb0be978b2f936219b5b3222ec736`.

**Source and question.** Ajinkya Gaikwad, [arXiv:2510.07065v5, §8, p. 47, “Future directions”](https://arxiv.org/pdf/2510.07065#page=47), unnumbered, feedback vertex set clause.  
**PROVED.** \(s\)-Club Cluster Edge Deletion is **W[1]-hard parameterized by \(\mathrm{fvs}(G)\) alone**, even on connected simple graphs with a feedback vertex set supplied. Thus an exact FPT algorithm for this parameter would imply \(\mathrm{FPT}=\mathrm{W[1]}\).  
**COMPUTED.** Exhaustive selection checks on 4,698 small colored graphs, explicit graph-distance checks on 90 of them, and 116,042 additional distance comparisons. Two deliberately weakened constructions gave false positives.  
**Length and dependencies.** The proof takes about three pages. It uses the W[1]-hardness of Multicolored Clique and elementary shortest-path and counting arguments.  
**Prior-work limitation.** Direct DataCite and GitHub index access failed. The accessible searches are detailed below. I claim no novelty.

## 1. The question and the answer

Gaikwad writes in the final paragraph of §8:

> Other promising directions include exploring parameterizations by feedback vertex set, modular width, or feedback edge set, and investigating the existence of polynomial kernels under the combined parameter \((s+k)\)— a question that remains open [20].

The feedback vertex set case is also marked open in Figure 1. Given a finite simple undirected graph \(G\) and integers \(s\ge 1\) and \(k\ge 0\), the question is whether some \(F\subseteq E(G)\), \(|F|\le k\), makes every connected component of \(G-F\) have diameter at most \(s\). Distances are measured **inside the resulting component**. The parameter is the minimum number of vertices whose removal leaves a forest. Both \(s\) and \(k\) may vary freely. [Source, definitions and parameter diagram](https://arxiv.org/pdf/2510.07065#page=7)

The proof encodes each color choice by two complementary integer thresholds. A separate item for each input edge can survive only if its two endpoints agree with those thresholds. The graph realizes all the comparisons using a bounded number of shared vertices. Deleting these vertices leaves a collection of trees.

## 2. COMPUTED — tests before the proof

I used `check.py` and `check_distances.py` in the working folder. The first program enumerated every subset of the possible edges between different colors, using the indicated number of labeled vertices per color. It compared direct enumeration of colorful cliques with the maximum score over all pairs of threshold prefixes, including empty prefixes. For the explicit graph checks it padded one-vertex classes to two with isolated choices, constructed the unweighted paths, ran breadth-first search from every tip, checked the core-distance bounds and the compatibility matrix, and searched for a compatible set of the required weight after grouping identical copies.

| Colors | Vertices per color before padding | Graphs | Yes by direct enumeration | Explicit graph checks |
|---:|---:|---:|---:|---:|
| 2 | 1 | 2 | 1 | 2 |
| 2 | 2 | 16 | 15 | 16 |
| 2 | 3 | 512 | 511 | 0 |
| 3 | 1 | 8 | 1 | 8 |
| 3 | 2 | 4,096 | 2,397 | 0 |
| 4 | 1 | 64 | 1 | 64 |
| **Total** | | **4,698** | **2,926** | **90** |

The second check used all \(2\le r,n\le5\), all threshold types and all possible edge types. It compared the minimum two-link length through the hubs against the intended compatibility predicate for every unordered pair of types, including two copies of the same type. All **116,042** comparisons agreed.

**Failing controls.** Shortening the links to the common connectivity hub from \(3n\) to \(2n\) made the empty two-color instance with two choices per color pass. It also made a three-color instance with just the two edges \((1,0)(2,0)\) and \((2,0)(3,0)\) pass. Both lack a colorful clique. These controls expose the need to keep the connectivity paths longer than the comparison threshold permits.

The initial tests also caught a negative deletion budget on undersized instances and an erroneous comparison between thresholds belonging to different colors. The multiplicity and the unrestricted pair rows below incorporate the corrections. The computations check the selection and metric constructions. The argument for arbitrary edge deletions is given in full below.

## 3. PROVED — reduction from Multicolored Clique

Let the input be a simple \(r\)-partite graph with \(r\ge2\) colors and \(n\ge2\) vertices in each color, numbered \(0,\ldots,n-1\). We seek a clique containing one vertex of each color. Equal class sizes and the lower bound on \(n\) follow by padding with isolated vertices. The standard hardness also follows directly from parameterized Clique by making \(r\) colored copies of the vertex set and joining copies in different colors exactly when their originals are adjacent. [Multicolored Clique as a W[1]-complete starting problem](https://arxiv.org/pdf/1511.05546#page=11)

Put
\[
p=\binom r2,\qquad m=|E|,\qquad M=m+p+1.
\]

### 3.1. Encode the choices by pairwise compatibility

Make \(2r+1\) groups of items, named \(L_i,R_i\) for \(1\le i\le r\), and \(E_*\).

* In each \(L_i\) and \(R_i\), put \(M\) distinct copies of each integer \(t\in\{0,\ldots,n-1\}\).
* In \(E_*\), put one item for each input edge.

All pairs of distinct items are compatible except as restricted by the following rules.

1. \(L_i(t)\) and \(R_i(u)\) are compatible exactly when \(t+u\le n-1\).
2. If edge \(e\) has endpoint \(a\) in color \(i\), its item is compatible with \(L_i(t)\) exactly when \(t\le a\), and with \(R_i(u)\) exactly when \(u\le n-1-a\).

In particular, all edge items are mutually compatible. An edge imposes no condition on colors it misses. Let
\[
N=2rnM+m,\qquad Q=r(n+1)M+p.
\]

**Claim.** There are at least \(Q\) pairwise compatible items if and only if the input has a colorful clique.

**Proof.** Given a clique with choices \(a_i\), take every copy of each \(L_i(t)\) with \(t\le a_i\) and each \(R_i(u)\) with \(u\le n-1-a_i\). This gives \((n+1)M\) items per color. Add its \(p\) edge items. All comparisons hold.

Conversely, in a compatible set let \(x_i,y_i\) be the largest selected levels in \(L_i,R_i\), respectively, with maximum \(-1\) for an empty group. We have \(x_i+y_i\le n-1\), including when a group is empty. The number selected for color \(i\) is at most
\[
M(x_i+y_i+2)\le M(n+1).
\]
If any sum is at most \(n-2\), the total is at most
\[
r(n+1)M-M+m<Q.
\]
Thus every sum equals \(n-1\). Both groups are then nonempty since each level is at most \(n-1\). Any selected edge incident with color \(i\) has endpoint \(a\) satisfying
\[
x_i\le a\le n-1-y_i=x_i.
\]
There can be at most one selected edge per color pair because the input is simple. At least \(p\) edge items are needed to reach \(Q\), so every pair is represented. The choices \(x_i\) form a colorful clique. \(\square\)

### 3.2. Realize the comparisons by distances

Use one root \(v_z\) per item \(z\). Add a hub \(h_{AB}\) for every unordered pair of groups with repetition allowed, including \(A=B\). Add one more hub \(h_0\).

For each item root and each pair hub insert a path between them. All path lengths below count edges. Give every path its own internal vertices. The default length is \(3n\). The following table specifies the exceptions for roots in the indicated groups.

| Hub | Length from the first group | Length from the second group |
|---|---:|---:|
| \(h_{AA}\) | \(2n\) for every item of \(A\) | Same group |
| \(h_{L_iR_i}\) | \(2n+t\) from \(L_i(t)\) | \(n+1+u\) from \(R_i(u)\) |
| \(h_{L_i E_*}\) | \(2n+t\) from \(L_i(t)\) | \(2n-a\) from edge \(e\) with endpoint \(a\) in color \(i\) |
| \(h_{R_i E_*}\) | \(2n+u\) from \(R_i(u)\) | \(2n-(n-1-a)\) from edge \(e\) with endpoint \(a\) in color \(i\) |
| Two threshold groups of different colors | \(2n\) | \(2n\) |

For a missing endpoint use \(a=n-1\) in the \(L_i E_*\) row and \(a=0\) in the \(R_i E_*\) row. Thus every threshold of a missed color passes. Every root outside a hub's named groups uses the default length.

Set the deletion budget and diameter bound to
\[
K=N-Q=r(n-1)M+m-p,\qquad s=16n.
\]
Here \(K\ge0\) since \(r,n\ge2\) and \(M>p\). Join each root to \(h_0\) by **\(K+1\) internally disjoint paths of length \(3n\)**. All their interiors are fresh as well. Call the graph so far the core.

Finally attach a private pendant path of length \(6n\) to each root \(v_z\), with free endpoint \(b_z\). Call this path the tail of \(z\). The resulting graph is \(G\).

**Metric claim.** For distinct items \(z,z'\),
\[
d_G(b_z,b_{z'})\le16n
\quad\Longleftrightarrow\quad
z,z'\text{ are compatible}.
\]

**Proof.** Every root-to-hub link has length between \(n+1\) and \(3n\). A shortest path between distinct roots traverses whole links and alternates between roots and hubs. Four or more links cost at least \(4(n+1)>4n\). Two links through \(h_0\) cost \(6n\). Through a pair hub with either root outside its named groups they cost at least \(3n+(n+1)>4n\).

For roots of the same group the diagonal hub always gives \(4n\). For different groups only their own pair hub can give a distance at most \(4n\). For \(L_i,R_i\) the sum is \(3n+1+t+u\), which is at most \(4n\) exactly when \(t+u\le n-1\). For \(L_i,E_*\) it is \(4n+t-a\), and for \(R_i,E_*\) it is \(4n+u-(n-1-a)\). All other distinct-group comparisons cost \(4n\). The two tails add exactly \(12n\). \(\square\)

### 3.3. Account for every vertex and every possible deletion

**Forward direction.** From a compatible set of size at least \(Q\), keep exactly \(Q\) of its items. For each other item delete the first edge of its tail at the root. These \(K\) cuts separate paths of diameter \(6n-1\).

In the remaining main component each root is within \(3n\) of \(h_0\). Every core vertex lies on a link of length at most \(3n\) and can reach a root within \(3n\). Thus two core vertices are at distance at most \(12n\). From a retained tail to any core vertex the distance is at most
\[
6n+3n+3n+3n=15n,
\]
using the tail's root, \(h_0\), and a root near the core vertex. Two vertices on the same tail are within \(6n\). For different retained tails their tips are at distance at most \(16n\) by the metric claim, and moving toward their roots can only shorten this route. All the required routes remain present, so every component satisfies the bound.

**Reverse direction.** Suppose any set of at most \(K\) deleted edges succeeds. Every root still reaches \(h_0\), since its \(K+1\) connecting paths are edge-disjoint. At most \(K\) of the \(N\) tails contain a deletion. Consequently at least \(N-K=Q\) intact tips belong to the same component. Their pairwise distances there are at most \(16n\). Restoring deleted edges can only decrease distances, so the metric claim makes these \(Q\) items pairwise compatible. Section 3.1 gives a colorful clique. This covers deletions inside the core and cuts at arbitrary positions along tails. \(\square\)

### 3.4. Bound the parameter

Delete all the hubs. Each remaining component is a root with its tail and internally disjoint path stubs, hence a tree. We have exhibited a feedback vertex set of size
\[
1+\binom{2r+2}{2}.
\]
All links have length at least two, so even the repeated connections to \(h_0\) give a simple graph. The input graph to the deletion problem is connected. The construction uses \(O(Nn(r^2+K+1))\) vertices and edges, polynomial in the original input size. The parameter depends only on \(r\). This completes the parameterized reduction and proves the claimed W[1]-hardness. \(\square\)

The distinction between vertex and edge feedback sets matters here. Removing \(h_0\) breaks all cycles formed by its parallel routes to a root. Breaking those cycles by deleting edges costs at least \(K\) per root. This explains both the small vertex parameter and the obstruction to using the same proof for the edge parameter.

## 4. Candidate register and filters

I used the latest versions listed in the arXiv submission histories. The questions below are unnumbered unless a theorem number is given as a locator. Quotations join words split across PDF lines and restore mathematical typography. The access codes in §5 apply separately to each entry.

### A–C. Three structural parameters for \(s\)-Club Cluster Edge Deletion

All three use the sentence quoted in §1, [Gaikwad, v5, §8, p. 47](https://arxiv.org/pdf/2510.07065#page=47). For each parameter \(q\), the target is an exact algorithm in \(f(q)|I|^{O(1)}\) for **all** input \(s,k\), or a parameterized hardness result answering that tractability question.

**A. Feedback vertex set number.** Here \(q=\min\{|X|:G-X\text{ is a forest}\}\). Structural graph algorithm designers can use the answer to decide whether removing a small set of vertices suffices to control unbounded diameter. A dependence on \(s\) in the parameter function would be too weak. **Passed the filters and settled above.** The source's Theorem 3.1 gives pathwidth hardness. Its Step 3 puts separate cycles along reinforced paths, so the displayed construction does not bound the feedback vertex set by the source parameter. The earlier algorithm uses both treewidth and \(s\). [Gaikwad, pp. 10–12](https://arxiv.org/pdf/2510.07065#page=10) · [Montecchiani et al.](https://arxiv.org/abs/2205.10834)

**B. Feedback edge set number.** Here \(q=\min\{|D|:G-D\text{ is a forest}\}\). Algorithms for graphs with few independent cycles would benefit. An \(n^{O(q)}\) algorithm or hardness for feedback vertex set alone would be too weak. **Passed the filters and attacked.** I tried retaining a forest after removing \(q\) edges and summarizing each path between attachment points by the heights of the two parts left at its ends. The cost of cutting off the intervening pieces depends jointly on the two heights and the hanging subtrees. Enumerating the heights independently incurs an input-size exponent depending on \(q\). The robust paths in §3 also use too many cycles for this parameter.

**C. Modular width.** Take \(q\) to be the maximum arity of a prime substitution in a modular decomposition, allowing unrestricted disjoint unions and complete joins. A module is a set whose outside vertices are each adjacent to all or none of it. A result would guide algorithms that work on quotient graphs. Bounded neighborhood diversity alone leaves arbitrary internal module structure untreated. **Passed the filters and attacked.** I tried merging portions of a module into the component with the most outside neighbors. A portion may supply a two-edge route between outside vertices in its old component. Moving its last representative can violate the diameter bound there. For \(s=1\), even moving a portion into a clique requires checking its internal adjacencies. I did not obtain a uniform bound on the information needed at a substitution.

### D–E. Directed Bandwidth

For a DAG, minimize the largest difference \(\pi(v)-\pi(u)\) on an arc \(uv\) over bijective topological numberings. Width \(w\) is the largest reachability antichain. The source's directed trees have all arcs pointing away from the root or all toward it. [Bodlaender and Mallem, v1, §§2, 4 and 5](https://arxiv.org/pdf/2605.03727#page=22)

**D. Width on directed trees, §5, p. 22.** “Second, regarding scheduling with maximum delays, settling the case of directed trees parameterized by width would complement both results about Directed Bandwidth in this paper.” The target is \(f(w)n^{O(1)}\) for all such trees and all bandwidth targets \(B\). An XP algorithm would leave the scheduling question open. **Dropped under (b).** The source gives \(B\le2w-1\) for the nontrivial cases and bounds the leaves and branching vertices. Suppress unary chains, retaining the root, leaves and branches. Use a letter per chain and a separate letter per retained vertex. A finite automaton can track the active chains, the retained vertices already emitted, and the last \(B\) letters to enforce arc deadlines. Each chain starts at its parent event and ends at its child event. Requiring exactly the prescribed counts of internal vertices on every chain and one copy of each event is a regular-language Parikh membership test with automaton and alphabet bounded in terms of \(w\). Effective semilinearity and fixed-dimensional integer programming give the short route anticipated by filter (b). [Source, p. 6](https://arxiv.org/pdf/2605.03727#page=6) · [To, *Parikh Images of Regular Languages*](https://arxiv.org/abs/1002.1464)

**E. Branching vertices on one path, §5, pp. 22–23.** “We do not expect this result to hold for the directed variant — i.e., if we have a downward or upward directed tree with all vertices of degree more than two on one path — but conjecture this case to be polynomial time solvable.” The degree is in the underlying tree. The question concerns a polynomial-time decision algorithm for arbitrary \(B\) and arbitrary lengths of the paths off the spine. A result would give scheduling researchers a boundary for the tree hardness theorem. Bounded width or bounded hair length alone would be too weak. **Screened, unselected.** The width approach has a state for every active chain, and the number of off-spine chains can grow with the input. The cited undirected caterpillar result allows orders that violate the directed precedences.

### F. Fault-Tolerant Path on DAGs

**[Bentert et al., v1, §5, p. 11](https://arxiv.org/pdf/2506.17008#page=11).** “Adjiashvili et al. [2] also showed that FTP is in XP when parameterized by \(k\) if the input graph is a DAG (a directed acyclic graph). Whether this can be improved to FPT or shown to be W[1]-hard is also an interesting open problem.” Given a directed acyclic graph with positive integer edge costs, safe and vulnerable edges, terminals and budget \(\ell\), choose edges costing at most \(\ell\) that preserve terminal reachability after every set of at most \(k\) chosen vulnerable edges fails. The parameter is \(k\) alone. Network-design researchers need the dependence on redundancy, and XP was already known. **Dropped under (b).** The source's Theorem 4 uses a bipartite middle layer with safe access and exit paths and separate vulnerable bypass paths. Orienting the construction from source through the two sides to sink gives the immediate DAG screen. The parameter \(k=d^2-1\) depends only on the biclique order. [Source, Figure 2 and proof](https://arxiv.org/pdf/2506.17008#page=8)

### G. Temporal path covers at vertex-cover number two

**[Cioni et al., v7, §8, p. 16, Theorem 35 tightness question](https://arxiv.org/pdf/2607.00118#page=16).** “On the parameterized front, another interesting question is whether Theorem 35 is tight, that is, whether TPC and TDPC remain NP-hard even when \(\mathrm{vc}(UG)\le 2\).” Both decisions ask for a cover of the vertices by \(k\) simple directed paths with strictly increasing active times. TDPC also forbids shared occupation of a vertex at the same time, counting an internal visit from the incoming time plus one through the outgoing time, and the endpoints at departure and arrival. The bound is on a vertex cover of the underlying undirected graph. Temporal-network algorithm designers need both variants at two. Hardness at three was already known. **Dropped under (a).** The latest source flags a preprint in footnote 5. It establishes NP-completeness for both at exactly two. [Tight Hardness for Temporal Path Covers at Vertex-Cover Number Two](https://arxiv.org/abs/2609.13877)

### H. Maximum Edge Open Packing on chordal graphs

**[Bhyravarapu, Das and Santra, v1, §6, p. 17](https://arxiv.org/pdf/2606.28599#page=17).** “However, the complexity of the problem on chordal graphs in general remains unsettled and is an interesting direction to study.” Given a graph without induced cycles of length at least four and a threshold \(b\), ask for at least \(b\) edges such that no third edge joins an endpoint of one selected edge to an endpoint of another. Chordal-graph algorithm designers need the classification for unbounded clique number. FPT in clique number was already available. **Dropped under (a).** A subsequent paper gives an \(O(n^4)\) algorithm using a clique-tree decomposition. [Maximum Edge Open Packing on AT-Free, Chordal, and Convex Bipartite Graphs](https://arxiv.org/abs/2610.02275)

### I. Four-layer crossing minimization

**[Fomin et al., v1, §8, p. 108](https://arxiv.org/pdf/2510.13335#page=108).** “The most intriguing question is whether 4-Layer Crossing Minimization can be solved in \(2^{O(k^{1-\varepsilon}\mathrm{poly}\log k)}\cdot n^{O(1)}\) time for some positive \(\varepsilon<1\).” The four independent layers are prescribed, edges go between consecutive layers, and vertex orders on four parallel lines determine straight-line crossings. Decide whether at most \(k\) crossings suffice. A single constant \(0<\varepsilon<1\) must work uniformly. Graph-drawing researchers would use the answer to locate the transition between three and five layers. A \(2^{o(k)}\) bound with only logarithmic savings would be too weak. **Screened, unselected.** The paper's three-layer algorithm and five-layer ETH reduction leave different boundary conditions at four layers. I found no direct way to apply either theorem there.

## 5. Prior-work and exclusion record

**COMPUTED / search record, 26 December 2026 JST.** I checked the candidate registers and extracted source identifiers from the specified earlier answer ranges, then checked the six identifiers and topic phrases against the exclusions and the public README. The six identifiers had no matches. I checked the arXiv submission histories and used the current PDFs for the question passages. The versions were A–C v5, D–E v1, F v1, G v7, H v1 and I v1.

The search rows below give the surname and topic combinations. I also searched by source identifier, with the requested **“He, Zixuan”** name, and for the relevant graph restrictions or running-time terms. For each row I used arXiv, general web search, indexed Zenodo results and GitHub-restricted searches. Direct DataCite requests with `query` and `sort=-created`, including the author-name variant, returned access errors. Direct GitHub search API requests also failed. Repository-scoped public web searches returned incomplete or irrelevant results. The shell's arXiv requests failed at DNS resolution. The web reader supplied the arXiv versions and PDFs, with some version-suffixed PDF URLs inaccessible.

| Candidates | Source surnames and topic terms | Direct index limitations and disposition |
|---|---|---|
| A | Gaikwad, `s-club cluster edge deletion`, `feedback vertex set`, `distance to forest`, `W[1]` | DataCite and GitHub API inaccessible. The accessible results included the source, its predecessor and an open-question listing. I found no verified matching resolution. |
| B | Gaikwad, same problem, `feedback edge set`, `feedback edge number` | DataCite and GitHub API inaccessible. The accessible results included a separate open-question listing. |
| C | Gaikwad, same problem, `modular width`, `cluster deletion`, `clique partition` | DataCite and GitHub API inaccessible. I found no verified general settlement in the accessible results. |
| D | Bodlaender, Mallem, `directed bandwidth`, `width`, `trees`, `FPT`, `Parikh` | DataCite and GitHub API inaccessible. Dropped under (b) after checking the source's width bound and the regular-language theorem. |
| E | Bodlaender, Mallem, `directed bandwidth`, `caterpillars`, `hair length`, `maximum delays` | DataCite and GitHub API inaccessible. Retrieved undirected bandwidth results and the source. |
| F | Bentert, Fomin, Golovach, Morelle, `fault-tolerant path`, `FTP`, `DAG`, `W[1]` | DataCite and GitHub API inaccessible. Dropped under (b) after checking Theorem 4 and Figure 2. |
| G | Cioni, Kanellopoulos, Nemery, Pagourtzis, Pergaminelis, Vasilakis, `temporal path covers`, `vertex cover two` | DataCite and GitHub API inaccessible. Prior answer found under (a). |
| H | Bhyravarapu, Das, Santra, `edge open packing`, `chordal`, `clique number` | DataCite and GitHub API inaccessible. Prior algorithm found under (a). |
| I | Fomin, Golovach, Inamdar, Saurabh, Zehavi, `4-layer crossing minimization`, `subexponential`, `ETH` | DataCite and GitHub API inaccessible. I found no verified four-layer resolution in the accessible results. |

The GitHub scope included `aadrianvv/kiwi-math-slopdrop`, `the-omega-institute/trureturing`, `lefttosolve2/open-math-agents`, `AccelerateHumanity/open-math-swarm`, the issues of `Okidoki9903/unsolved-science`, and `google-deepmind/formal-papers-2025` and `formal-papers-2026`. The index failures leave prior-work coverage incomplete for every row.

**Filter (c).** None of the retained questions depended on empty inputs, disconnection or a choice of tie-breaking. For A the reduction produces connected graphs and allows every legal edge deletion. In particular, the reverse implication does not assume the solution cuts only the designated tails.

**COMPUTED — supplementary screen for D.** I compared the active-chain deadline test with direct enumeration of topological orders on every rooted tree labeled with each parent preceding its children, for orders \(1\) through \(7\) and every target \(0,\ldots,n-1\). The counts by order were \(1,1,2,6,24,120,720\), with agreement throughout. Disabling the deadline check incorrectly accepted the root with two children at bandwidth one. This was a filter check. The reported hardness theorem rests on the reduction in §3.
