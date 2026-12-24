**ANS-635 — Confirmation review of Theorem 10**

**Overall verdict: CORRECT on all four requested items.** The rewritten lower-bound proof closes the gap identified in ANS-633. No mathematical correction is required.

This review is not blind. Unless otherwise stated, line references refer to `paper.md`.

| Requested item | Verdict | Lines |
|---|---|---|
| 1. Rewritten lower bound, including both chain directions | **CORRECT** | 226, 249–256 |
| 2. Reduction using \(r'=\min(r,a'+d')\) | **CORRECT** | 220–224 |
| 3. Remark 4 and Remark 3 | **CORRECT** | 258–266 |
| 4. Account of the false step, repair, and review status | **CORRECT** | 5, 206 |

**1. Rewritten lower bound — CORRECT; proved**

Put \(L=r-a\). When \(r<a+d\), there are at least two blocks \(X_L,\ldots,X_d\), and a root position
\[
L\le l\le d-1
\]
exists. The construction at line 249 has the required leaf count. Its underlying unrooted tree is induced by the Section 3 construction, so its agreement sets have at most \(r+1\) leaves.

The chain argument at lines 251–256 now covers all possibilities.

For a chain ending at \(w\in X_j\), its leaves within \(X_j\) contribute at most \(r-j\) increasing steps or \(j\) decreasing steps. Each component branching off the root-to-\(w\) path contributes at most one chain leaf: two leaves in the same component would violate the required rooted-triple separation.

The resulting bounds are:

| Chain | Terminal block | Outside contribution | Total steps |
|---|---|---|---|
| Increasing | \(j\ge l+1\) | At most \(j-l\) leaves | \((r-j)+(j-l)=r-l\le a\) |
| Increasing | \(j\le l\), spanning blocks | At most one leaf; necessarily \(j>L\) | \((r-j)+1\le a\) |
| Decreasing | \(j\le l\) | At most \(l-j+1\) leaves | \(j+(l-j+1)=l+1\le d\) |
| Decreasing | \(j\ge l+1\), spanning blocks | At most one leaf; necessarily \(j<d\) | \(j+1\le d\) |

In the second row, all eligible outside leaves lie in smaller-index blocks sharing the continuation beyond the attachment of \(X_j\). In the fourth row, the symmetric statement holds for larger-index blocks. These are precisely the cases omitted by the false step in the earlier proof.

Chains contained in one block satisfy the bounds immediately. When \(r=a+d\), the single block \(R(a,d)\) works by Section 2 and inequality (5). The zero-parameter cases and \(a=d=r=1\) are correctly handled at line 226.

Thus the lower construction attains the stated sum, and the repaired proof of Theorem 10 is complete.

**2. Reduction outside the stated range — CORRECT; proved**

Every increasing or decreasing chain is an unrooted agreement set. Consequently, any feasible tree satisfies
\[
a(R),d(R)\le r.
\]
Replacing \(a,d\) by
\[
a'=\min(a,r),\qquad d'=\min(d,r)
\]
therefore preserves the feasible class.

Inequality (5),
\[
|S|\le a(R)+d(R)+1,
\]
also holds. For an agreement set with at least four leaves, the least common ancestor of its smallest and largest leaves gives the two endpoint chains described in Section 3. Extending those chains as specified there bounds their sizes by \(d(R)\) and \(a(R)\); there is at most one additional selected leaf. Smaller agreement sets satisfy the inequality because a tree with at least two leaves has \(a(R),d(R)\ge1\). A singleton is immediate.

Hence, if \(r>a'+d'\), the agreement-size condition follows from the two chain bounds. This proves
\[
F(r;a,d)=F(r';a',d'),\qquad r'=\min(r,a'+d').
\]
Moreover,
\[
\max(a',d')\le r'\le a'+d',
\]
so Theorem 10 applies.

The formulation includes all boundary cases: \(r=0\), \(a=0\), or \(d=0\) gives one leaf; \(r=1\) with \(a,d\ge1\) gives two leaves.

**3. Remarks — CORRECT**

**Remark 3, line 258 — proved.** Given only \(a(R)\le a\) and \(d(R)\le d\), inequality (5) supplies the agreement bound for \(r=a+d\). Applying the gluing upper bound leaves exactly the summand
\[
D((a+d)-d,d)=D(a,d).
\]
This gives Theorem 3’s upper bound from Theorem 1.

There is no circular dependence on Theorem 3’s upper bound: the gluing uses the explicit blocks, their leaf counts and chain bounds, together with Theorem 1.

**Remark 4, lines 260–266 — correct.** The displayed ten-leaf tree has
\[
a(R)=d(R)=2,\qquad \max |S|=4,
\]
as independently verified numerically below.

The nonpartition argument is a complete hand proof. Suppose the proposed classes exist, so
\[
d(Y_1)\le1,\qquad a(Y_2)\le1.
\]
Write \(A=\{1,\ldots,5\}\) and \(B=\{6,\ldots,10\}\).

If \(z\in Y_1\cap B\), then any two \(u<v\) in \(A\cap Y_1\) would form the decreasing chain \(z>v>u\). Thus \(Y_2\) contains at least four elements of \(A\). Among them are some \(p\in\{1,2\}\) and two \(q<t\) from \(\{3,4,5\}\). In the displayed tree, \(p<q<t\) is an increasing chain, contradicting \(a(Y_2)\le1\).

Otherwise \(Y_1\cap B=\varnothing\), so \(6,9,10\in Y_2\). These form an increasing chain, again a contradiction.

The attribution at line 266 correctly identifies ANS-633 as the source of this argument.

**4. Review history — CORRECT**

The status paragraph at line 5 and the review account at line 206 accurately distinguish:

- the false intermediate step in the original lower-bound proof;
- the counterexample and complete repair supplied in ANS-633;
- the incorporation of that repair into Section 10;
- the absence of a further review of the rewritten text before this confirmation round.

They do not present ANS-633 as having reviewed the subsequently rewritten manuscript. The corresponding statements in `README.md`, lines 15 and 22, are consistent.

This confirmation now covers the repaired Section 10. It does not review the Lean development.

**Independent numerical checks**

I wrote and ran `independent_confirm.py` in the designated working folder. It imports none of the manuscript programs. It checks chains through rooted triples and agreement sets through quartets, and compares those results with separate path-based algorithms.

The completed run returned exit code 0 and `ALL CHECKS PASSED`:

| Check | Completed range and result |
|---|---|
| Independent profile comparison | All 11,465 rooted labelled binary trees with 1–7 leaves; both algorithms agree |
| Formula and reduction | All 125 triples \(0\le r,a,d\le4\); enumerated maxima equal the formula capped at seven leaves |
| Multiple-block lower constructions | All 209 parameter/root choices with \(2\le r\le7\); leaf counts and both chain bounds pass |
| Agreement bounds for those constructions | All 69 choices with \(2\le r\le5\); pass |
| Remark 4 example | Profile \((a,d,\max|S|)=(2,2,4)\); all 1,024 assignments fail even the necessary conditions \(d(Y_1)\le1,\ a(Y_2)\le1\) |
| Earlier false-step counterexample | \(1<2<4\) is an increasing chain in \(((1,((2,4),3)),5)\) |

The numerical results are supplementary; the general conclusions above follow from the written arguments. I did not repeat the manuscript’s complete gluing searches or the 280-tree partition census. No new literature or priority claim is made.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a form of version 3 of [AMR-2026-062](../papers/common-subtrees-caterpillars-and-a-tree/paper.md) before publication, which is not included; the line numbers refer to it. Section 10 of that form is Section 11 of the published version. After the report only the statements about the reviews, the numbers of the sections and versions and the list of changes were changed, and the Lean proof of Theorem 10 with the notes on it was added; the report does not cover this proof. The program of the review is not included. The number in the title was replaced, and the name of an internal folder was removed; nothing else was changed. SHA-256 of the original report: `f3ee1983d1d3379bd30027a8e2e9fa11760d63f813bde59295232589f640d5d6`.
