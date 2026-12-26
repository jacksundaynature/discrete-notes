# Referee report on AMR-2026-171, frozen v1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about version 1 of [AMR-2026-171](../papers/tars-graphs-pancyclic/paper.md), on proper interval graphs, which was not published; the line numbers refer to it. The hand proof of the base case that it gives is used in the published text. The programs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `93db035281b3c2720a528160fde4c9412fde6aff3fd800442c6ec46736943e96`.

**Verdict — CORRECT. No claim needs withdrawal.** Theorems 1 and 2 hold with the stated hypotheses. The 21-family base is sufficient, and the induction covers every claimed length. I give a short hand proof of the base below, so the pancyclicity theorem can also be made entirely independent of computation.

**COMPUTED.** I reproduced all three output files byte for byte. I also checked the Hamilton cycles returned for all 273,191 connected graphs of orders 3 through 9 against the definition of TARS adjacency. The unrestricted question remains unresolved by this report.

Line numbers refer to the frozen `paper.md` unless a filename is given. All ten entries in `SHA256SUMS` passed verification. The SHA-256 of the manifest begins `feebee3fde74524a`.

## 1. Definition, scope and reduction

| Lines | Verdict | Finding |
|---|---|---|
| 9, 13 | **CORRECT** | The vertices are all dominating sets. A move adds or deletes one vertex, or exchanges an occupied vertex for an unoccupied neighbour. Slides apply at every cardinality. The quotation, including “pancylic,” matches §4. [Messinger and Pipes, arXiv:2502.17227v3, §§1.1 and 4](https://arxiv.org/pdf/2502.17227) |
| 9, 42–46 | **CORRECT** | Theorem 1 requires a connected seed of order at least two. Theorem 2 requires at least one edge. Carry these qualifications into the abstract, since its combined affirmative answer can be read as asserting Hamiltonicity even for an edgeless seed. Such a seed has just one dominating set. |
| 17 | **CORRECT** | Interpret a replacement as a move to an unoccupied position. If the target is occupied, the set operation merely deletes one element, an edge already allowed. |
| 40 | **CORRECT** | The consecutive closed-neighbourhood characterization is valid. Connectedness forces an edge across each cut between successive positions, and consecutiveness then forces the two boundary vertices to be adjacent. |
| 46 | **CORRECT** | Complementation gives a bijection onto the dominating sets and preserves every required edge with the move direction reversed. A spanning subgraph suffices. |
| 46, length 4 | **CORRECT** | For \(n\ge3\), no interval of size at least two is contained in \(\{1,n\}\). The four displayed faces give a square after complementation. For \(n=2\), the connected seed is \(K_2\) and its TARS-graph is \(K_3\). |
| 48 | **CORRECT** | The Cartesian product identification and the application of Corollary 3.3 are valid. Isolated vertices each give a one-vertex factor. [Messinger and Pipes, Proposition 3.1 and Corollary 3.3](https://arxiv.org/pdf/2502.17227#page=10) |
| 9, 50 | **CORRECT** | Positive powers \(P_n^s\) have the required order, since \(N[i]=[\max(1,i-s),\min(n,i+s)]\). For \(P_8^2\) the minimum degree is two. In its complement, vertex 1 reaches \(4,\ldots,8\) directly, and vertex 8 reaches 2 and 3. Thus neither a leaf reduction nor a nontrivial join decomposition applies directly. |

For line 40, a short self-contained justification also resolves any uncertainty about which formulation of the ordering theorem is being cited. In a proper interval representation, sorting by left endpoint sorts the right endpoints in the same weak order, giving consecutive closed neighbourhoods. Conversely, write \(r_i=\max\{j:v_j\in N[v_i]\}\). If \(i<j\le r_i\), consecutiveness at \(v_{r_i}\) gives \(r_j\ge r_i\). If \(j>r_i\), this follows from \(r_j\ge j\). Hence the intervals
\[
[i,\ r_i+i/(n+1)]
\]
have strictly increasing right endpoints and realize exactly the prescribed graph. For a cut after \(i\), any crossing edge \(v_pv_q\), \(p\le i<i+1\le q\), first gives \(v_pv_{i+1}\) and then \(v_iv_{i+1}\) by consecutiveness.

For line 46, \(V\setminus F\) dominates precisely when it meets every \(N[v]\). A slide \(i\to i+1\) in \(F\) becomes the slide \(v_{i+1}\to v_i\) in the complement. Extra slides available in \(G\) cause no problem. For line 48, domination is componentwise and a move changes exactly one component. Remove the singleton factors first, then apply the cited corollary repeatedly to the remaining components. At least one remains by the edge hypothesis.

## 2. The two inductions

### Split and splice — CORRECT, lines 19–28

**PROVED.** In the deletion \(D\), every forbidden interval containing 1 is automatically avoided. In the link \(L\), such an interval loses its first point. The only possible singleton constraint comes from \(\{1,2\}\). When it occurs, point 2 is unavailable, and every original interval meeting \(\{1,2\}\) contains 2, since singleton intervals are excluded. All the surviving restrictions therefore lie on \([3,m]\). In the other case they lie on \([2,m]\) and have size at least two.

Downward closure gives \(L\subseteq D\). Point 3 is first or second in the link whenever \(m\ge3\). The two parts of \(\Delta\) are disjoint, and adjoining 1 preserves the moves used inside \(L\).

The splice replaces the edge \(\emptyset\!-\!\{3\}\) of \(Z\) by a path with \(r\) new vertices. The two joining moves toggle 1. All new vertices contain 1 and all old vertices omit it, so the cycle is simple and has length \(a+r\). The retained edge to \(\{2\}\) and the new edge to \(\{1\}\) give the required neighbours of \(\emptyset\).

### Lemma 1 — CORRECT, lines 30–32

**PROVED.** The two \(m=2\) cycles cover the square and triangle cases, respectively. For \(m\ge3\), the deletion has at least two ground points. A one-point link has exactly the path \(\emptyset,\{3\}\). In every larger link the induction prescribes both edges at \(\emptyset\), one of which is \(\emptyset\!-\!\{3\}\). Deleting it gives a spanning path with the correct endpoints in either ordering of the link. Splicing covers \(|D|+|L|=|\Delta|\) vertices. This argument is independent of Lemma 2.

### Lemma 2, finite base — CORRECT, lines 34–36

**COMPUTED.** Removing all nonminimal forbidden intervals preserves both the vertex set and the move graph. In an antichain, ordering the intervals by left endpoint makes both endpoint lists strictly increasing. Conversely, two strictly increasing lists paired entrywise with \(s_i<e_i\) give exactly one such family. This includes the empty family.

I independently enumerated the two endpoint lists, tested interval containment from the definition, and searched simple paths beginning at \(\emptyset,\{1\}\) and ending at \(\{2\}\). The last vertex closes the cycle to \(\emptyset\). For \(m=2,3,4\) I obtained \(2,5,14\) families and \(2,17,125\) required family-length pairs, respectively. All **144** pairs had witnesses. The range begins at \(m=2\), as in the lemma.

### Lemma 2, induction step — CORRECT, line 36

**PROVED.** Put \(d=|D|\) and \(b=|L|\). Every nonconsecutive pair is allowed, since it contains no interval of size at least two. On four consecutive ground points this gives \(1+4+3=8\) faces, and on three it gives \(1+3+1=5\). Thus \(d\ge8\) and \(b\ge5\) for \(m\ge5\).

The triangle always exists. For the other lengths the induction gives
\[
A=\{3\}\cup[5,d],\qquad B=\{2,3\}\cup[5,b]
\]
as available cycle and path orders, respectively. The path of order two is direct. For every other listed order one deletes the prescribed edge at \(\emptyset\) in the link cycle, retaining all its vertices. In particular there is no assumption that a prescribed 4-cycle exists.

The two translates give
\[
(A+2)\cup(A+3)=\{5,6\}\cup[7,d+3].
\]
The next length is \((d-1)+5=d+4\), where \(d-1\ge5\) and \(5\le b\). The remaining interval is \(d+[5,b]\). This works also for \(b=5\), when that interval consists of one integer. The largest sum is \(d+b\). The splice preserves the prescribed path at every length.

### Optional hand proof replacing the finite search at line 36

**PROVED.** Use \(ij\) for \(\{i,j\}\), \(i\) for \(\{i\}\), and \(0\) for \(\emptyset\). The triangle \(0,1,2,0\) works throughout. At \(m=2\) this suffices.

For \(m=3\), the deletion on \(2,3\) has a triangle and the link has \(b=2,3\), or \(4\) faces. Use the first \(r\) vertices of the following paths as applicable, choosing a path ending at \(3\) for each \(r\):
\[
(0,3),\qquad (0,2,3),\qquad (0,2,23,3).
\]
The second path is available when \(b\ge3\), and the third when \(b=4\). Splicing with the triangle gives every length from \(5\) through \(3+b\). If \(d=4\), the one remaining length \(4+b\) follows from Lemma 1.

For \(m=4\) we have \(5\le d\), \(3\le b\le d\). The same translates \(A+2,A+3\) cover \(5\) through \(d+3\), even for \(d=5\). If \(b=4\), Lemma 1 supplies \(d+4\). If \(b\ge5\) and \(d\ge6\), the argument of line 36 applies since \(d-1\ge5\). This leaves only \(d=b=5\). Then \(L=D\), and the five faces in \(D\) are exactly \(0,2,3,4,24\). Lemma 1 gives length 10. For length 9 use
\[
0,\ 1,\ 12,\ 13,\ 3,\ 4,\ 14,\ 24,\ 2,\ 0.
\]
All the faces containing 1 are lifts from \(L\). The slides are \(12\to13\), \(3\to4\), and \(14\to24\), and every other step is a toggle. This completes the base by hand.

## 3. Programs and controls

**COMPUTED.** I ran copies in the assigned working directory with Python assertions enabled and C++17 optimization. All three outputs matched the frozen files byte for byte. I also conducted independent checks of the base, family counts, ordered graph counts, dominating-set totals and connected graph counts, and a second C++ run with explicit witness validation.

| Item and lines | Verdict | Audit |
|---|---|---|
| `lemma.py` 4–20, 59–67 | **CORRECT** | The masks test containment, a slide exchanges one occupied and one unoccupied consecutive bit, and the two strictly increasing endpoint lists enumerate the interval antichains once each. The deletion and link implement both cases of line 22. |
| `lemma.py` 21–34, 36–58, 68–83 | **CORRECT** | The base search fixes orientation and keeps the final singleton for the last step. The recursive path orientation works for either position of point 3. The checker tests length, distinctness, membership, prescribed endpoints and wraparound. The triangle is supplied directly. |
| `graphs.py` 6–16, 28–39 | **CORRECT** | The nondecreasing right reaches with \(r_i\ge i+1\) enumerate every connected proper interval graph in a suitable order. The counts refer to ordered presentations and can repeat isomorphism types. Direct domination counts fix the required range independently of the recursion. |
| `graphs.py` 17–27, 35–44 | **CORRECT** | The checker complements the faces, tests every dominating set and each cyclic transition, and separately checks length 4. I confirmed the original \(P_6\) cycle passes and the exchange introduces invalid face-mask transitions \(5\to17\) and \(9\to4\). |
| `graphs.py` 45–51, `output/graphs.out` 9 | **CORRECT** | The minimum degree and complement-connectivity test for \(P_8^2\) agree with the direct argument above. |
| `gen.cpp` 8–34, `run_checks.sh` 9–10 | **CORRECT** | Deleting a leaf of a spanning tree leaves a connected graph. Reattaching a vertex to each nonempty subset therefore covers every class. The colour refinement is isomorphism-invariant, and all permutations within equal-colour cells are tried. A colour collision only enlarges the search. Equality of full upper-triangle codes implies isomorphism, and 36 bits suffice at order 9. |
| `ham.cpp` 10–28, 31–45 | **CORRECT** for the tested range | Extension adds an unused neighbour. A suffix reversal joins the pivot to the old endpoint and preserves all other required path edges. Full reversal preserves the path. Success requires a spanning path with adjacent ends. The line 11 shortcut for \(N<3\) is unreachable here, since \(V\) and the two sets obtained by omitting opposite endpoints of an edge are distinct dominating sets. |
| `run_checks.sh` 11–14, `output/ham.out` 15–16 | **CORRECT** | The TAR-only control was run at \(n=5\) on all 21 connected classes. All failed as expected. The TAR graph is bipartite by cardinality parity and has odd order by the dominating-set parity result cited in [Messinger and Pipes, §1](https://arxiv.org/pdf/2502.17227#page=2). |
| Lines 54, 58, `README.md` 7–10 | **CORRECT** | The evidence labels and ranges agree with the programs. For precision, say “interval antichains, representing all families” and “connected proper interval presentations of orders 2–8.” The TAR-only control range should be explicit at line 54. |

The following counts reproduce `output/lemma.out` lines 1–7, `output/graphs.out` lines 1–7 and `output/ham.out` lines 1–14.

| Order | Interval antichains | Anchored cycles checked | Connected proper interval presentations | TARS cycles checked | Connected isomorphism classes with a Hamilton witness |
|---:|---:|---:|---:|---:|---:|
| 2 | 2 | 2 | 1 | 1 | — |
| 3 | 5 | 17 | 2 | 8 | 2 |
| 4 | 14 | 125 | 5 | 49 | 6 |
| 5 | 42 | 819 | 14 | 300 | 21 |
| 6 | 132 | 5,257 | 42 | 1,878 | 112 |
| 7 | 429 | 33,929 | 132 | 12,046 | 853 |
| 8 | 1,430 | 221,972 | 429 | 79,043 | 11,117 |
| 9 | — | — | — | — | 261,080 |

For an independent check on graph generation, I counted all unlabelled graphs by averaging \(2^{o(\pi)}\) over vertex permutations, where \(o(\pi)\) counts orbits on unordered pairs. I then recovered connected counts \(c_j\) from the component decomposition
\[
\sum_{n\ge0}g_n x^n=\prod_{j\ge1}(1-x^j)^{-c_j}.
\]
This gave the last column at every tested order. In the second Hamilton run I retained each successful permutation, recomputed domination by taking unions of closed neighbourhoods, checked coverage and uniqueness against all subsets, and tested every transition including the closing edge by set differences against the seed adjacency. All 273,191 witnesses passed.

Two small reproducibility edits would help. `lemma.py` line 1 names Lemma 1, while lines 39–41 and 80–82 implement the length range of Lemma 2. Also, `graphs.py` line 44 prints the negative control result without enforcing it. An explicit assertion would make an unexpected acceptance fail the run. The recorded control succeeded.

## 4. Scope and related results

**CORRECT — lines 9, 50, 54, 60–69.** The source already covers paths through Corollary 2.3 and complete graphs through Corollary 3.7. Its §4 reports pancyclicity through order 5 and a conditional single-slide computation through order 8. The report’s order-9 experiment concerns Hamiltonicity alone. Neither the interval proof nor the finite search settles the unrestricted question. [Messinger and Pipes, §§2–4](https://arxiv.org/pdf/2502.17227)

I found no immediate deduction of both theorems from the reconfiguration or Gray-code results I checked. The distinction matters even for the first induction. With forbidden pairs \(12,23\), the allowed word \(101\) becomes forbidden \(011\) when the leftmost 1 moves right. Thus the flip-swap closure hypothesis fails. A cyclic 2-Gray code also permits two-bit changes beyond the slides allowed here. The cited work on dominating graphs concerns TAR Hamilton paths, which lack the prescribed closing edges and cycle-length guarantees used in the splice. [Sawada, Williams and Wong, *Inside the Binary Reflected Gray Code*](https://arxiv.org/abs/2105.03556) · [Adaricheva et al., *Hamilton Paths in Dominating Graphs of Trees and Cycles*](https://arxiv.org/abs/2112.04448)

The reference check on 2026-12-26 JST covered the v3 source, web and arXiv searches for TARS pancyclicity and Hamiltonicity, proper interval domination reconfiguration, Gray codes for dominating sets, and flip-swap and adjacent-swap Gray codes. The dated search account at line 62 is the authors’ account. I make no novelty claim.
