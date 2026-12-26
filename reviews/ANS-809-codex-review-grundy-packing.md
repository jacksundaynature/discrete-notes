# Referee report: Grundy packing chromatic numbers of well-covered trees

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-096](../papers/grundy-packing-well-covered-trees/paper.md) without the present Section 5; Section 5 of that draft is the present Section 6. Afterwards the present Section 5 (Theorem 8, Lemma 9, Propositions 10 and 11) with its programs was added, two trees from the report were added to the program `verify.py`, two explanations were extended, and the abstract, the statements on the computations, the searches and the provenance were brought up to date. The proposed statement on radius at most 2 is contained in Theorem 8. The programs of the reviewer are not included. In this copy the links to them are replaced by their names. Apart from a newline added at the end of the file, nothing else was changed. (This note was made more precise later on 2026-12-26.) SHA-256 of the original report: `88b0ebb557c2e6d96a4279e1893b8e5b18bdab6a205d74d469d58f56112c9541`.

**Verdict — PROVED: the requested mathematical statements are CORRECT.** I found no mathematical GAP or WRONG step in Theorem 1, Proposition 4, Lemmas 5–7, the critical-set argument, the cases of Section 4, or Corollary 3.

**COMPUTED:** Independent programs confirm Theorem 2 for every tree \(H\) with at most eight vertices. Explicit examples below reach Cases 2a and 2c with genuinely minimal critical sets.

**CONJECTURED:** Strict inequality for every connected non-complete base graph \(H\) remains unproved here. Nevertheless, a general radius bound and exhaustive computation verify it for **every connected non-complete \(H\) with at most ten vertices**.

The reviewed manuscript is version 1, dated 2026-12-26, with SHA-256
`8edf2a89bf390d85954f5eff780e894726ab1b4ccd1250cfa27c1568eb266d8b`.
Line numbers below refer to that version.

Independence limitation: I read the complete manuscript before finishing all rederivations, so the proof review did not fully follow the derive-before-reading protocol. I did not read or run the author’s `verify.py` or `graphs.cpp`; the computational implementations below were written independently from the definitions.

## 1. Proof audit

All judgments in this section are **PROVED**.

| Lines | Claim or step | Judgment and justification |
|---|---|---|
| 15 | Every corona is well-covered. | **CORRECT.** An independent set contains at most one endpoint of each pendant edge. A maximal independent set contains at least one, because otherwise the pendant endpoint could be added. Thus every maximal independent set has exactly \(|V(H)|\) vertices. |
| 17 | The source problem and diameter-two result. | **CORRECT.** Problem 6.3 asks for an equality characterization and specifically asks about well-covered graphs. Corollary 6.2 assumes that the well-covered graph itself has diameter two. The manuscript preserves this distinction. [Source version](https://arxiv.org/html/2409.00697v2). |
| 35–39 | Extending an initial order; corona distances; pendant vertices first. | **CORRECT.** Appending vertices cannot change earlier greedy colors. The distance formulas follow from the pendant edges. Processing all added pendant vertices first gives them color 1 and blocks color 1 at every original vertex. |
| 41 | \(\Gamma_\rho(H\circ K_1)\le |V(H)|+1\). | **CORRECT.** The final color-1 class of a greedy coloring is a maximal independent set, hence has exactly \(|V(H)|\) vertices. Every smaller color than the maximum must occur. Only \(|V(H)|\) vertices remain for colors at least 2. |
| 19–23, 43 | Theorem 1: the star-corona formulas. | **CORRECT.** The proposed color-1 class is independent, and the vertices assigned color 3 have pairwise distance 4. A two-color packing coloring of the displayed \(P_4\) would have to alternate, forcing two color-2 vertices to have distance 2. For the greedy lower bound, the original star vertices have pairwise distances at most 2 and consequently receive distinct colors \(2,\ldots,m+2\). Line 41 supplies the matching upper bound. Part (a) is exactly \(m=2\). |
| 45 | \(\Gamma_\rho(H\circ K_1)=n+1\) when \(\operatorname{diam}(H)\le2\). | **CORRECT.** After the pendant vertices, every previously used color at least 2 blocks every remaining original vertex. |
| 47 | Proposition 4 for complete \(H\). | **CORRECT.** A coloring using at most \(n\) colors must assign all \(n\) colors distinctly to the original clique. The pendant vertex attached to its color-1 vertex cannot receive color 1, and every alternative color is blocked by its occurrence in the clique at distance at most 2. |
| 49 | Proposition 4 for diameter-two \(H\). | **CORRECT.** The two chosen nonadjacent vertices and the specified pendant vertices form an independent set. The two exceptional pendant vertices have distance 4 and may share color 3. All remaining non-1 colors are used once, with maximum at most \(n\). In fact, this upper-bound construction works for every non-complete \(H\), without a diameter assumption; see Section 4 below. |
| 55 | Definition and monotonicity of \(L\). | **CORRECT.** Restriction of any admissible coloring of \(Y\) gives one of \(X\subseteq Y\). Distances remain those of \(H\). |
| 57–59 | Lemma 5. | **CORRECT.** \(B\cup\{a':a\in A\}\) is independent. Distinct pendant vertices attached to \(B\) have distance at least 4. Their color 3 is excluded from the palette on \(A\), so there is no cross-class conflict. |
| 61 | The \(q=2\) case. | **CORRECT.** Choose a vertex of degree at least two and two neighbors. These three original vertices have pairwise distances at most 2. If processed immediately after the pendant vertices, they receive colors 2, 3 and 4, whereas Lemma 5 gives \(\chi_\rho\le3\). |
| 63 | Existence of \(R\), and colorability after deleting any member. | **CORRECT.** Finiteness gives an inclusion-minimal \(R\) with \(L(R)=q\). Every deletion has \(L<q\), hence admits a coloring in \(S_k\), where \(k\) is the predecessor of \(q\). This includes \(q=4,\ k=2\). |
| 63 | Making the restricted coloring greedy without increasing colors. | **CORRECT.** Process vertices in nondecreasing order of their old colors, using the restricted palette. Inductively, a vertex’s old color remains available: an earlier vertex with a smaller old color cannot have increased to it, while earlier vertices with the same old color satisfy the original packing constraint. Thus no color increases. The resulting coloring has the asserted lower-color blockers. |
| 66–69 | Property (1), for every \(S_k\)-coloring. | **CORRECT.** If a color \(l\in S_k\) had no occurrence within distance \(l\) of \(a\), assigning \(l\) to \(a\) would extend the coloring to \(R\), contradicting \(L(R)=q\). In particular, every color in \(S_k\) occurs. |
| 71–79 | Maximal \(P\), and the final assertion of Lemma 6. | **CORRECT.** Distances within \(B\) are even. Maximality of a set with pairwise distances at least 4 implies that every vertex of \(N\setminus P\) is at distance 2 from \(P\). Membership in \(N\) gives its adjacent color-2 vertex. |
| 77–79 | Colors of \(X_2\) and \(P\) in Lemma 6. | **CORRECT.** \(X_2\) is a 2-packing and therefore receives color 2. Every member of \(P\) has color 2 blocked by an adjacent member of \(X_2\), while mutual distances at least 4 permit all of \(P\) to receive color 3. |
| 79 | Colors of \(X_i\), and the color \(q\) at \(a\). | **CORRECT.** Each relevant \(r\) has a color-2 blocker at distance exactly 2. Its common neighbor with that blocker lies in \(N\), and hence \(r\) is within distance 3 of \(P\). Colors 1, 2 and 3 are blocked. The restricted greedy property blocks all remaining lower colors for \(X_i\), and (1) does so for \(a\). The intended color remains available because its class is a packing; color \(q\) has not yet occurred. |
| 85–89 | The subtree \(T\), its leaves, and equation (2). | **CORRECT.** Every leaf of the minimal subtree spanning \(R\) belongs to \(R\). A diameter endpoint \(a\) is such a leaf. Every path from \(a\) to another member of \(R\) begins with \(ab\), yielding \(d(b,y)=d(a,y)-1\). |
| 91 | Existence and uniqueness of \(x\). | **CORRECT.** Property (1) for color 2 gives \(d(a,x)=2\), since \(a,x\) are distinct members of \(A\). Equation (2) makes \(x\) adjacent to \(b\). Two members of \(X_2\) cannot both be adjacent to \(b\), because their distance would be 2. |
| 91 | At most one non-leaf neighbor of \(b\) in \(T\). | **CORRECT.** Fix the other endpoint \(z\) of a longest \(a\)-path. Any non-leaf branch at \(b\) other than the branch toward \(z\) contains a vertex at distance at least 2 from \(b\). Its path to \(z\) would be longer than the \(a\)-to-\(z\) path. |
| 93 | The case without \(c_0\). | **CORRECT.** Here \(T\) is a star centered at \(b\), and \(R=N_T(b)\). If \(r=|R|\), its pairwise distance-2 vertices need \(r\) distinct palette colors, so \(L(R)=r+2\). A larger \(N_H(b)\) would force \(L(A)>L(R)\); therefore \(R=N_H(b)\). Since \(H\) is not a star, some member \(x\) of \(R\) is not a leaf of \(H\). Choose a different member as \(a\), and assign color 2 to \(x\). This reaches Case 1. “The same role” concerns the distance constraints on \(R\), not an automorphism of the whole graph. |
| 95 | Case 1. | **CORRECT.** Extend \(\{b_2\}\) to a maximal admissible \(P\). Then \(b\notin P\). At \(b\), color 2 is blocked by \(x\), color 3 by \(b_2\), each color \(4,\ldots,k\) by (1) and (2), and color \(q\) by adjacent \(a\). Color 1 is blocked by \(b'\). Thus the first available color is \(q+1\). |
| 97 | Reduction in Case 2. | **CORRECT.** The preceding no-\(c_0\) argument permits the construction to be reselected into Case 1. In the remaining case \(c_0\) exists, is not a leaf, and cannot share color 2 with its distance-2 neighbor \(x\). |
| 99 | Case 2a. | **CORRECT.** The vertex \(c_0\) is unprocessed because it is outside \(R\cup B\). With \(b\in P\), colors 2, 3 and \(q\) are blocked as stated. Every \(y\in X_l\) is either another leaf-neighbor of \(b\), at distance 2 from \(c_0\), or belongs to the unique continuing branch, giving \(d(c_0,y)=d(a,y)-2\). Thus every lower color is blocked. |
| 101 | Case 2b. | **CORRECT.** Taking \(b_1\in P\) excludes \(b\) from \(P\) and blocks color 3 at \(b\). The remaining blockers are exactly those of Case 1. |
| 103–105 | Case 2c: validity of moving color 2 to \(c_0\). | **CORRECT.** If another color-2 vertex were at distance 2 from \(c_0\), its common neighbor with \(c_0\) would belong to \(N\). The hypothesis forces this neighbor to be \(b\), contradicting uniqueness of \(x\) among the color-2 neighbors of \(b\). |
| 106 | Case 2c: validity of moving color \(j\) to \(x\). | **CORRECT.** Any other member of \(X_j\) cannot be a neighbor of \(b\), since it must be farther than \(j\ge4\) from \(c_0\). Its path from \(x\) therefore passes through \(b,c_0\), giving the stated distance increase by 2. |
| 108 | Greedifying the exchanged coloring and returning to Case 1. | **CORRECT.** The new color-2 class is valid, and its vertices are processed first, so \(c_0\) retains color 2. Property (1) applies to the new coloring regardless of recoloring. The color-2 neighbor of \(b\) is uniquely \(c_0\), which has another neighbor. These are precisely the hypotheses of Case 1. |
| 110 | Completion of Theorem 2. | **CORRECT.** For \(q\ge4\), the construction gives \(\Gamma_\rho\ge q+1>q\ge\chi_\rho\). The \(q=2\) and star cases were already settled. |
| 112–114 | Lemma 7: existence of a perfect matching. | **CORRECT.** Both bipartition classes are maximal independent sets and hence have size \(\alpha(G)\). Thus \(|V(G)|=2\alpha(G)\). König’s theorem gives a maximum matching of size \(|V(G)|-\alpha(G)=\alpha(G)\), which is perfect. |
| 114 | Every matching edge has a leaf endpoint. | **CORRECT.** Otherwise the two stated external neighbors are distinct and nonadjacent, by acyclicity. Extend them to a maximal independent set. It omits both endpoints of one matching edge and contains at most one endpoint of every other edge, contradicting its required size. |
| 114 | Removing leaf endpoints yields a corona. | **CORRECT.** The remaining induced graph is nonempty, acyclic and connected: a removed degree-one vertex cannot be internal to a path between retained vertices. Each retained vertex has exactly its selected removed leaf attached to it. |
| 116 | Corollary 3 for trees. | **CORRECT.** The three exceptional paths have the stated values. Lemma 7 and Theorem 2 exclude every other well-covered tree. |
| 118 | Corollary 3 for forests. | **CORRECT.** Both parameters are componentwise maxima. If there is a non-exceptional component, the maximum Grundy value \(M\) is at least 4. Equality for the forest would require a component with packing number \(M\). Its Grundy number is at most \(M\), so that component itself has equality and must be one of the exceptional paths, whose packing numbers are at most 3—a contradiction. |

There is no missing mathematical case. Two useful clarifications would be to spell out the longest-path argument at line 91 and the restricted-palette recoloring argument at line 63. These are expository improvements, not repairs.

## 2. Independent computation on all trees through eight vertices

**COMPUTED.** The program `check.py` generates nonisomorphic trees by attaching a leaf to every vertex of each smaller tree and deduplicating with canonical rooted-tree encodings. The numbers generated are
\[
1,1,1,2,3,6,11,23
\]
for orders \(1,\ldots,8\), respectively.

For each corona, it calculates exact minimum and maximum greedy color counts by enumerating maximal distance packings.

The recurrence is exact for the following reason. In any completed greedy coloring, the vertices of color \(i\) form a maximal \(i\)-packing among vertices not assigned smaller colors. Conversely, any sequence of such maximal packings is realized by processing its classes in increasing color order. The minimum over greedy colorings equals \(\chi_\rho\): processing an optimal packing coloring in increasing original color order and greedifying cannot increase a color. Throughout, distances are those of the **original corona**, not distances in the remaining induced graph.

The exact results are:

| \(|V(H)|\) | Nonisomorphic trees | \((\chi_\rho(H\circ K_1),\Gamma_\rho(H\circ K_1))\): multiplicity |
|---:|---:|---|
| 1 | 1 | \((2,2):1\) |
| 2 | 1 | \((3,3):1\) |
| 3 | 1 | \((3,4):1\) |
| 4 | 2 | \((3,5):1,\ (4,5):1\) |
| 5 | 3 | \((3,6):1,\ (4,6):2\) |
| 6 | 6 | \((3,7):1,\ (4,6):1,\ (4,7):4\) |
| 7 | 11 | \((3,8):1,\ (4,7):3,\ (4,8):7\) |
| 8 | 23 | \((3,9):1,\ (4,8):10,\ (4,9):11,\ (5,8):1\) |

Thus all **46** trees of orders 3–8 satisfy Theorem 2.

The same program checks the coloring of Lemma 5, the \(q=2\) construction, and the critical-set construction. For both choices of bipartition side, it enumerates minimal critical sets, allowable diameter endpoints and greedy restricted colorings. After the prescribed reselection in the no-\(c_0\) branch, it tests compatible maximal choices of \(P\). There were **509 successful Case 1 orders and 152 successful Case 2b orders**, with no failure. Cases 2a and 2c did not occur in this range.

As a separate definition-level check, `witnesses.py` exhausts all \(6!=720\) orders of \(P_3\circ K_1\):

- 312 orders use maximum color 3;
- 408 orders use maximum color 4.

It also checks all maps into \(\{1,2\}\) and into \(\{1,2,3\}\): there are respectively **0** and **5** valid packing colorings.

The outputs are recorded in `trees_run.log`, `trees_results.json` and `witnesses.log`.

## 3. Genuine inputs for Cases 2a and 2c

Both examples below satisfy the manuscript’s full criticality requirement. They are not merely auxiliary sets satisfying (1).

### Case 2a: a fourteen-vertex tree

**COMPUTED criticality; PROVED blocker verification.**

Take the path
\[
0-1-2-3-4-5-6-7-8-9-10,
\]
attach leaves \(11,12\) to vertex \(1\), and attach leaf \(13\) to vertex \(9\). Put
\[
A=\{0,2,4,6,8,10,11,12,13\},\qquad
R=A\setminus\{2\}.
\]

The independent exhaustive coloring check gives
\[
L(A)=L(R)=6,\qquad L(R\setminus\{r\})=5
\quad\text{for every }r\in R.
\]

Choose
\[
a=0,\quad b=1,\quad x=11,\quad c_0=2.
\]
On \(R\setminus\{a\}\), use
\[
X_2=\{6,11,13\},\qquad X_4=\{8,12\},\qquad X_5=\{4,10\}.
\]
This coloring is greedy for the palette \(\{2,4,5\}\), and satisfies (1).

Here
\[
N=\{1,5,7,9\},\qquad P=\{1,7\}.
\]
The set \(P\) is maximal with mutual distances at least 4. Since \(c_0=2\notin R\), this is Case 2a.

After all fourteen added pendant vertices, the following groups receive the indicated colors:

| Original vertices, in order | Greedy color |
|---|---:|
| \(6,11,13\) | 2 |
| \(1,7\) | 3 |
| \(8,12\) | 4 |
| \(4,10\) | 5 |
| \(0\) | 6 |
| \(2\) | 7 |

At the last vertex \(2\), colors \(2,3,4,5,6\) are blocked respectively by vertices \(11,1,12,4,0\), at distances \(2,1,2,2,2\). Its pendant neighbor blocks color 1. Thus its color is exactly \(q+1=7\).

### Case 2c: a ten-vertex tree

**COMPUTED criticality; PROVED exchange and blocker verification.**

Use the edge set
\[
\{02,12,23,34,45,56,67,58,89\}.
\]
Set
\[
A=R=\{0,1,3,5,7,9\}.
\]
The exhaustive coloring check gives
\[
L(A)=6,\qquad L(A\setminus\{r\})=5
\quad\text{for every }r\in A.
\]

Choose
\[
a=0,\quad b=2,\quad x=1,\quad c_0=3,
\]
and initially color
\[
X_2=\{1,7,9\},\qquad X_4=\{3\},\qquad X_5=\{5\}.
\]

Initially \(N=\{2,6,8\}\). The only neighbor of \(c_0=3\) other than \(b=2\) is vertex \(4\), which is outside \(N\). Hence this is genuinely Case 2c.

Exchange the colors of vertices \(1\) and \(3\). The resulting coloring is already greedy:
\[
X_2=\{3,7,9\},\qquad X_4=\{1\},\qquad X_5=\{5\}.
\]
Now \(N=\{2,4,6,8\}\), and \(P=\{4\}\) is maximal. After all ten added pendant vertices, process
\[
3,7,9;\quad4;\quad1;\quad5;\quad0;\quad2.
\]
The corresponding colors are
\[
2,2,2;\quad3;\quad4;\quad5;\quad6;\quad7.
\]

Thus the swap and return to Case 1 work exactly as claimed. These two deterministic fixtures should be added to the manuscript’s verification suite.

## 4. The proposed extension to all connected non-complete bases

**PROVED partial result.** Proposition 4 extends from diameter-two bases to all bases of radius at most two:

> If \(H\) is connected and non-complete, has \(n\) vertices, and has radius at most two, then
> \[
> \chi_\rho(H\circ K_1)\le n<n+1=\Gamma_\rho(H\circ K_1).
> \]

First, the upper bound
\[
\chi_\rho(H\circ K_1)\le n
\]
holds for **every** non-complete \(H\). Choose nonadjacent \(p,q\). Give color 1 to \(p,q\) and to all added pendant vertices except \(p',q'\); give color 3 to \(p',q'\); give distinct colors from
\[
2,4,5,\ldots,n
\]
to the other original vertices. Since
\[
d(p',q')=d_H(p,q)+2\ge4,
\]
this is valid.

Now suppose \(H\) has a vertex \(u\) of eccentricity at most two. Choose a neighbor \(v\). Start with all added pendant vertices, then \(u,v\), then all other original vertices. The first two original colors are 2 and 3. Every remaining original vertex is within distance 2 of \(u\) and within distance 3 of \(v\). Moreover, \(\operatorname{diam}(H)\le4\), so every already used color at least 4 blocks every remaining original vertex. Consequently the original vertices receive all colors \(2,\ldots,n+1\). The universal corona upper bound gives equality for \(\Gamma_\rho\).

**COMPUTED exhaustive search.** I used the connected graph catalogs supplied by Brendan McKay. Their listed counts are 11,117, 261,080 and 11,716,571 for orders 8, 9 and 10. [Catalog and downloads](https://users.cecs.anu.edu.au/~bdm/data/graphs.html).

For each non-complete graph, bases of radius at most two were handled by the preceding proof. For every remaining base, both corona parameters were computed exactly.

| \(|V(H)|\) | Connected bases | Complete | Non-complete, radius \(\le2\) | Exact searches, radius \(\ge3\) | Counterexamples |
|---:|---:|---:|---:|---:|---:|
| 6 | 112 | 1 | 109 | 2 | 0 |
| 7 | 853 | 1 | 837 | 15 | 0 |
| 8 | 11,117 | 1 | 10,907 | 209 | 0 |
| 9 | 261,080 | 1 | 257,863 | 3,216 | 0 |
| 10 | 11,716,571 | 1 | 11,641,628 | 74,942 | 0 |

Every connected graph of order at most five has radius at most two: take a center of a spanning tree. Thus the proof and computations together establish the proposed strict inequality for **every connected non-complete base of order at most ten**.

The exact results for the 74,942 radius-at-least-three bases of order ten were:

| \(\chi_\rho\) | \(\Gamma_\rho\) | Number of bases |
|---:|---:|---:|
| 4 | 9 | 13 |
| 4 | 10 | 235 |
| 5 | 9 | 68 |
| 5 | 10 | 8,789 |
| 6 | 9 | 5 |
| 6 | 10 | 44,544 |
| 7 | 10 | 21,022 |
| 8 | 10 | 266 |

The Python implementation is `search_general.py`. A separate C++ implementation, `general.cpp`, enumerates the possible color-1 classes through independent subsets of \(H\), then applies the maximal-packing recurrence. The Python and C++ implementations agree on every exact result for the 209 exceptional eight-vertex bases. The nine-vertex exhaustive run used Python; the ten-vertex run used C++.

The ten-vertex run finished successfully in **109.141 seconds**, reported a maximum of **14,449 memoized states**, and reported peak resident memory of **2,654,208 bytes**. The nine-vertex Python run took **72.248 seconds**. Computations were run sequentially, and every computation finished below five minutes.

**CONJECTURED general statement.** No proof for arbitrary connected non-complete \(H\) was obtained. The manuscript should retain the unrestricted statement as an open question or conjecture, supported by the radius result and exhaustive verification through order ten.

## 5. Prior-work search and editorial recommendations

**COMPUTED search observations.** Searches were conducted on 2026-12-26; the review was finalized at **11:22:23 JST**. The following are observations about the searched indexes, not a proof of novelty.

| Source | Queries and outcome |
|---|---|
| DataCite API | `"Grundy packing"` returned one record, the source paper. `"packing chromatic" AND "well-covered"` returned zero. `"Grundy" AND "corona"` returned six unrelated solar-physics records. Responses are saved in `datacite_grundy.json`, `datacite_wellcovered.json` and `datacite_corona.json`. |
| Zenodo API | `"Grundy packing"` and `"packing chromatic" AND "well-covered"` each returned zero records. Responses are saved in `zenodo_grundy25.json` and `zenodo_wellcovered.json`. |
| arXiv API | The combined query `all:"Grundy packing" OR (all:"packing chromatic" AND all:"well-covered")` returned only arXiv:2409.00697v2. The response is saved in `arxiv_topics.xml`. |
| GitHub code search | Global `"Grundy packing"` results were bibliographic references, RSS records or unrelated audit notes; none supplied this result. Searches restricted to `the-omega-institute/trureturing` for the source identifier and the relevant combined terminology found no answer. |
| Left to Solve pull requests | Searches in `lefttosolve2/open-math-agents` for `"2409.00697"`, `"packing" "Grundy"` and `"well-covered" "packing"` returned no matching pull requests. |
| Web topic searches | Searches combined “Grundy packing,” “well-covered,” “well covered,” “corona,” and “coronas.” No earlier answer was located. A web-indexed OEIS search located no relevant entry; this was not an exhaustive native OEIS audit. |

The source problem and published bibliographic information are correctly identified. [Gözüpek–Peterin](https://doi.org/10.1016/j.dam.2025.03.024).

The nearby literature cited in the draft is relevant:

- [LBS](https://arxiv.org/abs/1506.07248) states in its abstract that it determines packing chromatic numbers of generalized coronas of paths and cycles. I checked the abstract, not its full proofs.
- [TG](https://arxiv.org/html/2605.16680v2) states the caterpillar-corona bound in Proposition 4 and the star-corona value in the proof of Corollary 1. The accessible text has no occurrences of “Grundy” or “well-covered.”
- The Ravindra attribution and the 1977 bibliographic details have secondary corroboration, including a presentation explicitly stating the tree-corona characterization. I did not open the original 1977 article. The manuscript’s complete proof of Lemma 7 removes any mathematical dependence on that attribution. [Secondary corroboration](https://grahameerskine.co.uk/OU/Slides/Dettlaff.pdf).

I did not independently reproduce the six-OpenAlex/five-Semantic-Scholar citation counts at line 134. They should remain described as the authors’ dated search observations.

**Abstract.** The existing mathematical wording is supported. It correctly gives a negative answer to the well-covered part of the source problem without claiming to characterize equality for all graphs. If the additional radius proposition and the new computations are incorporated, the following replacement is suitable:

> We study equality between the packing chromatic number and the Grundy packing chromatic number. We give a negative answer to the question whether equality holds for every well-covered graph. For the corona of \(K_{1,m}\), \(m\ge2\), the two parameters are respectively \(3\) and \(m+2\), so their difference is unbounded even on well-covered trees of diameter four. More generally, we prove that \(\Gamma_\rho(H\circ K_1)>\chi_\rho(H\circ K_1)\) whenever \(H\) is a tree with at least three vertices. Consequently, the well-covered trees with equality are exactly \(P_1,P_2,P_4\); a well-covered forest has equality exactly when every component is one of these paths. Strict inequality also holds for every connected non-complete base graph of radius at most two. This bound and exhaustive computation verify strict inequality for every connected non-complete base graph with at most ten vertices. The corresponding assertion for arbitrary connected non-complete bases remains open.

**Status and provenance.** Line 5 needs updating after this review. Replace “were not reviewed by another system” with a precise statement that a separate AI referee review has examined the specified claims and that independent computations have been performed. Retain the absence of human peer review and Lean verification.

The phrase **“The first counterexample”** should be qualified as an internal provenance statement, such as **“The initial counterexample obtained in this project.”** Without that qualification it can sound like a priority claim, despite the later disclaimer.

A suitable status paragraph is:

> **Status.** AI-generated research note. The stated tree results and their proofs have received a separate AI referee review, which found no mathematical error. Independent programs verified the claims for all base trees with at most eight vertices and, using a general radius bound together with exact computation, verified strict inequality for all connected non-complete base graphs with at most ten vertices. No result has been formalized in Lean. No human peer review has been performed. Priority and novelty have not been established.

The final integrity checks passed and are recorded in `final_checks.log`. The mathematical recommendation is **accept with minor expository and status updates**.
