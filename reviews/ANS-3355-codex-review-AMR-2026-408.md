# Referee report on *Extension complexity of bond polytopes after a deleted-edge 2-sum*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-408](../papers/bond-deletion-cost/paper.md), version 1. The referee worked in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the expanded proofs, independently repeated graph enumerations and inspected the saved rectangle search. The overlap reviewer did not rerun the rectangle search. The paper now identifies the earlier splitting argument and the two-cycle example. The publication edits received no further referee review. The referee’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This copy adds the publication heading, this note and a final newline where needed. The heading replaces the original heading where present. Progress lines are omitted where present, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `a230ca5502164b447133faac9eebe44df24aa1d74afe34d346f3daf2af6ca70f`.

CORRECT

**PROVED — CORRECT overall.** I found no gap in Propositions 1–2, Theorem 3, or Corollary 4. The bounds and examples support the abstract. The exact formula under the recovery condition uses the auxiliary cost \(q_e(F)\). It determines the excess as \(q_e(F)-c(F)\), which can take either of two values. I suggest making that dependence explicit in the abstract.

**COMPUTED — CORRECT.** My independent programs reproduced all reported pair counts, bond counts and dimensions. I also verified the lower-bound face correspondence on 1,326 rooted graph and bundle-size combinations. The release manifest and both saved transcripts passed the supplied checks.

**OPEN.** The paper leaves unresolved a uniform upper bound with one bridge, a constant-error lower bound for two nonbridges, and the general exact cost after deleting the spine without a recovery hypothesis. Its examples disprove universal exact equality and, with a bridge, bounded absolute error. The distinction matters for interpreting the source.

Line references below refer to `paper.md` unless a program is named.

## 1. Source, definitions and scope

### CORRECT — PROVED. Lines 9–21, 47, 188, 192–193

I checked the definitions of bonds, the two sum operations and extension complexity in Kolman and Tiwary, pp. 1–3. The paper uses the same connected-shore condition, edge incidence vectors and minimum facet count of a projecting polytope. Its connected-input, connected-output assumptions are explicit. An affine output can be included by taking the graph of the affine map, preserving the lift's face structure. [Kolman and Tiwary, version 2, pp. 1–3](https://arxiv.org/pdf/2601.11119v2#page=1)

On p. 13 the additivity discussion occurs between the two numbered questions. Question 2 asks for a description of the deleted-sum polytope. The source leaves the meaning of additivity less precise than the three comparisons in lines 18–21. The paper identifies those comparisons as its own interpretations. Theorem 4 gives a sum-plus-constant upper bound for the retained operation. Lemma 6 includes the one-bridge case and uses augmented polytopes of deleted subgraphs, with the deleted edge recorded as a separation coordinate. This supports the paper's distinction between the source's bound and costs of the original summands. [Kolman and Tiwary, pp. 5–7](https://arxiv.org/pdf/2601.11119v2#page=5) [Closing discussion, p. 13](https://arxiv.org/pdf/2601.11119v2#page=13)

The clarification on line 47 is accurate. Lemma 2, Case 4 uses local bonds avoiding \(e\) in the original graphs. The reverse-inclusion comparison on p. 5 keeps \(e\) in \(G_1-F\). The forward-inclusion sentence about a bond of the other deleted subgraph, if read literally for terminals together, fails in the following example. [Kolman and Tiwary, Lemma 2, pp. 4–5](https://arxiv.org/pdf/2601.11119v2#page=4)

Take triangles \(uva\) and \(uvb\) with common edge \(uv\). After deletion the edges in order are \(ua,av,ub,bv\). The cut isolating \(a\) has vector \((1,1,0,0)\). Its complement induces the path \(u,b,v\), so the cut is a bond. On the local path \(u,a,v\), deleting both crossing edges leaves three isolated vertices. The original triangle has the required bond because \(uv\) joins the complementary shore. This explains exactly which local replacement fails. The example does not refute the numerical inequality in Lemma 6(2).

## 2. Projection and bridges

### CORRECT — PROVED. Proposition 1, lines 25–45

Every bond partition of \(G\) survives addition of \(e\). For a bond partition of \(K\) separating \(u,v\), deleting \(e\) changes neither induced shore. If \(u,v\) lie together, the opposite connected shore lies entirely in one summand, since it avoids the only shared vertices. The other \(H_i\) contains a \(u\)-\(v\) path wholly on the terminal shore. This replaces \(e\). Taking convex hulls proves the projection.

For the lift count, let \(A_i,B_i\) denote the input bond vectors with root coordinate zero and one, respectively, dropping that coordinate after classification. The output list is
\[
(A_1,0),\quad (0,A_2),\quad B_1\times B_2.
\]
In the first two cases the opposite shore lies in one summand and \(e\) joins the terminals there before deletion. In the third, each component of a restricted shore must reach its unique terminal, since this is its only possible attachment to the other summand on that shore. Conversely the two local shores glue at their respective terminals.

For a bounded lift \(U=\{y:Ay\le b,\ Cy=f\}\), the scale-zero system has only \(y=0\), since it describes the recession cone. If \((y,t)\) were feasible at \(t<0\), then \(y+(-t)y_0=0\) for every \(y_0\in U\). This is impossible if \(U\) contains two points. Here both inputs contain a cycle and have distinct fundamental bonds, so both lifts have positive dimension.

Impose the two paid inequalities \(t_i\le1\) and the equations
\[
x_e^1=x_e^2=t_1+t_2-1=s.
\]
Each scaled lift contributes total mass \(t_i\), of which \(s\ge0\) is separating. For \(s>0\), pairing separating coefficients \(\alpha,\beta\) with weights \(\alpha\beta/s\) preserves both marginals. For \(s=0\) this part is empty. The remaining masses are \(1-t_2\) and \(1-t_1\), both nonnegative, and all three masses sum to one. Conversely the three types use scales \((1,0),(0,1),(1,1)\). The lift is bounded since both scales belong to \([0,1]\) and the original lifts are bounded. Hence \(D\le2\).

### CORRECT — PROVED. Proposition 2 and reduction, lines 49–57

Write \(G_2-e=U\sqcup V\), with \(u\in U,v\in V\). These pieces meet \(H_1\) only at their respective terminals. In a one-vertex union the shore avoiding the attachment lies in one piece, and every bond in one piece extends by putting the other piece with the attachment. Applying this twice gives
\[
P(G)=\mathop{\mathrm{conv}}\nolimits\big((P(H_1),0)\ \cup\ (0,B)\big),
\qquad
B=\mathop{\mathrm{proj}}\nolimits_{E(G_2)-e}\big(P(G_2)\cap\{x_e=0\}\big).
\]
The second set is omitted if empty. In particular it is empty for \(G_2=K_2\). Every vector of \(B\), when present, has positive coordinate sum, so minimizing the sum in the second block exposes the first polytope. Restricting a lift by face equations gives \(c(H_1)\le c(G)\).

The second polytope costs at most \(c(G_2)\) by taking a face and projecting. Scaling the two lifts by \(t,1-t\) and imposing \(0\le t\le1\) gives the upper bound \(c(H_1)+c(G_2)+2\). At either zero scale the recession cone is trivial, including for a point. If \(B\) is empty the first lift alone suffices.

If \(c(H)\le c(H+uv)+C\) uniformly, Proposition 2 gives \(D\le C+2\) for one bridge, and Proposition 1 covers zero bridges. Conversely, pairing \(H+uv\) with \(K_2\) gives output \(H\) and second input cost zero. A two-edge path gives the same implication with an additional constant two by the face bound. With two bridges, the two pieces at \(u\) form one component and those at \(v\) form the other. Only the partition into these components has two connected nonempty shores, and its crossing vector is zero.

### CORRECT — PROVED. Exact one-bridge projection criterion, line 59

Every component of \(H_1-\{u,v\}\) touches at least one terminal. A simple \(u\)-\(v\) path in \(H_1\) has nonempty interior since \(uv\) is absent, so some component touches both. The pieces from \(G_2-e\) cannot touch both.

If at least two components touch both, any connected shore avoiding the terminals meets at most one of them. A surviving path in the other component replaces \(e\). If there is a unique such component \(C\), isolate all of \(C\). The complement is connected in \(K\) because every remaining piece attaches to a terminal and \(e\) joins them. In \(G\) there is no remaining terminal path. On a connected graph, a cut vector determines the two labels up to a global flip by propagation along a spanning tree. Thus no other partition realizes the projected vector as a bond. A binary convex combination giving a binary vector must agree in every coordinate on every positive-weight term. The extra vector therefore lies outside \(P(G)\).

## 3. The book construction

### CORRECT — PROVED. Free inequalities and interval costs, lines 63, 76–90

Restoring the free inequality adds at most one to the paid count, while an ordinary lift can ignore the free allowance. Thus \(c(F)-1\le q_e(F)\le c(F)\).

For \(W=\{(x,d):x\in P,\ |d|\le h(x)\}\), the inequalities \(h\pm d\ge0\) imply \(h\ge0\), giving the upper bound in
\[
q(W;S)=2+q(P;S\cup\{h\ge0\}).
\]

For the lower bound, use an irredundant minimum lift in its affine hull. Each inverse face of \(d=\pm h(x)\) is proper because \(h\) is positive somewhere, and each projects onto all of \(P\) in the \(x\)-coordinates. A free inequality tight throughout either face would be tight everywhere on \(P\), hence everywhere on the lift, and could not define a relative facet.

If either face has codimension at least two, at least two containing facets are paid. Impose its defining equations and drop those inequalities, retaining a bounded lift projecting onto \(P\). Otherwise the inverse faces are distinct facets. Their defining slacks are positive multiples of \(h-d,h+d\) on the affine hull, since each vanishes on its corresponding facet and has the correct sign inside. On \(d=0\) their joint effect is exactly \(h\ge0\). Replacing both by that free inequality preserves the section, which projects onto \(P\). Either case saves two paid inequalities. The proof covers a point \(P\), zeros of \(h\), and an already free \(h\ge0\).

### CORRECT — PROVED. Retained edges, lines 94–118

With old vertices on both shores, a new vertex whose neighbors agree must join their shore. Otherwise it would be isolated on a shore containing an old vertex. When the neighbors differ it can join either shore. On each shore a passage through a new vertex between old vertices can be shortened to the retained old edge. Conversely new vertices attach to the appropriate connected old shores. This proves the integral base description.

Every edge \(f\) lies in a spanning tree and hence in its fundamental bond. Consequently \(x_f\) is positive somewhere at every interval step, since earlier differences can be zero. Iterating the interval formula gives \(2R+q_I(F)\). The coordinates \((x_f+d_{fj})/2,(x_f-d_{fj})/2\) retain all old coordinates and recover the differences. For a decomposition of \(x\) into old bonds, the total weight with \(f\) active is \(x_f\). On that event choose the sign with positive probability \((1+d_{fj}/x_f)/2\), independently for each path. When \(x_f=0\), the interval forces \(d_{fj}=0\) and no division is needed. This realizes every fractional base point.

A connected shore containing only new vertices is a singleton because those vertices are independent. Its complement is connected by the retained old graph. For each such apex its coefficient is the affine function
\[
\lambda_{fj}=(s_{fj}-z_f)/2.
\]
This function vanishes on the base and every other apex and equals one at its own apex. Hence every successive apex increases affine dimension by one.

For a positive-dimensional base a scaled bounded lift with \(t\le1\) and apex weight \(1-t\) costs one additional inequality by the nonnegative-scale argument. In reverse, the inverse face of the base is proper, so at least one containing facet can be removed after imposing the face equations. This proves the exact pyramid increment. The first base is positive-dimensional because some interval opens. The total is \(3R+q_I(F)\), and \(P(K_2)=\{1\}\) gives \(q_e(K_2)=0\), hence \(c(T_r)=3r\).

### CORRECT — PROVED. Theorem 3 and recovery, lines 65–72, 122–131

After deleting the direct edge, adding it back preserves any bond partition. For the converse, if both terminals lie together in a base partition, every new vertex on their paths joins them. For an isolation at least one other path survives because \(r\ge2\). Separated terminals need no replacement inside a shore. This proves the projected list and the upper bound. The same argument works simultaneously for omitted edges whose respective bundles each have at least two paths.

If the base weight is \(t\), then \(az=t\) and \(\sum_j\lambda_{ej}=1-t\). Substitution gives
\[
(a_e-r/2)z_e
=1-\sum_{g\ne e}a_gz_g-\tfrac12\sum_j s_{ej}.
\]
The stated condition makes the coefficient nonzero, so the projected polytope has an affine inverse to the retained one. In the multibundle assertion, linear relations on the span of old bond vectors hold for their scaled combinations \(z\), including the zero vector. Thus all stipulated missing coordinates are recovered.

For the lower bound write the first path coordinates as \(p_1,p_2\). On the face \(p_1=0\), nonnegativity rules out the first isolation apex and every base choice with \(p_1=1\). The surviving base choices have \((p_1,p_2)=(0,x_e)\). Every other isolation has \((0,0)\) on this path. Dropping \(p_1\) and renaming \(p_2\) as \(e\) gives precisely the retained list with \(r-1\) paths. The inverse inserts zero and renames the direct coordinate. The face is nonempty and proper even at \(r=2\), where one retained path remains. Its inverse in any lift saves at least one facet. Thus
\[
3r+q_e(F)-2=3(r-1)+q_e(F)+1
\le c(L)\le3r+q_e(F).
\]
Subtracting \(3r+c(F)\) gives the stated general range and the two possible values under recovery.

### CORRECT — PROVED. \(K_4\) obstruction, line 133

All seven nontrivial unordered partitions of \(K_4\) are bonds. If \(a\) takes constant value \(b\) on their vectors, the singleton cuts give weighted degrees \(b\). Each pair cut then gives \(2b-2a_{ij}=b\). Thus each coefficient is \(b/2\), and \(3b/2=b\) forces \(b=0\) and \(a=0\). The old affine dimension is six.

On the projected base any path sum recovers the old root, and the fiber above a separating vector has three independent differences. The base therefore has dimension \(6+3=9\). The deleted output has \(5+6=11\) coordinates, ruling out three successive pyramid increments. Two independent apex-weight differences follow from subtracting path sums, so the output dimension is exactly eleven. This dimension calculation by itself gives no strict extension-complexity inequality.

## 4. Exact examples and the abstract

### CORRECT — PROVED. Corollary 4, lines 137–157

The complementary connected arcs of a cycle cut exactly two edges, and every pair works. The box with coordinate sum two has precisely those vertices, since two fractional entries admit opposite perturbations and a single fractional entry cannot give the integral sum. Hence \(P(C_k)=\Delta_{k,2}\). Theorem 1.1 gives \(c(C_k)=2k\) for \(k\ge6\) in the facet-count convention of this paper. [Grande, Padrol and Sanyal, Theorem 1.1](https://arxiv.org/pdf/1601.02416#page=1)

Making \(x_e\ge0\) free saves one in the box description, and restoring it proves \(q_e(C_k)=2k-1\). The all-\(1/2\) functional satisfies the recovery condition for \(r\ge2\). Thus
\[
c(C_k\oplus_e^-T_r)=2k+3r-1,\qquad D=-1.
\]
At \(k=6,r=3\), the costs are \(12,9,20\).

For \(C_3\), the three upper bounds and sum equation give a triangle, with \(x_e=0\) cutting out only the vertex \((0,1,1)\) in root-first order. A lift with two paid constraints and this free one would have dimension at least two and at most three facets. A bounded \(d\)-polytope of positive dimension needs at least \(d+1\) facets. Indeed, if at most \(d\) normals fail to span, take a nonzero orthogonal direction, and if \(d\) are independent, solve for inner products all equal to \(-1\). Either case contradicts boundedness. Thus the lift would be a triangle with a bijective affine projection, forcing the free constraint to define a facet although its image is a vertex. Consequently \(q_e(C_3)=3\), and \(r=3\) gives \(3+9=12\).

For \(T_s,T_r\) the output is \(K_{2,s+r}\). Use \(F=K_2\), \(a_e=1\), and \(s+r\ge4\) in Theorem 3 to get \(3(s+r)\), giving \(D=0\). A cycle remains connected after any vertex deletion. In a book, deleting a terminal leaves a star, and deleting a page vertex leaves the spine and remaining pages. Taking both parameters large in each family proves the claimed simultaneous growth and 2-connectivity.

### CORRECT — PROVED. Bridge family, lines 159–165

Removing the shared end edge leaves an \((n-1)\)-edge path from the cycle with a \((t-1)\)-edge tail attached at one terminal. The output is a tree with \(n+t-2\) edges. In a tree two crossing edges between connected shores would give a cycle using the two within-shore paths. Every singleton edge cut works. Its polytope for \(m\ge2\) edges is therefore the \((m-1)\)-simplex with cost \(m\), by the dimension bound and its own facet description. It follows that
\[
D=(n+t-2)-2n-t=-n-2.
\]
At \(n=6,t=3\) the costs are \(12,3,7\), giving \(D=-8\). Taking \(t=n\) also makes both inputs grow.

### CORRECT — PROVED. Abstract and scope, lines 9, 188, 197

The overhead two, interval width two, exact recovery formula, growing examples and unbounded negative excess all follow with the stated hypotheses. The abstract's exactness is relative to \(q_e(F)\). For precision, I suggest replacing the phrase about exact determination with “Under the recovery condition the excess equals \(q_e(F)-c(F)\).” The paper appropriately leaves the uniform upper bound with a bridge open.

## 5. Independent finite verification

### CORRECT — COMPUTED. Pair enumeration, lines 169–178 and `output/check.txt`

I wrote `audit.py` and `faces.py` in the assigned working folder. My partition routine computes connectedness for all nonempty vertex subsets in increasing mask order. A singleton is connected. A larger set qualifies if deleting some vertex leaves a connected set containing a neighbor of the deleted vertex. This recurrence is exact by removing a leaf of a spanning tree in one direction and adding an adjacent vertex in the other. I formed crossing masks by XOR of vertex stars and used one representative of each complementary pair. I tested graph connectivity separately by merging components along edges.

For each order I enumerated every subset of the optional edges, keeping \(01\) fixed. The table gives the number of connected rooted graphs classified by the number \(p\) of components touching both terminals after removing vertices \(0,1\).

| Order | \(p=0\) | \(p=1\) | \(p=2\) | \(p=3\) |
|---:|---:|---:|---:|---:|
| 2 | 1 | 0 | 0 | 0 |
| 3 | 2 | 1 | 0 | 0 |
| 4 | 10 | 13 | 1 | 0 |
| 5 | 100 | 280 | 33 | 1 |

For every ordered pair in the stated range I compared the full deleted bond set with the retained set after dropping the root bit. I also tested the component criterion on every pair.

| Root bridges | Pairs | Strict projection | Exact projection |
|---|---:|---:|---:|
| 0 | 9,645 | 0 | 9,645 |
| 1 | 11,554 | 10,444 | 1,110 |

As an arithmetic cross-check, orders at most four contribute 13 bridges, 15 nonbridges and 14 graphs with \(p=1\). Excluding order pair \((5,5)\) gives
\[
15^2+2\cdot15\cdot314=9,645,
\]
\[
2(13\cdot15+13\cdot314+100\cdot15)=11,554,
\qquad
2(13\cdot14+13\cdot280+100\cdot14)=10,444.
\]

For the path \(02,21\), the masks are \(\{1,2\}\). Adding \(01\) and projecting gives \(\{1,2,3\}\). For the square in order \(02,21,03,31\) the masks are \(\{3,5,6,9,10,12\}\). These reproduce both controls.

### CORRECT — COMPUTED. Bundles, lines 178–184 and `output/bundles.txt`

I compared the complete independently enumerated sets with the expanded old bonds and individual isolations. I computed affine dimensions by rational row reduction of vectors with a leading one, subtracting one from the rank. The following are my results.

| Old graph | Paths | Direct edges omitted | Bonds | Base dimension | Output dimension |
|---|---:|---:|---:|---:|---:|
| \(C_3\) | 3 | 1 | 20 | 5 | 8 |
| \(C_3\) | 4 | 1 | 37 | 6 | 10 |
| \(C_4\) | 3 | 1 | 30 | 6 | 9 |
| \(C_4\) | 4 | 1 | 55 | 7 | 11 |
| \(C_5\) | 3 | 1 | 41 | 7 | 10 |
| \(C_5\) | 4 | 1 | 74 | 8 | 12 |
| \(C_6\) | 3 | 1 | 53 | 8 | 11 |
| \(C_6\) | 4 | 1 | 94 | 9 | 13 |
| \(C_7\) | 3 | 1 | 66 | 9 | 12 |
| \(C_7\) | 4 | 1 | 115 | 10 | 14 |
| \(C_3\) | \(3+3\) | 1 | 86 | 8 | 14 |
| \(K_4\) | 3 | 0 | 38 | 9 | 12 |
| \(K_4\) | 3 | 1 | 38 | 9 | 11 |

**PROVED — CORRECT.** For one omitted cycle edge, the \(r\) isolations are distinct. A separating old bond uses the root and one of \(k-1\) other edges, with \(2^r\) distinct choices. A nonseparating old bond chooses two of the remaining edges, with no further choice. This proves \(r+(k-1)2^r+\binom{k-1}{2}\).

**COMPUTED — CORRECT.** I additionally tested every connected rooted labelled \(F\) of orders 2–5 and \(r=2,3,4\), for \(442\cdot3=1,326\) cases. In each case I compared the entire projected list with the deleted graph, selected the face with first path edge zero, removed this coordinate, and compared the resulting set bijectively with a separately enumerated retained graph having \(r-1\) paths. All passed. The two-bundle triangle gave a 49-vector face under the same comparison. For \(F=K_2\) and \(r=2,3,4\) the deleted outputs had respectively \(6,11,20\) bonds and dimensions \(3,6,8\). The smallest case illustrates why the recovery condition cannot simply be assumed for the single edge at \(r=2\).

### CORRECT — COMPUTED. Release programs and transcripts

The manifest verified, and `sh run_checks.sh` completed with `ALL CHECKS PASSED`. I reviewed the following coverage.

- `programs/shores.py`, lines 2–27, fixes one vertex's side and tests both induced shores. `programs/forests.py`, lines 5–21, accepts acyclic sets of \(n-2\) edges, which have exactly two components. Their nonempty boundaries are precisely the bonds on connected inputs by taking spanning trees on both shores. For a disconnected input a two-component spanning forest can only have empty boundary, so the connectivity filter in `programs/check.py`, lines 15–25, works for the tested orders.
- `programs/check.py`, lines 27–43 and 46–54, uses disjoint interior labels, excludes the two-bridge case, drops the last edge bit and tests inclusion before counting strictness. The two controls use the stated edge order.
- `programs/bundles.py`, lines 7–20, 22–49 and 52–64, uses rational ranks and compares full bond sets. Lines 43–46 test the face cardinality. My additional comparison above checks the actual coordinate map used in line 131. The argument for arbitrary inputs is the affine bijection proved in §3 of this report.

## 6. What failed and what remains open

**PROVED — CORRECT.** The attempted universal projection fails for the triangle and single edge. Replacing local nonseparating bonds by those of the deleted summands fails for the two triangles. Treating all three isolations as successive pyramid apices after deleting the \(K_4\) root fails by dimension. The manuscript identifies each of these failures and limits the corresponding claim correctly. I found no manuscript claim requiring a GAP or WRONG verdict.

**OPEN.** The review does not resolve the single-edge comparison of line 57, the remaining exact costs in line 188, or a general description for the source's Question 2. The projection counterexample alone gives no violation of a uniform upper bound.

## 7. What I did not check

I checked the statement and applicability of Grande–Padrol–Sanyal Theorem 1.1 and used it as an external theorem. I did not reprove its lower bound, audit all results of Kolman–Tiwary, or establish the numerical bound of their Lemma 6(2) independently. I did not reproduce the search history in line 190, compute minimum lifts by software, or formally verify the proofs. The exhaustive computations cover only the ranges specified above. The sandbox rejected the optional request to lower the scheduling priority of my first independent run. Python completed that run successfully at the default priority.
