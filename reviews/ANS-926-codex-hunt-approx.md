# A PTAS and a weighted constant-factor approximation for geometric Hitting Set

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is the answer to the task of choosing an open question and settling it. It is the source of the argument in [AMR-2026-167](../papers/hitting-set-bounded-piercing-ptas/paper.md), not a review of it. Some of its steps were corrected after the review [ANS-988](ANS-988-codex-review-hittingset-167.md). The programs it mentions are not included. In this copy every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `9d8ac5856bfa95d8cbf9b9f77fb2cd2f2c7da6432840e700b3ec5638dbfb78cb`.

**Source and question.** Banik, Raman and Ray, [arXiv:2609.30829v1, §8, p. 15](https://arxiv.org/pdf/2609.30829#page=15), first open direction, unnumbered.  
**PROVED.** For every fixed piercing degree \(r\), discrete Hitting Set has a deterministic unweighted PTAS and a deterministic polynomial-time \(C_r\)-approximation with point weights.  
**PROVED.** The unweighted PTAS also works if every \(m\)-region subfamily has at most \(A m^{2-\eta}\) piercing pairs, for fixed \(A<\infty\) and \(0<\eta\le1\). This relaxation also works for Set Cover and Discrete Independent Set.  
**COMPUTED.** Exact finite checks covered the crossing charges, recursive exchanges, shallow-trace signatures and grid controls. The proof uses no computational certificates.  
**Length and dependencies.** The unweighted argument takes four lemmas and an exchange count. It uses Pach–Tóth odd-crossing bisection, Chekuri–Chuzhoy degree-three treewidth sparsification and the VC \(\epsilon\)-net theorem. The weighted argument adds strong Hanani–Tutte and Chan et al. quasi-uniform sampling.  
**Prior-work limitation.** DataCite was inaccessible and GitHub code search was rate-limited. The searches below do not establish priority. I claim no novelty.

## 1. The question and the answer

The concluding sentence of [§8](https://arxiv.org/html/2609.30829v1#S8) reads

> In particular, it would be interesting to obtain comparable guarantees for Hitting Set and to understand how far the bounded-piercing hypothesis can be relaxed for axis-parallel rectangles and other classical geometric families.

The [conference version, conclusion](https://drops.dagstuhl.de/storage/00lipics/lipics-vol374-icalp2026/html/LIPIcs.ICALP.2026.21/LIPIcs.ICALP.2026.21.html) explicitly asks for a Hitting Set PTAS. The arXiv version corrects the conference proof and gives both unweighted and weighted guarantees for Set Cover. I address both corresponding Hitting Set guarantees.

Let \(P\) be a finite set of candidate points in the plane and \(\Gamma\) a finite family of closed Jordan regions. As in §2 of the paper, no candidate is on a boundary. Assume each region contains a candidate, or report infeasibility. A hitting set is \(H\subseteq P\) with \(H\cap R\ne\varnothing\) for all \(R\in\Gamma\). Minimize \(|H|\), or \(\sum_{p\in H}w_p\) for nonnegative integer weights. The input needed by the algorithms is the incidence list.

Call two regions a **piercing pair** if either ordered difference is disconnected. Under the source's symmetry convention this is its piercing graph. Using either direction in the definition also suffices for the proof. The hypothesis used for the unweighted result is

\[
\tag{1}
 e(\Pi(\mathcal A))\le A|\mathcal A|^{2-\eta}
 \qquad\text{for every }\mathcal A\subseteq\Gamma .
\]

Bounded maximum degree \(r\) implies (1) with \(\eta=1\) and \(A=r/2\). No assumption on the number of boundary intersections per piercing pair is needed.

**PROVED.** For \(0<\epsilon\le1\), exhaustive local improvement of radius \(b=O_{A,\eta}(\epsilon^{-4/\eta})\) gives a \((1+\epsilon)\)-approximation for Hitting Set and Set Cover, and a \((1-\epsilon)\)-approximation for Discrete Independent Set. The hidden constants include the constants of the graph theorems below. For bounded piercing degree, weighted Hitting Set admits a \(C_r\)-approximation.

A distinction matters for the proof. In Hitting Set, many regions may contain the same chosen point even when the piercing degree is zero. Drawing a graph on points and summing the numbers of regions containing each point therefore gives no useful degree bound. I use a sparse subgraph that retains large treewidth if large treewidth is present. Its edges have distinct witness regions, and the count charges **points in each witness**.

## 2. Candidate register and filters

The arXiv submission histories available to me listed v1 as the latest version for all five papers. I checked the exclusion ranges and the public README before selecting these sources. The numbering below is for this report. Two sentences each contain two distinct research directions.

### C1. Faster bounded-VC Maximum Coverage

[arXiv:2608.03801v1, §13, Question 1, printed p. 128](https://arxiv.org/html/2608.03801v1#S13)

> Can the running time of the EPAS for Maximum Coverage on bounded-VC-dimension instances be improved further?

Given an explicitly listed finite set system of VC-dimension \(d\), maximize the cardinality of the union of at most \(k\) sets. For every \(\epsilon\in(0,1)\) the target is a deterministic \((1-\epsilon)\)-approximation improving Theorem 9.3's \(2^{\widetilde O(kd/\epsilon)}N^{O(1)}\) dependence. The reduction to coverage in the paper would use such an improvement. Replacing the original subset guesses by realized traces is already Theorem 9.3. **Retained and attacked.** I tried eliminating the repeated guesses by committing to a largest first set and optimizing the completion. The exact control in §6 shows why this loses a fixed fraction even with favorable ties. I did not find a way to compress the adaptive phases.

### C2. Lossy kernel for Partial Set Cover

[Same paper, §13, Question 2](https://arxiv.org/html/2608.03801v1#S13)

> Does Partial Set Cover admit a lossy kernel on instances of bounded semi-ladder index, or even on those in which every element has frequency at most 3?

Minimize the number of sets covering at least the specified target number of elements, parameterized by solution budget \(k\). In the incidence graph a semi-ladder of order \(d\) has rows \(r_i\) and columns \(b_j\) with \(r_i b_i\) absent and \(r_i b_j\) present for \(i>j\). The index is the maximum such order. Frequency is the number of sets containing an element. The substantive reading is a polynomial-size approximate kernel for each fixed loss \(1+\epsilon\), with polynomial-time lifting preserving an input approximation factor up to that loss. Kernelization researchers need the target met exactly. **Dropped under (b) for the unrestricted-size reading.** The source's additive-one algorithm and brute force for \(k<1/\epsilon\) already give a scheme and hence a size bound by the usual time cutoff. The polynomial-size reading survives. A kernel preserving only a fraction of the covered elements fails at a tight target, and I did not obtain a polynomial bound with exact target preservation.

### C3. Tightness of the Steiner Tree local-search lower bound

[arXiv:2504.11398v1, Appendix A.2, printed p. 121, immediately before A.3](https://arxiv.org/pdf/2504.11398v1#page=122)

> Determining whether this bound is tight remains an intriguing open question.

The preceding sentence specifies \(3/2\). The question concerns Algorithm 1 for **Steiner Tree** in the Steiner Forest paper. On a finite nonnegatively weighted graph with a connected terminal-spanning solution, run Legacy Moat Growing and the paper's local search with the stated win/loss criterion and the analysis choice \(\beta=\sqrt2-1\). Is the supremum of output cost divided by positive optimum \(3/2\)? A larger legal example or a matching upper bound would guide the boost analysis. A lower bound against plain moat growing is too weak. **Dropped from the principal attacks under (b) as a high-risk candidate.** The opening of A.2 itself suggests varying the example for fixed \(\beta\). I did not certify that the perturbation survives all boosts, so I do not count it as a resolution.

### C4. Exact proportional-clustering core guarantee

[arXiv:2606.07285v1, §6, printed p. 20](https://arxiv.org/html/2606.07285v1#S6)

> Most importantly, the exact value of the optimal core approximation in general metric spaces is still unknown.

For finite agents with normalized rational weights, finite candidate centers, a pseudometric on their union and \(1\le k\le |C|\), choose \(k\) centers \(X\). Find the least universal \(\alpha\ge1\) such that some \(X\) always satisfies \(\sum_{i:\,\alpha d(i,y)<d(i,X)}w_i<1/k\) for every center \(y\). The source reports \(2.1508\) to \(1+\sqrt2\). Fair-clustering designers would use a sharp constant. A better example alone leaves the question open. **Retained, then set aside.** The source's small-center Droop results and quota transfer do not supply a uniform upper bound on the lengths of deviation cycles, so the finite cases do not establish the general threshold.

### C5. Hitting Set under bounded piercing

[Banik, Raman and Ray, arXiv:2609.30829v1, §8, p. 15](https://arxiv.org/pdf/2609.30829#page=15)

> In particular, it would be interesting to obtain comparable guarantees for Hitting Set and to understand how far the bounded-piercing hypothesis can be relaxed for axis-parallel rectangles and other classical geometric families.

The first clause asks for the point-selection guarantees specified in §1, for **every** fixed \(r\) and every allowed finite incidence system. Users include designers of geometric covering algorithms who must select sites from a prescribed list. A result confined to non-piercing families, an unrestricted choice of sites, or a logarithmic approximation would be too weak. **Retained and settled.** The source's support and witness bounds are for a graph on regions. The proof below establishes the required estimates on points.

### C6. Relaxing the piercing hypothesis

[Same paper, §8, p. 15](https://arxiv.org/html/2609.30829v1#S8)

> In particular, it would be interesting to obtain comparable guarantees for Hitting Set and to understand how far the bounded-piercing hypothesis can be relaxed for axis-parallel rectangles and other classical geometric families.

The second clause asks how broadly one can retain the guarantees. For every finite candidate set and rectangle family, Set Cover minimizes the number of rectangles covering all the points. Discrete Independent Set maximizes the number of rectangles with at most one selected rectangle at any input point. Users need tractable hypotheses allowing large piercing degrees. An example with isolated extra rectangles would be too weak. **Retained and attacked.** Section 3 proves the hereditary power-saving result for all three unweighted problems. Section 5 gives a limitation at quadratic density. This leaves open intermediate density bounds and a general weighted extension.

### C7. Robust \(s\)–\(t\) Path

[arXiv:2612.28993v1, §8, p. 17](https://arxiv.org/pdf/2612.28993v1#page=17)

> An interesting open direction is to extend these relations to more problems. Relations to Robust s–t Path and Robust Bipartite Perfect Matching would be plausible candidates.

For a directed graph with terminals \(s,t\) and finitely many explicitly listed nonnegative edge-cost scenarios, minimize the maximum scenario cost of a path. Section 1.1 writes \(X\le_{\rm subpoly}Y\) when a polynomial-time \(n^{o(1)}\)-approximation for \(Y\) implies one for \(X\). The proposed direction is to relate this problem to the source's network-design and allocation problems in that sense. The authors specify no direction. A fixed \(n^\epsilon\) bound for each fixed \(\epsilon>0\) does not suffice. **Dropped under (b) for the easy path-to-matching reading.** The ordinary assignment construction already preserves all scenario costs up to deletion of cycles, as detailed in §6. I found no implication connecting it to the central Directed Steiner Tree result.

### C8. Robust Bipartite Perfect Matching

[Same paper, §8, p. 17](https://arxiv.org/pdf/2612.28993v1#page=17)

> An interesting open direction is to extend these relations to more problems. Relations to Robust s–t Path and Robust Bipartite Perfect Matching would be plausible candidates.

Given a bipartite graph admitting a perfect matching and an explicit list of nonnegative edge-cost vectors, minimize the largest scenario sum over a single perfect matching. The same polynomial-time subpolynomial implication is sought. Network-design and robust-optimization researchers could transfer an algorithm through it. A fractional matching or a separate perfect matching for each scenario would be too weak. **Set aside.** The path gadget only represents one path together with cycles. It supplies no way of enforcing all the matching constraints in the reverse direction, and the source's common quasi-polynomial framework is insufficient.

### Prior-work screen

**COMPUTED — search record, 26 December 2026 JST.** I checked the five arXiv identifiers against the specified earlier answers and README and searched the candidate material for overlapping topics. For each row below I used the topic and source surnames in web and arXiv-targeted searches, checked the arXiv record and relevant text, and searched with the requested He author name and Zenodo terms. I attempted both ordinary and author-augmented DataCite API queries with descending creation order. Direct shell access failed DNS resolution and the web API requests returned errors. GitHub issue and pull-request search was available. I also searched the local Open Math Agents `upstream/main` tree. The GitHub code index returned HTTP 429 for broad searches across all six requested repositories. Two later identifier-only searches succeeded. The unsuccessful searches remain incomplete.

| Candidates | Search terms and surnames | Index coverage and disposition |
|---|---|---|
| C1 | Kundu, Saha, Saurabh, Upasana, Maximum Coverage, VC dimension, faster EPAS, BKL | DataCite unavailable. GitHub code ID search accessible, broader code query rate-limited. No matching resolution identified in accessible results. |
| C2 | Same authors, Partial Set Cover, lossy kernel, frequency three, semi-ladder, partial vertex cover | DataCite unavailable. Same GitHub status as C1. Maximum Coverage kernels do not preserve the target automatically. |
| C3 | Ahmadi, Gholami, Hajiaghayi, Jabbarzade, Mahdavi, Steiner Forest, Steiner Tree, boost, tight \(1.5\) | DataCite unavailable. GitHub code rate-limited. The simplified forest result concerns a different algorithm. |
| C4 | Cookson, Deltl, Oh, proportional clustering, core, tight bound, \(2.1508\) | DataCite unavailable. GitHub code rate-limited. No exact general threshold identified in accessible results. |
| C5 | Banik, Raman, Ray, piercing degree, Hitting Set, PTAS, weighted points, separators | DataCite unavailable. GitHub code ID search accessible, broader code query rate-limited. The conference version asks the question explicitly. |
| C6 | Banik, Raman, Ray, piercing graph, rectangles, degeneracy, hereditary density, treewidth sparsifiers, Set Cover | DataCite unavailable. Same GitHub status as C5. Unrestricted rectangle Set Cover has a hardness obstruction. |
| C7 | Bamas, Laekhanukit, Li, Rohwedder, robust path, directed Steiner tree, subpolynomial approximation | DataCite unavailable. GitHub code rate-limited. The cited robust-path work gives a quasi-polynomial-time polylogarithmic result. |
| C8 | Same authors, robust matching, Santa Claus, robust bipartite perfect matching, subpolynomial approximation | DataCite unavailable. GitHub code rate-limited. The common rounding framework does not give the desired polynomial-time transfer. |

For all eight rows, the six code repositories were the slopdrop, trureturing, Open Math Agents, Open Math Swarm and both DeepMind formal-papers repositories specified in the request. I queried the specified unsolved-science issues and Open Math Agents PRs, including an exact-ID pass. I found no relevant resolution there. The coverage of these searches is limited by indexing and the errors above.

For filter (b) I checked in particular the [earlier coverage scheme, §3](https://arxiv.org/pdf/1112.0689), the [non-piercing planar support result](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ESA.2018.69), the [earlier conference version of the geometric paper](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ICALP.2026.21), the [simplified Steiner Forest algorithm](https://arxiv.org/abs/2511.18460), and the [robust path approximation](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ICALP.2024.106). The point/region transpose changes the witnesses in the separator proof. Coloring the piercing graph and taking a union of the resulting planar supports alone gives no separator guarantee. The selected problem needs neither a convention for ties nor a special disconnected or empty instance.

## 3. PROVED — An unweighted PTAS under hereditary subquadratic piercing

### 3.1. A drawing with few odd pairs in every bounded-degree subgraph

Use a finite set \(V\) of objects and constraints \(T\subseteq V\) in either of two ways.

| Problem | Vertices | Constraints |
|---|---|---|
| Hitting Set | Candidate points | The points in each region |
| Set Cover or Discrete Independent Set | Regions | The regions containing each input point |

Restrictions to a vertex subset intersect every constraint with that subset. A graph on \(s\) vertices is **witnessed at depth \(h\)** here if every edge \(e=uv\) is assigned a distinct constraint occurrence \(T_e\) containing \(u,v\) with \(|T_e|\le h\). For points, occurrences are regions. For regions, occurrences are input points. All sizes are taken on the current vertex set.

**Lemma 1.** Under (1), any simple graph \(G\) witnessed at depth \(h\) has the following property. Every subgraph \(J\) of maximum degree at most three, on \(s\) vertices, has a drawing with at most
\[
 O_A(s^{2-\eta}+hs)
\]
odd-crossing pairs, including adjacent pairs. The assertion also holds after any vertex restriction, keeping the inherited witnesses.

**Proof.** I use one elementary parity observation. Let an arc in region \(R\) have both ends outside \(S\), and an arc in \(S\) have both ends outside \(R\). If both differences are connected, close the first arc by a path in \(R\setminus S\) and the second by a path in \(S\setminus R\). The added paths avoid the opposite original arcs and each other. Two closed plane curves in general position have even intersection parity. Thus the original arcs cross evenly.

For precision, \(R\setminus S\) is relatively open in a closed topological disk, hence locally path connected. A connected such difference is path connected. For interior endpoints a compact connecting path avoiding the closed set \(S\) can be pushed slightly into the disk interior by a disk parametrization, keeping its endpoints fixed. Polygonal paths and generic perturbations may therefore be used. For finitely many edges choose the drawings in general position within their open allowed domains. Curves with self-intersections can also be simplified in the parity argument by using the standard general-position drawing convention, as in [the source, §4.2, Lemma 11](https://arxiv.org/html/2609.30829v1#S4.SS2). In the two-arm construction below each pair of arms belonging to the same edge can be chosen to give a simple edge by truncating at an intersection if necessary, with the qualification about the meeting point addressed below.

**Point vertices.** Draw \(uv\) inside its witness region \(R_e\). An independent odd pair either has piercing witnesses or has an endpoint of one edge in the other witness. There are at most \(A|E(J)|^{2-\eta}\) pairs of the first type, because the witnesses are distinct. For the second type, sum over \(e\) the degrees of the at most \(h\) vertices in \(R_e\). This is at most \(3h|E(J)|\). There are \(O(s)\) adjacent pairs.

**Region vertices.** For each nonisolated \(R\), take an incident edge with smallest witness trace and put its anchor \(a_R\) sufficiently close to that edge's witness point that both have exactly the same incidences. Use distinct anchors. Draw \(RS\) by one arm inside \(R\) and one inside \(S\) meeting at its witness \(p_e\). Keep the prescribed meeting point throughout the parity count. Polygonal arms can be chosen in joint general position away from the prescribed vertices and meeting points. The draw-and-uncross convention in the source's Lemma 11 permits self-crossings to be removed after counting. Equivalently one can apply its parity count to the original two-arm walks. The argument needs only the following three charges for a pair of independent edges with odd parity.

* A witnessing point of one edge belongs to a region of the other edge. At most \(3h|E(J)|\) choices suffice.
* An anchor \(a_R\) belongs to another region \(S\). There are at most \(h\) such \(S\) per nonisolated \(R\), and at most \(3\cdot3\) choices of incident edges per ordered pair.
* Two endpoint regions pierce. Each piercing pair accounts for at most nine pairs of incident edges, giving at most \(9As^{2-\eta}\).

Indeed, if all three charges fail, each pair of arms from the two edges satisfies the parity observation. Summing the four even parities contradicts oddness. The adjacent pairs again contribute \(O(s)\). This proves the bound. \(\square\)

There is also a way to dispense with any convention about self-crossings in that proof. In a polygonal drawing, erase a loop of an edge between two successive visits to a self-intersection. For each independent edge the parity change is the mod-two difference of the winding parities of its two endpoints about that loop. Slide the shortened edge across exactly the vertices of odd winding parity by narrow out-and-back detours, one per vertex. Each detour changes the parity with exactly the incident edges at that vertex, among independent pairs. The paths to and from the detour disk can run side by side, contributing twice. Alternatively, in the region-vertex case one may use the original source's drawing lemma directly. The witness bound is always taken **before** any such drawing normalization.

### 3.2. A separator without a bound on the number of witnesses per point

**Lemma 2.** Fix \(A,\eta\) as in (1). On \(s\) vertices, any graph witnessed at depth \(h\le\lceil s^{1-\eta}\rceil+1\) has treewidth
\[
 O_{A,\eta}\bigl(s^{1-\eta/2}\log^{O(1)}(2+s)\bigr).
\]
The conclusion holds with \(h=2\) as well.

**Proof.** Let \(J\) be any subgraph of maximum degree three. Every subgraph of \(J\) on \(u\le s\) vertices inherits witnesses of size at most \(h\). By Lemma 1 and [Pach and Tóth, *Disjoint Edges in Topological Graphs*, Lemma 3](https://www.renyi.hu/~pach/publications/disjointreprint.pdf#page=3), it has an edge bisection with parts of size at most \(2u/3\) and cut size
\[
 O_A\!\left(\log(2+u)\left(u^{1-\eta/2}+\sqrt{hu}\right)\right).
\]
The degree-square term is at most \(9u\). Take one endpoint of each cut edge as a vertex separator. Recurse on the two sides minus the separator, adding the separator to all descendant bags. This is a tree decomposition because edges between the remaining sides are absent and each separator vertex occurs in a connected subtree. Along a root-to-leaf path the sizes decrease geometrically. Summing both powers gives width \(O_A(\log(2+s)(s^{1-\eta/2}+\sqrt{hs}))\).

Now let \(k=\mathrm{tw}(G)\). [Chekuri and Chuzhoy, Theorem 1.1](https://arxiv.org/pdf/1410.1016#page=2) give a topological minor of maximum degree three and treewidth \(\Omega(k/\mathrm{polylog}(2+k))\). Its subdivision in \(G\) still has maximum degree at most three and at least that treewidth by minor monotonicity. Apply the preceding bound to that subgraph and use \(k\le s\). This proves the assertion. The randomized algorithm in the cited theorem is used only as an existence theorem. \(\square\)

This step allows arbitrarily many distinct small witnesses through one point. It also handles arbitrarily large piercing degrees subject to (1). Applying the source's maximum-degree estimate directly to the entire point graph would leave both issues unresolved.

**Lemma 3.** On every two-coloured restriction of size \(s\) there is a set \(X\) of size at most \(C_{A,\eta}s^{1-\eta/4}\) and a partition of the remainder into \(D_1,D_2\) of size at most \(2s/3\) each, such that every constraint containing both colours has a bichromatic pair in \(D_1\cup X\) or in \(D_2\cup X\).

**Proof.** First the VC-dimension in both orientations is bounded by a constant depending on \(A,\eta\). If \(s\) vertices are shattered, every pair has a distinct witness with trace exactly that pair. Lemma 2 gives \(s-1=\mathrm{tw}(K_s)=O_{A,\eta}(s^{1-\eta/2}\mathrm{polylog}(2+s))\), impossible for arbitrarily large \(s\).

Put \(h=\lceil s^{1-\eta}\rceil+1\). The VC \(\epsilon\)-net theorem gives a set \(Z\) of size \(O_{A,\eta}(s^\eta\log(2+s))\) hitting all traces of size greater than \(h\). For \(\eta\) near 1 this size is too large. To balance both terms, **use instead**
\[
 h=\lceil s^{\,1-\eta/2}\rceil+1 .
\]
Then the net has size \(O_{A,\eta}(s^{\eta/2}\log(2+s))\). In Lemma 2's proof, before specializing \(h\), the bound is
\[
 O_A\!\left(\mathrm{polylog}(2+s)
       (s^{1-\eta/2}+\sqrt{hs})\right).
\]
For this new \(h\) it gives \(O_A(s^{1-\eta/4}\mathrm{polylog}(2+s))\). To obtain the stated **log-free** exponent, choose instead the single threshold
\[
 \boxed{h=\lceil s^{\,1-2\eta/3}\rceil+1.}
\]
The two powers for the net and treewidth are now \(2\eta/3\) and \(1-\eta/3\). Since \(0<\eta\le1\), both are at most \(1-\eta/3\), and the logarithms are absorbed by \(s^{\eta/12}\). This last threshold is the one used throughout the division.

For every mixed trace of size at most \(h\), choose any bichromatic pair it contains. Merge duplicate edges and retain one witness for each distinct edge. Distinct edges have distinct witnesses, because each trace occurrence made only one choice. The resulting graph has a vertex separator \(Y\) of size at most its treewidth plus one, with each residual component of size at most \(s/2\). For example assign each vertex to one of its bags and take a weighted centroid bag of a tree decomposition.

Set \(X=Y\cup Z\). Group the remaining components into two sides of size at most \(2s/3\). If their total is at most \(2s/3\), use one side. Otherwise take a component of size in \([s/3,2s/3]\) if possible, and if all are smaller accumulate until reaching \(s/3\). Small mixed traces have their chosen edge in a child. A large mixed trace contains a vertex of \(Z\), and a vertex of opposite colour lies in at least one child with it. This proves the claim. \(\square\)

### 3.3. Exchanges

**Lemma 4.** For every sufficiently large integer \(b\), recursively splitting restrictions as in Lemma 3 until their size is at most \(b\) produces leaf bags with total excess
\[
 E=\sum_{\text{leaves }L}|L|-n
   \le C'_{A,\eta} b^{-\eta/4} n,
 \qquad n=|V|.
\]
Every original mixed constraint has a mixed pair together in some leaf.

**Proof.** Put \(\gamma=\eta/4\). Above the stopping threshold we may assume \(|X|\le s/12\). The children \(D_i\cup X\) have size at most \(3s/4\) and their total size is \(s+|X|\). A mixed constraint propagates to a mixed constraint in at least one child, proving the pair assertion by induction.

The sum of all separator sizes is \(E\). At each internal node charge \(C_{A,\eta}s^{-\gamma}\) to each of its \(s\) vertex occurrences. Pass each charge to one descendant leaf occurrence of that vertex. Any leaf occurrence receives charges only from ancestors. Their sum is at most
\[
 C_{A,\eta} b^{-\gamma}\sum_{j\ge0}(3/4)^{j\gamma}.
\]
Consequently \(E\le O_{A,\eta}(b^{-\gamma})(n+E)\), which gives the bound after absorption. A vertex appearing in at least two leaves contributes at least one unit of excess. Such vertices have at most \(2E\) occurrences in total. \(\square\)

**PROVED — covering.** Start from all candidates and repeatedly replace at most \(b\) selected objects by fewer objects while maintaining coverage. Let \(R\) be the resulting solution and \(B\) an optimum. Remove common objects from both and ignore the constraints they meet. Write \(R',B'\) for the remainders. Every surviving constraint is mixed on \(R'\cup B'\).

In leaf \(L\), let \(I_L\) be the red objects occurring only in \(L\). Deleting \(I_L\) and adding \(B'\cap L\) is feasible. Indeed, if a constraint loses all its red objects, every red object of that constraint belongs only to \(L\). Its mixed pair from Lemma 4 must therefore lie in \(L\). Local optimality gives \(|I_L|\le|B'\cap L|\). Summing yields
\[
 |R'|-E\le |B'|+E .
\]
Use \(E\le(\epsilon/6)(|R'|+|B'|)\) to get \(|R'|\le(1+\epsilon)|B'|\) for \(0<\epsilon\le1\). Return the common objects.

**PROVED — Discrete Independent Set.** Two regions conflict if they contain the same input point. For disjoint remainders of a locally optimal red packing and an optimal blue packing, every mixed trace has exactly one of each colour. Hence every conflict has its endpoints together in a leaf. Insert the blue objects unique to a leaf and remove all red objects in that leaf. The move is feasible and local optimality gives the reverse counting inequality \(|B'|\le|R'|+2E\). The same choice of \(b\) suffices.

There are at most as many improvements as selectable objects. Exhaustive enumeration takes \(N^{O(b)}\) time for incidence-list size \(N\). All drawings, sparsifiers, nets and divisions are used for analysis only. This completes the unweighted proof.

## 4. PROVED — Weighted Hitting Set

Here assume bounded piercing degree \(r\). The following proof also works if every \(m\)-region subfamily has at most \(rm\) piercing pairs.

Fix an arbitrary subset of \(s\) candidates. Form the simple graph \(D\) whose edges are exactly the two-point traces. Choose one distinct witnessing region per edge. By the point drawing in Lemma 1, independent edges of non-piercing witnesses cross evenly, because neither witness contains another endpoint. Write \(m=|E(D)|\).

Keep each edge independently with probability \(p=1/(2(r+1))\). There are at most \(rm\) conflicting witness pairs. Delete one edge of each surviving conflict. The expectation of the remaining number is at least \(pm-p^2rm\ge pm/2\). The surviving graph has an independently even drawing and hence is planar by strong Hanani–Tutte. Consequently
\[
 m\le 12(r+1)s .
\]
This holds on **every** candidate subset, including after restricting the family of constraints. Put \(\lambda=12(r+1)\). A shattered set of size \(d\) requires \(\binom d2\le\lambda d\), so we can take \(d=2\lambda+1\) as a VC bound.

Here are details deriving the required shallow count from the two-point bound. They avoid any geometric assumption on the number of lenses.

1. On any \(s\)-point restriction, join two points whenever they occur together in a trace of size at most \(d\). In any induced subgraph on \(u\) points, sample its vertices with probability \(1/d\). Each edge has probability at least \(1/(4d^2)\) of surviving as a two-point trace, by fixing one trace witnessing it and excluding its other vertices. The expected number of two-point traces is at most \(\lambda u/d\). Thus the induced subgraph has at most \(4\lambda d\,u\) edges. In a degeneracy order each vertex has at most \(8\lambda d\) later neighbours. Every nonempty trace of size at most \(d\) is a clique, so there are at most \(2^{8\lambda d}s\) such traces.
2. Give each distinct trace \(F\) a distinct signature \(\sigma(F)\subseteq F\) of size at most \(d\). To see existence, successively downshift each coordinate, replacing a set containing that coordinate by its deletion if the deletion is absent. Each step preserves cardinality and tracks an injection into subsets of the original sets. Downward closure in previous coordinates persists because the two new sections are the union and intersection of the old sections. No shift creates a shattered set. For a shattered set containing the shifted coordinate, every surviving upper trace already had both realizations before the shift. For a shattered set avoiding the coordinate, projection is unchanged. The final down-closed family therefore has all its members of size at most \(d\).
3. Sample the \(s\) points with probability \(1/(k+1)\), \(k\ge1\). Each trace of size at most \(k\) restricts to its signature with probability at least \(e^{-1}(k+1)^{-d}\). Those successes are distinct, and at most one has empty signature. The expected number of successes is at most \(1+2^{8\lambda d}s/(k+1)\). Thus the number of distinct traces of size at most \(k\) is \(O_r(s(k+1)^d)\) for \(s\ge1\). For \(k=0\) there is at most one.

The set-cover matrix with **columns indexed by candidate points** and rows by regions therefore has hereditary shallow-cell complexity linear in the number of columns times a fixed polynomial in depth. Repeated columns can be treated by projecting to their distinct originals, since multiplicities only increase trace sizes. The deterministic weighted cover theorem of Chan, Grant, Könemann and Sharpe gives a polynomial-time \(C_r\)-approximation. Zero-cost points may be taken first and the constraints they hit discarded. This proves the weighted claim. The same rounding theorem is used in the opposite orientation in [Banik–Raman–Ray, §7, proof of Theorem 3.4](https://arxiv.org/html/2609.30829v1#S7). The underlying rounding result is [*Weighted Capacitated, Priority, and Geometric Set Cover via Improved Quasi-Uniform Sampling*](https://experts.illinois.edu/en/publications/weighted-capacitated-priority-and-geometric-set-cover-via-improve/).

## 5. PROVED — Scope of the rectangle relaxation

Condition (1) includes every bounded-degeneracy piercing graph and, for example, every family whose piercing graph excludes a fixed complete bipartite graph, by the Kővári–Sós–Turán theorem. A single rectangle may pierce arbitrarily many others. For fixed degree \(r\), one can take \(\eta=1\) and obtain \(b=O_r(\epsilon^{-4})\) in the proof above. For the fixed-degree case, the same calculation in Lemma 3 even permits \(h=\lceil s^{1/3}\rceil+1\), with the logarithmic factors absorbed as shown there.

The quadratic endpoint has an explicit obstruction for local search. Take \(a\) vertical strips and \(b>a\) horizontal strips, disjoint within each orientation, truncated to rectangles extending past all crossings. Put one point in each crossing. The piercing graph is \(K_{a,b}\). A cover must contain all columns or all rows, since a missing column and a missing row leave their intersection uncovered. Starting with all rows, any improving move must add all \(a\) columns and remove at least \(a+1\) rows. For packing, starting with all columns, improvement requires removing all \(a\) columns and inserting at least \(a+1\) rows. With \(b=2a\) both local optima stay a factor two from optimum for any fixed radius below \(a\). The construction uses positive-area rectangles and interior points. [Chan and Grant, Theorem 1.1(C1)](https://tmc.web.engr.illinois.edu/apxhard.pdf#page=4) also give APX-hardness for unrestricted rectangle Set Cover.

Thus every fixed hereditary power saving below quadratic suffices for these unweighted schemes, whereas the unrestricted quadratic bound permits APX-hard Set Cover. The proof leaves open conditions such as a hereditary \(o(m^2)\) bound with arbitrarily slow decay. The grid argument is a limitation of local search. It does not establish hardness for an intermediate density class.

## 6. COMPUTED — Exact checks and controls

All counts below come from sequential integer programs. The geometric checks exercise the parity charges. They do not stand in for a proof about arbitrary Jordan curves.

| Check | Exhaustive range | Result and failing control |
|---|---|---|
| Point drawing | All rectangles with endpoints from \(\{0,2,4,6\}\) on each axis, points in \(\{1,3,5\}^2\), two distinct rectangles each with an unordered pair of incident points, four distinct endpoints and no collinear triple | 3,473 independent pairs, 403 proper crossings. Omitting piercing from the charge failed once. |
| Region arms | Same grid and rectangles, ordered distinct incident anchor-site and witness-site choices in each rectangle, different regions and different witnesses, all four drawn ends in general position | 35,694 pairs, 6,386 crossings. Ignoring anchor containment failed 168 times. |
| Mixed-trace division | Every red/blue colouring using both colours on at most four labelled vertices, every family of mixed subsets, every threshold \(1,\ldots,n\), every ordered split with two nonempty sides admitting the required witnesses and large-trace net | 4,148 coloured families, 276,204 legal splits. Omitting the shared vertices from the replacement failed 85,710 times. |
| Signatures | Every family of subsets on one through four labelled vertices, including the empty family | 65,812 families and 525,348 signatures. All were distinct shattered subsets of the original traces. Using only the least bit failed injectivity on 65,196 families. |
| Grid | Every \(1\le a,b\le6\), every subset of the strips | 15,876 subsets. The optimum cover and packing sizes were \(\min(a,b)\) and \(\max(a,b)\). For \(a<b\), the minimum improving deletion count for the row cover and insertion count for the column packing were both \(a+1\). The claim that a smaller exchange always improves failed. |

For the arm check the rectangles were numbered lexicographically from 1. A point \((x,y)\) used as anchor for rectangle \(i\) was drawn at \((10000x+i,10000y+i^2)\), and the witness used \(i=0\). Containments are unchanged. Proper crossings were determined by the signs of integer orientation determinants. In particular the two directions of containment in the arm proof were tested separately.

**COMPUTED — C1 attack.** For every unordered triple of distinct nonempty subsets on universes of sizes 1 through 6 and budget two, I compared optimum with the best completion of any largest first set, allowing the best tie choice. There were no failures through size 5 and 90 failures among 39,711 triples at size 6. One failure has masks \(7,27,56\), with bit zero denoting the first element. The unique largest set meets both disjoint three-sets twice. Greedy covers five and optimum covers six. This was a control for the proposed shortcut to the coverage scheme.

**PROVED and COMPUTED — C7/C8 check.** For the elementary relation between the two robust candidates, discard arcs entering \(s\), leaving \(t\), and loops. Use left copies of \(V\setminus\{t\}\) and right copies of \(V\setminus\{s\}\), one edge per arc, and zero-cost diagonal edges at internal vertices. Any simple path extends by diagonals to a perfect matching. The non-diagonal arcs of any perfect matching form an \(s\)–\(t\) path and disjoint cycles by the in/out-degree equations. Deleting cycles weakly decreases every nonnegative scenario sum. Thus this elementary relation alone fails filter (b). On all 138 such simple directed graphs with two through four labelled vertices, fixed distinct terminals, enumerating simple paths and all matching permutations verified both inclusions up to deletion. Requiring exact equality of the arc families failed on 16 graphs.

## 7. What the result uses and what remains open

The Hitting Set argument uses the source's parity idea and recursive local-search framework. The additional step is to bound every degree-three witness subgraph, transfer that estimate to the full graph by treewidth sparsification, and use the same estimate on two-point traces to obtain bounded VC-dimension. This avoids a degree bound on the number of regions incident to a candidate point. For weighted Hitting Set the two-point argument instead yields a linear hereditary bound and hence a shallow-cell estimate.

The settled question is the **Hitting Set clause** in §8, with the finite candidate model of the paper. The rectangle clause receives a sufficient condition and a quadratic-endpoint obstruction. The searches do not establish that these results are new.
