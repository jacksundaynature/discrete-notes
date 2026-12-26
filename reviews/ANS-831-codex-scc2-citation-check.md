# ANS-831 — Citation check and review

**Verdict:** The 25-vertex example is correct by independent exhaustive computation. Section 4’s proof is correct, including the 5-regular case at order 16. The four Lean definitions faithfully reproduce the specified upstream definitions. **Novelty remains unresolved because I could not obtain Meierling–Volkmann’s full text.** Newton’s exact statements also remain unverified. The attribution notices need an addition.

Reviewed versions:

- `paper.md`: SHA-256 `1ce055a5a153f8c54d4a22f045ac619f1c70fe82aa82747c10be240871207f6b`.
- `lean/SccTwo.lean`: SHA-256 `38144c076e10038dee8a40bc20e28d43c34d41cdbcd200d01d38fbd7b2451871`.

Search and verification date: **2026-12-26**, completed after the clock reading **11:30:37 JST**. This was not a blind review. The independent graph verifier was written from the printed triples without using the submitted verification programs.

## 1. Prior examples and the unresolved Meierling–Volkmann risk

### Meierling–Volkmann: GAP in novelty clearance

The publisher’s volume listing confirms the bibliographic information: *Utilitas Mathematica* **93** (2014), 267–277. The accessible abstract states the diameter-two upper bound \(\gamma(G)\le\lfloor n/4\rfloor\) for \(n\ge24\). Neither establishes whether equality examples at orders 24 or 25 occur in the paper. [Publisher’s listing](https://combinatorialpress.com/um/vol93/); [accessible abstract](https://www.researchgate.net/publication/266227049_Nordhaus-Gaddum_bounds_for_domination_sums_of_graphs_with_minimum_degree_at_least_two_or_three).

I searched the exact title, author names, publication details, and combinations with “example,” “sharp,” “24,” and “25,” including publisher, university-repository, and secondary-source results. I obtained a later paper quoting Theorem 5, but **no full text or identifiable quotation of an MV example**.

Consequently:

- I found no citable prior 24- or 25-vertex example with diameter 2 and ordinary domination number 6.
- I cannot conclude that MV contains no such example.
- The warnings at `paper.md:5,79,95` should remain. The example should not be described as the first such small example.

### Other sources and graph families

| Source or family | Finding |
|---|---|
| Arumugam–Hegde–Kulamarva | No matching 24- or 25-vertex example appears in the inspected arXiv v2. |
| Clark–Dunning | The finite table concerns orders at most 16. Its reproduction in Clark–Suen–Dunning, Table 1, p. 2, confirms the unresolved upper-bound entry at \((n,\delta)=(16,5)\). This table supplies no 24- or 25-vertex example. [Table reproduction](https://www.kurims.kyoto-u.ac.jp/EMIS/journals/EJC/Volume_7/PDF/v7i1r58.pdf#page=2) |
| Al-Yakoob–Tuza | The publisher’s abstract confirms the asymptotic lower bound, but I could not inspect the complete article for examples. Its small-example status remains unverified. |
| Dubickas | The inspected text gives an asymptotic construction for **total** domination, not a stated 24- or 25-vertex example with ordinary domination number 6. A lower bound on total domination cannot simply be substituted for one on ordinary domination. [Article text](https://www.academia.edu/121540501/Graphs_with_Diameter_2_and_Large_Total_Domination_Number) |
| Strongly regular graphs | The classified possibilities at these orders can be excluded, as explained below. |
| Cayley graphs of order 25 | Independently excluded by exhaustive computation over both groups of order 25. |
| Cayley graphs of order 24 | No matching published example was located; I did not exhaustively enumerate this class. |

**Proved deduction from the strongly regular classification.** Brouwer’s table has no primitive strongly regular graph of order 24. At order 25 its possibilities have parameters \((25,8,3,2)\), \((25,12,5,6)\), and \((25,16,9,12)\). The first is the \(5\times5\) lattice graph, dominated by one row of five vertices. For the other two, the paper’s averaging argument gives remaining-vertex bounds \(12,5,2,0\) and \(8,2,0\), respectively. Connected imprimitive strongly regular graphs are complete multipartite graphs and have domination number at most two. Thus none supplies the requested example. [Strongly regular graph table](https://aeb.win.tue.nl/graphs/srg/srgtab1-50.html).

**Numerical exclusion of Cayley graphs of order 25.** Every group of order 25 is isomorphic to \(C_{25}\) or \(C_5\times C_5\). For each group I checked all \(2^{12}=4096\) inverse-closed connection sets excluding the identity.

| Group | Connection sets checked | Graphs of diameter exactly 2 | Largest domination number |
|---|---:|---:|---:|
| \(C_{25}\) | 4096 | 3481 | 5 |
| \(C_5\times C_5\) | 4096 | 3616 | 5 |

These are connection-set counts, without quotienting by graph isomorphism. Transitivity permits restricting the domination search to sets containing the identity. The program is retained as `cayley25_check.py`.

The submitted graph itself is neither strongly regular nor Cayley: my computation found varying common-neighbour counts for nonadjacent pairs and automorphism orbits of sizes \(10,5,10\).

## 2. Citation and quotation checks

### Conjecture 2.8 — CORRECT

`paper.md:13–15` and `SccTwo.lean:41–47` accurately state Conjecture 2.8 of arXiv:2401.02765v2:

\[
G\in SCC(2)\Longrightarrow
\gamma(G),\gamma(\overline G)\le\lceil\sqrt n\rceil.
\]

The bound is **not** \(\lfloor n/5\rfloor\). Definition 2.5 requires radius and diameter two in both complementary graphs. The conjecture appears on printed p. 7. [AHK, arXiv v2](https://arxiv.org/pdf/2401.02765v2).

### Meierling–Volkmann, Theorem 5 — CORRECT as a secondary quotation

The accessible revised Bujtás–Iršič–Klavžar–Xu preprint states, as **Theorem 3.3, printed p. 8**, citing “[20, Theorem 5]”: writing \(n=4p+r\), the bound \(\gamma(G)\le p=\lfloor n/4\rfloor\) holds for diameter-two graphs when

\[
(r=0,\ p\ge4),\qquad
(r=1,\ p\ge5),\qquad
(r\in\{2,3\},\ p\ge6).
\]

Thus the applications to \(n=16\) and \(n=21\) in `paper.md:75` are correct. This also covers \(n=20\) and all \(n\ge24\). I verified the quotation, not MV’s original proof. [Accessible revised preprint](https://users.fmf.uni-lj.si/klavzar/preprints/diam2-arXiv-revised.pdf).

### Al-Yakoob–Tuza lower bound — CORRECT; Newton quotation unverified

The publisher’s abstract independently confirms existence of diameter-two graphs with

\[
\gamma(G)\ge
\left(\frac1{2\sqrt2}+o(1)\right)\sqrt{n\log n}.
\]

The paper’s \(1/(2\sqrt2)-o(1)\) formulation expresses the same asymptotic lower-bound content. The logarithm is natural. This supports the mathematical claim at `paper.md:19` without relying solely on Newton. [Al-Yakoob–Tuza, publisher abstract](https://combinatorialpress.com/jcmcc-articles/volume-040/domination-number-of-graphs-with-bounded-diameter/).

**GAP:** I could not retrieve Newton’s [cited Zenodo record](https://doi.org/10.5281/zenodo.24876946), its API record, or its text. Therefore I did not verify:

- Newton’s precise quotation of Al-Yakoob–Tuza;
- the claimed publication date and priority attribution;
- the specific existence result at order \(2^{24}\).

These are unresolved citation checks, not findings that Newton’s claims are false.

**Proved structural implication.** The inference attributed to Newton is valid independently. If \(\operatorname{diam}G=2\) and \(\gamma(G)>2\), then \(G\) has no universal vertex, so its radius is two. For an edge \(uv\) of \(G\), the pair \(\{u,v\}\) fails to dominate; hence some vertex is adjacent in the complement to both \(u\) and \(v\). Nonedges of \(G\) are already complement edges. Therefore the complement has diameter at most two. It has no universal vertex because \(G\) has no isolated vertex. Thus \(G\in SCC(2)\).

Together with the asymptotic lower bound, this proves the existence of counterexamples for all sufficiently large orders.

### Henning–Yeo — CORRECT constants; specify the random model

The abstract confirms the stated constants for

\[
p=(1+\varepsilon')\sqrt{2\ln n/n},
\qquad 0<\varepsilon'<\varepsilon,
\]

with the inequalities holding for almost every graph in \(G(n,p)\). The wording at `paper.md:19` should specify this model rather than suggest arbitrary random diameter-two graphs.

Complete reference: *Utilitas Mathematica* **94** (2014), 315–328. [Institutional publication record and abstract](https://portal.findresearcher.sdu.dk/en/publications/the-domination-number-of-a-random-graph/).

## 3. Section 4: line-by-line review

**Proposition 2: CORRECT, using Reed’s cited theorem.** The proof actually establishes the asserted bound for every diameter-two graph of order at most 20.

| Lines | Verdict | Check |
|---|---|---|
| 46–48 | **CORRECT** | Complement closure reduces the SCC(2) statement to one graph. Since domination number is integral, failure means \(\gamma\ge k+1\). |
| 50, neighbourhood argument | **CORRECT** | Every vertex at distance two from \(v\) has a neighbour in \(N(v)\); vertices in \(N(v)\) dominate themselves, and \(v\) has a neighbour. Hence \(\gamma\le\delta\). |
| 50, \(n\le5\) | **CORRECT** | The degree requirement is impossible or forces completeness; neither permits diameter exactly two. |
| 52 | **CORRECT** | Distance at most two is equivalent to intersection of the two closed neighbourhoods. A point of intersection dominates both vertices. |
| 54 | **CORRECT** | Chosen vertices contribute zero. Double-counting incidences with \(U\) gives \(\sum_{u\in U}(\deg u+1)\), so the ceiling average is valid. A vertex covering nonempty \(U\) is necessarily unchosen. |
| 56, degree reduction | **CORRECT** | Smaller degree lower bounds and a smaller starting maximum degree weaken the guarantee. If \(n(k+1)\) is odd, a \((k+1)\)-regular graph is impossible by the degree-sum parity condition. |
| 58–67 | **CORRECT — numerical arithmetic reproduced** | Every displayed sequence agrees with my independent recurrence calculation. |
| 69 | **CORRECT** | The only exceptional degree pair is \((5,5)\). The short hand calculation below removes reliance on enumerating degree pairs. |
| 71, sum \(60\) and first branch | **CORRECT** | Each of the ten vertices of \(U\) lies in six closed neighbourhoods. If a second choice covers at least five, at most five remain; the next choice leaves at most two. |
| 71, equality branch | **CORRECT** | Fifteen integers at most four summing to 60 are all four. For \(u\in U\), one of those four is \(u\), leaving exactly three neighbours inside \(U\). |
| 71, Reed and conclusion | **CORRECT** | Reed’s bound applies to minimum degree at least three; \(G[U]\) has a dominating set of size at most \(\lfloor30/8\rfloor=3\). Adding \(v\) dominates \(G\). |

The recurrence used to reproduce the table was

\[
u_1=n-\Delta-1,\qquad
u_{j+1}=u_j-
\max\left\{
\left\lceil\frac{u_j(\delta+1)}{n-j}\right\rceil,
\min(2,u_j)
\right\}.
\]

### Hand replacement for line 69

Under the contradiction assumption at \(n=16\), \(\delta\ge5\).

- If \(\delta\ge6\), start with \(u_1\le9\). Successive bounds are \(9,4,2,0\), using at most four vertices.
- If \(\delta=5\) and \(\Delta\ge6\), successive bounds are \(9,5,2,0\).
- The only remaining case is \(\delta=\Delta=5\).

### Expanded verification of the 5-regular case

Fix \(v\) and put \(U=V(G)\setminus N[v]\), so \(|U|=10\). Then

\[
\sum_{w\ne v}|N[w]\cap U|=10\cdot6=60.
\]

If one term is at least five, choose that \(w\). A third vertex leaves at most

\[
5-\left\lceil\frac{5\cdot6}{14}\right\rceil=2
\]

vertices undominated; one fourth vertex dominates those.

Otherwise every term equals four. Thus \(G[U]\) is cubic on ten vertices. Reed gives a dominating set of at most three vertices in \(G[U]\); together with \(v\), it dominates \(G\).

No connectedness assumption on \(G[U]\) is needed. The minimum-degree formulation of Reed’s theorem is also explicitly quoted as Theorem 3 in this later paper. [Henning–Yeo, “On the domination number of graphs with minimum degree six”](https://www.sciencedirect.com/science/article/pii/S0012365X2100162X).

### Lines 73–75

- **Line 73: CORRECT, with a wording clarification.** The Clark–Dunning table leaves the minimum-degree-five entry at order 16 unresolved; the reduction specifically to **5-regular** graphs comes from the additional greedy argument.
- **Line 75: CORRECT using the verified secondary quotation.** Proposition 2 and the quoted MV bound at \(n=21\), together with the verified example, give \(22\le n_{\min}\le25\). They do not determine which order is least.

## 4. Lean fidelity and notices

### Definitions — CORRECT

I fetched the files at the exact commits in `lean/README.md:22` and compared the definition bodies mechanically, ignoring whitespace and `@[expose]`.

| Local definition | Upstream source | Result |
|---|---|---|
| `IsDominatingSet`, lines 25–26 | `formal-papers`, `Domination/Basic.lean` | Identical |
| `dominationNumber`, lines 31–32 | Same | Identical |
| `IsCompSelfCentered`, lines 36–37 | `formal-papers`, `Domination/Bounds.lean` | Identical |
| `SccTwoDominationConjecture`, lines 44–47 | `formal-papers-2024`, `SufficiencyAndDecision.lean` | Identical |

Sources: [Basic.lean](https://github.com/google-deepmind/formal-papers/blob/a83cc06f548cf3e81555fba2de928e8d66fbe8e5/PaperLib/Combinatorics/Domination/Basic.lean), [Bounds.lean](https://github.com/google-deepmind/formal-papers/blob/a83cc06f548cf3e81555fba2de928e8d66fbe8e5/PaperLib/Combinatorics/Domination/Bounds.lean), [SufficiencyAndDecision.lean](https://github.com/google-deepmind/formal-papers-2024/blob/386f845dce130a8604f86e8df99303918c544a9f/arxiv/2401.02765/Papers/arxiv_2401_02765/SufficiencyAndDecision.lean).

For finite graphs these definitions have the intended meanings. In particular, equality of extended diameter to two excludes disconnected graphs.

### Graph and final theorems — CORRECT by source inspection

- Lines 132–135 specify order 25 and bound 5.
- Lines 138–169 match all 25 closed neighbourhoods reconstructed independently from the paper, under the numbering \(5b+x\).
- Lines 181–184 define the intended undirected, loopless graph.
- Lines 189–192 assert SCC(2).
- Lines 194–204 establish domination number exactly six, using the paper’s six-vertex witness.
- Lines 207–211 negate the stated conjecture at order 25.

The lower-bound search has the appropriate soundness conditions: its masks include every genuinely dominated vertex, and its branching lists include every possible coverer of the selected missing vertex. Searching with repeated choices does not invalidate the lower bound.

The file contains no `sorry`, additional axiom declaration, or `native_decide`. **I did not run Lean**, so compilation, printed axiom dependencies, resource usage, and damaged-input controls were not independently verified. The Lean results do not formalize Proposition 2 or the supplementary graph statistics.

### Attribution notices — GAP, readily repairable

The bundled Apache license is **byte-for-byte identical** to the fetched upstream license. Repository attribution, commit identification, and modification disclosure are present.

However, the copied upstream `SufficiencyAndDecision.lean` also contains a source-paper attribution notice recording the original authors’ copyright, CC BY 4.0 license, warranty disclaimer, adaptation, and non-endorsement statement. The local file does not retain that notice or an equivalent complete notice.

I would therefore **not mark the notices complete**. Preserve the relevant upstream source-paper notice alongside the Google DeepMind attribution, while identifying precisely which definitions were copied and what changed. Apache-2.0 §4(c) requires retention of pertinent attribution notices. [Upstream license](https://github.com/google-deepmind/formal-papers-2024/blob/386f845dce130a8604f86e8df99303918c544a9f/LICENSE).

I found no root `NOTICE` file in either inspected repository, nor one in the upstream paper-project directory.

## 5. Independent recomputation

**Numerical, exhaustive:** `independent_check.py` parses the fifteen triples at `paper.md:26–29`, constructs undirected edges, computes distances by breadth-first search, and enumerates vertex subsets directly.

| Property | Independent result |
|---|---:|
| Vertices | 25 |
| Edges | 75 |
| Degree of every vertex | 6 |
| Eccentricity of every vertex in \(G\) | 2 |
| Eccentricity of every vertex in \(\overline G\) | 2 |
| Triangles | 0 |
| Dominating sets of each size \(0,1,2,3,4,5\) | 0 |
| Dominating sets of size 6 | 2105 |
| Domination number of \(\overline G\) | 2 |
| Dominating pairs in \(\overline G\) | 75 |
| Automorphisms | 20 |

All \(\binom{25}{5}=53130\) five-element subsets were checked. The printed witness becomes

\[
\{0,1,2,15,17,21\}
\]

and dominates all vertices. The pair \(\{0,1\}\) dominates the complement, while no singleton does.

Thus **Theorem 1 is CORRECT by exhaustive computation**:

\[
G\in SCC(2),\qquad
\gamma(G)=6>5=\lceil\sqrt{25}\rceil.
\]

The supplied `run_checks.sh` also finished with exit status zero, including the supplied LRAT checker’s 1016-step verification and its damaged-certificate control. That is an additional reproduction using the supplied checker, not an independent audit of that checker.

## 6. Search limits and recommended revisions

Additional prior-work searches included:

- GitHub code and issues in `the-omega-institute/trureturing` for `2401.02765`: no matches returned.
- Left to Solve pull requests for that identifier: five results, including submissions describing AHK Theorem 2.1; none supplied an identified SCC(2) counterexample.
- OEIS-directed web searches combining domination, diameter two, and order 25: no relevant matching example located.

These searches do not certify novelty. Direct shell downloads were blocked by unavailable DNS/network access; several web retrievals also failed. I did not bypass those restrictions.

Recommended changes are:

1. **Retain the unresolved MV warning.**
2. **Treat Newton’s exact citation and \(2^{24}\) assertion as unverified by this review.**
3. Cite the Al-Yakoob–Tuza publisher abstract directly for the independently corroborated lower bound.
4. Replace line 69’s degree-pair program reference with the short hand calculation above.
5. Specify Henning–Yeo’s random model and complete its reference.
6. Restore the pertinent upstream source-paper attribution notice.

No mathematical correction to Theorem 1 or Proposition 2 is required by this review.

---

*Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-097](../papers/graph-order-25-domination-self-centred/paper.md); its line numbers and checksums refer to that draft. All six recommended changes were made; for Newton's record, which the reviewer could not open, the paper says that Claude read it and that nobody else has checked the account. The results of ANS-803 and the Cayley graphs of order 25 were added to Section 4. These changes were not reviewed again. The notices in the head of the Lean file were added afterwards; its code is unchanged. The programs of the report are not included. In this copy the request number in the title is replaced; nothing else was changed. SHA-256 of the original report: `324d90d24736070843c91e74da77def680ba9fc8df9655996531f8da3f8c7548`.
