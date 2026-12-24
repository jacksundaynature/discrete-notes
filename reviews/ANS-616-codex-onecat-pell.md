**Referee report — common subtrees of a caterpillar and a binary tree**

Reviewed manuscript: `paper.md`, Draft 2, SHA-256  
`997a0c69164eafb5c1656781a90d57e7679ec9f7ff732024122b53e00fcf0bb3`.

All manuscript line references below refer to this version.

**Overall mathematical verdict: PROVED.** The arguments establish
\[
\boxed{U(r)=p_{r+1}\quad(r\ge1)}
\]
and consequently
\[
\boxed{P(m)=p_{m-1}+1\quad(m\ge4).}
\]
Theorem 3 and Corollary 2 are also correct. I found no mathematical **GAP** or **WRONG** step in the requested items.

[Omitted on publication; see the editorial note.]

| Item | Lines | Verdict |
|---|---:|---|
| Agreement-set characterization | 19–23 | **PROVED** |
| Base cases \(U(1)=2\), \(U(2)=5\) | 25, 59–67, 73–75 | **PROVED**, with the stated small-tree convention |
| Theorem 3: rooted upper bound | 45–49 | **PROVED** |
| Theorem 3: rooted construction | 51–53 | **PROVED** |
| Pell sum and unrooted construction | 57–59 | **PROVED** |
| Agreement count, including \(i=j\) | 61–67 | **PROVED** |
| Extension (2) and leaf types | 77–95 | **PROVED** |
| Lemma 5, especially Case 2 | 97–103 | **PROVED** |
| Proposition 6: \(L,H\) | 107–113 | **PROVED** |
| Proposition 6: cherry structure and disjointness | 115–117 | **PROVED** |
| Proposition 6: extending at both ends | 119 | **PROVED**, including \(r=3\) |
| Corollary 2 and its constant | 29–33 | **PROVED** |
| [Omitted on publication; see the editorial note.] | | |
| Historical priority of the Pell/Delannoy results | 139–141 | **GAP: not established by the searches**; no novelty claim is justified |

**1. Definitions and base cases**

The path characterization at lines 19–23 is correct. After taking the minimal subtree spanning the selected leaves and suppressing degree-two vertices, distinct attachment vertices in the stated order give precisely the increasing caterpillar. Conversely, an agreement set has this attachment order. For three leaves there is just one intermediate leaf, so the condition holds automatically.

At line 25, \(U(1)=2\) uses the conventional inclusion of the two-leaf edge among the degenerate unrooted binary trees. Every three-leaf set agrees, and the two-leaf tree attains the bound. It would help to state this convention explicitly.

**Lemma 4 is correct.** In its caterpillar case, [6, Theorem 1] gives
\[
\kappa_2(4)=4^2-2\cdot4-2=6,
\]
exactly the needed assertion. This invokes an earlier result, rather than the present theorem.

For the other case, the internal-vertex tree of an unrooted binary six-leaf tree has four vertices. It is either a path, giving a caterpillar, or a three-armed star, giving exactly three cherries. Thus the classification used at line 75 is exhaustive.

The subsequent cherry cases also exhaust the possibilities:

- If the partner \(p\) of \(6\) satisfies \(p\ge3\), both \(1,2\) lie below that cherry.
- If \(p=1\), the partner of \(2\) is \(3,4\), or \(5\). The first two possibilities leave \(5,6\) above that cherry; the last leaves the cherry \(\{3,4\}\).
- If \(p=2\), the same argument applies to the partner of \(1\).

Each selected quartet therefore agrees with the increasing caterpillar.

The construction of Section 3 at \(r=2\) has five leaves and no agreement set of size four. Hence
\[
\boxed{U(2)=5.}
\]

The historical assertion that any two binary six-leaf trees share a quartet is also supported by Snir–Yuster’s Section 5, which states \(h(2)=h^*(2)=6\) and credits earlier sources. [Snir–Yuster, Section 5](https://arxiv.org/html/2602.23096v1#S5)

**2. Theorem 3: the Delannoy extremum**

**Upper bound — PROVED.** Induction on the number of leaves at lines 45–49 is valid.

If one permitted chain length is zero, the tree has only one leaf, giving the boundary values \(D(a,0)=D(0,d)=1\).

If the minimum and maximum lie in different root subtrees, prepending the minimum increases every increasing chain in the opposite subtree by one step. Prepending the maximum similarly increases every decreasing chain in the other subtree. The two subtree bounds are therefore
\[
D(a,d-1),\qquad D(a-1,d).
\]

If both extrema lie in \(R_1\), the other root subtree satisfies both reduced limits and has at most \(D(a-1,d-1)\) leaves.

For the split of \(R_1\) at \(y\in R_2\), both induced parts are nonempty because \(R_1\) contains the global minimum and maximum. Moreover, \(y\) can be prepended to every increasing chain in \(R_1^+\) and every decreasing chain in \(R_1^-\). Thus
\[
|R_1^+|\le D(a-1,d),\qquad
|R_1^-|\le D(a,d-1).
\]
These parts partition \(R_1\)’s leaves. Adding the bound for \(R_2\) gives the Delannoy recurrence.

**Lower bound — PROVED.** At lines 51–53, the ordering
\[
A<M<H,\qquad R(a,d)=((A,H),M)
\]
is essential and is used correctly.

For an increasing chain crossing between blocks, consider its first branching vertex. One side contains its first selected leaf alone; the other contains all remaining selected leaves.

- If the first leaf lies in \(M\), all later, larger leaves lie in \(H\).
- If the first leaf lies in \((A,H)\) and the remainder lies in \(M\), the remainder is a chain inside \(M\).
- If branching occurs within \((A,H)\), the first leaf lies in \(A\) and the remainder lies in \(H\).

In every case the remainder has at most \(a-1\) steps. The total is at most \(a\). Reversing inequalities and exchanging \(A,H\) proves the decreasing bound.

The three block sizes sum to \(D(a,d)\), proving attainment and Theorem 3.

**3. Section 3: the Pell construction and its agreement count**

**Pell sum — PROVED.** Extending \(D\) by zero for negative arguments makes its recurrence valid on the axes away from \((0,0)\). Therefore
\[
q_r=\sum_{j=0}^{r}D(r-j,j)
\]
satisfies
\[
q_0=1,\qquad q_1=2,\qquad q_r=2q_{r-1}+q_{r-2},
\]
so \(q_r=p_{r+1}\).

The path construction is binary: its endpoint blocks are single leaves, and each interior block attaches through its root.

**The case \(i<j\) — PROVED.** Each intermediate block attaches to the extreme-leaf path through one vertex, so it contributes at most one selected leaf. The selected leaves in \(X_i\), read from its root toward \(c_1\), form a decreasing chain; those in \(X_j\) form an increasing chain. Hence
\[
|S|\le(i+1)+(r-j+1)+(j-i-1)=r+1.
\]

**The case \(i=j\) — PROVED.** The geometric assertions at line 65 are valid.

Let \(v=\operatorname{lca}(c_1,c_s)\) in \(X_j\). The selected leaves in its two child subtrees form a decreasing chain \(S_1\) and an increasing chain \(S_2\), with
\[
S_1<S_2.
\]

Every selected leaf outside the descendants of \(v\) branches from the extreme-leaf path at \(v\). Thus at most one such leaf \(z\) exists. If it exists, the agreement order forces
\[
S_1<z<S_2.
\]

Prepending \(z\) to each chain gives
\[
|S_1|\le j,\qquad |S_2|\le r-j.
\]
If no \(z\) exists, a leaf from the opposite side supplies the same extension, exactly as described in the manuscript. Consequently,
\[
|S|\le |S_1|+|S_2|+1\le r+1.
\]
Without \(z\), the argument actually gives the stronger bound \(|S|\le r\).

The maximum agreement size of the complete construction is **exactly** \(r+1\): choose one leaf from each of \(X_0,\ldots,X_r\). Thus Section 3 proves
\[
\boxed{U(r)\ge p_{r+1}.}
\]

**4. Extension (2), leaf types, and Lemma 5**

**Extension (2) — PROVED.** Reading the decreasing chain backward toward \(v_c\), then \(c\), then the increasing chain away from \(v_c\), gives the required increasing attachment order. Its size is \(i+j+1\), so
\[
i+j+1\le r+1,
\]
which is precisely \(i+j\le r\). The manuscript correctly counts chain **leaves** here, rather than steps.

Properties (3) and (4) follow from the two nonempty branches and their smaller/larger labels. Their proofs do not require an additional structural assumption.

**Lemma 5, Case 1 — PROVED.** If \(v_c\ne w\), all other selected leaves lie in one branch of \(c\). Upper-freeness supplies a larger leaf in the other branch. The original selected attachment order persists, with \(c\) appended before the new endpoint. This would give \(r+2\) agreeing leaves.

**Lemma 5, Case 2 — PROVED.** At line 103, \(v_c=w\) places \(c_r\) in one branch and
\[
c_1,\ldots,c_{r-1}
\]
in the other. Rooting that other branch toward \(v_c\), its selected leaves form the decreasing chain
\[
c_{r-1}>\cdots>c_1
\]
with exactly \(r-1\) leaves.

Both branches contain smaller leaves. If \(c\) is upper-free, each branch must also contain a larger leaf. Thus \(c\) is mixed and top-critical. Otherwise it is not upper-free. This proves part (a); reversal proves part (b).

The smallest relevant case \(r=3\) causes no exception: the required decreasing chain has two leaves, hence one step.

**5. Proposition 6**

**The classes \(L,H\) — PROVED.** Their descriptions at lines 109–111 form a partition together with \(M\).

Lemma 5(a) excludes an \((r+1)\)-leaf agreement set contained in \(L\). Every leaf in \(H\) is lower-free and is not mixed and bottom-critical, so Lemma 5(b) gives the corresponding exclusion for \(H\). Heredity then yields
\[
|L|,|H|\le U(r-1).
\]

**The cherry structure in \(M\) — PROVED.** Fix \(y\in M\). Let \(B\) contain a decreasing chain of \(r-1\) leaves below \(y\).

By extension (2), an increasing chain above \(y\) in the other branch \(B'\) has at most one leaf. Since any two larger leaves form such a chain and \(y\) is mixed, \(B'\) contains exactly one larger leaf \(z_y\).

Bottom-criticality supplies an increasing chain of \(r-1\ge2\) larger leaves. It cannot lie in \(B'\), so it lies in \(B\). Applying the reversed argument shows that \(B'\) contains exactly one smaller leaf \(x_y\). Therefore
\[
B'=\{x_y,z_y\},\qquad x_y<y<z_y.
\]

This is exactly one two-leaf cherry branch at \(y\); the other branch need not be a cherry. Indeed, it contains both long chains. The two endpoint cherries used later are the cherries associated with two distinct leaves of \(M\).

**Disjointness — PROVED.** The cherry leaves \(x_y,z_y\) are not mixed, since one branch at either leaf consists of its partner alone. Hence neither belongs to \(M\).

If \(C_y\) and \(C_{y'}\) intersect for distinct \(y,y'\in M\), the intersection must be between their cherry leaves. A leaf has a unique cherry partner, so the cherries coincide. Their adjacent vertex would then have precisely the three neighbours consisting of \(y,y'\), and the cherry vertex. This would make the entire tree a four-leaf tree, contradicting the required long chains. Thus the \(C_y\) are pairwise disjoint.

**Adding a leaf at each end — PROVED.** Suppose
\[
S=\{c_1<\cdots<c_r\}\subseteq M
\]
is an agreement set. Choose
\[
x=x_{c_1},\qquad z=z_{c_r}.
\]
Disjointness of the pendant triples ensures that the new \(x\)-to-\(z\) path preserves the internal attachment order of \(S\). It adds \(c_1\) as the first intermediate attachment and \(c_r\) as the last. Since
\[
x<c_1<\cdots<c_r<z,
\]
the enlarged set agrees and has \(r+2\) leaves.

For \(r=3\), the original set is a triple, but the same argument works: its median lies beyond both endpoint pendant triples, so the three attachments on the new path are distinct and ordered.

Consequently,
\[
|M|\le U(r-2),
\]
and
\[
\boxed{U(r)\le2U(r-1)+U(r-2)\qquad(r\ge3).}
\]

The proof can be read inductively as a bound on every admissible tree, so it also establishes finiteness of \(U(r)\); it does not presuppose that finiteness.

Combining this recurrence with \(U(1)=2\), \(U(2)=5\), and Section 3 proves Theorem 1.

**6. Corollary 2 and the constant**

**PROVED.** Restriction preserves agreement and the increasing caterpillar order. Therefore the threshold property is monotone in the number of leaves, and
\[
g(n)=m
\quad\Longleftrightarrow\quad
P(m)\le n<P(m+1).
\]
Substitution gives exactly
\[
p_{m-1}<n\le p_m.
\]
Both endpoint inequalities are correct.

Binet’s formula yields
\[
g(n)=\frac{\log n}{\log(1+\sqrt2)}+O(1).
\]
The coefficient when using base-two logarithms is
\[
\frac{1}{\log_2(1+\sqrt2)}.
\]
Its **numerical** evaluation is
\[
0.7864397013573949\ldots,
\]
consistent with lines 13 and 33.

The quoted older bounds are supported by Martin–Thatte: Proposition 13 gives the \(\frac13\log_2n\) lower bound, and Section 1 discusses the balanced-tree \(2\log_2n\) obstruction. [Martin–Thatte](https://arxiv.org/pdf/1201.5168)

The statement about arbitrary pairs having guaranteed agreement of order \(\log n\) is supported by Markin’s result; it is separate from the present one-caterpillar lower bound. [Markin](https://arxiv.org/abs/1812.06951)

**7. Humphries’s original conjecture and the requested comparison**

[Omitted on publication; see the editorial note.]

**8. Literature search and recommended additions**

Searches and source inspection were performed on **24 December 2026 JST**.

I found no earlier statement of the exact one-caterpillar Pell threshold or the rooted Delannoy extremum in the inspected sources. This is a scoped negative search result, not a priority determination.

The following findings should inform the literature discussion:

- **Martin–Thatte:** the cited one-caterpillar logarithmic lower bound and balanced-tree upper example are present. I found no Pell or Delannoy result in the inspected text. [Original paper](https://arxiv.org/pdf/1201.5168)
- **Bryant–McKenzie–Steel:** this paper studies random rooted binary trees and expected/probabilistic agreement sizes. Its discussion of random combs concerns longest increasing subsequences. It does not supply the deterministic threshold \(P(m)\) in the inspected text. [Original paper](https://ir.canterbury.ac.nz/server/api/core/bitstreams/7689c8cf-fd3e-4a87-9288-6fc6f4f3c4b0/content#page=1)
- **Humphries:** Chapter 7 supplies the threshold framework [omitted on publication]. I found neither the Pell threshold nor the rooted Delannoy statement there. [Original thesis](https://ir.canterbury.ac.nz/bitstreams/2bed26e5-f6ae-41af-a58c-37ffb04da516/download#page=82)
- **Additional relevant source — Kleinman (2012):** Theorem 4.1.8 states
  \[
  m^2-2m-2\le f_C(m)\le m^2-2m-1,
  \]
  where \(f_C\) is the two-caterpillar threshold. Thus it gives \(22\le\kappa_2(6)\le23\). This belongs in comparisons accompanying the earlier caterpillar notes, although it is a different extremal problem from \(P(m)\). [Kleinman, printed pp. 54 and 57](https://escholarship.org/content/qt6cp9n3nj/qt6cp9n3nj.pdf)
- **A Pell-number search hit requiring distinction:** Dairyko–Pudwell–Tyner–Wynn list Pell numbers for “Class N” in their enumeration of rooted plane binary trees avoiding pairs of patterns. This counts avoiding trees; it is not the labelled agreement-subtree threshold under review. [Original paper, p. 20](https://faculty.valpo.edu/lpudwell/papers/NonContiguousTrees.pdf#page=20)

Web queries included combinations of “agreement subtree,” “caterpillar,” “Pell,” “Delannoy,” “exact,” and the numerical threshold sequence, together with the named authors. Scoped searches also covered arXiv, OEIS, the trureturing GitHub repository, and Left to Solve pull-request pages. The OEIS search returned the numerical sequence within an unrelated array, without an agreement-subtree interpretation. [OEIS A173739](https://oeis.org/A173739)

A read-only search of the local `upstream/main` catalogue and statements found no caterpillar/agreement-subtree entry. Neither these checks nor the indexed GitHub searches constitute an exhaustive repository or pull-request-history audit.

**9. Independent numerical checks and limitations**

The numerical checks support the review; the general verdict rests on the arguments above.

I wrote `independent.py`, `exhaustive.cpp`, and `quartet_certificate.py` in the designated working folder before inspecting the supplied program sources. All completed checks exited successfully.

**Numerical — exhaustive unrooted trees.** The C++ checker enumerated all labelled unrooted binary trees for \(3\le n\le9\):

| \(n\) | Trees |
|---:|---:|
| 3 | 1 |
| 4 | 3 |
| 5 | 15 |
| 6 | 105 |
| 7 | 945 |
| 8 | 10,395 |
| 9 | 135,135 |
| **Total** | **146,599** |

Agreement was computed from quartet distances over all subsets. For each tree, at \(r=\max(3,\operatorname{mast}-1)\), the checker verified Lemma 5, the partition bounds, the cherry assertion, and disjointness of the pendant triples. No counterexample occurred.

**Numerical — rooted trees.** It separately enumerated all **146,598** rooted labelled binary trees with \(3\le n\le8\), computed increasing and decreasing chains from induced rooted triples, and found no violation of Theorem 3.

**Numerical — constructions.** The Python checker verified all 36 rooted constructions with \(0\le a,d\le5\), including \(D(5,5)=1683\), and the following unrooted constructions:

| \(r\) | Leaves | Maximum agreement size | \((|L|,|M|,|H|)\) |
|---:|---:|---:|---:|
| 2 | 5 | 3 | — |
| 3 | 12 | 4 | \((5,2,5)\) |
| 4 | 29 | 5 | \((12,5,12)\) |
| 5 | 70 | 6 | \((29,12,29)\) |
| 6 | 169 | 7 | \((70,29,70)\) |
| 7 | 408 | 8 | \((169,70,169)\) |
| 8 | 985 | 9 | \((408,169,408)\) |

For these partitions, the maximum agreement sizes in \(L,M,H\) were \(r,r-1,r\).

**Numerical — direct six-leaf obstruction.** A quartet-only checker tested all
\[
\binom{29}{6}=475020
\]
six-element subsets of the \(r=4\) construction. None agreed. The five-element set
\[
\{1,2,9,22,29\}
\]
did agree. Restricting to labels \(1,\ldots,22\), all \(\binom{22}{6}=74613\) six-element subsets still failed.

**Numerical — random cross-checks.** The Python checker tested **945** generated trees, 35 for each \(4\le n\le30\), with seed 616. It checked the partition at two admissible values of \(r\). Path-based agreement calculations were cross-checked against quartet enumeration for \(n\le11\), and branch-chain calculations against rooted triples for \(n\le9\).

The corresponding records are `independent.log`, `exhaustive.log`, and `quartet_certificate.log`. I inspected the supplied sources and logs afterward, but did not independently rerun their full 52,920-tree enumeration or their 5,973 eligible random cases.

Strict derive-before-reading independence was not fully preserved: I initially read the complete manuscript before finishing every rederivation. The computational implementations were independently written before reading the supplied programs. ANS-613 was consulted only after the present mathematical checks.

Local PDF downloading failed at DNS resolution, and web PDF rendering failed; the original thesis’s extracted text remained accessible and supplied the quotation. The environment also refused the requested `nice` priority changes, although the invoked checkers continued and completed. No Lean process was run.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about Draft 2 of [AMR-2026-062](../papers/common-subtrees-caterpillars-and-a-tree/paper.md); its line numbers and the checksum refer to that draft, which is not included. The numbering of the results is the one of the paper: Theorem 1, Corollary 2, Theorem 3, Lemmas 4 and 5, Proposition 6. Their statements and proofs are unchanged since then; the convention for the tree with two leaves was added as the report suggests. Section 5 of the paper (Theorem 7, Corollary 8, Theorem 9) is later, see [ANS-622](ANS-622-codex-onecat-v3.md). "ANS-613" is the [report on Draft 1](ANS-613-codex-onecat.md). **Passages that compare the values of this paper with Conjecture 7.2.11 in the thesis of Humphries are omitted:** one paragraph and one row of the table at the beginning, the text of part 7 after its heading, and a few words in the item on Humphries in part 8. The places are marked. We have not read the thesis, and we do not publish a judgement on another author's conjecture on the strength of a quotation in a review report. The paper does not use the comparison. The original report is kept unpublished; its SHA-256 is given below. The request number and the name of an internal folder were removed; apart from this and the omissions nothing was changed. The programs of the review and their logs are not included. SHA-256 of the original report: `5f91c125ac55b60d3f7225ec849eedfdd3ac717c935e68c40cfa34cfa72b020e`.
