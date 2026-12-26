# ANS-846 — Referee report on the chromatic number and weak awesomeness

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-114](../papers/chromatic-number-not-weakly-awesome/paper.md), which is not included; the line numbers refer to it. Its proof is the one of the published text. The changes that the report asks for were made afterwards. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Nothing else was changed. SHA-256 of the original report: `e7dafc8b5f3890b10e04c55b87b4f4dc3b1556a9b78dddba3f74611099cb2c9e`.

**Verdict — CORRECT (PROVED).** The answer to the chromatic-number question is **no**. A single hereditary class witnesses failure for every basic hyperparameterisation of \(\chi\), for both optimisation orders. The quadratic bound holds for every induced subgraph, and the lower bound \((5/4)^{k/2}\) follows with the stated exponent.

I reviewed the 39-line `draft.md` with SHA-256 prefix `16ff4827`. The main proof has no mathematical gap. Line 11 should state the source’s equivalence explicitly, and the two optional generalisations on lines 29–30 need minor domain qualifications. The prior-work search was partial, as detailed below. I make no novelty claim.

## 1. Source and scope

I checked the supplied PDF of [*Awesome graph parameters*, arXiv:2511.05285v3](https://arxiv.org/pdf/2511.05285v3), dated 23 September 2026. The formal definitions are in **§§3.1–3.2**, following the introductory discussion in §1 and graph conventions in §2. The definition of weak awesomeness is in §6.

On p. 29, the numbered question reads verbatim:

> Question 6.5. Which basic hyperparameters are weakly awesome?

The specific question answered by the draft appears in the final sentence of §6, after the discussion of the canonical hyperparameterisation. I verified the quotation on draft line 7 against the source, joining the line-broken word “number”:

> We leave for future research the study of various other hyperparameterisations of the chromatic number, including the question of whether the parameter admits a weakly awesome hyperparameterisation.

**Definitions (source §§3.1–3.2, pp. 4–7, §6, p. 29).** A hypergraph over \(G\) is a nonempty set of subsets of \(V(G)\). A hypermapping assigns a finite nonempty family \(\mathcal F_G\) of such hypergraphs to each graph. Every isomorphism \(f:G\to G'\) must carry the entire family onto \(\mathcal F_{G'}\) by applying \(f\) to every hyperedge. An annotated parameter \(\lambda(G,X)\) is invariant under these isomorphisms. A hyperparameter \(\rho=(\lambda,\mathrm{opt},\mathcal F)\) is a hyperparameterisation of the graph parameter it evaluates to, using one of
\[
 \min_{\mathcal H\in\mathcal F_G}\max_{X\in\mathcal H}\lambda(G,X),
 \qquad
 \max_{\mathcal H\in\mathcal F_G}\min_{X\in\mathcal H}\lambda(G,X).
\]
It is **basic** when \(\lambda(G,X)=|X|\). Its \(\alpha\)-variant retains both the optimisation order and the hypermapping and uses \(\alpha(G[X])\) for the annotation.

A **basic** hyperparameter is weakly awesome if, for every graph class, polynomial clique-boundedness of \(\rho\) is **equivalent** to boundedness of \(\alpha\text{-}\rho\). Both properties quantify over all induced subgraphs of all members, with a single polynomial or constant for the class. Proposition 3.4 proves the implication from boundedness of the variant to polynomial clique-boundedness. Thus the implication on draft line 11 suffices.

The general definition also allows arbitrary annotated \(\lambda\), including \(\lambda(G,X)=\chi(G)\). Section 6 defines weak awesomeness only for basic hyperparameters. **Every eligible representation is covered.** The cardinality hypothesis is essential to step 1. For clarity, insert “basic” before “hyperparameterisation” in the theorem and state the equivalence in line 11, citing Proposition 3.4 for the automatic direction.

## 2. Line-by-line mathematical review — PROVED

| Draft lines | Verdict | Finding |
|---|---|---|
| 1, 7 | **CORRECT** | The title answers the final question of §6. The quotation agrees with v3. “Last sentence” is more precise than “Last sentences.” |
| 9 | **CORRECT** | The discussion after Question 3.5 excludes awesomeness for every basic representation of \(\chi\). Section 6 uses \(nK_n\) for the canonical weak-awesomeness obstruction. |
| 11 | **CORRECT** | The two optimisation orders and the independence variant agree with the source. The one-way formulation is equivalent by Proposition 3.4. Make the class-wide quantifiers explicit. |
| 13 | **CORRECT** | The theorem follows on taking the hereditary closure of all \(W_k\), including isomorphic copies. |
| 17 | **CORRECT** | Both extremum arguments hold for arbitrary admissible families. |
| 19 | **CORRECT** | The order, clique and independence numbers, chromatic lower bound and self-complementarity all follow by substitution. |
| 21 | **CORRECT** | The weighted colouring induction handles zero weights, slack edges and the all-tight case. |
| 23 | **CORRECT** | The palette substitution and the sum-of-squares bound hold with empty blocks allowed. |
| 25 | **CORRECT** | The complement colouring gives the requisite clique partition and the exponential lower bound. |
| 29 | **GAP** | “\(\pi(G)\ge |V(G)|/\alpha(G)\) for all \(G\)” gives \(0/0\) on the null graph. Require this for nonempty \(G\), or write \(\pi(G)\alpha(G)\ge |V(G)|\). |
| 30 | **CORRECT** under the source’s integer convention | Add “integer-valued” explicitly. The criterion is **WRONG** if extended to arbitrary real-valued parameters. A counterexample is given below. |
| 31 | **CORRECT** | The stated scope is consistent with the proof. |
| 35 | **CORRECT** with a wording clarification | The supplied program retains maximum orders per profile when compressing the input. The independent computation below covers every labelled subset. |
| 39 | **GAP** in independent search verification | I verified the substitution result. I could only partially reproduce the reported database searches and citation coverage. |

### Line 17 — the quantifiers

For a fixed graph put \(t=\chi(G)\) and
\[
 \psi(G)=\min_{|X|\ge t}\alpha(G[X]).
\]
The minimum exists because \(t\le |V(G)|\). In the minmax case, the minimum of the row maxima of \(|X|\) is \(t\), so **every** row has an entry of size at least \(t\). Its row maximum for \(\alpha\) is therefore at least \(\psi(G)\). Taking the minimum preserves this inequality.

In the maxmin case, the maximum of the row minima is attained, so **one** row has **every** entry of size at least \(t\). Its row minimum for \(\alpha\) is at least \(\psi(G)\). Taking the maximum gives the same conclusion. This argument needs no relation between the feasible families on different graphs and no interpretation of their members as colourings.

### Line 19 — the powers

A clique projects onto a clique of the outer \(C_5\) and meets each occupied block in a clique. Taking maximum cliques in two adjacent blocks attains the resulting upper bound. For independent sets use two nonadjacent blocks. Thus both quantities double from \(1\), while the order multiplies by \(5\). Every colour class has size at most \(2^k\), giving
\[
 |V(W_k)|=5^k,\qquad \omega(W_k)=\alpha(W_k)=2^k,\qquad
 \chi(W_k)\ge 5^k/2^k.
\]
Complementation complements both the outer graph and each block. On \(\mathbb Z/5\mathbb Z\), multiplication by \(2\) interchanges cycle edges and nonedges. Applying it coordinatewise gives an explicit isomorphism \(W_k\to\overline{W_k}\).

### Line 21 — weighted \(C_5\)

Write \(M=\max\{\max_i(w_i+w_{i+1}),\lceil\sum_iw_i/2\rceil\}\). Adjacent cliques require disjoint palettes, and each independent set has size at most two, proving \(\chi(B)\ge M\).

For the upper bound, if one block is empty, cut there and colour the remaining path in order. Each block can choose \(w_i\) colours avoiding its predecessor’s palette because their combined demand is at most \(M\). This includes the all-zero case and gives an elementary justification of the perfectness argument.

Otherwise, if edge \(\ell,\ell+1\) is slack, choose \(\ell+2,\ell+4\) modulo five. They are nonadjacent and meet each of the other four edges exactly once. Decrementing both weights reduces the ceiling term by one, reduces all four covered edge sums by one and leaves the slack sum at most \(M-1\). Induct and give the two removed vertices one shared fresh colour. If every edge were tight, \(w_i=w_{i+2}\) would force all weights equal to \(w>0\), contradicting \(2w<\lceil5w/2\rceil\le M=2w\). This proves equality.

### Line 23 — induction for all induced subgraphs

Use \(\chi(\varnothing)=\omega(\varnothing)=0\). The assertion holds for \(K_1\) and its null induced subgraph. For the induction step, intersect \(H\) with the five blocks to get \(H_i\), and put \(x_i=\omega(H_i)\). Any clique meets at most two blocks, adjacent if there are two. Conversely, consecutive maximum cliques combine, so
\[
 p=\omega(H)=\max_i(x_i+x_{i+1}).
\]
By induction each \(H_i\) uses at most \(x_i^2\) colours. Colour the clique blow-up of line 21 with weights \(x_i^2\) and use each block’s assigned palette on \(H_i\). Adjacent palettes are disjoint. Each edge demand is at most \(p^2\).

For the total demand, rotate so \(x_1\) is largest. If \(x_1\le p/2\), then \(\sum x_i^2\le5p^2/4\). Otherwise set \(y=p-x_1\), so \(0\le y<p/2\) and \(x_2,x_5\le y\). To justify the compressed inequality in line 23, let \(a=\max(x_3,x_4)\), \(b=\min(x_3,x_4)\). If \(a\le p/2\), then \(a^2+b^2\le p^2/2\le x_1^2+y^2\). Otherwise \(b\le p-a\), and \(t^2+(p-t)^2\) is increasing on \([p/2,p]\). Since \(a\le x_1\), the same bound follows. Consequently
\[
 \sum_i x_i^2\le 2(p-y)^2+3y^2
 =2p^2-y(4p-5y)\le2p^2.
\]
The ceiling of half the sum is at most the integer \(p^2\). This proves \(\chi(H)\le\omega(H)^2\) at every depth.

### Line 25 — complement and conclusion

For \(m=\alpha(W_k[X])\), the graph \(\overline{W_k}[X]\) has clique number \(m\) and is isomorphic to an induced subgraph of \(W_k\). The isomorphism may move \(X\). Line 23 supplies a colouring with at most \(m^2\) colours. Its colour classes partition \(X\) into cliques of \(W_k\), each of order at most \(2^k\). Thus
\[
 (5/2)^k\le\chi(W_k)\le |X|\le m^2\,2^k
 \quad\Longrightarrow\quad m\ge(5/4)^{k/2}
\]
whenever \(|X|\ge\chi(W_k)\). Taking the minimum and applying line 17 gives the claimed bound uniformly in \(\rho\). It diverges on a class with binding polynomial \(q(t)=t^2\), disproving weak awesomeness.

### Lines 29–30 — generalisations

The repaired line 29 follows by replacing the threshold \(\chi(W_k)\) with \(\pi(W_k)\). Any basic representation automatically forces \(0\le\pi(G)\le |V(G)|\).

For line 30, independence number is monotone under inclusion, so shrinking a minimiser to exactly \(\pi(G)\) vertices preserves the minimum when \(\pi\) is integer-valued. The family of **all** such minimisers is nonempty and transported onto the corresponding family by every isomorphism. Using it as the single hypergraph gives cardinality value \(\pi(G)\) and independence value \(\psi_\pi(G)\) simultaneously. Conversely, line 17 gives necessity. For the real-valued extension allowed in principle by §3.1, footnote 2, take \(\pi(\varnothing)=0\) and \(\pi(G)=1/2\) on every nonempty graph. Then \(\psi_\pi\le1\) everywhere, while every basic hyperparameter takes integer values. The integer qualification resolves this issue.

## 3. Exact independent checks — COMPUTED

I constructed adjacency directly from base-five words, joining two distinct words when their first differing digits differ by \(1\) or \(-1\) modulo five. I enumerated all vertex masks, including the empty mask, and computed all three invariants independently of the weighted colouring formula.

| \(k\) | Vertices | Edges | \(\chi\) | \(\omega\) | \(\alpha\) | \(\psi\) | Masks | Failures of either bound |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 1 | 0 | 1 | 1 | 1 | 1 | 2 | 0 |
| 1 | 5 | 5 | 3 | 2 | 2 | 2 | 32 | 0 |
| 2 | 25 | 150 | 8 | 4 | 4 | 2 | 33,554,432 | 0 |

The two tests were \(\chi(W_k[S])\le\omega(W_k[S])^2\) and \(|S|\le 2^k\alpha(W_k[S])^2\). The full \(W_2\) census by clique number was:

| \(\omega\) | Subsets | Maximum \(\chi\) | Subsets attaining that maximum |
|---:|---:|---:|---:|
| 0 | 1 | 0 | 1 |
| 1 | 550 | 1 | 550 |
| 2 | 175,410 | 3 | 100,810 |
| 3 | 4,457,250 | 5 | 5,000 |
| 4 | 28,921,221 | 8 | 1 |

For reproducibility, with \(v\) the least vertex of \(S\), \(T=S\setminus\{v\}\), and \(N(v)\) its open neighbourhood, I used
\[
\begin{aligned}
 \alpha(S)&=\max\{\alpha(T),1+\alpha(T\setminus N(v))\},\\
 \omega(S)&=\max\{\omega(T),1+\omega(T\cap N(v))\},\\
 \chi(S)&=1+\min_{I\ni v}\chi(S\setminus I).
\end{aligned}
\]
Here \(I\) ranges over maximal independent sets of the **host** graph containing \(v\). The colour class containing \(v\) extends to such an \(I\), and \(S\cap I\) can receive one colour. These two observations prove the last recurrence. I found 125 maximal independent sets in \(W_2\). The three byte arrays used 96 MiB in total.

Sample masks below use vertex \(5i+j\) for the word \((i,j)\) and bit zero for vertex zero. I reset \(s=846\) for each \(k\), updated \(s\gets1664525s+1013904223\bmod 2^{32}\), and took the high \(5^k\) bits.

| \(k\) | Mask (hex) | Order | \(\chi\) | \(\omega\) | \(\alpha\) |
|---:|---:|---:|---:|---:|---:|
| 1 | `12` | 2 | 1 | 1 | 2 |
| 1 | `06` | 2 | 2 | 2 | 1 |
| 1 | `05` | 2 | 1 | 1 | 2 |
| 2 | `120bc64` | 10 | 4 | 4 | 4 |
| 2 | `00724bf` | 12 | 4 | 3 | 4 |
| 2 | `02a5bde` | 14 | 4 | 4 | 4 |
| 2 | `1f7a928` | 14 | 5 | 4 | 4 |
| 2 | `06dd710` | 12 | 5 | 4 | 3 |
| 2 | `05ed2ab` | 14 | 4 | 4 | 4 |

I also checked all **3,125** weight vectors in \(\{0,1,2,3,4\}^5\) independently. In a clique blow-up every colour class is a singleton or a nonadjacent pair. A subset recurrence trying both possibilities through its least vertex gave zero disagreements with line 21. This includes the draft’s 243 cases.

I ran the supplied `check_chi.py` separately. It reported 7 and 125 profiles for \(k=1,2\), respectively, and passed its bounds and weight tests. For line 35, “retains the largest order for each triple \((\omega,\alpha,\chi)\) before the next substitution” describes its compression more precisely.

## 4. Prior work — search record and limits

Searches conducted **26 December 2026 JST**, through **12:03:45 JST**.

- **DataCite, Zenodo and figshare — GAP in coverage.** The DataCite API queries for `2511.05285`, `"weakly awesome"` and `"Awesome graph parameters"` were inaccessible through the web tool. A direct API request timed out. Targeted indexed searches of DataCite Commons, Zenodo and figshare using the identifier, title, “weakly awesome,” “chromatic” and “hyperparameterisation” yielded no relevant answer. I could not independently reproduce the draft’s six DataCite queries.
- **GitHub — partial coverage.** I searched issues and pull requests, including comments, across `trureturing`, `open-math-agents` and `kiwi-math-slopdrop` for the identifier, title and “weakly awesome.” The combined repository code query returned no matches. Rate limits blocked several individual code queries. I also searched the local `open-math-agents` upstream snapshot and commit messages, with no relevant match. The draft’s search log on line 39 cannot be fully reconstructed from these results.
- **Citing papers.** I scanned 29 available related texts for the identifier, title, weak awesomeness, hyperparameterisation and the independence variant of the chromatic number, then inspected the citation contexts. Five referenced the arXiv identifier directly. Two more cited the title, one as a manuscript in preparation. The relevant discussions concern width parameters, separators, and independence variants. I found no resolution of the chromatic-number question in these texts. The live OpenAlex lookup was inaccessible, so the correspondence with its reported seven records remains unverified. The texts were [2506.08829](https://arxiv.org/abs/2506.08829), [2510.15074](https://arxiv.org/abs/2510.15074), [2604.01999](https://arxiv.org/abs/2604.01999), [2605.01223](https://arxiv.org/abs/2605.01223), [2607.13995](https://arxiv.org/abs/2607.13995), [2611.22552](https://arxiv.org/abs/2611.22552) and [2612.28312](https://arxiv.org/abs/2612.28312).
- **Substitution, line 39 — CORRECT.** Chudnovsky, Penev, Scott and Trotignon prove preservation of polynomial \(\chi\)-boundedness under substitution and disjoint union in Theorem 2.3. That theorem supplies the qualitative polynomial bound needed for the obstruction. Draft lines 21–23 establish the specific quadratic bound directly. [*Substitution and \(\chi\)-Boundedness*, Theorem 2.3](https://arxiv.org/pdf/1302.1145#page=8)

**Final verdict — CORRECT (PROVED) for Theorem 1.** The same class defeats every basic hyperparameterisation permitted by the source. The exhaustive computations support the proof through \(k=2\). The search limitations concern prior-work coverage only.
