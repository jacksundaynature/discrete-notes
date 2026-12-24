# Referee report

**Reviewed version:** `paper.md`, Draft 2. All line references below refer to that version.

**Overall verdict: PROVED.** Theorems 1–3 follow from the arguments given. I found no substantive gap in the main proofs or the nested-comb constructions. In particular, the replacement count in Lemma 4, the chain and cell counts in Lemma 6, and the majority argument in Proposition 5 are correct.

The literature comparison requires correction: line 49 misquotes the coefficient in arXiv:2607.12778v2, and the repeated description “four-times iterated exponential” conflicts with that paper’s displayed tower definition and theorem. Priority remains **GAP / not established**, particularly because Humphries’s Chapter 7 could not be inspected.

## 1. Item-by-item verdicts

| Item | Lines | Verdict |
|---|---:|---|
| Plane-tree encoding and rooted triple types | 53–58 | **CORRECT** |
| Lemma 1: at most \(r+1\) chains | 62–64 | **PROVED / CORRECT** |
| Lemma 2: substitution bounds | 68–72 | **PROVED / CORRECT for \(r\ge1\)**; clarify the domain |
| Construction \(V_r(h)\), including leaf counts | 74–78 | **PROVED / CORRECT** |
| Proposition 3: every chain has at most \(h+1\) leaves | 80–82 | **PROVED / CORRECT** |
| Lemma 4, including replacement count and greedy transversal | 86–99 | **PROVED / CORRECT** |
| Proposition 5, including the same-side majority choice | 101–107 | **PROVED / CORRECT** |
| Lemma 6: dichotomy (C)/(D) | 111–122 | **PROVED / CORRECT** |
| Proposition 7: recursive assembly of rooted agreement sets | 124–128 | **PROVED / CORRECT** |
| Theorem 3: explicit inverse bound and uniform estimate | 35–47, 130 | **PROVED / CORRECT** |
| Theorem 1: exact orders with one caterpillar | 27–31, 134–136 | **PROVED / CORRECT** |
| Theorem 2 and the logarithmic exponent | 10–17, 33, 134–136 | **PROVED / CORRECT** |
| Quoted formula from 2607.12778v2 | 49 | **WRONG as a quotation**; correction below |
| Markin comparison | 7, 49, 140–141 | **CORRECT** |
| Claimed absence of earlier results of these orders | 160–162 | **GAP / priority not established** |
| Question about \(\mathrm{mast}_k=\Theta(G_{k-1})\) | 141 | An open question, **not proved here** |

## 2. Upper-bound construction

### Lemma 1: the \(r+1\)-chain decomposition is correct

At line 64, the important implication is that the sequence
\[
g_j=\mu(z_j,z_{j+1})
\]
has no interior peak relative to two indices on opposite sides.

Indeed, suppose \(a<b<e\) and \(g_b>g_a,g_e\). The least clade containing \(z_b,z_{b+1}\) excludes both \(z_a\) and \(z_{e+1}\). Consequently the induced quartet is
\[
z_bz_{b+1}\mid z_az_{e+1},
\]
whereas the prescribed caterpillar displays
\[
z_az_b\mid z_{b+1}z_{e+1}.
\]
This contradicts agreement.

Because the \(g_j\) are distinct, the absence of such a peak forces them to decrease and then increase: an ascent followed later by a descent would produce a forbidden peak. Thus each tree permits a single cut into an R-part and an L-part.

The displayed parts in line 64 overlap at \(z_{h+1}\), but this causes no gap. Assign that leaf to either part; the resulting disjoint consecutive parts retain their respective triple types. The \(r\) cuts then partition \(Z\) into at most \(r+1\) intervals. Every interval has a fixed triple type in each tree and hence is a chain.

**Verdict: CORRECT.**

### Lemma 2: substitution does not multiply chain lengths

The proof at line 72 correctly distinguishes the two possibilities.

If a chain meets multiple blocks and takes two leaves from one block, a leaf in any other block gives a triple whose type is the same in every coordinate. Therefore a mixed-signature chain meeting multiple blocks takes at most one leaf from each block and projects to a chain in the outer tuple.

For a pure L-chain, only the last occupied block can contribute multiple leaves. For a pure R-chain, only the first can. If \(q\) blocks are occupied and the exceptional block contributes \(s\) leaves, the total is \(q+s-1\), yielding
\[
F_\sigma(\mathbf t\otimes\mathbf t')
 \le F_\sigma(\mathbf t)+F_\sigma(\mathbf t')-1.
\]

**Domain clarification:** explicitly state \(r\ge1\). If empty tuples are included and the empty signature is considered pure, the pure-signature assertion is false: empty tuples on two leaves each have \(F_\varnothing=2\), while their product has \(F_\varnothing=4>2+2-1\). Every application in the manuscript has positive tuple length, so this does not affect any main result.

### Proposition 3 and the nested combs are correct

The first two coordinates of \(W_r\) are opposite combs. A pure chain therefore has at most two leaves in \(W_r\). Repeated application of Lemma 2 over \(h\) factors gives
\[
F_{\text{pure}}(V_r)\le h+1.
\]

A mixed chain in \(W_r\) restricts to a chain in \(V_{r-2}\). The induction bounds this by \(h+1\); for \(r=2\), its size is at most the \(h\) leaves of \(V_0\). Lemma 2 prevents growth under repeated substitution.

For \(r=1\), a rooted comb on \(s\) leaves requires \(s-1\) internal vertices on a root-to-leaf path. A balanced tree of height \(h\) therefore permits \(s\le h+1\).

The leaf-count recurrence gives exactly
\[
|V_{2p}(h)|=h^{h^p},
\qquad
|V_{2p-1}(h)|=2^{h^p}.
\]
Combining the chain bound with Lemma 1 gives the asserted agreement bound
\[
(r+1)(h+1).
\]

**Verdict: CORRECT.** The use of opposite combs is essential.

## 3. Lemma 4 and Proposition 5

### Lemma 4: the replacement count is correct

The potentially delicate sentence is line 95:

> “While both sets contain active indices, at most \(r-2\) replacements have been made…”

Each replacement deactivates exactly one index. While both \(A\) and \(B\) contain active indices, at least two indices remain active. Hence the number of replacements already performed is at most \(r-2\).

At every replacement about to be made,
\[
|J|
 \ge \frac{N}{(r+1)(2M)^{r-2}}
 >2M,
\]
because
\[
N>(r+1)(2M)^{r-1}.
\]
Thus the selected intersection satisfies
\[
|P\cap J|\ge\frac{|J|}{2M}>1.
\]
It cannot be the singleton endpoint piece. The selected piece consequently excludes both global endpoints. This exclusion persists under later restrictions.

A final replacement can eliminate the last active index on one side. Thus termination in Case 1 allows \(r-1\) replacements, exactly as line 97 states, and leaves
\[
|J|\ge N/\Lambda.
\]

The \(r=1\) case is correctly handled separately: one side is empty initially, so no replacement is needed.

### Lemma 4: the greedy transversal count is also correct

At line 99, one might initially expect to lose the sum of two piece sizes. That loss is unnecessary.

For the current selected leaf \(z\), the two pieces containing \(z\) are intervals. Their portions at or after \(z\) are nested: both begin at \(z\), and one ends later. Therefore the leaves discarded before the next selection lie inside the later-ending piece, whose intersection with \(J\) has size strictly less than
\[
|J|/(2M).
\]

This also bounds the final discarded segment when no next selection exists. If \(q\) leaves are selected, these segments partition \(J\), so
\[
|J|<q\,|J|/(2M),
\qquad q>2M.
\]
The stated weaker conclusion \(q\ge2M\) follows.

Selected leaves occupy distinct pieces in each of the two trees. Their triples consequently have types L and R, respectively.

**Verdict on Lemma 4: CORRECT.**

### Proposition 5: both induction branches work

For \(r\ge2\), the chosen integer \(M\) satisfies
\[
a_{r-2}(m)<\log M\le a_{r-2}(m)+1.
\]
It follows that
\[
\log\Lambda
 \le \log(r+1)+(r-1)(a_{r-2}(m)+2)
 =\frac{a_r(m)}{2m}.
\]
For \(r=1\), \(\Lambda=2\) and \(a_1(m)=2m\). Thus the size estimates at line 103 are valid in both cases.

If (B) occurs, the two identified trees and the designated caterpillar agree on every subset of \(Z\). Applying induction to the caterpillar and the remaining \(r-2\) trees is therefore legitimate.

Otherwise, \(2m\) distinct leaves are selected. At least \(m\) were selected as first leaves, or at least \(m\) as last leaves.

For first-leaf selections, the selected leaves increase in label order. All later selected leaves lie in \(X_j\), while \(x_j\) lies outside the clade spanning \(X_j\), in every tree. Every increasing triple consequently has type L.

For last-leaf selections, the chronological sequence decreases. In increasing label order, every triple has type R.

Both rooted combs become the prescribed ordered caterpillar after forgetting the root. No agreement between the discarded first-side and last-side selections is required.

**Verdict: CORRECT.**

## 4. Lemma 6

### Heavy vertices and chains

Write \(N=|X|\). Since \(N\ge4k\), individual leaves are non-heavy, and maximal non-heavy clades partition \(X\).

Let \(b\) be the number of heavy vertices with no heavy child. Their clades are disjoint and each has more than \(N/(4k)\) leaves. Hence
\[
b<4k.
\]

The tree formed by heavy vertices has \(b\) terminal vertices and \(b-1\) branching vertices. Removing branching vertices leaves at most
\[
1+2(b-1)=2b-1<8k
\]
nonbranching chains.

Every maximal non-heavy clade has a heavy parent. That parent cannot have two heavy children, so it belongs to one of these chains. Grouping its non-heavy children by chain and left/right orientation therefore gives fewer than \(16k\) groups.

Representatives from left-child classes along a chain have all triples of type L. Representatives from right-child classes have all triples of type R, when sorted by leaf order.

**The counting and orientation claims at line 118 are correct.**

### Case 1: tiny classes give (C)

If tiny classes in one tree contain more than \(N/(4k)\) leaves, one group contains more than
\[
\frac{N}{4k\cdot16k}
 =\frac{N}{64k^2}
 =\theta M
\]
such leaves.

Every tiny class contains fewer than \(\theta\) leaves. Thus this group contains more than \(M\) tiny classes. One representative from each gives the required monochromatic comb.

**CORRECT.**

### Case 2: the cell count is linear

The union bound gives
\[
|W|\ge N-k\frac{N}{4k}=\frac{3N}{4}.
\]

Each non-tiny class has at least \(\theta\) leaves, so each tree has at most \(64k^2M\) non-tiny classes.

The crucial count at line 122 is valid because all classes are intervals in a common order. Every nonempty intersection has its first leaf at the beginning of one constituent interval. Distinct cells are disjoint and have distinct first leaves. Hence the number of cells is at most
\[
k(64k^2M)=64k^3M,
\]
rather than the product of the numbers of classes.

Cells of size less than \(N/(256k^3M)\) contain together fewer than \(N/4\) leaves. Big cells consequently contain more than \(N/2\) leaves.

For a chosen big cell \(Y_1\), the union of its \(k\) containing classes has at most \(N/4\) leaves. Some other big cell \(Y_2\) therefore lies outside that union at least at one leaf. It cannot share a containing class with \(Y_1\) in any tree: sharing one would place the entire cell inside the union. Its containing classes are thus disjoint from the corresponding classes of \(Y_1\).

**Verdict on Lemma 6: CORRECT.** The common leaf order is indispensable to this proof.

## 5. Proposition 7 and Theorem 3

If (C) occurs on any restriction, Proposition 5 supplies the required unrooted agreement subtree.

Otherwise, (D) can be applied recursively. The two recursively obtained rooted agreement trees can be joined at a new root: in each original tree their leaf sets lie in disjoint clades, so their least common ancestor separates the two sets into different child branches. The induced rooted tree on their union is exactly the join of the two induced rooted trees.

Thus the induction at line 128 is valid.

With
\[
Q=256k^3M,
\]
the rounding estimate gives
\[
\log Q\le a_{k-1}(m)+9+3\log k.
\]
This proves Proposition 7.

For Theorem 3, root each unrooted tree by subdividing an edge; this is the precise interpretation to use for “root them anywhere” at line 130. Successive Erdős–Szekeres restrictions and reflections leave
\[
N\ge n^{1/2^{k-1}}
\]
leaves with a common order. Proposition 7 then applies whenever
\[
\log n\ge
R:=2^{k-1}\lceil\log m\rceil
 \bigl(a_{k-1}(m)+9+3\log k\bigr).
\]
Choosing \(n=\lceil2^R\rceil\) gives
\[
\log M_k(m)\le R+1,
\]
as stated.

The uniform estimate also follows. For example, putting \(b_r=a_r(m)+2\), the recurrence implies
\[
b_r\le4rm\,b_{r-2}\qquad(r\ge2,\ m\ge2).
\]
Together with \(b_0,b_1\le3m\), this gives
\[
b_r\le3m(4rm)^{\lfloor r/2\rfloor}\qquad(r\ge1).
\]
Consequently
\[
\log(R+1)=O(k\log(km))
\]
with an absolute implied constant.

**Verdict: Theorem 3 is PROVED, including uniformity in \(k,m\).**

## 6. Theorems 1 and 2

For fixed \(p\), the recurrence gives
\[
a_{2p-1}(m)=O_p(m^p),
\qquad
a_{2p}(m)=O_p(m^p\log m).
\]
Proposition 5 and the common-order restriction therefore establish the lower bounds for \(G_r\).

The construction establishes the corresponding upper bounds. Restricting a constructed instance to any smaller prescribed number of leaves preserves the caterpillar condition and cannot increase its largest agreement set. Choosing the least \(h\) with \(|V_r(h)|\ge n\) consequently gives the claimed bounds for every sufficiently large \(n\).

Thus
\[
G_{2p-1}(n)=\Theta_p((\log n)^{1/p}),
\]
and
\[
G_{2p}(n)
 =\Theta_p\!\left(
   \left(\frac{\log n}{\log\log n}\right)^{1/p}
 \right).
\]

For unrestricted \(k\)-tuples, Theorem 3 gives
\[
\log M_{2p}(m)=O_p(m^p\log m),
\]
and
\[
\log M_{2p+1}(m)=O_p(m^p(\log m)^2).
\]
Inverting these estimates yields the stated lower bounds. The upper bounds follow from
\[
\mathrm{mast}_k(n)\le G_{k-1}(n).
\]

Therefore both displayed inequalities in the abstract are **PROVED**, and
\[
\boxed{\mathrm{mast}_k(n)
 =(\log n)^{1/\lfloor k/2\rfloor+o(1)}}
\]
holds for every fixed \(k\ge2\).

In particular, the construction proves
\[
\mathrm{mast}_3(n)
 =O\!\left(\frac{\log n}{\log\log n}\right)
 =o(\log n).
\]

## 7. Literature comparison and priority

### arXiv:2607.12778v2: correct the quotation

Line 49 quotes
\[
\operatorname{tw}_3(2k(k-1)m+O(\log k)).
\]
The source’s Theorem 2, equation (2.4), instead states, for \(m\ge6,\ k\ge3\),
\[
M_k(m)\le R^4_{2^{k-1}}(m)
 \le\operatorname{tw}_3\!\left(
       2^k(k-1)m+O(\log k)
     \right).
\]
Thus **\(2k\) must be replaced by \(2^k\)**, and the parameter range should be supplied. [Currie et al., Theorem 2](https://arxiv.org/html/2607.12778v2#S2)

That source defines \(\operatorname{tw}_0(x)=x\), so \(\operatorname{tw}_3(x)=2^{2^{2^x}}\) has three exponentiations. Its abstract nevertheless says “four-times iterated exponential.” The manuscript should quote the formula and explicitly identify this inconsistency, rather than repeat the prose description unqualified.

Also retain the source’s introductory consequence of Markin:
\[
M_k(m)\le M_2(M_{k-1}(m)).
\]
For fixed \(k=3\), this already gives a double-exponential upper bound. Hence lines 7 and 160 should not suggest that the Ramsey bound was the strongest previously available bound for every fixed \(k\ge3\). [Currie et al., §1](https://arxiv.org/html/2607.12778v2#S1)

These corrections do not affect the new proofs.

### Markin and the one-caterpillar case

The attribution
\[
\mathrm{mast}_2(n)=\Theta(\log n),
\qquad
M_2(m)=2^{\Theta(m)}
\]
is correct. The manuscript also correctly acknowledges that its general lower-bound argument loses a \(\log\log n\) factor when \(k=2\). [Markin, Theorem 2](https://arxiv.org/pdf/1812.06951)

The \(G_1(n)=\Theta(\log n)\) case should be identified explicitly as previously known. Martin and Thatte already established the logarithmic lower bound when one tree is a caterpillar; the matching upper bound comes from a balanced tree against a caterpillar. [Martin and Thatte](https://arxiv.org/abs/1201.5168)

### Humphries: unresolved priority check

**GAP — Chapter 7 was not inspected.**

The repository record identifies the 2008 thesis and describes Ramsey-theoretic results on common subtrees, but this does not establish its precise quantitative bounds. The PDF could not be opened through the browsing tool, and a direct download returned HTTP 403. I stopped that retrieval line. [Humphries, repository record](https://ir.canterbury.ac.nz/items/0fa0bc38-376c-48fb-a454-7fe089562dd8)

Accordingly, I cannot certify that its Chapter 7 lacks these orders, or independently confirm the manuscript’s second-hand description “bounds of tower type.”

### Search scope

Literature searches were conducted on **24 December 2026 JST**, with the final time check at **18:45:22 JST**. They included:

- The primary arXiv records and accessible texts for 2607.12778, 1812.06951, and 1201.5168.
- Searches combining maximum agreement subtrees with “several,” “multiple,” logarithmic bounds, three trees, caterpillars, and nested combs.
- Humphries’s thesis title, Chapter 7, and related theorem/conjecture references.
- Indexed searches restricted to OEIS, `the-omega-institute/trureturing`, and Left to Solve pull requests.

These searches did not identify an independent earlier result with the full fixed-\(k\) orders claimed here. They were not exhaustive repository or citation searches. **This is a search result, not a proof of novelty.**

## 8. Independent numerical checks

**Numerical only.** I wrote `verify.py` in the designated working folder, using nested binary trees, clades, induced restrictions, and unrooted splits. It imports none of the supplied verification code.

The completed checks were:

| Check | Range | Result |
|---|---|---|
| Lemma 1 | All 624 ordered rooted binary trees with \(3\le n\le8\); all compatible tuples of lengths \(1,2,3\), totaling 949 tuples | No violation |
| Exact largest chain sizes in \(V_r(h)\) | Instances listed below | All at most \(h+1\) |
| Lemma 4 procedure | 240 instances, \(1\le r\le4,\ 1\le M\le3\), with \(N\in[\Lambda+2,\Lambda+35]\) | All returned valid (A) witnesses |
| Lemma 4 directed test | Opposite combs, \(r=2,M=2,N=32\) | Returned valid (B) witness |
| Lemma 6 procedure | 180 instances, \(2\le k\le4,\ 2\le M\le7,\ 64\le N\le104\) | All returned valid (D) witnesses |
| Lemma 6 directed test | Opposite combs, \(k=2,M=2,N=513\) | Returned valid (C) witness |

The exact maximum chain sizes were:

| \(r\) | \(h\) | Leaves | Maximum chain size |
|---:|---:|---:|---:|
| 1 | 2 | 4 | 3 |
| 1 | 3 | 8 | 4 |
| 1 | 4 | 16 | 5 |
| 2 | 2 | 4 | 3 |
| 2 | 3 | 27 | 4 |
| 3 | 2 | 16 | 3 |
| 4 | 2 | 16 | 3 |

The main batch completed with exit code 0; its results are in `verification.json`. An initial supplemental (C) check was interrupted because it unnecessarily enumerated triples of all surplus representatives. After restricting verification to a sufficient witness, that directed check completed successfully.

The requested process-priority adjustment was refused by the environment; the initial verifier command nevertheless executed and completed. No permission escalation was attempted.

I inspected the supplied output files but did **not** independently reproduce every numerical claim in lines 148–152. None is needed for the proof verdict.

## 9. Required manuscript changes

1. Correct line 49 to \(2^k(k-1)m\), with \(m\ge6,\ k\ge3\).
2. Replace unqualified “four-times iterated exponential” descriptions with the explicit tower formula and explain the source’s inconsistent wording.
3. Include the previously available pairwise-iteration bound when comparing fixed small \(k\).
4. Credit the known \(G_1(n)=\Theta(\log n)\) case explicitly.
5. State \(r\ge1\) in Lemma 2.
6. Specify rooting by subdivision of an edge at line 130.
7. Keep priority qualified until Humphries’s Chapter 7 has been checked.

**Theorem status after these corrections: Theorems 1, 2, and 3 are PROVED. Priority status: unresolved.**

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about Draft 2 of [AMR-2026-052](../papers/common-subtrees-of-several-trees/paper.md); its line numbers refer to that draft. **The numbers 6 and 7 and the statements of Theorems 2 and 3 have changed since then.** Lemma 6 and Proposition 7 of the report are not in the published paper; its Section 5, with Propositions 6 and 7, has a different proof of a stronger result, and this report does not cover it. It does not cover Section 7 of the published paper either. Both are covered by [ANS-575](ANS-575-codex-mast-k-v5.md). The question that the report calls "not proved here" is Theorem 2 of the published paper. Sections 2 to 4 are the same as in Draft 2, apart from the condition $r\ge1$ in Lemma 2 and one sentence in the proof of Lemma 1, both added after the report. The changes listed in part 9 of the report were made. Version 3 of the paper added a Lean proof of Lemmas 1, 2 and 4, Propositions 3 and 5 and Theorem 1, and a sentence on it after each of these results; this report does not cover it. The request number and the name of an internal folder were removed; nothing else was changed. The program `verify.py` of the review is not included. SHA-256 of the original report: `98ea9ea7372868a956975b1ea992617857c1fe200997eb3958e70e7149c32188`.
