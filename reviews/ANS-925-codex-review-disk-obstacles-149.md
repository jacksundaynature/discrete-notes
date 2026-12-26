# ANS-925 — Main review of report 149

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about an earlier draft of [AMR-2026-149](../papers/unit-disk-obstacles-binary-trees/paper.md), with larger constants, a larger width bound and additional disks; the line numbers refer to it. The changed version is the subject of [ANS-964](ANS-964-codex-confirm-disk-obstacles-149.md). The programs of the reviewer are not included; in this copy the links to them are replaced by their names, and the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `f73639661429560353332b74424c48af7c803e78972db377a5858939dd11845e`.

**Verdict: CORRECT — PROVED.** The construction answers the last question of Section 6 affirmatively. It gives a strictly upward planar drawing of every rooted binary tree with integer vertices and integer centres, pairwise disjoint closed unit disks, width \(O(n^{13})\), height \(O(n)\), and \(O(n)\) disks. One explicit upper bound from the proof is **\(142n\) disks**.

**Simplification — PROVED.** All central disks can be deleted. The first row disk on the appropriate side replaces each central disk in the proof for incomparable vertices. The extra contour disk for \(h=1\) can also be deleted. I have no general proof that the whole row or contour family can be deleted.

**Prior work — GAP in search coverage.** The linear bound without the polynomial integer grid is already in the source. The full result does not follow immediately from its theorems or its stated grid construction. I found no later solution in the material I could inspect. Citation-index and repository coverage was incomplete.

All line numbers below refer to the frozen `paper.md`, counting blank lines. I verified every entry of `SHA256SUMS` and its requested `a4ebb294` prefix. I used the read-only copy of [Di Giacomo, Haase, Kindermann and Liotta, *Planar Unit-disk Obstacle Number of Trees*, arXiv:2611.36677v2](https://arxiv.org/abs/2611.36677v2), dated 1 December 2026. The two available local PDF copies agreed byte for byte.

## 1. Source, definitions and scope

### Verbatim text

I restored spaces, joined words split at line breaks and typeset the mathematical symbols. The last question of Section 6, p. 13, reads as follows.

> Does every rooted binary tree admit a strictly upward planar unit-disk obstacle representation on an integer grid of polynomial size with \(o(n\log n)\) obstacles?

Section 1, p. 1, gives the visibility rule.

> An obstacle representation of a graph \(G\) consists of a set of pairwise-disjoint simply-connected closed regions in the plane, called obstacles, and a one-to-one mapping of the vertices of \(G\) to points in the plane such that two vertices are adjacent in \(G\) if and only if the line segment connecting the two corresponding points does not intersect any obstacle.

Section 2, p. 2, specifies planarity and the disk convention.

> A planar convex obstacle representation of a graph \(G\) is one in which no two edges cross and every obstacle is convex.

> A planar unit-disk obstacle representation of \(G\) is a planar convex obstacle representation of \(G\) in which every obstacle is a disk of radius one

The second quotation ends at the semicolon in the source. Section 2, p. 3, specifies the orientation.

> Drawing \(\Gamma\) is strictly upward planar if \(y_u<y_v\) for every vertex \(u\) of \(T\) whose parent is \(v\).

Section 5, p. 10, clarifies the tree convention.

> For ease of description, we can assume that each internal vertex of \(T\) has exactly two children; if not we can add a dummy child to the vertices having only one child, construct the drawing of the augmented tree \(T'\) and then remove the dummy nodes without removing any obstacle.

Section 5, pp. 8–9, explicitly requires “integer coordinates both for the vertices and for the obstacles on a grid of polynomial size”. [Source PDF, §§1–2, 5–6](https://arxiv.org/pdf/2611.36677v2)

### Interpretation and verdict

- **Lines 9, 13, 15, 17–19 — CORRECT.** The quantifier is over rooted trees with at most two children per vertex. Thus the root has degree at most two and every other vertex has degree at most three. A subcubic tree rooted at a degree-three vertex falls outside that formulation. An unrooted subcubic tree can be rooted at a leaf. The source permits mirroring its subdrawings in Section 5 and prescribes no child order in the question. Line 15 correctly states the convention used. An order-preserving version would require a separate argument.
- **Lines 13, 17, 54–68 — CORRECT.** The disks are closed. Tangency of a segment to a disk blocks visibility. Two closed disks tangent to one another would share a point and violate pairwise disjointness. The report proves the stronger strict centre separation \(>2\). This matters because the source’s own horizontal-barrier discussion on p. 9 sometimes gives only distance \(\ge2\) and allows centres at 1 and 3. Its numerical spacing there should not be used to relax the definition.
- **Lines 13, 17, 39, 93 — CORRECT.** The definition tests the entire segment against obstacles. Passing through a third vertex supplies no independent blocking rule. There is no general-position or no-three-collinear condition. Here an edge cannot contain a third vertex, since its interior lies strictly between consecutive occupied even rows. Collinear triples elsewhere cause no problem because each non-edge is tested against a disk.
- **Lines 17, 23, 46–50, 101 — CORRECT.** The polynomial integer grid is essential to the question. Both endpoints and centres are integral. All disks have radius one as placed. There is no integer-radius construction requiring a scaling argument. Reflecting \(t\) to \(y=-t\) is an isometry. An integer translation can put the entire box in the nonnegative quadrant.
- **Line 19 — CORRECT.** A linear upper bound gives \(o(n\log n)\). The source asks for polynomial size, so the larger width exponent is permissible.

### Is the conclusion immediate?

**The unrestricted linear count is immediate from Theorem 3. The polynomial-grid conclusion is not.** Theorem 3 gives at most \(n-1-n''\) disks for rooted trees on a real RAM. Section 4 uses height increments decreasing at least geometrically and a width parameter exponential in height for branching factor two. Rounding is unjustified, and scaling the whole picture changes the radius. Theorems 4 and 5 give the grid result with \(O(n\log n)\) obstacles for general binary trees and \(O(n)\) for complete ones, respectively. Completing a long thin tree can require exponentially many vertices. [Source, §§4–6 and Appendix C](https://arxiv.org/pdf/2611.36677v2)

There is also a concrete obstruction to obtaining the answer just by recounting the source’s Section 5 construction. Take a binary comb with a leaf and a continuing child at each branching vertex. For a continuing subtree of size \(s\), the source uses width \(4(s-1)\), mirrors to put the inward extent at least half that width, and adds 4 to that extent for the edge base. Its horizontal barrier therefore has \(\Theta(\log s)\) disks. There are \(\Theta(n)\) such edges with \(s=\Theta(n)\). Their parent rows are distinct. The barriers alone cost \(\Theta(n\log n)\) there. The report changes the placement rule in a way that is essential to its counting argument.

## 2. Proof audit

### Recursion and placement

| Lines | Verdict | Independent check |
|---|---|---|
| 23–25 | **CORRECT** | Use \(t=2\,\mathrm{depth}\). Sorting children by size makes every left child light, including either choice at a tie. A unary vertex has only a right child. A leaf has both extents zero and both path counts one. |
| 27–35 | **CORRECT** | The inward extent \(I\), facing path length \(h\) and next same-side length \(e\) are known when the parent is processed. The placement of the other child introduces no dependency. \(D=3I+200+20h\ge220\). Both possible shifts are integers. |
| 37 | **CORRECT** | The nearest column of the child interval is \(d-I\ge2I+200+20h\). This also proves injectivity by considering ancestors and lowest common ancestors. |
| 38 | **CORRECT** | The closed test interval includes both equality cases. Within it \(e\le4D=d/5<d/4\). Outside it \(d=D\) and the desired strict alternative already holds. |
| 39 | **CORRECT** | Each open two-row strip contains edges from a single depth. Different parents at that depth have disjoint subtree intervals. Sibling edges diverge into opposite sides. On a strip boundary only endpoints occur. |
| 41–42 | **CORRECT** | A block consisting of one right step and \(j\) left steps ends at least \(d-L_w\ge20a_w\ge20(j+1)\) to the right of its start. Summing the blocks gives the stated \(20k\). For the reflected statement exchange the two contour counts. |

### Disk rules, separation and clear edges

**Lines 46–52 — CORRECT.** The first ratio is \(7/3<3\), later doubling ratios are 2, and the last unappended doubling term exceeds \(d/5\). If appending is required, the gap exceeds \(d/15-1>3\) and the ratio is at most 2. Also \(\lfloor2d/5\rfloor\ge d/3\). Thus the last offset \(P\) lies in \([d/3,2d/5]\). The constants work already at \(d=220\).

**Lines 56–58 — CORRECT.** The owner convention accounts for the disk eight columns past the child even when the child is a leaf. For a child interval \(J\), the three lower bounds for distances of the parent’s centres to \(J\) are

\[
\begin{aligned}
3d/5-I&\ge 4I/5+120+12h>100,\\
d-I-h-5&\ge 2I+19h+195,\\
d-I-8&\ge212.
\end{aligned}
\]

The contour bound uses \(\max(2,h)+3\le h+5\). All centres except incoming beyond centres lie horizontally in their owner’s subtree interval. An incoming centre extends it by at most 8. This proves the induction without circularity. The stated 92 is conservative. Even using 92 before subtracting the descendant’s 8 gives 84. Incomparable owners have separation at least \(440-16=424\).

**Lines 60–62 — CORRECT.** For one owner, successive contour centres on one side have distance \(\sqrt5\). Opposite contours differ by at least 10 columns. The nearest possible row-2 offsets to 5 are 3 and 7, so the squared distance to the row-4 centre is at least 8. Later contours are farther vertically. The incoming beyond centre is three or more rows from all the others. The nearest own centre to a vertex is at least two units away. The different-owner estimates also apply to the vertices, with zero extra horizontal allowance for a vertex.

**Lines 64–68 — CORRECT.** In the edge strip \([\tau,\tau+2]\), the only point reachable from a unit disk centred on row \(\tau-1\) or \(\tau+3\) is the vertical tangent point on the boundary. The edge meets that boundary only at a cleared endpoint. For clarity, the owner exclusion in line 64 can be expanded as follows.

- Every strict ancestor of \(v\) is separated from the entire subtree interval containing the edge. An owner incomparable with \(v\) is excluded by the two intervals at its lowest common ancestor with \(v\).
- The opposite child subtree of \(v\) is at least \(220-8\) columns away. Every proper descendant of \(w\) owns centres only from row \(\tau+3\) downwards. This covers descendants whose columns project back onto the edge.
- The incoming beyond centre of \(w\) has column \(d+8\). The remaining candidates are exactly the central and same-side row centres of \(v\).

For these candidates the squared line distance is at least \(36d^2/[25(d^2+4)]>1\). Distance to the segment is at least distance to its supporting line. This verifies strict clearance, including tangency.

### Blocking all non-edges

**Lines 72–76 — CORRECT.** Reflect the first step to the right. Displacement gives \(s\ge10\). Each row disk covers the slope interval \([p/3,p]\) by its vertical diameter. The intervals overlap and the segment reaches row 3 because \(k\ge2\). For \(2s\ge d+8\), it crosses column \(d+8\) on rows 0 through 2, inside the first beyond disk’s diameter.

**Lines 78–80 — CORRECT.** In the remaining interval \(d/3<s<(d+8)/2\), the endpoint has column \(2ks\ge4s>d\). It must therefore enter the same-side child subtree of \(w\). If \(e<d/4\), the columns relative to \(w\) on rows 2 and 4 straddle \(e+8\), since \(d/3-e>d/12>8\). The segment meets the second beyond disk, including when \(k=2\).

**Line 81 — CORRECT, including the rare branch.** Let \(X=4s-d\). Then

\[
73<X<d+16<4d/3<e/3.
\]

At depth two the endpoint would give \(X=e\), so \(k\ge3\). The preceding row offset \(q\) exists and the next \(p\) satisfies \(p\le2q\), including the possible appended term. Equality \(p=X\) hits the centre. If \(q\ge3s-d\), the column \(d+q\) is reached on rows 3 through 4. Otherwise

\[
X<p\le2q<6s-2d<5s-d,
\]

since \(s<d\). The segment then reaches \(d+p\) between rows 4 and 5. All three cases concern the finite segment. The predecessor test is substantive, as the control below shows.

**Lines 85–91 — CORRECT.** The initial step to the deeper endpoint is right after reflection. Between successive right steps the prescribed offsets are \(0,5,6,\ldots\). At a new right step, its base and the final endpoint are in the earlier right child’s interval, strictly beyond the earlier contour offsets by line 58. This proves both monotonicity and interiority of the chosen columns. Reflection uses the already placed disks and requires no second heavy-child ordering.

At equal depth the last chosen centre is on the segment. Otherwise \(g\) is strictly increasing, \(f_1>0\), \(f_k<0\), and successive decreases are strictly smaller than 2. At the first nonpositive value, either that value is at least \(-1\) or the preceding positive value is less than 1. The corresponding vertical diameter meets the segment. This also explains why closed disks suffice at the boundary.

**Lines 93 and 17–19 — CORRECT.** Sections 5 and 6 exhaust the non-edges. Section 4 clears every edge and vertex, and Section 2 gives strict upwardness and planarity. The one-vertex tree uses no disks.

### Polynomial width and linear count, with constants

**Lines 97–101 — CORRECT.** Write \(m=n_v\) and take the right spine with light children \(l_i\) of sizes \(s_i\). The nearest-column property gives \(L_v=d(v,l)+L_l\) when \(l\) exists, and \(R_v\) is the sum of the right-spine shifts. Put \(W_\varnothing=0\). A convenient simultaneous estimate is

\[
L_{v_i}\le61W_{l_i}+4000+400s_i
\]

even at a missing left child. Each incoming right shift to \(v_i\), \(i\ge1\), is bounded by

\[
60L_{v_i}+4000+400(1+s_i)
 \le3660W_{l_i}+244400+24400s_i .
\]

There are at most \(m\) spine vertices and \(\sum s_i\le m\). Adding the initial left extent and the right shifts gives, for example,

\[
W_v\le3721\sum_iW_{l_i}+300000m .
\]

The disjoint light subtrees each have size at most \(m/2\). Hence the induction closes with \(K=4{,}000{,}000\), since

\[
W_v\le \frac{3721}{4096}Km^{13}+300000m\le Km^{13}.
\]

The leaf has width zero. The disks enlarge the vertex interval by at most 9 on either end. A contour may extend to a row two units below a leaf when \(h=1\). Including radii, height at most \(2(n-1)+3\) suffices. This verifies the rewritten exponent 13.

**Line 103 — CORRECT.** Here is an explicit count for the original construction. Use base-two logarithms. Charge a left edge to its child of size \(s\), and a right edge to the left child of its child, using \(s=0\) when absent. Then \(h\le1+s\) and

\[
I\le(61K+4400)(1+s)^{13}.
\]

Thus \(d\le20[3(61K+4400)+220](1+s)^{13}<2^{34}(1+s)^{13}\). Including the initial 3 and at most one appended term, the row count is at most

\[
3+\lfloor\log_2(2d/35)\rfloor\le\log_2 d
 \le34+13\log_2(1+s).
\]

Each light subtree occurs at most twice. At a fixed vertex the \(j\)-th containing light subtree, starting with \(j=0\) at the smallest, has size at least \(2^j\). Since \(\log_2(1+s)/s\) decreases, the charge per vertex for one copy is at most \(\sum_{j\ge0}(j+1)2^{-j}=4\). The row total is at most \(34(n-1)+104n\).

Each edge contributes \(\max(2,h)-1\le h\) contour disks. Following a maximal string of left steps upwards to the first incoming right edge uniquely identifies any right-edge charge, and conversely for left edges. Hence there are at most \(2(n-1)\) contour disks. Central and beyond disks contribute at most \(n-1\) each. Together these bounds give at most \(142n\) disks. The argument also covers a right edge whose child has no left child.

## 3. Independent exact checks — COMPUTED

I wrote a separate C++17 implementation from the construction and the geometric definitions. It builds the two extents bottom up, then places points top down. For each vertex pair it tests the closed segment against candidate disks using integer bounding-box rejection and the following exact rule. For endpoints \(A,B\), centre \(C\), \(U=B-A\) and \(V=C-A\), use the nearer endpoint when the projection lies outside the segment. In the interior use

\[
\det(U,V)^2\le U\cdot U .
\]

The code uses signed 128-bit intermediates and asserts the coordinate range before testing. It checks centre distances squared \(>4\), vertex clearances squared \(>1\), edge crossings and third vertices on edges. It also independently locates the proof’s blocking centre for every non-edge and verifies membership and intersection. I corrected my checker’s initial omission of the optional appended child-row offset before the successful full run.

| Input | Trees | Unordered vertex pairs | Errors | Long-next-edge cases in §5(c) |
|---|---:|---:|---:|---:|
| Exhaustive \(1\le n\le15\) | 21,204 | 1,999,415 | 0 | 489 |
| Random \(16\le n\le160\), seed 925 | 500 | 2,417,378 | 0 | 752 |
| Paths, caterpillars and complete trees | 16 | 279,342 | 0 | 0 |

The exhaustive generator uses an empty subtree and all size splits \(i\le n-1-i\), with both orders of distinct equal-size shapes. This covers all rooted unordered binary shapes and all relevant tie choices. The exhaustive counts through 13 and 14 are 4,260 and 9,391. At 14 vertices I independently reproduced 5,131 shapes, maximum 169 disks and maximum width 3,523,120. At 15 vertices I obtained 11,813 shapes, maximum 182 disks and maximum width 3,531,240.

The random generator recursively splits the remaining size and orders the children by size. The special runs used paths on 20, 75, 150 and 256 vertices, caterpillars with 20, 75, 150 and 256 successive leaf attachments to a two-vertex path, and perfect trees of one through eight levels.

**Actual long-edge examples.** A 10-vertex tree gave \(k=4,d=900,e=3620,x_z=3400\) in local coordinates. Here \(s=425\), \(X=800\), \(q=448\), \(p=896\). An additional targeted search of random trees of sizes 16 through 145, using the same seed, found a centre hit on the 22,428th generated tree. I ran the full pair check on that 129-vertex tree. It had \(k=5,d=43280,e=201720,x_z=179880\), hence \(X=28672=p\). The full check passed. I realized the strict successor branch in the local sweep below. I did not verify a whole-tree example of that branch.

**Independent local sweep.** I used \(d=220,240,\ldots,2020\), \(e=20d\), \(k\in\{24,30,48\}\), and endpoint columns starting at \(2kP+1\) in increments of 5 below \(k(d+8)\). Of 458,134 configurations, 31 used the centre, 457,969 the predecessor and 134 the strict successor. All named disks hit. Always using \(p\) missed **128,267** times. For instance \(d=220,e=4400,z=(5300,60)\) hits \((332,4)\) and misses \((444,4)\). These local configurations test the inequalities independently of tree realizability.

**Whole-tree negative control.** Removing the beyond disks left a visible non-edge already on four vertices. On a four-vertex unary path the horizontal shifts from the root are \(220,4400,220\). The root and its grandchild are \((0,0)\) and \((4620,4)\). The first beyond disk intercepts their segment. With all beyond disks removed the segment misses every remaining disk. This also refutes sufficiency of the other three families together.

**Lines 107–114 — CORRECT as finite reports.** The frozen logs support the reported runs and controls. The exhaustive maxima agree with my program. I inspected the reported random and sweep logs and used independent samples and a different sweep for replication. The local sweep in line 113 should retain the word *local*. Its parameters need not correspond to actual subtrees.

The independent programs and output are `review.cpp` (the reviewer's program, not included), `check.log` (not included), `rare.cpp` (the reviewer's program, not included) and `sweep.py` (the reviewer's program, not included). The main check can be reproduced with `g++ -std=c++17 -O3 review.cpp -o review` followed by `./review`.

## 4. Which disks can be removed?

**Line 114 — CORRECT as written.** The line reports three separate deletion experiments. It does not prove any universal deletion rule. In my exhaustive, random and special runs, deleting any one of the central, row or contour families also produced zero visible non-edges. Deleting all three together failed already for the three-vertex path. With only beyond disks, the endpoint segment from \((0,0)\) to \((4620,4)\) misses both disks, at \((4408,1)\) and \((4628,3)\).

**Lines 74, 81, 85–91 — CORRECT use of the three families.** Rows handle small slopes and the long next edge. The central and contour disks give the successive columns in the incomparable-pair proof. A disk can be a correct witness even when another family also meets the same segment.

**PROVED simplification.** Delete every central disk, and on each edge place contour disks only for \(2\le j\le h\). In lines 85–89, reflect as before and replace the column sequence by

\[
c_i=
\begin{cases}
x_{v_b}+3,&j=1,\\
x_{v_b}+j+3,&j\ge2.
\end{cases}
\]

The first centre is the row disk of offset 3 on the right step. Each later centre exists because the right step followed by \(j-1\) left steps certifies \(h\ge j\). Within a run the offsets now increase as \(3,5,6,7,\ldots\). At a new run, the new base vertex lies in the previous right subtree and is beyond its owner’s earlier offsets by line 58. All selected columns still lie strictly between the endpoints. The same-row and sign-change arguments of line 91 apply verbatim. Deleting disks preserves separation and edge clearance, and Section 5 uses neither deleted type. This proves a three-family version with the same asymptotic bounds.

**GAP if the experiments are promoted to a stronger theorem.** Removing every row disk or every contour disk would require an alternative blocking argument. The finite tests alone do not supply one. The simplification above resolves the central family completely.

## 5. Prior-work audit

**Lines 9, 118, 122 — CORRECT for the source comparison. GAP for exhaustive citation coverage.** The search date was 26 December 2026 JST. I used the source title, `2611.36677`, `unit-disk obstacle`, `obstacle number`, `rooted binary tree`, `strictly upward`, `linear`, `integer grid` and `polynomial size`, with author and date restrictions. The source and its listings were the relevant web results. I found no accessible citing paper or subsequent paper of the four authors giving the requested bound. The citation services did not return a usable complete list. [Source record](https://arxiv.org/abs/2611.36677) · [Source v2](https://arxiv.org/pdf/2611.36677v2)

- **DataCite.** Live API calls failed at DNS resolution. I inspected the saved query results and separately searched available cached DOI metadata, including titles, creators, descriptions, subjects and related identifiers. The cache scan covered 144 response files, 1,318 distinct records and 373 records matching the requested name in the searched metadata. The saved title query `unit AND disk AND obstacle` returned the source alone. The description query adding `binary AND tree` returned seven records, with only the source relevant. Both `"He, Zixuan" AND obstacle` and `"He, Zixuan" AND (Liotta OR Kindermann OR Giacomo OR Haase)` returned zero in the saved search. The attempted broader fresh queries for the topic, the joint author terms and later works failed. [DataCite source record](https://commons.datacite.org/doi.org/10.48550/arxiv.2611.36677)
- **Citations and authors.** I searched by title and identifier, including work after the v2 date by Emilio Di Giacomo, Carolina Haase, Philipp Kindermann and Giuseppe Liotta. Direct citation lookups were inaccessible, and the saved Semantic Scholar and OpenAlex requests show rate limits. This leaves the forward-citation check incomplete. [arXiv record](https://arxiv.org/abs/2611.36677) · [Semantic Scholar](https://www.semanticscholar.org/paper/arXiv:2611.36677) · [OpenAlex](https://openalex.org/works/https://doi.org/10.48550/arxiv.2611.36677)
- **GitHub.** I checked accessible repository path lists for the identifier and obstacle-title variants, searched indexed pages, and searched the local Open Math Agents `upstream/main` snapshot in Markdown, JSON and Lean. The Kiwi and Open Math Swarm trees were complete in the inspected snapshots. The large TrureTuring, Open Math Agents and both formal-papers trees were truncated. The cached issue/PR records and issue searches yielded no matching solution. The search did not cover all file bodies or all historical comments. [TrureTuring](https://github.com/the-omega-institute/trureturing) · [Open Math Agents](https://github.com/lefttosolve2/open-math-agents) · [Kiwi Math Slopdrop](https://github.com/aadrianvv/kiwi-math-slopdrop) · [Open Math Swarm](https://github.com/AccelerateHumanity/open-math-swarm) · [Unsolved Science issues](https://github.com/Okidoki9903/unsolved-science/issues) · [Formal Papers 2025](https://github.com/google-deepmind/formal-papers-2025) · [Formal Papers 2026](https://github.com/google-deepmind/formal-papers-2026)

**Final judgment.** The proof of the stated theorem is complete. The source already supplies the unrestricted linear bound, and its own general polynomial-grid construction incurs a logarithmic factor on combs. The report’s placement, clearance, blocking and size arguments establish the requested combination of properties. The unresolved literature coverage affects attribution, not the mathematical verdict. No novelty claim is made.
