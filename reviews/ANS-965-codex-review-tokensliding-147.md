# Referee report on *Grids, long cylinders and long tori are not two-token sliding graphs*

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-147](../papers/two-token-sliding-grids-tori/paper.md); the line numbers refer to it. The two wording repairs it asks for were made afterwards, and Section 4 was added; these changes were not reviewed. The programs and logs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `c89cebe7650b694cc327ed7402606cf4831525e9ad2ebaae5c5227bc451e4fb1`.

**Verdict — CORRECT, PROVED.** The theorem on line 15 follows from lines 32–83. I found no mathematical gap in the periodic argument, Lemma 1, the degree comparison, or the grid boundary argument. Line 43 needs a minor wording correction about paths with common endpoints and backtracking. Line 48 reuses a letter for two different objects.

**Scope.** The theorem answers three infinite parts of Hoang’s Table 2 negatively and includes the previously settled \(P_3\square P_3\). The two earlier public arguments cited in the report are correct for the cases credited to them. Neither covers a product in line 15. Together, the cited results and line 15 give a negative answer to every two-token entry of Table 2. All three-token entries remain outside this argument.

**COMPUTED.** My independent exhaustive search rejected all 71 targets in §3 and found all three positive controls. The citation search was incomplete. DataCite and the citation indexes were inaccessible, and the single permitted GitHub code search returned HTTP 429.

Line numbers below refer to the frozen `paper.md`, counting blank lines. I verified all five entries in `SHA256SUMS`. The abbreviated digest in the request identifies the manifest. I left the frozen folder untouched.

## 1. Source question and conventions

Hoang states the family problem explicitly in §1, p. 1. The following quotations preserve the wording, with mathematical typography restored. [Hoang, arXiv:2606.03765v1, p. 1](https://arxiv.org/pdf/2606.03765v1#page=1)

> **Fixed data:** An integer \(k\ge 2\) and a graph family \(\mathcal G\).
>
> **Objective:** Classify the graphs \(H\in\mathcal G\) for which there exists a graph \(X\) such that \(\mathsf{TS}_k(X)\cong H\).

The standing convention in §2, p. 3, is “Throughout the paper, all graphs are finite, simple, and undirected.” The definition on p. 4 uses \(s\) for the token count. [Hoang, §2, pp. 3–4](https://arxiv.org/pdf/2606.03765v1#page=4)

> For a graph \(G=(V,E)\) and an integer \(s\ge 0\), the token-sliding reconfiguration graph \(\mathsf{TS}_s(G)\) has vertex set consisting of all independent sets \(I\subseteq V(G)\) with \(|I|=s\). Two vertices \(I,J\) of \(\mathsf{TS}_s(G)\) are adjacent if there exist \(u\in I\setminus J\) and \(v\in J\setminus I\) such that \(I\setminus J=\{u\}\), \(J\setminus I=\{v\}\), and \(uv\in E(G)\). If \(G\) has no independent set of size \(s\), then \(\mathsf{TS}_s(G)\) is the empty graph on zero vertices. By convention, \(\mathsf{TS}_0(G)\) is the one-vertex graph whose unique vertex is the empty independent set.

The tokens are indistinguishable because a state is a set. The host may be disconnected. The isomorphism must exhaust **all** independent sets of the prescribed size and preserve adjacency in both directions. An induced copy or a single component would answer a different question. Indeed, for any target \(H\), adjoining an isolated vertex \(q\) to \(H\) gives an induced copy of \(H\) on the states \(\{q,v\}\). The extra states are essential to the exclusions on lines 47–48.

The specific question is stated through the objective and the table. Section 6 says “They are listed in Table 2.” The two-token entries in the *Remaining cases* column read as follows, including the shared grid row. [Hoang, §6, Table 2, p. 26](https://arxiv.org/pdf/2606.03765v1#page=26)

> \(C_3\square P_n\) with \(n\ge6\); \(C_m\square P_n\) with \(m\ge4\) and \(n\ge3\)
>
> \(C_3\square C_n\) with \(n\ge4\); \(C_m\square C_n\) with \(m,n\ge5\), up to symmetry
>
> \(3\le m\le n\), except \((m,n)=(3,3)\)

**CORRECT — lines 9, 13–17, 19–28.** The theorem covers the entire two-token grid row, the cylinder range \(m\ge5,n\ge3\), and the torus range \(m,n\ge5\). Hoang’s Theorem 5.19 already proves the \(3\times3\) case. The remaining two-token rows split exactly as recorded on lines 24–26. At three tokens Table 2 still asks about \(C_m\square P_n\) for \(m\ge4,n\ge3\), \(C_m\square C_n\) for \(m,n\ge4\) up to symmetry, and \(P_m\square P_n\) for \(3\le m\le n\) except \((3,3)\). This describes the scope of the reviewed arguments. [Hoang, Table 2 and Theorem 5.19](https://arxiv.org/pdf/2606.03765v1#page=25)

## 2. Proof audit — PROVED

### Complement, squares, and names

**CORRECT — lines 32–34, equation (1).** Set \(F=\overline G\) and \(H=\mathsf{TS}_2(G)\). A state is exactly an edge of \(F\). Distinct states \(ab,ax\) are adjacent precisely when \(bx\notin E(F)\). Disjoint pairs cannot be adjacent. In particular, a missing slide between intersecting states forces another state. Both \(a,b\) lie in both closed neighborhoods. Each element of \(D(a)\setminus D(b)\) gives exactly one neighbor retaining \(a\), and the reverse difference gives those retaining \(b\). The two lists are disjoint. This immediately gives (1), equivalently Hoang’s Proposition 2.5. [Hoang, §2, p. 5](https://arxiv.org/pdf/2606.03765v1#page=5)

**CORRECT — lines 36–39.** In type I the opposite state must meet \(ax\) and \(az\). Avoiding \(a\) leaves only \(xz\), which cannot be adjacent to \(ax\) because \(az\in E(F)\). Thus the opposite state is \(at\), and the missing diagonal and two sides force \(bt\in E(F)\) and \(xt,zt\notin E(F)\). In type II the four labels \(a,b,x,y\) are distinct. In particular \(x=y\) would give both \(bx\notin E(F)\) and \(by\in E(F)\). The four ways to meet both \(ax\) and \(by\) are \(ab,ay,bx,xy\). The first is already occupied and the middle two are forbidden. This is precisely the content needed from Hoang’s Lemma 5.9. [Hoang, §5, Lemma 5.9](https://arxiv.org/pdf/2606.03765v1#page=19)

**CORRECT — line 41.** Each slide uniquely transports a naming by leaving the common endpoint’s name in place. In type I the token at \(a\) stays there throughout. In type II each pair of opposite moves, oriented consistently, performs the same replacement. Traversing either square returns both names. The argument requires equality of the *moving token* on opposite sides. Equality of its source and destination across opposite sides holds in type II only.

**CORRECT with a wording correction — line 43.** The phrase “any two paths in this grid differ by such squares” should specify paths with the same endpoints and allow cancellation or insertion of immediate reversals. A direct proof is to interchange consecutive perpendicular steps until all horizontal steps precede all vertical steps. Each interchange uses a unit square inside the rectangle or strip, since its coordinates are taken from the two steps themselves. Cancel reversals in each coordinate. This gives the same monotone normal form for any two walks with the same endpoints. Reversing a move undoes its naming transport. This proves path independence on the lifted grid, including finite sides of order three.

For a horizontal period \(m\), compare \((i,j)\) and \((i+m,j)\). They carry the same unordered state. Choose an incident vertical edge and its translate. These project to the same edge and move the same named token by opposite-side propagation across \(m\) squares. Swapping the names at the translated state would change the name of the unique token that moves on this edge. Thus the translated naming agrees. The vertical-period argument uses an incident horizontal edge. There is always such a transverse edge, even on a path boundary. On a torus the two translations generate all periods. This also covers changes across the last-to-first letter. For clarity, replace “do not depend on the column” by “are invariant under translation in the direction being traversed.”

**CORRECT — line 47.** The product is connected and noncomplete. A fixed token at \(a\) puts every state in the star at \(a\). Two nonadjacent states \(ax,az\) force \(xz\), violating exhaustion.

**CORRECT — line 48.** With different constant letters in the two directions, the named positions depend only on their own coordinates. Fixing the other coordinate proves injectivity in each factor. Every cross pair occurs, so the two sets of positions are disjoint. Every allowed \(X\) has nonadjacent vertices \(i,i'\). The forced state \(u_iu_{i'}\) belongs to neither side of the displayed cross-pair enumeration as a cross pair. This is a contradiction. Rename the second position \(w_j\) to avoid using \(v_j\) both for a letter and a host vertex.

### Lemma 1 and the local degree argument

**CORRECT — lines 50–58.** Independently reflect each coordinate so that the positive moves change the token at \(b\). The neighbors are \(ax,az,bw,by\) in the order east, north, west, south. The same-side labels differ because the four states are distinct. The two sides lie in the disjoint sets \(D(a)\setminus D(b)\) and \(D(b)\setminus D(a)\). Thus all of \(x,z,w,y\) are distinct and outside \(\{a,b\}\). The northwest and southeast corners are forced to be \(zw,xy\) by type II.

**CORRECT — line 60.** Nonadjacency of \(ax,az\) forces \(xz\in E(F)\). If \(zy\in E(F)\), then \(zy\) is adjacent to \(az\) because \(ay\notin E(F)\), and to \(by\) because \(bz\notin E(F)\). That would give a second common neighbor besides \(ab\). For opposite neighbors on a straight coordinate line, any common neighbor must be in that same fiber. A second one would give a four-cycle in the factor. Thus \(zy\notin E(F)\), and the same reasoning with \(ax,bw\) gives \(xw\notin E(F)\). Now \(xz\) is adjacent to both \(xy\) and \(zw\). Those corners differ by two steps in each coordinate, so their distance is \(2+2=4\), impossible via \(xz\). For \(C_5\) the other arc has length three, preserving both the distance and uniqueness arguments.

**CORRECT — lines 62–65, equation (2).** The three states retaining \(a\) give \(D(a)\setminus D(b)=\{x,z,w\}\), and the one retaining \(b\) gives \(D(b)\setminus D(a)=\{y\}\). The type I corner \(at\) forces the distinct state \(bt\). In particular \(t\ne y\), since \(at\) exists and \(ay\) does not. In the difference of the two symmetric-difference counts each of \(x,z,w\) contributes \(+1\) outside \(D(t)\) and \(-1\) inside. The sign reverses for \(y\). All other contributions cancel. Therefore
\[
d_H(at)-d_H(bt)=p-(3-p)+(1-q)-q=2p-2q-2.
\]
Since \(xt,zt\notin E(F)\) and \(t\ne x,z\), \(p\ge2\). If \(ty\) exists the difference is at least two. The use of closed neighborhoods is correct.

**CORRECT — lines 67–69, Lemma 2.** With a cycle factor, the minimum degree is at least three and the maximum is four. For each of the two perpendicular pairs among the three like moves, (2) precludes \(ty\in E(F)\). The two corners \(at,at'\) are distinct, hence \(bt,bt'\) are distinct neighbors of \(by\). They differ from \(ab\) because \(t,t'\ne a\). The two perpendicular directions at the exceptional move give distinct type II corners, each avoiding \(b\). Thus \(by\) has at least \(1+2+2=5\) neighbors. This count includes the case in which \(by\) is on the rim of a cylinder.

**CORRECT — line 71.** For two nonconstant words choose a column at a horizontal change and a row at a vertical change. Their intersection has degree four and satisfies Lemma 1’s forbidden pattern. For one nonconstant word choose its change and an interior vertex in the other factor. The split is \(3+1\). Every path has an interior vertex and every cycle vertex has two incident factor edges. The two constant cases were exhausted on lines 47–48. “One factor is a cycle” here includes the case of two cycles.

### Grid boundary and limiting orders

**CORRECT — lines 73–79.** Two changes would meet at an interior vertex, so one word is constant. Exchange factors and names to make it horizontal and \(A\). Reflect the vertical path if needed so that the step above the change moves \(A\) and the step below moves \(B\). Column 1 has both neighbors even for \(m=3\). The upper left corner is type I. Both lower corners are type II. The displayed array follows.

**CORRECT — line 81.** The state \(at=(0,j+1)\) has degree at most three, and \(bt\), wherever situated, has degree at least two. Equation (2) would require degree at least four at \(at\). Therefore \(ty\notin E(F)\), so \(bt\sim by\). The opposite vertical neighbors \(az,by\) have a unique common neighbor. This forces \(zy\notin E(F)\) as before, while \(xz\in E(F)\) follows from \(ax,az\). Thus \(xz\sim xy\).

**CORRECT — line 83.** At \((0,j-1)\), the neighbors above and to the right are \(ax,by\). The distinct neighbor \(xz\) must be below. If \(j=1\) there is no such position and the contradiction is already complete. Otherwise \(xz=(0,j-2)\). At \((1,j-1)\) the upper, left, and right neighbors are \(ab,xy,wy\). The state \(bt\) differs from \(ab\) since \(t\ne a\), and the other two states avoid \(b\). Therefore \(bt=(1,j-2)\). These positions are adjacent, yet \(xz\) and \(bt\) are disjoint by the four distinct leaves of the type I square. This contradiction also applies when \(j=2\) and the forced pair lies on the bottom row.

| Small case | Verdict | Reason |
|---|---|---|
| \(P_3\square P_3\) | CORRECT | The only possible change is at \(j=1\), giving the corner contradiction. Hoang already proves this case. |
| \(P_3\square P_n\) | CORRECT | The chosen middle column still has both horizontal neighbors. If the constant direction is the longer factor, interchange the axes first. |
| \(C_5\square P_3\) | CORRECT | The path has one interior vertex. The minimum degree is three and the two-step geodesic in \(C_5\) is unique. |
| \(C_5\square C_5\) and \(C_5\square C_n\), \(n\ge5\) | CORRECT | The two diagonally separated corners of Lemma 1 are at distance four. Each periodic seam is covered by the naming argument. |

**Conclusion — CORRECT, PROVED, line 15.** No further assumption on the host, its order, or token distinguishability is needed.

## 3. Independent exhaustive search — COMPUTED

I wrote a separate C++17 recognizer in `independent.cpp` and saved the completed run in `full.log` in the working folder. The final run exited successfully. An initial version stopped at its 60-state size guard. I widened the masks and reran the entire list, including \(C_8\square C_8\). A separate comparison verified the exact target set and all three returned witnesses after accounting for host vertex numbering.

### Why the search is exhaustive — PROVED

Represent each target vertex by a distinct unordered host pair. Maintain two collections of pairs, those required to be independent and those required to be host edges. For two placed states sharing one endpoint, their symmetric difference is a required host edge if they are adjacent and a required independent pair otherwise. Disjoint states cannot be adjacent. Every required independent pair must eventually occupy a target position.

Start at a maximum-degree vertex with pair \(\{0,1\}\). Repeatedly select an unassigned vertex maximizing the number of assigned neighbors, breaking ties by degree and then index. Connectivity guarantees an assigned neighbor. Each possible new state shares one endpoint of that neighbor and has one other endpoint, either a previously seen label or the next fresh label. Renaming host vertices in order of first appearance loses no solutions. In particular, forced pairs introduce no unseen labels. For \(N\) states this gives at most \(N+1\) relevant labels. Vertices in no independent pair can be deleted.

For each still-unplaced required independent pair, the search removes free positions inconsistent with its known incidences and known slides. It rejects an empty domain or a union of domains smaller than the number of such pairs. These are necessary conditions for an injective completion. At a leaf it builds the host from the complement of the assigned pairs, enumerates all independent pairs, generates all slides directly in the host, and compares every adjacency list. The search uses no square classification, periodic naming, or degree comparison.

### Results

| Target family | Range | Targets | Realizations | Recursive calls |
|---|---|---:|---:|---:|
| \(P_m\square P_n\) | \(3\le m\le n\le7\) | 15 | 0 | 12,043 |
| \(C_m\square P_n\) | \(3\le m\le8,\ 3\le n\le8\) | 36 | 0 | 148,512 |
| \(C_m\square C_n\) | \(3\le m\le n\le8,\ n\ge4\) | 20 | 0 | 50,532 |
| **Total** | | **71** | **0** | **211,087** |

The main theorem accounts for \(15+24+10=49\) targets. The other 22 test the short factors. The call counts for \(P_3\square P_3,\ P_3\square P_4,\ C_5\square P_3,\ C_5\square C_5,\ C_8\square C_8\) were respectively \(9,27,21,51,15981\).

**Positive controls — COMPUTED and PROVED.** The search returned \(P_2\square P_2,\ C_3\square P_2,\ C_3\square C_3\) in \(4,6,9\) calls. The witnesses are \(K_2\sqcup K_2,\ K_3\sqcup K_2,\ K_3\sqcup K_3\), respectively. In \(K_r\sqcup K_s\) every independent pair chooses one vertex in each component. A slide changes exactly one coordinate to any other vertex of that component. This gives \(K_r\square K_s\) directly.

**CORRECT — lines 28 and 87, `programs/check.py` lines 19–90, 105–147, 149–175.** The supplied search’s anchor enumeration is exhaustive by the same first-appearance argument. Its forced-edge count prevents extra states at completion. Its saturated-neighbor test rejects only a forced extra adjacency. Unspecified pairs can be left absent in the root. I independently matched all product results and reran the supplied `controls()` and `local_lemmas()` with assertions enabled. I obtained 1,000 connected random positive instances, 251,085 degree checks, 11,580 common-end square occurrences and 93,132 commuting square occurrences. These square counts use the program’s distinguished starting vertex. Empty edge sets contribute no checks. The 1,000 random examples need not be pairwise nonisomorphic. I used my own program for the full product sweep.

## 4. Earlier public arguments — PROVED

### Reference [2], lines 24 and 99 — CORRECT

The issue was created on 2026-11-10. Its explicit target is \(C_3\square P_n\) for \(n\ge6\). The posted argument, steps 1–5, proves the negative result for **every \(n\ge3\)**. The issue describes a proposed proof for later formalization. The public argument itself is sufficient for the mathematical attribution. [Triangular-strip issue, source and proposed proof](https://github.com/the-omega-institute/trureturing/issues/28864)

Each triangular layer consists of three root edges incident to a common center, since a root triangle suppresses all three adjacencies. Its leaves are independent in the root. Across a matching between two layers, a matched center–leaf identification would make the center pair a root edge. At another index the same edge cannot be repeated, and equal leaves would have their slide suppressed by that center pair. Thus the centers agree or the matching preserves all leaves.

Equal centers force the six off-matching cross edges on the two triples of leaves. These give an induced six-cycle of states, since consecutive edges meet with nonadjacent other ends and nonconsecutive edges are disjoint. In \(K_3\square P_n\) a highest occupied layer of an induced cycle of length at least five must contain exactly two consecutive vertices. Their two predecessors in the next lower layer give a chord. Thus all interfaces preserve leaves. The first and third centers then form an extra root edge outside the layer list. This is a complete contradiction. The positive cases \(n=1,2\) follow from the two-clique construction.

### Reference [3], lines 24–26 and 101 — CORRECT

I checked the public Markdown at the December 1 commit and on the default branch. Their contents agreed with the supplied copy. [Two-token realizability of clique–path and clique–cycle products, §§1–4](https://github.com/Dugongue/MathProofs/blob/75f796721f1b82995bc2770ec982976c5f963b2b/FrontierProofTransfers/Discrete.md)

**CORRECT — [3], lines 5–43.** For \(r\ge3\), the positive \(K_r\square P_n\) cases are exactly \(n=1,2\), and the positive \(K_r\square C_n\) case is exactly \(n=3\). More generally, for connected nonempty \(X\) with no cycles of lengths \(3,4,6\), or with no induced \(2K_2\), the product \(K_r\square X\) is realizable exactly when \(X\) is complete.

The star and matching argument above applies to each layer using any three indices. In a same-center interface over \(uv\), the induced six-cycle has no neighbor in either interface layer. Each selected edge meets only spokes whose other endpoints suppress adjacency. Thus its vertices must lie over \(R=V(X)\setminus(N[u]\cup N[v])\), at most two per layer. If \(X[R]\) is independent or \(|R|\le2\), this is impossible. For the other stated applications, an induced six-cycle in \(K_r\square X[R]\) uses at most three clique steps, since consecutive clique steps give a chord. Zero requires an induced six-cycle in the base, one cannot close, and three require a base triangle. Two give two simple base paths of total length four with the same distinct endpoints. Different paths yield a cycle of length at most four, and identical paths give a middle chord. For \(C_4,C_6\) the far set has at most two vertices. If all interfaces preserve leaves, nonadjacent centers force the extra state as in [2]. Complete bases have the explicit two-clique witness.

**CORRECT — [3], lines 45–69.** For connected nonempty \(X\) with no four-cycle and at least one vertex of odd degree, \(C_4\square X\) is excluded. Thus every \(C_4\square P_n\) with \(n\ge2\) is excluded, and \(n=1\) is positive.

The horizontal layer type propagates because the two incident product-square type bits add modulo two to the horizontal layer type at either endpoint of a vertical edge. Root-cycle layers partition the root edges into cycles, forcing even root degrees and hence even state degrees by (1). For star layers, all interfaces preserving leaves would leave an opposite-leaf edge unaccounted for. A same-center interface forces the twelve \(a_i b_j\), \(i\ne j\), from the two four-leaf stars. At \(z_i=a_i b_{i+2}\) the two pairs of common neighbors with \(z_{i-1},z_{i+1}\) are disjoint. Each pair needs a horizontal member, since two vertical neighbors with a second common neighbor give a base four-cycle. There are only two horizontal neighbors, so each pair is mixed. The other corner of each mixed square projects to a base neighbor, and the two projected neighbors differ. This gives a closed walk of length four without immediate reversal, hence a forbidden four-cycle.

**Overlap with line 15.** Every target of line 15 is triangle-free, so it cannot be a product with a clique factor of order at least three. Moreover, the only four-cycles in the stated products are unit squares. A vertex belongs to \(d_X(i)d_Y(j)\le4\) of them. In \(C_4\square X\) a vertex above a base vertex of degree at least two belongs to at least five, counting the horizontal layer. A connected base of maximum degree one has at most two vertices and gives too small a product. Thus even allowing an alternative product representation, [3] covers none of line 15. Hoang’s Theorem 4.12 gives \(C_4\square C_n\) for \(n\ge4\) directly. [Hoang, Theorem 4.12](https://arxiv.org/pdf/2606.03765v1#page=16)

## 5. Prior work and search limits

**CORRECT — lines 36, 47–48, 91 and 97.** The complement-root correspondence is exactly the Gallai graph definition. The degree identity and square dichotomy are immediate from Hoang’s Proposition 2.5 and Lemma 5.9. The extra-state arguments have direct precedents in Lemmas 5.10–5.12, including straight-line uniqueness and forced placement at a boundary. The regular degree comparison in line 63 specializes to the calculation in Hoang’s Lemma 4.10. The \(3\times3\) exclusion is already Theorem 5.19. [Hoang, §§4–5](https://arxiv.org/pdf/2606.03765v1) · [Le, *Gallai graphs and anti-Gallai graphs*](https://www.sciencedirect.com/science/article/pii/0012365X9500109A)

The full theorem does **not** follow immediately from the cited ladder or \(3\times3\) exclusions. The isolated-vertex construction in §1 shows why restricting to an induced subgrid fails. Hoang’s four-square upper bound is attained by the long tori at the level of the target count, so it gives no contradiction there. The Cartesian-product characterization for \(k\)-line graphs concerns a different adjacency rule. The proof still needs the propagation of names, the obstruction at intersecting changes, and the degree or boundary argument. [Generalized Line Graphs: Cartesian Products and Complexity of Recognition](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v22i3p33)

**Search record — 2026-12-26 JST.** I distinguish successful reads from unavailable result sets.

- **Source and citing papers.** I checked the arXiv version record, the source PDF and the author’s publication list. I searched the identifier and exact title with Hoang, citations, references, grid realizability and Cartesian products, including searches for other arXiv PDFs and excluding the source itself. I verified the two public references discussed above. I found no additional citing paper resolving the line 15 ranges in the returned results. OpenAlex, Semantic Scholar and OpenCitations did not supply a usable citing list. The issue’s report of an earlier empty Semantic Scholar response is secondhand. [arXiv record](https://arxiv.org/abs/2606.03765) · [Author’s publication list](https://hoanganhduc.github.io/publications/)
- **DataCite — blocked.** I attempted `token sliding`, `token-sliding realizability`, `grid graphs` with `token sliding`, `Gallai graph(s)` with grids, Cartesian products, cylinders or tori, and `two-token` with Cartesian products. I also queried `He, Zixuan` with token sliding, Gallai graph, Cartesian product and `Hoang`, including a creator-field combination for both names. The web tool could not access the DOI queries and the shell lookup failed DNS resolution. Supplementary indexed searches of DataCite Commons, Zenodo and Figshare yielded no matching resolution. The DataCite result set remains unverified.
- **GitHub.** I made exactly one code-search request for `2606.03765`. GitHub returned HTTP 429. I did not retry. Direct reads of [2] and [3] succeeded. Separate issue searches in the repository of [2] used the identifier, `token-sliding`, `Gallai graph`, triangular strips and Hoang with Cartesian products. Pull-request searches in Left to Solve used the identifier, `token sliding`, `token-sliding realizability` and `Gallai graph`. The relevant hit was [2]. I found no matching resolution of the retained cases in those issue or pull-request results. [Issue [2]](https://github.com/the-omega-institute/trureturing/issues/28864) · [Proof [3]](https://github.com/Dugongue/MathProofs/blob/HEAD/FrontierProofTransfers/Discrete.md)
- **Other terminology.** I searched for Gallai graph recognition and inverse problems with Cartesian products, grids, ladders, cylinders, tori, triangle-free targets and token sliding. I checked the accessible descriptions of Le’s characterization and the generalized line-graph product theorem. I could not inspect Le’s full text. The search does not establish priority. [Le’s abstract](https://www.sciencedirect.com/science/article/pii/0012365X9500109A) · [Generalized line-graph product theorem](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v22i3p33)

**Lines 93–101.** The source identification and the mathematical attributions are **CORRECT**. The search history on line 93 is the authors’ account. I could verify the cited documents independently, but could not reproduce the historical database results. The limits on the literature search do not affect the proof of line 15.
