# Referee report

Reviewed manuscript: `paper.md`, Draft 1, SHA-256  
`efc428d5dea8eafc783c9276bd08db8a6098e1e1fa2d98d033a0fd6ba6640171`.

All manuscript line references below refer to this version. All logarithms are base 2.

**Overall mathematical verdict: PROVED.** Theorems 1–3, Lemmas 5–6, Propositions 7–8, and Corollary 4 are correct. No mathematical repair is needed. In particular, Lemma 6 works for \(t=3\), and the identification of the two largest label values in Theorem 2 is valid.

**Literature verdict: GAP in the manuscript’s coverage, repairable.** Humphries gives an additional upper bound omitted from Section 7, but the inspected thesis does not give the general equality established here. No priority claim is made.

| Requested item | Manuscript lines | Verdict |
|---|---:|---|
| Theorem 1 and configuration equivalence | 21, 37–77, 81–93 | **PROVED** |
| Lemma 6, especially (iii), (iv), and \(t=3\) | 51–69 | **PROVED** |
| Proposition 7: Greene’s theorem and counting | 71–77 | **PROVED** |
| Proposition 8: grid construction and case analysis | 81–93 | **PROVED** |
| Theorem 2 and uniform logarithmic estimate | 97–111, 119 | **PROVED** |
| Theorem 3 and numerical examples | 113–119, 31 | **PROVED** |
| Humphries comparison | 139 | **GAP in coverage; corrections below** |

**1. Configuration equivalence — PROVED.**

Lemma 5, lines 41–43, is correct. For \(m\ge5\), the internal path of an unrooted binary caterpillar determines its leaf order up to reversal and independent exchanges within its two end cherries. For \(m=4\), the quartet split determines the two end pairs.

Consequently, agreement of the restricted trees is equivalent to agreement of their ordered groups, allowing reversal separately in each order. Orienting these groups by \(\pi_k\) gives precisely one type \(\varepsilon\) and the configuration defined at line 39.

This also justifies using configurations throughout the remaining proofs.

**2. Lemma 6 — PROVED, including \(t=3\).**

Parts (i) and (ii), lines 55–59, are correct.

For (i), a second predecessor of \(g_j\) supplies the additional left-end leaf needed to turn the \(t\)-point chain into a \((t+1)\)-configuration. That predecessor cannot coincide with a later member of the chain.

For (ii), cross-comparability between the first two points of different chains contradicts (i). Their placement in two coordinates then forces the two-point sets
\[
B_j=\{e_j,g_j\}
\]
to occur as separated blocks in decreasing order.

Here is an expanded verification of the delicate remaining steps.

*Part (iii), lines 61–67.* Suppose no \(e_j<b_2\). Both \(b_1\) and \(b_2\) are then incomparable, in the increasing order, with every point of every \(B_j\):

- \(b_h<g_j\), and hence \(b_h<e_j\), are excluded by (i).
- \(e_j<b_h\) contradicts the supposition, directly for \(h=2\) and by transitivity for \(h=1\).
- \(g_j<b_h\) implies \(e_j<b_h\).

A point incomparable with both members of an increasing pair must lie northwest of both or southeast of both. Thus \(b_1\) occupies a gap in the decreasing sequence of blocks \(B_1,\ldots,B_{t-2}\).

If this gap is internal, use both points of the first and last blocks, one point of each intermediate block, and \(b_1\). These form a decreasing configuration with
\[
2+2+(t-4)+1=t+1
\]
points.

If the gap is external, assume \(b_1\) lies northwest of all blocks. Since \(b_1<b_2\), and \(b_2\) is incomparable with every block point, \(b_2\) also lies northwest of all blocks. Now use
\[
\{b_1,b_2\},\ e_1,\ldots,e_{t-3},\
\{e_{t-2},g_{t-2}\}.
\]
This again has \(t+1\) points.

For \(t=3\), there is only one block, so the internal-gap case does not arise. The external construction is simply
\[
\{b_1,b_2\},\{e_1,g_1\},
\]
a valid four-point decreasing configuration. There is no exceptional failure.

*Part (iv), line 69.* Applying (iii) after a half-turn supplies
\[
e=c^i_1<b_2,\qquad b_{t-2}<v=c^\ell_t.
\]
For \(t\ge4\), transitivity gives every required comparison in
\[
\{e,b_1\},\ b_2,\ldots,b_{t-2},\
\{b_{t-1},v\}.
\]

For \(t=3\), there is only one long chain, so \(e<v\). Together with
\[
e<b_2,\qquad b_1<b_2,\qquad b_1<v,
\]
this proves that
\[
\{e,b_1\},\{b_2,v\}
\]
is a four-point increasing configuration.

Thus Lemma 6 is proved in its entire stated range. An explicit sentence excluding an internal gap when \(t=3\) would improve readability, but is not a missing argument.

**3. Proposition 7 and the upper bound in Theorem 1 — PROVED.**

The application of Greene’s theorem at lines 73–75 is valid: the first \(j\) row lengths give the maximum cardinality of a union of \(j\) increasing subsequences; columns give the decreasing version. This is the standard statement, also recorded in [Stanley, Theorem 1.2](https://math.mit.edu/~rstan/papers/perms.pdf#page=3).

Pad the shape with zero parts to \(t\) rows and columns. If
\[
\lambda_1+\cdots+\lambda_{t-1}\ge t(t-1)-1,
\]
Greene supplies \(t-1\) disjoint increasing chains with at least that many points. Each has at most \(t\) points. Their total deficit from \(t(t-1)\) is therefore at most one, so, after deleting one point if necessary, their lengths are
\[
\underbrace{t,\ldots,t}_{t-2\text{ times}},\ t-1.
\]
Lemma 6 excludes this. Hence
\[
\lambda_1+\cdots+\lambda_{t-1}\le t(t-1)-2.
\]

The same argument for columns shows that at most \(t-2\) columns have height \(t\). Since \(\lambda_t\) counts such columns,
\[
\lambda_t\le t-2.
\]
Therefore
\[
n\le t(t-1)-2+t-2=t^2-4.
\]

Taking \(t=m-1\), agreement is forced on \(t^2-3\) leaves:
\[
\kappa_2(m)\le(m-1)^2-3=m^2-2m-2.
\]

**4. Proposition 8 and the lower bound in Theorem 1 — PROVED.**

The pair classification at line 83 is correct. Strict inequalities between \(|\Delta a|\) and \(|\Delta b|\) determine the type. Equality is governed by the stated tie exchanges. In particular:

- increasing comparisons strictly increase \(a\);
- decreasing comparisons strictly increase \(b\).

The exchanges are unambiguous for \(t=3\): no relevant tied line contains all three row indices.

For an increasing \((t+1)\)-configuration, the \(t-1\) groups use strictly separated sets of \(a\)-values. Both end groups cannot each use two distinct values, because that would require at least \(t+1\) values. The reflection used at line 87 permits assuming the first group has a constant \(a=\alpha\).

If \(\alpha=1\) and the next group contains a point in row 2, increasing comparison across these two rows forces equality of the \(b\)-coordinates. It cannot hold for both distinct points of the first group.

Otherwise, the remaining \(t-2\) groups must occupy the \(t-2\) rows \(3,\ldots,t\), one row per group. The final group consequently contains two points in row \(t\). For \(t=3\), that row contains only one available point. For \(t\ge4\), the preceding singleton lies in row \(t-1\), and the same equality-of-\(b\) obstruction applies. This verifies line 89.

The decreasing case at line 91 is also exhaustive. If the first doubled group has \(b=1\), its two \(a\)-coordinates lie in \(\{2,\ldots,t-1\}\). For a point \((c,2)\) to be decreasing-comparable with either endpoint:

- an interior \(c\) forces \(a=c\);
- \(c=1\) forces \(a=2\);
- \(c=t\) forces \(a=t-1\).

Thus it cannot be comparable in the required way with two distinct endpoints. The remaining cases reduce to the opposite boundary by the stated reflection.

The construction therefore has \(t^2-4\) points and no \((t+1)\)-configuration. Combining both directions proves
\[
\boxed{\kappa_2(m)=m^2-2m-2\qquad(m\ge4).}
\]

**5. Theorem 2 and the uniform logarithmic estimate — PROVED.**

The three properties of \(A_\varepsilon\) at lines 103–107 are correct.

In particular, if \(A_\varepsilon(x)=m-2\) and \(x\) has two successors, append those successors as the right-end pair to a witnessing left-doubled chain. This produces exactly \(m\) points. The argument works for \(m=5\), where \(m-2=3\).

After merging \(m-2\) with \(m-1\), the possible labels are
\[
1,\quad 3,\ldots,m-3,\quad \{m-2,m-1\},
\]
exactly \(m-3\) possibilities, with the middle range empty when \(m=5\).

Let \(C\) be a label class of size \(s\), and put \(K=2^{k-1}\). For each type:

- A label of 1 gives at most one predecessor per point; a minimal point has none. Hence there are at most \(s-1\) pairs.
- The merged label allows only comparisons from value \(m-2\) to value \(m-1\). Property 3 gives at most one successor for each lower endpoint; a maximal point has none. Again there are at most \(s-1\) pairs.
- Any other label permits no comparable pair within the class.

Every unordered pair has exactly one type. Thus
\[
\binom{s}{2}\le K(s-1).
\]
For \(s>1\), division gives \(s\le2K=2^k\); \(s=1\) satisfies this directly.

There are at most \((m-3)^K\) classes, proving
\[
\boxed{\kappa_k(m)\le2^k(m-3)^K+1.}
\]

Writing \(q=m-3\ge2\), Theorem 3 gives \(\kappa_k(m)>q^K\). Therefore
\[
K\log q<\log\kappa_k(m)
\le K\log q+k+1.
\]
The error bound is independent of \(m\), establishing the requested uniform statement
\[
\boxed{\log\kappa_k(m)=2^{k-1}\log(m-3)+O(k).}
\]

**6. Theorem 3, Corollary 4(b), and the examples — PROVED.**

The missing-type insertion at lines 113–115 is valid.

If a proposed configuration has type \(\delta\ne\varepsilon\), any points from different groups must lie in the same block. Because there are at least two groups, this forces the entire configuration into one block, contradicting the induction hypothesis.

For type \(\varepsilon\), all block indices used by one group precede those used by the next. The largest index in the first doubled group is at least 2: block 1 is a singleton. Similarly, the smallest index in the final doubled group is at most \(m-2\).

For \(m\ge5\), the \(m-4\) intermediate groups would consequently need distinct indices in
\[
\{3,\ldots,m-3\},
\]
which has only \(m-5\) elements. For \(m=4\), the first and last doubled groups would require
\[
2\le\max K_1<\min K_2\le2,
\]
also impossible.

Each insertion adds precisely the formerly missing type and changes the size by
\[
N\longmapsto(m-3)N+2.
\]
Starting with two occurring types, exactly \(2^{k-1}-2\) insertions are needed. This proves Theorem 3.

For \(m=4\),
\[
N_{2^{k-1}}=2^k+1,
\qquad
\kappa_k(4)\ge2^k+2.
\]
For \(m=5\),
\[
N_{2^{k-1}}=14\cdot2^{2^{k-1}-2}-2,
\]
giving the stated integer lower bound.

The Erdős–Szekeres argument at line 119 correctly proves
\[
f_{k+1}\le f_k^2,\qquad f_k=\kappa_k(m)-1,
\]
and hence Corollary 4(b).

The examples evaluate to
\[
N_4(5)=54,\qquad 2^3\,2^4+1=129,
\]
and
\[
N_4(6)=197,\qquad 21^2+1=442.
\]
Thus
\[
\boxed{55\le\kappa_3(5)\le129,\qquad
198\le\kappa_3(6)\le442.}
\]

**7. Humphries comparison — literature GAP resolved within the inspected source.**

I reread Section 7.3 and searched the extracted thesis elsewhere. I found no general equality or matching upper bound. Table 7.1 leaves intervals \([22,23]\), \([33,35]\), and \([46,49]\) for \(m=6,7,8\). For \(m\ge9\), it lists
\[
[m^2-2m-2,\ m^2-2m+2].
\]
The omitted Lemma 7.3.7 states \(\kappa_2(m)\le m^2-m-7\) for \(m\ge5\). Section 7.3 informally expects a value below \(m^2-2m+1\); it does not conjecture the present equality. Conjecture 7.2.11 instead concerns equality between the arbitrary-tree and caterpillar thresholds. Theorems 7.3.5–7.3.6 are accurately reported. Section 7 should add Lemma 7.3.7 and Table 7.1. [Humphries, Chapter 7](https://ir.canterbury.ac.nz/server/api/core/bitstreams/2bed26e5-f6ae-41af-a58c-37ffb04da516/content#page=89)

The constructions are not identical up to tree-pair isomorphism: already at \(m=5\), the manuscript’s grid and the thesis’s explicit example have different common-quartet counts, as computed below. The thesis example is
\[
(6,4,5,2,3,1,12,10,11,8,9,7).
\]
[Humphries, Theorem 7.3.6](https://ir.canterbury.ac.nz/server/api/core/bitstreams/2bed26e5-f6ae-41af-a58c-37ffb04da516/content#page=91)

These observations establish neither comprehensive priority nor its absence.

**8. Independent numerical checks and limitations.**

**Numerical:** I wrote and ran `verify.py`, independently of the supplied programs. Its completed log records:

- Agreement between the configuration evaluator and direct induced-quartet checking on 300 random tuples, \(k=2,3,4\), \(4\le n\le8\).
- Exhaustive checking of all permutations on 5 and 6 points: respectively 16 and zero avoiders of a four-point configuration. All 25 permutations of shape \((3,2)\) contain one.
- For each \(3\le t\le7\), 400 generated permutations with the Lemma 6 shape or one of the three \(t^2-3\)-point shapes inside the \(t\times t\) square. All contain a \((t+1)\)-configuration.
- Grid constructions for every \(3\le t\le14\): maximum agreement size exactly \(t\).
- Nine recursive constructions, through \(k=4,m=5,n=894\): maximum agreement size exactly \(m-1\). Where applicable, label classes satisfy the claimed bound.

For the construction comparison, normalizing the grid’s first order gives
\[
(8,4,6,2,12,3,10,1,11,7,9,5).
\]
Exhaustive enumeration of all \(\binom{12}{4}=495\) leaf quartets gives **143** common quartets for this pair and **243** for the thesis example. Common-quartet count is preserved by relabelling and interchange of the trees, so these finite examples are nonisomorphic.

These computations are supporting evidence; the general mathematical verdicts above use the written arguments. I did not rerun the manuscript’s supplied random-test totals.

Literature searches were conducted on 24 December 2026 JST. They covered the named thesis, targeted searches for its numbered results and conjectures, and Greene’s theorem. PDF image retrieval failed, and direct download returned HTTP 403; that retrieval line was stopped. The literature comparison uses accessible extracted text.

This was not a blind review: the initial manuscript read exposed the proofs before all rederivations were completed. The numerical checker was independently implemented from the order and quartet definitions.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about Draft 1 of [AMR-2026-055](../papers/common-subtrees-of-caterpillars/paper.md); its line numbers refer to that draft. The statements are unchanged since then, and the proofs too, except for the remark on $t\ge4$ in part (iii) of the proof of Lemma 6 that the report suggests. The comparison with the thesis of Humphries was corrected according to part 7 of the report. These and the other changes listed in Section 8 of the paper were not reviewed. Version 2 added a Lean proof of a part of the results and references to [AMR-2026-060](../papers/common-subtrees-of-caterpillars-exact/paper.md), version 3 added bounds of Kleinman (2012) for two caterpillars and a further part of the Lean proof, versions 4 and 5 describe which results are derived in the Lean file of AMR-2026-060, and version 6 added to the Lean proof that agreement by quartets is agreement as defined in the text; this report does not cover these additions. The request number, the name of an internal folder and two links to local files were removed; nothing else was changed. The program `verify.py` of the review and its log are not included. SHA-256 of the original report: `c5d4c48f52c785c82beb4e43dd8d09eb73095439f895612c491dfa8620933cb3`.
