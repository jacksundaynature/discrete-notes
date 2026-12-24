**Referee report — dependence on the number of trees**

Reviewed text: `paper.md`, Draft 2, SHA-256  
`578823bca82365fed6055c7e2821600a0bd2a2894a5423baa507350bf3221249`.

All manuscript line references below refer to this version. All logarithms are to base 2.

**Overall mathematical verdict: PROVED.** Theorems 1–2, Lemmas 4–6, Proposition 7, and Corollary 3(a–b) are correct. In particular, doubling the end leaves in Proposition 7(D) is valid, including its small base cases. The quartet citation supports Corollary 3(c).

The literature discussion needs updating: Humphries’s Chapter 7 is accessible and gives a stronger lower bound for the two-caterpillar special case. I did not find the manuscript’s general-\(k\) lower bound there. Comprehensive priority remains **GAP / not established**.

| Requested item | Manuscript lines | Verdict |
|---|---:|---|
| Theorem 1 and Lemmas 4–5 | 21, 41–51 | **PROVED** |
| Lemma 6: groups, cells, and selection of \(q\) blocks | 55–68 | **PROVED** |
| Proposition 7, including case (D) | 72–84 | **PROVED** |
| Recursion and Theorem 2 | 72–94 | **PROVED** |
| Corollary 3(a), including \(m=o(k)\) | 31, 96–104 | **PROVED** |
| Corollary 3(b), both directions uniformly | 33, 106 | **PROVED** |
| Corollary 3(c) and quartet citation | 35, 108 | **PROVED from accurately quoted literature** |
| Humphries overlap and historical coverage | 130, 138 | **GAP in the original coverage; named-source omission resolved below** |
| Supplied numerical claims | 115–122 | **NOT independently verified** |

**1. The caterpillar lower bound is proved.**

At lines 41–45, an unrooted labelled caterpillar on \(m\ge5\) leaves determines its order up to reversal and independent exchanges within its two end cherries. To see this directly, its internal vertices form a path. The ends of that path determine the two cherries, and traversing the path determines the intervening leaves.

Thus, after possibly reversing each restricted order, every order representing the common caterpillar has the same middle sequence
\[
z_3,z_4,\ldots,z_{m-2},
\]
with only the orders within \(\{z_1,z_2\}\) and \(\{z_{m-1},z_m\}\) undetermined.

Delete \(z_2\) and \(z_{m-1}\). The remaining \(m-2\) leaves occur in the order
\[
z_1,z_3,z_4,\ldots,z_{m-2},z_m
\]
in every oriented order. Before these orientations are chosen, the restricted orders are therefore equal or reverse. This proves Lemma 4. The two deleted leaves are chosen from the common labelled subtree; they need not be selected separately for each original tree.

Lemma 5, lines 47–49, is also correct. Here is the justification for its compressed final step. Suppose a set \(S\) has the stated property. Relative to \(\pi_k\), fix the direction \(\sigma_i\in\{1,-1\}\) of each \(\pi_i|S\). Every pair of distinct words in \(S\) must first differ at a position whose sign vector is
\[
(\sigma_1,\ldots,\sigma_{k-1}).
\]
Each sign vector indexes exactly one position. Consequently, all pairs first differ at that same position. Their letters there are pairwise distinct, giving \(|S|\le q\). Sets of size at most one cause no exception.

With \(q=m-3\), agreement on \(m\) leaves would yield \(m-2=q+1\) simultaneously monotone leaves, contradicting Lemma 5. Hence
\[
\boxed{M_k(m)>(m-3)^{2^{k-1}}}
\qquad(k\ge2,\ m\ge5).
\]
The strict inequality follows from having a counterexample on exactly the displayed number of leaves.

**2. Lemma 6 has the required group count and enough separated blocks.**

Write \(N=|X|\). All decompositions can be performed in the rooted restrictions to \(X\); this also makes their interval property explicit.

For line 62, consider the rooted tree formed by the heavy vertices. Let \(b\) be its number of terminal vertices. Their clades are disjoint and each has more than \(\tau\) leaves, so
\[
b\tau<N.
\]
If \(v\) is the number of heavy vertices with two heavy children, counting edges in this tree gives \(v=b-1\).

Remove these \(v\) branching vertices. The remaining components are descending chains, including terminal heavy vertices. A chain starts at the original root or immediately below a removed branching vertex, so there are at most
\[
1+2v=2b-1
\]
chains.

Every maximal non-heavy clade has a heavy parent with at most one heavy child. It therefore belongs to a chain. Dividing classes by chain and left/right orientation gives at most
\[
2(2b-1)=4b-2<\frac{4N}{\tau}=8kq
\]
nonempty groups. Representatives of left-child classes along one chain form an L-comb; representatives of right-child classes form an R-comb. This establishes the claim used in line 62 without relying on [1].

In Case 1, one group contains more than
\[
\frac{N}{32k^2q}
\]
tiny-class leaves. Since each tiny class contains fewer than \(8k\) leaves, this group contains more than
\[
\frac{N}{256k^3q}\ge M
\]
tiny classes. Representatives give (C), as stated at line 66.

In Case 2, the union bound over \(u\le k\) trees gives
\[
|W|\ge N-u\frac{N}{4k}\ge\frac34N.
\]
The cells partition \(W\) and are intervals. Their number is bounded linearly by the number of constituent classes: the first leaf of a cell is the first leaf of at least one constituent interval. Distinct cells have distinct first leaves, so the same class cannot account for two cell starts.

Each tree has at most \(N/(8k)\) non-tiny classes. Hence there are at most
\[
u\frac{N}{8k}\le\frac N8
\]
cells. Singleton cells contain at most \(N/8\) leaves, leaving at least \(5N/8\) leaves in cells of size at least two.

When a cell is selected, all cells sharing any of its containing classes are excluded. Their union lies in at most \(u\) classes, containing at most
\[
u\tau\le k\tau=\frac{N}{2q}
\]
leaves. After \(r<q\) selections, fewer than \(N/2\) leaves have been excluded. Since eligible cells originally contain at least \(5N/8\) leaves, another eligible cell remains.

The resulting \(q\) cells lie in different classes in every tree. Those classes are disjoint clades, so the cells are separated in every tree. This proves (D). There is no additional factor of \(q\) missing from the hypothesis.

**3. Proposition 7, especially the end-leaf expansion, is proved.**

The induction and rounding at lines 78–80 are valid. With
\[
q=\left\lceil2^{F(u,m-2)}\right\rceil,\qquad
M=\left\lceil2^{F(u-1,m)}\right\rceil,
\]
we have
\[
\log q\le F(u,m-2)+1,\qquad
\log M\le F(u-1,m)+1.
\]
Therefore
\[
\log(256k^3qM)
\le F(u,m-2)+F(u-1,m)+10+3\log k
=F(u,m).
\]
The hypothesis supplies enough leaves for Lemma 6.

Case (C), line 82, removes one tree from the induction because its restriction to \(Z\) is the same unrooted caterpillar as \(c|Z\).

For Case (D), line 84, the essential fact is the following. Suppose a representative \(z\) lies in a clade containing no other selected representative. Adding a second selected leaf \(z'\) inside that clade replaces the skeleton leaf \(z\) by a cherry \(\{z,z'\}\). Indeed, the rooted restriction within that clade to the two selected leaves is the unique rooted two-leaf tree, attached to the remaining restriction through one stem.

Every selected block has this property in every \(t_i\), because the blocks lie in disjoint clades. The two end blocks are distinct, so the expansions can be made simultaneously. Thus the common representative caterpillar acquires one cherry at each end.

The small cases are covered:

- For \(m=4\), the representative skeleton has two leaves. Expanding both ends produces the quartet consisting of the two selected pairs.
- For \(m=5\), the representative skeleton has three leaves. Expanding its first and last leaves produces the five-leaf caterpillar with the middle representative outside the two cherries.

For larger \(m\), the same operation preserves the intervening spine order.

Since the blocks are disjoint intervals, the first expanded pair occupies the first two positions in the order of the final leaf set, and the last pair occupies the last two. Their internal orders do not matter: exchanging the leaves of an end cherry preserves the unrooted caterpillar. Consequently \(c\) induces exactly the expanded tree as well.

The argument requires agreement of the representative skeletons as **unrooted** trees only. Their rooted forms need not agree. Proposition 7 is proved.

**4. The recursion and explicit upper bound are correct.**

Put \(D=10+3\log k\), \(G(u,m)=F(u,m)+D\), and
\[
s(m)=\lfloor m/2\rfloor-1.
\]
The recursion at lines 72–75 becomes
\[
G(u,m)=G(u-1,m)+G(u,m-2).
\]
Its boundary values are \(D+\log m\).

Using \(\log(m-2)\le\log m\) and Pascal’s identity gives
\[
G(u,m)\le(D+\log m)\binom{u+s(m)}u.
\]
More explicitly, the two induction terms are bounded by the common factor \(D+\log m\) times
\[
\binom{u+s-1}{u-1}+\binom{u+s-1}{u}
=\binom{u+s}{u}.
\]
The boundary cases \(u=0\) and \(m=2,3\) give equality. Thus
\[
F(k,m)\le(D+\log m)\binom{k+\lfloor m/2\rfloor-1}{k},
\]
with a further subtraction of \(D\) available but unnecessary.

The order alignment at line 94 is valid. Fix the first tree’s leaf order. Successively apply Erdős–Szekeres to the other orders, reflecting the newly considered tree when necessary. Restriction preserves all previous alignments, leaving
\[
N\ge n^{1/2^{k-1}}
\]
leaves in a common order.

Proposition 7 applies with \(u=k\), using an auxiliary caterpillar on that order. Hence agreement is guaranteed whenever
\[
\log n\ge2^{k-1}F(k,m).
\]
Taking
\[
n=\left\lceil2^{\,2^{k-1}F(k,m)}\right\rceil
\]
accounts for the additional one in
\[
\boxed{
\log M_k(m)\le
1+2^{k-1}(10+3\log k+\log m)
\binom{k+\lfloor m/2\rfloor-1}{k}.
}
\]
This proves Theorem 2 throughout its stated range.

**5. Corollary 3(a–b), including uniformity, is proved.**

Let
\[
L(k,m)=\log\log M_k(m),\qquad
A=10+3\log k+\log m,\qquad
s=\lfloor m/2\rfloor-1.
\]
Theorem 2 gives exactly the estimate used at line 99:
\[
L(k,m)\le k+\log A+\log\binom{k+s}{k}.
\tag{*}
\]
Theorem 1 gives
\[
L(k,m)>k-1+\log\log(m-3)\ge k-1.
\tag{**}
\]

For fixed \(m\), \(s\) is fixed and
\[
\log\binom{k+s}{k}\le s\log(k+s)=O_m(\log k).
\]
Together with \(\log A=O_m(\log\log k)\), this proves
\[
\boxed{L(k,m)=k+O_m(\log k).}
\]

If \(m/k\to0\), then \(s=o(k)\), and
\[
\log\binom{k+s}{s}
\le s\log\!\left(\frac{e(k+s)}s\right)=o(k).
\]
Also \(m\le k\) eventually, so \(\log A=O(\log\log k)=o(k)\). Applying (*) and (**) proves the stronger assertion in part (a).

For part (b), set \(x=m/k\) and \(t=\log(2+x)\). The upper bound follows from
\[
\log\binom{k+s}{k}
\le k\log\!\left(\frac{e(k+s)}k\right)
\le k(t+\log e).
\]
Furthermore,
\[
\log m\le\log k+t,\qquad
A\le10+4\log k+t.
\]
For \(k\ge2\), \(t\ge1\), this gives \(\log A\le3k+t\le4kt\). Consequently (*) yields, for example,
\[
L(k,m)\le8k\log(2+m/k).
\]

For the lower bound, the split at line 106 is correct.

If \(m<12k\), then \(t<\log14<4\), and (**), with \(k-1\ge k/2\), gives
\[
L(k,m)\ge\frac18kt.
\]

If \(m\ge12k\), put
\[
h=\left\lfloor\frac{m-1}{k}\right\rfloor-1.
\]
Then
\[
k(h+1)\le m-1<m,\qquad
h\ge m/k-3\ge\frac{3m}{4k}\ge2.
\]
The construction in [1, Proposition 3] therefore has no agreement set of \(m\) leaves.

Its leaf-count formulas, in [1, Section 3], give
\[
|V_{k-1}(h)|=
\begin{cases}
2^{h^p},&k=2p,\\
h^{h^p},&k=2p+1.
\end{cases}
\]
Since \(h\ge2\), both are at least \(2^{h^{\lfloor k/2\rfloor}}\). Thus
\[
L(k,m)\ge
\lfloor k/2\rfloor\log(3m/(4k)).
\]
Here \(\lfloor k/2\rfloor\ge k/3\). For \(x\ge12\),
\[
(3x/4)^2\ge2+x,
\]
so \(\log(3x/4)\ge\frac12\log(2+x)\). This gives
\[
L(k,m)\ge\frac16kt\ge\frac18kt.
\]

In particular, explicit absolute constants \(c=1/8\), \(C=8\) work:
\[
\boxed{
\frac18k\log(2+m/k)
\le\log\log M_k(m)
\le8k\log(2+m/k).
}
\]
These constants follow from the written inequalities; they are not numerical experiments.

**6. The quartet contrast and its citation are correct.**

The cited Theorem 1.2 states, for every \(k\ge2\),
\[
2^k+2\le h(k)\le2\cdot3^{k-1}+1.
\]
Its definition of \(h(k)\) is precisely \(M_k(4)\), and its attribution of the caterpillar lower bound to Snir and Yuster matches line 108. I checked the statement in the tagged source of [Jandhyala’s version 2](https://github.com/jvvk/mathematics/blob/common-quartets-v2/common-quartets/paper/common-quartets.tex).

These inequalities imply
\[
k\le\log M_k(4)\le k\log3,
\]
and therefore
\[
\log k\le\log\log M_k(4)
\le\log k+\log\log3.
\]
This proves Corollary 3(c) from the quoted literature. The contrast with every fixed \(m\ge5\) is consequently valid.

Reference [4] does state the stronger bound
\[
h(k)\le\lfloor3\beta^{k-1}\rfloor+1,\qquad
\beta=(1+\sqrt{13})/2.
\]
Thus the manuscript’s description of that reference is accurate. This verifies the citation, rather than constituting a full referee review of its proof. [Yorke and Valyu DeepResearch, Theorem 1.2](https://github.com/valyuAI/research/blob/main/maths/combinatorics/phylogenetics/common-quartet-number/paper.tex)

There is one minor citation qualification to restore at line 37. The quoted Currie et al. bound is stated for \(k\ge3\), \(m\ge6\), with its \(O(\log k)\) term taken as \(k\to\infty\). Its tower formula is transcribed correctly. Add those qualifications, as in the previous manuscript. This omission does not affect any proof here. [Currie et al., Theorem 2](https://arxiv.org/html/2607.12778v2)

**7. Humphries: definite overlap for two caterpillars; general-\(k\) priority remains open.**

I accessed the extracted text of Chapter 7, printed pages 75–86. Its notation is
\[
\tau_k(m)=M_k(m),
\]
while \(\kappa_k(m)\) restricts the input trees to caterpillars.

Corollary 7.2.10 gives \(\kappa_k(m)\le g^{k-1}(m)\), where \(g(x)=x^2-2x+2\). Section 7.3 treats two caterpillars through permutation avoidance. Lemma 7.3.3 records the equivalent-order patterns underlying the present Lemma 4. Theorem 7.3.5 proves
\[
\kappa_2(m)>m^2-2m-3,
\]
and Theorem 7.3.6 gives \(\kappa_2(5)=13\).

Thus the two-tree case overlaps substantially: its lower bound is stronger than the present \((m-3)^2\), since their difference is \(4m-12>0\). I did not find the displayed general-\(k\) lower bound in this chapter. Replace the unread-source caveat at line 130 with this specific comparison; it does not establish comprehensive novelty. [Humphries, Chapter 7](https://ir.canterbury.ac.nz/server/api/core/bitstreams/2bed26e5-f6ae-41af-a58c-37ffb04da516/content#page=1)

**Search scope and limitations.** Searches were performed on 24 December 2026 JST; the final clock reading was **20:14:02 JST**. They included combinations of caterpillars, common/agreement subtrees, Erdős–Szekeres, simultaneous monotonicity, and doubly exponential bounds; indexed OEIS searches; GitHub issue searches in `the-omega-institute/trureturing`; and pull-request searches in `lefttosolve2/open-math-agents`. Queries included “agreement subtree,” “phylogenetic,” and “caterpillar.” A related [trureturing registration](https://github.com/the-omega-institute/trureturing/issues/44873) concerns common partitions rather than the bounds proved here. These were bounded searches, not an exhaustive priority investigation. Direct OEIS access failed.

**8. Computation and review-method limitations.**

An independent standard-library checker was written in the designated working folder without reading the supplied programs. Its attempted execution stopped before any mathematical check. The log records
```text
nice: setpriority: Operation not permitted
```
and then, during address-space-limit setup,
```text
ValueError: current limit exceeds maximum limit
```
No execution without those controls was attempted. Consequently, **no independent numerical checks completed**, and the claims at lines 119–122 remain unverified in this report. No supplied program or Lean process was run, and no subagents were used.

The thesis comparison used accessible extracted PDF text; page screenshots failed. Also, the submitted manuscript was read before all rederivations were written out, so the stricter derive-before-reading protocol was not preserved throughout. The mathematical verdicts above are supported by the expanded arguments, but this was not a blind review.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about Draft 2 of [AMR-2026-053](../papers/common-subtrees-number-of-trees/paper.md); its line numbers refer to that draft. The statements and proofs are unchanged since then. “[1]” in the report is [AMR-2026-052](../papers/common-subtrees-of-several-trees/paper.md). After the report the status, a remark after Theorem 1, the range of the bound quoted from Currie et al., the reference in the heading of Lemma 4, item 1 of Section 5, the place of the output files in Section 6, Sections 7 and 8 and the references were changed; these changes were not reviewed. Version 2 added a Lean proof of Theorem 1, version 3 added to it that agreement by quartets is agreement as defined in the text, and version 4 states Theorem 1 there with this definition; this report does not cover them. Section 7 of the report is also the source of what version 2 of AMR-2026-052 says about the thesis of Humphries. The request number and the name of an internal folder were removed, and the word “frozen” was replaced by “submitted”; nothing else was changed. The program of the review is not included. SHA-256 of the original report: `9755f155334dd0d444f48a8571a04051662bec9ae2eb456b5c1748a959ac1932`.
