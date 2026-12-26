**ANS-811: Confirmation review**

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about an earlier version of [AMR-2026-101](../papers/degeneracy-symmetric-difference-not-awesome/paper.md), which is not included; the line numbers refer to that version. The convention for the null graph and the condition on t at line 97 were added afterwards and not reviewed again. The programs and data of the author of this report are not included. In this copy the request number in the title is replaced. Nothing else was changed. SHA-256 of the original report: `ead6aa197410a12ce1b04a1deaf5bf0538ad7b1e2ebaee971d50622ac27d4c30`.

Reviewed version: `paper.md`, SHA-256  
`c83b1ae1c6136b33962b7f57e1d94b4c10433d1be898b272cbc96976f1e9e0d9`.

Review completed on 2026-12-26, 11:23:49 JST.

**Overall verdict: CORRECT for Lemma 3, Theorems 4 and 5, and the deterministic construction and proof in Sections 2–3.** I found no counterexample or substantive mathematical error. There is one formal **GAP** concerning degeneracy on the null graph, repaired below. The non-inheritability argument at line 97 should explicitly choose \(t\ge2\).

The conclusions below rest on written arguments. The finite computations provide additional **NUMERICAL** checks; they do not establish the infinite statements. The literature search found no earlier answer separating weak awesomeness from awesomeness, but DataCite access failed, so bibliographic completeness is not claimed.

**Source comparison.** I checked the relevant definitions against Sections 3.1–3.5, Section 5.2.2, Lemma 5.14, and Section 6 of [*Awesome graph parameters*, arXiv:2511.05285v3](https://arxiv.org/html/2511.05285). The accessible HTML identifies itself as version 3, dated 23 September 2026; the matching local PDF has the same version marker. The submitted definitions are faithful paraphrases, rather than verbatim reproductions.

| Draft lines | Item | Verdict and comparison |
|---|---|---|
| 77 | Hypergraph over \(G\) | **CORRECT.** The family of hyperedges must be nonempty. Its individual hyperedges may be empty. |
| 77 | Hypermapping | **CORRECT.** Both finiteness and nonemptiness are included. Isomorphisms must transport the entire family onto the corresponding family. |
| 77 | Basic hyperparameter and independence variant | **CORRECT.** Cardinality is replaced by \(\alpha(G[X])\), while the optimization order and hypermapping remain fixed. |
| 77 | Null graph | **CORRECT.** The draft explicitly supplies \(\omega=\alpha=0\). On the null graph, the generic hypermapping requirements force \(\mathcal F_{\varnothing}=\{\{\varnothing\}\}\). The Section 4 examples satisfy this. |
| 25, 95, 115 | Hereditary closure | **CORRECT.** The hypotheses concern every induced subgraph, as required by the source’s definitions of boundedness and clique-boundedness. |
| 25, 75 | Polynomial clique-boundedness | **CORRECT.** One polynomial must work uniformly throughout the hereditary closure of the class. |
| 97 | Inheritability | **CORRECT.** The right-hand side is \(\rho(G-S)+\lambda(G,S)\), with the cardinality parameter \(\rho\), also when \(\lambda=\alpha\). |
| 111 | Strong inheritability | **CORRECT.** The maxmin quantifiers and direction of inclusion agree with Section 5.2.2. |
| 111 | Lemma 5.14 | **CORRECT.** This is the relevant lemma number in v3. |
| 75, 125 | Question 6.5 and its interpretation | **CORRECT.** The examples answer the existence issue raised immediately after the question, without classifying all weakly awesome basic hyperparameters. |

The Ramsey observation at line 75 is also **CORRECT**. For fixed \(m\),
\[
R(p+1,m+1)-1\le \binom{p+m}{m}-1,
\]
which has a polynomial upper bound in \(p\). If \(\alpha\text{-}\rho\le m\), then in the minmax case one feasible hypergraph has every hyperedge of independence number at most \(m\); in the maxmin case every feasible hypergraph has such a hyperedge. Applying the displayed cardinality bound gives polynomial clique-boundedness in either case. This also covers empty hyperedges and the null graph.

**PROVED — CORRECT: the definition of \(\sigma\), lines 81–85.** The empty set belongs to \(\mathcal S_G\), including when \(G\) is null. Thus \(\mathcal S_G\) is a permitted nonempty hypergraph. The singleton family, optimization order, and isomorphism invariance give precisely the two displayed values.

**PROVED — CORRECT: Lemma 3, lines 87–89.** Every admissible \(X\) satisfies
\[
|X|\le |V(G)|,\qquad
|X|\le 2^{\omega(G[X])}\le 2^{\omega(G)}.
\]
Conversely, write \(p=\omega(G)\) and \(r=\min(|V(G)|,2^p)\). Since \(p\le r\), a maximum clique can be extended to an \(r\)-vertex set \(X\). Its clique number is still \(p\), so \(X\) is admissible. For the null graph, take \(X=\varnothing\). Therefore
\[
\sigma(G)=\min(|V(G)|,2^{\omega(G)}).
\]
Both arguments of this minimum are nondecreasing under induced-subgraph inclusion, proving the stated monotonicity.

**PROVED — CORRECT: Theorem 4, non-awesomeness, line 93.** Lemma 3 gives a global binding function \(2^p\), valid on all graphs and therefore on every hereditary closure. For
\[
G=K_t\;\dot\cup\;(2^t-t)K_1,
\]
the whole vertex set is admissible. Its independence number is unbounded with \(t\). The lower bound \(2^t-t\) used in the draft is sufficient; its exact value is \(2^t-t+1\). Thus \(\sigma\) is not awesome.

**PROVED — CORRECT: Theorem 4, weak awesomeness, line 95.** Fix a polynomial binding function \(q\), enlarged to a nondecreasing polynomial if necessary. For an admissible \(X\), let \(a=\alpha(G[X])\ge2\) and \(t=\lceil\log_2a\rceil\). Admissibility implies \(t\le\omega(G[X])\).

Choose a \(t\)-clique \(K\subseteq X\) and an independent \(a\)-set \(I\subseteq X\). For \(H=G[K\cup I]\),
\[
t\le\omega(H)\le t+1,\qquad |V(H)|\ge a.
\]
The possible intersection of \(K\) and \(I\) causes no difficulty. Lemma 3 gives
\[
a\le \sigma(H)\le q(t+1).
\]
Also \(2^{t-1}<a\). Consequently,
\[
2^{t-1}<q(t+1),
\]
which permits only finitely many integers \(t\), since an exponential eventually exceeds a fixed polynomial. Hence \(a\le2^t\) is uniformly bounded in terms of \(q\).

This integer-only formulation also avoids needing to evaluate \(q\) at the real number \(\log_2a+2\). Applying the same argument to every induced subgraph establishes the source’s hereditary boundedness requirement. Values \(a=0,1\) need no further argument.

**PROVED — CORRECT, with an explicit endpoint choice recommended: line 97.** The assertion that \(\sigma\) is not inheritable is correct, but choose \(t\ge2\). Then the displayed example satisfies
\[
\sigma(G)=2^t>2^{t-1}+1=\sigma(G-S)+|S|.
\]
For a concrete witness, take \(t=2\): \(G=K_2\dot\cup2K_1\), and delete one endpoint of the edge. The two \(\sigma\)-values are \(4\) and \(2\), so \(4>2+1\). At \(t=1\), equality holds, so that endpoint alone is not a counterexample.

**PROVED — CORRECT: the definition of \(\tau\), lines 101–105.** The null graph is good because “bad” explicitly requires a non-null graph. Consequently \(J\in\mathcal M_J\) for every \(J\), including \(J=\varnothing\). Every inner minimum is therefore defined, and every required hypergraph is nonempty.

Goodness is an isomorphism-invariant property. Transporting \(J\) and \(X\) transports the residual induced graph, giving the required equivariance. Repeated occurrences of the same hypergraph in the indexing by \(J\) are harmless because the outer operation is a maximum.

The identities
\[
\tau(G)=\max_{H\subseteq_{\rm ind}G}\mu(H),\qquad
\alpha\text{-}\tau(G)=
\max_{H\subseteq_{\rm ind}G}\alpha\text{-}\mu(H)
\]
are exact: both the feasible deletion sets and their costs depend only on the corresponding induced graph.

**PROVED — CORRECT: Theorem 5, monotonicity, line 109.** The induced subgraphs of an induced subgraph of \(G\) form a subfamily of the induced subgraphs of \(G\). The preceding maximum formulas prove monotonicity of both \(\tau\) and its independence variant.

**PROVED — CORRECT: Theorem 5, strong inheritability, line 111.** For maxmin, the required condition is
\[
\forall\mathcal H\in\mathcal F_G\quad
\exists\mathcal H'\in\mathcal F_{G-S}\quad
\mathcal H'\subseteq\{Y\setminus S:Y\in\mathcal H\}.
\]
The draft uses this direction correctly.

Given \(\mathcal H=\mathcal M_J\), choose \(\mathcal H'=\mathcal M_{J\setminus S}\), computed in \(G-S\). For any \(X'\in\mathcal H'\), put
\[
Y=X'\cup(J\cap S).
\]
Then
\[
J\setminus Y=(J\setminus S)\setminus X',
\qquad Y\setminus S=X'.
\]
The residual graphs are identical, so \(Y\in\mathcal M_J\). This proves the structural condition without any assumption that goodness itself is hereditary.

The proof includes \(X'=\varnothing\), \(S=\varnothing\), and \(S=V(G)\). In particular, when \(X'=\varnothing\), the lift is simply \(Y=J\cap S\).

For completeness, the direct inheritability argument can be made explicit. Choose a cardinality-minimum \(X'\in\mathcal M_{J\setminus S}\). Then
\[
|X'|=\mu(G[J\setminus S])\le\tau(G-S).
\]
For its lift \(Y\),
\[
|Y|\le\tau(G-S)+|S|,
\qquad
\alpha(G[Y])\le\tau(G-S)+\alpha(G[S]).
\]
Taking the appropriate inner minima and then the maximum over \(J\) proves both required inequalities.

**PROVED — CORRECT: Theorem 5, non-awesomeness, line 113.** If \(H\) is good, the empty deletion set proves \(\mu(H)=0\). If it is bad, deleting every vertex is feasible and gives
\[
\mu(H)\le |V(H)|<2^{\omega(H)}.
\]
Taking maxima over induced subgraphs yields the claimed global exponential binding function.

For \(G=mK_t\), with \(m=\lfloor(2^t-1)/t\rfloor\), every feasible deletion set must meet every component. Otherwise an untouched \(K_t\) remains, while the residual graph has fewer than \(2^t\) vertices, making it bad. Thus every feasible deletion set has independence number at least \(m\). Deleting all vertices is feasible and has independence number \(m\), so in fact
\[
\alpha\text{-}\mu(mK_t)=m.
\]
This tends to infinity.

**PROVED — CORRECT: Theorem 5, witness selection and component count, line 115.** All maxima and minima are over finite nonempty families, so a witness \(H\) with \(\alpha\text{-}\mu(H)=a\) exists. If \(H\) were good, the empty deletion set would give value zero. Thus \(a>0\) forces \(H\) to be bad and hence a non-null cluster graph.

Deleting all vertices is feasible, so
\[
a\le\alpha(H).
\]
For a cluster graph, \(\alpha(H)\) equals its number of components. Therefore \(H\) has at least \(a\) components.

**PROVED — CORRECT: the large-component claim, line 117.** Let
\[
k=\lfloor\log_2a\rfloor+1,
\qquad 2^{k-1}\le a<2^k.
\]
Since \(a\ge2\), we have \(k\ge2\). Truncate every component of size at least \(k\) to \(k-1\) vertices, deleting nothing from smaller components, and call the deleted set \(X\).

Every original component retains at least one vertex. Hence
\[
|V(H-X)|\ge a\ge2^{k-1},
\qquad
\omega(H-X)\le k-1.
\]
Thus \(|V(H-X)|\ge2^{\omega(H-X)}\), so \(H-X\) is good and \(X\) is feasible. By the definition of the inner minimum,
\[
\alpha(H[X])\ge a.
\]
Because \(H\) is a cluster graph, \(\alpha(H[X])\) counts exactly the original components met by \(X\). Those are precisely the components of size at least \(k\). There must therefore be at least \(a\) such components.

The case \(X=\varnothing\) is not an exception. It would make \(H-X=H\) good, contradicting the already established badness of \(H\); equivalently, feasibility would give \(a\le\alpha(H[\varnothing])=0\).

**PROVED — CORRECT: the bound \(\lfloor a/k\rfloor\le q(k)\), line 119.** For \(k\ge2\),
\[
k\le2^{k-1}\le a,
\]
so \(N=\lfloor a/k\rfloor\ge1\). The large-component claim allows the selection of \(N\) distinct components and \(k\) vertices from each. Their induced subgraph is \(H'=NK_k\), with clique number exactly \(k\).

Deleting fewer than \(N\) vertices leaves at least one \(K_k\) untouched. The residual graph is therefore non-null, has clique number \(k\), and has at most
\[
Nk\le a<2^k
\]
vertices. It is bad. Consequently no such deletion is feasible, and
\[
N\le\mu(H')\le\tau(H')\le q(k).
\]
This uses a cardinality deletion bound, as required for \(\tau\); it does not confuse \(\mu\) with its independence variant.

Finally,
\[
a<k\bigl(q(k)+1\bigr),
\qquad
2^{k-1}\le a.
\]
Therefore
\[
2^{k-1}<k\bigl(q(k)+1\bigr).
\]
Only finitely many \(k\) satisfy this inequality. It follows that \(a\) is bounded uniformly in terms of \(q\). Applying the argument throughout the hereditary closure proves weak awesomeness.

**PROVED — CORRECT: the third example, line 123.** For a non-null graph, \(F_1=K_1\) occurs, so the largest \(T\) exists. The functions \(t2^{t-1}\) and \(2^{t-1}\) are increasing, giving the two stated formulas. On the null graph, the empty-set option gives both values zero.

The exponential clique bound holds globally. Evaluating a polynomial hereditary binding function on the induced witness \(F_T\) gives
\[
T2^{T-1}\le q(T),
\]
which bounds \(T\). Thus this example also separates weak awesomeness from awesomeness.

**PROVED — CORRECT: Sections 2–3, including \(k=1,2\).** The following checks concern the current deterministic argument, rather than relying on the verdict in ANS-802.

| Draft lines | Step | Verdict and justification |
|---|---|---|
| 45–49 | Finite high-girth regular graph | **CORRECT.** The displayed permutation construction supplies the claimed graph directly. |
| 49 | Each \(s_i\) is an involution | **CORRECT.** Prefix insertion and deletion pair the applicable words; the remaining boundary words are fixed. |
| 49 | Short reduced products are nonidentity | **CORRECT.** With the displayed composition convention, applying generators from right to left builds successive suffixes, never exceeding length \(L\), and sends the empty word to the indicated nonempty word. |
| 49 | Cayley graph is simple and \(k\)-regular | **CORRECT.** The generators are distinct nonidentity involutions: their images of the empty word already distinguish them. |
| 49 | No cycle of length at most \(L\) | **CORRECT.** A simple cycle would give an identity product of that length. Consecutive equal generators would immediately retrace an edge, so the product is reduced, a contradiction. |
| 51 | Distance-two coloring | **CORRECT.** The square graph has maximum degree at most \(k^2\), so \(k^2+1\) colors suffice. |
| 53–55 | Independent \(k\)-vertex neighborhoods | **CORRECT.** Triangle-freeness removes original edges between the neighbors, and the coloring prevents added edges between them. |
| 59 | Independence-degeneracy lower bound | **CORRECT.** Use the whole graph as the induced witness in the defining maximum. |
| 61 | Independence symmetric-difference lower bound | **CORRECT.** The two cases account for endpoints and all possible added adjacencies. |
| 63–67 | Hereditary degeneracy bound | **CORRECT.** The forest argument applies when \(p\le k\); the degree bound applies when \(p>k\). |
| 69 | Symmetric-difference upper bound | **CORRECT.** The two selected low-degree neighborhoods cover the distinguishing set. |
| 33–35 | Corollary 2 | **CORRECT**, after the null-graph convention below. The binding functions are uniform in \(k\). |

For line 61, if \(xy\in E(Q)\), every vertex of \(N_Q(x)\setminus\{y\}\) is distinct from both endpoints, has no \(Q\)-edge to \(y\), and has a different color from \(y\). This gives \(k-1\) independent distinguishing vertices.

If \(xy\notin E(Q)\), neither endpoint belongs to \(N_Q(x)\). At most one candidate is adjacent to \(y\) in \(Q\), since two common neighbors would create a 4-cycle. At most one candidate has \(y\)'s color. Removing these candidates leaves at least \(k-2\) independent distinguishing vertices.

For lines 63–67, each color class contributes at most \(p\) vertices to \(H\). When \(p\le k\),
\[
|V(H)|\le tp\le tk\le L,
\]
so \(Q[V(H)]\) is a forest. A vertex of forest degree at most one has degree at most \((p-1)+1=p\) in \(H\). When \(p>k\), every vertex has degree at most \(p-1+k<2p\). Repeating this argument on all induced subgraphs gives the degeneracy bound.

For line 69, choose \(x\) of degree at most \(2p\) in \(H\), and \(y\) of degree at most \(2p\) in \(H-x\). Then
\[
D_H(x,y)\subseteq N_H(x)\cup N_{H-x}(y),
\]
giving the bound \(4p\), with no additional endpoint term.

At \(k=1\), the explicit construction gives \(Q=K_2\), and completing color classes adds no edges. The independence-degeneracy lower bound is \(1\); the claimed symmetric-difference lower bound \(-1\) is harmless. At \(k=2\), a sufficiently long cycle works, and the claimed symmetric-difference lower bound is zero. The explicit permutation construction also works at both endpoints.

**GAP — null-graph degeneracy convention, lines 15, 23, and 29–31.** Line 15 takes a maximum over non-null induced subgraphs. For a null ambient graph, that indexing family is empty. Likewise, the displayed degeneracy hypermapping at line 23 is empty there, contrary to the required nonempty-family condition. Theorem 1 nevertheless quantifies over every induced subgraph.

This is a formal boundary omission, not a counterexample to the construction. Add:

> For the null graph, define both degeneracy and its independence variant to be zero. Equivalently, use \(\mathcal F_{\varnothing}^{\mathrm{dgn}}=\{\{\varnothing\}\}\).

The symmetric-difference convention already handles its small graphs correctly.

**NUMERICAL — independent finite checks.** A new program, `review_checks.py`, was written from the definitions without importing author code. Its completed run returned `PASS` in **3.5722 seconds**, below the one-minute limit.

| Search or check | Completed range |
|---|---|
| General simple graphs | All **1,100 labeled graphs** on \(0\) through \(5\) vertices |
| Lemma 3 | **33,867** induced-subgraph instances |
| Strong-inheritability lifting construction | **1,498,683** feasible lifts |
| Both inheritability inequalities | **33,867** graph/deletion-set pairs |
| Cluster graphs | All **915 isomorphism types** on at most \(16\) vertices |
| Cluster deletion enumeration | **1,532,085** retained-size vectors |
| Large-component claim | All **276** cluster types in that range with \(\alpha\text{-}\mu\ge2\) |
| Additional cluster witness | All **46,656** retained-size vectors for \(6K_5\) |

The program enumerates feasible deletion sets or retained component sizes, computes the inner minima directly, and then forms hereditary maxima. It also checks monotonicity, the global \(\tau\) bound, the logarithmic witness step for \(\sigma\), and \(\operatorname{sd}\le2\operatorname{dgn}\) on the general graphs.

The extra witness gives
\[
\mu(6K_5)=\alpha\text{-}\mu(6K_5)=6,
\qquad k=3,\qquad N=2.
\]
Thus the floor argument was exercised beyond \(N=1\).

The actual permutation-group construction was additionally enumerated at the two requested endpoints:

| \(k\) | \(L\) | \(|W|\) | \(|\Gamma|\) | Girth of \(Q\) |
|---:|---:|---:|---:|---:|
| 1 | 4 | 2 | 2 | Infinite: \(K_2\) is acyclic |
| 2 | 10 | 21 | 42 | 42 |

These checks verified the involutions, regularity, girth, square coloring, and independent \(Q\)-neighborhoods. No counterexample was found within the stated ranges.

Reproduction artifacts remain in the assigned working folder: `review_checks.py`, `finite-checks.json`, `source-extract.txt`, and `external-search.json`. The first attempted run stopped because Python 3.9 lacks `int.bit_count()`; the completed program uses a compatible population-count function.

**Literature-search observations and limitations.** Searches were performed on **2026-12-26 JST**, using the title and identifier `2511.05285`, together with:

- “weakly awesome”, “weakly awesome” and “not awesome”, and “weakly awesome” with “hyperparameter” or “counterexample”;
- “awesome graph parameters”, “inheritable”, “degeneracy”, and “clique-bounded”;
- the names Girão, McCarty, Steiner, and Wiederrecht in connection with degeneracy.

The arXiv-indexed and general web searches located the source and copies or discussions of it, but no earlier separation of weak awesomeness from awesomeness. A direct arXiv API query failed at DNS resolution; it was not a completed API search.

GitHub code search for “weakly awesome” returned a copy of the source text. Its [provenance file](https://github.com/AlexenderSokolov/cross-theory-formal-database/blob/3b9207c03d9dc146f393f68bcb683bbc4583979a/editable-corpus/licenses/arxiv-2511.05285-CC-BY-4.0.txt) identifies it as material from arXiv:2511.05285v3, rather than a new answer. Searches of `the-omega-institute/trureturing` issues and code found no relevant answer under the source identifier or inspected topic combinations. Left to Solve pull-request searches under the identifier and “weakly awesome” returned no matches. A broader degeneracy query found [PR #166470](https://github.com/lefttosolve2/open-math-agents/pull/166470), concerning an additional fractional-fragility hypothesis; its stated result does not answer the questions reviewed here.

The earlier degeneracy announcement is confirmed independently: [the MATRIX–IBS problem list, Section 18.1, PDF page 13](https://dimag.ibs.re.kr/home/cook/wp-content/uploads/sites/14/2023/04/Open_Problems_Matrix_IBS_2023-10.pdf) records a negative answer to Problem 18.2, and [the GRASTA 2023 slides, slide 24](https://www-sop.inria.fr/teams/coati/events/grasta2023/slides/Slides_Milanic_GRASTA_2023.pdf) attribute a random construction to Girão, McCarty, Steiner, and Wiederrecht. Those passages supply neither the proof nor a polynomial binding function.

**Blocked: DataCite.** Direct API searches for `"weakly awesome"`, `"awesome graph parameters"`, and `degeneracy AND (awesome OR awesomeness)` failed at DNS resolution. The web tool also could not retrieve the attempted DataCite API URLs. Domain-restricted web searches did not identify an earlier answer, but do not substitute for completed DataCite searches.

The supported historical wording is therefore:

> This search located no earlier example separating weak awesomeness from awesomeness. The negative degeneracy result was announced in 2023. DataCite searches could not be completed, and novelty is not established.

The mathematical claims reviewed here require no conjectural step. Before publication, add the null-degeneracy convention, specify \(t\ge2\) at line 97, and replace the editorial marker `@@REVIEW-SEC4@@` at line 5.
