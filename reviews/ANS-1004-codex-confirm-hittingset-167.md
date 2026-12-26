# Confirmation review of report 167, frozen v2

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a second draft of [AMR-2026-167](../papers/hitting-set-bounded-piercing-ptas/paper.md), which it calls v2; the published text is version 1, and the line numbers refer to the draft. The remark it marks as wrong was corrected afterwards; this was not reviewed again. The programs of the reviewer are not included. In this copy every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `22a95d046668e581a71e35c35970b9e4612733d5cb0c5ef317179aa8755af9ca`.

**I withdraw ANS-988’s suggestion that the printed \(5hs\) bound could be retained.** I did not establish that coefficient. The revised \(14hs\) bound is **CORRECT**. I also correct a slip in ANS-988’s §2 prose: the region count includes anchor containment as a separate charge.

**All requested mathematical repairs are CORRECT.** One new parenthetical claim on line 13 is **WRONG**. The asymmetric example can have a single *tangency* together with two proper crossings. It cannot have just one boundary intersection. This error does not affect the definition, Lemma 1, Theorem 1 or Remark 5.1.

Line numbers refer to `frozen-v2/paper.md`. The review covers the changes from v1.

## PROVED

### 1. Piercing pairs and degree bounds — lines 13, 19–25, 106

**CORRECT — line 13, rectangle counterexample and definition by either direction.** Removing \([0,5]\times[1,3]\) from \([0,4]^2\) leaves the two horizontal pieces below and above the strip. The reverse difference is the connected rectangle \((4,5]\times[1,3]\). The source allows unrestricted boundary intersections, so this refutes its symmetry lemma. Taking the union of the two directed relations gives a well-defined undirected graph. [Banik, Raman and Ray, §2, Definitions 2 and 4 and Lemma 3](https://arxiv.org/pdf/2609.30829#page=4)

**WRONG — line 13, “the boundaries can also be made to meet in a single point.”** Suppose \(\partial\alpha\cap\partial\beta=\{p\}\). The connected set \(\partial\alpha\setminus\{p\}\) lies entirely inside or entirely outside \(\beta\). In the first case \(\partial\alpha\subseteq\beta\), hence \(\alpha\subseteq\beta\), since every point outside the closed Jordan disk \(\beta\) can escape to infinity without meeting \(\partial\alpha\). In the second case every \(x\in\alpha\setminus\beta\) can follow a path in the exterior of \(\beta\) toward infinity up to its first meeting with \(\partial\alpha\). Thus every such \(x\) connects in the difference to the same connected punctured boundary. Interchanging the domains proves that neither difference is disconnected.

Replace the parenthesis by “the shared boundary segment can also be replaced by one tangency and two proper crossings.” For the same square take the closed triangle with vertices \((0,2),(5,1),(5,3)\). The tip touches at \((0,2)\), and the other intersections are \((4,6/5)\) and \((4,14/5)\). The triangle contains the full horizontal segment across the square at height \(2\), and its part with \(x>4\) is convex.

**CORRECT — lines 22–25 and 106, \(A=r,\eta=1\) and \(A=r/2\).** For an \(m\)-member subfamily, sum over each member the number of other members piercing it. Each unordered edge contributes once or twice, and the sum is at most \(rm\). Under the separate maximum undirected degree hypothesis, the degree sum is at most \(rm\) and counts every edge twice. The first bound also gives average degree at most \(2r\) in every induced subgraph, hence \(2r\)-degeneracy and a proper colouring with at most \(2r+1\) colours.

### 2. One-sided parity and the drawing — lines 13, 39, 52–60

**CORRECT — line 56, connectivity and pushing the closing path inside.** The relatively open subset \(\alpha\setminus\gamma\) of a closed topological disk is locally path connected. If connected, it contains a path between the prescribed ends. Its compact image has positive distance from the closed set \(\gamma\). For a disk homeomorphism \(F:\overline{\mathbb D}\to\alpha\), the maps \(F((1-t)F^{-1}(\cdot))\) converge uniformly to the identity as \(t\downarrow0\). Thus a sufficiently small positive \(t\) moves the path into the interior while avoiding \(\gamma\). Small Euclidean balls about the original ends lie in \(\mathrm{int}\alpha\setminus\gamma\), so straight segments there reattach the ends.

**CORRECT — lines 56, 58 and 60, general position and parity.** A finite chain of balls in the open difference gives a polygonal closing path. Perturb its internal vertices within that open set to ensure general position. Traverse \(\sigma\) and then the closing path in reverse. This closed walk contracts in \(\mathrm{int}\alpha\), so its winding numbers at the two ends of \(\tau\) vanish. Each transverse crossing changes the winding number along \(\tau\) by \(1\) modulo \(2\). The closing path misses \(\tau\), proving even parity for \(\sigma,\tau\). Exchanging the roles proves the other direction. The argument requires no regularity of the region boundaries beyond the Jordan disk hypothesis.

In the applications, finite boundary avoidance gives room for distinct anchors with the required memberships. Polygonal paths in the open interiors can avoid the finitely many other prescribed vertices and witness points and be perturbed into general position. Isolated vertices can be placed off the drawing. The parity argument precedes smoothing, so the smoothed edges need only preserve pairwise parity.

**CORRECT — line 13, smaller graph.** After excluding cross-containment of endpoints, odd crossing forces *both* differences to be disconnected. Thus in lines 58 and 60 one may charge only mutually piercing pairs if (1) is imposed on that smaller graph. The endpoint charges still apply.

### 3. Lemma 1 coefficients — lines 54, 58 and 60

**CORRECT — point vertices, line 58.** Write \(m=|E(J)|\le3s/2\). Distinct witnesses give at most
\[
A m^{2-\eta}\le (3/2)^{2-\eta}As^{2-\eta}
\le \tfrac94 As^{2-\eta}
\]
piercing charges. For an endpoint charge choose the witness edge, a contained vertex and an incident edge at that vertex. This gives at most \(3hm\le4.5hs\). Either direction of containment is covered by choosing the witness edge first.

**CORRECT — region vertices, line 60.** An odd independent pair has an odd pair of arms. The four arm ends are anchors or witnesses. Cross-containment and piercing give the following upper bounds, allowing repeated charges.

| Charge | Count |
|---|---:|
| Witness in an endpoint region of the other edge | \(3hm\le4.5hs\) |
| Anchor in an endpoint region of the other edge | \(s\cdot h\cdot3\cdot3=9hs\) |
| Piercing pair of endpoint regions | \(3\cdot3\,e(\Pi(V(J)))\le9As^{2-\eta}\) |

For the second row the anchor inherits the memberships of its selected witness on \(V(J)\). Each of the two regions then offers at most three incident edges. The sum is at most \(9As^{2-\eta}+13.5hs\), which proves the stated \(9As^{2-\eta}+14hs\). Smoothing preserves the count, and adjacent pairs add at most \(3s\). These estimates give the claimed \(C_1(A)\) and leave the later exponents unchanged.

### 4. Feasibility, starting solutions and small cases — lines 9, 17, 27, 29, 68, 92 and 110

**CORRECT — lines 9, 17, 27 and 92.** The assumption that every region contains a candidate makes \(P\) a feasible hitting set. The added condition \(P\subseteq\bigcup\Gamma\) makes \(\Gamma\) a feasible Set Cover. An uncovered point certifies infeasibility directly from the incidences. The empty family is feasible for packing. The covering exchange therefore starts with both a feasible local solution and an optimum in either orientation. [Source, §3](https://arxiv.org/pdf/2609.30829#page=5)

**CORRECT — line 29.** The source states the same two approximation ratios with sufficient radius of order \(((r+1)/\varepsilon)^4\log^3(2+(r+1)/\varepsilon)\). The revised comparison accurately distinguishes the guarantees and the radii. [Source, Theorems 3.1–3.2](https://arxiv.org/pdf/2609.30829#page=5)

**CORRECT — line 68.** Stop the recursion at \(u\le1\), using an empty or singleton bag. For \(u\ge2\), both sides of the balanced cut have size at least \(u/3\), hence at most \(2u/3\). A singleton bag adds zero to the width before ancestor separators are included.

**CORRECT — line 110, list of repairs and unchanged radius.** The coefficient change affects the multiplicative constant in the separator estimate. The specialization \(A=r,\eta=1\) gives \(O_r(\varepsilon^{-4})\). For clarity, replace “No step of the argument was found to fail in version 1” with “The conclusions of version 1 survive the corrections below.” The former sentence is difficult to reconcile with the false symmetry assertion and the unsupported coefficient recorded on the same line.

### 5. Weighted Hitting Set — lines 9, 106 and 110

**CORRECT — colouring for analysis only.** The degeneracy argument above supplies the colouring. In each class, on every \(s\)-point restriction, choose one witness per distinct two-point trace. Distinct edges have distinct witnesses. Independent edges have no cross-contained endpoint and cross evenly by line 56. Strong Hanani–Tutte gives planarity, hence at most \(3s\) edges. Shattering five points would give \(K_5\), so the VC-dimension is at most four. This point drawing uses the parity argument alone and needs no degree bound.

**CORRECT — shallow traces and one application of the weighted theorem.** Within a class, use injective signatures of size at most four and the hereditary linear bound on nonempty traces of size at most four. Sample the \(s\) points independently with probability \(1/(k+1)\). A trace of size at most \(k\) survives as its assigned signature with probability at least \(e^{-1}(k+1)^{-4}\). Excluding the possible empty signature and empty trace costs at most two exceptions. The expected number of other survivors is \(O(s/(k+1))\), giving \(O(1+s(k+1)^3)\) traces per class. This is the abstract hypergraph argument in the source. [Source, §6, Lemma 17 and proof of Theorem 3.3](https://arxiv.org/pdf/2609.30829#page=13)

Sum the class bounds on the same column restriction. For \(1\le k\le s\) this gives \(O((r+1)sk^3)\) distinct shallow rows, with regions as rows and selectable points as columns. Thus Chan–Grant–Könemann–Sharpe applies with \(c=3\) and \(\phi(s)=C(r+1)\) for a sufficiently large absolute \(C\). Their §3 supplies the deterministic version. Include zero-weight points and discard the rows they cover. The remaining matrix inherits the bound, and a single run on it suffices. The algorithm needs the incidences and weights alone. [Chan, Grant, Könemann and Sharpe, Definition 1.1, Theorem 1.1 and §3](https://tmc.web.engr.illinois.edu/cover_soda.pdf)

## COMPUTED

**CORRECT — frozen files and lines 114–122.** All four entries in `SHA256SUMS` passed. The manifest SHA-256 begins `7c1d8b68` and the paper SHA-256 begins `10ab2e41`. I reran all three modes with 20,000 families each and seed 1.

| Mode | Independent pairs | Proper crossings | Failures |
|---|---:|---:|---:|
| Full | 73,353 | 9,075 | 0 |
| Piercing charge omitted | 73,353 | 9,075 | 26 |
| Endpoint charge omitted | 73,353 | 9,075 | 7,817 |

I independently enumerated all 100 quarter-expanded consecutive-interval rectangles on the \(4\times4\) integer grid. For each unordered pair of distinct rectangles I tested all contained segment pairs for proper crossing by strict orientation signs. I classified the differences both by four-neighbour connectivity of the remaining grid cells and by interval comparisons.

| Disconnected differences | Without endpoint containment | With endpoint containment |
|---|---:|---:|
| Neither | 0 | 26,296 |
| Exactly one | 0 | 5,088 |
| Both | 100 | 210 |

The total was **31,694** crossings. All 5,088 one-direction cases had an endpoint charge. Requiring both differences to be disconnected left zero uncharged crossings in this enumeration. The shared side coordinates possible in this grid explain why one-direction cases occur here. The random test on line 114 uses distinct side coordinates on each axis, where a separating band extends strictly beyond both opposite sides and the reverse difference also disconnects.

The finite checks support the rectangle statements. The Jordan-domain and approximation conclusions follow from the proofs above.
