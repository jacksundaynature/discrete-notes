**Referee report ANS-802**

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-101](../papers/degeneracy-symmetric-difference-not-awesome/paper.md) with a random construction, which is not included; the line numbers refer to that draft. The published text uses the deterministic construction of Section 4 of this report instead. The programs and data of the author of this report are not included. In this copy the request number in the title is replaced. Nothing else was changed. SHA-256 of the original report: `77f69e917629cbe2729d94b2eb4812ea3075d437c9d533419803bed9f19bf5c0`.

**Verdict: the mathematical result is PROVED.** Lemma 3, the deletion construction, and Theorem 1 are correct. The corollary is correct for degeneracy’s canonical hyperparameterisation and for the natural max–min hyperparameterisation of symmetric difference specified below. The latter identification should be made explicit.

The degeneracy conclusion was announced in 2023. I found an additional contemporary announcement, but no published proof. This is a bounded search result, not evidence that no proof exists. No novelty is claimed.

A simpler deterministic construction, with a complete explicit finite specification, is given below.

The line references concern the reviewed `paper.md`, SHA-256:

```text
f1f92d957ae8603ea27fb433c9f94143a716780b3b4e31f22ef8abeda4845aac
```

Mathematical assertions below are labelled **PROVED**, finite experimental results **COMPUTED**, and unresolved possibilities **CONJECTURED** where applicable. Literature findings are identified separately as source observations.

**1. Line-by-line mathematical audit**

| Draft lines | Verdict | Explanation |
|---|---|---|
| 39–41: choice of \(c,\delta,M\) | **CORRECT** | Fix \(k\ge1\) first. These constants then remain fixed as \(N\) increases. We have \(e^3c^2\delta/16=1/2\) and \(\delta M\ge2c/\delta\), exactly the inequalities subsequently needed. |
| 43: probability space and blocks | **CORRECT** | Fix the partition before sampling \(R\). Take sufficiently large multiples of \(M\), in particular \(N>c\), so that \(c/N\) is a valid probability. |
| 45–49: simultaneous conclusions of Lemma 3 | **CORRECT** | Each failure probability tends to zero; their sum therefore tends to zero. Constants depending on fixed \(k\), including the potentially enormous \(M\), cause no problem. |
| 51–53: union bound | **CORRECT** | If \(e_R(S)\ge2s\), some set of \(2s\) possible edges is present. The displayed estimate follows. When \(\binom{s}{2}<2s\), the event is impossible and its probability is zero. |
| 55: \(s\le\sqrt N\) | **CORRECT** | The sum is bounded by a geometric series with ratio \(e^3c^2/(16\sqrt N)\), which tends to zero. |
| 55: \(\sqrt N<s\le\delta N\) | **CORRECT** | The summands are at most \(2^{-s}\); the corresponding geometric tail tends to zero. There is no missing factor of \(N\). |
| 57: edge count | **CORRECT** | The mean is \(2k(N-1)\), and the variance is at most the mean. Both thresholds are separated from the mean by a positive linear multiple of \(N\), for sufficiently large \(N\), including when \(k=1\). |
| 59: expected configuration counts | **CORRECT** | All four expectations have the stated upper bounds. Paths in (iv) have three distinct vertices and unordered endpoints. See the explicit counts below. |
| 61: deleting configuration edges | **CORRECT** | At most \(\sqrt N\) edges need be deleted. Overlapping configurations only decrease the number of distinct deleted edges. Edge deletion cannot create any forbidden configuration. |
| 61: at least \(kN\) edges survive | **CORRECT** | The lower bound is \((k+\tfrac12)N-\sqrt N\ge kN\). |
| 61: nonempty \(k\)-core survives | **CORRECT** | If every vertex were removed, each step would remove at most \(k-1\) remaining edges. The total would be at most \((k-1)N<kN\), contradicting the surviving edge count. |
| 61: definition of \(G_k\) | **CORRECT** | Completing each surviving block to a clique does not alter \(Q\). All later estimates distinguish \(Q\)-edges from added block edges. |
| 63–65: property (A) | **CORRECT** | Triangle-freeness prevents \(Q\)-edges between two \(Q\)-neighbours of a vertex; deletion of (iv) prevents those neighbours from sharing a block. Thus block completion preserves their independence. |
| 69: lower bound for \(\alpha\)-degeneracy | **CORRECT** | Taking the induced subgraph \(G_k\) itself in the maximum gives the claimed lower bound. |
| 71: lower bound for \(\alpha\)-symmetric difference | **CORRECT** | Two distinct common \(Q\)-neighbours would give a \(4\)-cycle. At most one candidate belongs to the block of \(y\). After excluding \(y\), at least \(k-3\) candidates remain. In fact, the bound improves to \(k-2\); see below. |
| 73: induced-subgraph quantifiers | **CORRECT** | The argument applies to every non-null induced subgraph. Applying it again inside \(H\) proves a degeneracy bound, rather than merely a minimum-degree bound. |
| 73: \(p=1\) | **CORRECT** | Such an \(H\) is edgeless. Handling this separately is necessary for the subsequent estimate \(p+2\le2p\). |
| 75: block occupancy bound | **CORRECT** | Each of the original \(N/M\) blocks contributes at most \(p\) vertices. The original ambient \(N\), rather than \(\lvert V(Q)\rvert\), is used consistently. |
| 77: within-block degrees | **CORRECT** | Each vertex has at most \(p-1\) neighbours in its block. There are no within-block \(Q\)-edges. |
| 79: \(\lvert S\rvert\le\delta N\) | **CORRECT** | The average \(Q[S]\)-degree is strictly less than \(4\), so some vertex has integer degree at most \(3\). Its \(H\)-degree is at most \(p+2\le2p\) for \(p\ge2\). Equality at \(p=2\) is harmless. |
| 81: \(\lvert S\rvert>\delta N\) | **CORRECT** | Block occupancy forces \(p>\delta M\ge2c/\delta\). The global edge bound then gives a vertex of \(Q[S]\)-degree less than \(2c/\delta<p\), and hence \(H\)-degree less than \(2p\). |
| 83: symmetric-difference upper bound | **CORRECT** | Choose a low-degree vertex in \(H\), then one in \(H-x\). The second degree must be measured in \(H-x\), as written. Their relevant neighbourhoods cover \(D_H(x,y)\). Repeating this in every induced subgraph proves the parameter bound. |
| 25–31: Theorem 1 and Corollary 2 | **CORRECT**, with a formal specification to add | Both binding functions are linear and independent of \(k\). Both independence variants are unbounded. Specify the symmetric-difference hyperparameterisation explicitly. |
| 87: nonconstructive nature of this proof | **CORRECT** | The displayed argument establishes existence without presenting particular graphs. The deterministic construction below provides an alternative. |

There is **no WRONG step** in the requested mathematical argument.

Here are fuller checks of the places most likely to conceal a gap.

**PROVED — both parts of the union bound.** Put
\[
A=\frac{e^3c^2}{16}.
\]
The probability of a violating set of size \(s\) is at most \((As/N)^s\). For sufficiently large \(N\), \(q_N=A/\sqrt N<1\), and
\[
\sum_{1\le s\le\sqrt N}\left(\frac{As}{N}\right)^s
\le \sum_{s\ge1}q_N^s
=\frac{q_N}{1-q_N}\longrightarrow0.
\]
Since \(A\delta=1/2\),
\[
\sum_{\sqrt N<s\le\delta N}
\left(\frac{As}{N}\right)^s
\le
\sum_{s>\sqrt N}2^{-s}
=2^{-\lfloor\sqrt N\rfloor}\longrightarrow0.
\]
Empty summation ranges cause no difficulty.

**PROVED — the four expectations.** Writing \(X_i\) for the configuration counts,
\[
\begin{aligned}
\mathbb E X_1
&=\frac NM\binom M2\frac cN
=\frac{c(M-1)}2\le\frac{cM}2,\\
\mathbb E X_2
&=\binom N3\left(\frac cN\right)^3\le\frac{c^3}{6},\\
\mathbb E X_3
&=3\binom N4\left(\frac cN\right)^4\le\frac{c^4}{8},\\
\mathbb E X_4
&=\frac NM\binom M2(N-2)\left(\frac cN\right)^2
\le\frac{c^2M}{2}.
\end{aligned}
\]
Thus \(\mathbb E(X_1+\cdots+X_4)\le C_k\), where \(C_k\) is independent of \(N\), and
\[
\Pr(X_1+\cdots+X_4>\sqrt N)\le C_k/\sqrt N.
\]

For complete precision in line 61, enumerate the bad configurations of the original \(R\), choose one of their edges each, and delete the union of the chosen edges. Every original bad configuration loses an edge, and every bad configuration in a subgraph would already have existed in \(R\).

**PROVED — the large-set argument is uniform.** For any nonempty \(S\subseteq V(Q)\), set \(p=\omega(G_k[S])\). If \(\lvert S\rvert>\delta N\), then
\[
p\ge\frac{M\lvert S\rvert}{N}
>\delta M
\ge\frac{2c}{\delta}.
\]
Also,
\[
\frac{2e_Q(S)}{\lvert S\rvert}
\le\frac{2cN}{\lvert S\rvert}
<\frac{2c}{\delta}<p.
\]
Consequently some vertex has total degree less than
\[
(p-1)+p<2p.
\]
No assumption about \(S\) being typical, random, or large relative to \(V(Q)\) is used.

**PROVED — the symmetric-difference transfer.** For every graph with at least two vertices,
\[
\operatorname{sd}(G)\le2\operatorname{dgn}(G).
\]
Indeed, put \(d=\operatorname{dgn}(G)\). In any induced \(H\) with at least two vertices, choose \(x\) of degree at most \(d\), and choose \(y\) of degree at most \(d\) in \(H-x\). Then
\[
D_H(x,y)\subseteq N_H(x)\cup N_{H-x}(y),
\]
so its cardinality is at most \(2d\). This proves line 83, including its hereditary quantifier.

**PROVED — a small strengthening of line 71.** The original construction actually gives
\[
\alpha\text{-}\operatorname{sd}(G_k)\ge k-2.
\]
If \(xy\notin E(Q)\), begin with all of \(N_Q(x)\): there is no endpoint \(y\) to remove, and at most two candidates are lost.

If \(xy\in E(Q)\), begin with \(N_Q(x)\setminus\{y\}\). None is adjacent to \(y\) in \(Q\), by triangle-freeness. None shares \(y\)'s block, because the \(Q\)-neighbours of \(x\) occupy distinct blocks. Thus at least \(k-1\) candidates survive in this case.

For small \(k\), negative lower bounds are merely vacuous; neither the theorem nor the unboundedness conclusion requires \(k-3\) to be positive.

**2. Definitions and the scope of the corollary**

The accessible unversioned arXiv HTML identifies itself as **2511.05285v3, 23 September 2026**. Its §3.3 uses the max–min neighbourhood hyperparameterisation for degeneracy; §3.2 defines independence variants by replacing cardinality with independence number. Proposition 3.4 supplies the polynomial reverse implication used in the draft. Section 6 defines weak awesomeness and asks Question 6.5. It defines the scalar symmetric-difference parameter, but does not explicitly supply its hypermapping. [*Awesome graph parameters*, §§3.2–3.5 and 6](https://arxiv.org/html/2511.05285)

**PROVED — the degeneracy definitions agree.** For an induced non-null \(H\), define the hypergraph
\[
\mathcal N_H=\{N_H(v):v\in V(H)\},
\qquad
\mathcal F_G^{\mathrm{dgn}}
=\{\mathcal N_H:H\subseteq_{\mathrm{ind}}G,\ H\ne\varnothing\}.
\]
Using cardinality and max–min gives ordinary degeneracy. Replacing cardinality by \(\alpha(G[X])\) gives exactly line 15, because
\[
G[N_H(v)]=H[N_H(v)].
\]

It also agrees with the ordering definition of inductive independence. A bound valid in every induced subgraph permits successive deletion of a vertex with suitably bounded neighbourhood independence. Conversely, in any such deletion ordering, the earliest vertex of an arbitrary induced subgraph has all its neighbours in that subgraph among its later neighbours. Independence number is monotone under taking induced subgraphs.

**GAP — formal specification only, at lines 17–23.** The draft defines a sensible independence variant of symmetric difference, but should explicitly identify the basic hyperparameter whose variant it is. Add the following construction:
\[
\mathcal D_H
=\{D_H(x,y):x,y\in V(H),\ x\ne y\},
\]
\[
\mathcal F_G^{\mathrm{sd}}
=
\{\mathcal D_H:
H\subseteq_{\mathrm{ind}}G,\ \lvert V(H)\rvert\ge2\}.
\]
For \(\lvert V(G)\rvert\ge2\), this is a finite nonempty family of nonempty hypergraphs over \(G\). Here “nonempty hypergraph” means a nonempty family of sets; individual sets \(D_H(x,y)\) may be empty.

The family is preserved by isomorphisms. Therefore
\[
\rho_{\mathrm{sd}}
=(\mathtt{card},\mathrm{maxmin},\mathcal F^{\mathrm{sd}})
\]
is a basic hyperparameter, and its scalar value is the stated symmetric difference. Its independence variant is exactly
\[
\max_{\substack{H\subseteq_{\mathrm{ind}}G\\ \lvert V(H)\rvert\ge2}}
\min_{x\ne y}\alpha(H[D_H(x,y)]).
\]
For graphs of order at most one, extend both values by zero, equivalently using the singleton hypergraph family \(\{\{\varnothing\}\}\).

This completely repairs the formal omission. It does **not** require a change to the graph construction or any inequality.

The appropriate wording is:

> Symmetric difference, with the max–min neighbourhood-difference hyperparameterisation specified above, is neither weakly awesome nor awesome.

One should not claim a result for every possible hyperparameterisation of the same scalar parameter.

**PROVED — the corollary follows with the correct quantifiers.** Take the hereditary closure
\[
\mathcal C=
\{H:H\text{ is isomorphic to an induced subgraph of some }G_k\}.
\]
Every member satisfies
\[
\operatorname{dgn}(H)\le2\omega(H),
\qquad
\operatorname{sd}(H)\le4\omega(H),
\]
with the stated zero convention for very small graphs. Nevertheless, \(\mathcal C\) contains the \(G_k\), so both independence variants are unbounded. Thus polynomial clique-boundedness fails to imply boundedness of either independence variant.

This answers the two named parameter cases in Section 6, negatively, under the specified hyperparameterisations. It supplies two negative instances relevant to Question 6.5. It does **not** classify all weakly awesome basic hyperparameters or produce a weakly awesome parameter that is not awesome.

The symmetric-difference lower bound is a substantive additional argument. It cannot be inferred from unbounded \(\alpha\)-degeneracy alone: \(K_{n,n}\) has \(\alpha\)-degeneracy \(n\), whereas its symmetric difference and independence variant are both zero.

**3. Earlier work and search limitations**

**Source observation — the 2023 degeneracy announcement is confirmed.** Slide 24 of the GRASTA presentation, dated 24 October 2023, explicitly attributes the negative degeneracy result to Girão, McCarty, Steiner, and Wiederrecht and says that it uses a random construction. No proof or polynomial binding function is supplied there. [GRASTA 2023 slides, slide 24](https://www-sop.inria.fr/teams/coati/events/grasta2023/slides/Slides_Milanic_GRASTA_2023.pdf)

**Source observation — an earlier contemporary record also exists.** The MATRIX–IBS workshop problem list, whose front page says it was last updated on 26 April 2023, states Problem 18.2 in terms of clique-bounded degeneracy and bounded \(\alpha\)-degeneracy. Section 18.1 records a negative answer, naming McCarty, Girão, and Steiner, with uncertainty about additional contributors. It contains no construction or proof. This should be added to the draft’s historical discussion. [MATRIX–IBS problem list, §18.1, PDF page 13](https://dimag.ibs.re.kr/home/cook/wp-content/uploads/sites/14/2023/04/Open_Problems_Matrix_IBS_2023-10.pdf)

**Literature-search observation — no published proof was located.** Searches were made on **2026-12-26 JST** using:

- The four announced authors’ names, jointly and in combinations with “degeneracy”.
- “degeneracy is not awesome”, “alpha-degeneracy”, “α-degeneracy”, “inductive independence”, and “clique-bounded”.
- “weakly awesome”, and combinations of “symmetric difference” with “awesome”, “awesomeness”, “awful”, and “clique-bounded”.
- arXiv-indexed results and the accessible source paper.
- Girão’s papers/preprints page, Steiner’s research page and DBLP bibliography, Wiederrecht’s publications page, and McCarty-related publication results. No corresponding proof was identified in this inspection. [Girão’s publications](https://sites.google.com/view/antonio-girao/papers-and-preprints), [Steiner’s research](https://sites.google.com/view/raphael-mario-steiner/research), [Wiederrecht’s publications](https://www.wiederrecht.com/publications)
- GitHub searches for `2511.05285`, `weakly awesome`, and related degeneracy terms. Source-ID searches returned no matches in the inspected `the-omega-institute/trureturing` issue/code searches or `lefttosolve2/open-math-agents` pull-request search. A global exact-phrase code search for “weakly awesome” returned a copy of the source paper, rather than another proof. These are bounded indexed searches, not exhaustive repository audits.

**Related literature identified.** The inductive-ordering literature confirms the ordering formulation and terminology; it does not provide the missing clique-bounded-degeneracy counterexample in the material inspected. [Halldórsson and Tonoyan, *Computing inductive vertex orderings*](https://www.sciencedirect.com/science/article/pii/S0020019021000740)

For symmetric difference, relevant existing work includes:

- Dallard et al., *Functionality of box intersection graphs*, which establishes unbounded ordinary symmetric difference on certain geometric graph classes. [arXiv:2301.09493](https://arxiv.org/abs/2301.09493)
- Dvořák et al., *Bounds on Functionality and Symmetric Difference—Two Intriguing Graph Parameters*. [arXiv:2302.11862](https://arxiv.org/abs/2302.11862)
- Bonnet, Duron, Sylvester, and Zamaraev, *Symmetric-Difference (Degeneracy) and Signed Tree Models*, MFCS 2024. This explicitly distinguishes hereditary symmetric difference from the generally nonhereditary elimination parameter called sd-degeneracy. They must not be conflated when interpreting an independence variant. [Published MFCS paper](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.MFCS.2024.32)

The ordinary symmetric-difference lower bounds in these works do not by themselves establish unboundedness of the independence variant under polynomial clique bounds.

**Blocked searches.** Direct DataCite API requests for “awesome graph parameters” and “alpha-degeneracy”, and a Zenodo API request combining “awesome” and “degeneracy”, were inaccessible through the available web tool. A shell HTTP request also failed at DNS resolution. Search-engine queries restricted to Zenodo and DataCite did not identify a relevant proof, but they do not replace completed API searches. No completeness claim is warranted for either service.

No MathOverflow pages were fetched, and no posts, issues, comments, or uploads were made.

The safe historical statement is therefore:

> The negative degeneracy result was announced in 2023. The sources located here do not provide its proof or binding function. This search did not locate a published proof or an earlier statement of the symmetric-difference or weak-awesomeness conclusions.

In particular, neither 2023 announcement establishes whether the present linear bound was already obtained.

**4. A simpler deterministic construction**

**PROVED.** For every integer \(k\ge1\), there is a deterministically specified finite graph \(G_k\) such that
\[
\alpha\text{-}\operatorname{dgn}(G_k)\ge k,
\qquad
\alpha\text{-}\operatorname{sd}(G_k)\ge k-2,
\]
and every non-null induced subgraph \(H\) satisfies
\[
\operatorname{dgn}(H)\le2\omega(H),
\]
while every induced \(H\) of order at least two satisfies
\[
\operatorname{sd}(H)\le4\omega(H).
\]

The construction uses a regular graph of sufficiently large girth and a greedy colouring of its square. Its proof is shorter than the probabilistic argument. No novelty is claimed for this construction.

Put
\[
t=k^2+1,\qquad L=\max\{4,kt\}.
\]
Take a finite simple \(k\)-regular graph \(Q\) of girth greater than \(L\). A completely explicit finite specification of such a graph is supplied below.

The square \(Q^2\) joins two distinct vertices whenever their distance in \(Q\) is at most two. Since
\[
\Delta(Q^2)\le k+k(k-1)=k^2,
\]
greedy colouring gives a proper colouring with at most \(t\) colours.

Construct \(G_k\) by keeping all \(Q\)-edges and completing every colour class to a clique.

**Independent neighbourhoods.** For each \(v\), the \(k\) vertices of \(N_Q(v)\) have distinct colours, because they are pairwise at distance two in \(Q\). They have no \(Q\)-edges between them, because \(Q\) is triangle-free. Hence \(N_Q(v)\) is independent in \(G_k\), proving
\[
\alpha\text{-}\operatorname{dgn}(G_k)\ge k.
\]

Also, \(Q\) has no \(4\)-cycle, no edge lies within a colour class, and the neighbours of any vertex occupy distinct colour classes. The strengthened pair argument above therefore applies verbatim and proves
\[
\alpha\text{-}\operatorname{sd}(G_k)\ge k-2.
\]

**Hereditary degeneracy bound.** Let \(H=G_k[S]\ne\varnothing\), and put \(p=\omega(H)\). Every colour class contributes at most \(p\) vertices, so
\[
\lvert S\rvert\le tp.
\]
Each vertex has at most \(p-1\) neighbours within its colour class.

If \(p\le k\), then
\[
\lvert S\rvert\le tk\le L.
\]
Since \(Q\) has girth greater than \(L\), \(Q[S]\) is a forest. It has a vertex of degree at most one, whose degree in \(H\) is at most
\[
(p-1)+1=p.
\]

If \(p>k\), every vertex has degree in \(H\) at most
\[
(p-1)+k<2p.
\]

Thus every non-null induced subgraph \(J\) of \(G_k\) has a vertex of degree at most \(2\omega(J)\). Applying this to every \(J\subseteq_{\mathrm{ind}}H\) gives
\[
\operatorname{dgn}(H)
\le2\omega(H).
\]
The general inequality \(\operatorname{sd}(H)\le2\operatorname{dgn}(H)\) gives the required symmetric-difference bound.

The number of colour classes depends on \(k\), but the binding functions \(2p\) and \(4p\) do not. This is the essential uniformity.

**An explicit finite high-girth graph.** The following construction removes the remaining existence input.

Let \(W\) consist of the empty word and all words of length at most \(L\) over the alphabet \(\{1,\ldots,k\}\) with no equal consecutive letters.

For each letter \(i\), define a permutation \(s_i\) of \(W\) by
\[
s_i(w)=
\begin{cases}
\text{\(w\) with its first letter deleted},
 &\text{if \(w\) begins with \(i\)},\\
iw,
 &\text{if \(w\) does not begin with \(i\) and }\lvert w\rvert<L,\\
w,
 &\text{otherwise}.
\end{cases}
\]
The empty word falls under the second case. Each \(s_i\) is an involution: the first two cases pair words, and the remaining boundary words are fixed.

For every nonempty reduced word \(i_1\cdots i_\ell\), with \(\ell\le L\),
\[
(s_{i_1}\circ\cdots\circ s_{i_\ell})(\varnothing)
=i_1\cdots i_\ell\ne\varnothing.
\]
Therefore no nonempty reduced product of at most \(L\) generators is the identity permutation.

Let
\[
\Gamma=\langle s_1,\ldots,s_k\rangle\le\operatorname{Sym}(W),
\]
and let \(Q\) be its undirected Cayley graph with edges
\[
\{\gamma,\gamma s_i\}.
\]
This graph is finite. The generators are nonidentity, pairwise distinct involutions, so \(Q\) is simple and \(k\)-regular.

A simple cycle of length at most \(L\) would give an identity product of at most \(L\) generators. Consecutive generators along such a cycle cannot agree, since that would immediately retrace an edge. The product would therefore be a nonempty reduced relation, a contradiction. Hence \(Q\) has girth greater than \(L\).

Crucially, \(Q\) is the Cayley graph on **\(\Gamma\)**, not the graph of the permutations’ action on \(W\); the latter can have boundary loops.

This is a terminating deterministic specification: enumerate the finite subgroup generated by the displayed permutations, construct its Cayley graph, greedily colour the square using a fixed vertex order, and complete the colour classes. It is extremely inefficient, but it is explicit and uses no random choices or unproved existence assertion.

**5. Finite verification and remaining limitations**

**COMPUTED.** A fresh script written from the definitions checked every labelled simple graph on \(1\) through \(6\) vertices:
\[
1+2+8+64+1024+32768=33867
\]
graphs in total. For every induced vertex subset it checked:

- Equality between the max–min and deletion-order formulations of \(\alpha\)-degeneracy.
- \(\operatorname{sd}\le2\operatorname{dgn}\).
- \(\alpha\text{-}\operatorname{sd}\le2\,\alpha\text{-}\operatorname{dgn}\).

The script also checked the involutions and their reduced-word action for every
\[
1\le k\le4,\qquad 2\le L\le6.
\]

As a small instance of the deterministic construction, it used \(Q=C_{12}\), \(k=2\), and colour classes given by the repeating colouring \(0,1,2\). For the completed graph it obtained
\[
(\omega,\operatorname{dgn},\alpha\text{-}\operatorname{dgn},
\operatorname{sd},\alpha\text{-}\operatorname{sd})
=(4,5,3,4,2).
\]
It checked the claimed clique bounds on all \(4095\) nonempty induced vertex subsets of that graph.

The completed run exited successfully with `PASS`. Reproduction files are `check.py` and `check-output.txt` in the task working folder. The calculation used one process and an internal 240-second deadline; its largest subset table had \(4096\) entries. No large random witness or large Cayley graph was generated.

These experiments are supporting checks only. The general results rest on the proofs above. The outstanding limitation is bibliographic: the proof and quantitative strength of the theorem announced in 2023 remain unidentified.