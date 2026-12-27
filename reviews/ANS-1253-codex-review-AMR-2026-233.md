# Independent referee report on *The smallest Neumaier graph of coherent rank five*, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-233](../papers/neumaier-coherent-rank-five/paper.md) in a separate session of the same kind of system as the author. The reviewer found the proof correct and independently reproduced the finite classification, using the cited hexagon classification as stated. The reviewer compared the program outputs separately without running the shell wrapper. The reviewer’s own verification programs are not included. In this copy the original heading is moved above the verdict and the version reviewed is identified. Operator names use mathop with roman letters. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `25243add99766a4124f487e70c264a1afc06b8ec1e89a87506af82bc78361d32`.

CORRECT

## Results

**CORRECT — PROVED with finite computations.** The theorem in `paper.md`, lines 9–17 and 203, answers Question 5.2 as stated. The minimum order is **70**, and there is **one isomorphism class** at that order. A representative is the distance-three graph of the line graph of \(KG(7,3)\). It has Neumaier parameters \((70,45,28;6,10)\). The proof uses the published classification of generalized hexagons of order \((2,2)\).

**CORRECT — COMPUTED.** My independent enumeration through order 70 gave 521 basic parameter choices, 2,746 nonedge splits, 4,996 choices through the cross-relation counts, 130 integral tables passing the stated local tests, and five survivors after the multiplicity test. I compared all 130 parameter tuples and multiplicity lists with both supplied enumerations, and all 130 multiplication tables with `search.py`. They agreed exactly.

**CORRECT — COMPUTED.** Independent graph and exact-cover programs reproduced the 70-vertex construction, the 30 plane systems with no three mutually disjoint, and the two hexagon packing counts of 0 and 28. Every pair of distinct packings among the 28 meets in one point.

## Claim-by-claim review

### 1. Source, definitions and scope — CORRECT, PROVED

`paper.md`, lines 9–17 and 193. I read the source text and checked the versioned PDF. Question 5.2 on page 7 asks exactly the question quoted. Example 5.1 has order 280. The definitions on pages 1–2 agree, including the proper nonempty clique, positive outside count, real scalar field, transpose closure and both products. The rank is the dimension of the coherent closure. The question imposes no additional requirement of a clique partition, a particular spectrum or membership in the source’s family. [Greaves and Tan, *Neumaier graphs of coherent rank five*, v1](https://arxiv.org/pdf/2609.02218v1#page=7)

The theorem’s uniqueness assertion requires a separate reconstruction at equality. Lines 175–183 supply it. The summary at lines 13–17 and the version statement at line 203 have the same scope as the proof.

### 2. The example at order 70 — CORRECT, PROVED and COMPUTED

`paper.md`, lines 21–36. An edge of \(KG(7,3)\) consists of two disjoint triples. Its union misses one point, so there are \(7\binom63/2=70\) vertices in the line graph. For example, take \(\{012,345\}\), writing a triple by its digits. With missing point 5 at the other end, the triple containing 6 comprises 6 and two points of \(01234\). According as it takes \(0,1,2\) points of \(01\), the numbers of choices are \(3,6,1\). These are respectively \(M,E,N\). The same argument applies to each of the six other missing points. Thus the valencies in order \(I,E,F,N,M\) are \(1,36,9,6,18\). Each missing-point class has ten vertices, internal degree nine and outside count six.

For distinct missing points the two distinguished triples and the four intersections determine the ordered pair up to a permutation. For equal missing points, distinct partitions have intersection sizes \(1,2,2,1\) after reordering. This proves the five-orbit assertion. Invariant matrices form a coherent algebra, giving rank at most five.

I built the line graph directly from the 35 triples and their disjoint pairs, computed shortest paths from every vertex, then defined adjacency by distance three. The ordered-pair counts at distances \(0,1,2,3\) were \(70,420,1260,3150\). I compared this adjacency with the missing-point and intersection rule on all 4,900 ordered pairs and checked all seven cliques. The walk counts were

| Relation | \(I\) | \(E\) | \(F\) | \(N\) | \(M\) |
|---|---:|---:|---:|---:|---:|
| \(A^2\) | 45 | 28 | 28 | 36 | 28 |
| \(A^3\) | 1260 | 1317 | 1309 | 1260 | 1284 |

Thus \(A^2\) separates the nonedges and \(A^3\) separates the edges. Entrywise interpolation on each support gives rank at least five. I also checked all 25 relation products at every ordered pair and compared their coefficients with the unique surviving order-70 table. This verifies `graph.py`, lines 35–73, independently.

### 3. Homogeneity, symmetry and five eigenvalues — CORRECT, PROVED

`paper.md`, lines 40–54. Every outside vertex meets the clique, so the graph is connected. If \(e=s\), a clique vertex is universal, contrary to regularity and noncompleteness. This also excludes \(s=1\). There is an edge leaving the clique, so \(k\ge s\). Counting cut edges and then incidences between outside neighbors of a fixed clique vertex and the other clique vertices gives both equations at lines 42–43.

The separating linear combination and entrywise interpolation give the class indicators. Left and right multiplication by diagonal indicators isolate the source and target fibers. With two fibers, rank five permits only one nonsingleton fiber and just one relation in each cross direction. The singleton then has degree zero or \(n-1\), both impossible. Three or more fibers require at least nine relations. With one fiber, the diagonal of \(RR^\top\) is constant, and the transpose relation has the same valency by counting all its entries.

If all nonedges have one common count, \(A^2\in\mathop{\mathrm{span}}\nolimits(I,A,J)\), and regularity makes this span coherent. If all edges have one class, fix \(x\in C\) and a nonedge class \(R\). Each \(z\) with \(R_{zx}=1\) contributes \(e\) to the sum of column \(x\) of \(AR\) over \(C\), and \(\mu\) to its sum over the neighbors of \(x\). The diagonal entry is zero. Hence
\[
(s-1)a=re,\qquad ka=r\mu,\qquad \mu=\frac{ke}{s-1}.
\]
This works even before symmetry of the individual relations has been established. It contradicts variation among nonedges.

There are exactly two classes of each kind off the diagonal. Connected regularity gives \(J\in\mathbb R[A]\), and the displayed square identifies \(N\), hence \(M\). If \(AN\) were constant on edges, multiplication by \(A\) would preserve \(\mathop{\mathrm{span}}\nolimits(I,J,A,N)\). This space contains every power of \(A\), and its four disjoint support indicators make it coherent. That contradicts rank five. Consequently \(AN\) distinguishes the edges, and subtracting its known nonedge terms recovers \(E,F\). All relations are symmetric polynomials in \(A\). The dimension of \(\mathbb R[A]\) is five, so the real symmetric matrix \(A\) has five distinct eigenvalues.

### 4. Search equations and bounds — CORRECT, PROVED

`paper.md`, lines 58–96, `search.py`, lines 24–45 and 65–145, `moments.py`, lines 4–85.

The span of \(\mathbf1,v\) is \(A\)-invariant, hence invariant under every relation. Both nonedge relations have positive valency and no entries inside the clique. Their cuts therefore give positive outside counts \(j,s-e-j\). A cross pair of either nonedge type has all \(e\) clique neighbors of its outside endpoint in common. Thus \(m,p\ge e\).

From a fixed vertex, counting paths first to an adjacent vertex and then to a nonneighbor gives \(kh=bm+cp\). Counting those through an \(N\)-neighbor to an adjacent endpoint gives \(dx+fy=bm\). For a clique vertex, each of its \(b\) neighbors in \(N\) contributes \(e\) paths back into the clique, giving \(gx+(s-1-g)y=be\). If \(d(s-1)=kg\), the two weighted averages would give
\[
m=\frac{ke}{s-1}=\frac{kh}{b+c},
\]
impossible because \(b,c>0\) and \(m>p\). The division is safe. The tie \(2g=s-1\) is included.

For type \(i\) endpoints, \(B_{ij}\) counts the neighbors of the first endpoint in relation \(j\) to the second. Reversing the count around a fixed endpoint gives \(r_iB_{ij}=r_jB_{ji}\). This yields all four balance equations and the displayed matrix. Substitution of \(A^2\) and \(AN\) gives the two multiplication matrices, with denominators \(m-p\) and \(y-x\) both nonzero. The alternative elimination in `search.py` uses \(G=m-fy/b\) and \(H=p-f(h-y)/c\), equivalent by the row totals.

For a nonidentity first factor, the first endpoint must be removed from the \(r_j\) candidates exactly when \(i=j\). The evenness test counts twice the edges of one relation within a relation neighborhood. The factor of six counts ordered triangles. The additional bounds in the loops, including \(t<d,\lambda-u<f,z<b,k-p-w<c\), are instances of that same endpoint restriction. In `moments.py` the omitted identity column is forced by \(R_aI=R_a\).

The lower endpoint \(n=4\) is harmless. It contributes exactly \((4,2,0;1,2)\) to the first count, with \(s-e=1\), so there is no \(j\). At smaller orders five positive valencies summing to \(n\) are impossible.

### 5. Multiplicities and the exhaustive computation — CORRECT, PROVED and COMPUTED

`paper.md`, lines 98–122, `search.py`, lines 48–62, `moments.py`, lines 88–109.

For a rank-\(q\) spectral projector \(P\), symmetry and disjoint supports give
\[
q\rho_j=\mathop{\mathrm{tr}}\nolimits(PR_j)=nr_jP_j.
\]
Multiplication in the polynomial algebra is diagonal in its projector basis. Consequently \(W\) has coefficient \(\sum_P(n/q)P_j=\mathop{\mathrm{tr}}\nolimits(T_j)/r_j\) at relation \(j\). Multiplication by \(aW-nI\) has one zero coordinate for each eigenspace of dimension \(a\). The integer elimination removes one pivot row and preserves the span of the remaining rows modulo that pivot. The resulting count is the nullity. Repeated dimensions are counted separately.

For the moment test, \((B^l)_{00}\) is the coefficient of \(I\) in \(A^l\). Thus the moment difference at \(l=i+j\) is \(\sum_\theta(q_\theta-a)\theta^{i+j}\). The five distinct roots give an invertible Vandermonde matrix, proving the stated nullity formula.

I independently looped over \(n,s,e\), derived \(k,\lambda\), chose \(b,m\) and solved for \(p\). I generated \(d\) from \(g,i\), stepped \(x\) by \(b/\gcd(b,d)\), solved for \(y\), and looped over \(z,t\) to recover \(w,u\). I recovered products by applying \(A^2\) and \(AN\) to each relation and checked integrality, bounds and divisibility. The successive counts for \(4\le n\le70\) were **521, 2746, 4996, 130, 5**.

For an independent spectral test I used
\[
D(X)=\det(XI-B),\qquad Q(X)=\mathop{\mathrm{adj}}\nolimits(XI-B)_{00}.
\]
All 130 polynomials \(D\) were square-free. The identity coefficient of the resolvent, multiplied by \(n\), gives
\[
\frac{nQ(X)}{D(X)}
=\mathop{\mathrm{tr}}\nolimits\bigl((XI-A)^{-1}\bigr)
=\sum_\theta\frac{q_\theta}{X-\theta}.
\]
Therefore the number of eigenspaces with multiplicity \(a\) is \(\deg\gcd(D,nQ-aD')\). I used integer polynomial elimination for \(1\le a\le n\). The survivors were

| Case | \((n,k,\lambda;e,s)\) | \((d,f,b,c)\) | \((m,p)\) | \((x,y,z,w)\) | \((g,i,t,u)\) | Sorted multiplicities |
|---|---|---|---|---|---|---|
| 35a | \(35,10,3;1,5\) | \(6,4,12,12\) | \(3,2\) | \(4,3,2,5\) | \(0,1,3,0\) | \(1,6,7,7,14\) |
| 35b | \(35,18,9;3,7\) | \(12,6,12,4\) | \(10,6\) | \(7,6,5,9\) | \(0,3,7,4\) | \(1,4,6,10,14\) |
| 45 | \(45,28,17;5,9\) | \(20,8,8,8\) | \(20,15\) | \(6,5,1,7\) | \(0,5,13,10\) | \(1,4,5,10,25\) |
| 63 | \(63,32,16;4,9\) | \(24,8,24,6\) | \(17,12\) | \(13,12,11,16\) | \(0,4,13,9\) | \(1,6,14,21,21\) |
| 70 | \(70,45,28;6,10\) | \(36,9,6,18\) | \(36,28\) | \(5,4,0,3\) | \(0,6,23,20\) | \(1,6,14,14,35\) |

These agree field by field with lines 112–116. The search only needs necessary conditions. Each survivor still requires a realization or an exclusion.

### 6. Positivity exclusions — CORRECT, PROVED

`paper.md`, lines 126–132. If \(AV=\alpha V\) and \(V\in\mathbb R[A]\), its scalar on every other eigenspace vanishes. Positive diagonal gives positive trace and hence a positive scalar on the remaining eigenspace. The tensor-square Gram matrix \(V\circ V\) is positive semidefinite. Its trace product with another positive semidefinite matrix \(W\) is nonnegative by taking the trace of \(W^{1/2}(V\circ V)W^{1/2}\).

For 35a I obtained \(Bu_0=(0,20,0,-10,0)=10u_1\) and \(Bu_1=u_0\). With \(v,w=u_0\pm\sqrt{10}u_1\) in the indicated order, the componentwise product \(vw\) is \((144,-36,9,-6,9)\). Weighting \(v(vw)\) by \(r\) gives \(720-360\sqrt{10}<0\).

For 45 the two images are \((-48,12,6,-42,12)\) and \((12,-3,12,-3,-3)\), equal to \(-6v,3w\). The weighted sum is \(64-80+32-392+160=-216\). Both exclusions follow.

### 7. Reconstruction and exclusion of 35b — CORRECT, PROVED and COMPUTED

`paper.md`, lines 136–148 and 171. I recovered \(F^2=6I+5F,\ M^2=4I+E,\ ME=2F+2N+3M\). Thus \(I+F\) is an equivalence with classes of size seven. In \(M\) there are no triangles, and \(M^3=4M+ME\) vanishes on \(E\). A pentagon would be chordless and give a three-walk between distance-two endpoints.

The image of \((12,5,-2,-2,-9)\) under \(B\) is four times that vector. Normalize the resulting Gram matrix by 12. For an \(M\)-edge \(xy\), the label \(v_x+v_y\) has squared length \(1/2\). An endpoint contributes \(1/4\), and a neighbor of just one endpoint contributes \(-3/4+5/12=-1/3\). A vertex adjacent to neither has at most one distance-two incidence with the endpoints, since two would give an odd closed walk of length five. Its two contributions are therefore \(5/12-1/6\) or \(-1/6-1/6\).

Two labels have inner product \(1/2,-1/12\) or \(-2/3\). Cauchy–Schwarz excludes the last value and equality of lengths forces identical labels in the first case. The squared norm of the sum of \(l\) distinct labels is \(l(7-l)/12\). At an edge, the two incident four-sets share only its label, by testing against the opposite endpoint vector. Thus exactly seven labels occur. Multiplication by \(M\) on this eigenspace has scalar \(-3\) by the diagonal, so summing the incident labels gives \(4v_x-3v_x=v_x\). The vectors are distinct, hence the complementary triples are distinct. There are 35, and the four disjoint triples per triple account for all \(M\)-neighbors.

Within an \(F\)-class disjointness is impossible and intersection two would leave a common disjoint triple, contradicting \(M^2\). Seven triples meeting pairwise in one point cover all 21 pairs exactly once. I enumerated exact covers by branching on the first uncovered pair and trying every triple containing it whose three pairs were free. Each cover has exactly one choice at each such branch. Among all 35 triples this yielded 30 planes, with 120, 210 and 105 unordered pairs meeting in zero, one and three triples respectively. I tested all \(\binom{30}{3}=4060\) plane triples and found zero mutually disjoint ones.

For example, two disjoint systems on \(0,\ldots,6\) are
\[
\{012,034,056,135,146,236,245\},\qquad
\{013,025,046,126,145,234,356\}.
\]
The required five disjoint systems are impossible.

### 8. Hexagon reduction and exclusion of 63 — CORRECT, PROVED and COMPUTED

`paper.md`, lines 152–171. I recovered \(F^2=8I+7F,\ M^2=6I+M+E,\ ME=E+3F+3N+4M\). Each \(M\)-edge lies in one triangle, so every vertex lies on three lines, with 63 lines in total. A pair at distance two has one middle vertex. The positive \(F,N\) coefficients in \(ME\) give distance three for both types.

In the incidence graph a 4-cycle would repeat a line through a pair, a 6-cycle would use three lines for one triangle, and an 8-cycle would give two middle vertices. In a 10-cycle a chord of the point pentagon would identify consecutive lines. For consecutive points \(x,z,y\), the third point of \(xz\) is at distance two from \(y\) via \(z\), since adjacency to \(y\) would repeat the triangle through \(zy\). The other pentagon neighbor of \(x\) would be a second such point, contradicting the coefficient one in \(ME\) on \(E\).

Cubicity and girth at least 12 give layers \(1,3,6,12,24,48\) through distance five. The odd layers total 63, so every remaining same-side vertex is at distance six. Distinct last edges there produce two length-six paths and a cycle of length at most 12. This also gives the line-count definition in the classification paper. At point distance one or two the geodesic is unique, and any other line through the farther point has both other points farther away by the girth bound. At point distance three every incident line has a unique nearer point, since its incidence distance from the root is five with a unique shortest path. Thus the classification applies. [Cohen and Tits, definitions and Theorem 1, pp. 13–14](https://ir.cwi.nl/pub/1827/1827D.pdf#page=2)

I checked both orders of the two other lines through the flag point against the published model. I independently used the cyclic plane with lines \(j+\{0,1,3\}\pmod7\), verified that it was one of the enumerated planes, and built the 21 flag lines and 42 further lines. All 126 incidence roots had layers \(1,3,6,12,24,48,32\). [Thas and Van Maldeghem, §2.2, p. 4](https://cage.ugent.be/~hvm/artikels/158.pdf#page=4)

Each \(F\)-class must give nine mutually opposite points. Their nine closed point neighborhoods have size seven each and must be disjoint, hence cover all 63 points. I branched on the least uncovered point, trying all still-available closed neighborhoods containing it. Each exact cover is visited once because exactly one selected block covers that point. The point side had zero covers. The dual had 28, with all \(\binom{28}{2}=378\) pairs meeting in one center. This excludes the seven disjoint classes required in either orientation. The different packing counts also distinguish the two orientations.

### 9. Uniqueness at 70 — CORRECT, PROVED

`paper.md`, lines 175–183. The table gives \(F^2=9I+8F,\ N^2=6I+2N+M,\ NF=E+M\). The seven \(F\)-classes color the vertices so that equal colors are forbidden at \(N\)-distance one or two. Each \(N\)-neighborhood is 2-regular. A path of length two in it with nonadjacent endpoints would have its middle vertex and the center as two common neighbors, while a nonadjacent pair has at most one. Thus the neighborhood consists of two triangles. Each vertex lies in exactly two maximal four-cliques, and each edge in one.

There are \(70\cdot2/4=35\) such cliques. Two meet in at most one vertex, so the graph \(H\) formed by joining the two cliques through each original vertex is simple and 4-regular, with line graph \(N\). Its incident edge colors are distinct. For adjacent vertices, any repeated color away from the joining edge would occur on edges at line-graph distance at most two. The palettes therefore intersect in exactly the joining color.

If one palette is \(S\) and the edge color is \(a\), the opposite palette is \(S^{c}\cup\{a\}\). Its missing triple is \(S\setminus\{a\}\). All four triples disjoint from the first missing triple occur this way. The image is nonempty and closed under adjacency in \(KG(7,3)\). A one-element replacement has a common disjoint triple, and successive replacements connect any two triples. Surjectivity and the equal orders give bijectivity, with the four neighbors accounted for at every vertex. Hence \(H\cong KG(7,3)\), and \(M=N^2-6I-2N,\ A=J-I-N-M\) force the unique graph. The construction in Section 2 realizes it.

### 10. Reproducibility and negative controls — CORRECT, COMPUTED

`paper.md`, line 187, `moments.py`, lines 122–128, `graph.py`, lines 74–80 and 101–110, `geometry.py`, lines 91–100. I verified all 11 manifest digests and ran the four supplied programs individually with bytecode writing disabled. Each exited successfully and its full standard output matched the corresponding supplied text.

The four column changes were rejected. The four altered trace tests returned `[35]`, `[]`, `[]`, `[]`, each failing the five-entry requirement. The switched graph gave edge counts \(27,28,29,34\), and \(M+F\) has degree \(18+9=27\). The incidence switch and the proposed disjoint pair of dual packings were rejected. These are tests of the particular changes specified in the programs.

## What failed

**COMPUTED.** My first enumeration began at \(n=5\) and gave 520 basic choices. Including \(n=4\) reproduced 521. The extra tuple is realized by the four-cycle with an edge as clique. It cannot split its single nonneighbor per vertex into two positive valencies. Every later count agreed. I found no mathematical gap or counterexample.

**PROVED.** There is a minor citation formatting defect at `paper.md`, line 15. The text ``[1, ``1–2]`` should read “[1, §§1–2]”. The referenced definitions agree.

## What I did not check

**OPEN — outside the verification performed.** I used Cohen and Tits’s published Theorem 1 after checking its statement and hypotheses. I did not independently reprove that classification. I checked the relevant construction in Thas and Van Maldeghem and the definitions, example and question in Greaves and Tan. I did not audit the rest of those papers, the historical search log at line 189, or the administrative statements at line 5.

I inspected the shell wrapper and ran its checksum and program comparisons separately because the wrapper creates temporary files inside the read-only release directory. I did not test the wrapper’s temporary-file cleanup or portability across Python versions. I did not enumerate labeled graphs or investigate orders above 70.
