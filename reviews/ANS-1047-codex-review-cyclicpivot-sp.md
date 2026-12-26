# ANS-1047 — Referee report on cyclic pivot Gray codes

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a working note (called `NOTE.md` in the report), before the text was rewritten as [AMR-2026-204](../papers/cyclic-pivot-gray-codes-no-k4-minor/paper.md); its line numbers refer to that note. The folder `prog/` named in the report corresponds to `programs/` there. Its four proposed changes were made; they and the rewriting were not reviewed again. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `a8dcb6f39afb54e8991c219451781f3858761312e773f7e9f8d7953cbb8ba78b`.

**Verdict — CORRECT for finite connected \(K_4\)-minor-free graphs, including parallel edges, with the convention on one or two trees in line 13.** I withdraw no claim. I found no counterexample to the theorem and no gap in the Hamiltonian constructions. Two local wording issues concern the cycles introduced in line 57 and the description of the two arcs in line 71. The branch-coverage claim in line 90 exceeds what the recorded test measures.

I checked the frozen note and the checksum manifest against the requested prefixes. All eight entries in the manifest passed. Line references below refer to `NOTE.md` unless a program is named.

## 1. PROVED — Scope, reductions and induction

### Lines 7–23 — CORRECT under the finite-graph convention

I would add “finite” to line 13 and discard loops at the outset if allowed. Loops belong to no spanning tree. Parallel edges are distinguishable, and exchanging two of them satisfies the common-end condition.

Finiteness matters if the statement is read literally without the usual convention. Countably many triangles sharing just one vertex have no \(K_4\) minor and have \(3^{\aleph_0}\) spanning trees, since one can independently omit any one edge in each triangle. They admit no enumeration by a finite or countably infinite list.

Every vertex of a network lies on a simple terminal-to-terminal path, by induction under both compositions. After deleting one terminal, each remaining vertex can therefore reach the other. This proves the existence of the isolated forests in line 21. Adding any incident edge at the isolated terminal connects the two components. A non-path network contains a parallel node in its construction, hence a cycle. In a simple network that cycle has length at least three.

### Lines 27–31, 65 — CORRECT. Blocks, small cases and parallel edges

A spanning tree restricts to a spanning tree in every block. Indeed, a path between vertices of a block cannot leave and re-enter it at different vertices, by the block-cut tree structure. Conversely, block trees join to a spanning tree. Every tree has a fixed edge count in each block, so an exchange between trees changes exactly one block. The common-end condition within that block is the same in the whole graph. This proves the Cartesian product assertion.

For the product argument, discard singleton factors. If one factor has a Hamiltonian cycle, the product of the remaining factors has a Hamiltonian path by successive snakes. Lemma 1 applies when that path has at least two vertices. If all remaining factors are \(K_2\), two give a square, and each further \(K_2\) can be incorporated by Lemma 1. Zero or one \(K_2\) gives exactly the small cases of line 13.

In a connected simple graph with a cycle, extend the cycle minus one edge to a spanning tree. Inserting the omitted edge and removing any other cycle edge gives at least three trees including the original one. Thus a simple connected graph with just one tree is a tree, and exactly two trees cannot occur. On two vertices, the flip graph of a bundle of \(r\) edges is \(K_r\).

For line 29, deleting one parallel copy preserves vertex connectivity. On at least three vertices the surviving edge \(e\) is not a bridge, so a tree avoiding it exists. Each doubled tree gives an adjacent pair. A transition between doubled trees preserves the copy label, and a transition to or from an undoubled tree works with either label because the parallel edges have identical ends. Starting at an undoubled tree removes any constraint on the label at closure. Iterating proves the reduction for arbitrary multiplicities.

Strong induction on the number of edges works throughout. A proper block, a graph after deleting a parallel copy, either side of the main parallel split, and every proper network factor used in Lemma 2 all have fewer edges. The block argument applies to smaller networks with cut vertices. This supplies the tree cycles needed in Lemma 2 without circularity.

## 2. PROVED — Lemma 1, lines 35–46 — CORRECT

For \(m=2\), symmetry puts the start at \((0,0)\). The \(y=0\) traversal has the required endpoint. For \(1\le y\le q-1\), the first \(q-y\) columns comprise column \(0\) and all columns strictly above \(y\). They use both vertices per column and finish in layer \((q-y)\bmod 2\). The two remaining runs cover exactly columns \(1,\ldots,y\) in both layers and end at layer \(1-(q-y)\bmod 2\). Reflection gives the alternative \(1-y\bmod 2\). This includes \(y=1\) and \(y=q-1\). The two options cover both layers for odd \(q\) and the required layer for even \(q\).

For \(m\ge3\), an old boundary layer with no horizontal path edge would force all its \(q\ge3\) vertices to be endpoints. Replacing one horizontal edge by the long arc in the new layer, with the two vertical links, inserts every new vertex exactly once. Reflection preserves equality or inequality of colours for even \(q\). In the opposite-boundary case the auxiliary endpoint \((m-1,w)\) is distinct from the start and has the colour of \((m,y)\) for even \(q\). The final layer again contributes exactly \(q\) new vertices. These cases exhaust all pairs.

Taking adjacent endpoints and adding their edge closes the path. For odd \(q\), parity on \(\mathbb Z_q\) requires a choice of representatives and does not give a proper two-colouring. Every use requiring opposite colours concerns an even cycle. Line 46 follows by deleting the prescribed edge of \(C_q\).

## 3. PROVED — Lemma 2 and the composition identities, lines 50–61, 73

### Lines 50–56, 73 — CORRECT

In any restriction to a factor, each component must meet a terminal through which it can connect to the rest. In a separating forest of a parallel composition, no branch can connect the terminals. Each branch therefore contributes a separating two-forest. Conversely, identifying the respective terminal components gives precisely two trees. For a spanning tree of a parallel composition exactly one branch must connect the terminals, since two connecting branches create a cycle and zero leave the graph disconnected.

For a series composition the two factors meet only at the middle vertex. If both restrictions are trees the result is connected, and if both separate their terminals the result has three components. Exactly one restriction must separate. These arguments give the disjoint decompositions in lines 55, 56 and 73 in both directions. A pivot in a factor remains a pivot in the union. Extra adjacencies outside the displayed products cause no problem.

The single-edge and path orders satisfy both endpoint conditions. In the parallel snake, the slowest factor starts at its first forest and finishes at its last forest, including when it is a singleton. An edge making that last forest a tree joins the two global terminal components. The orientations of the faster factors at the finish are immaterial.

### Line 57 — GAP in the literal instruction, locally repairable

“Let \(C_i\) be a Hamiltonian cycle of \(\mathcal T(N_i)\)” is unconditional as written. In case (ii) \(N_1\) is a single edge, and in case (iii) \(N_2\) is a path. Their tree graphs are singletons. Introduce \(C_i\) **only for those \(i\) for which \(N_i\) is not a path**. The subsequent cases use exactly those cycles.

For a simple non-path network, the cycle argument above gives at least three trees. Its terminals cannot both be isolated in one separating forest, since there is at least one more vertex. Isolating the two terminals separately therefore gives at least two forests. The induction for the forest paths is legitimate because every proper factor of a child is also a proper subnetwork of the parent.

### Line 59 — CORRECT. Neither side a path

The two prescribed forests of the first factor lie in different layers. For any starting tree \(c\), the destination layer has both colours available when the tree cycle is even. For odd cycle length any \(b\) works. Choose any edge \(e\) of \(N_1\) incident with \(m\). Isolation makes \(\beta_m+e\) a tree, and deleting the first edge of the \(m\)-to-\(y\) path in \(b\) separates those terminals. The two changed edges meet at \(m\).

In the second cylinder the target forest can be any \(y\)-isolated forest. If it equals the starting forest of that traversal, a different tree coordinate is still available. For even cycle length the opposite colour already ensures distinctness, and for odd length there are at least three choices. The final forest is \(y\)-isolated. The first forest was \(x\)-isolated.

### Lines 60–61 — CORRECT. One side a path

In case (ii), the first block is traversed by deleting one cycle edge incident with \(b\), ending at \(b\). Exchanging \(f\) for \(g\) at \(m\) enters precisely the first forest of the second block. Its last forest retains the required crossability at \(y\).

In case (iii), the joining move adds the edge supplied by \(m\)-crossability and deletes the first path edge at \(m\). In each successive layer list the \(|C_1|\) distinct cycle vertices beginning at the current tree, then keep the last tree fixed while advancing one step in \(Q\). This spells out “one full turn” without repeating the initial vertex. A one-edge \(N_2\) gives a single layer and the same proof. Flattening the series expression from \(x\) ensures that a path first factor is a single edge. The all-path case was already handled.

## 4. PROVED — Structural reduction, lines 13, 65–71

### Lines 13, 65, 71 — CORRECT. Choice of terminals

The standard fact needed here is that a simple 2-connected \(K_4\)-minor-free graph admits a two-terminal network representation. The terminals cannot simply be prescribed as an arbitrary pair. The following proof supplies the fact and the top parallel operation.

For any edge \(st\) of such a graph \(H\), I claim that \(D=H-st\) is a network with terminals \(s,t\). Induct on the number of edges of \(H\), with a triangle giving a two-edge path. The graph \(D\) is connected.

* If \(D\) has a cut vertex \(z\), it differs from \(s,t\), and \(D-z\) has exactly two components, containing \(s,t\) separately. Indeed, restoring just \(st\) reconnects them. Split \(D\) there into an \(s,z\) side and a \(z,t\) side. Complete each side by an edge between its terminals. Each completion is a minor of \(H\) obtained by shrinking the complementary route and deleting surplus edges. It has no cut vertex, since a route through the other side can be replaced by the completing edge, and after deletion of a terminal the other side attaches at only one vertex. If the side already contains the terminal edge, keep one copy. A two-vertex side is a single edge. Otherwise apply induction to the completion at the terminal edge, restoring that edge in parallel if it belonged to the side. Compose the two sides in series.
* If \(D\) has no cut vertex, it has two internally disjoint \(s,t\) paths. Both have internal vertices because \(st\) was deleted and \(H\) is simple. If \(D-\{s,t\}\) were connected, a shortest connector between their interiors, together with the two paths and \(st\), would give a subdivision of \(K_4\). Hence \(D-\{s,t\}\) has at least two components. Each attaches to both terminals by 2-connectivity. For each component take it with \(s,t\), all its incident terminal edges and \(st\). This smaller graph is 2-connected by the same route-replacement argument. Induct at \(st\) and put the resulting networks in parallel.

This proves the claim. Now \(H=st\parallel D\). Equivalently, any nontrivial network representation of a 2-connected graph has a parallel root because a series root gives a cut vertex. This establishes the premise of line 71 independently.

### Lines 69–71 — CORRECT lemma. One local overstatement in line 71

Flatten consecutive operations of the same kind. Two non-path branches can be separated, four or more branches can be split into two groups of size at least two, and with three branches a single non-path branch suffices. The all-path cases with two and three branches are exactly the cycle and theta exceptions.

With two branches and only one a path, write the other as a flattened series chain. If at least two factors are parallel compositions, choose two junctions separating those factors around the ring. Each arc contains a cycle and is a network, reversing its terminals as necessary. If exactly one factor is parallel, the complementary arc is a path. Exposing the parallel factor gives at least three branches, so the earlier cases apply immediately.

**WRONG if “two non-path series networks” requires both arcs to be nontrivial series compositions** (line 71). Take a triangle \(uvw\), add a vertex adjacent to \(u,v\) and another adjacent to \(v,w\). The ring factors are two triangles viewed as parallel networks and the edge \(wu\). Cutting at junctions separates the two parallel factors only by leaving one arc a single factor. In fact every nonadjacent pair of vertices in this graph leaves a connected graph upon deletion, whereas two nontrivial series sides in parallel would have nonadjacent terminals whose deletion disconnects the sides. The graph is simple, 2-connected and series-parallel, and the two vertices with degree three and the vertex with degree four exclude a cycle or theta graph.

Replace “two non-path series networks” with **“two non-path networks, allowing a single factor as an arc.”** This proves exactly the conclusion of Lemma 3.

## 5. PROVED — Main gluing, lines 73–81 — CORRECT

Each product is spanning in its part. Both path dimensions are at least two by the two isolated forests argument, and each cycle dimension is at least three. The two cross edges in line 75 close the two spanning paths into one cycle precisely with the stated endpoint and parity requirements. Only the chosen cylinder subgraphs need the even-cycle colour condition.

The crucial nonconstancy in line 77 also follows from a short independent argument. If deleting the first edge of the terminal path always gave the same forest \(D\), **every edge of \(D\) would be a bridge**, since it belongs to every spanning tree. Every edge outside \(D\) occurs in some spanning tree and therefore joins the two components of \(D\) at \(s\). There are at least two such edges. Simplicity makes their other ends distinct, so their path in the opposite component of \(D\) is nonempty and lies on a cycle with the two edges. This contradicts the bridge condition. The symmetric argument applies to family II.

* **Both even, line 79 — CORRECT.** Family II varies the first colour and family I varies the second. After complementing coordinates to make one pattern \(00\), either \(11\) occurs or both \(10\) and \(01\) occur. Different colours on each side force distinct vertices on each side. The two edges may come from different families.
* **Exactly one even, line 80 — CORRECT.** If every pair from opposite colour classes had equal deleted forests, fixing one representative in each class would force a common forest throughout. Nonconstancy gives the required pair. Interchanging the sides covers the other orientation.
* **Both odd, line 81 — CORRECT.** Two different deleted forests give distinct ends in the first part, and the two original trees give distinct ends in the second.

There is no assumption that a cross edge preserves or reverses a fixed global colouring. In particular the two-even case requires only the two coordinate projections used in line 79.

## 6. PROVED — Theta graphs, lines 83–86 — CORRECT

A tree must leave exactly one branch intact. Two intact branches make a cycle, and cutting all three disconnects the terminals. The tree edge count then forces one missing edge in each remaining branch. Moving a missing edge by one position uses incident edges. This gives the grid and cylinder of line 83, including the wrap in the cycle formed by the first two branches.

Use the first branch forward and the second backward for the cyclic numbering. Then the two first edges occupy positions \(1,a+b\). Simplicity gives \(b,c\ge2\), so the grid endpoints are distinct even for \(a=1\), and the cylinder has at least two layers.

* **Line 85 — CORRECT.** An odd number of rows or columns permits the opposite-corner snake. At \((a,b)\) restore the last edge of the second branch and delete the last of the third. At \((1,1)\) restore either first edge and delete the first of the third. The cylinder layers \(c\) and \(1\) differ. When \(a+b\) is even, the two available positions at the latter corner have opposite parities. This also covers \(a=1\), including \((1,2,2)\).
* **Line 86 — CORRECT.** An even number \(a\) of rows gives the stated same-side endpoints. At \((a,1)\) restore the first edge of the second branch and delete the first of the third. The residual position \(a\) differs from both \(1\) and \(a+b\), and the latter two have opposite parity. All exchanges used here take place at the specified common terminal.

The cycle case in line 65 follows by moving the missing edge around the cycle, including the last-to-first step. Together with the reductions, this completes the finite theorem.

## 7. COMPUTED — Independent tests and audit of §6

### Line 90 — CORRECT for the bounded construction results

I used the supplied network expressions and construction routines, with an independent verifier. For each simple expression through ten edges I enumerated edge subsets of sizes \(|V|-1\) and \(|V|-2\) and tested reachability directly. I compared the resulting sets with the tree list and both orientations of the forest list, checked uniqueness, every exchange and the tree wraparound, and checked isolation and crossability at the prescribed forest endpoints. The verifier used neither the supplied determinant nor its forest decomposition to decide membership.

| Edges | Simple expressions checked | Maximum trees |
|---:|---:|---:|
| 1 | 1 | 1 |
| 2 | 1 | 1 |
| 3 | 2 | 3 |
| 4 | 5 | 4 |
| 5 | 13 | 8 |
| 6 | 36 | 12 |
| 7 | 103 | 21 |
| 8 | 306 | 32 |
| 9 | 930 | 55 |
| 10 | 2,887 | 85 |

All **4,284** passed, agreeing with `construct10.out`, lines 1–10. I also reproduced the expression counts using integer partitions of the edge count, ordered children for series nodes and multisets for parallel nodes, forbidding repeated direct edges at a parallel node. The counts refer to expressions under the generator’s normalization. Different expressions can represent isomorphic graphs.

`prog/prism.py`, lines 1–32, passed all 2,697 admissible normalized endpoint tests for \(3\le q\le60\). `prog/construct.py`, lines 59–85, uses a search for the two-layer base case. The explicit construction in the hand proof is independently sufficient.

### Line 90 — GAP in the coverage report, repairable

The phrase “every branch of the construction other than the two failure assertions was executed” goes beyond `prog/random_test.py`, lines 6–32. The trace records **line** events across the combined small and random runs. In particular `prog/construct.py`, line 84, places a test and its return on one line. Executing the test records that line even when the return is skipped. The construction calls the cylinder with at least two layers, since `product` handles singleton factors separately and the other calls use nontrivial forest paths or the theta case. Thus the one-layer return illustrates the difference directly.

The same script tests five named functions. Its three controls at lines 33–41 exercise count and exchange failures. `random.out`, lines 8–17, records 952 accepted random cases and the stated rejections. My shorter rerun with seed 127 and the small cases through seven edges accepted 136 random cases and reproduced the two unexecuted assertion lines and the three rejections. The supplied run is time-limited, and I did not reproduce its exact random sample.

A supported replacement is “Across the small and random runs, the line tracer reported only the two failure lines as unexecuted in the five monitored functions.”

### Line 92 — CORRECT as a bounded observation, with a singleton convention

The referenced `hc*.py` and `edge.py` are absent from the frozen manifest. I checked the observation separately for the same normalized simple expressions with at most ten edges and at most 30 trees. I built pivot adjacency from the symmetric differences and common endpoints, then rotated Hamiltonian paths at chords, checking the resulting witness for each required endpoint pair. The counts, classifying cycles first, were as follows.

| Flip graph | Expressions |
|---|---:|
| One vertex | 10 |
| Cycle | 250 |
| Hamiltonian connected, remaining cases | 1,832 |
| Hamiltonian laceable, remaining cases | 52 |

All **374,448** required unordered endpoint pairs in the last two rows had verified witnesses. The ten paths have one spanning tree each. List the singleton separately if Hamiltonian connectedness requires at least two vertices. This computation gives no conclusion beyond the stated bounds.

### Line 94 — CORRECT as a search report

I reran the supplied subdivision search routines with seed 1047 on all 4,096 length assignments for \(K_4\), 512 for \(K_{3,3}\), and 512 for the triangular prism. All returned success. Independently, counting each original spanning tree with weight equal to the product of the lengths of its omitted edges gave tree-count ranges \(16\)–\(1024\), \(81\)–\(1296\), and \(75\)–\(1200\), respectively. Thus the 1,500-tree cap excludes none of these assignments.

`prog/noncyc.py`, lines 26–52 and 75–89, checks closing adjacency and distinctness on success and counts accepted trials. `noncyc.out`, lines 1–4, reports 222,974 successful random trials. I did not replay that random sample. The counts allow repeated or isomorphic graphs. The heuristic results play no role in the proof.

## 8. Context and limits of review

**CORRECT, lines 7–11 and 98–100, for the distinction between linear and cyclic listings.** Problem 1 allows a linear listing. Remark 12 concerns the endpoints produced by the specified algorithms, and the same paper separately reports cyclic examples through six vertices. Chang’s abstract states a consecutive-tree listing for finite connected graphs with distinguishable parallel edges. The Zenodo record was inaccessible through the browser, so I checked the linked manuscript’s abstract and did not independently verify the quoted sentence or its proof. [Problem 1 and the Gray-code definition](https://arxiv.org/pdf/2603.28614#page=2) · [Remark 12](https://arxiv.org/pdf/2409.15793#page=9) · [Small-graph experiments](https://arxiv.org/pdf/2409.15793#page=15) · [Chang’s manuscript and archive reference](https://hexagonmath.org/2612.03113v1)

The theorem in line 13 follows from the hand argument above. The local edits at lines 57 and 71 suffice to remove the proof ambiguities. The coverage correction at line 90 affects only the description of the experiments. I make no novelty claim.
