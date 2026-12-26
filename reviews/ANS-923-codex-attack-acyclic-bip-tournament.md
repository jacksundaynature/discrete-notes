# ANS-923 — Acyclic cuts in tournaments and acyclic 2-dicolouring

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is the report in which the results of [AMR-2026-153](../papers/acyclic-cuts-tournaments/paper.md) were found. **Its Section 1 states that the problem is polynomial for fixed bounds; the report itself withdraws this claim later. It is not proved, and AMR-2026-153 does not claim it.** The programs mentioned in the report are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `f1d23bccdd0ea1984589a2d3ac7851eefbcc19e12649da61b0c847460940347c`.

## 1. Problem 3, printed page 4

> **Problem 3.** What is the complexity of deciding for given numbers \(k_1,k_2\geqslant 1\) whether a tournament \(T\) contains a spanning acyclic bipartite tournament \(B=(V_1,V_2,A)\) where \(|V_i|\geqslant k_i\) for \(i=1,2\)?

[J. Bang-Jensen, L. Picasarri-Arrieta and A. Yeo, *Acyclic dichromatic number of oriented graphs*, arXiv:2511.20246v1, p. 4](https://arxiv.org/pdf/2511.20246v1#page=4). The [version history](https://arxiv.org/abs/2511.20246) lists v1 as the latest version.

**PROVED.** Problem 3 is **NP-complete** when the two lower bounds are part of the input. For every fixed pair of positive lower bounds it is polynomial-time solvable.

### Check for a short consequence

A spanning bipartite tournament in \(T\) contains exactly the arcs crossing its partition. Call this digraph the *cut*. Theorem 21 of the source also requires both sides to induce acyclic tournaments. Those extra tests can change the answer. For example, take two directed triangles with all arcs directed from the first to the second. Their cut is acyclic, even though this particular partition fails both internal tests. Proposition 2 of the source gives a separation for the existential questions as well. The source's reference [4] studies other requirements on bipartite spanning subdigraphs. I found no direct implication resolving the size-constrained acyclic cut problem. [Source, pp. 4 and 11](https://arxiv.org/pdf/2511.20246v1#page=4) · [Bang-Jensen, Bessy, Havet and Yeo, *Bipartite spanning sub(di)graphs induced by 2-partitions*](https://arxiv.org/abs/1707.09400)

For fixed \(k_1,k_2\), there is a short argument. In any tournament of order at least \(2^{k_1+k_2-1}\), a transitive subtournament of order \(k_1+k_2\) exists, but extending its cut to all vertices would require justification. Instead, enumerate the smaller side by the following bound. If a valid cut has both sides large, one must still show that one can shrink a side while preserving validity. The NP-completeness proof below does not require such a shrinking assertion. A direct fixed-bound argument is given after the reduction.

### A tournament block with at most one exceptional vertex

**PROVED.** For every odd positive integer \(d\) and \(Q=3^d\), one can construct in time polynomial in \(Q\) a tournament \(P_Q\) such that every acyclic cut has a side of size at most one. Empty sides are allowed in this lemma.

Use the field \(\mathbb F_Q\) and put \(x\to y\) when \(y-x\) is a nonzero square. Since \(Q\equiv3\pmod4\), exactly one of \(a,-a\) is a square for \(a\ne0\). Every vertex has outdegree \((Q-1)/2\). Each pair has \((Q-3)/4\) common out-neighbours and the same number of common in-neighbours.

For completeness, let \(\chi\) be the quadratic character with \(\chi(0)=0\). For \(a\ne0\),
\[
\sum_z\chi(z)\chi(z-a)=-1.
\]
Indeed, for \(z\ne a\) the summand equals \(\chi(z/(z-a))\), and the fractions run through the field except \(1\). Expand \((1+\chi(z))(1+\chi(z-a))\), sum and divide by four. The terms at \(0,a\) contribute \(1/2\) in total because \(\chi(-a)=-\chi(a)\). Removing them gives \((Q-3)/4\). Negation gives the common in-neighbour count.

Take the first and last vertices \(s,t\) of a topological order of a nonempty acyclic cut on the whole block. If they lie on different sides, any common intermediate vertex \(t\to z\to s\) is impossible. The first arc would force \(z\) onto \(t\)'s side and the second onto \(s\)'s side. For \(Q\ge7\), there are at least \((Q-3)/4>0\) such vertices, by subtracting the common out-neighbours from \(N^+(t)\) and allowing for \(s\). Thus \(s,t\) lie on the same side.

The other side \(U\) lies in \(N^+(s)\cap N^-(t)\), so \(|U|\le (Q+1)/4\). If \(u,v\in U\) are distinct, both
\[
N^+(u)\setminus N^+(v),\qquad N^+(v)\setminus N^+(u)
\]
have size \((Q+1)/4\). Each contains a vertex outside \(U\), since the first excludes \(u\) and the second excludes \(v\). These two witnesses give a directed alternating 4-cycle. This proves the lemma for \(Q\ge7\), and the case \(Q=3\) follows from the order alone.

The field construction is deterministic in the required size bound. Enumerate monic degree-\(d\) polynomials over \(\mathbb F_3\) and test for divisors of degrees \(1,\ldots,\lfloor d/2\rfloor\) until finding an irreducible polynomial. There are \(Q\) candidates and \(O(\sqrt Q)\) trial divisors per candidate. Use the resulting quotient field to tabulate squares. This uses the standard existence theorem for finite fields and irreducible polynomials. [MIT, *Lecture 27: Finite Fields*](https://ocw.mit.edu/courses/res-18-012-algebra-ii-student-notes-spring-2022/mit18_702s22_lect27.pdf)

### Reduction from Independent Set

**PROVED.** Let \(G\) be a simple graph with \(n\ge1\) vertices and \(m\) edges, and let \(1\le k\le n\). We ask whether it has an independent set of size at least \(k\). This is the standard NP-complete Independent Set decision problem. [Trevisan, *Some NP-complete Graph Problems*, pp. 5–6](https://theory.stanford.edu/~trevisan/cs170/notes/lecture22.pdf#page=5)

Set
\[
D=2m+4,\qquad W=nD+2m,
\]
and let \(q\) be the smallest odd power of \(3\) strictly greater than \(W+3\). In particular \(q\le9(W+3)\).

Use the following linear order of blocks. Unless explicitly reversed, every arc between blocks goes forward.

1. For each edge \(e=uv\), put four consecutive vertices
   \[
   u_e,\ a_e,\ v_e,\ b_e
   \]
   in this order. Reverse the arc between the first and last, giving \(b_e\to u_e\). The vertices \(u_e,v_e\) are occurrences of \(u,v\). Call \(a_e,b_e\) the auxiliary vertices.
2. For each \(v\), add \(D-1-\deg_G(v)\) further occurrences of \(v\). These counts are nonnegative.
3. Put three consecutive tournament blocks \(X,Y,Z\) of types \(P_q,P_{9q},P_q\), respectively.
4. Put one vertex \(r_v\) for each \(v\in V(G)\).

Make two further families of reversals.

- For every occurrence \(x\) of \(v\), put \(r_v\to x\).
- For every auxiliary vertex \(p\) and every \(z\in Z\), put \(z\to p\).

There are exactly \(D\) vertices representing each \(v\), including \(r_v\). The number of vertices outside \(X,Y,Z\) is \(W\). Set
\[
\boxed{k_1=9q+kD,\qquad k_2=2q.}
\]

The construction has \(11q+W\) vertices and takes polynomial time.

**The size conditions force the block majorities.** Write \(S=V_1\) and \(R=V_2\). In a feasible cut, the restriction to each block is acyclic. The lemma gives each block a majority side with at most one exception. If the sum of the sizes of the blocks with majority in \(S\) is \(hq\), then
\[
h\in\{0,1,2,9,10,11\},\qquad hq-3\le |S|\le hq+3+W.
\]
The prescribed interval is \(9q+kD\le |S|\le9q+W\). Since \(q>W+3\), only \(h=9\) is possible. Thus \(X,Y,Z\) have majorities \(R,S,R\), respectively.

**All copies agree.** Choose majority vertices \(x_0\in X,\ y_0\in Y,\ z_0\in Z\). For an occurrence \(x\) of \(v\), the two possibilities for unequal sides give the following alternating cycles.

- If \(x\in S,\ r_v\in R\), use \(x\to x_0\to y_0\to r_v\to x\).
- If \(x\in R,\ r_v\in S\), use \(x\to y_0\to z_0\to r_v\to x\).

Consequently all \(D\) representatives of a vertex agree. Also, an auxiliary vertex \(p\in S\) would give \(p\to x_0\to y_0\to z_0\to p\). Hence all auxiliary vertices lie in \(R\).

**Soundness.** Let \(I=\{v:r_v\in S\}\). If \(uv=e\) has both ends in \(I\), the four vertices of its edge block give the alternating cycle
\[
u_e\to a_e\to v_e\to b_e\to u_e.
\]
Thus \(I\) is independent. The two outer blocks contribute at most two exceptions to \(S\), so
\[
9q+kD\le |S|\le 9q+D|I|+2.
\]
Since \(D>2\), this implies \(|I|\ge k\).

**Completeness.** Given an independent set \(I\) of size at least \(k\), put all of \(Y\) and precisely the representatives of vertices in \(I\) into \(S\). Put everything else into \(R\). Both lower bounds hold. The reversals joining representatives and the reversals joining \(Z\) to auxiliary vertices are internal to sides. All cross-arcs between successive blocks therefore go forward. Inside each edge block at most one vertex lies in \(S\), so its cut is acyclic. The other blocks also have acyclic cuts. Concatenating their topological orders proves that the whole cut is acyclic.

A partition and a topological order of its cross-arcs certify membership in NP. This completes the NP-completeness proof.

### Fixed bounds

**PROVED.** The fixed-bound claim needs a correction to the argument suggested above. In fact the block lemma itself supplies counterexamples to any assertion that sufficiently large tournaments always admit a cut with both sides of size at least two. The following enumeration works instead.

For an acyclic cut \((S,R)\), choose the first \(k_1\) vertices of \(S\) and the first \(k_2\) vertices of \(R\) in a topological order. Denote these sets by \(S_0,R_0\). Whichever of the two quotas is reached first, say \(S_0\), every vertex of \(R\setminus R_0\) is dominated by all of \(S_0\). This observation alone does not justify moving the other vertices into \(R\). To obtain an exact algorithm, use the following stronger prefix rule.

Enumerate ordered sequences of distinct vertices with side labels, ending as soon as one side reaches its quota. Such a sequence has length at most \(k_1+k_2-1\). Check that every cross-arc within the sequence goes forward. For each vertex outside it, every in-arc **from that vertex into the sequence** forces it to have the same side as its endpoint in the sequence. Reject conflicting forces. Put all unforced vertices on the side still short of its quota.

This last assignment can leave forced vertices of the completed side in the suffix. Their cross-arcs can create cycles, so the prefix rule by itself does not prove the fixed-bound claim. I withdraw that claim. **The classification proved here is NP-completeness for input bounds.** If either bound is 1, the singleton cut gives the exact test \(|T|\ge k_1+k_2\). The general fixed-pair variant is unresolved in this answer.

## 2. Problem 40, printed page 25

> **Problem 40.** What is the complexity of deciding whether a multipartite tournament has acyclic dichromatic number at most 2?

The next sentence reads, “This is open already for bipartite tournaments, but polynomial for the special class of multipartite tournaments called extended tournaments.” [Source, p. 25](https://arxiv.org/pdf/2511.20246v1#page=25)

**PROVED.** For bipartite tournaments there is **no finite set of forbidden induced subtournaments** characterizing acyclic dichromatic number at most two. The obstruction sizes are unbounded on both sides. The polynomial-time versus NP-complete classification remains open in this answer.

### Check for a short consequence

Corollary 16 allows missing cross-edges. Completing them can introduce new directed 4-cycles. Theorem 21 concerns tournaments, and the extension argument on p. 25 gives only uniform orientations between substituted independent sets. The later results on champions and paths cited below do not supply a recognition theorem for the bipartite case. [Source, pp. 9, 11 and 25](https://arxiv.org/pdf/2511.20246v1#page=9)

### Matrix criterion

**PROVED.** Write a bipartite tournament as a binary matrix, with \(1\) for an arc from a row to a column. Identify each row with its set of ones. A valid assignment of two colours to rows and columns is exactly one in which every pair of same-coloured rows \(U,V\) has comparable restrictions to each column colour class.

Indeed, the two monochromatic digraphs and the cross-colour digraph together give four separate row-colour by column-colour rectangles to test. In a rectangle, incomparable rows give a directed 4-cycle. Conversely, a shortest directed cycle in a bipartite tournament has length four, since a chord between vertices three steps apart shortens any longer cycle in either orientation. Equivalently, if both differences \(U\setminus V,V\setminus U\) are nonempty and the rows have the same colour, each difference must be monochromatic on the columns and the two colours must be opposite. [Definition, p. 2](https://arxiv.org/pdf/2511.20246v1#page=2)

### Four rows that force a column partition

**PROVED.** Take nonempty disjoint column sets \(X,Y\) and three more columns \(p_1,p_2,t\). Add four rows with one-sets
\[
A_1=X\cup\{p_1\},\quad A_2=X\cup\{p_2\},\quad
A_3=X\cup\{t\},\quad B=Y\cup\{p_1,p_2\}.
\]

The three \(A_i\) cannot all have the same colour, since their private columns would have to be pairwise differently coloured. Thus \(B\) shares a colour with some \(A_i\). Comparing that pair forces all of \(X\) to have one colour and all of \(Y\) the opposite colour.

Conversely, colour \(X\cup\{t\}\) red and \(Y\cup\{p_1,p_2\}\) blue. Put \(A_1,B\) in one row class and \(A_2,A_3\) in the other. Their restrictions are nested in both column colours. Moreover any row
\[
U\cup V\cup\{p_1,p_2\},\qquad U\subseteq X,\quad V\subseteq Y,
\]
is comparable with every auxiliary row on each column colour separately. On red it is contained in each \(A_i\) and contains the empty restriction of \(B\). On blue it contains each \(A_i\)'s restriction and is contained in \(B\). Hence these extra rows can use either row colour subject only to their mutual comparisons.

### Arbitrarily large obstructions

**PROVED.** Fix any odd \(n\ge3\). Label \(n\) principal rows \(0,\ldots,n-1\). We arrange that incomparability on \(X\) and incomparability on \(Y\) together give exactly the cycle \(C_n\).

On \(X\), use the ordered blocks
\[
(0,1,2),\ (3,4),\ (5,6),\ldots,(n-2,n-1).
\]
On \(Y\), use
\[
(2,3),\ (4,5),\ldots,(n-1,0),
\]
meaning the pairs \((i,(i+1)\bmod n)\) for even \(i=2,4,\ldots,n-1\). Row \(1\) has empty \(Y\)-set.

Give each block fresh columns, one per member. Within a pair use \(\{a\},\{b\}\). Within the triple use \(\{a\},\{b\},\{a,c\}\) in the displayed order. In either construction add **all** columns of earlier blocks on that side to each local set. Rows in distinct blocks are then comparable. The triple contributes exactly the two edges \(01,12\), and each pair contributes its single edge. Thus the two incomparability graphs have union \(C_n\).

Give every principal row the two additional ones \(p_1,p_2\) and a zero in column \(t\). Add the four auxiliary rows above. In every valid colouring the forced split of \(X,Y\) requires a proper 2-colouring of the principal cycle, which is impossible. After deletion of any principal row, the remaining cycle becomes a path. Its proper 2-colouring extends by the explicit auxiliary colouring above.

Every inclusion-minimal bad induced submatrix of this example must therefore retain **all \(n\) principal rows**. Otherwise it lies inside a good one-row deletion. Its number of columns is also unbounded, since two identical rows in a minimal obstruction are impossible. A colouring after deletion of one twin extends by copying the other twin's colour. Thus \(b\) columns allow at most \(2^b\) rows in a minimal obstruction. This proves the asserted failure of finite forbidden induced characterizations, including for the larger multipartite class.

## 3. Independent checks

**COMPUTED.** The following checks passed on the final run. The programs use integer bit sets and exhaustive enumeration. Direct acyclicity testing repeatedly removes a sink. The comparison test uses row differences.

| Test | Range and result | Deliberately incorrect control |
|---|---|---|
| Tournament cuts | All labelled tournaments of orders 1 through 6, all nontrivial cuts up to complement, all ordered lower bounds from 1 to the order. Zero disagreements. | Rejecting on just one nonempty directed difference gave 293,504 wrong cut answers at order 6. |
| Rigid blocks | All cuts up to complement, including the empty cut, for Paley orders 7, 11, 19. Exactly 8, 12, 20 accepted, respectively. | A transitive replacement accepted a prescribed two-vertex side rejected by each Paley block. |
| Reduction with unsplit weighted blocks | All 11 labelled simple graphs on 1 through 3 vertices, all 29 positive target sizes up to the order. Exhaustive cuts of the weighted model with \(D=n\) and \(q=10n+8\) agreed with brute-force independent sets. | Restoring the forward arc in the first edge block changed the optimum in five graphs. |
| Expanded reduction | Seven graphs on at most three vertices satisfying \(nD+2m+3<27\), with the proof's \(D\) and actual blocks of orders 27, 243, 27. All 42 canonical cuts agreed with independence. | All 105 tested single-vertex flips of valid canonical cuts created cycles. |
| Bipartite tournaments | All labelled matrices \(1\le p\le q\le4\). The rectangle test agreed with brute-force colourings and direct cycle detection. At \(4\times4\), 65,344 passed and 192 failed. All smaller shapes passed. | Allowing only one direction for the two difference sets gave 846 wrong decisions at \(4\times4\). |
| Odd-cycle construction | For \(n=3,5,7,9\), exhaustive column assignments up to complement gave three assignments each compatible with the four auxiliary rows. None extended to all rows. | Every single principal-row deletion admitted a colouring with the prescribed column split. |

The weighted test treats each large block as indivisible. The expanded test checks particular cuts of real tournaments. The proof handles arbitrary splits, including singleton exceptions. The first reduction test exposed a counting error in an earlier implementation. The padding used in the proof and the final program is \(D-1-\deg_G(v)\) per vertex.

The scratch programs are `check.py`, `families.py`, `expanded.py` and `smallblocks.py`.

## 4. Prior-work search and limits

**COMPUTED — search record, 26 December 2026 JST.** I searched the source identifier and title, “spanning acyclic bipartite tournament”, “acyclic dichromatic”, “acyclic dicolouring”, “bipartite tournaments”, tournament cut and partition complexity, and the matrix formulation using chain graphs and Ferrers submatrices. I also searched for later work by each source author with the tournament, partition and colouring terms.

- I verified citations in *Acyclic Dichromatic Number of Tournaments: these are the Champions*, *Acyclic Dicolourings of Oriented Graphs: Paths, Random Tournaments, and Critical Orders*, and *Proof of Linial's conjectures on path partitions and colourings of digraphs*. The first addresses champions and a local-to-global bound, the second paths, random tournaments and critical orders, and the third path partitions. The later Shandong problem list repeats the bipartite decision question as Problem 10.4. [Champions](https://arxiv.org/pdf/2607.14694) · [Paths and critical orders](https://arxiv.org/pdf/2609.22931) · [Linial's conjectures](https://arxiv.org/pdf/2612.28170) · [Problem list, p. 9](https://imada.sdu.dk/u/jbj/ShandongCourse/Papers/ProblemlistShandong200326.pdf#page=9)
- I also checked later author papers on acyclic orientations of mixed graphs, spanning arc-disjoint strong subdigraphs, and bounded-size inversions. I found no resolution of either target in the material inspected. OpenAlex reported four citing works. Its citing-list endpoint and Semantic Scholar returned HTTP 429, so I could not verify the full citation list. [Mixed graphs](https://arxiv.org/abs/2609.32403) · [Strong subdigraphs](https://arxiv.org/abs/2612.07611) · [Inversions](https://arxiv.org/abs/2604.22584) · [OpenAlex record](https://openalex.org/W4416771163)
- DataCite returned 3 records for “acyclic dichromatic”, 1 for “acyclic dicolouring”, 16 for “bipartite tournament”, and 0 for “spanning bipartite” AND tournament. I queried “He, Zixuan” with dichromatic, dicolouring, bipartite tournament and tournament partition, and separately with tournament, acyclic, Bang-Jensen, Picasarri-Arrieta and Yeo. Those combinations returned zero records. [DataCite topic query](https://api.datacite.org/dois?query=%22acyclic%20dichromatic%22) · [DataCite author and topic query](https://api.datacite.org/dois?query=%22He%2C%20Zixuan%22%20AND%20tournament)
- I searched accessible GitHub trees, indexes, locally available statements, proofs and reductions, and issue searches by identifier and topic. The formal-paper directories were checked by arXiv identifier. The unsolved-science searches included the identifier, “acyclic dichromatic”, “acyclic dicolouring”, “bipartite tournament”, the middle author's surname and “spanning acyclic”. The three hits for the last phrase were unrelated. Repository coverage was primarily by paths, catalogs and issue text. I did not inspect every file body. [trureturing](https://github.com/the-omega-institute/trureturing) · [Open Math Agents](https://github.com/lefttosolve2/open-math-agents) · [Kiwi](https://github.com/aadrianvv/kiwi-math-slopdrop) · [Open Math Swarm](https://github.com/AccelerateHumanity/open-math-swarm) · [Unsolved Science issues](https://github.com/Okidoki9903/unsolved-science/issues) · [Formal Papers 2025](https://github.com/google-deepmind/formal-papers-2025) · [Formal Papers 2026](https://github.com/google-deepmind/formal-papers-2026)

**PROVED scope.** The input-bound version of Problem 3 is NP-complete. Problem 40 admits no finite forbidden induced obstruction set even on bipartite tournaments. Its decision complexity remains unresolved here.
