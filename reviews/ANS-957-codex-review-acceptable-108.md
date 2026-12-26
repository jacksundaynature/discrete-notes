# ANS-957 — Referee report on Report 108

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a working note (`REPORT.md`) from which [AMR-2026-108](../papers/acceptable-graphs-rigidity-matroid/paper.md) was made; its line numbers and the manifest digest refer to that note. Section 8 of the paper lists the later changes, which were not reviewed. The programs of the reviewer are not included. In this copy the request number in the title is replaced, and a citation mark with a file path and the words that name the working folder of the reviewer are removed. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `aed9f91b263ada9415152dfb3c62a3822ae751029cd5a7c97d339f733fcc5201`.

**Theorem 1, lines 19–28 and 77–90 — CORRECT. Proposition 2, lines 43–73 — CORRECT.** The classification holds throughout the stated domain. The positive case \(T\) has a finite exact certificate, supplied below. The exclusion at \((2,7)\) also has a short direct proof. I found no gap in the classification that depends on a random rank rejection.

Two source corrections matter for readers checking the proof. In Dewar–Vermant §3.2, \(K_{2,n}\) should read \(K_{2,n-2}\) for a graph of order \(n\), and the induction considers subsets of the **new** bipartition. The constructions used on line 90 satisfy the required degree condition. The prior-work search was incomplete because several services refused access. The one permitted GitHub code search returned HTTP 429.

I checked the frozen `SHA256SUMS` digest, beginning `b0cbdb69`, and all seven listed files matched. Line numbers below refer to the frozen `REPORT.md` unless a different file is named. **PROVED** denotes a mathematical argument, including results deduced from cited theorems. **COMPUTED** denotes a finite check with its range and method specified. A successful modular minor gives an exact proof of generic independence. A failed modular minor alone has no such implication for dependence.

## 1. Source check

The source supplied with the project is Sean Dewar and Joannes Vermant, *Constructing pathological symmetric abstract rigidity matroids*, [arXiv:2610.12036v1](https://arxiv.org/abs/2610.12036v1), dated 8 October 2026. The quotations below are transcribed from that local version. I have restored mathematical typesetting, joined words split at line endings and omitted page numbers. I give the lemma statements, the complete text of §3.2 including its proof and figure caption, and a separate description of the figure.

### Definition and Lemmas 3.3–3.5

DV §3.1, pp. 6–7, extracted text lines 209–215, 250–251, 258–260 and 267–268.

> **Lemma 3.3.** Let \(d\ge 2\) and \(n\ge d+3\) be integers, and let \(N\) be a symmetric abstract \(d\)-rigidity matroid on \(K_n\). Let \(G=([n],E)\) be a graph satisfying the following:
>
> (i) \(E\) is a basis of \(N\);
>
> (ii) \(E\cup\{f\}\) is a circuit of \(N\) for each \(f\in E^c\); and
>
> (iii) \(G-e+f\) is not isomorphic to \(G\) for any \(e\in E\) and \(f\in E^c\).
>
> Then \(M_G(N)\) is a symmetric abstract \(d\)-rigidity matroid.

> We now define any graph satisfying all three conditions given in Lemma 3.3 to be \(N\)-acceptable.

> **Lemma 3.4.** Let \(G=([n],E)\) be a graph where \(|\deg_G(u)-\deg_G(v)|\ne 1\) for all \(u,v\in[n]\). Then \(G-e+f\) is not isomorphic to \(G\) for any \(e\in E\) and \(f\in E^c\).

> **Lemma 3.5.** Let \(d\ge 2\). If \(G\) is \(R_{d,n}\)-acceptable and contains no vertex of degree \(n-2\), then the cone of \(G\) is \(R_{d+1,n+1}\)-acceptable and contains no vertex of degree \(n-1\).

### Section 3.2

DV pp. 7–8, extracted text lines 289–330. The figure caption appears at the page break inside the proof.

> **3.2 Constructing even-order \(R_{2,n}\)-acceptable graphs**
>
> By Theorem 2.1, a graph \(G=([n],E)\) with \(n\ge 4\) is \(R_{2,n}\)-acceptable if and only if it is \((2,3)\)-tight, contains no \((2,3)\)-tight proper subgraphs with 4 or more vertices, and \(G-e+f\) is not isomorphic to \(G\) for any \(e\in E\) and \(f\in E^c\). Our aim now is to construct an infinite family of \(R_{2,n}\)-acceptable graphs with no vertex of degree \(n-2\). With this, we can apply Lemma 3.5 to prove Theorem 1.2. We will first construct even-order \(R_{2,n}\)-acceptable graphs.
>
> For the following lemma, we recall that a graph is a Minimally Isostatic Graph (MIG) if it is \((2,3)\)-tight and contains no \((2,3)\)-tight proper subgraphs with 3 or more vertices. We will also opt to denote our bipartite graphs by \(G=(X,Y,E)\), with \((X,Y)\) denoting a specific bipartite partition of the vertex set.
>
> **Lemma 3.7.** Let \(G=(X,Y,E)\) be a bipartite graph satisfying the following conditions:
>
> (i) \(G\) is a MIG;
>
> (ii) \(G\) has exactly two vertices \(x^*,y^*\) of degree \(\Delta_G\), and they are contained in \(X\) and \(Y\) respectively; and
>
> (iii) \(|\deg_G(u)-\deg_G(v)|\ne 1\) for all \(u,v\in X\cup Y\).
>
> Then there exists a bipartite graph with \(|X|+|Y|+2\) vertices satisfying the above conditions.
>
> *Proof.* First, observe that \(G\) must have minimum degree 3, since it is a MIG with at least 4 vertices (as the single MIG with three vertices, \(K_3\), is not bipartite). Choose any edge \(xy\) with \(x\in X\setminus\{x^*\}\) and \(y\in Y\setminus\{y^*\}\). (Such an edge must exist, as otherwise \(G\) is a forest and thus not
>
> Figure 2: A bipartite graph satisfying conditions (i), (ii) and (iii) in Lemma 3.7.
>
> a MIG.) We now perform two consecutive 1-extensions to form a new graph \(G'=(X',Y',E')\) as follows: (1) delete the edge \(xy\), then add the vertex \(a\) and edges \(ax,ay,ay^*\); (2) delete the edge \(ax\), then add the vertex \(b\) and edges \(ab,bx,bx^*\). It is easy to check that the new graph \(G'\) is bipartite and satisfies conditions (ii) and (iii).
>
> Suppose for the sake of contradiction that \(G'\) is not a MIG. Then there exist \(A\subseteq X\) and \(B\subseteq Y\) such that \(A\cup B\ne X\cup Y\) and the subgraph \(H'\subset G'\) induced by \(A\cup B\) is \((2,3)\)-tight. We suppose now that from the family of all such pairs \((A,B)\) inducing a \((2,3)\)-tight subgraph with at least 3 vertices, we chose \((A,B)\) to minimise \(|A|+|B|\). With this, we can assume that \(H'\) has minimum degree 3; if not, then we could always choose a strictly smaller subgraph, with the knowledge that, as \(H'\) is bipartite, this process cannot reduce the graph to a single edge. If \(a\notin A\) and \(b\notin B\), then \(H'\) is contained in \(G\), contradicting that \(G\) is a MIG. Suppose, without loss of generality, that \(a\in A\). Since the minimal degree of \(H'\) is 3, \(B\) must contain all of the neighbours of \(a\), namely \(b,y,y^*\). We now apply the same logic to see that \(x,x^*\in A\). Now fix the subgraph \(H\subset G\) induced by the vertex set \((A\setminus\{a\})\cup(B\setminus\{b\})\). As \(H'\) is \((2,3)\)-tight, the graph \(H\) must also be \((2,3)\)-tight. Since \(G\) is a MIG, we have that \(H\) has two vertices, contradicting that \(\{x,y,x^*,y^*\}\subseteq(A\setminus\{a\})\cup(B\setminus\{b\})\).
>
> The bipartite graph in Figure 2 satisfies conditions (i), (ii) and (iii) of Lemma 3.7. Applying Lemma 3.7 now generates an infinite family of bipartite \(R_{2,n}\)-acceptable graphs; one for each \(n=2k+8\) with \(k\) being a positive integer. Since each graph is bipartite, they cannot contain a vertex of degree \(n-2\); this is as the only bipartite graph with minimum degree at least 2 with a vertex of degree \(n-2\) is \(K_{2,n}\), which is not \((2,3)\)-tight (and hence not a basis of \(R_{2,n}\)).

### The outstanding cases and the degree condition

DV §4.1, p. 12, extracted text line 485.

> The remaining cases to check for \(d=2\) are for \(n\in\{8,9,11\}\).

DV Lemma 3.10, p. 10, extracted text lines 428–429.

> **Lemma 3.10.** For each \(n\ge 13\), there exists an \(R_{2,n}\)-acceptable graph with no vertex of degree \(n-2\).

**Lines 15–17 and 90 — CORRECT, PROVED.** Yes for all the requested orders. The last paragraph of §3.2 includes \(10,12\) as \(k=1,2\), and explicitly asserts the degree exclusion. Lemma 3.10 states both properties for every \(n\ge13\). In §3.3 the odd graph on \(2s+1\) vertices has degrees \(s,s-1,4,4\) and all remaining degrees 3 for \(s\ge6\). Its maximum is less than \(2s-1\).

Three details of the source are worth correcting when relying on the even construction.

- **DV lines 329–330 — WRONG as printed.** The expression “\(K_{2,n}\)” has the wrong order. On \(n\) vertices a vertex of degree \(n-2\) in a bipartite graph of minimum degree at least 2 forces the opposite part to have exactly \(n-2\) vertices. Each of those vertices must meet both vertices of the small part. Thus the graph is \(K_{2,n-2}\), with \(2n-4\) edges. The desired exclusion follows. In the actual family the two parts have size \(n/2\), which already suffices.
- **DV lines 314–315 — GAP in notation, repaired.** The text says “\(A\subseteq X\) and \(B\subseteq Y\)” and compares their union with \(X\cup Y\). Use \(X'=X\cup\{a\}\) and \(Y'=Y\cup\{b\}\) throughout that choice. A minimal offending tight set of order at least three has minimum degree at least three by tightness, deletion of a degree-two vertex and bipartiteness. Either new vertex forces both and all four old endpoints. Removing the two new vertices loses five edges and restoring \(xy\) recovers one, giving a proper old tight set on at least four vertices. This proves the induction used here.
- **DV lines 295–306 — WRONG for the literal two-vertex input if \(K_2\) is admitted by the displayed MIG definition.** \(K_2\) satisfies (i)–(iii) there, but a simple bipartite graph on four vertices has at most four edges and needs five. Add \(|X|+|Y|\ge4\) to Lemma 3.7. Figure 2 starts at ten vertices.

**COMPUTED.** Reading the vector edges of Figure 2 from the supplied PDF, indexing each row from 0 to 4 left to right, I get opposite-row neighbourhoods \(01234,012,013,024,034\). I checked the strict sparsity inequalities and every swap for this graph and its first extension. Their degree multisets are \(5^2,3^8\) and \(6^2,3^{10}\), respectively. The two separate examples in `even.out` also pass, with the second having degrees \(5^3,3^9\).

## 2. Definition and tools in the report

**Lines 7–14 — CORRECT, PROVED.** The three quantifiers agree with DV. The circuit family for \(M_G(N)\) consists of the copies of \(E\) together with those old circuits containing no copy of \(E\). This is the meaning of line 14. The distinction matters for the restriction argument on lines 115–118.

**Line 36 — CORRECT, PROVED.** For a Laman basis, a tight proper vertex set of size at least four has an internal nonedge because \(\binom{s}{2}>2s-3\) for \(s\ge4\). Adding it creates a dependent proper subset. Conversely, if every such set has at most \(2s-4\) edges, adding any nonedge respects sparsity on all proper vertex sets. Sets of size two and three obey the bound by simplicity. The full augmented graph has \(2n-2\) edges, and deletion of any one edge gives a Laman basis. This also explains why tight triangles are allowed.

**Lines 38–39 — CORRECT, PROVED.** Coning preserves independence and circuits by DV Theorem 2.7 and Lemma 2.8. The rank increases by \(n\), the number of added edges. Every new nonedge is an old nonedge. The old degrees increase by one and the apex has degree \(n\), so degree \(n-1\) is absent.

For the isomorphism step, deleting an apex edge lowers the apex to the absent degree \(n-1\). If the deleted edge is old, the apex remains universal in both graphs. An isomorphism may send it to another universal vertex. Compose with the transposition of those two universal vertices in the target, then remove the apex. This gives a forbidden old swap. The argument covers repeated cones with several universal vertices. After \(j\) cones the old degrees are \(\deg_G(v)+j\), every added vertex has degree \(n+j-1\), and the forbidden degree is \(n+j-2\).

## 3. Proposition 2

**Lines 43–49 — CORRECT, PROVED.** There are \(3+2t+3-t=6+t\) vertices and \(5t+3(3-t)=9+2t\) edges before the modification. Replacing one edge by five adds four edges and two vertices. The degree lists are \(5,3^7\), \(6,3^8\), \(7,4,3^9\). In \(H_{11}\), \(z\) gains \(b\), \(u\) gains \(a\), and the two endpoints of the removed edge each recover one incidence. The forbidden degrees are \(6,7,9\), respectively.

**Lines 51–52 — CORRECT, PROVED.** Without \(z\), the original graphs consist of internally disjoint \(u,v\)-paths of length three and, for \(H_8\), one of length two. In \(H_{11}-z\) the altered portion has edges \(ux_1,x_1b,ba,ay_1,y_1v,ua\). In particular \(ux_1ba u\) is a four-cycle. No triangle occurs. Removing all vertices outside \(\{u,v,a\}\) in any order costs at most two edges per vertex, and the remainder has at most \(ua\). This works in every induced subgraph. The induction starts at three vertices with at most two edges and gives \(2s-4\). The equality case without \(z\) is real, for example that four-cycle in \(H_{11}\).

**Lines 54–58 — CORRECT, PROVED.** Each chosen neighbour supplies one edge to \(z\). The contribution from edges internal to a piece and edges to selected hubs is \(|Q\cap P|+h(P)\). The only other edges are the \(\delta\) hub edges. Hence
\[
e(W)=2k+H+\delta,\qquad 2|W|-4=2k+2r-2.
\]
There is no edge between distinct pieces.

**Line 60 — CORRECT, PROVED.** For a pair, the values for zero, one and two selected ends are \(0\), \(b-1\) and \(b-1\), respectively, where \(b\) counts selected ends whose own hub is present in the last two cases. For a selected singleton the value is the number of present hubs minus one. Thus \(h=1\) holds exactly for a fully selected piece with both hubs present. At \(r=0\) each hit piece costs one, and \(k\ge3\) forces at least two hits. At \(r=1\) each contribution is nonpositive and \(\delta=0\).

**Line 62 — CORRECT, PROVED.** With both hubs present in \(H_8,H_9\), \(H=3\) requires all three pieces in full, giving \(W=V\). For proper sets \(H\le2\), as required. Partial pairs give zero here, which is compatible with equality in (1).

**Lines 64–65 — CORRECT, PROVED.** In \(H_{11}\), \(b\) has hub \(a\), and \(y_1\) is the singleton. The edge \(ua\) contributes only to \(\delta\). With two hubs the complete inventory is

| \(T\) | Pieces capable of \(+1\) | \(\delta\) | Upper bound for \(H+\delta\) |
|---|---|---:|---:|
| \(\{u,v\}\) | \(x_2y_2,x_3y_3\) | 0 | 2 |
| \(\{u,a\}\) | \(x_1b\) | 1 | 2 |
| \(\{v,a\}\) | \(y_1\) | 0 | 1 |

With three hubs, \(H+\delta=5\) requires all four pieces in full. This is exactly \(V\). Integrality gives at most 4 on a proper set, and the required right side is 4. The equality excluded here is equality in the preliminary bound 5. Equality in (1) itself is allowed.

**Line 67 — CORRECT, PROVED.** For two and three vertices the maxima are one and three. The full set has exactly \(2n-3\) edges. This completes both rank conditions by line 36.

**Line 69 — CORRECT, PROVED.** The degree gaps in \(H_8,H_9\) are 2 and 3. An endpoint lost by a swap would acquire an absent degree.

**Lines 71–73 — CORRECT, PROVED.** Every endpoint in \(e\setminus f\) must originally have degree 4, since \(3\to2\) and \(7\to6\) are impossible. Only \(u\) has degree 4. There must be exactly one lost endpoint, so the edges share \(x\), and \(e=ux,\ f=xw\). The old neighbours of \(u\) are \(x_1,x_2,x_3,a\), all of degree 3. The gained endpoint must go from 3 to 4. In particular neither swap edge touches \(z\). The unique degree-7 vertex is fixed and the unique degree-4 vertex moves from \(u\) to \(w\). Preservation of nonadjacency to \(z\) forces \(w\in\{v,a\}\). The graph induced on \(N(z)\) is still \(3K_2\sqcup K_1\), so the isomorphism fixes \(y_1\). It would send the nonedge \(uy_1\) to the edge \(wy_1\). This excludes every swap, including those in which \(x=a\).

## 4. Theorem 1

**Lines 19–28 and 77 — CORRECT, PROVED.** Subtracting \(dn-\binom{d+1}{2}\) from \(\binom n2\) gives \(\binom{n-d}{2}\). The four rows partition the domain \(d\ge2,\ n\ge d+3\).

### \(n=d+3\)

**Lines 79–80 — CORRECT, PROVED.** If two missing edges meet at \(c\), restoring the third leaves the complete graph off \(c\). There are \(n-3=d\) surviving edges incident with \(c\), so the \(K_{d+2}\) circuit is proper even if all three missing edges meet at \(c\). Three disjoint missing edges need six vertices. When \(n\ge7\) the exchange in line 80 replaces \(ab\) by \(ac\) in the missing matching, realised by interchanging \(b,c\).

**Lines 81–82 — CORRECT, PROVED with a COMPUTED basis certificate.** The octahedron has 12 independent rows in the independent check below. After restoring \(f\), \(g\ne f\) must meet at least one of the two remaining matching edges. The two possible complements are \(P_4\) and \(P_3\sqcup K_2\), with isolates understood. Delete a vertex of complement degree two. One complement edge remains. \(K_5-e\) is a tetrahedron with a degree-three extension, and reinstating the deleted vertex is another degree-three extension. Thus every exchange gives a basis. The two untouched missing edges force the last pair of a perfect matching, so an isomorphic swap is impossible. All octahedron vertices have degree \(n-2\). Coning it fails (iii), as the control below confirms.

### \(n=d+4\)

**Line 84 — CORRECT, PROVED.** The prism has nine edges. A four-set spans at most four edges because no two triangles share an edge, and a five-set spans six by cubicity. These are the required bounds. Regularity gives (iii), and \(3\ne6-2\). Apply \(d-2\) cones, including zero for \(d=2\). DV §1.1 describes Tyomkyn’s basis-removal construction. The short direct check supplies all three acceptability conditions.

### \(n=d+5\)

**Line 86, \((2,7)\) — CORRECT, PROVED and independently COMPUTED.** DV §4.1 gives the exclusion and the counts. Here is a separate proof that avoids relying on a random rejection or a census.

An acceptable graph must have minimum degree at least \(d+1\), by the argument on line 97. Thus in the plane on seven vertices its 11 edges force degrees \(4,3^6\). Label the degree-four vertex \(6\), its nonneighbours \(0,1\), and its neighbours \(2,3,4,5\). Removing \(6\) leaves degrees \(3,3,2,2,2,2\). The graph is connected since two components would each need at least three vertices, and two triangles cannot have those degrees. Suppressing the degree-two paths gives either three paths between \(0,1\) or two cycles joined by a path. In the second case only two triangles joined by an edge fit. One of those triangles together with \(6\) spans five edges, violating the four-set bound.

The three path lengths sum to seven, with at most one length one. The following table exhausts the possibilities. Each word lists successive vertices. In each row applying the permutation to the original graph gives exactly the indicated exchange.

| Paths | Permutation | Delete | Add |
|---|---|---|---|
| \(01,021,03451\) | \((4\,6)\) | \(26\) | \(24\) |
| \(01,0231,0451\) | \((1\,2)(5\,6)\) | \(36\) | \(35\) |
| \(021,031,0451\) | \((1\,6)\) | \(46\) | \(14\) |

Thus all three fail (iii). The first also has a tight proper four-set. The two surviving (i)–(ii) classes agree with DV.

**Lines 86–87, \(T\) — CORRECT, COMPUTED with exact positive certificates.** The counts are \(16+2=18=3\cdot8-6\) and degrees \(5^4,4^4\). All 181 required bases have nonzero minors. A compact reproducible certificate appears in §5 below.

**Lines 87–88 — CORRECT, PROVED.** In the complement, both components remain connected when one edge is removed. A cross-edge would connect the whole graph. Within the path left by breaking the four-cycle only its endpoints can be joined to recover a cycle. After breaking the clique, its four vertices are the only possible location of a restored \(K_4\), since a four-cycle with a chord has five edges. Both cases force reversal of the deletion. The missing degree is 6. Use \(d-3\) cones.

### \(n\ge d+6\)

**Line 90 — CORRECT, PROVED.** With \(m=n-d+2\), \(m\ge8\). Proposition 2 covers \(8,9,11\), Figure 2 and Lemma 3.7 cover \(10,12\) and all larger even orders, and DV Lemma 3.10 covers every \(m\ge13\). Each seed avoids degree \(m-2\). After \(d-2\) cones the order is \(m+d-2=n\), the dimension is \(d\), and degree \(n-2\) is absent. The proof needs no cone from the octahedron.

## 5. Independent computation and audit of the frozen searches

### Method

I wrote `review.py` before reading the frozen scripts. It uses integer arithmetic modulo \(p=1\,000\,000\,007\), with independent uniform pseudorandom coordinates from Python `Random(100*n+d)` for each \((n,d)\). For edge \(ij\) I used blocks \(p_i-p_j,p_j-p_i\) at \(i,j\), zero elsewhere, and dense modular elimination. I required \(r=dn-\binom{d+1}{2}\) rows, tested \(E\), and separately tested all \(E-\{g\}+\{f\}\). These are exactly the single deletions of \(E+f\), including deletion of \(f\) through the original basis test. Since \(E+f\) has \(r+1\) edges, this decides the circuit condition whenever all tests succeed.

For each swap I compared the sorted lists of neighbour degrees and then backtracked over all compatible bijections, enforcing adjacency and nonadjacency at each step. The initial invariant only prunes impossible maps. The original graphs, coordinates and isomorphism routine were independent of the frozen code.

### Named graphs and controls

**Lines 94–95 and `verify.out` lines 1–13 — CORRECT, COMPUTED.** Each row below passed the original basis test. The middle column counts full-rank exchanges and the last counts isomorphic exchanges.

| Graph | \((d,n)\) | Full-rank exchanges / total | Isomorphic |
|---|---:|---:|---:|
| \(H_8\) | \((2,8)\) | 195/195 | 0 |
| \(H_9\) | \((2,9)\) | 315/315 | 0 |
| \(H_{11}\) | \((2,11)\) | 684/684 | 0 |
| Triangular prism | \((2,6)\) | 54/54 | 0 |
| Octahedron | \((3,6)\) | 36/36 | 0 |
| \(T\) | \((3,8)\) | 180/180 | 0 |
| Cone of prism | \((3,7)\) | 90/90 | 0 |
| Cone of \(H_8\) | \((3,9)\) | 315/315 | 0 |
| Cone of \(T\) | \((4,9)\) | 260/260 | 0 |
| Cone of octahedron | \((4,7)\) | 54/54 | 6 |
| \(K_4-e\) | \((2,4)\) | 5/5 | 5 |
| Frozen seven-vertex control | \((2,7)\) | 110/110 | 6 |
| \(H_8-x_1y_1+uv\) | \((2,8)\) | 155/195 | 5 |

The \(K_4-e\) test is outside the theorem’s domain and exercises the swap test. For the cone of the octahedron, restoring a missing pair \(ij\) and deleting the spoke from \(i\) replaces that missing pair by one containing the apex. The complement remains a matching, giving two choices for each of three pairs. A further control, \(K_4\) with edges \(04,15,45\) added on vertices \(0,\ldots,5\), failed the planar basis test as required by the \(K_4\) circuit.

**Additional COMPUTED checks.** For \(H_8,H_9,H_{11}\) I checked the strengthened bound on every proper set of size at least four, respectively \(162,255,897\) sets containing \(z\) **if counted only through the relevant binomial sums**. More explicitly, the reproducible ranges are all \(\binom nk\) sets for each \(4\le k<n\), with \(z\) either present or absent. The counts of sets containing \(z\) attaining \(2k-4\), in increasing order of \(k\), were \((16,11,8,7)\), \((24,17,12,9,8)\), and \((28,17,12,10,8,8,9)\). Without \(z\) there was just one equality at size at least four across the three graphs, the four-cycle of \(H_{11}-z\).

### A checkable certificate for \(T\)

**Lines 86–87 — PROVED by finite exact computation.** Label the two sides \(0,1,2,3\) and \(4,5,6,7\), with extra edges \(01,23\). My second calculation in `extra.py` used the following placement modulo 1009, in vertex order:
\[
\begin{pmatrix}
6&19&13\\9&13&8\\2&18&14\\7&18&2\\
11&3&13\\7&5&13\\6&3&5\\11&16&18
\end{pmatrix}.
\]
Sort edges lexicographically with the smaller endpoint first. Use the rigidity rows above, with zero-based columns \(3i+j\), and omit columns \(0,1,2,4,5,8\). Write \(D(F)\) for the resulting \(18\)-row determinant. I obtained \(D(E)=862\). The entries in the second row are \(\prod_{g\in E}D(E-g+f)\pmod {1009}\).
\[
\begin{array}{c|rrrrrrrrrr}
f&02&03&12&13&45&46&47&56&57&67\\ \hline
 &703&419&956&636&866&28&980&69&871&972
\end{array}
\]
The product including \(D(E)\) is \(982\bmod1009\). Each factor is therefore nonzero. A zero polynomial over the integers would vanish at this placement modulo 1009. This proves generic independence of all required sets and supplies (i)–(ii) without a probabilistic inference.

### Exhaustive enumeration

**Lines 30–32 and 97–107 — CORRECT, COMPUTED.** I generated all simple graphs by adding one vertex with each possible neighbourhood to each preceding unlabelled representative. Isomorphism was tested on the resulting graphs directly. Deleting any vertex of a target graph proves completeness by induction. The numbers of unlabelled graphs at orders \(1,\dots,8\) were \(1,2,4,11,34,156,1044,12346\).

For planar graphs of the right size I tested all vertex subsets by the exact sparsity criterion, then checked the definition by modular ranks and isomorphisms on every survivor of (i)–(ii). In particular no planar rejection depended on a modular rank failure.

| \(n\) | \(2n-3\) edges | Laman | (i) and (ii) | All three | All three, avoiding \(n-2\) |
|---:|---:|---:|---:|---:|---:|
| 5 | 4 | 3 | 0 | 0 | 0 |
| 6 | 21 | 13 | 2 | 2 | 2 |
| 7 | 148 | 70 | 2 | 0 | 0 |
| 8 | 1,557 | 608 | 11 | 2 | 2 |

The two seven-vertex survivors of (i)–(ii) had 6 and 4 isomorphic swaps. The two acceptable eight-vertex degree lists were \(5,3^7\) and \(4^2,3^6\). An edge list for the second class is
\[
04,\ 05,\ 06,\ 14,\ 15,\ 16,\ 25,\ 26,\ 27,\ 35,\ 36,\ 37,\ 47.
\]

I also recovered the higher-dimensional rows independently.

| \((d,n)\) | Right edge count | Minimum degree \(\ge d+1\) | (i) and (ii) | All three | Avoiding \(n-2\) among acceptable |
|---|---:|---:|---:|---:|---:|
| \((3,6)\) | 5 | 1 | 1 | 1 | 0 |
| \((3,7)\) | 41 | 6 | 6 | 3 | 2 |
| \((3,8)\) | 663 | 64 | 45 | 6 | 3 |

**PROVED justification of the negative tests.** The rank bound on the other \(n-1\) vertices forces minimum degree \(d\) in a basis. At degree \(d\), some missing edge avoids the vertex because \(\binom{n-d}{2}>n-d-1\). Deleting an incident edge after restoring that nonedge violates the basis bound. This proves the pruning on line 97. For \((3,8)\), of the 64 candidates exactly 19 have a five-set spanning at least nine edges. Each such set either already violates independence or is tight with one internal nonedge, whose addition gives a proper dependent subset. All other 45 passed every modular basis test. This gives an exact exclusion certificate for every rejected candidate in that row too.

**Lines 94–97, 109–110 — CORRECT with scope qualifications.** In `search_d.py` lines 6–30 the colour refinement retains the old colour in the signature. Individualisation splits off a vertex, and equal open neighbourhoods within one cell give interchangeable nonadjacent twins. The branching therefore covers the isomorphism classes. Lines 51–69 extend every permissible complement by one edge and check each exchange. The report correctly qualifies one-placement rejections. The exact tests above remove that qualification for the displayed counts. Both `even.out` witnesses pass the independent tests, with 476 and 945 swaps. I verified the numerical agreement stated on line 110 using fresh code. I did not establish the provenance of the earlier run.

## 6. Consequences

- **Line 114 — CORRECT, PROVED.** Each positive row gives DV Theorem 1.2 by Lemma 3.3.
- **Lines 115–117 — CORRECT, PROVED.** The edge count of a new circuit is \(r=dn-\binom{d+1}{2}\). At the lower endpoints \(r=13>9\) for \(d=2\) and \(18>16\) for \(d=3\). At \(n=2d+4\) the difference \(r-(d+1)^2=(d^2+3d-2)/2>0\). DV Lemmas 2.5 and 2.9 therefore distinguish \(M\) from \(H\). The weak order and DV Theorem 2.10 handle \(d\le3\). For \(d\ge4\), DV Lemmas 2.6 and 2.11 apply at \(n=2d+4\) itself. Every copy of \(E\) spans all vertices, so the restriction to each \(K_{n-1}\) agrees with \(R_{d,n-1}\).
- **Line 118 — CORRECT, PROVED.** At six vertices the prism and \(K_{3,3}\) have the same edge count but different triangle counts. Thus no copy of \(K_{3,3}\) is a new circuit for the prism construction. For \(n\ge8\) the nine edges are below the new circuit size. Apply DV Theorem 2.4 to any purported family containing this member and use dependence of \(E\) in \(M\).
- **Lines 122–124 — CORRECT as limitations.** The argument classifies acceptable graphs. The nonexistence direction for the broader matroid questions would require an additional necessity argument. I did not verify the separate repository claim concerning Conjecture 4.1.

## 7. Prior-work check and access limits

Search date **26 December 2026 JST**. These findings describe the records I could inspect.

- **Lines 30–32 — CORRECT, documentary evidence plus independent COMPUTED confirmation.** The request spells the repository `AccelerateHumanity/open-math-swarm`. I verified the commit and the `why` field in the Conjecture 4.3 entry. It reports two graphs at six vertices, none at seven, and two of 608 at eight. The entry gives no \(9,11\) enumeration. The commit timestamp corresponds to **26 December 2026 JST**, with **25 December** the GitHub UTC calendar date. To avoid ambiguity on line 30, cite the hash or label the date convention. [Commit 83464d35](https://github.com/AccelerateHumanity/open-math-swarm/commit/83464d355091a33a271fb4bd113aeb0c2c2cf06c) · [Enumeration entry, lines 71–82](https://github.com/AccelerateHumanity/open-math-swarm/blob/83464d355091a33a271fb4bd113aeb0c2c2cf06c/cloud/run/r09.json#L71-L82)
- **Lines 128–129 — CORRECT as a limited search report. GAP for independent coverage of later versions and citations.** I searched the exact title and identifier with version, citation and bibliography terms, including arXiv HTML/PDF references, OpenAlex and Semantic Scholar. The supplied paper and indexed records identify v1. I found no later version or citing research paper settling the classification in the returned results. Direct version-history and citation-index requests were inaccessible. I checked the supplied text of Jackson and Tanigawa’s *A proof of Graver’s maximality conjecture* for the identifier, both author surnames and “acceptable”, with no match. [DV record](https://arxiv.org/abs/2610.12036) · [Indexed v1 record](https://www.arxiv.symmetricfunctions.com/paper/2610.12036v1) · [Jackson–Tanigawa](https://arxiv.org/abs/2612.32313)
- **DataCite — BLOCKED.** I tried the API with the identifier, “abstract rigidity” and matroid, “acceptable graph” and rigidity, “symmetric abstract rigidity”, “rigidity matroid” with year 2026, and “He, Zixuan” with rigidity, rigidity matroid, abstract rigidity, Dewar, Vermant and the two names together. The API requests were inaccessible. Indexed web searches of DataCite, Zenodo, arXiv and the author/topic combinations yielded no matching resolution that I could verify. These searches leave the DataCite result open. [DataCite Commons](https://commons.datacite.org/)
- **GitHub code search — BLOCKED.** I made exactly one code-search request for `2610.12036`. GitHub returned HTTP 429, `RATE_LIMITED`. I did not repeat it. The direct file and commit reads above used the supplied repository reference.

## 8. Disposition

**CORRECT — Proposition 2 and Theorem 1.** The positive cases have proofs or exact finite certificates. The exclusions at \(n=d+3\) and \((2,7)\) have direct proofs. The degree condition propagates through every required cone. The source’s even-order proof needs the local corrections in §1 of this review. The prior-work search remains incomplete in the services listed above. No novelty conclusion follows from this review.
