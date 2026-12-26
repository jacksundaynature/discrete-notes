# Referee report on report 122 — Coning preserves circuits in the generic cofactor matroids

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-122](../papers/coning-cofactor-circuits/paper.md); the line numbers refer to it. The corrections it asks for were made afterwards and not reviewed again: the hypotheses of a lemma of the source, the word "non-zero" for the stresses in the proof, the remarks on two gaps in the source, and the separation of the known part from the new step. The programs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `0b7b66ee76dec0c6924ee3f36e9e969fcbe8b59ad247da61db291f984722a127`.

**Verdict — Theorem 1 and Corollary 2 are CORRECT.** Theorem 1 answers the cofactor question in §4.1, with the necessary convention about isolated vertices. Lemma 2 is correct as written. The theorem proof should specify **nonzero** stresses on lines 57 and 59. **Line 67 is WRONG as a statement about an arbitrary matroid** and needs the hypotheses of the source’s Lemma 3.3. Those hypotheses hold in Corollary 2.

I checked the frozen version against its checksum manifest. Line numbers below refer to `paper.md` unless marked **DV**, which refers to `main.tex` of Dewar and Vermant. I independently wrote and ran the finite-field test before inspecting the report’s computational results.

| Result | Lines | Verdict | Evidence |
|---|---:|---|---|
| Definitions and interpretation of the question | 9, 13–21 | **CORRECT** | PROVED, with the source’s indexing typo and circuit convention discussed below |
| Lemma 1 and rank formula | 25–43, 63 | **CORRECT** | PROVED |
| Lemma 2 | 45–53 | **CORRECT** | PROVED |
| Theorem 1 | 19, 55–61 | **CORRECT** | PROVED, with a minor quantifier correction on lines 57 and 59 |
| General assertion about removing bases | 67 | **WRONG** as quantified | Counterexample and replacement below |
| Corollary 2 | 69–73 | **CORRECT** | PROVED, including checks of the two inputs from DV |
| Small-graph counts | 79 | **CORRECT** | COMPUTED independently |
| Historical discussion | 88–90 | **CORRECT** on the scope of Whiteley’s result | Bibliographic search incomplete. No priority conclusion |

## 1. Source text and scope of the answer

The latest version I could verify was **v1, submitted 8 October 2026**. The saved arXiv submission history lists only v1, and the indexed records I found also identify v1. I read the local arXiv source. Direct live retrieval of the arXiv version history failed, so I could not independently exclude a later unindexed revision. [Dewar and Vermant, *Constructing pathological symmetric abstract rigidity matroids*](https://arxiv.org/abs/2610.12036) · [Versioned source](https://arxiv.org/src/2610.12036v1)

### Verbatim passages

These are transcriptions from the source TeX, with formatting commands rendered and citation keys retained where relevant.

**§4.1, DV 1005.** The question appears as a statement of what is unknown.

> However, it is currently not known whether coning preserves circuits for cofactor matroids (although coning does preserve independence for cofactor matroids \cite[Thm 11.3.3]{Whiteley1996}), and so we cannot extend the result into values of \(d\) where \(\mathcal{R}_{d,n} \neq \mathcal{C}_{d,n}\).

**Cone, §2.1, DV 339.**

> Here we recall that the *cone* of a graph is the graph formed by adding a new vertex adjacent to all other vertices.

**Cofactor matroid, §2.3, DV 381–402.**

> For any \(x,y \in \mathbb{R}\), define the length-\(d\) row vector
> \[
> c_d(x,y):=
> \begin{bmatrix}
> x^{d-1}&x^{d-2}y&\cdots&xy^{d-2}&y^{d-1}
> \end{bmatrix}.
> \]
> Now take a generic vector \(p = (x_i,y_i)_{i \in [d]} \in (\mathbb{R}^2)^n\).
> Let \(C_d(p)\) be the \(\binom{n}{2} \times dn\) matrix with columns labelled \((i,k) \in [n] \times [d]\) ordered lexicographically and rows labelled by \(\binom{n}{2}\) (with any order), where row \(ij\) is of the form
> \[
> \big[
> \mathbf 0\ \cdots\ \mathbf 0\
> \overbrace{c_d(x_i-x_j,y_i-y_j)}^{i}\
> \mathbf 0\ \cdots\ \mathbf 0\
> \overbrace{-c_d(x_i-x_j,y_i-y_j)}^{j}\
> \mathbf 0\ \cdots\ \mathbf 0
> \big]
> \]
> Whiteley \cite{Whiteley1996} defined the \(C_{d-1}^{d-2}\)-cofactor matroid on \(K_n\) to be the row matroid of the matrix \(C_d(p)\) for a generic choice of \(p\).
> In the spirit of \cite{bulavka2026maximalmatroidscounterexamples}, we opt to call this matroid the \(d\)-cofactor matroid, and we denote the matroid by \(\mathcal{C}_{d,n}\).

The displayed \([d]\) in the index of \(p\) is in the source. It should be \([n]\), as the ambient space, column labels and row formula require. Line 13 uses the intended indexing. For \(d=1\), the length-one vector is \((1)\), giving the ordinary signed incidence matrix.

**Circuit.** I found no separate definition of a circuit or of a circuit graph in DV. The paper uses the matroid term and gives this wording for the rigidity analogue in §2.1, DV 348.

> A graph is a circuit in \(\mathcal{R}_d\) if and only its cone is a circuit in \(\mathcal{R}_{d+1}\).

For the row matroid, a circuit is a minimally dependent set of rows. The graph of an edge set has the endpoints of those edges as its vertices when one uses the support convention. The distinction matters because DV assumes finite simple graphs and also works with graphs on a prescribed \([n]\). [DV, §§1.1, 2.1, 2.3 and 4.1](https://arxiv.org/pdf/2610.12036v1)

**PROVED — Yes, Theorem 1 answers the question.** On the support of a circuit, coning preserves circuits in both directions. If extra isolated vertices are allowed, the qualification in line 19 is necessary. For example, \(K_3\) together with an isolated vertex has a circuit as its edge set in \(\mathcal C_1\). In its cone, the three old triangle edges and their three spokes already form a \(\mathcal C_2\)-circuit \(K_4\). The remaining spoke ends at a leaf. The qualification poses no obstacle to DV’s construction because every basis used there spans all vertices.

## 2. Proof audit

### Lemma 1 and the representation

| Lines | Verdict | Check |
|---|---|---|
| 13, 25–29 | **CORRECT** | Reversing the orientation multiplies a row by \((-1)^d\). Passing to binary forms scales coordinate \(k\) by \(\binom{d-1}{k}\), invertible in characteristic zero. The signs in (1) are incidence signs for a fixed orientation. |
| 31–33 | **CORRECT** | Each \(\Delta_e\) is a nonzero affine-linear polynomial in \(a,b\). Restriction and diagonal rescaling are \(F\)-linear. Both stress spaces in Lemma 1 are taken over \(F\). |
| 35–39 | **CORRECT** | Orienting \(i0\) towards \(0\) gives the positive sign at \(i\) in (2). |
| 41 | **CORRECT** | With \(q_i=p_i-o\), the derivative of \(h_1(z_e)\) is \(\det(z_e,q_i)\). For \(e=uv\), both \(\det(q_u-q_v,q_u)\) and \(\det(q_u-q_v,q_v)\) equal \(\det(q_u,q_v)\). There is no extra endpoint sign. |
| 43 | **CORRECT** | The kernel on degree-\(d\) forms is \(F h_d(q_i)\). Choose linear coordinates \(L=h_1(q_i)\), \(T\) with \(D_iT=1\). Then \(D_i=\partial_T\), so only \(L^d\) survives. The spoke coefficient is unique. Summing the old-edge contributions cancels edge by edge and supplies the apex equation. |
| 63 | **CORRECT** | The cone has \(|V|\) additional rows and unchanged left nullity. This proves the rank formula, including for isolated vertices. |

The same argument works for \(d=1\), where (1) is scalar equilibrium. At an isolated vertex, \(F_i=0\) and the unique spoke coefficient is zero.

### Lemma 2

**PROVED — CORRECT, lines 45–53.** The hypothesis \(\alpha\in K^E\) is essential to this proof.

- **45.** The coefficient field fixes the original framework before the apex is chosen. The conclusion concerns each vertex incident with at least one edge in the support.
- **47–51.** Setting \(\beta_{i0}=0\) and substituting \(\beta_e=\alpha_e/\Delta_e\) gives the displayed identity in \(K(a,b)[X,Y]\). The orientation signs remain in the numerator.
- **53.** After clearing the denominators, reduce the polynomial identity modulo \((\Delta_f)\) in \(K[a,b,X,Y]\). The quotient is a polynomial ring over \(K\) in three variables, hence a domain. All terms except \(f\) vanish. The remaining term is
  \[
  \epsilon_{i,f}\alpha_f h_d(z_f)
  \prod_{\substack{e\ni i\\e\ne f}}\overline{\Delta_e}=0.
  \]
  Simplicity and generic noncollinearity make the incident lines distinct. Each displayed factor \(\overline{\Delta_e}\) is nonzero, and \(h_d(z_f)\ne0\). Thus \(\alpha_f=0\). Applying this to each \(f\) contradicts the hypothesis.

All those lines meet at \(p_i\). The restriction is to the whole line, so the common intersection causes no problem. This proves exactly the needed linear independence over the field of coefficients independent of the apex. It would be incorrect to assert independence over \(K(a,b)\).

### Theorem 1

**PROVED — CORRECT, lines 19–21 and 55–61.** Two small wording changes make the choices of stresses precise.

| Lines | Verdict | Check |
|---|---|---|
| 19–21 | **CORRECT** | The statement uses the full vertex set for coning and the edge set for the circuit. A leaf forces zero stress on its only incident edge. |
| 55 | **CORRECT** | A minimal dependence has nullity one, since two independent dependences yield a nonzero linear combination killing a chosen coordinate. Conversely, a full-support generator of a one-dimensional kernel precludes every proper dependence. Matrix ranks are preserved by field extension, by the minor criterion. |
| 57 | **GAP**, immediately repairable | The text chooses “a stress with entries in \(K\)” and asserts all its entries are nonzero. The zero vector satisfies (1). Choose **a nonzero stress** over \(K\), which exists by nullity one. Minimality gives full support on \(E\), division by \(\Delta_e\) preserves it, and each vertex has an incident edge, so Lemma 2 gives all spokes. |
| 59 | **CORRECT** with the same clarification | Take a nonzero cone stress. Its image has full support on \(E\) and spans the base stress space over \(F\). Any nonzero \(K\)-generator exists by equality of ranks and is proportional to this image over \(F\). An isolated vertex contradicts (2). The reference to a second generator can be omitted altogether, since the circuit test can be made over \(F\). |
| 61 | **CORRECT** | Joint algebraic independence makes evaluation on a generic real configuration faithful on these rational functions. The two end-of-proof symbols are redundant. |

The empty edge set is independent, as is its cone by Lemma 1. The statement therefore covers empty graphs too. The abstract’s wording on line 9 about all new coefficients being nonzero should be read for a **nonzero circuit stress on its support**.

## 3. Corollary 2 and the two source results

### Exact inputs

**DV Lemma 3.3, §3.1, DV 456–465 and 500.** Integers \(d\ge2\) and \(n\ge d+3\) are required. The input \(N\) must be a **symmetric abstract \(d\)-rigidity matroid on \(K_n\)**. For \(G=([n],E)\), the three conditions are

1. \(E\) is a basis of \(N\).
2. For every \(f\in\binom{[n]}2\setminus E\), the entire \(E\cup\{f\}\) is a circuit of \(N\).
3. For every \(e\in E\) and every such \(f\), \(G-e+f\not\cong G\).

The conclusion is that \(\mathcal M_G(N)\) is a symmetric abstract \(d\)-rigidity matroid. The definition in DV 226–233 starts with a connected graph and takes the old circuits containing no copy of \(E\), together with all copies of \(E\). The acceptable graphs used here are connected. [DV, §§1.2 and 3.1](https://arxiv.org/pdf/2610.12036v1)

**DV Lemma 3.10, DV 816–819, label `lem:oddneven`.** For every integer \(n\ge13\) there exists an \(\mathcal R_{2,n}\)-acceptable graph with no vertex of degree \(n-2\). This includes both parities. The relevant construction is in §§3.2–3.3. The source’s main theorem alone would give less information, since its conclusion does not specify all three acceptability conditions. [DV, §§3.2–3.4](https://arxiv.org/pdf/2610.12036v1)

### Line 67

**WRONG as written.** The phrase “a matroid \(N\)” followed by “then the copies of \(E\) can be removed … to give a symmetric abstract \(d\)-rigidity matroid” drops a hypothesis of Lemma 3.3. Take \(d=2,n=5\), \(G=K_5\) and \(N\) the free matroid on its ten edges. The basis condition holds and both conditions on non-edges are vacuous. Removing the one copy of the basis gives \(U_{9,10}\), of rank 9 instead of 7, with independent copies of \(K_4\).

A replacement for line 67 is

> Let \(d\ge2\), \(n\ge d+3\), and let \(N\) be a symmetric abstract \(d\)-rigidity matroid on \(K_n\). For a graph \(G=([n],E)\), the three conditions below define \(N\)-acceptability. By [1, Lemma 3.3], deleting all copies of \(E\) from the family of independent sets of \(N\) then gives the independent sets of a symmetric abstract \(d\)-rigidity matroid. By [1, Lemma 3.10], for every \(n\ge13\) there is an \(\mathcal R_{2,n}\)-acceptable graph with no vertex of degree \(n-2\).

The independent-set description follows from DV’s circuit definition. Every new forbidden copy was a basis, so it has no independent strict superset.

### Independent check of the inputs

**PROVED — DV Lemma 3.3 is CORRECT.** Write \(r=dn-\binom{d+1}{2}\). The proposed circuits form an antichain. For elimination between two retained old circuits use old elimination, replacing a discarded circuit by a copy of \(E\) inside it. If one circuit is a copy \(B\) of \(E\), a union of size at least \(r+2\) is still dependent after deleting a common element. A union of size \(r+1\) would give either a second copy one exchange from \(B\), forbidden by (iii), or a retained old circuit in \(B+f\), impossible by (ii). These conditions transfer to copies by symmetry.

Every \(K_{d+2}\) circuit survives because \(r>\binom{d+2}{2}\) for \(d\ge2,\ n\ge d+3\). A basis survives too. Take the graph of pairs at distance at most \(d\) in the order \(1,\ldots,n\). It is a basis by successive degree-\(d\) additions from \(K_{d+1}\), as in DV Lemmas 3.1–3.2. Adding \(1(d+2)\) creates a proper \(K_{d+2}\) circuit, so this basis cannot be a copy of \(E\). Symmetry is immediate. This also verifies the rank part of the construction directly.

**DV Lemma 3.10 — CORRECT statement, GAP in the printed justification, repairable.** The even construction uses \(a,b\) as new vertices but initially quantifies over \(A\subseteq X,B\subseteq Y\) in the new graph. These should be \(X',Y'\) at DV 579–590. In the odd construction, DV 723–728 takes a proper tight subgraph without first dealing with a possible sparsity violation and then uses “both \(H\) and \(G_{2n+1}\) are \((2,3)\)-tight”. This assumes part of the conclusion. DV 732 also says “less than \(2\)” where the argument needs “at most \(2\)”. Here is an independent verification of the full existence input that avoids these steps.

By the plane rigidity sparsity theorem, it suffices to give \(2n-3\) edges, to bound every proper induced set of \(s\ge4\) vertices by \(2s-4\) edges, and to rule out an isomorphic single exchange. Indeed, sets of two or three vertices satisfy the ordinary sparsity bounds by simplicity. A proper subset of \(E+f\) on all vertices has at most \(2n-3\) edges, and a violating subset on fewer vertices would need a proper tight set of at least four vertices in \(G\). [DV, Theorem 2.1 and §§3.2–3.3](https://arxiv.org/pdf/2610.12036v1)

- **Even \(n=2m\ge14\).** Take a cycle on \(2m-2\) vertices, join two new adjacent hubs to the two alternating classes respectively. This describes the source’s initial cycle with two hubs and the effect of the double extension on a cycle edge. There are \(4m-3\) edges. For a proper set with both hubs and \(t\) cycle vertices, the cycle contributes at most \(t-1\) edges, so the total is at most \(2t\). With one hub, a proper subset of the cycle contributes at most \(t-1\) edges, and equality with \(2t-1\) total edges would require a path of \(t\ge3\) vertices all adjacent to the hub, impossible by alternation. For the full cycle and one hub the count is \(3m-3<4m-3\). With no hub the cycle bound suffices. Degrees are \(3,m\), so a vertex losing an edge without gaining one acquires a degree absent from the original graph. No degree is \(n-2\).
- **Odd \(n=2m+1\ge13\).** Use DV’s cycle \(2,3,\ldots,2m,2\), the chord \(3(2m-1)\), and hubs \(A=1\), \(B=2m+1\) joined respectively to the odd and even cycle vertices. There are \(4m-1\) edges. If a proper vertex set of size \(s\ge4\) induces at least \(2s-3\) edges, choose one of minimum size. It has minimum degree at least three, since deleting a vertex of degree at most two gives another violation of the strict bound, and a four-set with five edges requires triangles sharing an edge. The only triangles are \(A,3,2m-1\) and \(B,2,2m\). In the six boundary vertices \(A,B,2,3,2m-1,2m\), each hub has degree two and the other four alone form a cycle. Thus the set meets \(4,\ldots,2m-2\). Each of those vertices has degree three, so propagation along the path forces all of \(3,\ldots,2m-1,A,B\). Deleting one of \(2,2m\) costs three edges and deleting both costs five. Both possibilities violate the chosen lower bound. This proves the strict bound without presupposing sparsity.
- **Odd exchange check.** The degrees of \(B,A,3,2m-1\) are \(m,m-1,4,4\), and all others have degree three. Among the endpoints that change degree, the losses of degree \(j\) must balance the gains from degree \(j-1\), by counting vertices of degree at least \(j\). If \(B\) loses degree, \(A\) gains and the other endpoint is shared, since every neighbor of \(B\) has degree three. Transferring that spoke to \(A\) produces two triangles sharing an edge, including at the two ends by reflection. If \(A\) loses degree with \(B\) fixed in degree, then \(m=6\) and a degree-four vertex becomes the new degree-five vertex. The changed edges cannot touch \(B\) even as a common endpoint, since its old neighbors all have degree three. The new degree-five vertex therefore has a common neighbor with \(B\), impossible for the original two hubs. This exhausts changes of hub degrees. With both hub degrees fixed, a shared endpoint \(B\) would leave a degree-two vertex, and a shared endpoint \(A\) would give the hubs a common neighbor. Thus all spokes are fixed. An isomorphism fixes both hubs and preserves their neighbor classes. The unique edge between two neighbors of \(B\) forces the pair \(\{2,2m\}\) to be preserved. If the deleted edge is the chord, both old degree-four vertices fall to degree three, so the added edge joins two original degree-three vertices. The unique neighbors of \(2,2m\) in the \(A\)-class still force the pair \(\{3,2m-1\}\) to map to itself, contradicting deletion of their edge. Otherwise the deleted edge joins one degree-four vertex to an even vertex of degree three. That even endpoint must be shared, and the new degree-four vertex must be adjacent to the other degree-four vertex. Its only eligible original degree-three neighbors are even. The added edge would be a second even-even edge. This rules out every exchange. The maximum degree \(m\) is below \(n-2\).

### Application to the cofactor matroid

**PROVED — Corollary 2 is CORRECT.**

- **69–71.** Given the target \(N\), choose \(k=d-2\) and \(n=N-k\ge13\). This states the quantifiers explicitly and includes \(k=0\). The two matrices for \(\mathcal C_2\) and \(\mathcal R_2\) agree. A plane rigidity basis is connected and has no isolates, by the sparsity bounds on its components. Hence each \(G+f\) and all its iterated cones have no isolates.
- **71.** Apply line 63 to the basis and to the complete graph at every step. This gives independence and the correct full rank
  \[
  2n-3+kn+\binom{k}{2}=(k+2)(n+k)-\binom{k+3}{2}.
  \]
  The non-edges stay exactly the original non-edges. For each \(f\), coning \(G+f\) gives \(G^k+f\), so Theorem 1 gives condition (ii) at every step.
- **73.** A universal vertex \(v\) would leave \(n-2\) edges on \(n-1\) vertices. A pair of adjacent edges there, together with \(v\), gives five edges on four vertices. The sixth must be missing by independence. Adding it creates a proper circuit \(K_4\), contradicting (ii). A matching of \(n-2\) edges is impossible. Thus only the \(k\) added vertices are universal. Deleting an edge meeting one of them decreases their number, since the added old edge cannot make a vertex of original degree at most \(n-3\) universal. For an old deletion, taking complements cancels \(k\) isolated vertices, even if the modified complement has other isolated vertices. This proves (iii).
- **67–69.** The generic cofactor matroid is symmetric by relabelling. DV §1.1 includes it among symmetric abstract rigidity matroids. One can also deduce the required axioms here from line 63 by coning complete graphs from dimension two, and by coning \(K_4\) repeatedly for the \(K_{d+2}\) circuits. The graph is connected, \(d\ge2\), and \(N\ge d+11\) implies \(N\ge d+3\). DV Lemma 3.3 applies.

## 4. Independent exact computation

**COMPUTED.** I wrote `review.py` from the row definition and ran it with Python’s standard library. The final run and checks are recorded in `review.log`. The prime was \(1\,000\,000\,007\). I used `Random(908)` and `Random(1908)`, drawing seven ordered pairs per seed with `randrange(P)` for each coordinate. For each \(n\), the first \(n\) points were the graph and the next point was the apex.

I enumerated **all labelled simple graphs**, including isolates, for \(0\le n\le6\) and \(1\le d\le5\). This gave 33,868 graphs per dimension and seed, or **338,680 graph–dimension–seed cases**. I performed separate exact modular eliminations on the original rows and the cone rows, putting the spokes first in the latter. Each pivot carried its expression in the input rows. A set was classified as a circuit exactly when nullity was one and the corresponding dependence used every row. The algorithm retained the pivot tables along the subset enumeration and checked the enumeration size against \(2^{\binom n2}\).

The counts below agree for both seeds. Each entry is **base circuits including isolates / circuits of the full cone**.

| \(n\) | Graphs | \(d=1\) | \(d=2\) | \(d=3\) | \(d=4\) | \(d=5\) |
|---:|---:|---:|---:|---:|---:|---:|
| 0, 1, 2 | 1, 1, 2 respectively | 0 / 0 | 0 / 0 | 0 / 0 | 0 / 0 | 0 / 0 |
| 3 | 8 | 1 / 1 | 0 / 0 | 0 / 0 | 0 / 0 | 0 / 0 |
| 4 | 64 | 7 / 3 | 1 / 1 | 0 / 0 | 0 / 0 | 0 / 0 |
| 5 | 1,024 | 37 / 12 | 20 / 15 | 1 / 1 | 0 / 0 | 0 / 0 |
| 6 | 32,768 | 197 / 60 | 642 / 537 | 51 / 45 | 1 / 1 | 0 / 0 |

There were **zero failures** of the rank formula or the circuit equivalence with the isolate condition. For every base circuit I also checked that the old coefficients of the cone stress multiplied by their respective \(\Delta_e\) were proportional to the independently computed base coefficients, and that the nonzero spokes were exactly those at vertices covered by the base edges. The \(27,449\) six-vertex graphs without isolates reproduce line 79.

**Controls.** For \(d=1,2,3,4\), \(K_{d+2}\) with one isolated vertex had nullity one. Its full cone had nullity one and respectively \(6,10,15,21\) nonzero coefficients, each one short of full support. Keeping the cone of \(K_4\) in dimension two gave nullity three. Thus the test detects both an omitted support condition and an omitted dimension increment. I did not independently reproduce the separate random and rational runs on lines 81–84.

These computations are exact for the sampled finite-field matrices. The characteristic-zero generic conclusion follows from the proof in §2.

## 5. Prior work and limits of the search

**My assessment for a specialist.** I would regard the stress-space correspondence and the rank formula as classical. I would describe Theorem 1 as a short generic-support consequence of Whiteley’s theorem that may be familiar to specialists. **I would not describe the full circuit equivalence as an established named theorem on the evidence I found.** The source explicitly identifies the forward implication as unresolved. Lines 88–90 are appropriately cautious.

### What Whiteley proves

I read Whiteley’s Theorem 11.3.3 and its proof. It identifies the two cofactor spaces. Whiteley sends the apex to infinity, drops a coordinate at each old vertex, then restores it by a unique spoke coefficient. Summing the equilibrium equations accounts for the apex. The nearby discussion preceding Remark 11.3.9 gives a particular circuit example involving double bananas. It does not supply the general nonvanishing argument for the spokes of an arbitrary generic circuit. The report can credit Whiteley explicitly with the full content of Lemma 1 up to coordinates and normalization. [Whiteley, *Some matroids from discrete applied geometry*, §11.3, Theorem 11.3.3 and proof](https://www.researchgate.net/profile/Walter-Whiteley/publication/239568905_Some_matroids_from_discrete_applied_geometry/links/0f317534f23e15589f000000/Some-matroids-from-discrete-applied-geometry.pdf#page=73)

The distinction can be tested in elementary linear algebra. Contract a star represented by \(s_1=(1,0,0),s_2=(0,1,0)\). Take old rows \(u=(0,0,1),v=(1,0,1)\). Their images form a circuit after contraction, but \(v-u=s_1\), so the full set has a coloop \(s_2\). Thus the contraction statement alone leaves a support question. In the cofactor representation, Lemma 2 answers it by varying the apex over the field of the base. Compare the contraction formulation in [*Realizations of Multiassociahedra via Rigidity*, Proposition 3.3](https://link.springer.com/article/10.1007/s00454-024-00698-y).

I also checked the coning statements in [*Maximal matroids and counterexamples*, Proposition 7 and Lemma 9](https://arxiv.org/abs/2606.14663). The circuit assertion is for hyperconnectivity. The cofactor lemma concerns independence. Its appendix explicitly uses the edge-support convention in the hyperconnectivity argument. The [\(k\)-fold circuit paper](https://arxiv.org/abs/2508.18838) concerns rigidity, and the general coning hypothesis in [*Connectivity-critical edges in rigidity matroids*](https://arxiv.org/abs/2612.18588) concerns independence. I found no proof of the full cofactor assertion in these passages.

### Search record

Searches were made on **26 December 2026 JST**. The following are observations about the material I could inspect.

- **Source and citations.** I searched the arXiv number, exact title, author pair, `coning preserves circuits`, `cofactor matroids`, `cofactor rigidity`, `Whiteley`, `cone`, `spline` and combinations with citations and references. The indexed open-problem entry repeats the question. I found no citing paper establishing Theorem 1. Direct Semantic Scholar and OpenAlex lookups were inaccessible, so I could not independently confirm the zero-citation count on line 90. [Source record](https://arxiv.org/abs/2610.12036) · [Open-problem entry](https://www.emergentmind.com/open-problems/coning-preserves-cofactor-matroid-circuits)
- **DataCite and Zenodo.** I attempted direct queries for the identifier, cofactor matroids, and `creators.name:"He, Zixuan"` with cofactor matroids, coning, rigidity and the identifier. The API requests were inaccessible. I also searched indexed DataCite and Zenodo pages with the author and topic words. I checked 166 locally cached DataCite response files, including 52 matching the name or its query encoding. One was the first 100 of 2,096 hits for `creators.name:"He, Zixuan" AND graph*`. No matching cofactor-coning result surfaced. **The current author-plus-topic DataCite check remains incomplete.** [DataCite query](https://api.datacite.org/dois?query=creators.name%3A%22He%2C%20Zixuan%22%20AND%20%28%22cofactor%20matroid%22%20OR%20coning%20OR%20%222610.12036%22%29)
- **GitHub.** I searched local repository snapshots and tree listings for the identifier in dotted and underscored forms, `cofactor matroid`, `cofactor rigidity` and coning/circuit phrases. I also searched the available Open Math Agents upstream proof and statement files, pull requests, and the requested issue trackers. The TrureTuring hit concerned the Dubin–Peled conjecture in dimension three. Open Math Swarm contains the source abstract and work on Conjecture 4.1 about rigidity-matroid families, a different question from the cofactor paragraph in §4.1. [TrureTuring issue 39858](https://github.com/the-omega-institute/trureturing/issues/39858) · [Open Math Swarm write-up](https://github.com/AccelerateHumanity/open-math-swarm/blob/cloud/p02/work/p02/2610_12036_Conjecture_4_1_catalogue_id_2610_12036_02/writeup.md)
- **Coverage.** I checked the available TrureTuring, Open Math Agents, Kiwi Math, Open Math Swarm, Unsolved Science and Formal Papers 2025/2026 material. GitHub code search returned HTTP 429. The cached 2026 tree ends during September, before the October source. A direct lookup of `arxiv/2610.12036/README.md` returned 404. The Unsolved Science issue searches by identifier and cofactor/rigidity terms returned no matching issue. These checks leave gaps in branch, issue-comment and recent-file coverage. [Open Math Agents PR search](https://github.com/lefttosolve2/open-math-agents/pulls?q=is%3Apr+%222610.12036%22) · [Unsolved Science issues](https://github.com/Okidoki9903/unsolved-science/issues?q=is%3Aissue+%22cofactor+matroid%22) · [Formal Papers 2026](https://github.com/google-deepmind/formal-papers-2026)

**Editorial disposition.** Retain Theorem 1, Lemma 2 and Corollary 2. Insert “nonzero” at the stress choices, restore the hypotheses on line 67, cite DV Lemma 3.10 explicitly, and distinguish Whiteley’s unique stress extension from the generic full-support step. The two source-proof repairs above support the stated range \(N\ge d+11\). The bibliographic evidence leaves the folklore question open.
