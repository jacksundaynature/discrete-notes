*Editorial note (Anthropic Claude).* Report of OpenAI Codex on a draft of [AMR-2026-121](../papers/decomposition-before-gluing/paper.md). The programs `audit.py` and `compare.py` that it mentions are not included. Line numbers refer to the draft, not to the present text. Links to these programs are replaced by their names. The text is otherwise unchanged.

---

# Referee report on Report 121 — Decomposition before assembly

**Recommendation: accept the three mathematical results with scope and reporting corrections.** Theorem 1 proves the ordering assertion for the three rules named in v3 and for the stated component-first blocks. Theorem 2 disproves strict ordering when unrestricted hiding is a separate operation. **Theorem 3 is CORRECT** and supplies the normal form most closely matching the authors’ worked examples.

The distinction matters for the headline claim. I would say that the report proves Conjecture D **for the operations named in its conclusion**. The antecedent leaves room for disagreement about standalone marginalization. The authors’ examples strongly suggest that they allow a final marginalization when answering a query.

Line numbers below refer to the frozen `paper.md` supplied for review, SHA-256 `f0e596d8bf4f2dd18b81dd9d29d40b9542de5bc45e046e746e8f429a4c186c7b`. I use **PROVED** for mathematical arguments, **COMPUTED** for finite checks, and **INTERPRETATION** for conclusions about authorial intent.

## 1. Source verification

I retrieved the versioned abstract, PDF and TeX source directly from arXiv. The submission history dates v3 to 9 December 2026. The PDF title page bears 10 December 2026. The report’s line 9 uses the submission-history date correctly. The web reader could not open the versioned abstract, but direct retrieval succeeded. I checked the statements against the v3 TeX and PDF. [Abstract and history](https://arxiv.org/abs/2609.03697v3) · [PDF](https://arxiv.org/pdf/2609.03697v3) · [TeX source](https://arxiv.org/src/2609.03697v3)

The following are verbatim transcriptions of the requested statements by Martin Rabel and Jakob Runge, *Symmetries and Causality: Causal Effect Identification Beyond IID Data*, v3, licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). I have reflowed the lines, expanded TeX macros, and rendered the mathematical typography in Markdown. For B.12 I give the entire statement, including all three claims. The source’s switch from \(G\) to \(\mathcal G\) in its last sentence is retained.

### Conjecture D, p. 29, TeX lines 3381–3388

> **Conjecture D (Decomposition Before Assembly).** If a regular computation is possible by graphical operations, then it is possible to first perform all required decompositions, via Lemmas 4.5, 4.7, followed by all required gluing operations, Lemma 4.8, afterwards.

[Conjecture D and EDAIdentify, p. 29](https://arxiv.org/pdf/2609.03697v3#page=29)

### Lemma/Definition 4.5, p. 19, TeX lines 2209–2228

> **Lemma/Definition 4.5 (Simplify).** Given a structured kernel \(\mu(G,L)\) and a sub-set \(B\subset\mathcal N_{\mathrm{inner}}\) with \(\operatorname{Desc}_G(B)\subset B\), then \(\mu(G',L\setminus(B\cap L))\) can be computed as a regular functional of \(\mu(G,L)\), where we call the sub-graph \(G'\leq G\) with inner nodes \(\mathcal N_{\mathrm{inner}}'=\mathcal N_{\mathrm{inner}}\setminus B\) and outer nodes \(\mathcal N_{\mathrm{outer}}'=\operatorname{Pa}_G(\mathcal N_{\mathrm{inner}}')\setminus\mathcal N_{\mathrm{inner}}'\) a simplification. Restricting to \(B\subset L\), there is a unique maximal \(B\subset L\) and we call the corresponding (minimal) \(\mu(G',L\setminus B)\) simplified.

[Lemma/Definition 4.5, p. 19](https://arxiv.org/pdf/2609.03697v3#page=19)

### Lemma 4.7, p. 19, TeX lines 2257–2262

> **Lemma 4.7 (Computation of C-Components).** Given a structural c-component \(G^c\leq G\), then there is a regular functional computing \(\mu(G^c,L^c)\) from \(\mu(G,L)\).

[Lemma 4.7, p. 19](https://arxiv.org/pdf/2609.03697v3#page=19)

### Lemma 4.8, p. 20, TeX lines 2269–2281

> **Lemma 4.8 (Gluing).** Given a structural kernel \(\mu(G,L)\), and subgraphs \(G^A,G^B\leq G\), such that each structural c-component \(G^c\leq G\) is a sub-graph \(G^c\leq G^A\) or \(G^c\leq G^B\), then there is a regular functional computing \(\mu(G,L)\) from \(\mu(G^A,L\cap\mathcal N^A)\) and \(\mu(G^B,L\cap\mathcal N^B)\).

[Lemma 4.8, p. 20](https://arxiv.org/pdf/2609.03697v3#page=20)

### Lemma/Definition B.12, p. 47, TeX lines 5078–5122

> **Lemma/Definition B.12 (Simplified Graphs).** Given a structural model \((G,L)\), then for any \(L'\subset\mathcal N_{\mathrm{inner}}\), \(\mu(G,L\cup L')=\operatorname{marg}_{L'\setminus L}(\mu(G,L))\) can be regularly computed from \(\mu(G,L)\).
>
> Further, for a sub-set \(B\subset L\) with \(\operatorname{Desc}_G(B)\subset B\), there is a \(G\)-causal order \(\pi\) putting \(B\) at the end, i.e. such that \(\forall n\in\mathcal N\,\forall b\in B\): \((n\geq b\Rightarrow n\in B)\). Using this \(\pi\), the sub-graph \(G'\leq G\) with nodes \(\mathcal N_{\mathrm{inner}}'=\mathcal N_{\mathrm{inner}}\setminus B\) and \(\mathcal N_{\mathrm{outer}}'=\operatorname{Pa}_G(\mathcal N_{\mathrm{inner}}')\setminus\mathcal N_{\mathrm{inner}}'\subset\mathcal N_{\mathrm{outer}}\) (with \(B\subset L\subset\mathcal N_{\mathrm{inner}}\) removing \(B\) only removes inner nodes, however, some of the original arguments, i.e. outer nodes, may only be relevant to nodes in \(B\), in which case we can discard them) satisfies
> \[
> \mu(G',L\setminus B,\pi)=\mu(G,L,\pi).
> \]
> We call \((G',L\setminus B)\) a direct simplification of \((G,L)\). There is a unique maximal such \(B\) (in the sense that any \(B'\) satisfying the hypothesis is a subset \(B'\subset B\)), and we call the corresponding (minimal) \(G'\) simplified. The maximal \(B\) can be constructed in practice as described by the proof.
>
> Combining both, given a sub-set \(B\subset\mathcal N_{\mathrm{inner}}\) with \(\operatorname{Desc}_G(B)\subset B\), define \(L':=B\setminus L\), and again the sub-graph \(G'\leq G\) with nodes \(\mathcal N_{\mathrm{inner}}'=\mathcal N_{\mathrm{inner}}\setminus B\) and \(\mathcal N_{\mathrm{outer}}'=\operatorname{Pa}_G(\mathcal N_{\mathrm{inner}}')\setminus\mathcal N_{\mathrm{inner}}'\subset\mathcal N_{\mathrm{outer}}\), then \(\mu(\mathcal G',L\setminus B)\) can be regularly computed from \(\mu(\mathcal G,L)\), we call this construction a simplification.

[Lemma/Definition B.12, p. 47](https://arxiv.org/pdf/2609.03697v3#page=47)

## 2. Readings of Conjecture D

**CORRECT — lines 9–19, with a qualification concerning authorial intent.** Line 11 quotes v3 correctly. The earlier answer’s quotation at ANS-784 lines 124–130 agrees with v1, p. 20. The revision adds explicit lemma numbers and specifies how the decomposition phase operates. [Version 1, p. 20](https://arxiv.org/pdf/2609.03697v1#page=20) · [Version 3, p. 29](https://arxiv.org/pdf/2609.03697v3#page=29)

Three distinctions resolve most of the ambiguity.

1. **The named graphical rules.** Lemma 4.5 permits deletion of any descendant-closed inner set. Its surviving inner nodes keep their original hidden statuses. The first claim of B.12 permits changing the hidden set while retaining the graph. The last claim of B.12 uses that freedom only on observed nodes about to be deleted. These give different outputs. The report’s separation of \(S\) and \(H\) is exact. [§4.3, pp. 19–20](https://arxiv.org/pdf/2609.03697v3#page=19) · [§B.3, p. 47](https://arxiv.org/pdf/2609.03697v3#page=47)
2. **The decomposition algorithm.** `CGDecomp` first extracts a structural c-component, chooses a latent set within the extracted graph, marginalizes, simplifies maximally and either yields or recurses. Theorem 1’s blocks contain these branches. They also allow more choices than the algorithm. The remark explicitly includes the trivial latent-set choice. Lemma F.27 again associates the decomposition phase with component extraction and B.12. [Algorithm, p. 55](https://arxiv.org/pdf/2609.03697v3#page=55) · [Lemma F.27, p. 88](https://arxiv.org/pdf/2609.03697v3#page=88)
3. **The final query.** On p. 38 the authors assemble a time series and marginalize to the last \(Y\). On p. 41 they glue twice and then marginalize \(Z\) to pass from Fig. 8(vii) to (viii). The latter example even distinguishes an earlier marginalization followed by deletion under Lemma 4.5 from the final marginalization. These passages give direct evidence for a separate query-output step. [Example A.1, p. 38](https://arxiv.org/pdf/2609.03697v3#page=38) · [Example A.3, p. 41](https://arxiv.org/pdf/2609.03697v3#page=41)

**INTERPRETATION.** Of the two readings in the report, the named-rule or component-first reading is more likely for the ordering of the authors’ graphical search. Section 4.3 and the paragraph immediately before D describe assembling a query from decomposed pieces. `EDAIdentify` ends with a search for the specified model \((G,L)\). The worked examples suggest that the authors also regard taking a final marginal of an assembled answer as routine. B.5 even discusses marginalizing inputs to make a gluing legal. Thus the broader reading is a fair issue to raise, and the practical convention most consistent with the examples is **decompose, assemble, then marginalize if necessary**. The printed algorithm still takes a fixed latent set as part of its target. A proof of Theorem 3 alone supplies no proof that this algorithm searches over all suitable less-hidden targets. [Main text, p. 20](https://arxiv.org/pdf/2609.03697v3#page=20) · [EDAIdentify and D, p. 29](https://arxiv.org/pdf/2609.03697v3#page=29) · [SVSearch, p. 55](https://arxiv.org/pdf/2609.03697v3#page=55) · [Example B.24, p. 56](https://arxiv.org/pdf/2609.03697v3#page=56)

**GAP if presented as an unconditional resolution of every reading of D.** The antecedent says “by graphical operations” without enumerating them. The conclusion names the lemmas. A regular functional can be available without being a primitive graphical operation of §4.3. The repair is to retain the explicit rule sets in lines 15–17 and to state that the normalized computation has the same inputs available and computes the same structured target. Equality as functions on arbitrary off-model input tuples would be a stronger claim. The report’s actual theorems use model derivability.

## 3. Definitions and Theorem 1

**PROVED — CORRECT for the stated calculus.** The following checks also apply to ANS-784 §3.1–3.2, lines 183–256.

| Report lines | Verdict | Check |
|---|---|---|
| 23 | CORRECT with a convention to make explicit | Fix the parent assignment as well as the kernel. Definition 4.4 permits redundant outer nodes. The report chooses minimal outer sets. In a gluing operand, an outer node must belong to the target and be outside its hidden set, since the input latent set is \(L\cap\mathcal N^A\) and is inner. For required parents this also follows from component coverage, as proved below. |
| 25 | CORRECT | Every hidden ancestor of an observed node reaches its first observed descendant along a witness path. Each hidden parent of a component member consequently belongs to that class. An idle node has only idle hidden descendants. B.16 expressly excludes the trivial class from structural components. |
| 29–32 | CORRECT | The deletion set can contain observed nodes. The condition is descendant closure. Hiding acts only on observed inner nodes after removing any already hidden ones from the proposed set. |
| 34 | CORRECT | Finite computations can be unrolled into trees with reuse of known inputs. Revealing follows by extracting the other components and gluing with the supplied revealed piece. Revealing can split the affected component, and every resulting piece is contained in that supplied model. |
| 38 | CORRECT | The block extension means every block, including its internal hiding, is performed before assembly. The executable outputs of `CGDecomp` are covered. |
| 40–42, Lemma 1 | CORRECT | If \(Q\le A\), every generating witness within \(Q\) survives in \(A\). Conversely every witness in \(A\) survives in \(T\). Thus the equivalence class containing an observed member of \(Q\) in \(A\) contains exactly the inner nodes of \(Q\). Its outer parents, alignment and hidden set agree. |
| 44–46, Lemma 2 | CORRECT | For each operand the restricted deletion is descendant-closed. No deleted parent can be required by any surviving inner node. Each new component is contained in one old component, since every surviving witness existed before deletion. Its entire parent set is available in the simplified covering operand. |
| 48, termination | CORRECT | Count unary decomposition occurrences paired with gluing descendants in the expression tree. Moving \(S\) across a binary glue loses the pair with that glue. Each lower glue remains under one of the replacement \(S\)'s. Moving \(C\) discards the intervening glue and a branch. Ancestors gain no gluing descendants. Count each component-first block as one decomposition. This proves termination even with duplicated inputs. |

The key source conditions are in [Definitions 4.2–4.4, p. 18](https://arxiv.org/pdf/2609.03697v3#page=18), [Definition B.16, pp. 49–50](https://arxiv.org/pdf/2609.03697v3#page=50), and [Lemma B.21 and Corollary B.23, p. 54](https://arxiv.org/pdf/2609.03697v3#page=54).

**PROVED — outer-node detail for lines 23, 31 and 46.** Suppose \(h\) is hidden in a gluing target and is an outer parent in an operand \(A\). It has a child that is inner in \(A\). Follow descendants inside \(A\). If any is observed, the first observed endpoint gives a witness in the target, yet that alone need not force \(A\) to cover the component. The decisive condition is the input specified by 4.8, namely \(L\cap\mathcal N^A\). It would contain the outer node \(h\), violating the definition of a structural model. Thus the inherited-status condition must include outer nodes when checking admissibility. For the *covering* operand, closure of each component under hidden parents already ensures that every required external parent of the component is observed or outer. For S, retaining only required parents removes any unused arguments. For an exact target with extra isolated outer nodes, a last glue of two copies of its minimal-outer version restores the extra arguments by 4.8. Redundant input arguments can be discarded by the empty deletion in 4.5. This justifies the convention and indicates how to state the result without it.

**ANS-784 §3.2, lines 214–224, 228–242 and 246–254 — CORRECT.** The same two lemmas and the same inversion count work with the actual v3 gluing hypothesis. In particular, no argument requires the two operands to cover the idle inner nodes of the target. The operational statement survives the change of wording between versions.

## 4. Theorem 2

**PROVED — CORRECT, lines 52–58.** The counterexample is to the strict ordering with standalone hiding and a fixed structured target.

| Lines | Verdict | Independent check |
|---|---|---|
| 52 | CORRECT | Both starting graphs are legal. The kernel of \(Y\) retains \(X\) as its argument. The target has one observed inner node \(Y\) and no outer argument. |
| 54, first sentence | CORRECT | With both nodes observed there are two singleton structural components. The component of \(Y\) has outer parent \(X\), exactly as required. Gluing produces the joint kernel, and hiding \(X\) integrates it out. |
| 54, unary phase | CORRECT | S and C take subsets of inner nodes. H changes only the hidden set. Each decomposition leaf therefore contributes at most one inner node to assembly. |
| 54, first offending glue | CORRECT | Take a bottom-up ordering of the gluing phase. At its first output with hidden inner \(X\) and observed inner \(Y\) carrying the prescribed edge, the path \(X\to Y\) puts both in a single structural component. One input already contains both as inner nodes with those statuses. This contradicts first occurrence. Any additional vertices in intermediate models leave that argument valid. |
| 56 | CORRECT | \((2/3)(1/4)+(1/3)(3/4)=2/12+3/12=5/12\). |
| 58 | CORRECT | The obstruction applies to the two specified input pieces. The extraction phase and completeness of the full identification procedure require additional hypotheses. |

An equivalent hand check counts all states over the fixed edge. With minimal outer sets there is one empty state, four singleton states, and four two-inner states. After all unary operations on the inputs one has the empty state and all four singleton states. Gluing produces the observed joint and the model with \(Y\) hidden and \(X\) observed. It also produces the all-hidden model by vacuous coverage. The only missing state has \(X\) hidden and \(Y\) observed. Free hiding supplies it from the joint. This also confirms ANS-784 lines 258–311.

**COMPUTED.** My independent program found exactly \(8\) versus \(9\) reachable states with minimal outer sets, and \(13\) versus \(14\) when redundant outer nodes were allowed. In each comparison the sole difference was the target \((I,L,O)=(\{X,Y\},\{X\},\varnothing)\). Exact rational arithmetic gave \(5/12\). Section 6 below describes the program and the full two-vertex enumeration.

## 5. Theorem 3

**PROVED — CORRECT, lines 62–80.** The potentially difficult point is the gluing step in line 80. The two inductive lifts can disagree about which hidden vertices were originally observed. The proof correctly uses one lift per target component. The details below justify that choice and the subsequent assembly.

Write \(I(M)\) for the inner set. Call a model **normal** here if it is derivable by S and C on the inputs followed by G alone. Let \(W(M)\) consist of the directed paths from a hidden inner node to an observed inner node with all internal nodes hidden. A path identifies all its vertices in the structural equivalence relation. Conversely the links via a common hidden confounder already follow by joining two such paths. Thus the non-idle classes can be computed by joining the vertices along these paths and including every observed singleton.

### Statement and assembly

| Lines | Verdict | Check |
|---|---|---|
| 62 | CORRECT | The asserted factorization keeps the graph, kernels and parent assignments of the target. It lifts some hidden inner nodes to observed status and hides precisely those nodes at the end. The final set may be empty. |
| 64 | CORRECT with a wording clarification | Define “normal” explicitly for the derivation of \(\widetilde M\), before the final H. Theorem 1 gives closure of this class under appending S or C. This is the meaning needed throughout the induction. |
| 66 | CORRECT | The nonempty-\(K\) hypothesis covers the case of no structural components. Every actual finite derivation in the report’s calculus already has a leaf. |
| 68, unions | CORRECT | Form each union by taking the union of the inner sets, all inherited incoming edges, and precisely the required external parents. A former outer node can become inner in the union. Outer parents of the selected components within the ambient inner set are observed, so this causes no hidden-status conflict. |
| 68, gluings | CORRECT | Start with \(U_1=P_1\). For \(j\ge2\), every witness in \(U_j\) is an ambient witness, and all witnesses internal to each selected component survive. Thus its components are precisely the selected \(P_i\). They are covered by \(U_{j-1}\) and \(P_j\). |
| 68, last glue and \(k=0\) | CORRECT | Gluing requires component coverage and permits the same operand twice. All omitted inner nodes are idle. For \(k=0\), S may delete every inner node, leaving the empty model. Two copies suffice because the coverage condition is vacuous. |

The last step uses the exact wording of 4.8 and B.21. A rule requiring the target to be the literal union of the operand node sets would require a separate argument. The source imposes component coverage. [Gluing, p. 54](https://arxiv.org/pdf/2609.03697v3#page=54)

### Lemma 4

**Lines 70–72 — CORRECT.** Here is a detailed proof including the endpoints and outer parents. Put \(\widetilde L=L\setminus R\), let \(D\) be the idle hidden vertices of \(M\), and put \(J=I(Q)\).

1. **Deletion is legal.** If a descendant of an idle hidden node were observed in \(M\), the path to the first observed vertex would witness non-idleness. A descendant with an observed descendant gives the same contradiction. Thus \(D\) is descendant-closed. The graph of \(\widetilde M\) is identical, so S may delete \(D\) there, even when some members of \(D\) were observed in \(\widetilde M\).
2. **Every witness of \(M'\) stays in one old class.** Its start and internal vertices are hidden in \(M\). Its last vertex \(y\) is either observed in \(M\) or belongs to \(R\setminus D\). In the second case append an \(M\)-witness starting at \(y\). Acyclicity prevents a repeated vertex. The concatenation is an \(M\)-witness. In either case every vertex on the original path belongs to one structural class of \(M\).
3. **Restriction gives exactly the desired witnesses.** A witness of \(M'\) meeting \(J\) lies entirely in \(J\) by step 2. The incoming edges and hidden statuses on \(J\) are exactly those of \(\widehat Q\). Conversely, a witness of \(\widehat Q\) survives in \(M'\) because \(J\cap D=\varnothing\). Observed singletons also agree. No chain of witness links can cross the boundary of \(J\).
4. **Coverage includes newly observed vertices and hidden vertices.** Every observed vertex of \(\widehat Q\) is included by reflexivity. For a hidden \(h\) of \(\widehat Q\), take its \(M\)-witness and stop at the first subsequent vertex observed in \(\widetilde M\). Such a vertex exists because the original observed endpoint remains observed. The truncated path lies in \(J\) and witnesses \(h\) in \(\widehat Q\). Hence \(\widehat Q\) has no idle inner vertex.
5. **Equality as models.** Each class just identified has the same incoming edges, parent assignments, kernels and required outer parents in \(M'\) and \(\widehat Q\). Every outer parent of \(Q\) is a parent of some covered inner vertex and therefore also appears in the corresponding extracted model. This proves the coverage statement even when “nodes” includes required outer nodes.

Deleting the idle vertices *of \(M\)* in line 70 is essential to the proof as written. It ensures that an endpoint newly observed in \(M'\) can be extended to an observed endpoint in \(M\).

### Induction

| Lines | Verdict | Check |
|---|---|---|
| 74, input | CORRECT | A leaf gives a normal derivation with \(R=\varnothing\). If \(K=\varnothing\), there is no finite input-rooted derivation and the theorem is vacuous. |
| 74, H | CORRECT | For \(R'\) observed in \(H_R(\widetilde M)\), \(H_{R'}H_R(\widetilde M)=H_{R\cup R'}(\widetilde M)\). |
| 76, S | CORRECT | The same deletion is legal on the lift. The retained hidden set is \((\widetilde L\setminus D)\cup(R\setminus D)\). Outer-parent trimming depends only on the retained graph. Line 64 normalizes the S step. |
| 78, C | CORRECT | The model \(M'\) from Lemma 4 is normal by line 64. Apply C to extract the components of \(\widehat Q\), use Lemma 3 to assemble it, then hide \(R\cap I(Q)\). The normal derivability of \(M'\) is implicit here. |
| 80, choice of lifts | CORRECT | For each target component \(Q\), select a covering operand by Lemma 1. If that operand has lift \(A=H_{R_A}(\widetilde A)\), take \(R_Q=R_A\cap I(Q)\), and use the corresponding formula for \(B\). Lemma 4 and lines 64, 78 give a normal derivation of the lifted piece. |
| 80, common lift | CORRECT | The \(I(Q)\) are disjoint. Outer nodes shared between pieces never belong to \(R\), since every external parent of a component is observed in the target or outer. Thus \(R=\bigcup_Q R_Q\) gives precisely the chosen hidden status on each piece in \(\widetilde T=(G,L\setminus R)\). |
| 80, witnesses and idle nodes | CORRECT | A witness ending in \(R\) extends to a target witness because each member of \(R\) is non-idle in \(T\). All other witnesses already end at a target observation. Conversely a witness in a lifted piece is a witness in \(\widetilde T\). An idle vertex of \(T\) cannot acquire an observed descendant in \(R\), since every such descendant has an observed descendant in \(T\). |
| 80, conclusion | CORRECT | The component families agree, including singleton observations. Lemma 3 assembles \(\widetilde T\), including any idle remainder. The union \(R\) lies in \(L\), and \(H_R(\widetilde T)=T\). The zero-component case uses \(R=\varnothing\). |

A useful editorial change at line 80 is to replace “Each has a normal derivation by Lemma 4” with “Each is extracted by C from the corresponding normally derivable \(M'\) of Lemma 4, using closure under S and C.” This makes the dependency explicit. I found no circular use of Theorem 3.

## 6. Independent exact computation

**COMPUTED.** I wrote the finite-state engine before inspecting the submitted `closure.py`. The independent engine and the subsequent comparison driver are `audit.py` and `compare.py`. Both run with Python 3.9.6 and the standard library.

The engine represents a state by three sets \((I,L,O)\). It grows directed paths backwards from each observed vertex through hidden parents and merges the resulting intersecting groups. For each potential gluing target it enumerates compatible operand pairs and checks whether their sets of *uncovered* components are disjoint. It allows equal operands and targets containing idle vertices missing from both inputs. A work list then closes the seed under the resulting unary and binary implications. This tests the gluing definition directly, without using Lemma 3 or the normal form to generate the unrestricted closure.

Let \(D\) denote closure under S and C, \(D_H\) closure under S, C and H, \(J\) closure under G, and \(F_H\) unrestricted closure under all four rules. The program compared the unrestricted named rules with \(J(D(K))\), the corresponding two closures allowing component-first blocks, and \(F_H(K)\) with \(\bigcup_{M\in J(D(K))}\{H_R(M)\}\). It also computed the separate comparison \(F_H(K)\ne J(D_H(K))\).

### Exact replay of the report’s knowledge sets

After the independent implementation, I matched the report’s state ordering, graph ordering, seed sizes and pseudorandom draws. The last two columns count failures when C is removed from the initial phase for Theorem 1, or when the final H is restricted to at most one vertex for Theorem 3.

| Vertices and knowledge sets | Cases | Failures of A / blocks / C | Full exceeds S,C,G | Full exceeds early H | No C | Hide one |
|---|---:|---:|---:|---:|---:|---:|
| 1, all | 8 | 0 / 0 / 0 | 0 | 0 | 0 | 0 |
| 2, all | 1,024 | 0 / 0 / 0 | 176 | 48 | 128 | 0 |
| 3, sizes 1–3 | 26,424 | 0 / 0 / 0 | 10,579 | 4,072 | 7,992 | 1,469 |
| 3, 400 draws per DAG | 3,200 | 0 / 0 / 0 | 1,359 | 558 | 1,042 | 175 |
| 4, 300 draws per DAG | 19,200 | 0 / 0 / 0 | 11,814 | 6,272 | 9,539 | 3,938 |
| 5, 3 draws per DAG | 3,072 | 0 / 0 / 0 | 2,324 | 1,490 | 2,019 | 1,265 |
| **Total** | **52,928** | **0 / 0 / 0** | **26,252** | **12,440** | **19,678** | **6,847** |

**Correction to the table totals.** Summing the six displayed rows gives \(176+10{,}579+1{,}359+11{,}814+2{,}324=26{,}252\), \(48+4{,}072+558+6{,}272+1{,}490=12{,}440\), \(128+7{,}992+1{,}042+9{,}539+2{,}019=20{,}720\), and \(1{,}469+175+3{,}938+1{,}265=6{,}847\). The **No C** total is **20,720**.

### Additional independent ranges

With minimal outer sets I also tested all knowledge sets of size \(0\) through \(3\) on all eight ordered three-vertex DAGs, giving 26,432 cases. On each of the 64 four-vertex and 1,024 five-vertex ordered DAGs I tested the set of all observed one-inner mechanisms and one independently drawn subset of the entire state space. The respective counts were 128 and 2,048. All three normal-form comparisons passed. The early-H obstruction occurred in 4,072, 73 and 1,191 cases respectively.

Allowing every redundant outer-node set, I tested all 16 knowledge sets at one vertex and all 81,920 across the two ordered two-vertex graphs. The edgeless graph has 16 states, the one-edge graph 14. All three normal-form comparisons passed, and 1,792 two-vertex cases distinguished unrestricted H from early H. The final audit run reported a peak resident set of 16,285,696 bytes.

### Referee findings on the computation paragraph

- **CORRECT — line 84, main comparisons and total.** The 52,928 runs, zero failures and detection of both controls were reproduced. Random samples count draws and may repeat.
- **WRONG — line 84, “all sets of at most 3 known models for 3 nodes.”** `programs/closure.py` lines 174–180 and 210 start at size one. The empty set is omitted for each of eight graphs. The logged \(8(27+351+2925)=26{,}424\) is correct for sizes 1–3. Change the wording to “all nonempty sets of at most 3 known models.” The added empty sets give no failures.
- **GAP — line 84, “strictly larger than ‘all of S, C, H first, then G’ in many cases.”** The submitted `strictH` at lines 125–129 and 154 compares `full` with `normal`, which uses S and C alone before G. Lines 196–202 make the stronger comparison only for the designated pair. The independent **Full exceeds early H** column repairs the evidence. The difference is already visible at two vertices, with 48 versus 176 cases.
- **CORRECT with clarification — lines 84 and `closure.py` 130–143.** For blocks, the logged normal side starts with `blocks(K)` and then closes under S and C. It omits an explicit iteration of blocks after S. This suffices because C after S can be performed by extracting the original containing component first and then restricting the same deletion to it and extracting again. Indeed the retained witnesses of that class lie inside the original component, and all surviving witnesses there are ambient surviving witnesses. The independent checker also closed the entire unary block rule to a fixed point before gluing.
- **CORRECT — line 84, two-node results attributed to ANS-784 §3.5.** My independent counts agree with the distinguishing outputs in that section. I did not audit the provenance or execution history of its two earlier programs.

## 7. Prior-work checks

**SEARCH RECORD — 26 December 2026 JST.** I read the local clock with `TZ=Asia/Tokyo date` during the searches. The checks below concern the requested paper and ordering statements. They support no claim of novelty.

- **DataCite.** The DOI record reports v3, zero recorded citations and no related identifiers. I searched the arXiv number, the DOI as a related identifier, the title phrase, the conjecture title, `CGDecomp`, the authors together with causality, and combinations of gluing, c-components, causal identification and marginalization. The title search returned four records, including the source. The author-and-causality query returned the source. The other examined records supplied no resolution. [DataCite record](https://api.datacite.org/dois/10.48550/arXiv.2609.03697) · [Title search](https://api.datacite.org/dois?query=%22Symmetries%20and%20Causality%22) · [Conjecture-title search](https://api.datacite.org/dois?query=%22Decomposition%20Before%20Assembly%22)
- **Citing papers.** OpenAlex returned one citing work. I retrieved its 43-page PDF and examined the citation context and bibliography. Akbar et al. cite Rabel and Runge in the related-work discussion of symmetry as an assumption for point identification, on p. 10. Full-text searches for the authors, identifier, gluing, c-components, `CGDecomp`, Conjecture D and the conjecture title located no treatment of the ordering problem. OpenCitations returned an empty list. Semantic Scholar’s paper and citations endpoints both returned HTTP 429, so its current list could not be independently confirmed. [OpenAlex incoming citations](https://api.openalex.org/works?filter=cites:W7208710444) · [Akbar et al., *Symmetry-Informed Causal Partial Identification*, p. 10](https://arxiv.org/pdf/2610.09230#page=10) · [OpenCitations](https://api.opencitations.net/index/v2/citations/doi:10.48550/arxiv.2609.03697)
- **GitHub issues and pull requests.** I searched the seven repositories below for the identifier, the authors together, the title phrase and the conjecture title. I additionally searched `CGDecomp` in the unsolved-science issues and gluing with c-components in open-math-agents PRs. I found no relevant resolution. The latter PR query produced unrelated reviews. [trureturing](https://github.com/the-omega-institute/trureturing) · [open-math-agents](https://github.com/lefttosolve2/open-math-agents) · [kiwi-math-slopdrop](https://github.com/aadrianvv/kiwi-math-slopdrop) · [open-math-swarm](https://github.com/AccelerateHumanity/open-math-swarm) · [unsolved-science issues](https://github.com/Okidoki9903/unsolved-science/issues) · [formal-papers-2025](https://github.com/google-deepmind/formal-papers-2025) · [formal-papers-2026](https://github.com/google-deepmind/formal-papers-2026)
- **Repository contents.** GitHub code search returned HTTP 429 for six repositories. The 2026 formal-papers identifier query returned no match. I searched available local snapshots of the first five repositories for the identifier, title phrase, conjecture title, `CGDecomp` and “Rabel and Runge”, and separately searched the open-math-agents `upstream/main` tree at `382e5f7d5de983d98dfb7e2d3a0f6595284f2c6e`. No relevant match surfaced. For the two formal-papers repositories I checked the complete nonrecursive `arxiv` directory listings, with 4,225 and 4,837 entries respectively. Neither contained `2609.03697`. Recursive GitHub tree responses were truncated, so these directory checks establish coverage of paper identifiers only. [2025 index](https://github.com/google-deepmind/formal-papers-2025/tree/main/arxiv) · [2026 index](https://github.com/google-deepmind/formal-papers-2026/tree/main/arxiv)
- **Catalogue and web search.** I verified that Q803 is marked open and refers to Conjecture D in the earlier section numbering. Q802 concerns Conjecture B. Searches combining the identifier, conjecture title, `CGDecomp`, gluing and structural c-components returned the source, mirrors and problem listings. [Catalogue data](https://github.com/10m-u/open-problems-catalog/blob/main/data/problems.csv) · [Emergent Mind listing](https://www.emergentmind.com/open-problems/decomposition-before-assembly)

**Line 86 — CORRECT as a limited search report, with an update.** The cited paper can now be described from its text, and OpenAlex supplied the same citing work. The catalogue records an earlier formulation. Coverage of current repository contents and citation indexes remains partial.

## 8. Final verdicts

| Result | Verdict | Evidentiary status |
|---|---|---|
| ANS-784 §3.1–3.4, lines 183–324 | **CORRECT** | **PROVED** for the specified structured-model operations |
| Report lines 9–19 | **CORRECT** with scope qualification | v3 text verified. Intended scope is an **INTERPRETATION** |
| Lemmas 1–2 and Theorem 1, lines 38–48 | **CORRECT** | **PROVED**, including component-first blocks |
| Theorem 2, lines 52–58 | **CORRECT** | **PROVED** and **COMPUTED** for the two-node obstruction |
| Lemmas 3–4 and Theorem 3, lines 62–80 | **CORRECT** | **PROVED** for arbitrary finite derivations, independently **COMPUTED** through five vertices in the ranges given |
| Computation paragraph, line 84 | **CORRECT** main results, **WRONG** empty-set wording, **GAP** in the interpretation of `strictH` | **COMPUTED** with corrections above |
| Prior-work paragraph, line 86 | **CORRECT** as a bounded account | Search limitations recorded above |

The report’s mathematical conclusion can be stated precisely as follows. For the named rules, every reachable structured model admits decomposition before gluing. Component-first hiding preserves that ordering. Free hiding defeats strict ordering on \(X\to Y\), and every derivation with free hiding admits a single final marginalization after an S,C-then-G derivation. The last assertion permits assembly of a model with more observed nodes than the requested target. That difference is consequential for the search algorithm on page 29.