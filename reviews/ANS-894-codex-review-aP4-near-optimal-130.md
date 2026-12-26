# ANS-894 — Referee report on AMR-2026-130, draft 1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-130](../papers/near-optimal-small-paths/paper.md), which is not included; the line numbers refer to it. The proof and the constant are those of the published text. The changes of wording that the report asks for were made afterwards. The programs of the reviewer are not included. In this copy the number ANS-894 is added to the title. Nothing else was changed. SHA-256 of the original report: `ef71dea677dbbfa90a8a0fc738962f65283e942549210dcf59ba1f0f649f65cc`.

**Theorem 1 and Corollary 2 — CORRECT.** I found no gap in the proof or in the stated constant. The common round in Lemma 5, the removal of witnesses inside other cliques in Lemma 7, and both Hall bounds in Step 3 work as written.

**One scope correction is needed in the discussion of prior work.** Lines 23–27 correctly identify the cases outside the cited all-\(n\) results. Line 150 calls these cases “new.” The cited results and the searches support the narrower statement that the cases fall outside a specified list. They do not establish that all those cases were open. Report 117 already treats the matching-and-isolates subfamily.

I checked the frozen manifest with prefix `06bfdc0f` and verified all five file hashes. Line numbers below refer to the frozen `paper.md`. I rechecked references [2] and [3] against the publisher records. My preliminary suggestion that their bibliographic details needed correction was mistaken.

## 1. Mathematical verdicts

### Theorem 1 and Corollary 2

**CORRECT — lines 9, 17, 31–43, 47–133.** For \(a=1\), perfection gives equality. For \(a\ge2\), the construction works with the integer \(k=\max\{c(a,n),\omega(G)\}\). The proof uses \(K_n-e\)-freeness through the maximal-clique bounds and uses induced \(aP_4\)-freeness in the recursion, the rounds and the bad-clique argument. Each use is hereditary where required. The constant depends only on \(a,n\).

**CORRECT — lines 19–21.** For each nonempty component take the requisite number of consecutive vertices in a separate copy of \(P_4\). An induced \(aP_4\) would then contain an induced \(H\). If the empty linear forest is admitted, its forbidden class is empty under the usual induced-subgraph convention. Alternatively use \(a=\max\{1,\#\text{components}\}\) in line 21.

### Lemmas 3 and 4

**Lemma 3 — CORRECT, lines 31–35.** An outside vertex misses at least one member of a maximal clique. That non-neighbour and any \(n-2\) neighbours in the clique give exactly one missing edge on \(n\) vertices. Thus the outside degree is at most \(n-3=d\). For distinct maximal cliques \(Q,Q'\), maximality gives a vertex of \(Q'\setminus Q\), and its neighbourhood contains \(Q\cap Q'\). The uniqueness assertion follows. This also agrees with [Zhao and Zhuang, Lemma 2.2](https://arxiv.org/abs/2612.18147).

**Lemma 4 — CORRECT, lines 37–43.** The boundary values agree at \((1,1)\). In the interior the recursion dominates each preceding entry, and the boundary values give monotonicity there. In particular \(h_a(w)\ge w\). For the base case, Seinsche’s decomposition says that a \(P_4\)-free graph of order at least two is disconnected or has disconnected complement. On a disjoint union both \(\chi\) and \(\omega\) take the maximum, and on a join both add. This proves the required equality by induction. [Seinsche, 1974](https://doi.org/10.1016/0095-8956(74)90063-X)

For the recursive step, the four open neighbourhoods cover the path itself because every path vertex has a path neighbour. Every clique in \(N(p)\) extends by \(p\). A copy of \((a-1)P_4\) outside their union would be disjoint from and anticomplete to the chosen path. To make the palette count explicit, assign each vertex of the union to the first neighbourhood containing it and use separate palettes on the four resulting parts and on the remainder. This costs at most \(4h_a(w-1)+h_{a-1}(w)\). Overlap of neighbourhoods causes no difficulty.

### Rounds and exceptional cliques

**CORRECT — lines 47–53, including (1).** At the start of round \(i\), every induced \(P_4\) of \(G-Z\) is still available. If it had no neighbour in \(P_i\), it could be added to that round’s collection. The assertion remains valid for an empty round, since then no induced path remains. The collections have at most \(a-1\) paths each, giving \(|Z|\le4(a-1)L=z\).

The rounds are vertex-disjoint. Each exceptional clique therefore supplies a \((d+1)\)-subset of \(Z\), and distinct maximal cliques cannot supply the same subset. Each ordinary clique meets at most \(d\) round sets, **regardless of how many vertices it contains from a single round**. Hence any specified family of at most three ordinary cliques misses a common round, since \(L=3d+1\).

At most \(z\) vertices of \(Q\) lie in \(Z\). Each vertex of \(Z\setminus Q\) excludes at most \(d\) more. Thus \(|Q^1|\ge s-z(d+1)=4d+1\). When \(Q\) misses \(P_i\), the entire \(P_i\) lies in \(Z\setminus Q\), so every vertex of \(Q^1\) avoids \(N(P_i)\). This last implication requires avoidance by the clique whose \(Q^1\) is being used.

### Lemma 5 and the cores

**Lemma 5(i) — CORRECT, lines 57–62.** The argument only needs two ordinary cliques. It works even if there is no third ordinary clique. For clarity, line 57 could introduce \(Q,Q'\) for (i) and add \(Q''\) for (ii).

Fix one round missed by both cliques. Given the alleged edge \(qu\), the exclusions in \(Q^1\) for \(q'\) are
\[
(Q\cap Q')\ \cup\ (N(u)\cap Q).
\]
Their total size is at most \(2d\) because \(u\notin Q\). They exclude \(q\) itself. Now both \(q,q'\) are outside \(Q'\). The exclusions in \(Q'^1\) for \(u'\) are
\[
(Q\cap Q')\ \cup\ (N(q)\cap Q')\ \cup\ (N(q')\cap Q'),
\]
of size at most \(3d\), and they exclude \(u\). Both choices exist. The clique edges and \(qu\) are precisely the three path edges, with \(q'u,qu',q'u'\) absent. All four vertices avoid \(Z\) and the neighbourhood of the **same** round. This contradicts (1).

**Lemma 5(ii) — CORRECT, lines 60 and 64.** Pick a common missed round for \(Q,Q',Q''\) before choosing the endpoints. The hypothesized \(v,v'\) are distinct and adjacent in \(Q\). In \(Q'^1\), delete \(Q''\) and \(N(v')\). These cost at most \(d+d\) because \(v'\notin Q'\). The deletion excludes \(v\) and ensures \(w'\notin Q''\). Now both \(v,w'\) are outside \(Q''\), so deleting their neighbourhoods from \(Q''^1\) costs at most \(2d\). This excludes \(v'\) as well. There is no need to impose a further exclusion of \(Q'\) on \(w''\). The three nonedges are \(w'v',w'w'',vw''\). The middle vertices avoid the round through \(Q^1\), and the endpoints through \(Q'^1,Q''^1\). Again (1) applies.

**Core construction and (2) — CORRECT, lines 66–70.** Two incomparable intersections would supply exactly the witnesses ruled out in (ii). The family is finite, so a nonempty chain has a largest member. The empty family has empty union. Thus \(|M_Q|\le d\) even if \(Q\) meets arbitrarily many ordinary cliques. Removing \(M_Q\) makes each core private to its ordinary clique among all ordinary cliques. Part (i) now applies to any proposed edge between distinct cores. In particular,
\[
Q\cap Q'^\circ=\varnothing\quad(Q\ne Q'\text{ ordinary}),\qquad
s-t_0=3d+1.
\]
A core may meet an exceptional clique. The later colouring explicitly allows this.

### Lemmas 6 and 7

**Lemma 6 — CORRECT, lines 74–78.** Extend a hypothetical \(s\)-clique of \(G[R]\) to a maximal clique of \(G\). It is large. An exceptional clique has empty intersection with \(R\), and an ordinary one has at most \(t_0<s\) vertices in \(R\). This also proves that a small maximal clique cannot turn into an obstruction through overlaps. The induced subgraph \(G[R]\) is \(aP_4\)-free, so Lemma 4 applies with \(w=s-1\).

**Lemma 7 — CORRECT, lines 80–86.** Here are the details of the two possible losses in the argument.

1. Fix \(i\). Start with the more than \(T\) core vertices counted by badness. Their witnesses lie in \(I\setminus Q_i\), where \(I=I_j\). A witness lost on replacing this set by \(I\setminus\bigcup_{\ell=1}^a Q_\ell\) belongs to some \(I\cap(Q_\ell\setminus Q_i)\), \(\ell\ne i\). There are at most \(a-1\) such vertices in total, even if a vertex lies in several cliques. Each is outside \(Q_i\) and eliminates at most \(d\) core vertices. A vertex of \(I\cap Q_i\) was ineligible from the start. Thus
   \[
   |W_i|\ge T+1-(a-1)d=4a^2d+1.
   \]
   A vertex keeping even one outside witness survives. No restriction is needed on membership of witnesses in ordinary cliques outside the selected \(a\).
2. Fix the witness function before sampling. For any two distinct **positions** in the sample, conditional on the first value \(x\), the second is uniform on its entire \(W_\ell\) or on \(W_i\setminus\{x\}\) within the same ordered pair. Both sizes are at least \(4a^2d\). As \(f(x)\) is outside every selected clique, the union bound for an unwanted incidence is at most
   \[
   \frac{2a(2a-1)d}{4a^2d}=1-\frac1{2a}<1.
   \]
   This uses independence between different sampled pairs only. If \(f(x)=f(y)\) for distinct selected vertices, then \(f(x)y\) is an unwanted edge, so all witnesses are distinct. They are in \(R\), hence outside every core, and they form an independent set. The selected core vertices induce exactly the \(a\) within-clique edges. The only witness-to-core edges on these vertices are the assigned ones. This gives an induced \(aP_4\).

The strict inequality in “more than \(T\)” pays for drawing the second vertex without replacement. The term \((a-1)d\) pays for the other selected cliques.

### Hall’s lemma and the colouring

**General Hall lemma (4) — CORRECT, lines 114–118.** For \(D\subseteq Y\), let \(A(D)\) be the union of the allowed lists. If \(|D|>\gamma\), every colour is allowed somewhere in \(D\), so \(|A(D)|=|C|\ge|Y|\). If \(0<|D|\le\gamma\), one list alone has size at least \(|C|-\beta\ge\gamma\ge|D|\). The empty set satisfies Hall trivially. Equality at \(|C|=\beta+\gamma\) is sufficient.

**Step 1 — CORRECT, line 120.** There are at most \(\binom e2\) pairwise intersections to include in \(S\), each of size at most \(d\). A vertex in \(Q\setminus S\) lies in no other X-clique and lies outside \(Z\). All previously coloured vertices with colours still in \(C\) lie outside \(Q\). They belong to \(Z\) or to other X-cliques. This gives the row bound \(z+(e-1)d\). Each colour can occur at most once on \(Z\) and once per other clique, even when some of those cliques have only been partially coloured. Each such occurrence forbids the colour on at most \(d\) members of \(Q\), giving the column bound \(ed\). Overlaps can only reduce the counts. The available palette has size at least \(|Q\setminus S|\) and at least \(k-B\ge2B\).

**Step 2 — CORRECT, line 122.** The \(I_j\) partition all of \(R\) before the X-cliques are designated. Thus the correct domains here are \(I_j\setminus X\). Each vertex loses at most \(B\) of \(B+1\) colours to \(X\). The disjoint palettes prevent conflicts between different classes. The same palette argument appears at the end of the proof of [Zhao and Zhuang, Theorem 1.3](https://arxiv.org/abs/2612.18147).

**Step 3 — CORRECT, lines 124–133.** The potentially delicate point is the identity
\[
Q\setminus Y=(Q\setminus Q^\circ)\ \dot\cup\ (Q^\circ\cap X).
\]
The second set was coloured in Step 1. By (2), no vertex in the first set lies in any core. Such a vertex is in \(X\) if it is in \(Z\) or in an exceptional clique, and otherwise it belongs to \(R\). The vertices of \(R\) inside \(X\) received colours in Step 1 and the rest in Step 2. All precoloured vertices of \(Q\) have distinct colours because the partial colouring is proper and \(Q\) is a clique. Consequently every occurrence of a colour \(c\in C\) already used on the graph is outside \(Q\).

- **Palette size.** The core misses \(Z\), and \(Q\) is distinct from every X-clique. Hence \(|Q^\circ\cap X|\le ed\). We have \(|C|=k-|Q\setminus Y|\ge|Y|\) and \(|C|\ge k-t_0-ed\).
- **Row bound.** A vertex of \(Y\) lies outside \(X\). At most \(B\) colours are forbidden through \(X\) and at most \(r(B+1)\) through \(R\setminus X\). Previously completed cores contribute no edges. Thus \(\beta=B+r(B+1)\).
- **Column bound.** A colour in \(C\) occurs at most \(e+1\) times in \(X\), counting \(Z\) and all X-cliques. Each occurrence is outside \(Q\), so together they affect at most \((e+1)d\) vertices of \(Q\). Outside \(X\), the occurrences in the coloured remainder lie in at most one \(I_j\) because the palettes are disjoint. They all lie in \(I_j\setminus Q\). Goodness bounds the **union** of their neighbourhoods in \(Q^\circ\) by \(T\). Previously completed cores can contain the same colour but are anticomplete to \(Y\). Thus \(\gamma=(e+1)d+T\).

In particular, a vertex of \(I_j\cap Q\) cannot invalidate the column count. Its colour has already been removed from \(C\), even if that vertex was coloured as part of \(X\). The last application of Hall is valid.

### Constants

**CORRECT — lines 31, 37, 47–53, 66–68, 76–86, 90–114, 120–133.**

| Quantity | Check against its use |
|---|---|
| \(d=n-3\) | \(d+1=n-2\) neighbours suffice for the induced obstruction. |
| \(L=3d+1,\ z=4(a-1)L\) | One round remains after three ordinary cliques, with at most \(4(a-1)\) vertices deleted per round. |
| \(s=z(d+1)+4d+1\) | Leaves at least \(4d+1\) vertices in \(Q^1\). The largest single exclusion in Lemma 5 costs \(3d\). |
| \(e_0=\binom z{d+1}\) | Distinct exceptional cliques have distinct certificates of size \(d+1\). |
| \(t_0=z(d+1)+d\) | Covers both the initial deletion and the chain union. It leaves at least \(3d+1\) core vertices. |
| \(r=h_a(s-1)\) | Bounds \(\chi(G[R])\) before designation of X-cliques. Empty colour classes are harmless. |
| \(T=(a-1)d+4a^2d\) | Covers the witness loss and the denominator for the second draw. |
| \(e=e_0+(a-1)r,\ B=z+ed\) | Sum over the \(r\) classes, then apply the outside degree bound to every X-clique. |
| \(z+\binom e2d\) | Pays for the global injection on \(S\). |
| \(t_0+T+B+(2e+1)d+r(B+1)\) | Exactly \(t_0+ed+\beta+\gamma\) in Step 3. Also implies \(k\ge B+r(B+1)\ge3B\) in Step 1 and covers all palettes in Step 2. |

For \(a=2,n=4\), I obtain \(d=1,L=4,z=16,s=37,e_0=120,t_0=33,T=17\). The recursion gives \(h_2(w)=(4^{w+1}-3w-4)/9\), so \(r=(4^{37}-112)/9>4^{35}\). The example at line 112 is correct. For \(a=1\), the proof has already finished at line 43. The formula can still be evaluated with \(\binom{0}{d+1}=0\).

### The \(P_5\) limitation

**CORRECT for the direct substitution — lines 9 and 135.** The following examples make the scope precise. Take \(n=4,\ a=2\), with cliques as large as needed. Each graph is diamond-free and \(P_5\)-free, so all the modified rounds are empty.

- Join two disjoint cliques by a single edge. Both whole cliques survive as cores and the joining edge lies in an induced \(P_4\). An induced path can use at most two vertices of each clique.
- Attach two disjoint leaf cliques to a central clique by identifying one vertex of each with a different central vertex. The intersections in Lemma 5(ii) are incomparable. An induced path crossing both attachments uses at most one private vertex at each end and the two cut vertices.
- Take arbitrarily many disjoint copies of a clique with one private pendant leaf at every vertex. Put all leaves in one independent class of \(R\). Each clique is bad when its size exceeds the threshold, yet a path uses at most two clique vertices and two leaves.

In each example the only large maximal cliques are the specified cliques, and a diamond cannot occur because distinct maximal cliques meet in at most one vertex. These examples justify saying that the **direct substitution of \(P_5\) in the core argument fails**. They leave the colouring question for larger components open to other methods.

## 2. Section 1 and the references

**CORRECT — lines 9, 15, 23 and 154–156.** The quoted problem is Problem 1.2 of [1] and Problem 2 in Ju and Huang’s 2025 paper. The earlier Problem 1 concerns forests with independence number at least three. Ju and Huang’s Theorem 3 gives the three positive families and the induced-claw obstruction. Zhao and Zhuang’s Theorem 1.2 reproduces these, Theorem 1.3 gives \(P_1+P_5\), and Corollary 1.1 gives the classification through five vertices. I checked the statements and numbering in the supplied v1 text and the publisher’s preview for [2]. [Zhao and Zhuang, arXiv:2612.18147v1](https://arxiv.org/abs/2612.18147v1) · [Ju and Huang, Theorem 3 and Problem 2](https://doi.org/10.1016/j.dam.2025.01.042) · [Ju and Huang, earlier Problem 1](https://arxiv.org/abs/2303.18003)

**CORRECT — lines 23–26 as a comparison with the listed theorems.** If \(H\) is induced in \(F\), then \(H\)-free implies \(F\)-free. At five vertices the partitions with parts at most four are
\[
4+1,\quad 3+2,\quad 3+1+1,\quad 2+2+1,\quad 2+1+1+1,\quad 1+1+1+1+1 .
\]
The first, third and fourth occur in \(P_1+P_5\), the second is \(P_3+P_2\), and the last two occur in a matching of size one with isolates. Smaller forests can be padded by isolates to five vertices. At order six the only six-vertex host among the fixed graphs is \(P_1+P_5\) itself, which has a five-vertex component. At larger orders all fixed hosts are too small. Induced subgraphs of \(mP_1+P_2\) have at most one edge, and every forest of that form is covered for a suitable \(m\). Removing these two partitions of six leaves exactly the seven on line 25.

**CORRECT — line 27 and lines 135, 158, with a useful citation detail.** The diamond result for \(P_2+P_4\) has a clique-number qualification in the displayed bound usually quoted from [3]. Theorems 1 and 3 in the authors’ preprint give \(\chi\le4\) for \(\omega=2\) and \(\chi\le\max\{6,\omega\}\) for \(\omega\ge3\). The cases \(\omega\le1\) are immediate. A later preprint strengthens the large-clique conclusion. The journal details in lines 156 and 158 agree with the publisher records. [Angeliya, Karthick and Huang, journal article](https://doi.org/10.1016/j.dam.2026.04.017) · [Theorems 1 and 3](https://arxiv.org/pdf/2501.02543) · [Wang, Theorem 1.3](https://arxiv.org/abs/2511.13128)

The other \(n=4\) cases cited in [1] are \(P_6\), \(P_1+2P_2\), \(2P_1+P_3\) and \(3P_1+P_2\). The last three have five vertices. An induced six-vertex subgraph of \(P_6\) is \(P_6\) itself. Thus these results add no further member of line 25. The \(P_7\)-diamond bound \(\omega+3\) alone does not imply eventual equality with \(\omega\). [Goedgebeur et al.](https://arxiv.org/abs/2106.08602) · [Angeliya, Char and Karthick, Theorems 1–3](https://arxiv.org/pdf/2505.13932) · [Lan and Wang](https://arxiv.org/abs/2611.03083)

**CORRECT — line 27 on report 117, with a parameter qualification.** In the frozen report 117, lines 19–29, Theorem 1 and Corollary 2 cover \(uP_1+bP_2\) by taking \(m=\max\{2,u+b\}\). For the same component count \(m\ge2\), put \(w=3(m-1)d+1\) and \(D=s-1\) in report 130 with \(a=m\). The earlier recursion gives \(g_m(w)\le w^{2(m-1)}\), because \(w+\binom w2\le w^2\). Also \(D\ge32(m-1)^2d+4d\) and \(\log_2 w\le\sqrt w\) for \(w\ge4\). Hence
\[
\log_2\!\bigl(((m-1)d+1)g_m(w)\bigr)
 \le (2m-1)\log_2 w
 \le 3(m-1)\sqrt D
 <2(D-1).
\]
Report 130 uses \(r\ge h_2(D)\ge4^{D-1}\). This confirms the direction of the constant comparison for the nontrivial matching cases. The one-component case already has the perfect-graph bound. This comparison concerns the stated formulas.

**GAP if read as a universal historical claim — lines 23–27 and 150.** The words “not in this list” at line 23 are accurate. The phrase “forests listed as new” at line 150 goes further. The specific gap is the inference from exclusion from the displayed induced-subgraph families to absence of any earlier solution. The seven six-vertex forests already include the \(n=4\) case in [3] and two matching cases in report 117. A search cannot certify that every remaining pair was open.

**Repair.** Replace “forests listed as new in Section 1” by “forests outside the all-\(n\) cases in [1, Theorems 1.2 and 1.3]” and keep the exceptions in line 27. If reporting the search result, qualify it by the sources and date searched. The proof needs no historical assumption.

## 3. Independent numerical checks

**Numerical — no failed assertion in the ranges below.** I used independent programs based on adjacency masks, induced paths found by their middle edges, exact colouring by enumerating independent colour classes, and maximal-clique enumeration. The tests below are separate from the draft’s supplied program.

### Lemma 4, lines 37–41

| Range | Graphs passing the \(2P_4\)-free filter | Graphs containing a \(P_4\) | Graphs with \(\chi>\omega\) |
|---|---:|---:|---:|
| All labelled graphs on 0–6 vertices | 33,868 | 27,828 | 696 |
| Two fixed labelled induced \(P_4\)'s on eight vertices, all \(2^{16}\) sets of cross edges | 65,535 | 65,535 | 5,756 |

For each retained graph I computed \(\chi,\omega\) and checked the \(a=2\) bound. When a path existed I selected one, checked its four neighbourhood clique bounds and the \(P_4\)-free remainder, and checked the total colours used by assigning overlaps to the first part. On eight vertices the excluded cross-edge configuration is the empty one. The zero-vertex graph used \(w=1\).

For \(a=3\) I started with three disjoint labelled four-vertex paths and added every set of one, two or three edges between the first two paths. This gives \(16+120+560=696\) graphs. An induced \(3P_4\) would use all twelve vertices and exactly nine edges, which is impossible here. I checked the bound for every graph and the neighbourhood and remainder bounds for **8,828** choices of induced path. In all 8,828 choices the remainder still contained an induced \(P_4\), so the \(a=2\) recursive case was exercised.

### Lemma 6, lines 74–78

For \(a=2,n=4\) the actual threshold is \(37\). Below this order, the conclusion about the absence of a \(37\)-clique is automatic. I used both a small exhaustive test with a reduced threshold and tests with the draft’s actual thresholds.

**Reduced threshold.** With a specified \(K_5\) on five of eight labelled vertices, I enumerated all \(6^3\,2^3=1,728\) attachments in which each of the other three vertices has at most one neighbour in the clique, with arbitrary edges among the three. After checking the diamond and \(2P_4\) exclusions, 1,638 graphs remained. I enumerated every possible four-round sequence, padding with empty rounds after exhaustion. At the test threshold \(5\), all 13,113 sequences gave \(\omega(G[R])\le4\) and \(\chi(G[R])\le h_2(4)\). In 13,053 cases \(R\) was nonempty, and in 8,760 it retained at least one vertex of the specified clique. This tests the residual construction with a smaller threshold. It does not verify the original lower bound on \(|Q^1|\).

**Actual thresholds.** I checked the forbidden induced subgraphs, the round choices, the maximal cliques, the core deletions and the residual clique and chromatic numbers. The results were as follows.

| Graph | \(a,n,s\) | Order | Large cliques | Exceptional | \(|R|\) | \(\omega(G[R])\) | \(\chi(G[R])\) |
|---|---|---:|---:|---:|---:|---:|---:|
| Three clique arms, hub, disjoint \(K_{s-1}\) | \(2,4,37\) | 148 | 3 | 0 | 37 | 36 | 36 |
| Same construction | \(2,5,93\) | 372 | 3 | 0 | 93 | 92 | 92 |
| Two cliques joined by four matching edges, third sharing one vertex with the first | \(2,4,37\) | 110 | 3 | 2 | 0 | 0 | 0 |
| Two cliques sharing one vertex and a third disjoint clique | \(2,4,37\) | 110 | 3 | 0 | 1 | 1 | 1 |

In the hub examples the hub has one neighbour in each arm. The first round uses the hub, two vertices of the first arm and the attachment vertex of the second. The attachment vertex of the third arm remains outside its core. The residual clique number attains \(s-1\). In the matching example four disjoint successive paths use different matching edges, so two cliques become exceptional. The last example exercises removal of a common vertex through \(M_Q\) with \(Z=\varnothing\). For the large examples the residues were disjoint unions of cliques, verified by testing for an induced \(P_3\), so their exact chromatic numbers follow from the largest component.

### Draft computations, lines 139–148

**CORRECT within the tested scope, with two wording changes.** I reran the frozen program with bytecode writing disabled. It exited successfully and all its reported checks passed. Its \(d=1\) counts were 1,546 disjoint-clique matchings, one configuration with a shared vertex, and 209 three-clique configurations for the proposed failure of (ii). The five random witness-system batches each passed 200 trials. The 24 round tests and 48 colouring tests passed.

- **Line 142 — GAP in the description of coverage.** “All configurations of two or three cliques” is broader than `check_ap4.py`, lines 52–85. The triples tested are precisely the configurations relevant to a proposed violation of (ii), with the two specified distinct intersections. For \(d=1\), a further common vertex of the outer cliques outside the middle clique would see both middle vertices, violating Lemma 3. Other private cross edges to the middle clique are already ruled out by the shared vertices. The matching enumeration therefore suffices for this local test. Replace the phrase by “all cross-edge configurations satisfying Lemma 3 for the two-clique setup of (i) and the proposed incomparable intersections of (ii), with \(d=1\) and clique size five.”
- **Line 146 — GAP in the description of coverage.** “All forests with up to 12 vertices” overstates the enumeration. The program, lines 167–187, enumerates component-size partitions of **linear forests with components of order at most four**, on 1–12 vertices. For example, the claw is absent. The code tests membership in the specified induced-subgraph list. It cannot determine historical openness. Use the restricted description and change “open there” in the output to “outside this list.”
- **Lines 143–145 — CORRECT as local tests.** The witness systems test the choice after the pruning in line 84. The smaller cliques in line 144 test the core argument. The synthetic colouring instances test the prescribed bounds; they do not run the entire construction with the theorem’s constants. The matching control at program lines 261–264 shows failure for the particular precolouring selected by the algorithm. The matching graph itself is colourable with \(k\) colours by permuting the colours on the independent side.

## 4. Prior-work search and limits

**Search record — 2026-12-26 JST.** I checked the following sources for the stated question, its restrictions and possible subsequent solutions. The results are bibliographic observations.

- **DataCite.** I searched `2612.18147`, the four US/UK variants of “near optimal colorable/colourable/colorability/colourability”, near-optimal coloring/colouring, “linear forest” with colourability, \(K_n-e\) and Ju–Huang terms, and the requested `"He, Zixuan"` combined with “near optimal”, the arXiv identifier, “linear forest”, “diamond-free”, “Ju and Huang” and \(K_n-e\). The two targeted author-and-topic searches returned zero records. The title and topic searches located the Zhao–Zhuang preprint and earlier related work. I found no record in the returned results establishing the full \(aP_4\) statement. Some individual requests timed out. Combined searches returned results for the principal spelling variants and the identifier. [DataCite search](https://commons.datacite.org/) · [Record for the target preprint](https://doi.org/10.48550/arXiv.2612.18147)
- **Citations.** OpenAlex identified the target by DOI as `W7251523788`, with cited-by count zero. A separate `cites` query returned zero works. For the 2025 Ju–Huang paper the three indexed citing titles were the \(P_2+P_4\) diamond paper, *On near optimal colorable graphs*, and [1]. I also screened the eight citing titles for the hereditary-families paper and the citing titles of the two diamond papers. Semantic Scholar returned HTTP 429 for the target and its citations. I could not verify its citation list. [OpenAlex target](https://openalex.org/W7251523788) · [Citations of the target](https://api.openalex.org/works?filter=cites:W7251523788) · [Ju–Huang 2025](https://doi.org/10.1016/j.dam.2025.01.042) · [Ju–Huang 2024](https://arxiv.org/abs/2303.18003)
- **arXiv and web.** I searched by identifier and title, US and UK spellings, Ju and Huang, Zhao and Zhuang, the requested author, linear forests, \(P_4\), \(2P_3\), \(3P_2\), diamond-free graphs and near-optimal colouring, including searches restricted to arXiv, Zenodo and GitHub. I checked the theorem statements cited above and the earlier induced-\(P_6\) and diamond literature. The direct arXiv PDF endpoint for [1] was unavailable through the web reader. I used the supplied v1 text, the indexed full-text rendering and the arXiv record. [Zhao and Zhuang](https://arxiv.org/abs/2612.18147) · [Ju and Huang](https://doi.org/10.1016/j.dam.2025.01.042)
- **GitHub.** I searched default-branch code for the identifier, the near-optimal colourability phrases, Ju and Huang, and linear-forest terms in [trureturing](https://github.com/the-omega-institute/trureturing), [open-math-agents](https://github.com/lefttosolve2/open-math-agents), [kiwi-math-slopdrop](https://github.com/aadrianvv/kiwi-math-slopdrop), [open-math-swarm](https://github.com/AccelerateHumanity/open-math-swarm), [formal-papers-2025](https://github.com/google-deepmind/formal-papers-2025) and [formal-papers-2026](https://github.com/google-deepmind/formal-papers-2026). I also searched [unsolved-science issues](https://github.com/Okidoki9903/unsolved-science/issues) and [open-math-agents pull requests](https://github.com/lefttosolve2/open-math-agents/pulls), and checked the local `upstream/main` snapshot by `git grep`. The formal-papers hit for “linear forest” and “Huang” concerned colour diversity in spanning structures under Dirac-type conditions. I found no relevant solution in those results.
- **Other index checks.** A targeted OEIS web search gave no relevant result. The small-forest enumeration establishes containment in named host graphs. It supplies no evidence about publication priority.

**Line 150 — GAP only as evidence for historical openness.** I could check the mathematical coverage of the named publications and conduct a separate search. I could not reconstruct the authors’ entire historical search or obtain the Semantic Scholar citation list. No novelty conclusion follows from these searches.

## 5. Recommended disposition

**Accept the mathematical proof of Theorem 1 and Corollary 2.** The most useful edits are to spell out the two parts of \(Q\setminus Y\) at line 124, qualify the search language at line 150, and narrow the computational descriptions at lines 142 and 146. The proof and the constant require no change.
