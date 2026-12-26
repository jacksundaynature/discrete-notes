# ANS-893 — Referee report on AMR-2026-117

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-117](../papers/near-optimal-matchings/paper.md), which is not included; the line numbers refer to it. The statements and proofs are those of the published text, apart from the small changes listed there. The program of the reviewer is not included. In this copy the request number in the title is replaced. Nothing else was changed. SHA-256 of the original report: `5bf370dc826adf230f9d71e21896b78768a4db5613e445b9d4bb2c838772af74`.

**Verdict — CORRECT** for Theorem 1, Corollary 2, Lemmas 3–5, and Propositions 6–7. The proof works for every \(n\ge4\), including the diamond-free case. The range in line 31 is correct relative to the cited results. **GAP** in the independent literature check only. I could verify the problem statements and several citing papers, but direct DataCite and citation-index queries were blocked. I make no novelty claim.

I reviewed `frozen-117draft1`, whose `ALL.sha256` has SHA-256 prefix `a18efc27`. Line numbers below refer to `paper.md` in that snapshot.

## 1. Problem statement and scope

**CORRECT — lines 9, 15, 27–31, 88–90.** The following quotations preserve the wording, with mathematical typesetting and line breaks normalized. Both appear on page 3 of [Zhao and Zhuang, arXiv:2612.18147v1](https://arxiv.org/abs/2612.18147v1).

> **Problem 1.1 [7]** Decide whether the family of \((H,K_n-e)\)-free graphs is near optimal colorable when \(n\ge 4\) and \(H\) is a forest with independence number at least 3.

> **Problem 1.2 [8]** Decide whether the family of \((H,K_n-e)\)-free graphs is near optimal colorable, when \(n\ge 4\) and \(H\) is a linear forest which is not an induced subgraph of \(P_5\), \(P_3+P_2\) or \(mP_1+P_2\) for any \(m\).

The quotation on line 15 agrees with Problem 1.2. The earlier Ju–Huang paper poses the broader forest question as Problem 1. The published *Discrete Applied Mathematics* paper restates it as Problem 1, gives the three positive families and the induced-claw obstruction in Theorem 3, and asks the remaining linear-forest question as Problem 2. Its public introduction and theorem statements suffice to verify these attributions directly. The authors could cite Theorem 3 and Problem 2 alongside [1] if they consult that text. [Ju–Huang, earlier preprint, §5](https://arxiv.org/abs/2303.18003) · [Ju–Huang, DAM 367 (2025), 1–7](https://www.sciencedirect.com/science/article/abs/pii/S0166218X25000472)

**PROVED — coverage within the family \(aP_1+bP_2\).** If \(H\) is induced in \(F\), every \(H\)-free graph is \(F\)-free. Thus a positive result for \(F\) covers \(H\).

- For \(b=1\), take \(m=a\) in \(mP_1+P_2\), or use \(P_5\) for a single edge. For \(b=0\), take enough isolated vertices, possibly taking one endpoint of the edge too. In particular, **\(5P_1\) is induced in \(4P_1+P_2\)**. The introduction of [arXiv:2505.13932v3, pp. 2–3](https://arxiv.org/abs/2505.13932v3) describes \(5P_1\) as still open for \(n=4\). That status is superseded by Ju–Huang Theorem 3(1), also quoted as Zhao–Zhuang Theorem 1.2(1). The three diamond-free cases proved in 2505.13932 are \(P_1+2P_2,\ 2P_1+P_3,\ 3P_1+P_2\).
- \(P_5\) induces \(2P_2\) on positions \(1,2,4,5\). Adding the separate \(P_1\) covers \(P_1+2P_2\) by Zhao–Zhuang Theorem 1.3. Their Corollary 1.1 covers every linear forest on at most five vertices. [Zhao–Zhuang, pp. 3, 7](https://arxiv.org/abs/2612.18147v1)
- Each of \(P_5,P_3+P_2,P_1+P_5\) has induced matching number two, and \(mP_1+P_2\) has induced matching number one. In \(P_5\) the only way to take two anticomplete edges uses positions \(1,2,4,5\), leaving no additional isolated vertex. In \(P_3+P_2\) the unused vertex of \(P_3\) meets the chosen edge. Thus \(P_1+P_5\) permits just one extra isolate. The remaining parameters are exactly \(b\ge3\) or \(b=2,\ a\ge2\). The two minimal graphs are \(3P_2\) and \(2P_1+2P_2\), each of order six.
- The special \(n=4\) results listed on page 3 of [1] do not shrink that range. Neither \(P_6\) nor \(P_2+P_4\) can induce either six-vertex graph, since equal orders would require isomorphism. The stated cases of [arXiv:2505.13932](https://arxiv.org/abs/2505.13932) have only five vertices. [Tight chromatic bounds for \((P_2+P_4,K_4-e)\)-free graphs](https://www.sciencedirect.com/science/article/abs/pii/S0166218X26002349)

## 2. Proof audit

### Lemma 3 and Lemma 4 — CORRECT, lines 35–43

**PROVED.** For \(x\notin Q\), maximality supplies a non-neighbour \(q\in Q\). If \(x\) has at least \(n-2\) neighbours in \(Q\), choose exactly \(n-2\) of them. Together with \(x,q\) they have just the missing edge \(xq\). Hence \(|N_Q(x)|\le n-3=d\). Distinct maximal cliques cannot properly contain one another, so a vertex of \(Q'\setminus Q\) witnesses \(|Q\cap Q'|\le d\). This agrees with [1, Lemma 2.2, p. 4]. [Zhao–Zhuang](https://arxiv.org/abs/2612.18147v1)

For line 43, at step \(i\) discard from \(Q_i\) the union of

\[
\bigcup_{j\ne i}(Q_i\cap Q_j)
\quad\text{and}\quad
\bigcup_{x\text{ previously chosen}}N_{Q_i}(x).
\]

The first union has size at most \((m-1)d\). Every earlier endpoint was chosen outside **all** the other listed cliques, including \(Q_i\). The second union therefore has size at most \(2(i-1)d\). Overlap of the discarded sets can only help. At least

\[
3(m-1)d+2-(m-1)d-2(i-1)d
=2(m-i)d+2
\]

vertices remain. Two of them form an edge, remain private for subsequent steps, and have no edge to any earlier endpoint. This proves the induced matching assertion, with two vertices still available at \(i=m\) even for \(d=1\).

### Lemma 5 — CORRECT, lines 17, 47–49

**PROVED.** For \(m=1\) the graph is edgeless. For \(m\ge2\), a maximum clique \(K\) of size \(q\) gives \(q\) independent colour classes consisting of \(v_i\) and the vertices missing only \(v_i\) in \(K\). An edge between two such outside vertices would enlarge \(K\) by one. Assign each remaining vertex to one missed pair. An induced \((m-1)P_2\) in a pair class would extend by that pair to an induced \(mP_2\). Giving separate palettes to the pair classes costs at most

\[
q+\binom q2g_{m-1}(w)\le w+\binom w2g_{m-1}(w).
\]

The null graph and \(q=1\) cause no difficulty. Monotonicity follows by induction from the nonnegative factors. The proof is self-contained. The bibliographic details and topic match [Wagon’s 1980 paper](https://www.sciencedirect.com/science/article/pii/0095895680900933).

### Proposition 6 — CORRECT, lines 51–66

**PROVED.** Take integer palette sizes and discard any duplicate cliques before starting. This can only decrease the required bounds. Explicitly saying “distinct” at line 51 would make the application of Lemma 3 at line 57 immediate.

| Lines | Verdict | Verification |
|---|---|---|
| 51–57 | CORRECT | \(S=\bigcup_{i<j}(Q_i\cap Q_j)\), so \(|S|\le\binom\ell2d\). Distinct colours on \(S\) handle even edges between shared vertices in different cliques. Also \(S_i=\bigcup_{j\ne i}(Q_i\cap Q_j)\) has size at most \(D'=(\ell-1)d\). The private parts \(Q_i'\) are pairwise disjoint. |
| 59 | CORRECT | The only coloured vertices in \(Q_i\) at this stage are \(S_i\). Their colours are distinct, so \(|C_i|=k-|S_i|\ge |Q_i'|\). Any other shared vertex still constrains the allowed lists through its actual adjacency. |
| 61, (a) | CORRECT | A private vertex \(v\) lies outside every other \(Q_j\). All coloured neighbours with colours in \(C_i\) belong to those other cliques. Summing their contributions gives at most \((\ell-1)d\) neighbours and hence at most that many forbidden colours. |
| 62, (b) | CORRECT | Fix \(c\in C_i\). Properness of the partial colouring gives at most one occurrence of \(c\) per other clique. Every such occurrence lies outside \(Q_i\), since \(c\) is absent from \(S_i\). Each occurrence excludes at most \(d\) vertices of \(Q_i'\). Counting a shared occurrence several times still gives an upper bound. |
| 64, Hall | CORRECT | For \(|X|>D'\), no colour can be forbidden throughout \(X\), so the union of its lists is \(C_i\). For \(1\le |X|\le D'\), one list has size at least \(k-|S_i|-D'\ge k-2D'\ge D'\ge |X|\). The empty set is automatic. Hall gives an injection, and hence a proper extension to the whole private clique. |
| 66 | CORRECT | Every vertex of \(R\) is outside each \(Q_i\) and sees at most \(\ell d\) vertices of \(U\). Its assigned block of \(\ell d+1\) colours has an available colour. Independent classes tolerate reuse, and disjoint blocks separate different classes. The blocks can reuse colours already on \(U\). |

For \(\ell=1\), \(D'=0\) and every nonempty \(X\) uses the first Hall case. An empty private part needs no matching. Empty residual classes may be omitted. For \(n=4\), all estimates specialize to \(d=1\), including the non-strict inequality at \(k=3D'\).

Line 66 accurately credits the disjoint-palette extension to [1, proof of Theorem 1.3, p. 6]. That paper uses the earlier near-optimal result for bounded independence number to colour the union. Lines 57–64 supply a direct Hall argument with explicit thresholds. [Zhao–Zhuang](https://arxiv.org/abs/2612.18147v1)

### Theorem 1 and Corollary 2 — CORRECT, lines 19–31 and 68

**PROVED.** Put \(D=(m-1)d,\ w=3D+1,\ r=g_m(w)\). Lemma 4 gives \(\ell\le m-1\). Every clique on \(w+1\) vertices extends in the finite graph \(G\) to a maximal clique of at least that size. It therefore cannot lie in \(R\). The residual graph inherits \(mP_2\)-freeness, so Lemma 5 applies. When \(\ell=0\) this already colours \(G\). Otherwise,

\[
r\ge w+\binom w2=\frac{w(w+1)}2
\ge\frac92D^2\ge\binom\ell2d,\qquad
r\ge w\ge3(\ell-1)d .
\]

Here \(m\ge2\) ensures \(g_{m-1}(w)\ge1\), and \(d\ge1\) ensures \(\ell^2d\le D^2\). Finally \(c=(D+1)r\ge(\ell d+1)r\). This verifies all four requirements on \(k\). The examples give \(2(4+6)=20\) and \(3(7+21(7+21))=1785\).

Line 29 chooses the right induced subgraph in the right direction. Extra edges may be ignored when \(a+b<2\). For \(a=b=0\) the empty induced graph makes the claim vacuous under the usual convention. The abstract’s \(m=1\) case is immediate from edgelessness.

### Proposition 7 and the lower bound — CORRECT, lines 70–76

**PROVED.** \(B_t\) has \(5t\) vertices, degree \(2t\), \(5t^2\) edges and no triangle. Two incident edges \(uv,uw\) can be met by an edge avoiding \(u\) only via \(vw\), which is impossible. Thus every pairwise intersecting family of at least two edges is a star, and a full star attains \(2t\). The triangles of a diamond in the line graph would share two incident edges of \(B_t\), forcing both stars to have the same centre. The four line-graph vertices would then form \(K_4\). Every \(K_n-e\) for \(n\ge4\) induces a diamond by retaining the missing pair and two other vertices.

For odd \(t\), a matching covers at most \((5t-1)/2\) edges. Hence \(2t\) colours cover at most \(5t^2-t\) of the \(5t^2\) edges. Each edge of an induced matching in \(L(B_t)\) uses three vertices of \(B_t\), and distinct matched pairs use disjoint triples because any common endpoint would create a cross-adjacency. This proves \(3m\le5t\) whenever \(mP_2\) occurs.

For \(m\ge2\), \(1<3m/5\), so the largest eligible positive odd \(t\) exists. Its successor \(t+2\) is at least \(3m/5\). Since \(\chi(G_t)>\omega(G_t)\), every admissible constant satisfies

\[
c\ge2t+1\ge 6m/5-3.
\]

The strict condition matters when \(3m/5\) itself is odd. The construction also proves the last assertion of line 76 as \(t\) tends to infinity through odd integers.

Two optional sharpenings follow directly. Vizing’s theorem for the simple graph \(B_t\) gives \(\chi(G_t)=2t+1\) for every odd \(t\). Also, label the parts \(0,\ldots,4\) and traverse them cyclically once for each successive clone index. This gives a Hamilton cycle of \(B_t\). Consecutive disjoint triples along it yield \(\lfloor5t/3\rfloor\) disjoint two-edge paths, hence an induced matching of that size in \(G_t\). Extra edges between the triples in \(B_t\) do not make their selected edges share endpoints. Thus the packing upper bound is exact.

### Remark — CORRECT, line 78

**PROVED.** Separate the path components of \(H\) by one omitted vertex each inside a longer path. The usual induced-path \(\chi\)-bound then applies to \(H\)-free graphs. With a uniform bound on the number of large maximal cliques, the residual clique number is bounded by the size threshold minus one and Proposition 6 applies. For a clique cutset, colour the smaller induced pieces with the common bound and permute colours to agree on the cutset. Disconnected graphs combine by taking the maximum. This justifies the reduction to graphs without a clique cutset.

## 3. Independent computations

**COMPUTED.** I wrote `audit.py` independently in the assigned working folder. The successful run used Python 3.9.6 and seed 893. It enumerated every labelled simple graph on \(0,\ldots,6\) vertices, including the null graph. For each order \(7,\ldots,14\) it also sampled 100 graphs at each edge probability \(0.1,0.3,0.5,0.7,0.9\).

I tested \(K_n-e\) by counting edges on each \(n\)-subset, enumerated maximal cliques, and computed \(\chi\) by minimizing over all independent sets containing a fixed remaining vertex. For the induced matching number I branched on skipping a vertex or choosing an incident edge and removing both closed neighbourhoods. For each \((m,n)\) below, I compared exact \(\chi\) with \(\max\{c(m,n),\omega\}\) on every qualifying graph. Each entry gives **qualifying graphs / those with \(\chi>\omega\)**.

| Sample | \(n\) | \(m=2\) | \(m=3\) | \(m=4\) |
|---|---:|---:|---:|---:|
| All 33,868 labelled graphs | 4 | 6,742 / 264 | 15,570 / 624 | 15,585 / 624 |
| | 5 | 18,695 / 336 | 32,383 / 696 | 32,398 / 696 |
| | 6 | 20,150 / 336 | 33,838 / 696 | 33,853 / 696 |
| 4,000 random graphs | 4 | 220 / 1 | 740 / 29 | 1,061 / 62 |
| | 5 | 292 / 2 | 1,277 / 58 | 1,889 / 120 |
| | 6 | 414 / 8 | 1,806 / 113 | 2,509 / 188 |

**Zero bound violations and zero failures of the Lemma 4 implication.** The smallest constant tested is 20, so the small-order comparisons alone have limited power. I also checked ten graphs consisting of \(K_s\) and one outside vertex with zero or one neighbour, for \(s=19,20,21,25,32\). They are diamond-free and \(2P_2\)-free, and the exact values were \(\chi=\omega=s\) across the threshold.

I ran the matching and palette procedure on the 38 exhaustive and 28 random qualifying parameter instances with a nonempty large-clique list. I also generated 1,800 structured instances with \(\ell=1,\ldots,5\), \(d=1,2,3\), common core size \(0,\ldots,d\), and \(r=0,\ldots,3\). I verified the outside-neighbour condition for each designated clique and checked the resulting colouring edge by edge. These are tests of the local hypotheses used by the procedure. Of these, 840 had \(k=3(\ell-1)d\). All 1,800 succeeded.

For \(t=1,3,5,7\), the independent program checked diamond-freeness, found clique numbers \(2,6,10,14\), and verified induced matchings of sizes \(1,5,8,11\) from the Hamilton-cycle construction. The proof above supplies the matching upper bounds.

**CORRECT — line 82, COMPUTED.** I separately reran the frozen `programs/check_np.py`. It exited successfully, found the claimed \(3,7,11\)-colourings, passed all 270 colouring trials, and produced the reported control failures. Neither program is needed for the general proof.

## 4. Prior-work audit and limits

**SEARCH RECORD — 2026-12-26 JST.** I searched the arXiv identifier, title and DOI, variants of “near optimal colorable,” “colourable,” “colorability,” and “colourability,” and combinations with induced matching, diamond-free, linear forest, \(3P_2\), \(3K_2\), \(2P_1+2P_2\), and \(5P_1\).

- **Ju–Huang DAM citations.** The publisher’s “Cited by (2)” section displayed the two abstracts corresponding to *On near optimal colorable graphs* and *Tight chromatic bounds for \((P_2+P_4,K_4-e)\)-free graphs*. Zhao–Zhuang also cite the DAM paper as [8]. The scopes of these results are accounted for above. [Publisher’s citation list](https://www.sciencedirect.com/science/article/abs/pii/S0166218X25000472) · [First citing paper](https://arxiv.org/abs/2505.13932) · [Second citing paper](https://www.sciencedirect.com/science/article/abs/pii/S0166218X26002349) · [Zhao–Zhuang](https://arxiv.org/abs/2612.18147v1)
- **Citations to 2612.18147.** Searches by identifier, title, authors and topic returned the preprint, mirrors, listings and summaries. I could not identify a separate citing paper from those results. Direct citation-index access through OpenAlex and Semantic Scholar was unavailable. The incoming citation list remains unverified. [arXiv record](https://arxiv.org/abs/2612.18147)
- **DataCite — GAP.** The shell could not resolve `api.datacite.org`. The web tool also rejected the DataCite record and topic queries, including the creator-plus-topic query for “He, Zixuan” and “near optimal.” Indexed searches of DataCite Commons and Zenodo with the author, identifier and topic yielded no relevant record I could verify. The available cached DataCite record for that author concerns bounded-degree trees. I could not verify a complete DataCite result set.
- **GitHub.** I searched default-branch code and issue/PR metadata using `2612.18147` and the near-optimal spelling variants across the requested repositories. I separately queried open-math-agents pull requests and unsolved-science issues, including the identifier in comments. I found no matching treatment in the returned results. [trureturing](https://github.com/the-omega-institute/trureturing) · [open-math-agents PRs](https://github.com/lefttosolve2/open-math-agents/pulls) · [kiwi-math-slopdrop](https://github.com/aadrianvv/kiwi-math-slopdrop) · [open-math-swarm](https://github.com/AccelerateHumanity/open-math-swarm) · [unsolved-science issues](https://github.com/Okidoki9903/unsolved-science/issues) · [formal-papers-2025](https://github.com/google-deepmind/formal-papers-2025) · [formal-papers-2026](https://github.com/google-deepmind/formal-papers-2026)

**Line 84 — GAP in independent verification of search coverage.** The draft describes checking citations to the two Ju–Huang papers. The requested forward search from [1] is a separate check. I could verify the cited mathematical statements and the range comparison, but could not reproduce the full database searches. Retain the qualification “according to [1, 2]” when describing the remaining range. No proof repair is required.
