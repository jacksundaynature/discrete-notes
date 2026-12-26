# Referee report on AMR-2026-165, version 1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-165](../papers/gap-free-graphs-matching-bound/paper.md), which it calls version 1; the line numbers refer to it. Changes of wording were made afterwards and not reviewed again. The programs of the reviewer are not included. In this copy every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `dfd1c2bd01b1e8ac5093baa8072097f4091fa2e89e3bd970d4bde52aeca85e5e`.

**Verdict — CORRECT.** The paper gives a computer-free proof of the matching bound in Question 9.2. The reductions to Theorems 1.1 and 1.2 are valid over every field. I withdraw my preliminary concern about the quotation and bibliographic details. Direct comparison with the archived sources confirmed them. I found no mathematical claim requiring withdrawal.

**Version check — GAP in the request’s identification of the file.** The SHA-256 digest of `paper.md` begins `e09a3bc6`, whereas the request gives `38f29602...`. All three files match the adjacent `SHA256SUMS` manifest. I reviewed the files in the specified frozen folder. Line references below refer to that copy.

## 1. Statement and source question — PROVED

**CORRECT, `paper.md` lines 9, 13–21.** The quotation agrees with [1, v2, p. 10, Question 9.2] after normalizing whitespace. The nonempty hypothesis on the graph in line 19 matters because the universal condition on vertices holds vacuously for the graph of order zero. For the edge-ideal statements, [1] assumes at least one edge.

Complementation takes an induced \(2K_2\) to an induced \(C_4\), and \(V(G)\setminus N_G[v]=N_F(v)\). Thus the complement of \(G-N_G[v]\) is precisely \(F[N_F(v)]\). Its failure of chordality gives an induced cycle of length at least four, and gap-freeness excludes length four. The quoted qualification “for our argument” accurately describes the use of the graph statement in [1]. The reduction in line 61 needs only one implication.

## 2. Lemma 1 and its attribution — PROVED

**CORRECT, lines 25, 29–35.** For a minimum-degree vertex \(v\), write \(d=\deg_F(v)\) and let \(W\) be an induced \(r\)-cycle in its neighborhood. Then \(d\ge r\ge5\). If \(x\notin N_F[v]\) sees two nonconsecutive vertices of \(W\), those vertices together with \(v,x\) induce a square. Hence \(x\) sees at most two vertices of \(W\). Summing degrees on \(W\) gives

\[
rd\le 2r+r+r(d-r)+2(n-1-d).
\]

Here the first term counts both ends of the cycle edges. Consequently \(2(n-1-d)\ge r(r-3)\ge10\), so \(n\ge d+6\ge11\).

At \(n=11\), every degree-five vertex can serve as the minimum-degree vertex in this argument. Its entire neighborhood is the pentagon, and equality in the degree sum forces all five neighbors to have degree five. This propagates through its component. Every component has order at least six, so there is just one component. The degree sum would be \(55\), impossible. This proves the claimed threshold.

**CORRECT with an attribution clarification, lines 9, 27, 76, 81.** Eriksson’s Lemma 3.1 and Theorem 3.2(i) supply the counting strategy and the hand argument excluding order eleven in the homological setting. The precise setting is a vertex-minimal **flag-no-square** complex with nonzero reduced second homology over a field. Theorem 3.2(i) itself states homology vanishing through order eleven. The sentence “the counting uses only the property of the neighbourhoods” should explicitly refer to the **adapted count in this paper**. [Eriksson, version 2, pp. 4–5](https://airr.science/papers/ARR-2026-2JG3PCPJ9X8Y9A8P/versions/v2/)

In particular, [2] bounds the contribution of each extra neighbor of \(v\) by \(r-2\), using that the chosen cycle is nonbounding. A hole can bound a cone in the link. Line 29 correctly allows \(r\) instead, and line 35 uses degree propagation and parity to finish. Eriksson uses attachment multiplicities and a forbidden square at eleven vertices. The attribution is sound as credit for the method. A precise replacement for the beginning of line 27 would be

> We adapt the neighborhood count in [2, Lemma 3.1] and the eleven-vertex case of [2, Theorem 3.2(i)]. We allow an arbitrary hole in each neighborhood and use a weaker incidence estimate.

Line 76 correctly distinguishes the hand proof through eleven from the computer-assisted rigidity argument at twelve in [2].

## 3. Lemma 2, line by line — PROVED

| Lines | Verdict | Verification |
|---|---|---|
| 39 | **CORRECT** | The Tutte–Berge deficiency formula uses odd-order components, including singletons. The sign of \(|U|\) is correct. |
| 41–43 | **CORRECT** | Apply Lemma 1 to \(F=\overline G\). Then \(n-2\mu(G)\ge12-10=2\). Among maximizing sets a smallest one exists by finiteness. Edges from two distinct components of \(G-U\) would induce \(2K_2\) in \(G\). Thus at most one component contains an edge. |
| 43–47 | **CORRECT** | With \(D=\varnothing\) allowed, \(o(G-U)=|T|+\epsilon\) and \(n=s+c+|T|\). Substitution gives \(2\mu(G)=2s+c-\epsilon\), including \(c=0\). |
| 49 | **CORRECT** | Since \(c-\epsilon=2\lfloor c/2\rfloor\ge0\), \(s\le5\). Also \(|T|\ge s+2-\epsilon\ge s+1\). |
| 51, (a) | **CORRECT** | Suppose \(u\) misses \(T\). Restoring \(u\) leaves all of \(T\) isolated. If \(u\) misses \(D\), the odd count rises by one. If it meets \(D\), the change is \(+1\) for even \(c\) and \(-1\) for odd \(c\). The objective therefore changes by \(+2\) or \(0\). The first contradicts maximality and the second contradicts minimum size. Multiple neighbors in \(D\) cause no further merger. |
| 53, (b) | **CORRECT** | For \(ut\in E(G)\) with \(t\in T\), an edge \(ab\) of \(G[D]\) missed by \(u\) has both endpoints missed by \(t\) as well. The four distinct endpoints induce precisely \(ut,ab\). This excludes every such edge. Independence of \(T\) and absence of \(T\)-to-\(D\) edges give the full clique assertion in \(F\). |
| 55 | **CORRECT** | If \(U=\varnothing\), then \(c\le11\). An isolated vertex of \(G\) is universal in \(F\) and cannot lie on an induced cycle of length at least four. Every surviving vertex therefore keeps its witnessing hole after all isolates are removed. There is an edge because an edgeless graph of positive order has no exceptional vertex. Apply Lemma 1 to **\(F[D]=\overline{G[D]}\)** to obtain \(c\ge12\). Naming \(F[D]\) explicitly would improve the last sentence. |
| 57, hole count | **CORRECT** | For each \(u\in U\), at most two vertices of its witnessing hole lie outside \(U\) by (b). At least three lie in \(N_F(u)\cap U\), so \(s\ge4\) and \(\deg_{G[U]}u\le s-1-3=s-4\). This holds for every \(u\). |
| 57, \(s=4\) | **CORRECT** | \(G[U]\) has maximum degree zero. The clique \(F[U]\) cannot supply three vertices of an induced hole. |
| 57, \(s=5\) | **CORRECT** | \(G[U]\) is a matching plus isolates. Two edges would induce a gap. With zero edges the clique contradiction applies. With one edge \(uv\), choose its endpoint \(u\). The only possible inside vertices are the three in \(U\setminus\{u,v\}\), pairwise adjacent in \(F\). At most two can occur, contradicting the required three. |

The decisive choice is the **smallest maximizing set** in line 43. A general maximizer permits the zero change in line 51. The proof handles that tie and exhausts all sizes of \(U\).

## 4. Algebraic consequences — PROVED

**CORRECT, line 61, [1, Proposition 3.1 and equations (3)–(4), p. 4].** Fix the field. By Hochster’s formula, regularity at least four gives an inclusion-minimal \(W\) with nonzero reduced homology in some degree \(k\ge2\) of \(\mathrm{Ind}(G[W])\). For each \(x\in W\), deletion has zero homology in that degree by minimality. The star is a cone, so Mayer–Vietoris injects the nonzero group into the reduced homology of the link in degree \(k-1\). If \(k>2\), that link gives a smaller witness on \(W\setminus N_{G[W]}[x]\). Thus \(k=2\), and every link has nonzero reduced first homology.

The link is the independence complex of \(G[W]-N_{G[W]}[x]\). Its nonzero first homology forces that graph to have an edge and regularity at least three, hence to fail co-chordality by Fröberg’s theorem. The witness is nonempty, gap-freeness passes to induced subgraphs, and a matching in \(G[W]\) is a matching in \(G\). Lemma 2 now gives \(\mu(G)\ge6\). This removes the use of [1, Proposition 4.1] from the threshold proof. [Dupont García, version 2, §§2–4](https://arxiv.org/abs/2611.00961v2)

**CORRECT, line 63, [1, proof of Theorem 1.2, p. 7].** Induct on \(r\ge4\) to prove that regularity at least \(r\) forces \(\mu(G)\ge r+2\). Line 61 supplies \(r=4\). For \(r\ge5\), apply Proposition 3.1 with \(d=r-2\). Part (c) gives an edge \(xy\) in the witness \(G'\), and part (a) gives regularity at least \(r-1\) in \(G'-N_{G'}[x]\). This induced graph is gap-free and has an edge by the nonzero link homology. Induction gives a matching of size at least \(r+1\) there. Adding \(xy\) proves the step. The same field works throughout.

**CORRECT, lines 63–65.** The complement of the icosahedral graph has a perfect matching of six antipodal pairs. Its independence complex is the boundary sphere of the icosahedron, giving regularity four over every field by Hochster’s formula and dimension. Each link is a pentagon. The example and the classification have distinct roles in [1, §4]. The matching argument supplies the bound without requiring that classification.

## 5. SAT verification

### Encoding — PROVED

- **CORRECT, `check.py` lines 12–18.** The three cyclic orders cover the three choices of diagonals on a four-set. Each clause forbids exactly the four present sides and two absent diagonals of its induced square.
- **CORRECT, lines 19–29.** For each \(v\), the selected nonempty set lies in \(N_F(v)\). Each selected \(u\) must have two selected neighbors that miss each other. This means the selected induced subgraph has no simplicial vertex. A hole supplies such a set, and every nonempty chordal graph has a simplicial vertex. The one-way implications for the pair witnesses suffice.
- **CORRECT, lines 30–35 and 51–56.** The forced \(F\)-edges ensure that \(T\) is isolated in \(G-U\). Even if \(G[D]\) is disconnected, a matching uses at most \(s\) edges touching \(U\) and at most \(\lfloor c/2\rfloor\) others. The code’s inequality is exactly \(s+\lfloor c/2\rfloor\le k\). Conversely, for a gap-free graph a Tutte–Berge optimum supplies such a partition by lines 43–47. Connectivity of \(D\) and minimality of \(U\) require no SAT clauses.
- **CORRECT, lines 36–45.** Choose a labeling minimizing the upper-triangular edge string in row-major order among permutations within classes. Swapping consecutive members \(u<v\) of a class compares their entries at common columns in increasing order, skipping \(u,v\). The mutual edge stays fixed. A first difference \(1,0\) would decrease the string. The clauses propagate equality through every equal prefix and forbid that first difference. After a strict \(0,1\) the next equality flag may be false. One labeling therefore satisfies all comparisons simultaneously, including for the separate \(U,T,D\) classes.
- **CORRECT, lines 58–65, 67–84 and `run_all.sh` line 5.** The recursion either leaves the least vertex unmatched or pairs it with each available neighbor. The tuple generator returns \((s,c,t)\), and the call correctly passes the vertex classes in the order \(U,T,D\). The bounds in both loops are inclusive.

### Ranges and controls — COMPUTED

**CORRECT, `paper.md` lines 69–72.** The installed Python lacked `pycosat`. I reran the frozen clause generator with CaDiCaL, checked each returned model against its clauses, and tested the decoded positive graphs by direct induced-cycle enumeration. For the 12-vertex witnesses I also searched directly for a perfect matching in the complement.

| Conditions | Range | Reproduced result |
|---|---|---|
| All neighborhoods nonchordal, induced \(C_4\) forbidden | \(6\le n\le11\) | UNSAT at each order |
| Same conditions | \(n=12\) | SAT, all twelve degrees in \(F\) equal to five, \(\mu(G)=6\) |
| Induced \(C_4\) allowed | \(n=7\) | SAT |
| Full conditions, \(\mu(G)\le5\) | \(12\le n\le20\) | 42 types per order, all 378 UNSAT |
| Full conditions, \(\mu(G)\le6\) | \(n=12\) | 55 types, exactly \((0,12,0)\) and \((1,11,0)\) SAT |

The count for \(k=5\) follows from \(0\le s\le5\) and \(0\le c\le 11-2s\), giving \(12+10+8+6+4+2=42\). For \(k=6,n=12\), cap \(c\) at \(12-s\) as well, giving 55 types.

**Independent checks from the definitions.** I enumerated all labeled graphs \(G\) with maximum degree at most \(n-5\) for \(n=5,6,7\). This restriction is necessary even in the relaxed control because each \(F\)-neighborhood needs at least four vertices. Among \(1,76,15{,}796\) graphs respectively, \(0,15,777\) had every vertex exceptional, and zero at each order were also gap-free. I separately compared direct matching recursion with the minimum partition bound over all labeled graphs of orders one through six, checking equality for each gap-free graph and the upper bound for every graph. All comparisons passed.

**CORRECT with a wording suggestion, line 71.** “Already on 7 vertices” is true as an existence statement. Six also works when squares are allowed. Take \(F=K_{2,2,2}\), where each neighborhood induces \(K_{2,2}=C_4\). Adding a universal vertex gives a seven-vertex witness as well. For precision, say “the relaxed instance at \(n=7\) is satisfiable.”

**CORRECT, line 72.** The comparison with [1] concerns the matching question. Its Proposition 4.1 also classifies the survivors through order thirteen. The SAT runs here test existence under the matching cutoff through twenty.

## 6. Is the answer immediate from known results?

**CORRECT, lines 9, 65, 76, with a qualification on scope.** The graph conclusion does not follow immediately from the cited bounds. Theorem 1.1 of [1] controls graphs of large regularity via its contrapositive. Proposition 3.1 supplies an all-exceptional induced witness in that direction. Eriksson’s homology theorem applies to a stronger hypothesis than the presence of a hole in every neighborhood. A vertex count of twelve alone still permits matching deficiency at least two.

There is a direct way to see what remains after applying a known matching identity. In [3, Lemma 13, equation (15)] with unit weights, choose an independent set \(Z\) maximizing \(|Z|-|N_G(Z)|\). Put \(U=N_G(Z)\) and \(D=V(G)\setminus(U\cup Z)\). The identity gives

\[
\mu(G)=|U|+\left\lfloor |D|/2\right\rfloor.
\]

Now every \(u\in U\) has a neighbor in \(Z\) by definition. This recovers the size bound and step (a) directly. One still needs the clique argument of line 53, the small-\(U\) obstruction of line 57, and the order bound after deleting isolates when \(U=\varnothing\). Thus the known identity shortens the setup. The cited results leave a graph argument to complete Question 9.2. [Dupont García, *Hall filtrations of weighted graphs and the Nevo–Peeva conjecture*, §7](https://arxiv.org/abs/2611.33501v2)

I checked the archived versions of [1]–[3] and searched the web on 2026-12-26 JST for the source identifier, exceptional vertices and matching number six, and icosahedral rigidity in flag-no-square complexes. The online results for [1] included the earlier version, so I used the archived v2 PDF for the numbered statements. I did not independently reproduce the historical database results reported in line 76. I make no priority claim.
