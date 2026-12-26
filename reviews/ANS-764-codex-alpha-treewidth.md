# Referee report: ANS-764

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-100](../papers/tree-independence-plus-one/paper.md); the line numbers refer to that draft, which is not included. The explanations recommended in Section 6 were added afterwards and not reviewed. The programs and data of the reviewer are not included. In this copy the request number in the title is replaced, and the name of an internal file is replaced by "in our working rules". Nothing else was changed. SHA-256 of the original report: `3d45f2f4369241b137f25dda93657da246af036737e547f6ee809a6c69aac21c`.

**Review completed:** 2026-12-26, 11:02 JST.  
**Reviewed version:** the 85-line `paper.md`, SHA-256 `dad59a7be86160775d4a38ad50eb929ecdb0ec547c16650fd12673c92bc473af`.

**PROVED — Mathematical verdict:** Theorems 1 and 2 are **CORRECT** on the stated domain of nonempty finite simple graphs. All requested proof steps are correct. The delicate decomposition operations admit the complete justifications below.

**COMPUTED — Independent verification:** Theorem 1 agrees with exact computations for all **208 isomorphism classes on one through six vertices**, for all three parameters. Theorem 2 agrees for all **1,252 isomorphism classes on one through seven vertices**.

**CONJECTURED / unresolved — Novelty:** I found no earlier statement of the uniform exact-increment theorem in the material inspected. However, closely related parallel-path gadgets and their subtree-forcing argument already occur in the foundational paper. DataCite, MathOverflow API, and OpenAlex access failures prevent a complete novelty assessment.

**Independence limitation:** I opened the draft proof before completing my mathematical rederivation, so the proof review does not satisfy the strict derive-before-reading order in our working rules. The computational verification is independent: I wrote the program from the definitions and did not read the author’s `widths.c` or other programs.

## 1. Line-by-line mathematical audit

All verdicts in this section are **PROVED**. Blank lines and section headings carry no mathematical assertions.

| Draft lines | Verdict | Assessment |
|---|---|---|
| 13 | **CORRECT** | The decomposition definitions and absence of a subtraction by one are correct. The nonempty-graph convention matters for Theorem 2. |
| 15 | **CORRECT** | The definition of \(C_m(G)\) specifies the required distinct internal vertices and exactly their two incident edges. |
| 17 | **CORRECT** | This is Question 6.4 in the specified source version. |
| 19 | **CORRECT** | Theorem 1 follows from Section 2 and the lower bounds at lines 45–47. |
| 21 | **CORRECT** | The vertex and edge counts are \(3n+1\) and \(e+4n\). Construction takes \(O(n+e)\) time with an adjacency-list representation. Iteration gives an increment of \(c\); linearity in the original input size applies when \(c\) is fixed. |
| 23, 25 | **CORRECT** | Theorem 2, its edgeless exception, and iteration on graphs containing an edge are valid. |
| 31 | **CORRECT** | Every \(x_v^i\) is adjacent to \(w\), so an independent set cannot contain both. |
| 33 | **CORRECT** | Adding \(w\) preserves the old vertex subtrees. Each new leaf bag covers both new edges and has independence number \(2\). Since \(G\neq\varnothing\), \(k\geq1\). |
| 35 | **CORRECT** | Multiple insertions are valid when organized into a consecutive block for each original bag. Every inserted bag has independence number at most \(k+1\). See Section 2 below. |
| 37 | **CORRECT** | Placing \(w\) above every root handles an arbitrary forest. A new leaf can attach at an internal old vertex; its old ancestor chain is contained in an old root-to-leaf path. |
| 41 | **CORRECT** | Lemma 3 holds for every \(k\geq1\), without assuming the supplied decomposition is optimal. |
| 43: a big node in \(T_w\) | **CORRECT** | Its \(k\) independent original vertices together with \(w\) are independent. |
| 43: closest big node and \(t'\) | **CORRECT** | Under the remaining case, no node of \(T_w\) is big. The next node \(t'\), including when \(t'\in T_w\), is closer and therefore not big. |
| 43: choice of \(v\) and separation | **CORRECT** | If \(I\subseteq B_{t'}\), then \(t'\) would be big. Connectedness confines \(T_v\) and \(T_w\) to opposite components of \(T-tt'\). |
| 43: forcing both \(x_v^i\) into \(B_t\) | **CORRECT** | Each occurrence subtree meets both components through bags covering its two incident edges, hence crosses \(tt'\). This also covers distance one from \(t\) to \(T_w\). |
| 43: final independent set | **CORRECT** | The two internal vertices are nonadjacent and have no original neighbor other than \(v\). Replacing \(v\) by both increases the independent-set size by one. |
| 45 | **CORRECT** | Restricting bags gives a decomposition of \(G\); its width is at least the corresponding optimum for \(G\). Lemma 3 applies to both tree and path decompositions. |
| 47: connectedness and restriction | **CORRECT** | Connectedness of \(C_2(G)\) forces its treedepth forest to be a tree. Restricting the ancestor order, with retained vertices reattached to their nearest retained ancestors, gives a valid forest for \(G\). |
| 47: ancestor bags | **CORRECT** | The occurrence nodes of a vertex are exactly its descendants, including itself. Comparable edge endpoints occur together in the descendant endpoint’s bag. |
| 47: final lower bound | **CORRECT** | A restricted root-to-leaf chain extends into a root-to-leaf chain of the original tree. Lemma 3 supplies an ancestor bag of independence number at least \(k+1\), and that bag extends to a leaf bag. |
| 51 | **CORRECT** | The chordal characterization used here is Theorem 3.3 of reference [2]. |
| 53 | **CORRECT** | For nonempty edgeless \(G\), \(C_1(G)\) is a subdivided star and hence a tree. Both tree-independence numbers are \(1\). |
| 55 | **CORRECT** | The displayed five vertices induce a \(C_5\): their only edges are the five specified cycle edges. This proves the \(k=1\) case. |
| 57 | **CORRECT** | Restricted bags have independence number at most \(k\); at least one attains \(k\). A big node cannot contain \(w\). The “behind” relation is well defined relative to the connected subtree \(T_w\). |
| 59, part (a) | **CORRECT** | A vertex \(b\notin A_t\) occurring behind \(t\) has its whole occurrence subtree there. The subtree for \(x_b\) must cross \(t\), contradicting the width bound. |
| 61 | **CORRECT** | Pruning preserves vertex coverage, edge coverage, and occurrence connectivity. The surviving big nodes are exactly \(M\), and each is a leaf. Details appear below. |
| 63 | **CORRECT** | Every \(t\in M\) has a unique retained neighbor toward \(T_w\), so \(U\) and \(W\) are well defined. |
| 65, part (b) | **CORRECT** | If \(U=\varnothing\), the parent bag is also big, contradicting the definition of \(M\). |
| 67, part (c) | **CORRECT** | Every \(x_u\), \(u\in U\), is forced into \(B_t\). The two displayed inequalities imply both independence of \(U\) and the stated bound on \(\alpha(G[W])\). |
| 69: neighbors of \(u\) | **CORRECT** | In the pruned decomposition, \(u\) occurs only at \(t\). Consequently every neighbor belongs to \(A_t\), and independence of \(U\) puts every neighbor in \(W\). |
| 69: replacement and width | **CORRECT** | The replacement preserves all decomposition axioms. Its new bags have independence number at most \(\max(1,\alpha(G[W]))\leq k-1\). |
| 71: simultaneous replacements | **CORRECT** | Different nodes of \(M\) cannot interfere, even when they share a parent. All old nonbig bags remain below \(k\), while every big bag is replaced by bags below \(k\). |

No **GAP** or **WRONG** verdict is needed for the requested mathematical arguments.

## 2. Complete justifications for the delicate operations

### Multiple inserted path bags

Let \(A_1,\ldots,A_q\) be an optimal path decomposition of \(G\). Assign each new vertex \(x_v^i\) to one index \(j\) with \(v\in A_j\), and write \(\widetilde A_j=A_j\cup\{w\}\).

If the vertices assigned to index \(j\) are \(x_1,\ldots,x_r\), replace that position by the block
\[
\widetilde A_j,\quad
\widetilde A_j\cup\{x_1\},\quad\ldots,\quad
\widetilde A_j\cup\{x_r\},\quad
\widetilde A_j.
\]
For \(r=0\), retain just \(\widetilde A_j\).

An original vertex occurs throughout every block corresponding to an old bag containing it, so its occurrence indices remain an interval. The vertex \(w\) occurs everywhere, and each new vertex occurs once. Both edges incident with each new vertex are covered.

In an inserted bag, the original vertices contribute at most \(k\) to an independent set, while the adjacent pair \(w,x_v^i\) contributes at most one. Thus the width is at most \(k+1\). This supplies an explicit interpretation of line 35 for arbitrarily many insertions.

### Treedepth forests and restriction

For the upper bound, adding \(w\) above all roots converts the original forest into one rooted tree. Attaching \(x_v^i\) below \(v\) makes both its neighbors ancestors. Every new root-to-leaf path consists of an old ancestor chain, \(w\), and at most one new internal vertex. The old chain has independence number at most \(k\); the two possible new vertices are adjacent.

For restriction in line 47, retain the original vertices and make the parent of each retained vertex its nearest retained strict ancestor, if one exists. This preserves the ancestor relation among retained vertices and hence comparability of every original edge.

Every root-to-leaf path of the restricted forest is a subset of an ancestor chain in the original tree and extends to an original root-to-leaf path. This remains valid when the restricted decomposition has several roots.

### Lemma 3 when the big node is adjacent to \(T_w\)

Let \(tt'\) be the chosen edge, allowing \(t'\in T_w\). Since \(v\in B_t\setminus B_{t'}\), connectedness puts all of \(T_v\) on the \(t\)-side of that edge. Since \(t\notin T_w\), all of \(T_w\) is on the other side.

For each \(i\), a bag covering \(vx_v^i\) lies on the first side and a bag covering \(wx_v^i\) lies on the second. The connected subtree \(T_{x_v^i}\) therefore contains both endpoints of \(tt'\), particularly \(t\). No intervening decomposition node is required.

### Pruning in Theorem 2

Conceptually contract \(T_w\) to a root. The nodes of \(M\) are the first big nodes encountered on root-to-node paths. They form an antichain.

For each \(t\in M\), delete all nodes strictly behind it. The retained nodes induce a connected subtree \(T'\) containing \(T_w\), and \(t\) becomes a leaf.

Part (a) gives \(A_s\subseteq A_t\) for every deleted node \(s\) behind \(t\). Therefore:

- Every vertex occurring only in deleted bags still occurs in a retained bag.
- Every edge covered by a deleted bag is covered by the corresponding \(A_t\).
- The retained occurrence nodes of any vertex are the intersection of two subtrees of \(T\), and therefore are connected whenever nonempty.

Every big node outside \(M\) lies behind an element of \(M\), so the surviving big nodes are exactly \(M\).

### Part (c) and simultaneous replacement

For \(u\in U=A_t\setminus A_{t'}\), the separation argument forces \(x_u\in B_t\). The vertices \(x_u\), \(u\in U\), are mutually nonadjacent and anticomplete to \(W\). Hence
\[
|U|+\alpha(G[W])\leq k.
\]
Together with
\[
k=\alpha(G[A_t])
\leq \alpha(G[U])+\alpha(G[W])
\leq |U|+\alpha(G[W]),
\]
this proves
\[
\alpha(G[U])=|U|,
\qquad
\alpha(G[W])=k-|U|\leq k-1.
\]

Because \(t\) is a leaf and \(u\notin A_{t'}\), \(u\) occurs only in \(A_t\). Thus
\[
N_G(u)\subseteq A_t\setminus U=W.
\]

Replace \(A_t\) by \(W\), and attach a leaf bag
\[
L_u=\{u\}\cup N_G(u)
\]
for every \(u\in U\). Edges incident with \(u\) are covered by \(L_u\). Edges formerly covered at \(t\) with neither endpoint in \(U\) remain covered by \(W\).

A vertex outside \(U\) retains its old occurrences. Whenever it gains an occurrence in a new leaf bag, it also occurs at the attachment node \(t\). Each \(u\in U\) occurs in its own new leaf bag. Therefore occurrence connectivity holds.

Finally,
\[
\alpha(G[L_u])
=\max\bigl(1,\alpha(G[N_G(u)])\bigr)
\leq\max\bigl(1,\alpha(G[W])\bigr)
\leq k-1.
\]

For distinct \(t,s\in M\), their sets \(U_t,U_s\) are disjoint, since each such vertex has a unique retained occurrence bag. There is no edge between these sets: an edge would require a bag containing both endpoints. Also, two nodes of \(M\) cannot be adjacent, since one would then lie behind the other. Their parents consequently remain unchanged during the replacements.

In particular, two nodes of \(M\) may share a parent without causing a problem. Their attachment sets may overlap, but all added bags remain pendant bags attached at nodes containing their attachment vertices. The result is a tree decomposition with every bag below \(k\), completing the contradiction.

## 3. Comparison with the source

I used the local extracted text whose first page identifies it as **arXiv:2511.05285v3, 23 September 2026**. Direct retrieval of its arXiv abstract, HTML, and PDF failed.

**PROVED — Definition comparison:** Draft line 13 agrees with the source’s preliminaries and canonical hyperparameterizations: bags for treewidth and pathwidth, and root-to-leaf vertex sets in rooted forests for treedepth, all measured by induced independence number without subtraction. The draft restricts attention to nonempty graphs. [Awesome graph parameters, v3](https://arxiv.org/abs/2511.05285v3)

The source’s Question 6.4, on printed page 29, is exactly the question quoted in the draft. It gives no separate technical definition of “efficiently computable” or additional restriction on “fixed constant.” The explicit \(O(n+e)\) construction and increment \(1\), independent of \(G\), meet those requirements.

If the null graph is included, assigning its three parameters value \(0\) gives \(C_2(\varnothing)=K_1\), so Theorem 1 extends immediately. Theorem 2’s sentence “both numbers are 1” should retain the nonempty qualification.

**Source Section 4:** Theorem 4.1 proves the exact increment for α-pathwidth under subdivided-claw substitution. The following discussion gives the α-treedepth increment, mentions the two-copy \(P_5\) substitution for treedepth, and explicitly leaves the corresponding α-treewidth transformation unknown. Remark 4.2 mentions net substitution for α-pathwidth. Draft line 27 accurately summarizes this.

**PROVED — Additional comparison:** Subdivided-claw substitution actually preserves α-treewidth. For each copy \(G_i\), add its adjacent vertex \(v_i\) to every bag of an optimal decomposition; this does not increase independence number. Connect these three decompositions through bags \(\{v_i,w\}\) and a central bag \(\{w\}\). This gives width at most \(\alpha\text{-tw}(G)\), while an induced copy of \(G\) gives the reverse inequality. Thus the source’s Section 4 operation itself does not supply the α-treewidth increment.

## 4. Independent exact computation

**COMPUTED.** The implementation is `exact.cpp` in the designated working folder. Results are in `exact_results.csv`, with the run summary in `exact_run.log`. No author program was consulted.

### Exact algorithms

For every tested graph \(H\), induced independence numbers were computed by
\[
a(\varnothing)=0,\qquad
a(S)=\max\bigl(a(S\setminus\{v\}),\,
1+a(S\setminus N_H[v])\bigr).
\]

For **α-treewidth**, the program minimizes over elimination orders. After eliminating a set \(S\), two remaining vertices are joined in the filled graph exactly when an original path between them has all internal vertices in \(S\). The transition cost for eliminating \(v\) is
\[
a\bigl(\{v\}\cup N_S(v)\bigr),
\]
always evaluated in the **original graph**, not the filled graph.

This search is exact: elimination orders yield tree decompositions; conversely, completing the bags of any tree decomposition gives a chordal supergraph whose perfect elimination bags are contained in original bags.

For **α-pathwidth**, the state is the introduced set \(S\), with frontier
\[
F(S)=\{u\in S:N_H(u)\setminus S\neq\varnothing\}.
\]
Introducing \(v\notin S\) costs \(a(F(S)\cup\{v\})\). Minimizing the maximum transition cost is exact by the usual introduce-order representation of a path decomposition.

For **α-treedepth**, the search state consists of an ancestor set \(A\) and remaining vertices \(R\). A threshold \(k\) is feasible precisely through the following exhaustive recursion:

- Reject if \(a(A)>k\).
- Accept if \(R=\varnothing\).
- Split disconnected \(H[R]\) into components and require feasibility for every component.
- Otherwise try every possible root \(r\in R\), continuing with \(A\cup\{r\}\) and \(R\setminus\{r\}\).

Splitting components is valid because vertices from different components need not be ancestors of one another; removing such unnecessary ancestor relationships cannot increase any path’s independence number.

### Coverage and results

Graphs were generated by enumerating all labeled edge sets and marking complete permutation orbits.

| Original order \(n\) | Isomorphism classes | Theorem 1: all three parameters of \(C_2(G)\) | Theorem 2: α-treewidth of \(C_1(G)\) |
|---:|---:|---:|---:|
| 1 | 1 | All tested; no discrepancy | All tested; no discrepancy |
| 2 | 2 | All tested; no discrepancy | All tested; no discrepancy |
| 3 | 4 | All tested; no discrepancy | All tested; no discrepancy |
| 4 | 11 | All tested; no discrepancy | All tested; no discrepancy |
| 5 | 34 | All tested; no discrepancy | All tested; no discrepancy |
| 6 | 156 | All tested; no discrepancy | All tested; no discrepancy |
| 7 | 1,044 | Not tested | All tested; no discrepancy |
| **Total** | **1,252** | **208 original graphs** | **1,252 original graphs** |

All three parameters were computed for each tested graph instance, including the \(C_1(G)\) instances. The final run computed **2,712 graph instances**.

The α-treewidth increment for \(C_1(G)\) failed exactly seven times: the edgeless graph at each order \(1,\ldots,7\). In each case both α-treewidth values were \(1\).

Additional cross-checks were performed:

- Explicit permutation enumeration agreed with both subset algorithms for every original graph through seven vertices.
- Enumeration of every parent assignment, rejecting cycles and incomparable edge endpoints, agreed with the treedepth search for every original graph through four vertices.
- A separate audit of the CSV found no duplicate instance keys and no theorem discrepancies.

The negative control \(G=K_1\) gives \(C_1(G)=P_3\), with all three parameters \(1\), while \(C_2(G)=C_4\), with all three parameters \(2\).

Reproduction:

```sh
clang++ -std=c++17 -O3 -Wall -Wextra -pedantic exact.cpp -o exact
./exact 7 7 6 > exact_run.log 2> exact_errors.log
```

Final summary:

```text
SUMMARY graphs=1252 td_graph_instances=2712 m1_no_increment=7 failures=0 peak_td_states=19733
```

The solver reported approximately **10.14 seconds elapsed**. Only one numerical worker ran at a time. The largest graph had 19 vertices; subset arrays therefore had at most \(2^{19}\) byte entries each, and the largest treedepth memo table had 19,733 entries. Storage was comfortably below the 3 GB limit.

An attempted external resource measurement failed on a denied `sysctl kern.clockrate` access. I stopped that measurement route; no peak-RSS measurement is claimed.

## 5. Literature assessment

### Relevant earlier constructions

The closest antecedent I found is **Theorem 3.8 of Dallard, Milanič, and Štorgel**. Its proof replaces each edge of a complete graph by several internally disjoint paths of length two. When two original occurrence subtrees are disjoint, the common-neighbor subtrees must cross the path separating them, forcing an independent set into a bag. This is a clear predecessor of the parallel-path gadget and subtree-forcing principle used here. [Treewidth versus clique number. II. Tree-independence number](https://arxiv.org/abs/2111.04543)

That construction establishes a related family, with a path multiplicity depending on the target parameter. I found no statement there of the fixed-multiplicity hub construction \(C_2(G)\) or its uniform exact-increment identity. **Recommendation:** add an explicit discussion of reference [2], Theorem 3.8.

I also inspected the principal hardness reductions:

- Reference [2], Lemma 3.4, uses the complete join of two copies of \(G\), obtaining tree-independence number \(\alpha(G)\).
- Section 5 of *Computing Tree Decompositions with Small Independence Number* reuses that reduction and gives the fixed-threshold hardness gadgets. Its extension from threshold \(4\) to larger thresholds adds independent vertices adjacent to auxiliary vertex sets.

These are different parameter relations and constructions; I found no uniform \(C_2\) increment theorem in those passages. [Computing Tree Decompositions with Small Independence Number](https://arxiv.org/abs/2207.09993)

### Papers citing the two specified sources

I searched a local corpus of **30 extracted texts**: the two foundational sources and 28 related papers. Within the latter group, five explicitly cite `2511.05285`, and 25 contain a reference matching the title of `2111.04543`.

For the five confirmed citers of `2511.05285`, I inspected their introductions and searched their full extracted texts for transformation and increment statements, including normalized text to handle line wrapping.

| Confirmed citer | Inspected topic | Relevant finding |
|---|---|---|
| [2510.15074v4](https://arxiv.org/abs/2510.15074v4), *\( \text{Treewidth},\text{Clique} \)-Boundedness and Poly-logarithmic Tree-Independence* | Independence containers and quantitative bounds | No matching exact-increment transformation found. |
| [2604.01999v1](https://arxiv.org/abs/2604.01999v1), *Tree-independence number and forbidden induced subgraphs: excluding a 6-vertex path and a \((2,t)\)-biclique* | Forbidden-subgraph bounds and separators | No matching transformation found. |
| [2605.01223v1](https://arxiv.org/abs/2605.01223v1), *Tree-alpha and excluding finitely many graphs* | Finitely defined hereditary classes | No matching transformation found. |
| [2607.13995v1](https://arxiv.org/abs/2607.13995v1), *Excluding paths and bicliques* | Path-length and treedepth bounds | No matching transformation found. |
| [2611.22552v1](https://arxiv.org/abs/2611.22552v1), *On (pathwidth, clique)-boundedness* | Class boundedness and induced minors | No matching transformation found. |

The full corpus also included recent work on induced packing treewidth, simultaneous graph parameters, excluded stars, layered parameters, and induced-minor constructions. The scan is reproducible with `literature_scan.py`; its complete source list and matching passages are in `literature_scan.log`.

This is a documented local-corpus search, not a complete enumeration of either paper’s forward citations.

### Search scope and access limitations

The searches were conducted on **2026-12-26**, during the review ending at **11:02 JST**.

| Source | Queries or scope | Outcome |
|---|---|---|
| General scholarly/web search | `2511.05285`; `tree-independence` with `hardness`, `increase`, `two paths`, `paths of length two`, `subdivided`, or `universal`; `tree-alpha` with `transformation` or `subdivision`; `independence treewidth` with `transformation`; `alpha-treewidth` with `increases` or `fixed constant` | Found the related literature discussed above; no matching earlier uniform theorem identified. |
| DataCite API | `query="tree-independence"`, `query=alpha-treewidth`, `query="independence treewidth"`, and `query="tree-alpha"` at `https://api.datacite.org/dois` | All attempted requests failed to return usable responses. A shell retrieval also failed DNS resolution; that route was stopped. |
| Zenodo web indexing | Topic searches restricted to `zenodo.org`, including `tree-independence`, `tree independence number`, `alpha-treewidth`, and `independence treewidth` | No matching prior deposit identified in returned results. This does not replace the unavailable DataCite search. |
| MathOverflow | Official Stack Exchange `/2.3/search/advanced`, `site=mathoverflow`, with `tree-independence`, `alpha-treewidth`, and `independence treewidth` | All attempted API requests failed. No MathOverflow page was fetched, and no claim of absence is made. |
| OpenAlex | DOI lookup for `10.48550/arXiv.2511.05285` | Request failed; comprehensive forward-citation retrieval was unavailable. |
| GitHub: `the-omega-institute/trureturing` | Code searches for `tree-independence`, `tree-alpha`, and `2511.05285`; issue search for `2511.05285` | No matching results returned. |
| Left to Solve repository PRs | `2511.05285`, `alpha-treewidth`, and `tree-independence` | No matching transformation found among returned results. |
| OEIS web indexing | `tree-independence` and `tree-alpha` | No relevant transformation result identified. |

The arXiv v3 pages and the two attempted `pith.science` citation-summary pages could not be opened directly. Local source texts supplied the mathematical material for the source comparison.

**CONJECTURED / unresolved:** The uniform exact-increment statement may be new, but the available search does not establish priority. The draft’s decision not to claim novelty is appropriate.

## 6. Recommended revisions

These are clarifications and attribution improvements; they do not change the mathematical verdict.

1. At line 35, explicitly organize all insertions assigned to an original bag into a consecutive block.
2. At line 47, define restriction by the nearest-retained-ancestor operation.
3. At line 61, state why pruning preserves edge coverage and occurrence connectivity.
4. At lines 69–71, add that different \(U_t\) are disjoint, have no edges between them, and have parents outside \(M\); then explain connectivity after attaching the new leaf bags.
5. Add reference [2], Theorem 3.8, as related prior work for the parallel-path forcing gadget.
6. Preserve the nonempty-graph convention in Theorem 2 and qualify the literature conclusion by the documented access limitations.