# ANS-1028 — Confirmation review of report 171, frozen v2

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of version 2 of [AMR-2026-171](../papers/tars-graphs-pancyclic/paper.md); the line numbers refer to it. The hand proofs of the base cases were put in afterwards, with small edits; this was not reviewed again. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `fad19f6311dbb2ba195a165010a07713df001f12cfb85496e2b18ff31c73bea6`.

**Verdict: CORRECT.** The TARS-graph of every proper circular-arc graph with at least one edge is pancyclic. Both finite bases admit short hand proofs, so the theorem can be made independent of computation.

Line numbers refer to `frozen-v2/paper.md`, SHA-256 `9b868475…`. The manifest matches `f5f1f8ab…`. Line 3 still says “version 1” in the requested snapshot.

## Proof review

- **CORRECT — PROVED. Cyclic deletion, link and splice, lines 40–46.** Cutting at \(1\) turns every forbidden arc avoiding \(1\) into an ordinary interval. A forbidden arc through \(1\) leaves a prefix and a suffix, possibly empty, which together form a cyclic interval in the remaining order. A singleton constraint forces out its point. Every constraint touching a forced-out point is then automatically satisfied, and every surviving constraint retains cyclic consecutiveness and size at least two. The two path layers are disjoint. The joining and closing edges both toggle \(1\). No wraparound slide is used.

- **CORRECT — PROVED. Theorem 1, lines 48–50.** An empty link ground set leaves only \(\{1\}\) outside \(D\), and the slide \(2\to1\) finishes the path. Otherwise the link induction supplies the first-point endpoint \(s\). For \(s=3\), the deletion has at least two points and Lemma 1 supplies the required edge at \(\emptyset\). Closing the spanning path is valid since \(|\Delta|\ge3\) for \(m\ge2\).

- **CORRECT — PROVED. Lemmas 2 and 3, lines 34–36 and 52–54.** The hand bases appear below. In Lemma 3 the deletion cycle contains both candidate edges at \(\emptyset\), so either choice of \(s\) works. For \(d=|D|\ge6\), the translates of \(\{3\}\cup[5,d]\) by 2 and 3 cover \([5,d+3]\). For \(b=|L|=4\), Theorem 1 supplies the last length. For \(b\ge5\), use \((d-1)+5\) and then \(d+[5,b]\). The bounds in line 54 suffice, and every splice preserves \(\emptyset\{1\}\).

- **CORRECT — PROVED. Theorem 2, lines 58–60.** Consecutive adjacency ensures every closed neighbourhood has size at least two. Complementation reverses toggles and slide directions and gives a spanning embedding. A closed neighbourhood contained in a nonadjacent pair would have to consist of its centre and its sole neighbour, a contradiction. In a complete graph of order at least three every pair is allowed. This supplies the square, and \(K_2\) gives a triangle.

- **CORRECT — PROVED. Connected proper circular-arc graphs, lines 62–64.** To make “the arcs before it end even earlier” precise, lift the starts periodically to the line. Their corresponding ends increase strictly, since an inversion would give containment. Thus a missed successor leaves an uncovered gap before its start. Two such gaps separate two nonempty groups of arcs. Cutting the order at the sole gap, if present, gives all required consecutive edges. Increasing ends also make the earlier arcs reaching the start of \(u\) a terminal block of predecessors. The starts in \(u\) form an initial block of successors. Their union with \(u\) gives the cyclic closed neighbourhood, including the full-circle case. Distinct endpoints are a valid standard representation convention. [Proper circular-arc representation result](https://www.sciencedirect.com/science/article/pii/S0166218X16305091)

- **CORRECT — PROVED. Disconnected reduction, line 64.** Domination is componentwise and each move changes one component, giving the Cartesian product. Discard the one-vertex factors from isolates. At least one nontrivial factor remains, and repeated application of the cited corollary combines the nontrivial components. [Messinger and Pipes, Proposition 3.1 and Corollary 3.3](https://dmtcs.episciences.org/articles/18009/download#page=10)

- **CORRECT — PROVED. Examples and scope, lines 9 and 62–66.** For \(C_n^k\), put starts at the integers modulo \(n\) and use clockwise arcs of length \(k+\tfrac12\) for \(1\le k<\lfloor n/2\rfloor\). Intersection is exactly cyclic distance at most \(k\). Larger powers are complete. For \(P_n^k\), use intervals \([i,i+k+\tfrac12]\) on a line and embed the model in a circle leaving a gap. The same embedding works for any proper interval model. The edge hypothesis governs the examples. For the scope assertion, take \(k\ge2\) and \(n\ge4k+3\). Both powers contain triangles, and both complements are connected since any two vertices have a common vertex outside their two closed neighbourhoods. Thus neither power is a join in this range. For \(k=1\), paths are forests.

- **CORRECT — scope and open question, lines 9, 13 and 70.** Section 4 of [Messinger and Pipes](https://dmtcs.episciences.org/articles/18009/download#page=13) asks the general question. The order hypothesis and the finite Hamilton-cycle computation leave the unrestricted problem unresolved. A targeted web and arXiv search on 2026-12-26 JST for TARS-graph pancyclicity, Hamiltonicity, solutions and counterexamples found no general resolution. This is a literature-status observation. Under line 13, an edgeless seed gives a one-vertex TARS-graph and satisfies the cycle-length condition vacuously. For the Hamiltonian question one should restrict to seeds with at least one edge.

## Short hand proof of both bases — PROVED

Write \(0=\emptyset\), \(i=\{i\}\), \(ij=\{i,j\}\), \(d=|D|\), \(b=|L|\). The triangle \(0,1,2,0\) always works. Use Lemma 1 for the interval Hamilton length and Theorem 1 for the cyclic Hamilton length. This settles \(m=2\).

**Intervals, line 36.** For \(m=3\), \(d\in\{3,4\}\) and \(2\le b\le4\). Splice the deletion triangle with link paths
\[
(0,3),\qquad(0,2,3),\qquad(0,2,23,3)
\]
of each size at most \(b\). Point \(3\) always survives. This covers \(5,\ldots,3+b\), leaving at most the Hamilton length.

For \(m=4\), \(d\ge5\) and \(3\le b\le d\). The translates by 2 and 3 in line 36 cover \([5,d+3]\) even for \(d=5\). The Hamilton length handles \(b=4\), and line 36 works for \(b\ge5,\ d\ge6\). If \(d=b=5\), then \(D=L=\{0,2,3,4,24\}\). For length 9 use
\[
0,1,12,13,3,4,14,24,2,0.
\]
This preserves both prescribed edges.

**Cyclic intervals, line 54.** For \(m=3\), \(3\le d\le4\). If \(b=1\), the triangle and Hamilton cycle suffice. Otherwise both layers have paths from \(0\) to \(s\) of every size from 2 through their respective orders. On two points \(s,u\), these are \(0,s\), \(0,u,s\), and \(0,u,su,s\) whenever available. A one-point layer uses \(0,s\). Splicing gives all lengths from 4 through \(d+b\).

For \(m=4\), \(d\ge5\). If \(b=2\), both end points \(2,4\) were forced out of the link, so \(s=3\). Splicing gives 5 and \(7,\ldots,d+2\). For 6 use
\[
0,1,2,24,4,3,0.
\]
The pair \(24\) is always allowed in the ordinary deletion. If \(b\ge3\), the sums in line 54 cover through \(d+3\), and the same argument as above leaves only \(d=b=5\). Here \(L=D\) forces \(s=2\). Splice \(P=(0,4,24,2)\) with \(Q=(0,3,4,24,2)\) for length 9. Theorem 1 gives 10.

For \(m=5\), \(d\ge8\) and \(b\ge3\). At \(b=3\) the two translates already reach \(d+b\). For \(b\ge4\) line 54 applies verbatim. This completes both bases.

## Independent checks — COMPUTED

**CORRECT — lines 36, 54 and 74.** I enumerated all subfamilies of the candidate blocks in the requested base ranges, retained antichains, constructed adjacency from symmetric differences, and searched for simple cycles with the prescribed edges. Removing nonminimal forbidden sets preserves every face and edge. The frozen scripts reproduced the following counts.

| \(m\) | Interval families | Interval lengths checked | Cyclic families | Cyclic lengths checked by `arcs.py` |
|---:|---:|---:|---:|---:|
| 2 | 2 | 2 | 2 | 2 |
| 3 | 5 | 17 | 9 | 25 |
| 4 | 14 | 125 | 48 | 389 |
| 5 | — | — | 245 | 4,826 |

`arcs.py` lines 70–72 omit length 4. My independent search also found both required Hamilton squares at \(|\Delta|=4\), one each at \(m=2,3\). This gives **5,244** cyclic family-length cases including those squares. The \(m=5\) search used bounded randomized restarts and found a witness for every requested case.

**CORRECT — COMPUTED, line 74.** `graphs.py` lines 44–56 reproduced 54,123 cycles in total and rejected the corrupted control. Its cycle-power range is \(k=1,2,3\) and \(2k+1\le n\le11\), plus 400 sampled connected proper circular-arc graphs of orders 3–9. The smaller omitted cycle powers are complete graphs. The hand proof above covers the entire stated class.
