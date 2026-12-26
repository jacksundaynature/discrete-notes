# Referee report on 167, frozen v1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a first draft of [AMR-2026-167](../papers/hitting-set-bounded-piercing-ptas/paper.md), which it calls v1; the line numbers refer to it. Its suggestion that the coefficient 5hs could be kept is withdrawn in [ANS-1004](ANS-1004-codex-confirm-hittingset-167.md), which is about the repairs. The programs of the reviewer are not included. In this copy every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `f42bfa276c6cee5ae08f0b4ebe4bd26967db3dc6237764e9a1db799cd52b4728`.

**I withdraw the claim that piercing is symmetric for arbitrary closed Jordan domains.** Line 13 is **WRONG** under the stated hypotheses. The cited source makes the same error. **The PTAS conclusions (A) and (C) survive.** Define a piercing pair by disconnection in **either** direction. A short parity argument below even allows the graph to count only pairs disconnected in **both** directions. For the source’s bound of \(r\) piercers per region, use \(A=r\), \(\eta=1\) in the absence of symmetry.

**Remark 5.1 has a repairable GAP in the incidence-list model.** The colouring proves the cost bound, but the input need not reveal the piercing graph. Applying the weighted approximation theorem once to the entire incidence matrix fixes this.

Line numbers refer to `frozen-v1/paper.md`. **PROVED** below includes deductions from the cited theorems under their stated hypotheses. **COMPUTED** results appear separately at the end.

## 1. Setting and scope

**WRONG — line 13, “this relation is symmetric (source, Lemma 3).”** Take
\[
\alpha=[0,4]\times[0,4],\qquad
\beta=[0,5]\times[1,3].
\]
Then \(\alpha\setminus\beta\) has two components, above and below the strip, whereas \(\beta\setminus\alpha=(4,5]\times[1,3]\) is connected. Both differences are nonempty. Even shared boundary arcs can be avoided by taking \(\beta\) to be the closed triangle with vertices \((0,2),(5,1),(5,3)\). The tip touches the left side of \(\alpha\), the triangle separates the upper and lower portions of \(\alpha\), and its portion to the right of \(\alpha\) is connected.

The source allows arbitrary boundary intersections. Its Lemma 3 starts by counting \(2h\) intersections and \(h\) interior crosscuts. This omits contacts, shared arcs and infinite intersections. The restriction on candidate points does not exclude these examples. [Source, §2, Definition 2 and Lemma 3](https://arxiv.org/pdf/2609.30829#page=4)

**CORRECT with the following clarification — lines 19–29, (1) and the bounded-degree specialization.** Define \(\{\alpha,\beta\}\) to be an edge if at least one of the two differences is disconnected. Then \(A=r/2\) works for maximum **undirected** degree \(r\). If \(r\) counts the regions piercing each fixed region as in the source’s Definition 4, each \(m\)-member subfamily has at most \(rm\) directed incidences and hence at most \(rm\) such unordered pairs. This gives the stated radius with \(A=r\). It also covers the conference question with bounded fragmentation and piercing number. The proof below explains why even the smaller graph counting only mutually disconnected differences suffices. [Source, §§1–2 and 8](https://arxiv.org/pdf/2609.30829) · [ICALP version, Definitions 2.2–2.5 and conclusion](https://doi.org/10.4230/LIPIcs.ICALP.2026.21)

**GAP — lines 17, 27, 92, “starts from a feasible solution.”** For Set Cover, each region meeting \(P\) does not imply that every point is covered. One disk with one point inside and another outside suffices. Add the source’s assumption \(P\subseteq\bigcup\Gamma\), or detect an empty point constraint and report infeasibility. All objects give an initial cover in either feasible covering problem, and the empty family starts packing. [Source, §3](https://arxiv.org/pdf/2609.30829#page=5)

## 2. Drawing and crossing count

**GAP — line 56, “Close \(\sigma\) by an arc in the interior of \(\alpha\setminus\gamma\).”** As a standalone assertion, the endpoints may be on \(\partial\alpha\), and crossing counts need general position. In both applications the endpoints are interior and the drawings can be chosen polygonal and generic. Here is a proof covering those applications and repairing line 13’s use in the drawing.

Suppose the endpoints of each arc are outside the opposite closed domain. It suffices that **one** difference, say \(\alpha\setminus\gamma\), is connected. This difference is relatively open in a closed topological disk, hence locally path connected and therefore path connected. A path joining the ends of \(\sigma\) in it has compact image disjoint from \(\gamma\). In closed-disk coordinates shrink the path slightly toward the centre, joining its moved ends back to the original interior ends by short radial segments. Uniform continuity and positive clearance from \(\gamma\) keep this path in \(\mathrm{int}\alpha\setminus\gamma\). Choose a polygonal return path there in general position.

The resulting closed walk lies in \(\mathrm{int}\alpha\), so it contracts there. Both ends of \(\tau\) are outside \(\alpha\), hence the walk has winding number zero about each. Its crossing number with \(\tau\) modulo two equals the difference of those winding numbers modulo two. The return path misses \(\tau\), proving the required evenness. Interchange the domains if the other difference is connected. Thus an uncharged odd crossing forces **both** differences to be disconnected. The source’s two-closure proof also works when both differences are connected, with the interior-path justification just given. [Source, Lemma 12](https://arxiv.org/pdf/2609.30829#page=7)

**CORRECT — lines 52, 54, 58, point vertices.** Choose simple polygonal arcs in the open Jordan disks, avoiding all other vertices, and perturb into general position inside those disks. Distinct witnesses inject the piercing charges into the unordered pairs of a family of \(m\le3s/2\) regions. Each endpoint-containment charge is specified by a witness edge, a vertex in its trace and an incident edge. This gives at most \(3hm\le 9hs/2\). Containment of one witness in another is already covered. No smoothing is required.

**CORRECT — lines 39, 54, 60, region vertices and smoothing.** Finiteness and boundary avoidance give each witness a neighbourhood of constant membership. Choose distinct anchors there avoiding all witnesses, and place isolated vertices off the drawing. Draw the arms generically inside the corresponding open domains, avoiding other anchors and witnesses, with disjoint local branches at a joint. Distinct point witnesses prevent different edges from sharing a joint. An odd independent pair has an odd arm pair before smoothing. The three upper bounds are
\[
3hm,\qquad 9sh,\qquad 9As^{2-\eta}.
\]
For the second bound, choose the anchor region, one of at most \(h\) vertex regions containing its anchor, then one incident edge at each. For the third, each piercing pair supports at most nine edge pairs. The coefficient \(5\) in Lemma 1 covers \(3hm\) and the separate \(9As^{2-\eta}\) term covers piercing. **There is a further coefficient issue here:** the displayed bound at line 54 omits the \(9sh\) anchor term if one merely adds the three estimates at line 60.

**GAP — lines 54 and 60, explicit coefficient \(5hs\).** This is repairable even with the printed coefficient. Every anchor containment is itself a witness containment for the special incident edge used to place that anchor, but the charged edge may be a different incident edge. To count correctly, use the following simpler repair. In the region case count **only witness containment and piercing** by placing the graph vertex at an arbitrary interior anchor and routing the arms as before, then retaining the actual anchor charge as in line 60. This gives \(3hm+9sh\le13.5hs\). Replace \(5hs\) in line 54 by \(14hs\). All subsequent estimates use only \(O_A(s^{2-\eta}+hs)\).

There is also a way to retain the printed \(5hs\) **without changing the drawing**. For each vertex \(\gamma\), let \(e_\gamma\) be its special incident edge. Anchor charges involving \(\gamma\) and an edge incident to \(\alpha\ni p_{e_\gamma}\) can already be charged as witness containment when the edge at \(\gamma\) is \(e_\gamma\). This observation alone still leaves up to two other edges at \(\gamma\). I do **not** obtain \(5hs\) from the printed counts. I recommend the \(14hs\) correction.

**CORRECT — lines 39, 60, application of (T4).** In a small disk meeting only the two branches of a self-crossing, connect the prefix to the reversed middle subarc and then to the suffix. Every exterior piece is used once. The operation removes one self-crossing and leaves every crossing with another edge intact. Iteration terminates. The arms need their region memberships only before smoothing. Adjacent pairs contribute at most \(3s\). [Source, Lemma 11](https://arxiv.org/pdf/2609.30829#page=7)

## 3. Treewidth, VC dimension and splitting

**CORRECT — lines 33, 68, (T1).** Pach–Tóth Lemma 3 gives
\[
\mathrm{odd\!-\!cr}(G)\ge
\Omega\!\left(\frac{b(G)^2}{\log^2 n}\right)-O\!\left(\sum_v d(v)^2\right)
\]
for every graph, with each cut side of size at least \(n/3\). The minimum counts all oddly crossing edge pairs. Drawings may have repeated proper crossings. The report supplies Jordan arcs and accounts for adjacent pairs. Use the cut for \(u\ge2\) and make \(u\le1\) a base case, since a singleton has no such cut. [Pach–Tóth, pp. 135–136, Lemma 3](https://math.nyu.edu/~pach/publications/disjointreprint.pdf#page=3)

**CORRECT — lines 35, 70, (T2).** Chekuri–Chuzhoy Theorem 1.1 gives, with high probability for a graph of treewidth at least \(k\), a topological minor of treewidth \(\Omega(k/\mathrm{polylog}k)\), maximum degree three and \(O(k^4)\) vertices. Existence suffices. The actual subgraph is a subdivision, possibly much larger than the minor, with at most \(s\) vertices in this application. It inherits witnesses on its actual edges and contains the sparsifier as a minor. No bound on the subdivision length is needed. Small \(k\) is absorbed into the constant. [Chekuri–Chuzhoy, Theorem 1.1 and footnote 1](https://arxiv.org/pdf/1410.1016#page=2)

**CORRECT — lines 62–70, Lemma 2 for all \(h\ge2\).** On every subcubic subgraph of order \(u\), \(\sum d^2\le9u\). The cut bound follows from the asymptotic conclusion of Lemma 1. Removing one endpoint per cut edge leaves two separated sides. Attach their decompositions to a separator bag and include the separator in all descendant bags. At depth \(j\), both power terms decrease by at least the factor \((2/3)^{j/2}\) relative to the root bound. The logarithm is bounded by its root value. Applying (T2) costs an additional absolute polylogarithmic factor. Nothing requires \(h\) to decrease with the subgraph order.

**CORRECT — lines 74–76, Lemma 3.** A shattered \(s\)-set witnesses \(K_s\) at depth two in either orientation. The displayed \(\sqrt2\) follows by enlarging \(C_2\), since \(\sqrt{2s}\le\sqrt2\,s^{1-\eta/2}\). For fixed \(\eta>0\), \(\log^c(2+s)/s^{\eta/2}\to0\). Restrictions cannot increase VC dimension.

**CORRECT — lines 37, 78–80, Lemma 4.** Take \(d\ge1\), handle \(s=0\) directly and take the empty net when \(h\ge s\). Otherwise use the uniform measure and threshold \(h/s\). The net costs \(O(d\,s^{2\eta/3}\log(2+s))\). Each small mixed constraint selected just one pair, so different retained pairs have distinct witnesses. The depth term is \(O(s^{1-\eta/3})\), and \(2\eta/3\le1-\eta/3\). The slack \(\eta/12\) absorbs the logarithms. A centroid bag of a tree decomposition, weighting each vertex at one bag containing it, gives the claimed half-balanced separator. If fewer than \(s/3\) vertices remain after deletion, place them all on one side. For a large mixed constraint, its net vertex and any opposite-colour vertex suffice. [Source, §4.3, net statement and Theorem 13](https://arxiv.org/pdf/2609.30829#page=9)

## 4. Division, exchange and Theorem 1

**CORRECT — lines 82–90, Lemma 5.** Follow a mixed constraint to a child in which it remains mixed. The selected pair can change at each split. The child sizes sum to \(s+|X|\), so the excess telescopes. With \(p=\eta/4\) and \(K=C_4/(1-(3/4)^p)\), the occurrence charging gives
\[
E\le Kb^{-p}(|W|+E).
\]
A leaf occurrence has one ancestor bag per level and at most one occurrence of its vertex in that bag. Taking \(Kb^{-p}\le1/2\) gives \(C_5=2K\). Leaf bags must be counted with multiplicity.

**CORRECT — lines 92–96, both exchanges.** In covering, a lost constraint has every remaining red object unique to the exchanged leaf. Its certified pair forces insertion of a blue object there. In packing, each conflict has exactly one object of each colour by individual feasibility. Every conflict with a unique inserted red object therefore has its blue object in the deletion set. Common objects are safe in both arguments. A vertex occurring \(\mu\ge2\) times costs one lost unique object at most and adds \(\mu-1\) excess occurrences. With \(\delta=C_5b^{-\eta/4}\), both counts give
\[
(1-2\delta)|R'|\le(1+2\delta)|B'|.
\]
For \(\delta\le\varepsilon/6\), the quotient is at most \(1+\varepsilon\), and its reciprocal is at least \(1-\varepsilon\). Both exchange sides have size at most \(b\), as required by the source’s local-search convention. [Source, §5](https://arxiv.org/pdf/2609.30829#page=12)

**CORRECT after the stated repairs — lines 9, 19–29, 92–96, (A) and (C).** Choose \(C\ge\max\{b_0,(6C_5)^{4/\eta}\}\). Strict cardinality improvements bound the iteration count, and enumerating both sides costs \(N^{O(b)}\) with incidence-list feasibility checks. The structural argument is existential. The symmetry correction and the larger drawing constant preserve the exponents. At line 9 specify \(1-\varepsilon\) for packing to remove ambiguity. At line 29 the source proves the bounded-degree region results with an additional \(\log^3(2+(r+1)/\varepsilon)\) in its sufficient radius. The approximation guarantees coincide, but the quoted source theorems alone do not give the report’s radius. [Source, Theorems 3.1–3.2](https://arxiv.org/pdf/2609.30829#page=5)

## 5. Weighted Hitting Set

**CORRECT — lines 41, 106, non-piercing case.** Every two-point trace has a distinct witness, and independent edges cross evenly by the point argument. Strong Hanani–Tutte applies without conditions on adjacent pairs. Thus every restriction has at most \(3s\) two-point traces and shattering five points is impossible. [Pelsmajer, Schaefer and Štefankovič, Theorems 1.2 and 3.1](https://www.cs.rochester.edu/~stefanko/Publications-new/J15.pdf)

The source’s Lemma 17 and sampling proof apply to this orientation because their hypotheses are hereditary linear two-element complexity and bounded VC dimension. On \(s\) candidate points assign distinct signatures of size at most four to distinct nonempty region traces. Sample with probability \(1/(k+1)\). Each trace of size at most \(k\) survives as its signature with probability at least \(e^{-1}(k+1)^{-4}\). At most one surviving signature is empty, and the other survivors number \(O(|Y|)\) on the sample \(Y\). This gives \(O(1+s(k+1)^3)\) distinct shallow rows. Points are the columns and regions the rows, exactly the orientation required by the weighted covering theorem. Its Theorem 1.1 states a randomized guarantee, and §3 explicitly gives derandomization. [Source, §6](https://arxiv.org/pdf/2609.30829#page=13) · [Chan et al., Theorem 1.1 and §3](https://tmc.web.engr.illinois.edu/apxhard.pdf) 

**CORRECT — line 106, union cost. GAP — line 106, “colour \(\Pi(\Gamma)\) properly with \(r+1\) colours” as an algorithm on incidences.** With the undirected degree bound, greedy colouring exists and nonnegativity gives the claimed union bound. The incidence list need not specify the graph. For example, two disjoint small rectangles and two crossing long rectangles can realize the same two singleton traces on two candidate points, one in each exclusive part.

**PROVED repair.** Use the colouring only to count traces. On every restriction the whole family has at most the sum of the colour-class counts, hence \(O((r+1)s(k+1)^3)\) shallow rows for \(s,k\ge1\). Run the deterministic weighted covering algorithm on the full incidence matrix. This gives a polynomial constant-factor approximation for fixed \(r\) without computing any geometric relation. Under the directed degree convention every induced graph has at most \(r s\) edges, so \(2r+1\) colours suffice by degeneracy. Zero-weight points can all be included first. The applicable sampling reference is [Chan, Grant, Könemann and Sharpe, *Weighted Capacitated, Priority, and Geometric Set Cover via Improved Quasi-Uniform Sampling*](https://tmc.web.engr.illinois.edu/cover_soda.pdf).

## 6. What follows directly from the source

**CORRECT with qualifications — lines 15, 29, 56–60, 72, 90–94, 106.** The two questions are present in the [arXiv conclusion](https://arxiv.org/pdf/2609.30829#page=15) and the [ICALP conclusion](https://doi.org/10.4230/LIPIcs.ICALP.2026.21). The region arms, smoothing, net split, adaptive recursion, mixed-pair descent and exchanges closely follow source Lemmas 11–12, Theorems 13 and 15, Lemma 14 and §5. The weighted argument after two-point sparsity follows the source’s §6 machinery with the incidence orientation exchanged.

The source’s region-vertex separator does not directly give the point-vertex separator. Its density argument concerns traces on **regions**. The point drawing, passage to a witnessed subcubic subdivision and hereditary density estimate supply the needed additional steps. For \(r=0\), the planar-support implication at line 29 is immediate under the support theorem’s hypotheses. The cited conference proof assumes general position, including finite proper boundary crossings. For the full Jordan-domain setting the repaired argument above already handles \(r=0\). [Raman and Ray, §1 and Theorem 1](https://drops.dagstuhl.de/storage/00lipics/lipics-vol112-esa2018/LIPIcs.ESA.2018.69/LIPIcs.ESA.2018.69.pdf#page=3)

**CORRECT — line 100, grid example.** A missing column and a missing row leave their crossing uncovered. Improving all rows requires inserting all \(a\) columns and deleting at least \(a+1\) rows. For packing start with all columns and reverse the roles. This obstructs the two region-selection problems. The cited rectangle Set Cover hardness is supported by [Chan and Grant, Theorem 1.1](https://tmc.web.engr.illinois.edu/apxhard.pdf).

## 7. COMPUTED

**CORRECT — lines 114–122.** All four entries in the frozen checksum manifest matched. I reran the three supplied modes with seed 1 and 20,000 families per mode. Each produced 73,353 independent pairs and 9,075 crossings. Failures were 0 with both charges, 26 with the piercing charge dropped and 7,817 with the endpoint charge dropped.

Independently, I enumerated all 100 axis-parallel rectangles obtained by taking nonempty consecutive intervals on each axis of the \(4\times4\) integer grid and expanding each side outward by a quarter unit. For every unordered pair of distinct rectangles I tested all pairs of contained grid segments for proper crossing, using four-neighbour components of the cell differences to detect disconnection. Among 31,694 crossings, 26,296 had endpoint containment alone, 100 had piercing alone, 5,298 had both and zero had neither. I also enumerated all 37,448 subsets of the grid-example rectangles for \(1\le a\le5,\ b=2a\). The cover and packing characterizations held throughout.

These computations cover finite rectangle instances. The Jordan-domain parity proof and the approximation bounds are mathematical deductions.
