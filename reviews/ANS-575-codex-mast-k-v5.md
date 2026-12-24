**Referee report: maximum agreement subtrees, Draft 5**

Reviewed version: `paper.md`, SHA-256 `16e4aef89fa5bec5eab1ff3d1cc38beafb9c0155d34d64125a6e4592e61ae189`. All manuscript line references below refer to this version.

**Overall verdict: PROVED.** The new multiscale argument establishes Propositions 6 and 7, the explicit bound in Theorem 3, and the exact orders in Theorem 2. Section 7 is also correct. I found no mathematical statement requiring a **WRONG** verdict or an unrepaired proof gap among the requested items.

The specific literature comparisons are accurate. Comprehensive priority remains **GAP / not established**; verifying those comparisons does not establish the absence of earlier results.

| Requested item | Lines | Verdict |
|---|---:|---|
| Heavy chains and the bound \(4|X|/\tau\) | 111–113 | **PROVED** |
| Proposition 6: start and case (a) | 121–127 | **PROVED** |
| Level selection, descent, and formula (1) | 129–150 | **PROVED** |
| Separated cells and subtree replacement | 152–154 | **PROVED** |
| Proposition 7: geometric sum | 156–164 | **PROVED** |
| Theorem 3: explicit and uniform bounds | 33–45, 166 | **PROVED** |
| Theorem 2 and the inversion in Section 6 | 170–172 | **PROVED** |
| Section 7: direct construction and lower bound | 182–201 | **PROVED** |
| Section 1: quoted bounds and attributions | 29, 47 | **CORRECT / source comparison verified** |
| Exhaustiveness of the historical comparison | 7, 232–234 | **GAP / priority not certified** |

**The heavy-chain and group counts are correct.**

At line 113, let \(N=|X|\), and consider the rooted tree induced by the heavy vertices. It is connected, and each vertex has zero, one, or two heavy children.

Its \(b\) terminal vertices span disjoint clades, each containing more than \(\tau\) leaves. Therefore
\[
b\tau<N.
\]
If \(u\) and \(v\) denote its numbers of vertices with one and two heavy children, counting edges gives
\[
u+2v=(b+u+v)-1,
\]
hence \(v=b-1\).

Remove the vertices with two heavy children. Each remaining component is a chain. Its top is either the original root or a child of one of the \(b-1\) removed vertices. Consequently the number of chains is at most
\[
1+2(b-1)=2b-1.
\]

Every maximal non-heavy clade has a heavy parent. That parent has a non-heavy child, so it cannot have two heavy children; it belongs to one of the chains. Grouping these classes by chain and left/right orientation gives at most
\[
2(2b-1)=4b-2<\frac{4N}{\tau}
\]
groups.

This also explains why terminal heavy vertices must remain in the chains: their two non-heavy children are classes, assigned to the two orientation groups.

The triple assertion at line 113 is correct. Along a chain, a left-child class is separated from all subsequent classes by the downward continuation of the chain. Representatives from three such classes therefore have type L. Right-child classes give type R when the representatives are listed in increasing leaf order.

**Proposition 6, including both descent estimates, is proved.**

The induction is simultaneous over all leaf subsets. Restricting to a subset preserves the common leaf order and cannot create an unrooted agreement set of \(m\) leaves. Thus every later use of the induction hypothesis is legitimate.

For the first doubling, \(j=0\), the initial threshold satisfies
\[
\tau=\frac{|X|}{4k}\ge1,
\]
because \(2^{s_1}=4k\). No classes are declared tiny in this case, and the argument correctly produces two separated nonempty cells.

For case (a), line 127, suppose \(j\ge1\). The union bound gives
\[
|W|\ge |X|-k\frac{|X|}{4k}=\frac34|X|.
\]
Every non-tiny class has at least \(4k2^{s_j}\) leaves, so their total number over all trees is at most
\[
\frac{k|X|}{4k2^{s_j}}
=\frac14|X|2^{-s_j}.
\]

The cell count is linear because the classes are intervals in one common order. The first leaf of a nonempty intersection is the first leaf of at least one constituent class. Distinct cells have distinct first leaves, so the number of cells is bounded by the total number of constituent classes.

Cells smaller than \(2^{s_j}\) consequently contain at most \(|X|/4\) leaves. The remaining cells contain at least \(|X|/2\) leaves. The classes containing a selected large cell have union of size at most
\[
k\tau=\frac14|X|.
\]
Hence another large cell has a leaf outside that union. It cannot share a class with the selected cell in any tree, since sharing a class would put the whole second cell inside the union. This proves the required separation and doubling.

For case (b), line 129, write
\[
w_i=2^{-(j-i)},\qquad 0\le i<j.
\]
Since \(\sum_{i<j}w_i<1\), tiny mass exceeding \(|X|/(4k)\) forces some level \(i\) to contain more than
\[
w_i\frac{|X|}{4k}
\]
leaves. There are fewer than \(16k\) groups, so one group supplies at least
\[
\frac{2^{-(j-i)}|X|}{64k^2}.
\]
Using \(|X|\ge2^{s_{j+1}}\) establishes \((S_i)\) with \(i_0=j\).

The calculation in formula (1), line 137, is exact. From \((S_i)\) and
\[
\tau_i=4k2^{s_{i+1}},
\]
we obtain
\[
\frac{|X'|}{2k\tau_i}
\ge
\frac{2^{s_{i_0+1}-s_{i+1}-(i_0-i)}}{512k^4}
=
\frac1{512k^4}
\prod_{l=i+1}^{i_0}2^{\lambda_l-1}.
\]
Every factor is at least one, so retaining the first factor gives
\[
\frac{|X'|}{2k\tau_i}
\ge \frac{2^{\lambda_{i+1}-1}}{512k^4}.
\]
Put \(A=a_{k-1}(\lceil m/2^i\rceil)\). Since
\[
\lambda_{i+1}=A+11+4\log k,
\]
the last expression is
\[
2^{A+11+4\log k-1-9-4\log k}
=2^{A+1},
\]
as claimed. In particular, \(|X'|>\tau_i\), so the next heavy-class decomposition is defined.

The reset after descent (c) also works. Its selected group has mass at least
\[
2^{-(i-i')}\frac{\tau_i}{16k}
=
2^{s_{i+1}-(i-i')}/4.
\]
The new instance of \((S_{i'})\), with \(i_0=i\), requires only
\[
2^{s_{i+1}-(i-i')}/(64k^2).
\]
Thus the available estimate is stronger than the required invariant by a factor \(16k^2\). The invariant does not deteriorate under repeated descents, and the strictly decreasing level guarantees termination.

There is no hidden requirement that the retained partition of the distinguished tree be its new maximal \(\tau_i\)-class partition. The argument uses only that its parts remain disjoint clades, have the stated size bounds, and give a comb on representatives. Restriction to their union preserves these properties.

**The separated-block selection and grafting in step (d) are valid.**

At line 152, the same cell count leaves at least \(|X'|/2\) leaves in cells of size at least \(2^{s_i}\). For \(i=0\), every nonempty cell already meets that threshold.

A selected cell excludes candidate cells lying in its \(k\) containing classes. Those classes contain at most \(k\tau_i\) leaves in total. At termination, the excluded unions cover all candidate cells, so the number selected satisfies
\[
qk\tau_i\ge\frac{|X'|}{2},
\qquad
q\ge\frac{|X'|}{2k\tau_i}.
\]
The selected cells lie in different partition classes in every tree and hence are pairwise separated in every tree.

All representatives lie in distinct classes of one group of the distinguished tree \(t\). Thus \(t\) induces the prescribed unrooted caterpillar on them. Formula (1) gives
\[
\log q\ge a_{k-1}(m')+1>a_{k-1}(m'),
\qquad
m'=\left\lceil\frac{m}{2^i}\right\rceil.
\]
Moreover \(i<j<\lceil\log m\rceil\), so \(2^i<2^j<m\), and \(m'\ge2\). Proposition 5 therefore supplies an unrooted agreement set of \(m'\) representatives.

The replacement step at line 154 preserves agreement. In each original rooted tree, the clades containing the selected cells are disjoint. The minimal rooted subtree spanning \(S_c\) consequently attaches to the rest of the induced union through its root. Contracting each such subtree to its representative produces the representative skeleton. Reversing this operation replaces each skeleton leaf by the corresponding rooted restriction on \(S_c\).

The skeletons agree as unrooted labelled trees, and the inserted trees agree as rooted labelled trees. Their expanded unrooted trees therefore agree. Agreement of the *rooted* skeletons is unnecessary. This argument also covers skeletons with two or three leaves.

The union contains
\[
2^i m'\ge m
\]
leaves. Restricting to exactly \(m\) leaves contradicts the standing assumption. This completes Proposition 6.

**The geometric sum in Proposition 7 is correct.**

The monotonicity at line 158 is used for \(a_r(x)/x\) with \(r=k-1\ge1\). This distinction matters: \(a_0(x)/x=\log x/x\) is not globally non-decreasing, but it is not the ratio used here.

Every \(a_r(x)\) is non-decreasing for \(x\ge1\). Also,
\[
a_1(x)/x=2,
\]
and for \(r\ge2\),
\[
\frac{a_r(x)}x
=
2\big((r-1)(a_{r-2}(x)+2)+\log(r+1)\big),
\]
which is non-decreasing.

Let \(J=\lceil\log m\rceil\). For the relevant \(l\ge2\),
\[
\left\lceil\frac{m}{2^{l-1}}\right\rceil
\le \frac{m}{2^{l-2}},
\]
so ratio monotonicity gives
\[
a_{k-1}\!\left(\left\lceil\frac{m}{2^{l-1}}\right\rceil\right)
\le2^{-(l-2)}a_{k-1}(m).
\]
The \(l=1\) term contributes \(a_{k-1}(m)\); the remaining coefficients sum to at most two. Hence
\[
\sum_{l=1}^{J-1}
a_{k-1}\!\left(\left\lceil\frac{m}{2^{l-1}}\right\rceil\right)
\le3a_{k-1}(m).
\]
Together with the constant parts of the \(\lambda_l\), this proves line 161. For \(J=1\), the sum is empty and the estimate remains valid.

Proposition 6 then gives rooted agreement on \(2^J\ge m\) leaves, contradicting the assumed absence of an unrooted agreement set of size \(m\).

**Theorem 3 and the exact orders in Theorem 2 follow.**

At line 166, rooting by subdividing an edge is valid. Successive Erdős–Szekeres restrictions, reflecting the newly considered tree when necessary, leave
\[
N\ge n^{1/2^{k-1}}
\]
leaves in a common order. Previously established order agreements persist under restriction.

Writing
\[
R=2^{k-1}\big(
3a_{k-1}(m)+(11+4\log k)\lceil\log m\rceil+2+\log k
\big),
\]
Proposition 7 applies whenever \(\log n\ge R\). Choosing \(n=\lceil2^R\rceil\) gives
\[
\boxed{
\log M_k(m)\le
1+2^{k-1}\big(
3a_{k-1}(m)+(11+4\log k)\lceil\log m\rceil+2+\log k
\big).
}
\]
The additional one correctly accounts for integer rounding.

For the uniform estimate, put \(b_r=a_r(m)+2\). For \(r\ge2\), \(m\ge2\), the recurrence implies
\[
b_r\le4rm\,b_{r-2}.
\]
Since \(b_0,b_1\le3m\), iteration gives
\[
b_r\le3m(4rm)^{\lfloor r/2\rfloor}\qquad(r\ge1).
\]
Substitution into the explicit bound proves
\[
\log\log M_k(m)=O(k\log(km))
\]
with an absolute implied constant.

For fixed \(p\), the recurrence gives
\[
a_{2p-1}(m)=O_p(m^p),
\qquad
a_{2p}(m)=O_p(m^p\log m).
\]
Theorem 3 therefore yields
\[
\log M_{2p}(m)=O_p(m^p),
\qquad
\log M_{2p+1}(m)=O_p(m^p\log m).
\]
Inverting these estimates gives the lower bounds asserted in Theorem 2.

The upper bounds in lines 170–172 are also correct. Restricting a constructed instance to fewer leaves preserves its caterpillar condition and cannot increase its maximum agreement size. Choosing the least admissible \(h\) therefore supplies examples for every sufficiently large \(n\), not merely the construction sizes. The inverse scales are
\[
h=O_p(L^{1/p})
\quad\text{and}\quad
h=O_p((L/\log L)^{1/p}),
\]
respectively. Applying \(\mathrm{mast}_k(n)\le G_{k-1}(n)\) establishes the matching upper bounds.

The equivalent lower bounds for \(\log M_k(m)\) can also be read directly from the constructions: choose \(h=\Theta_k(m)\) with \(k(h+1)<m\). Their leaf counts give
\[
\log M_{2p}(m)=\Omega_p(m^p),
\qquad
\log M_{2p+1}(m)=\Omega_p(m^p\log m).
\]

Thus the claimed exact orders, including
\[
\mathrm{mast}_k(n)=\Theta_k(G_{k-1}(n)),
\]
are proved.

**Section 7 is correct, including the direct word construction.**

For lexicographically ordered words \(i<j<l\), the first differing positions satisfy
\[
\delta(i,l)=\min(\delta(i,j),\delta(j,l)).
\]
If the two adjacent positions differ, the earlier position determines the root separation. If they are equal, the three words enter three different branches at that position, and the opposite comb resolutions distinguish A from B. This proves the triple rules in lines 184–185.

For a chain \(z_1<\cdots<z_s\):

- **L in both trees:** consecutive triples force
  \(\delta_1<\delta_2<\cdots<\delta_{s-1}\), so \(s\le h+1\).
- **R in both trees:** they force a strictly decreasing sequence, again giving \(s\le h+1\).
- **L in A and R in B:** every increasing triple has equal adjacent first-difference positions. The consecutive positions are therefore all equal, and the minimum identity above makes every pairwise first-difference position equal. The words have a common prefix and pairwise distinct letters at the next position, giving \(s\le h\).
- **R in A and L in B:** a triple would require both strict inequalities between the adjacent positions, which is impossible. Such a chain has at most two leaves.

Lemma 1, with \(r=2\), decomposes a common agreement set with the caterpillar into at most three chains. Hence
\[
\operatorname{MAST}(A,B,c)\le3(h+1).
\]
Since the number of leaves is \(h^h\), monotonicity and the same least-\(h\) argument give the upper bound for arbitrary large \(n\).

Line 196 is correct: restricting to words over \(\{1,2\}\) leaves two occupied branches at every branching point. The opposite comb resolutions coincide on two branches, recursively producing the same rooted labelled tree on \(2^h\) leaves.

For the lower bound, line 198 correctly specializes the recurrence to
\[
a_2(m)=2m(\log m+2+\log3).
\]
The first explanatory bullet is Proposition 5 specialized to two other trees. The second describes the multiscale argument correctly: its exponents have a geometrically bounded sum.

More explicitly, Theorem 3 gives
\[
\log M_3(m)\le
24m(\log m+2+\log3)
+4(11+4\log3)\lceil\log m\rceil
+9+4\log3.
\]
Thus \(M_3(m)\le2^{O(m\log m)}\), and inversion proves the stated lower bound. Together with the construction,
\[
\boxed{\mathrm{mast}_3(n)=\Theta(\log n/\log\log n).}
\]

**The checked comparisons in Section 1 are accurate.**

Line 47 now quotes the coefficient, parameter range, and tower correctly:
\[
M_k(m)\le\operatorname{tw}_3\big(2^k(k-1)m+O(\log k)\big),
\qquad k\ge3,\ m\ge6.
\]
The source’s error term is stated as \(k\to\infty\). Its definition of \(\operatorname{tw}_3\) has three exponentiations, despite its abstract’s four-times description. The manuscript appropriately distinguishes fixed-\(k\) growth in \(m\). Equation (1.5) is also quoted correctly; combined with Markin, it gives two exponentiations for \(k=3\), three for \(k=4\), and higher towers thereafter. [Currie et al., Theorem 2 and equation (1.5)](https://arxiv.org/html/2607.12778v2)

The attribution \(\mathrm{mast}_2(n)=\Theta(\log n)\), and therefore \(M_2(m)=2^{\Theta(m)}\), agrees with Markin’s Theorem 2. [Markin](https://arxiv.org/pdf/1812.06951)

Line 29 correctly identifies the one-caterpillar logarithmic lower bound: Martin–Thatte’s Proposition 13 explicitly gives \((1/3)\log n\). Their introduction also describes the balanced-tree/caterpillar upper-bound example. Their proof acknowledges earlier Steel–Székely ideas. [Martin and Thatte, Proposition 13](https://arxiv.org/pdf/1201.5168)

**Priority remains unverified.** These checks establish the accuracy of the named comparisons. They do not certify the abstract’s broader “best published … that we know” statement or independently verify the second-hand description of Humphries’s Chapter 7.

Searches on **24 December 2026 JST**, with the final clock check at **19:20:58 JST**, included the three primary sources above; combinations of “maximum agreement subtree,” “three trees,” “multiple,” “logarithm,” and “log log”; and indexed searches restricted to OEIS, `the-omega-institute/trureturing`, and Left to Solve pull requests. These searches did not identify another source establishing the claimed orders. They were not exhaustive repository or citation searches, and are not evidence sufficient to certify priority.

**Numerical checks and blocked operations.**

The mathematical verdicts above follow from the written arguments. I did not use the supplied numerical outputs as proof.

An independent standard-library checker was written as `verify.py` in the designated working folder. Its execution stopped before any mathematical test when setting a 2.5 GB address-space limit raised
```text
ValueError: current limit exceeds maximum limit
```
I did not remove the cap or rerun without it. Consequently, **no independent numerical checks completed**, and no numerical ranges are reported as checked.

The browsing tool exposed the relevant PDF text for Markin and Martin–Thatte, but PDF page screenshots returned errors. The cited formulas and propositions were checked in the accessible text. Humphries’s Chapter 7 was not inspected. No supplied verification program was executed, no Lean process was started, and no subagents were used.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about Draft 5 of [AMR-2026-052](../papers/common-subtrees-of-several-trees/paper.md); its line numbers refer to that draft. Sections 1 to 8 of version 1 of the published paper are the same as in Draft 5. After the report the status, one sentence of the abstract on earlier bounds (to which the report refers as "best published … that we know"), the place of the output files in Section 9, and Sections 10 and 11 were changed. In version 2 the status, item 2 of Section 8 and Sections 10 and 11 were changed again. All these changes were not reviewed. Version 3 added a Lean proof of Lemmas 1, 2 and 4, Propositions 3 and 5 and Theorem 1, with notes on it in the text, which was not reviewed either. Lemmas 1, 2 and 4, Propositions 3 and 5 and Theorem 1 are the subject of the first report, [ANS-568](ANS-568-codex-mast-k.md). The request number and the name of an internal folder were removed; nothing else was changed. The program `verify.py` of the review is not included. SHA-256 of the original report: `903f98e200f104fb7cf112603749c7197be379348369a0277ab6059d8fbe6084`.
