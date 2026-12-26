# Referee report on AMR-2026-153, version 1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-153](../papers/acyclic-cuts-tournaments/paper.md); its line numbers and checksums refer to that draft. Afterwards the description of the citing papers and the statement about the largest |S| in Section 6 were corrected, and the information about the review was added. The proofs were not changed. The programs of the reviewer are not included. The text is unchanged apart from a newline added at the end. SHA-256 of the original report: `e06513f2b82965e20c4722e89b2b763aa00df3a16801f0a65409dce5250e000a`.

**Theorem 1, Theorem 2, and Lemmas 3–5 are CORRECT.** Theorem 1 proves NP-completeness when both lower bounds are inputs. Theorem 2 rules out a finite forbidden-induced-subdigraph characterization. The complexity for fixed \(k_1,k_2\ge 2\) and the decision problem in Problem 40 remain unresolved in this review.

**One correction to the literature discussion is needed.** Line 154 says the four citing papers “do not treat the two questions.” One explicitly discusses the bipartite case of Problem 40 and derives a conditional hardness implication. I found no resolution of either question in the passages examined.

Line numbers refer to the frozen `paper.md`, counting blank lines. I obtained SHA-256 `c842955937abcb9bbfe52980d73a8c05164333631cc9237c75eb466d6a057e61` for `ALL-SHA256SUMS` and `431404ef415e83d2bc5329a429a8eb7ec2701fb5c0efe18b3bea34056aad0565` for `paper.md`. The latter agrees with the manifest. I left the frozen folder untouched.

## 1. Source, definitions, and scope

### Verbatim source text

I used Bang-Jensen, Picasarri-Arrieta and Yeo, *Acyclic dichromatic number of oriented graphs*, arXiv:2511.20246v1. I normalize mathematical typography, spacing, and line breaks. The grammatical “a acyclic” below is in the source.

> **Problem 3.** What is the complexity of deciding for given numbers \(k_1,k_2\geqslant 1\) whether a tournament \(T\) contains a spanning acyclic bipartite tournament \(B=(V_1,V_2,A)\) where \(|V_i|\geqslant k_i\) for \(i=1,2\)?

[BPY, p. 4, Problem 3](https://arxiv.org/pdf/2511.20246v1#page=4)

> **Problem 40.** What is the complexity of deciding whether a multipartite tournament has acyclic dichromatic number at most 2?

The next sentence begins “This is open already for bipartite tournaments”. [BPY, p. 25, Problem 40](https://arxiv.org/pdf/2511.20246v1#page=25)

For the bipartite tournament and the spanning construction, the relevant source phrases are “bipartite tournaments (i.e. orientations of bipartite complete graphs)” and, in the proof of Proposition 2,

> a spanning acyclic bipartite tournament induced by the arcs between \(V_{1,1}\cup V_{1,2}\) and \(V_{2,1}\cup V_{2,2}\).

[BPY, pp. 3–4](https://arxiv.org/pdf/2511.20246v1#page=3)

For the colouring definitions the source says

> We say that \(\varphi\) is a \(k\)-dicolouring if, for every \(i\in[k]\), \(D[V_i]\) is acyclic.

> A \(k\)-dicolouring \(\varphi\), with colour classes \(V_1,\ldots,V_k\), is acyclic if, for every \(1\leqslant i<j\leqslant k\), the bipartite oriented graph \(D[V_i,V_j]\) is acyclic.

> The acyclic dichromatic number of \(D\), denoted \(\vec{\chi}_a(D)\), is the least integer \(k\in\mathbb N\) such that \(D\) admits a acyclic \(k\)-dicolouring.

[BPY, pp. 1–2](https://arxiv.org/pdf/2511.20246v1#page=1)

BPY uses the standard digraph meaning of *acyclic*, absence of a directed cycle. I found no separate defining sentence in BPY for this ordinary term or for the combined expression *spanning acyclic bipartite tournament*. The quotations above give the source’s definition and its concrete use of the latter expression.

### Interpretation — PROVED

**Lines 13–15 — CORRECT.** Spanning gives \(V_1\dot\cup V_2=V(T)\). Completeness across the bipartition requires one arc for each pair in \(V_1\times V_2\). The host tournament supplies exactly one possible orientation for each pair. Consequently the arc set is forced to be the entire cut. Conversely, retaining every cross-arc and deleting every internal arc gives the required spanning bipartite tournament. Proposition 2 uses precisely this construction. Neither side needs to be transitive.

**Lines 9, 15, 17, 19 — CORRECT with the stated input qualification.** “For given numbers” naturally permits supplying the numbers with \(T\). BPY does not explicitly specify the input list in Problem 3. There is some evidence for the input reading because BPY expressly uses “for every fixed” in other complexity questions, including Problem 38. The related paper cited immediately after Problem 3 explicitly fixes parameters in several of its own problems, including Question 41. I cannot determine from these passages whether the authors also intended a classification for each fixed pair. Retain the qualification in the abstract, theorem, and README. [BPY, pp. 4 and 25](https://arxiv.org/pdf/2511.20246v1#page=4) · [BBHY, pp. 1–2 and Question 41](https://arxiv.org/pdf/1707.09400)

**Lines 21–25 — CORRECT.** In Problem 40 both monochromatic induced digraphs and the graph of cross-colour arcs must be acyclic. The underlying multipartition and the prospective colour partition play different roles. Theorem 2 addresses a structural characterization and leaves the decision complexity undetermined.

## 2. Proof review — PROVED

### Preliminary fact and Lemma 3

| Lines | Verdict | Verification |
|---|---|---|
| 27 | **CORRECT** | Restriction deletes vertices and arcs. In a directed cycle of length \(2r\ge6\), vertices at distance three are in opposite parts. One orientation of their chord closes a directed 4-cycle, the other closes a directed cycle of length \(2r-2\). Apply this to a shortest cycle. |
| 31–33 | **CORRECT** | For positive odd \(d\), \(Q=3^d\equiv3\bmod4\). In the cyclic group of order \(Q-1\), the element \(-1\) is a nonsquare. Negation exchanges nonzero squares and nonsquares. This gives exactly one arc per pair. Trying monic degree-\(d\) polynomials and nonconstant monic divisors through degree \(\lfloor d/2\rfloor\) costs polynomial time in \(Q\). An irreducible polynomial exists by the finite-field existence theorem. Constant divisors are implicitly excluded. |
| 35 | **CORRECT** | Translation takes the pair to \(0,a\). The map \(z\mapsto z/(z-a)\) bijects the field minus \(a\) onto the field minus \(1\), with inverse \(w\mapsto aw/(w-1)\). The omitted summand at \(a\) vanishes. The character correlation is therefore \(-1\). The two linear character sums vanish, giving \(Q-1\) for the expanded sum. At \(0,a\) the total contribution is \(2+\chi(-a)+\chi(a)=2\). Dividing the remainder by four gives \((Q-3)/4\). The \(Q=3\) cut claim follows from cardinality alone. |
| 37 | **CORRECT** | Subtraction gives \((Q-1)/2-(Q-3)/4=(Q+1)/4\) for each ordered difference. |
| 39–41 | **CORRECT** | If the source \(s\) and sink \(t\) are opposite, \(s\to t\). Each \(z\in N^+(t)\setminus N^+(s)\) is distinct from both endpoints and satisfies \(t\to z\to s\). The sink forces \(z\) onto \(t\)'s side and the source forces it onto \(s\)'s. The difference is nonempty. |
| 43 | **CORRECT** | With \(s,t\) on one side, every \(u\) on the other satisfies \(s\to u\to t\). Thus \(|U|\le (Q+1)/4\), regardless of the internal orientation of \(st\). For \(u,v\in U\) distinct, \(N^+(u)\setminus N^+(v)\) misses \(u\), so at most \(|U|-1\) of its \((Q+1)/4\) vertices lie in \(U\). This strict one-vertex saving works even at equality. The reverse difference misses \(v\). Their external witnesses \(x,y\) are distinct because the differences are disjoint. They give \(u\to x\to v\to y\to u\). |
| 45 | **CORRECT** | The majority is unique and the exceptional vertex, when present, is unique. |

### Theorem 1

| Lines | Verdict | Verification |
|---|---|---|
| 47–57 | **CORRECT** | Independent Set with \(1\le k\le n\), \(n\ge1\), is NP-complete, for example by complementing Clique instances after disposing of trivial bounds. \(W\ge4\), so \(3\) is insufficient. The previous admissible power is \(q/9\le W+3\). Hence \(27\le q\le9(W+3)\). Both \(q\) and \(9q\) have odd exponents. |
| 59–68 | **CORRECT** | A vertex has \(\deg(v)\) edge occurrences, \(D-1-\deg(v)\) extra copies and one representative. The extra count is nonnegative since \(\deg(v)\le m\). There are \(nD\) copies and \(2m\) auxiliaries. The three reversal rules act on distinct pairs. The block sizes sum to \(11q\). The order of the tournament is polynomial, even with every arc explicitly written. |
| 70–74 | **CORRECT** | The bounds sum to \(11q+kD\le11q+W\). They allow precisely the interval \(9q+kD\le |S|\le9q+W\). Both increase with the constructed instance in the reduction. |
| 76 | **CORRECT** | In the witness cut all representative-to-copy reversals are internal to one side, and every \(Z\)-to-auxiliary reversal is internal to \(R\). The only other reversal outside a Paley block lies within its four-vertex interval. Hence **all crossing arcs between distinct groups** go forward. The claim would be false for all tournament arcs without the crossing qualification. A cycle cannot change groups and return. Each Paley group is monochromatic, and each edge interval has at most one \(S\)-vertex, so no internal crossing cycle exists. |
| 78–84 | **CORRECT** | The restrictions to the three blocks are acyclic. Their possible total majority weights in units of \(q\) are \(0,1,2,9,10,11\). For \(h\le2\), \(2q+3+W<3q\). For \(h\ge10\), \(10q-3>9q+W\). Both inequalities use \(q>W+3\). Only \(Y\) alone has weight \(9q\). The three indicated majority witnesses exist. |
| 86 | **CORRECT** | Every nonrepresentative copy precedes the blocks and has its usual forward arcs to them. If it is in \(S\) and its representative in \(R\), the path through \(x_0,y_0\) closes via \(r_v\to x\). With the labels reversed, use \(y_0,z_0\). Both cycles alternate. |
| 88 | **CORRECT** | An auxiliary \(p\in S\) has \(p\to x_0\to y_0\to z_0\to p\), with the final arc supplied by the \(Z\)-reversal. |
| 90 | **CORRECT** | Selecting both endpoints of an edge places its four vertices alternately in \(S,R,S,R\), and \(b_e\to u_e\) closes the cycle. The only possible positive block errors are one each from \(X,Z\). An exception in \(Y\) decreases \(|S|\). If \(|I|\le k-1\), then \(|S|\le9q+kD-(D-2)<9q+kD\). The rounding uses only \(D>2\), and \(2m+4\) also supplies enough copies. |
| 92 | **CORRECT** | A side label per vertex is a polynomial certificate. Count both labels, compare to the input integers, and topologically sort the crossing digraph in \(O(|V(T)|^2)\) time with an explicit tournament matrix. This also works for binary-encoded bounds. |

**Verdict on Theorem 1, lines 17 and 47–92 — CORRECT.** The argument handles isolated vertices, the edgeless graph, \(k=n\), and the possibility of exceptions in all three blocks.

### Lemmas 4 and 5 and Theorem 2

| Lines | Verdict | Verification |
|---|---|---|
| 96–100 | **CORRECT** | Let the two row colour classes be \(P_0,P_1\) and the column classes \(C_0,C_1\). The two internal graphs are on \(P_i,C_i\). The graph of cross-colour arcs is the vertex-disjoint union of the graphs on \(P_0,C_1\) and \(P_1,C_0\). A directed rectangle in any one of the four graphs is precisely a pair of incomparable restricted rows. Line 27 excludes longer cycles without a rectangle. Empty colour classes cause no problem for “at most 2”. |
| 102 | **CORRECT** | For nonnested same-colour rows both differences are nonempty. Fixing a column in either difference forces the entire other difference to have the opposite colour. Applying this in both directions proves monochromaticity of each difference. |
| 104–112 | **CORRECT** | If the three \(A_i\) all had one row colour, their singleton differences would require three pairwise different column colours. Hence both row colours occur among them, and \(B\) matches some \(A_i\). The two differences then contain \(X\) and \(Y\), respectively. Nonemptiness of both sets matters here. |
| 114 | **CORRECT** | On red the restrictions are \(X,X,X\cup\{t\},\varnothing\). On blue they are \(\{p_1\},\{p_2\},\varnothing,Y\cup\{p_1,p_2\}\). The sole incomparable blue pair has different row colours. Any principal row is contained in \(X\) on red and lies between \(\{p_1,p_2\}\) and \(Y\cup\{p_1,p_2\}\) on blue. This proves all the stated comparisons. |
| 118–120 | **CORRECT** | On each side, the earlier-group columns make every earlier row a subset of every later one. The triple gives exactly \(01,12\), since \(\{a\}\subset\{a,c\}\). The \(X\)-pairs give \(34,56,\ldots\), and the \(Y\)-pairs give \(23,45,\ldots,(n-1)0\). For \(n=3\) the sole \(Y\)-pair is \(20\). The empty \(Y\)-restriction of row 1 adds no conflict. There are \(n+4\) rows and \(2n+2\) columns. |
| 122 | **CORRECT** | By Lemma 5(a) each cycle edge witnesses incomparability on a monochromatic column set. Its endpoints must differ in row colour. This would 2-colour \(C_n\) for odd \(n\). |
| 124 | **CORRECT** | Deleting any principal row leaves a path of conflicts. Alternating on that path and extending by Lemma 5(b) works. Since the principal rows agree on all three special columns, adding those columns to the appropriate restrictions preserves nestedness. |
| 126 | **CORRECT** | Choose odd \(n\ge3\) exceeding every forbidden order. Any purported forbidden induced copy in \(M_n\) misses a principal row. It therefore occurs in a good row-deleted host, contradicting the proposed characterization. This argument works even for arbitrary digraphs in the list and needs no assumption that every row or column deletion makes \(M_n\) good. Bipartite tournaments belong to the multipartite host class. |
| 128 | **CORRECT** | Every bad induced subdigraph contains all principal rows by heredity. In a vertex-minimal bad one, a duplicate row could be added back with its twin's colour, preserving all comparisons. Thus \(c\) surviving columns have to distinguish at least \(n\) rows, giving \(c\ge\lceil\log_2 n\rceil\). |

**Verdict on Theorem 2, lines 23–25 and 94–128 — CORRECT.** In fact, the size argument only needs that a proposed list have bounded order. The result gives no complexity classification for Problem 40.

## 3. Independent checks — COMPUTED

I wrote `referee.py` and `more.py` in the assigned working folder. The main run and the supplementary obstruction run both exited successfully. I used exact integer arithmetic. I inspected the frozen programs after developing the independent checks. The following ranges are my own.

### Paley tournaments

I used polynomial bases with \(x^3=x+1\) and \(x^5=x+2\) over \(\mathbf F_3\). For the cubic there is no root. For the quintic there is no root, and the remainders modulo the three monic irreducible quadratics \(x^2+1,x^2+x+2,x^2+2x+2\) are \(1,x+1,x+1\), respectively. Thus both moduli are irreducible.

I checked the tournament property, degrees, and common out-neighbour counts for every pair. I extended every surviving labelled cut one vertex at a time, trying both labels and discarding a prefix only when a directed rectangle appeared through the new vertex. Every final acyclic cut survives each restriction, so this enumeration is exhaustive.

| \(Q\) | Unordered pairs | Out-degree | Common out-neighbours | Ordered acyclic cuts | Smaller-side sizes |
|---:|---:|---:|---:|---:|---|
| 27 | 351 | 13 | 6 | 56 | 2 empty-side cases, 54 singleton cases |
| 243 | 29,403 | 121 | 60 | 488 | 2 empty-side cases, 486 singleton cases |

The transitive 7-vertex control retained all 128 ordered cuts. These checks confirm the two requested orders in lines 31–43 and 137.

### Independent Set reduction

**Core enumeration.** I kept one vertex in each block with prescribed labels \(R,S,R\). For all 75 labelled simple graphs on \(1\) through \(4\) vertices I enumerated every assignment outside the anchors, pruning cyclic prefixes by source removal. I separately enumerated independent sets by testing all vertex subsets. The entire sets of surviving assignments agreed with the copy assignments for independent sets, for all 75 graphs and all 285 graph/threshold queries.

For \(K_2\) the intact core has three assignments. Restoring forward orientation in place of the \(Z\)-to-auxiliary reversals gave 14, and restoring the forward edge in place of \(b_e\to u_e\) gave four. Both controls detect a loss of soundness.

**Full blocks.** I built the actual \(27,243,27\) blocks. For every graph listed below I enumerated all \(2^W\) exterior assignments against three majority representatives, then tried every possibility for the \(X,Z\) exceptions on the full tournament. I tested nested neighbourhoods directly. For \(Y\) a single exceptional position represents all 243 by field translation, which preserves the internal tournament and every external incidence. Also, returning that exception to the majority preserves acyclicity whenever the original cut is acyclic. Any newly possible crossing 4-cycle through the restored vertex could use another \(Y\)-majority vertex in its place, since there is then no opposite vertex in \(Y\).

The count column includes both size constraints at \(k=1\). The last column maximizes over the majority pattern **before** applying the upper bound \(|S|\le9q+W\). This distinction matters for edgeless graphs.

| Graph | Order of \(T\) | Feasible ordered cuts at \(k=1\) | \(\max |S|-9q-D\alpha(G)\) |
|---|---:|---:|---:|
| 1 vertex, no edges | 301 | 13,123 | 2 |
| 2 vertices, no edges | 305 | 395,472 | 2 |
| \(K_2\) | 311 | 13,178 | 1 |
| 3 vertices, no edges | 309 | 1,160,413 | 2 |
| 3 vertices, one edge, each of 3 labellings | 317 | 33,431 each | 1 |

All thresholds \(1\le k\le n\) agreed with brute-force Independent Set on these seven full instances. With four isolated vertices I additionally tested the full-block maximum with no \(Y\) exception. There were \(16,864,11664\) acyclic assignments with respectively zero, one, two exceptions in \(X,Z\), totalling \(12,544\). The maximum attained the \(+2\) bound.

**Lines 139–140 — CORRECT in the stated scope.** The observed \(+2\) is real. The maximum in line 140 is over the indicated majority cuts. For example, in the one-vertex instance achieving the extra two would violate \(|R|\ge2q\). The proof only needs an upper bound over this larger collection. A useful editorial clarification would be to add “before imposing the lower bound on \(|R|\)” to the maximum statement.

### Bipartite tournaments

I enumerated row colourings up to global colour reversal. For each directed rectangle whose two rows had the same colour, I required its columns to have different colours. I tested the resulting graph on columns for bipartiteness and checked positive witnesses by directed acyclicity. For comparison I also used direct vertex colouring with sink deletion on each internal digraph and on the cross-colour digraph.

- The two decisions agreed on all \(16+64+512=592\) labelled orientations of sizes \(2\times2,2\times3,3\times3\).
- Of all \(65,536\) labelled \(4\times4\) matrices, 192 failed the two-colour test.
- The identity matrix of order 5 failed, and the identity of order 4 passed. Indeed, a row colour shared by three identity rows would require three pairwise different column colours.
- Every full \(M_n\) below failed. Every individual principal-row deletion passed, as did replacing row 1 by a duplicate of row 0. I greedily deleted columns and rows and verified that every single-vertex deletion of each resulting bad submatrix was good.

| \(n\) | Full matrix | Successful principal deletions | Verified minimal bad submatrix |
|---:|---:|---:|---:|
| 3 | \(7\times8\) | 3/3 | \(4\times4\) |
| 5 | \(9\times12\) | 5/5 | \(7\times8\) |
| 7 | \(11\times16\) | 7/7 | \(9\times12\) |
| 9 | \(13\times20\) | 9/9 | \(11\times16\) |

**Lines 144–145 — CORRECT for the overlapping checks.** The minimal dimensions agree. I did not reproduce the report’s exact random samples, its entire collection of additional graph instances, or every auxiliary run in lines 136–147.

## 4. Fixed lower bounds

**Line 19 — CORRECT.** If a bound is 1, putting a single vertex on that side gives a star whenever the order permits the other bound. Necessity follows by adding sizes. For any fixed pair at least 2, Lemma 3 gives arbitrarily large no-instances.

**PROVED partial tests.** For bounds \(2,2\), a side of exactly two vertices exists if and only if some arc \(u\to v\) is in no directed triangle, provided \(|T|\ge4\). Indeed, the two external out-neighbourhoods must be nested. One possible inclusion is equivalent to there being no \(v\to z\to u\). The reverse inclusion can also hold even if a triangle contains \(u\to v\), so the precise test requires a correction to the one-direction formulation. For an arc \(u\to v\), the exact condition is
\[
N^+(v)\setminus N^+(u)=\varnothing
\quad\text{or}\quad
N^+(u)\setminus\bigl(N^+(v)\cup\{v\}\bigr)=\varnothing.
\]
The first alternative excludes a triangle through the arc, and the second excludes a two-step path from \(u\) to \(v\). Either gives a valid pair. Conversely, if both differences have witnesses, they give an alternating directed 4-cycle. This is an \(O(|T|^3)\) test for a two-vertex side.

There is also a polynomially checkable sufficient condition for general fixed bounds. If a crossing topological order starts and ends on opposite sides, its endpoints \(s,t\) satisfy \(s\to t\) with no \(t\to z\to s\), by the argument at line 41. In particular there is then a two-vertex-side cut. For bounds \(2,2\) this deals with all such orders.

**PROVED limitation of small-side enumeration.** Take three disjoint copies of \(P_Q\) and orient all arcs cyclically \(A\to B\to C\to A\). The cut \(A\mid B\cup C\) is acyclic. In any acyclic cut each block has a majority and at most one exception. If all majorities have the same colour, exceptions from two different blocks would form a directed crossing 4-cycle with two vertices of the third and adjacent blocks as follows. For exceptions \(a\in A,b\in B\), choose a majority \(c\in C\). Then \(b\to c\to a\). A reverse path \(a\to x\to b\) exists with \(x\in A\) an out-neighbour of \(a\), since all other vertices of \(A\) are majority vertices. Rotate the labels for the other pairs. Thus a nontrivial cut must split the majorities, and both sides then have size at least \(Q-1\). This gives yes-instances with arbitrarily large minimum nontrivial side size.

**PROVED failure of the withdrawn prefix completion rule.** Start with the forward tournament in order
\[
s_1,r_1,s_2,r_2,r_3,s_3,u,s_4
\]
and reverse just \(s_3\to s_1,\ s_4\to s_2,\ s_4\to r_3\), where the displayed directions are the final ones. Put all \(s_i\) and \(u\) in \(S\), and all \(r_i\) in \(R\). A crossing topological order starts \(s_1,r_1,s_2,r_2\) and continues \(s_4,r_3,s_3,u\). For bounds \(2,2\) that prefix forces \(s_3,s_4\) into \(S\) and leaves \(u,r_3\) free. Sending both free vertices to \(R\) creates
\[
s_3\to u\to s_4\to r_3\to s_3.
\]
I also checked the two cuts directly. This refutes that completion rule for a valid prefix. It makes no claim about every possible prefix of the example.

I found no general polynomial algorithm or fixed-pair hardness proof in this brief retry. The variable-bound reduction uses both a growing block scale and a growing independent-set threshold. The cited polynomial algorithm of BPY imposes additional internal acyclicity. Neither argument gives a classification for fixed pairs.

## 5. Prior-work audit

**SEARCH RECORD — 2026-12-26 JST.** I checked the source text, citation records, paper text or abstracts as specified below, DataCite, arXiv and web searches. I made one GitHub code-search request. The findings are limited to the records and passages retrieved.

### BPY and its citing papers

**Lines 153 and 156 — CORRECT.** Theorem 21 gives the tournament algorithm for acyclic 2-dicolouring. Corollary 16 gives hardness for the general bipartite digraph class. Problem 10.4 in the course list asks the bipartite tournament decision question. [BPY, Corollary 16 and Theorem 21](https://arxiv.org/pdf/2511.20246v1) · [Shandong problem list, p. 9](https://imada.sdu.dk/u/jbj/ShandongCourse/Papers/ProblemlistShandong200326.pdf#page=9)

The OpenAlex source record reported four citations. The OpenAlex citing-list request and Semantic Scholar source requests returned HTTP 429. OpenCitations returned an empty array for the arXiv DOI. I independently located the four papers named at line 154 and checked their references to BPY and relevant passages by text search. The database count alone does not establish list completeness. [OpenAlex source record](https://openalex.org/W4416771163) · [OpenCitations query](https://api.opencitations.net/index/v2/citations/doi:10.48550/arxiv.2511.20246)

| Citing paper | Finding |
|---|---|
| [2607.14694](https://arxiv.org/pdf/2607.14694) | Uses bipartite tournaments with large acyclic dichromatic number in the champions argument. I found no decision result for the two questions in the passages screened. |
| [2609.22931](https://arxiv.org/pdf/2609.22931) | Addresses paths, random tournaments and critical orders. I found no relevant cut or bipartite recognition result in the text search. |
| [2610.32954, §4](https://arxiv.org/pdf/2610.32954#page=16) | Explicitly mentions the bipartite tournament question. The paragraph after Question 4.7 explains that NP-completeness there would imply hardness for the complete two-edge-coloured graph problem with both within-class and between-class alternating-cycle restrictions. |
| [2612.28170](https://arxiv.org/pdf/2612.28170) | Cites BPY in work on path partitions and colourings. I found no relevant decision result in the passages screened. |

**Line 154 — WRONG as a literal description of coverage, repairable.** The words “they do not treat the two questions” overlook the direct discussion after Question 4.7. The nearby proven NP-completeness result concerns splitting into two parts each internally free of alternating cycles. Question 4.7 adds the between-part condition. The implication concerning BPY goes from hypothetical hardness on bipartite tournaments to hardness of that stronger edge-coloured problem. [Section 4.1 and Question 4.7](https://arxiv.org/pdf/2610.32954#page=15)

Suggested replacement for that part of line 154:

> I found no solution to either question in the four papers screened. After Question 4.7, arXiv:2610.32954 discusses the bipartite case of Problem 40 and gives a conditional hardness implication. Its Section 4.1 proves NP-completeness for partitioning a complete two-edge-coloured graph into two parts each inducing a graph without alternating cycles.

### BBHY and its citing papers

**Line 155 — CORRECT within its stated search scope.** BBHY explicitly distinguishes fixed parameter pairs in its introduction and Question 41. Its degree and connectivity requirements differ from acyclicity of all crossing arcs with lower bounds on both class sizes. I searched the paper for fixed parameters and acyclicity and checked the corresponding context. [BBHY](https://arxiv.org/pdf/1707.09400)

The [Semantic Scholar citation query](https://api.semanticscholar.org/graph/v1/paper/ARXIV:1707.09400/citations?fields=title,externalIds&limit=100) returned ten entries. I screened the following by title and abstract or by searching the available text, including “spanning sub” and “acyclic cut” in the seven arXiv papers other than BPY.

- Node connectivity and sampling, planar degree-constrained bipartitions, and BPY itself. [Node connectivity](https://arxiv.org/abs/2612.34646) · [Planar bipartitions](https://doi.org/10.1016/j.dam.2026.06.031) · [BPY](https://arxiv.org/abs/2511.20246)
- Two-edge-coloured vertex partitions, low-chromatic spanning subgraphs with prescribed connectivity, and intersection digraphs. [Vertex partitions](https://arxiv.org/abs/2508.18957) · [Connectivity](https://doi.org/10.1016/j.tcs.2023.113758) · [Intersection digraphs](https://arxiv.org/abs/2105.01413)
- Disjoint 2-dominating sets, proper connection, low-chromatic spanning subgraphs, and out-colourings. [Domination](https://arxiv.org/abs/2103.03053) · [Proper connection](https://arxiv.org/abs/2009.06331) · [Low-chromatic subgraphs](https://arxiv.org/abs/2008.05272) · [Out-colourings](https://arxiv.org/abs/1706.06441)

OpenCitations returned four records for the journal DOI, including preprint and journal records for low-chromatic spanning subgraphs. OpenAlex reported 11 citations, and its listing endpoint returned HTTP 429. I could not reconcile all indexed entries. I found no solution for the fixed bounds in this screen. [OpenCitations journal query](https://api.opencitations.net/index/v2/citations/doi:10.1002/jgt.22444) · [OpenAlex journal record](https://openalex.org/W2905129508)

### DataCite, web, and GitHub

I used the DataCite DOI endpoint with a page size of 100. Counts below are returned records, including separate versions where indexed. [DataCite topic query](https://api.datacite.org/dois?query=%22acyclic%20dichromatic%20number%22) · [DataCite author query](https://api.datacite.org/dois?query=%22He%2C%20Zixuan%22%20AND%20tournament)

| Query | Records |
|---|---:|
| `"acyclic dichromatic number"` | 3 |
| `"acyclic cut" AND tournament` | 0 |
| `"acyclic bipartite tournament"` | 1 |
| `"bipartite tournaments" AND acyclic` | 3 |
| `"He, Zixuan" AND (tournament OR "acyclic dichromatic" OR "acyclic cut")` | 0 |
| `"He, Zixuan" AND (dichromatic OR dicolouring OR "bipartite tournament" OR "tournament partition")` | 0 |
| `"He, Zixuan" AND acyclic` | 0 |
| `"He, Zixuan" AND ("Bang-Jensen" OR "Picasarri-Arrieta" OR Yeo)` | 0 |
| `"He, Zixuan" AND "Bang-Jensen" AND "Picasarri-Arrieta" AND Yeo` | 0 |

The three first-query records were BPY and the champions and paths papers. The other positive topic searches returned conflict packing and feedback vertex set records. Two additional DataCite queries, `"bipartite tournament"` alone and `"acyclic dicolouring"` alone, timed out. I obtained no counts for those requests.

I also searched the web and arXiv for the spanning acyclic bipartite tournament phrase, tournament acyclic cuts and size bounds, and acyclic dichromatic number with bipartite tournaments, recognition, forbidden subdigraphs and NP-completeness. The relevant results included BPY, the course list and the edge-coloured paper discussed above.

**GitHub code search was blocked.** My single query was `2511.20246`. GitHub returned HTTP 429 with a rate-limit message. I made no second code-search attempt. This supplies no negative search result.

**Overall verdict.** The proofs of both stated theorems survive review. The fixed-bound remark accurately states the scope of the proof. Correct the coverage statement at line 154 and retain the explicit input qualification for Problem 3. The searches were incomplete in the ways recorded above. I make no novelty claim.
