# ANS-803 — Smallest counterexample in SCC(2)

**Result: the certified interval is**
\[
\boxed{22\le n_{\min}\le25.}
\]

The exact minimum remains unresolved. No counterexample below 25 was found. The lower bound is **PROVED**, using published domination bounds and the arguments below. The supplied 25-vertex upper bound was **COMPUTED**, with two independent exact verifications.

No novelty is claimed.

**Exact statement.** In arXiv:2401.02765v2, Definition 2.5 defines SCC(2) by
\[
\operatorname{rad}(G)=\operatorname{diam}(G)
=\operatorname{rad}(\overline G)=\operatorname{diam}(\overline G)=2.
\]
Conjecture 2.8 asserts **both**
\[
\gamma(G)\le\lceil\sqrt n\rceil,
\qquad
\gamma(\overline G)\le\lceil\sqrt n\rceil.
\]
The request’s diameter condition is equivalent: a universal vertex in either graph would be isolated in its complement, so both radii must also equal 2. [Original paper, Definitions 2.5 and Conjecture 2.8](https://arxiv.org/pdf/2401.02765)

---

**PROVED — elementary bounds used in the exclusions.**

For every nontrivial graph of diameter 2,
\[
\gamma(G)\le\delta(G).
\tag{1}
\]
Indeed, \(N(v)\) dominates \(G\): every vertex outside \(N[v]\) has a common neighbor with \(v\).

A useful additional bound combines greedy selection with covering the remaining vertices in pairs. Suppose \(t\) vertices have been selected and \(u_t\) vertices remain undominated. Every undominated vertex has all its closed neighborhood among the \(n-t\) unselected vertices. Thus some unselected vertex dominates at least
\[
\left\lceil\frac{(\delta+1)u_t}{n-t}\right\rceil
\]
undominated vertices. Consequently,
\[
u_1\le n-\Delta-1,\qquad
u_{t+1}\le
u_t-\left\lceil\frac{(\delta+1)u_t}{n-t}\right\rceil.
\tag{2}
\]
Any two remaining vertices can be dominated by one vertex, because their distance is at most 2. Hence
\[
\gamma(G)\le t+\left\lceil\frac{u_t}{2}\right\rceil.
\tag{3}
\]

The published minimum-degree bounds used here are
\[
\delta\ge4\Longrightarrow\gamma\le\frac{4n}{11},
\qquad
\delta\ge5\Longrightarrow\gamma\le\frac n3,
\]
and
\[
\delta\ge6\Longrightarrow\gamma\le\frac{127n}{418}.
\]
The first two are stated in [Bujtás, *Domination number of graphs with minimum degree five*](https://arxiv.org/abs/1912.13499); the third is due to [Bujtás and Henning, *On the domination number of graphs with minimum degree six*](https://www.sciencedirect.com/science/article/pii/S0012365X2100162X).

One further published result is needed at orders 16 and 21: Meierling–Volkmann’s bound gives
\[
\gamma(G)\le\lfloor n/4\rfloor
\]
for diameter-2 graphs when \(n=4p,\ p\ge4\), or \(n=4p+1,\ p\ge5\). I used the exact statement reproduced as Theorem 3.3 in [Bujtás–Iršič–Klavžar–Xu, *The domination game played on diameter 2 graphs*](https://arxiv.org/pdf/2009.09760), attributed there to Meierling–Volkmann, Theorem 5. The original 2014 full text was not retrieved.

**PROVED — every order below 22 is excluded.**

| Order \(n\) | Upper bound for \(\gamma(G)\) | Justification |
|---|---:|---|
| \(n\le4\) | \(\le\lceil\sqrt n\rceil\) | Trivial small orders; for connected \(n\ge2\), the smaller bipartition class of a spanning tree dominates |
| \(5\le n\le9\) | \(3\) | If \(\delta\le3\), use (1); otherwise \(\gamma\le4n/11<4\) |
| \(10\le n\le14\) | \(4\) | If \(\delta\le4\), use (1); otherwise \(\gamma\le n/3<5\) |
| \(n=15\) | \(4\) | If \(\delta\ge5\), (2) gives \(u_1\le9,\ u_2\le5,\ u_3\le2\); then use (3) |
| \(n=16\) | \(4\) | Meierling–Volkmann |
| \(17\le n\le19\) | \(5\) | If \(\delta\le5\), use (1); otherwise \(\gamma\le127n/418<6\) |
| \(n=20\) | \(5\) | If \(\delta\ge6\), (2) gives \(u_1\le13,\ u_2\le8,\ u_3\le4\); then use (3) |
| \(n=21\) | \(5\) | Meierling–Volkmann |

These arguments apply separately to \(G\) and \(\overline G\). Therefore no SCC(2) counterexample has fewer than 22 vertices.

**PROVED — restrictions on the unresolved orders.**

Equations (1)–(3) leave only the following degree ranges for the side violating the conjecture:

| Order | Minimum degree \(\delta\) | Possible maximum degree \(\Delta\) |
|---|---:|---:|
| 22 | 6 | \(6,\ldots,9\) |
| 23 | 6 | \(6,\ldots,10\) |
| 24 | 6 | \(6,\ldots,11\) |
| 24 | 7 | \(7,\ldots,10\) |

For example, at \(n=24,\delta\ge8\), the greedy bounds are
\[
u_1\le15,\quad u_2\le9,\quad u_3\le5,\quad u_4\le2,
\]
giving \(\gamma\le5\). At \(n=23,\delta=7,\Delta\ge8\), they give \(14,8,4\), again yielding \(\gamma\le5\). The remaining possibility, a 7-regular graph on 23 vertices, violates the handshake lemma.

The maximum-degree cutoffs follow similarly. For instance, at \(n=24,\delta=6,\Delta\ge12\), the bounds \(11,7,4\) give \(\gamma\le5\).

Every remaining counterexample would have **exactly \(\gamma=6\)**. This follows directly from (1) when \(\delta=6\); for \(n=24,\delta=7\), the bounds \(16,10,6\) give \(\gamma\le6\).

**PROVED — no strongly regular counterexample exists below 25.**

Only the degree ranges above need consideration. Strongly regular parameters satisfy
\[
k(k-\lambda-1)=(n-k-1)\mu.
\tag{4}
\]

At \(n=23,k=6\), and at \(n=24,k=6\) or \(7\), equation (4) admits no positive integer \(\mu\) with \(0\le\lambda<k\).

At \(n=22,k=6\), its only possibility is
\[
(n,k,\lambda,\mu)=(22,6,0,2).
\]
The two nonprincipal eigenvalues would be \(-1\pm\sqrt5\). If their multiplicities are integers \(f,g\), then \(f+g=21\), while the trace condition requires
\[
0=6-f-g+(f-g)\sqrt5=-15+(f-g)\sqrt5,
\]
which is impossible. Thus the strongly regular family is excluded without relying on a catalogue.

---

**COMPUTED — the supplied 25-vertex counterexample was independently confirmed.**

Using labels \(5b+x\), I reconstructed the graph from the supplied triples:
```text
(2,4,4) (2,3,2) (1,3,4) (1,3,1) (2,4,0)
(1,4,4) (2,3,3) (0,0,1) (0,4,3) (0,3,2)
(1,1,1) (0,3,4) (1,4,1) (2,2,2) (0,4,1)
```

Two independently implemented programs agreed on:

| Quantity | Result |
|---|---:|
| Vertices | 25 |
| Edges | 75 |
| Degree of every vertex | 6 |
| Diameter of \(G\) | 2 |
| Diameter of \(\overline G\) | 2 |
| Dominating 5-subsets among \(\binom{25}{5}=53,130\) subsets | 0 |
| Dominating 6-subsets among \(\binom{25}{6}=177,100\) subsets | 2,105 |

One minimum dominating set is
\[
\{0,1,2,15,17,21\}.
\]
Hence \(\gamma(G)=6>5=\lceil\sqrt{25}\rceil\).

The Python verifier uses explicit sets, BFS, and `itertools.combinations`. The C++ verifier reconstructs the triples independently and uses integer masks and a separate subset enumeration. Its domination value was also checked by recursive subset search.

**COMPUTED — exhaustive circulant and vertex-transitive searches.**

Every inverse-closed connection set of \(C_n\) was enumerated for
\[
5\le n\le25,
\]
with \(2^{\lfloor n/2\rfloor}\) specifications per order. No counterexample was found. A second program independently generated the circulants and checked them using BFS and an unrestricted set-cover search.

For the unresolved orders, I downloaded the complete Royle–Holt vertex-transitive catalogues, verified their archive MD5 checksums against the dataset metadata, and checked every entry. Orders 16 and 25 were also checked. The source is [Royle–Holt, *Vertex-transitive Graphs On Fewer Than 48 Vertices*](https://zenodo.org/records/4010122).

| Order | Catalogue entries | SCC(2) entries | Upper bound on \(\gamma\) verified by both programs |
|---|---:|---:|---:|
| 16 | 286 | 132 | 4 |
| 22 | 816 | 458 | 4 |
| 23 | 188 | 118 | 4 |
| 24 | 15,506 | 10,518 | 5 |
| 25 | 464 | 322 | 5 |

The second domination checker uses no vertex-transitivity assumption.

Combined with the theoretical exclusions below 22, this excludes **every vertex-transitive counterexample below 25**, subject to the published catalogue’s completeness. It therefore also excludes every Cayley graph below 25, including nonabelian Cayley graphs.

**COMPUTED — exhaustive two-block circulant searches.**

I enumerated every graph on
\[
\{0,1\}\times\mathbb Z_m
\]
invariant under simultaneous translation in the second coordinate. Each block has an independently chosen inverse-closed internal connection set; the cross-block connection set is arbitrary.

There are \(2^{\,2\lfloor m/2\rfloor+m}\) specifications. Both independent programs enumerated the entire specification space:

| Order | Block size \(m\) | Specifications | SCC(2) cases remaining after proved degree/greedy pruning | Counterexamples |
|---|---:|---:|---:|---:|
| 22 | 11 | 2,097,152 | 22,550 | 0 |
| 24 | 12 | 16,777,216 | 448,248 | 0 |

The first program uses subset enumeration and translations within the blocks. The second regenerates adjacency independently and branches on an undominated vertex, without symmetry reduction. All final counts agree.

An intermediate discrepancy was traced to one program failing to apply the immediate \(\gamma=1\) bound when a universal vertex was present. Correcting that redundant-search issue made the intermediate counts agree as well; the SCC(2) counts and counterexample decisions were unchanged.

**COMPUTED — nonexhaustive local searches.**

I also ran single-edge and degree-preserving switch searches, starting from induced subgraphs of the supplied graph, perturbed best states, and random graphs.

| Order | Evaluated proposals | Counterexamples found |
|---|---:|---:|
| 22 | 2,411,851 | 0 |
| 23 | 2,647,733 | 0 |
| 24 | 8,596,618 | 0 |

These are proposal counts, not counts of distinct graphs.

Additional 24-vertex block searches used \(3\times8\), \(4\times6\), and \(6\times4\) block structures, totaling 704,266 orbit-move proposals. These searches were **not exhaustive**.

The best saved 24-vertex candidate is 6-regular, has both diameters equal to 2, and has exactly 16 dominating 5-subsets. Independent enumeration confirmed this count. Its domination number is 5: a dominating 4-set would extend to at least \(24-4=20\) distinct dominating 5-sets.

All searches ran serially. Individual heuristic runs lasted 60–110 seconds.

---

**Verification and remaining gap.**

The working directory contains the programs, downloaded catalogues, graph certificates, and logs. The principal files are:

- `exact.py` and `verify25.cpp`: independent verification of the supplied graph.
- `scan.cpp` and `check_census.py`: circulant and catalogue checks.
- `blockscan.cpp` and `check_blocks.cpp`: independent exhaustive two-block searches.
- `bounds.py`: exact arithmetic for the degree restrictions.
- `local.cpp`, `local_flip.cpp`, and `orbits.cpp`: heuristic searches.
- `final_audit.py`, `final_audit.log`, and `identities.json`: result comparisons and file identities.

The final audit reported:
```text
ALL EXACT COMPARISONS PASSED
```

Literature and indexed prior-work searches were performed on **2026-12-26 JST**, including the arXiv identifier with “counterexample,” and relevant domination/diameter terms restricted to OEIS, `the-omega-institute/trureturing`, and Left to Solve pull requests. No directly relevant smaller example was located through those searches; this does not establish priority.

**The unresolved cases are general, non-vertex-transitive graphs on 22, 23, or 24 vertices in the degree ranges listed above.** They have not been exhaustively enumerated. Consequently, neither \(n_{\min}=25\) nor exclusion of any of those three orders is proved. The final established interval remains
\[
\boxed{22\le n_{\min}\le25}.
\]

---

*Editorial note (2026-12-26; added on publication, not part of the report).* The report was written before the text of [AMR-2026-097](../papers/graph-order-25-domination-self-centred/paper.md); its author was given the graph with 25 vertices, but not the proof in Section 4. Its results are used in the last part of Section 4. Claude confirmed the ranges of degrees and the case of two circulant blocks with other programs, and did not repeat the computations with the catalogue. The programs of the report are not included. In this copy the request number in the title is replaced; nothing else was changed. SHA-256 of the original report: `5e9204a1259cc33d55242c8a06e9af37b56d2ecfbdcdffc858f1f27e969b05a3`.
