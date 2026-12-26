# Main review of report 151 — Shortened universal cycles for multidimensional permutations

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-151](../papers/shortened-universal-cycles/paper.md); the line numbers refer to it. Afterwards the account of earlier work and of the limits of the search was changed; this was not reviewed again. The Lean proof was added later. The programs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `241b67e400f9451eba43bf389b1607ad1a37e9e5823a9aa1c377d6c1541aef19`.

**Verdict: CORRECT — PROVED.** Lines 21–75 give an affirmative answer to Question 1 for every \(n\ge3\), \(d\ge2\), and integer \(i\) in the stated range. I found no mathematical gap. The most important point is that the construction reserves the **whole compressed arc** containing each chosen tuple. At the two exceptional windows, each row can then realize exactly the tie prescribed by that arc.

For \(n\ge4\), the result is a short consequence of the **proof** of the one-row theorem together with the multidimensional compression argument. The one-row existence theorem alone does not imply it by taking a product. I give an eight-line reduction below. For \(n=3,\ d\ge3\), the six-step construction works independently of that reduction.

**COMPUTED.** My independent generator and verifier passed all **1,893** choices of \((n,d,i)\) in the table below, including all 745 lengths for \((4,4)\). Two deliberate seam errors were detected. I also checked 143 outputs from the frozen generator with my verifier.

I verified all four entries of the frozen checksum manifest. Line numbers below refer to the frozen `paper.md`. The prior-work search was partial. The direct GitHub code search and several live citation and metadata queries were blocked. I make no priority claim.

## 1. Source text and scope

The following transcriptions are from the supplied copy of [Kitaev and Qiu, arXiv:2603.01005v1](https://arxiv.org/pdf/2603.01005v1). I have restored mathematical typesetting and removed line-break hyphenation.

**Page 2, §2.1.**

> A \(d\)-dimensional permutation of length \(n\), or \(d\)-dimensional \(n\)-permutation, is defined as an ordered \((d-1)\)-tuple \((\pi^2,\pi^3,\ldots,\pi^d)\) where each \(\pi^i=\pi^i_1\pi^i_2\ldots\pi^i_n\in S_n\) for \(i=2,\ldots,d\).

**Page 4, Definition 2.1.**

> A matrix \(U\) with \(d-1\) rows is a universal word, or u-word, for \(d\)-dimensional \(n\)-permutations if each \(d\)-dimensional permutation (without the top row) can be found non-cyclically in \(U\) exactly once as \(n\) consecutive columns in the reduced form.

**Pages 4–5, §2.2, on equal entries and the independence of rows.**

> Indeed, we treat equal elements as incomparable elements, while the relative order of these incomparable elements to the other elements must be respected.

> However, to be able to prove Theorem 1.1, instead of introducing incomparable elements to be entire columns in a matrix in question, we refine the idea (and hence obtain many more possible lengths of u-words) by introducing incomparable elements in rows independently from each other.

**Page 12, Definition 4.1.**

> Allowing in the definition of a u-word consecutive columns to be considered cyclically, we define a universal cycle, or u-cycle, for \(d\)-dimensional \(n\)-permutations.

**Page 13, Question 1.**

> Is it true that u-cycles of length \((n!)^{d-1}-i(n-1)\), for \(d\ge2\) and
> \[
> 0\le i\le \frac{2^{d-1}}{n-1}
> \left[
> (1+(n-1)!)^{d-1}-
> \left(1+\frac{(n-1)!}{2}\right)^{d-1}
> \right],
> \]
> for \(d\)-dimensional permutations of length \(n\) exist?

The \(n\ge3\) assumption appears in §3, p. 6, in the definition of types. Question 1 itself prints only the restriction on \(d\). The report explicitly states its scope. The exponent in the second term applies to the whole parenthesis, and the division by 2 applies to the factorial alone. [Source, pp. 2, 4–6, 12–13](https://arxiv.org/pdf/2603.01005v1)

There is a distance discrepancy in the source worth flagging. The prose on pp. 4–5 says “\(n-1\) elements between them” and “\(n-1\) columns between them”. Taken literally, that gives distance \(n\), so the two entries cannot occur in one length-\(n\) window. The example on p. 5, the first/last equality on p. 10, and the distance convention on p. 13 give **distance \(n-1\)**, with \(n-2\) intervening columns. The report uses the latter convention correctly. [Source, §§2.2, 3, 4](https://arxiv.org/pdf/2603.01005v1)

## 2. Line-by-line mathematical review — PROVED

Write \(r=d-1,\ m=n-1,\ F=m!\). In the review below, a *start* is a cyclic column index. Each window is an ordered sequence of columns.

### Statement and compression

| Lines | Verdict | Reason |
|---|---|---|
| 9, 13 | **CORRECT** | The objects form \(S_n^r\). A row specifies all strict orders extending its strict comparisons. Independent choices give their Cartesian product. For precision replace “sets of \(n\) consecutive columns” by “ordered blocks of \(n\) consecutive columns, one per cyclic start”. |
| 15–19 | **CORRECT** | The question and upper limit agree with v1. Multiplying the second power by \(2^r\) gives \((2+F)^r\). The assumption \(n\ge3\) is located in §3 of the source. |
| 21 | **CORRECT** | Read \(i\) as an integer and the equality restriction within each row. The proof even keeps every cyclic \(m\)-block strictly ordered in each row. |
| 25 | **CORRECT** | For a given prefix pattern there are \(n\) choices of rank for the appended entry per row. Prepending gives the same indegree. Parallel arcs must retain their labels. |
| 27 | **CORRECT** | If the first entry of \(\alpha\in S_m\) has rank \(a\), the two appended ranks giving a twin are \(a,a+1\). Removing the first entry then leaves the new last entry in relative position \(a\). The suffix pattern is \(\rho\alpha\). Equalizing the endpoints preserves every comparison with a middle entry because the endpoint ranks were adjacent. |
| 29 | **CORRECT** | A monotone row has one monotone continuation and is never a twin for \(n\ge3\). Hence a bundle determines \(J\) uniquely. Every active row has rotation period exactly \(m\), since its entries are distinct. There are \(\binom rj F^j2^{r-j}\) possible starts and exactly \(m\) starts per orbit. |
| 31 | **CORRECT** | If a partition has fewer than \(2^j\) parts, some part has a free coordinate. Splitting it gives one additional part. A face with \(f\) free coordinates covers precisely its \(2^f\) strict tuples. All faces have the original endpoints. Using equal part counts around one orbit subtracts equal incoming and outgoing multiplicities at each visited vertex. |
| 33–35 | **CORRECT** | The binomial sum gives \(B\). Each orbit contributes every integer from 0 to its capacity in units of \(m\). Sums of such intervals fill the entire integer interval, so there is no divisibility or subset-sum gap. Each bundle retains at least one arc. |
| 37 | **CORRECT** | Copying the first value of the current \(m\)-block realizes a tied arc. A strict insertion uses an open rational interval or an exterior ray. Dropping the first entry leaves \(m\) distinct entries again. Induction preserves all previous windows. This proves linear realization. The later seam construction is essential for cyclic realization. |

For the last inequality in line 35,
\[
nF-(2F+2)=(n-2)F-2\ge0
\]
and \(\ell\ge(F+2)^r\ge n\). For \(\ell\ge mF\), the bound \((F+2)^r\) suffices when \(r\ge2\), since \(F\ge m\). For \(r=1\), use \(\ell\ge nF-F=mF\) directly.

The proof attains each integer \(i\) explicitly by taking from each successive orbit the smaller of its capacity and the remaining required saving. The wording “all multiple edges” in the source's linear-word argument is unnecessary here. The selected bundles alone give exactly the required total. [Kitaev–Qiu, Lemmas 3.2–3.3 and pp. 9–10](https://arxiv.org/pdf/2603.01005v1)

### The connector for \(n\ge4\)

I checked this against equations (1) and (3), Remark 4, and Lemmas 5–7 of [Kirsch, Lidický, Sibley and Sprangel, arXiv:2204.02910v2](https://arxiv.org/pdf/2204.02910v2). The application is valid even when the projections of the remaining multidimensional tour repeat the same one-row permutation many times.

**Lines 41–45 — CORRECT.** The following is an explicit check of the inspection argument. Write empty runs as empty. The windows starting in \(X\) are
\[
(n,n-1,\ldots,k+1,1,\ldots,k),\qquad 1\le k\le m.
\]
The window at \(L_1\) is increasing. The other \(L\)-windows are
\[
(1,\ldots,k,n,k+1,n-1,n-2,\ldots,k+2),
\qquad k=m-1,m-2,\ldots,1.
\]
At \(H,T\) the patterns are respectively
\[
(n,1,n-1,\ldots,2),\qquad (1,n,n-1,\ldots,2).
\]
This gives exactly the two columns of equation (1) in reading order. In the first family the position of 1 distinguishes the patterns. In the second, the position of \(n\) distinguishes the \(L\)-windows. At the two potential collisions the third letter distinguishes \(H\) from \(X_m\) and \(T\) from the \(k=1\) window. This uses \(n\ge4\).

Comparing endpoints gives just the two twins identified in line 45. Their exchanged partners start with \(n-1\) and 2, whereas every member of \(P\) starts with \(n\) or 1. A consecutive triple of type 213 or 231 has its **first** entry between the next two. In the displayed runs each triple starts at a local extreme relative to its next two, including triples across a change of run. The added partners
\[
(n-1,1,2,\ldots,n-2,n),\qquad
(2,n,n-1,\ldots,3,1)
\]
also satisfy this test. This verifies the required avoidance in \(P^\star\).

**Line 47 — CORRECT.** The first and final \(m\)-blocks have pattern \(D\). A compressed arc containing the diagonal tuple at a given step can contain only the original permutation or its exchanged twin in any row. Thus its first-row projections are in \(P^\star\). Since no two members of \(P\) are exchanged twins, the \(2n\) reserved arcs are distinct. Their endpoints are unchanged by compression. Removing the closed walk preserves balance, including at repeated vertices. In particular one must remove just the face containing the diagonal tuple, even when the original bundle was partitioned into several faces.

**Line 49 — CORRECT.** In the decreasing-last-pair case, the first marked triple is 213, and in the increasing case it is 231. The shifted copies of \(b_1,b_2\) lie on opposite sides of both \(0\) and \(n\), so the second marked triple is also 213 or 231. The shift preserves the order of all of \(b\) and separates its values from those of \(a,x\).

With \(x\) at position \(m+1\), starts \(1,\ldots,m-1\) see the first triple and starts \(3,\ldots,m+1\) see the second. These ranges cover all starts precisely as needed for \(m\ge3\). The construction has the same \(n\) steps in every row. A compressed arc covering any step still exists, and its first row rules out reservation. This proves strong connectivity of the remaining graph. Merely knowing that each factor graph is strongly connected would leave a synchronization issue. The fixed walk length resolves it.

**Line 51 — CORRECT.** The suffix of \(q\) is decreasing. Its endpoint ranks differ by 2, and it begins with a 231 triple, including at \(n=4\) where \(q=3421\). This nonmonotone, nontwin row excludes every bundle. The first-row avoidance excludes reservation. The remaining graph is balanced and strongly connected, so take an Euler circuit and cut just after this edge. Its last column is strictly smallest in its final window in every row. This is the exact property needed to lower that entry.

**Lines 53–58 — CORRECT.** There are two independent switches per row. Their safety follows from the actual column distances.

* \(X_m\) and \(L_m\) are \(m\) steps apart. The only length-\(n\) window containing both starts at \(X_m\). Lowering \(X_m\) leaves it above \(L_1,\ldots,L_{m-1}\) and below all earlier \(X\)'s. The only old linear window containing it is the last one, where it remains strictly smallest.
* \(T\) and \(A_m\) are \(m\) steps apart across the seam. The only window containing both starts at \(T\). The choice \(T=A_m\) leaves \(T\) above every \(L\), below \(H\), and below \(A_1,\ldots,A_{m-1}\).
* No window contains both \(X_m\) and \(T\) along the connector, since their forward separation is \(m+2\). In the other direction the lifted body is long enough. In fact \(\ell-2n\ge mF-2n\ge m\) for \(n\ge4\), so its initial and final \(m\)-blocks are disjoint.

Thus any two subsets of tied rows prescribed at these steps work, with no requirement that the subsets coincide or that the other rows choose ties. Each resulting window realizes exactly its reserved face. The body has \(\ell-2n\) windows and \(\ell-2n+m\) columns. The added \(m+2\) columns make the circumference \(\ell\) and give exactly \(2n\) further cyclic starts. This accounts for the entire seam.

One useful editorial addition at line 47 would be to mention that a row projection of the Euler circuit may have repeated patterns. The proof correctly uses the local comparisons in the one-row joining construction. Applying the statement of its Lemma 7 directly to every projected word would require a uniqueness hypothesis that those words generally fail.

### \(n=3\)

**Line 62 — CORRECT.** In \(145243\) the cyclic patterns in order are \(123,231,312,132,321,213\). In \(1232\) they are \(123,\{132,231\},321,\{213,312\}\). For \(r=1\) the bound is 1. For \(r\ge2\), each sign transition has a realization, and compression preserves every ordered pair of vertices.

**Lines 64–66 — CORRECT.** With row 2 distinguished, the two-bit encoding is injective for \(r\ge2\). The two loops are at different vertices. The four changing steps are distinct directed pairs. An unchanged bit has the unique strict monotone pattern. A rise followed by a fall allows \(132,231\), and a fall followed by a rise allows \(213,312\). The prescribed strict tuples therefore exist. All six reservations are distinct, even under maximal compression.

**Line 68 — CORRECT.** The remaining four-vertex subgraph contains the reverse directed square \(00\to10\to11\to01\to00\). Both directions of each diagonal remain. Every vertex outside the square retains both directions to every vertex of the square. Removal preserves balance. The all-increasing start and finish therefore exist. Here \(\ell\ge4^r\ge16\), so the linear body has at least ten arcs and its end blocks are disjoint.

**Lines 70–73 — CORRECT.** The following table gives the strict fallback pattern at every step. A star marks exactly the entries where the tie can replace the strict pattern. This checks the choices at the cyclic boundary as well as the internal transitions.

| Step | All rows except row 2 | Row 2 |
|---:|:---:|:---:|
| 0 | \(123\) | \(231^\ast\) |
| 1 | \(123\) | \(321\) |
| 2 | \(231^\ast\) | \(321\) |
| 3 | \(321\) | \(213^\ast\) |
| 4 | \(321\) | \(123\) |
| 5 | \(312^\ast\) | \(123\) |

In an ordinary row, \(u-1>\max(y,b,c)+1\). Hence \(w>a>b\), \(u>y\), and \(a=c\) or \(a>c\). At step 2 the comparison is \(u\) versus \(w\), and at step 5 it is \(a\) versus \(c\). In row 2, \(u\le x<y\), \(v+1<\min(u,b)\), and \(v-1<v\le a<b<c\). These give exactly the switches \(x=u\) at step 0 and \(v=a\) at step 3. There is no change to any old entry. The body contributes \(\ell-6+2\) columns, and four further columns give \(\ell\).

**Line 75 — CORRECT.** Assign the same positive integer rank to all occurrences of each distinct scalar value in a row. All comparisons and equalities are preserved. The construction has distinct entries in each cyclic \(m\)-block. Therefore any equality inside an \(n\)-window must be between its endpoints.

## 3. How immediate is the result?

**Lines 9 and 83 — CORRECT, with a distinction important for attribution.** For \(d=2\) the result is exactly [Kirsch et al., Theorem 2](https://arxiv.org/pdf/2204.02910v2). For \(i=0\) in every dimension it also follows from the earlier [Kitaev–Qiu construction](https://arxiv.org/abs/2408.05984).

For \(n\ge4\) the cyclic step is **immediate from the one-row proof machinery once the compressed graph is available**. It takes about **eight mathematical lines** if the linear compression, lifting, and the connector properties of [2] are cited.

1. For the desired compression, reserve the unique arc covering \((p,\ldots,p)\) for each \(p\in P\).
2. They are distinct since \(P\) contains no twin pair, and they form a closed walk at \(D\).
3. Deleting them preserves balance, and every deleted arc projects in row 1 into \(P^\star\).
4. Use the common length-\(n\) walks of [2, Lemma 5] in every row to get strong connectivity.
5. End an Euler tour at \(D\) with \((3\,n\,\cdots\,4\,2\,1,\dot\delta,\ldots,\dot\delta)\), a surviving singleton.
6. Lift the tour, so its last entry in each row is strictly smallest in the last window.
7. Use the join of [2, Lemma 7] in each row with the two endpoint identifications prescribed by the reserved faces.
8. The last-entry change preserves the body, and the \(2n\) simultaneous new windows realize exactly the deleted arcs.

The one-row **theorem statement** gives no such synchronization, reserved arcs or control of the seam. For instance, repeating two fixed one-row cycles of equal period \(n!\) in phase has period at most \(n!\), whereas uncompressed two-row coverage requires \((n!)^2\) starts. The proof-level extension is short and routine. The \(n=3,\ r\ge2\) connector requires a separate argument because \(m=2\) leaves a start missed by the two-triple connectivity proof.

## 4. Independent verification — COMPUTED

**Lines 77–79 — CORRECT for the stated sample counts and coverage test.** The frozen output lists 1,256 tests. I checked the construction and test logic in `programs/check_cycles.py`, lines 10–29, 32–83, 85–126, 128–175 and 177–200. Its lines 197–199 print the number of rejections but assert only that at least one trial failed per parameter pair. The stored output reports 20 of 20 in both groups. I did not independently replay those exact 40 random trials.

I wrote `verify.py` and `crosscheck.py` in the assigned scratch directory. The independent generator groups strict tuples by their simultaneous rotation orbit, refines the largest remaining parts by splitting a varying coordinate, takes an Euler circuit, and realizes strict insertions with integer gaps and rescaling. I used a fixed order of compression orbits and shuffled Euler exits. The verifier receives just the numerical rows, \(n\), and the full target set. It uses no arc labels, rotation data, seam markers, or assumption that only two entries can tie.

For each cyclic start and each row, I grouped equal values in increasing order. I enumerated every ordering of the positions in each group, concatenated the ordered groups, and inverted the resulting position list to get a permutation of ranks. I counted all Cartesian products of these row lists over all starts. Acceptance required the exact prescribed row lengths, no missing tuples, no repeated occurrences, and no tuple outside \(S_n^r\).

| \(n\) | \(d\) | \(B\) | All \(i\) checked | Shortest length | Longest length |
|---:|---:|---:|---:|---:|---:|
| 3 | 2 | 1 | 2 | 4 | 6 |
| 3 | 3 | 10 | 11 | 16 | 36 |
| 3 | 4 | 76 | 77 | 64 | 216 |
| 3 | 5 | 520 | 521 | 256 | 1,296 |
| 4 | 2 | 2 | 3 | 18 | 24 |
| 4 | 3 | 44 | 45 | 444 | 576 |
| 4 | 4 | 744 | 745 | 11,592 | 13,824 |
| 5 | 2 | 6 | 7 | 96 | 120 |
| 5 | 3 | 456 | 457 | 12,576 | 14,400 |
| 6 | 2 | 24 | 25 | 600 | 720 |

Every integer \(0\le i\le B\) passed in each row. These are **1,893 distinct parameter triples** and 17,616,768 required strict tuple occurrences, counting one successful array per triple. The first run sampled \((4,4)\) at multiples of 7 and the endpoint. A separate run checked \(i=0,\ldots,744\) there in full. I counted the overlap once.

**Negative controls.** At maximal compression I confirmed the last entry of row 1 equalled its entry at zero-based index \(n-2\), then changed just the last entry to the row maximum plus one. The array retained its length.

| \((n,d,i)\) | Missing tuples | Excess occurrences | Verdict |
|---|---:|---:|---|
| \((3,4,76)\) | 5 | 3 | Rejected |
| \((4,3,44)\) | 7 | 5 | Rejected |

**Cross-check of the frozen generator.** I also gave the independent verifier arrays from the frozen `build` function, using a separate random seed. All \(i\) passed for \((3,3),(3,4),(4,3)\). The five indices \(0,1,\lfloor B/2\rfloor,B-1,B\) passed for each of \((4,4),(5,3)\). This makes \(11+77+45+5+5=143\) additional arrays.

## 5. Prior work and search limits

**Search date: 2026-12-26 JST.** The mathematical dependencies are clear. The literature search has incomplete coverage.

### Papers and citations

* The source was submitted on 1 March 2026. I checked v1, its title, arXiv number, journal article number 115081, and searches combining the title or number with citations, universal cycles, shortening, permutations, and the authors. The journal record is *Discrete Mathematics* 349(9), 115081. No retrieved citing paper supplied the full cyclic interval. The direct OpenAlex, Semantic Scholar and OpenCitations requests did not return usable citation lists. I could not independently verify the zero-citation statement at line 85. [arXiv record](https://arxiv.org/abs/2603.01005) · [Journal record](https://www.sciencedirect.com/science/article/pii/S0012365X26001056)
* I checked author bibliographies and later-paper searches for Sergey Kitaev and Dun Qiu separately and together. I searched the text of four later papers for the source identifier, the title phrase and universal cycles. The papers concern boxed patterns, alternating permutations and tableaux, modified Kostka polynomials, and mesh patterns. I found no answer there. [Kitaev bibliography](https://dblp.org/pid/57/1862.html) · [Qiu bibliography](https://dblp.uni-trier.de/pid/228/6330.html) · [Joint paper](https://arxiv.org/abs/2609.13764) · [Qiu et al.](https://arxiv.org/abs/2611.00872) · [Gu et al.](https://arxiv.org/abs/2612.31157) · [Kitaev et al.](https://arxiv.org/abs/2612.02532)
* The earlier multidimensional paper establishes full-length cycles. The one-row shortening paper supplies exactly the \(d=2\) range and the connector used here. The source proves the linear spectrum in Theorem 1.1. Its Question 1 specifically asks for the cyclic version. [Full-length construction](https://arxiv.org/abs/2408.05984) · [One-row shortening](https://arxiv.org/abs/2204.02910v2) · [Question 1](https://arxiv.org/pdf/2603.01005v1#page=13)

### DataCite

The live endpoint was inaccessible. I independently searched the available DataCite response snapshots, including the 149-record merged collection. The topic queries included `"universal cycles" AND "permutations"`, `"multi-dimensional permutations"`, `"shortening" AND "u-cycles"` and `"2603.01005"`. Their saved response totals were 28, 7, 3 and 0 respectively. The identifier-only query missed the source itself, which was present in both the multidimensional and shortening results.

I filtered the merged records by exact creator `He, Zixuan` and searched descriptions for `universal word(s)`, `universal cycle(s)`, multidimensional permutations, shortening, `Kitaev`, `Qiu`, both surnames together, and the arXiv number. Of 121 exact-name records, 22 matched the universal-word/cycle terms, 48 mentioned Kitaev, 9 mentioned Qiu, and 8 mentioned both surnames. I inspected the relevant descriptions, including the following close matches.

* The multidimensional local-ties counting record treats linear words, distinguishes the enumeration problems, and explicitly limits its realization argument to linear arrays. It does not establish cyclic closure. [Zenodo 25147460](https://doi.org/10.5281/zenodo.25147460)
* The greedy endpoint-shortening record works with \(S_n\) in one row and uses the Kirsch et al. connector. Its stated range is the one-row range. [Zenodo 25143370](https://doi.org/10.5281/zenodo.25143370)
* The common-alphabet record requires strict row windows and full length. The overlap-lifting record concerns whether a prescribed graph cycle admits numerical realization. This distinction matters here because the manuscript chooses its tour and proves closure. [Zenodo 24797020](https://doi.org/10.5281/zenodo.24797020) · [Zenodo 24767049](https://doi.org/10.5281/zenodo.24767049)

These are metadata and description checks. I did not verify full texts for the Zenodo records. I found no description asserting the full multidimensional shortened-cycle result.

### GitHub

I searched the arXiv identifier, title fragments, and topic terms in the available repository snapshots and indexes. I also checked the live READMEs of the requested repositories and searched issues and pull requests by identifier and topic, including `unsolved-science` issue bodies and comments. The multidimensional-permutation hit in `trureturing` concerned a plateau-statistics bijection. I found no matching solution in the material searched.

| Repository | Coverage obtained |
|---|---|
| `trureturing` | Local contents, tree, README, issues and PRs |
| `open-math-agents` | Local checkout including problem catalogues, tree, README, issues and PRs |
| `kiwi-math-slopdrop` | Local contents, tree, README, issues and PRs |
| `open-math-swarm` | Local contents including batches and briefs, tree, README, issues and PRs |
| `blakestone-x/math` | Live README and issue/PR search. Full code search unavailable |
| `unsolved-science` | Issue searches for the identifier, universal words/cycles with permutations, and both surnames. Also checked local repository contents |
| `formal-papers-2025`, `formal-papers-2026` | Available trees and READMEs, plus local 2025 contents. The 2026 tree included March and was truncated later in the year |

The requested `gh api` GET code search for `2603.01005` failed to connect to `api.github.com`. The GitHub connector returned HTTP 429 for global and repository-scoped code search. Several cached recursive trees were truncated. Thus the negative search results cannot establish absence from current GitHub code.

**Lines 83–85 — CORRECT on the mathematical relationship, GAP in independent verification of search completeness.** I would retain the explicit attribution to both earlier arguments, describe the \(n\ge4\) step as a short rowwise adaptation, and state the search limits. The proof of Question 1 stands independently of those bibliographic limitations.
