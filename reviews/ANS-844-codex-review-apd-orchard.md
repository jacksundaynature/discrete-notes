# ANS-844 — Referee report on AMR-2026-105, version 1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-105](../papers/phylogenetic-diversity-orchard-networks/paper.md); its line numbers refer to that draft. "Version 1" in the title means that draft, not the published version. Theorem 2 and Lemma 3 were outside its scope. The two wordings and the gap for integer thresholds were repaired afterwards. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `bcabda76830027b68a286ea67efb40eb12290379ad19d23fe8c0594f5425e5a6`.

**Theorem 1 and Corollary 3 are CORRECT under polynomial-time Turing reductions.** The reduction works with all taxa selected, lengths in \(\{1,2\}\), and strictly positive rational probabilities below one. I found two local wording errors in the proof and one input-format omission in the application to integer thresholds. All three have short repairs.

Line numbers refer to the frozen `paper.md`. I verified the SHA-256 prefixes `07f1065f` for `ALL-SHA256SUMS` and `0cf22acd` for `paper.md`. Theorem 2 and Lemma 3 are outside this review.

| Lines | Result | Verdict |
|---|---|---|
| 13–17, 40–56 | Binary network, counts and switching model | **CORRECT** |
| 15, 58 | Orchard definition and Lemma 1 | **CORRECT** for the construction. Line 15 should specify a single **vertex** as the endpoint. |
| 60–70 | Lemma 2 and equation (1) | **CORRECT**. The last clause of line 68 is **WRONG** literally. It needs the qualifier “edge lines.” |
| 21, 25, 40, 74–84 | Theorem 1 | **CORRECT** |
| 34, 110 | Corollary 3 | **CORRECT** for rational thresholds. **GAP** in the proof for the cited integer-threshold formulation, repaired below. |
| 19, 29–32, 36 | Source question and cited results | **CORRECT** with an arithmetic-cost qualification for “linear time” |
| 114–115 | Reported APDs and matching counts | **CORRECT** on the independently enumerated instances |
| 124–128 | Earlier work | **CORRECT** for the specific comparisons checked below. Search coverage was partial. |

## 1. PROVED — Construction and orchard reductions

**Lines 13–15.** I use the binary, root-outdegree-two convention. A cherry consists of two leaves with the same parent. Delete one leaf and suppress the resulting unary parent, replacing a unary root by its child. For a reticulated cherry, the parent \(r\) of one leaf is a reticulation and the parent \(t\) of the other has an arc \(t\to r\). Delete that arc and suppress the resulting vertices of indegree and outdegree one. A network is orchard if some sequence of these operations reduces it to a single isolated labelled vertex. This agrees with the binary definition of Erdős, Semple and Steel, including the exceptional one-vertex network. The source question leaves “orchard” undefined. [Erdős, Semple and Steel, pp. 4–7](https://arxiv.org/pdf/1901.04064#page=5)

**Line 15 — WRONG if “a network with a single leaf” allows other vertices.** A binary network can have one leaf and still contain reticulations. For example, let the root have children \(u,v\), let both \(u,v\) have children \(r,s\), let \(r,s\) have common child \(t\), and let \(t\) have sole child \(x\). Here \(r,s,t\) are reticulations. Replacing \(x\) by a cherry gives a two-taxon example that reduces to one leaf and gets stuck. Replace “a network with a single leaf” by “a single vertex, carrying the remaining taxon.” Line 58 achieves this stronger endpoint.

**Lines 40–43 — CORRECT.** Keep one distinct open upper end for each live line. Its incoming connection from above is still pending. An arc operation makes two fresh vertices, with the new reticulation created before its new tree parent. An ending operation makes one fresh branching vertex and retires the second line. Each old upper end receives precisely its pending connection. A reticulation already has the cross-line parent when it receives its other parent, which is fresh and distinct. This explains why consecutive reticulations and repeated use of the same line cause no parallel arcs.

**Lines 45–52 — CORRECT.** Step 1 leaves every line live. Step 2 retires each vertex line once, using three distinct incident edge lines. Step 3 retires each edge line once. Step 4 joins the last two lines. All arcs point from later to earlier vertices in the creation order above. Only the final upper end has indegree zero, and it has two children. Following predecessors in this finite DAG therefore reaches the root from every vertex. The heavy arc enters a tree vertex for every nonempty cubic instance. The temporary zero lengths are allowed in the auxiliary calculation.

**Lines 54–58 — Lemma 1, CORRECT.** There are \(L=n+m+2\) initial leaves, \(R=(m+1)+2n+m=2n+2m+1\) cross-line operations and \(L-1\) endings. Thus there are \(2L+2R-1\) vertices and \(2L+3R-2\) arcs. The open ends acquire their final degrees when connected above, with the last branching vertex becoming the root.

For the reduction certificate, after undoing the first \(i\) operations from below, each surviving line has a leaf directly below its next operation. For a cross-line operation the two leaf parents are exactly \(t,r\) with \(t\to r\). Cutting that arc and suppressing both parents restores the two lines. At an ending, delete the leaf of the retiring line and suppress the common parent. This restores the invariant for \(i+1\). The last cherry reduction removes the root and leaves one vertex. The required order is the **same chronological order** as construction, since construction proceeds upwards. The proof needs no assumption that arbitrary reduction orders succeed.

## 2. PROVED — Switching probabilities and Lemma 2

**Lines 17, 52, 60–66 — CORRECT.** A switching has a unique root path to each original taxon. Unlabelled dead ends add no length. Suppressing unary vertices with lengths added along the path gives the same path-union score. Probabilities must be summed over switchings even when several yield the same displayed topology. With only the heavy arc of length one, the score is its use indicator. This is the switching definition in the source, §2, equation (1). [van Iersel et al., arXiv v2, pp. 4–5](https://arxiv.org/pdf/2604.27745v2#page=5)

An independent way to derive the formula is to trace every taxon's path upwards. Write \(B_a,B_b\) for the two occupancy indicators just below an operation and \(C\) for selection of the cross arc. The updated pair is
\[
\bigl(B_a\lor(C\land B_b),\ B_b\land\neg C\bigr).
\]
An ending replaces the pair by \(B_a\lor B_b\). These identities follow by taking the union of the taxon paths. Each fresh \(C\) is independent of the indicators below it.

**Line 68 — WRONG as written, locally repairable.** The clause “after step 2 exactly the lines in \(S\cup f(V)\) are occupied” omits \(g\), which is always occupied, and possibly \(h\). Replace it with “after step 2 the occupied **edge lines** are exactly \(S\cup f(V)\).” The calculation on line 70 already uses the correct state.

Indeed, the first \(m+1\) choices independently divert the corresponding original taxa to \(g\) with probability \(q\). Each vertex taxon subsequently reaches its first, second or third incident line with respective probabilities \(1/3,(2/3)(1/2),(2/3)(1/2)\). Its own reticulations determine that choice even when an edge line is already occupied. Thus the \(3^n\) maps are equiprobable and independent of all first-stage choices.

**Lines 64, 70 — CORRECT.** Conditional on a map with image size \(k\), the original \(h\)-taxon must have been diverted for the heavy arc to be absent. Each hit edge must reject the \(h\)-parent. Each unhit edge either lost its original taxon or retained it and rejected that parent. The underlying choices are disjoint across these factors. Hence
\[
\Pr(\text{heavy arc absent}\mid f)
=q(1-\varepsilon)^k
  \bigl[q+(1-q)(1-\varepsilon)\bigr]^{m-k}.
\]
Averaging and taking the complement gives exactly (1). In particular, the extra selected edge taxa cause a factor for every unhit edge. They do not force the heavy arc to be used.

## 3. PROVED — Theorem 1 and bit complexity

**Line 40 — CORRECT.** The hardness input may be restricted to simple cubic bipartite graphs. A \(0\)-\(1\) biadjacency matrix with three ones per row and column encodes such a graph, and its permanent counts its perfect matchings. Dagum and Luby give the regular bipartite counting hardness. WABI explicitly cites their Theorem 6.2 for cubic graphs. I checked the primary abstract and the WABI citation, with independent corroboration of the 3-regular bipartite case. I did not inspect the full text of Dagum–Luby Theorem 6.2. [Dagum and Luby](https://doi.org/10.1016/0304-3975(92)90234-7) · [WABI §3](https://drops.dagstuhl.de/storage/00lipics/lipics-vol344-wabi2025/html/LIPIcs.WABI.2025.15/LIPIcs.WABI.2025.15.html) · [Independent citation, p. 12](https://www.cse.iitm.ac.in/~meghana/papers/SIDMA-to-appear.pdf#page=12)

**Line 74 — CORRECT.** Each fibre \(f^{-1}(e)\) is contained in the two endpoints of \(e\). Equality in \(n\le 2|f(V)|\) forces every nonempty fibre to be the entire endpoint pair. The fibres partition \(V\), so their edges form a perfect matching. Conversely, the matching forces the choice at every vertex. There is no ordering or orientation multiplier.

**Lines 76–82 — CORRECT.** For clarity, the quantity to interpolate is
\[
P(x_j)=\frac{3^n(1-\mathrm{APD}_j)}{q\,b_j^m},
\qquad
b_j=1-\varepsilon_j+\varepsilon_jq,\qquad
x_j=\frac{2j+2}{2j+3}.
\]
Here \(P(x)=\sum_k A_kx^k\), \(q=1/2\), and \(\varepsilon_j=1/(j+2)\). The \(m+1\) points are distinct, with \(b_j>0\). The derivative of \(x\) with respect to \(\varepsilon\) is \(-q/b^2\). Extracting \([x^{n/2}]P\) gives the required count.

The network has linear size, each probability has \(O(\log(m+2))\) bits, and one common probability denominator at point \(j\) is
\[
2^{m+1}6^n(j+2)^m.
\]
Each oracle answer for lengths at most two is bounded by twice the arc count and has \(O((n+m)\log(m+2))\) bits. Also \(0\le A_k\le 3^n\). For an explicit interpolation bound, put \(a_i=2i+2,\ d_i=2i+3\). The \(j\)-th Lagrange basis polynomial is
\[
\prod_{i\ne j}\frac{d_j(d_i x-a_i)}{a_jd_i-a_id_j}.
\]
The numerator coefficients and denominator after multiplication have \(O(m\log(m+2))\) bits, by the product of the coefficient absolute sums and the bound on each integer factor. Even multiplying all term denominators to add the \(m+1\) scaled basis polynomials costs only polynomially many bits. Naive exact polynomial multiplication and addition suffice.

**Lines 21, 25, 84 — Theorem 1, CORRECT.** The path-union indicators depend only on the switching and selected taxa. Subtracting the all-one expectation from the expectation with just the heavy arc increased to two isolates its use probability. This gives \(2(m+1)\) oracle calls. All incoming reticulation probabilities, including complements, lie strictly between zero and one. The reduction proves the stated conditional negative answer even for the all-taxa instances of the prescribed-set problem.

## 4. PROVED — Corollary 3

**Lines 34, 110 — CORRECT for rational \(D\).** Path unions grow by inclusion for every switching, and all lengths are nonnegative. Thus \(k=|X|\) makes \(X\) optimal. Let \(B\) be the product of all input probability and length denominators. Every expanded term is one length times a product containing at most one probability per reticulation. Its denominator divides \(B\). Search for the largest integer \(s\) in \([0,\lfloor B\sum_e w_e\rfloor]\) with answer yes at \(D=s/B\). This takes polynomially many calls with polynomial-size thresholds, including when some probabilities or lengths vanish.

**Line 110 — GAP for the integer \(D\) in [IPEC, §2, p. 5].** The sentence “So binary search finds \(\mathrm{APD}(X)\) with polynomially many questions” implicitly uses rational thresholds. The cited problem specifies integers \(k,D\). Multiply all lengths by \(B\) once and ask at integer threshold \(s\). Linearity gives the required comparison and the scaled lengths have polynomial bit size. This proves Corollary 3 for the source formulation as well. It uses general lengths in the decision oracle. The corollary makes no two-length restriction. [IPEC, §2](https://arxiv.org/pdf/2604.27745v2#page=5)

## 5. COMPUTED — Independent exhaustive check

I wrote and ran `independent.py` in the assigned working folder, independently of the paper's program. It constructs a parent list with explicit probabilities, verifies topological order, degrees and simplicity, and searches current leaf pairs for reductions without consulting the construction history. It checks that the final graph has one vertex. Each example also failed the tree-child condition.

For APD, each bit position encodes a choice of all step-1 and step-3 parents. The outer loop enumerates every step-2 switching, including choices at unused reticulations. Starting at the labelled leaves, the program propagates path membership to the chosen parents, counting each used arc once per switching. It groups the exact counts by how many \(\varepsilon\)-arcs were chosen and applies rational weights for each \(j=0,\ldots,m\). No occupancy formula or matching count enters this enumeration. For the four smaller networks I also summed all unit-length contributions and checked the length-two difference at every point. For the two larger networks I counted heavy-arc use directly.

| Graph | Taxa | Reticulated cuts | Cherry deletions | Switchings per point | APD at \(q=1/2,\ \varepsilon=1/3\) | Perfect matchings |
|---|---:|---:|---:|---:|---:|---:|
| Triangle | 8 | 10 | 7 | 1,024 | \(89/108\) | 0 |
| Four-vertex path | 9 | 9 | 8 | 512 | \(91/108\) | 1 |
| \(C_4\) | 10 | 13 | 9 | 8,192 | \(1135/1296\) | **2** |
| \(K_4\) | 12 | 21 | 11 | 2,097,152 | \(144839/157464\) | **3** |
| \(K_{3,3}\) | 17 | 31 | 16 | 2,147,483,648 | \(37035127/38263752\) | **6** |
| Triangular prism | 17 | 31 | 16 | 2,147,483,648 | \(55552753/57395628\) | **4** |

**Lines 114–115 — CORRECT on this range.** For noncubic examples I used uniform incident-edge choices and replaced \(3^n\) by \(\prod_v\deg(v)\). The recovered nonzero coefficients, starting at the smallest indicated \(k\), were as follows.

| Graph | First \(k\) | Consecutive nonzero \(A_k\) |
|---|---:|---|
| Triangle | 2 | \(6,2\) |
| Four-vertex path | 2 | \(1,3\) |
| \(C_4\) | 2 | \(2,12,2\) |
| \(K_4\) | 2 | \(3,48,30\) |
| \(K_{3,3}\) | 3 | \(6,144,423,156\) |
| Triangular prism | 3 | \(4,150,417,158\) |

Every coefficient agreed with a separate enumeration of incident-edge maps. Direct enumeration of covering edge subsets of size \(n/2\) agreed on all five even-order graphs. The first four APDs and the four requested matching counts agree with the frozen output. The run exited successfully. These checks concern the orchard construction only.

## 6. Source fidelity and prior work

**Lines 9, 19, 21 — CORRECT.** The exact question in arXiv:2604.27745v2, §6, p. 16 is “For instance, can the APD score of a given set of taxa be computed in polynomial time on orchard networks?” Line 19 quotes the question after the introductory phrase verbatim. Taking the given set to be the whole leaf set is admissible. The same paragraph separately asks about maximizing on tree-child networks. Corollary 3 concerns orchard networks and leaves that question open within the report. [arXiv v2, p. 16](https://arxiv.org/pdf/2604.27745v2#page=16) · [IPEC proceedings, article 4, p. 4:17](https://drops.dagstuhl.de/storage/00lipics/lipics-vol398-ipec2026/LIPIcs.IPEC.2026/LIPIcs.IPEC.2026.pdf#page=87)

**Lines 19, 124, 143 — CORRECT.** WABI 2025 Theorem 3.1 states #P-hardness of computing \(\mathrm{APD}_N(X)\). Section 2 fixes binary rooted networks, permits a unary root and uses nonnegative integer weights. The unary root in its construction contributes a deterministic stem for all taxa and can be removed with its known contribution subtracted. In §3 every \(x_v\) has reticulation parent \(r_v^1\) with parents \(r_v^2\) and \(u_e\). The former is a reticulation and the latter has reticulation children. There is no first cherry or reticulated-cherry reduction. The assignment and heavy-arc connection described on line 124 is accurate. [WABI 2025, §§2–3](https://drops.dagstuhl.de/storage/00lipics/lipics-vol344-wabi2025/html/LIPIcs.WABI.2025.15/LIPIcs.WABI.2025.15.html)

**Lines 19, 25, 29, 32, 142 — CORRECT with a cost-model qualification.** Theorem 5.2 concerns all taxa on reticulation-visible networks. Section 1, footnote 2, gives the pruning rule for a chosen set. Pruning preserves all paths to selected taxa and retains every parent of each surviving reticulation. In a tree-child network, following indegree-one children from a reticulation reaches a leaf witnessing visibility. The cited linear bound counts arithmetic operations in network size. For line 17's binary rational inputs, write “linear many arithmetic operations” or “linear time in the arithmetic model.” Even reading an arbitrarily long rational can exceed a bound in vertices and arcs alone. For the binary visible case, every reticulation has a nonreticulate child, since a reticulate child would allow a bypass. A tree vertex with a nonreticulate child therefore reaches a leaf in every switching by following such children until a leaf or visible reticulation. At a tree vertex with two reticulation children, the probability of reaching a leaf is one minus the product of their two rejection probabilities. This also gives a direct linear arithmetic bound and polynomial bit complexity in the binary setting. [Theorem 5.2, arXiv v2, p. 14](https://arxiv.org/pdf/2604.27745v2#page=14) · [IPEC proceedings](https://doi.org/10.4230/LIPIcs.IPEC.2026.4)

**Lines 125, 140 — CORRECT for the cited construction.** Schestag's Theorem 3.3 states #W[1]-hardness parameterized by the evaluated set size even for all taxa and weights in \(\{0,1\}\). The proof interpolates the distribution of the number of distinct selected endpoints. Its \(x_i\) lie below separate selectors \(b_i\) fed by right gates, with no sibling taxon at a gate. Splitting the high-outdegree gates as described still gives no initial cherry or reticulated cherry in the nondegenerate construction. The paper does not state an orchard restriction. [Schestag, §3, Theorem 3.3](https://arxiv.org/pdf/2612.25691#page=5)

**Lines 122, 126, 128 — Search observations, 2026-12-26 JST.** I searched DataCite titles for “average-tree phylogenetic,” “orchard networks” and “phylogenetic diversity of networks” and obtained 16 records. A second search restricted to Zenodo and figshare by publisher or DOI prefix used “average-tree phylogenetic diversity,” “orchard networks,” or “phylogenetic diversity” together with “reticulation-visible.” It returned eight Zenodo records and no figshare records. Schubr's abstract gives \(O(2^b b(n+m))\) arithmetic operations given an extension of node scanwidth \(b\). It addresses the width question. I checked metadata and abstracts for these records. The first DataCite request timed out, and the subsequent structured queries succeeded. [DataCite record](https://commons.datacite.org/doi.org/10.5281/zenodo.25070984) · [Zenodo deposit](https://doi.org/10.5281/zenodo.25070984)

I searched issues and pull requests in [trureturing](https://github.com/the-omega-institute/trureturing), [open-math-agents](https://github.com/lefttosolve2/open-math-agents) and [kiwi-math-slopdrop](https://github.com/aadrianvv/kiwi-math-slopdrop) for “orchard networks,” “2604.27745” and “phylogenetic diversity.” Those searches returned no matches. Combined default-branch code searches for “orchard networks,” “average-tree phylogenetic diversity” and “orchard” with “APD” returned no matches. GitHub rate-limited the two arXiv-ID code searches. A local search of `upstream/main` in open-math-agents at `382e5f7d` found no matching Markdown, JSON or Lean files for the orchard, average-tree or source-ID patterns.

I read the issue body and checked the comments. Issue #4491 was open with zero comments. It asks for exact deterministic polynomial-bit-time evaluation on binary orchard networks with nonnegative integer lengths and rational inheritance probabilities. It explicitly allows a hardness reduction with its complexity assumption. Theorem 1 meets that formulation by setting \(Z=X\). The issue records the question and points to the IPEC paper. [Okidoki9903/unsolved-science #4491](https://github.com/Okidoki9903/unsolved-science/issues/4491)

The searches were limited to the sources and queries above. I draw no novelty conclusion.
