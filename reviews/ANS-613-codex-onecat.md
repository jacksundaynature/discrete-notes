**Referee report — one caterpillar and one arbitrary binary tree**

Reviewed manuscript: `paper.md`, Draft 1, SHA-256  
`e6a4f818813466ff4cecf52c1840c70336d5176cdd6d12a4c8759aaea8a26ac2`.

All manuscript line references below refer to this version.

**Overall mathematical verdict: PROVED.** Theorem 1, both bounds in Theorem 2, and Corollary 3 are correct. In particular,
\[
\boxed{p_{m-1}+1\le P(m)\le (m-1)^5p_{m-1}+1\qquad(m\ge4)}
\]
and
\[
\boxed{g(n)=\frac{\log n}{\log(1+\sqrt2)}+O(\log\log n)}
\]
follow from the arguments given. No WRONG mathematical step was found. The separate minimizations in Lemma 6 and the two root orientations in Lemma 7 cause no gap.

There is a documentation gap concerning the broader computational assertion at line 43. The required one-caterpillar case was independently reproduced, and a literature source supporting the broader assertion was located.

| Item | Lines | Verdict |
|---|---:|---|
| Theorem 1: Delannoy upper recursion | 47–51 | **PROVED** |
| Theorem 1: \(((A,H),M)\) construction | 53–55 | **PROVED** |
| Pell sum and lower-bound construction | 59–67 | **PROVED**, including \(i=j\) |
| Lemma 5 | 79–81 | **PROVED** |
| Lemma 6, with separately minimizing edges | 83–91 | **PROVED** |
| Lemma 7, including both depth limits in every group | 93–97 | **PROVED** |
| Iteration count and stated upper bound | 30–33, 99 | **PROVED** |
| Corollary and coefficient | 35–39 | **PROVED** |
| Independence from the false interval-partition lemma | 103–117 | **PROVED** |
| Named-source literature comparison | 39, 121 | **PROVED within the verification scope below** |
| Provenance of the unrestricted 13-leaf computation | 43 | **GAP in supplied evidence**, with repairs described below |

**1. The Delannoy upper bound is correct.**

At lines 47–51, induction on the number of leaves is valid. If either permitted chain length is zero, only a single leaf is possible, giving the boundary value \(D(a,0)=D(0,d)=1\).

When the global minimum and maximum lie in different root subtrees, prepending the minimum increases every increasing chain in the opposite subtree by one step. Prepending the maximum does the same for decreasing chains in the other subtree. Thus the two subtree sizes are bounded by
\[
D(a,d-1),\qquad D(a-1,d).
\]

When both extrema lie in \(R_1\), the other subtree satisfies both reduced limits and therefore has at most \(D(a-1,d-1)\) leaves.

The potentially delicate step is the split of \(R_1\) using a leaf \(y\in R_2\). Both parts are nonempty because \(R_1\) contains the global extrema. Moreover:

- \(y\) can be prepended to any increasing chain in \(R_1^+\);
- \(y\) can be prepended to any decreasing chain in \(R_1^-\).

Consequently,
\[
|R_1^+|\le D(a-1,d),\qquad
|R_1^-|\le D(a,d-1).
\]
These parts partition the leaves of \(R_1\), since \(y\notin R_1\). Adding the bound for \(R_2\) gives exactly the Delannoy recursion. There is no unjustified simultaneous assumption about the two induced trees.

**2. The rooted construction is correct.**

At lines 53–55, take
\[
A<M<H,\qquad R(a,d)=((A,H),M),
\]
with the three parameter pairs specified in the manuscript.

An increasing chain contained in one block satisfies the required bound by induction. Otherwise, at its first branching vertex, its smallest selected leaf lies alone on one side and all remaining selected leaves lie on the other side.

If that branching vertex is the root:

- a first leaf in \(M\) forces the remaining leaves into \(H\);
- a first leaf in the other root subtree, followed by leaves in \(M\), leaves an increasing chain inside \(M\).

The remaining chain in either case has at most \(a-1\) steps.

If the first branching vertex is the root of \((A,H)\), the first leaf must lie in \(A\), and all remaining leaves lie in \(H\). Again, there are at most \(1+(a-1)=a\) steps.

This exhausts the possibilities. Reversing inequalities and exchanging the roles of \(A,H\) proves the decreasing bound. The three block sizes add to \(D(a,d)\), proving attainment.

**3. The lower bound is correct, including the case \(i=j\).**

The anti-diagonal sum at line 59 satisfies
\[
q_r=2q_{r-1}+q_{r-2},\qquad q_0=1,\quad q_1=2,
\]
so
\[
q_r=\sum_{j=0}^rD(r-j,j)=p_{r+1}.
\]
The extension of the recurrence to the axes, with negative arguments assigned zero, is valid away from \((0,0)\).

The path construction at line 61 is an unrooted binary tree: the endpoint blocks are single leaves, and every other block is attached through its root.

For an agreement set \(S=\{c_1<\cdots<c_s\}\), its intermediate leaves attach in increasing order along the \(c_1\)-to-\(c_s\) path.

If \(c_1\in X_i\), \(c_s\in X_j\), and \(i<j\), each intermediate block contributes at most one selected leaf. Otherwise two leaves from that block, together with the two extreme leaves, would give the wrong quartet. The endpoint blocks contribute a decreasing chain and an increasing chain, respectively. Hence
\[
s\le(i+1)+(r-j+1)+(j-i-1)=r+1.
\]

For **\(i=j\), line 67**, the argument also works. Here are the details behind its geometric assertions.

Let \(v=\operatorname{lca}(c_1,c_s)\) in the rooted block \(X_j\). Every selected leaf below \(v\) lies on one of its two child sides. Along the extreme-leaf path:

- the selected leaves on the \(c_1\) side form a decreasing rooted chain \(S_1\);
- those on the \(c_s\) side form an increasing rooted chain \(S_2\);
- every label in \(S_1\) is smaller than every label in \(S_2\).

There can be **at most one** selected leaf outside the descendants of \(v\). Indeed, two such leaves \(z,z'\), together with \(c_1,c_s\), would display
\[
c_1c_s\mid zz',
\]
whereas the increasing caterpillar displays the split pairing \(c_1\) with the smaller of \(z,z'\). If the outside leaf \(z\) exists, its attachment position on the extreme-leaf path also gives
\[
S_1<z<S_2.
\]

When \(z\) exists, prepending it to the two chains gives chains with \(|S_1|\) decreasing steps and \(|S_2|\) increasing steps. When it does not exist, a leaf from the opposite side supplies the same extensions, using the extrema specified in line 67. Therefore
\[
|S_1|\le j,\qquad |S_2|\le r-j,
\]
and
\[
|S|\le |S_1|+|S_2|+1\le r+1.
\]

Thus the constructed \(p_{r+1}\)-leaf tree avoids agreement sets of size \(r+2\). In fact its maximum agreement size is exactly \(r+1\): choose one leaf from each block.

**4. Lemma 5 is correct.**

At lines 79–81, the two selected chains lie on opposite sides of \(e\), so they are disjoint. Reading the first chain backwards toward \(e\), and then the second chain away from \(e\), gives the increasing caterpillar order because every label in \(X\) is smaller than every label in \(Z\).

Their union therefore has
\[
d_e(X)+a_e(Z)+2
\]
leaves and is an agreement set. The small cases are handled correctly by \(r\ge2\). Hence
\[
d_e(X)+a_e(Z)\le r-1.
\]

**5. Lemma 6 does not require a common minimizing edge.**

The balanced-edge assertion at line 85 holds for an arbitrary selected leaf set \(Y\). A weighted centroid, with unit weight on each selected leaf, gives an incident branch containing between \(|Y|/3\) and \(|Y|/2\) selected leaves; the case \(|Y|=2\) is immediate.

The median argument, including odd sizes, yields nonempty sets \(X<Z\) on opposite sides of that edge, each having at least \(|Y|/6\) leaves.

The crucial comparison is
\[
d^*(X)+a^*(Z)
\le d_e(X)+a_e(Z)
\le r-1.
\]
Each minimum is compared separately with its value at this particular edge. No common minimizing edge is assumed.

Writing
\[
\Delta_d=d^*(Y)-d^*(X),\qquad
\Delta_a=a^*(Y)-a^*(Z),
\]
gives
\[
\Delta_d+\Delta_a\ge a^*(Y)+d^*(Y)-(r-1)=g+1.
\]
Both differences are nonnegative by restriction monotonicity. If \(\Delta_d\ge(g+1)/2\), selecting \(X\) yields
\[
a^*(X)+d^*(X)-r
\le g-\Delta_d
\le\frac{g-1}{2}.
\]
Otherwise the corresponding argument selects \(Z\). This proves the lemma exactly as stated.

**6. Both root limits apply in every group of Lemma 7.**

At lines 95–97, delete the full edge path from \(e\) to \(f\), including its endpoint edges. Each remaining component meeting \(Y\) has a single attachment to that path.

For any such component:

- rooting the whole tree on \(e\) enters the component through its attachment;
- rooting the whole tree on \(f\) enters it through the same attachment.

Thus both rootings induce the **same rooted orientation inside the component**. This applies to the components beyond the two endpoint edges as well as to components hanging from internal path vertices.

For its selected leaf set \(B\), increasing chains are consequently bounded by \(a_e(Y)=a^*(Y)\), and decreasing chains by \(d_f(Y)=d^*(Y)\). Theorem 1 therefore gives
\[
|B|\le D(a^*(Y),d^*(Y)).
\]

Selecting one leaf from every nonempty component produces a caterpillar in path order. More than \((r+1)^2\) selected leaves would, by Erdős–Szekeres, contain an increasing or decreasing subsequence of length \(r+2\). Either direction gives an agreement set. This proves the component-count bound and Lemma 7.

The separate-root issue is substantive, but the manuscript handles it correctly. For example, the quartet \(14\mid23\) has
\[
a^*=d^*=1
\]
without any edge attaining both minima. Rooting at the pendant edge of leaf \(3\) gives \((a,d)=(1,2)\), and rooting at that of leaf \(2\) gives \((2,1)\); the other edges give \((2,2)\). Thus a bound omitting the component factor, such as \(|Y|\le D(a^*,d^*)\), would already fail on four leaves.

**7. The iteration count and polynomial factor are correct.**

Set \(h=g+1\). Each application of Lemma 6 gives
\[
h_{\mathrm{new}}\le h/2.
\]
Initially \(h\le r+1\). For
\[
t=\lfloor\log_2(r+1)\rfloor
\]
we have
\[
\frac{r+1}{2^t}<2.
\]
Since \(h\) is integral, after at most \(t\) rounds it is at most \(1\), equivalently \(g\le0\).

The surviving set therefore has at least \(n/6^t\) leaves and satisfies \(a^*+d^*\le r\). Monotonicity of \(D\) and Lemma 7 give
\[
n\le6^t(r+1)^2\max_{i+j=r}D(i,j).
\]
Finally,
\[
6^t\le(r+1)^{\log_2 6}\le(r+1)^3,
\qquad
\max_{i+j=r}D(i,j)\le p_{r+1}.
\]
Consequently,
\[
U(r)\le(r+1)^5p_{r+1}.
\]
The substitutions \(r=m-2\) and \(P(m)=U(r)+1\) produce the claimed upper bound with the correct indices and additive \(1\).

**8. The corollary’s arithmetic is correct.**

Let \(\alpha=1+\sqrt2\). Binet’s formula gives
\[
\log p_{m-1}=(m-1)\log\alpha+O(1),
\]
so the threshold bounds imply
\[
\log P(m)=m\log\alpha+O(\log m).
\]

More explicitly, with \(g=g(n)\),
\[
p_{g-1}+1\le P(g)\le n<P(g+1)\le g^5p_g+1.
\]
The left inequality implies
\[
g\le\frac{\log n}{\log\alpha}+O(1).
\]
Using this estimate in the logarithm of the right inequality yields
\[
g\ge
\frac{\log n}{\log\alpha}
-\frac{5}{\log\alpha}\log\log n-O(1).
\]
This proves Corollary 3. The base-2 coefficient is
\[
\frac1{\log_2(1+\sqrt2)}
=\frac{\log2}{\log(1+\sqrt2)}
=0.786439701357\ldots.
\]

**9. The conjecture and rejected lemma are properly separated from the proofs.**

Lines 103–117 explicitly exclude the conjectural and computational discussion from the proofs. Checking the dependencies confirms that neither Conjecture 4 nor the rejected consecutive-interval decomposition is used in Sections 2–4.

In particular, Lemma 7 uses components along a path between two root edges. These components need not be consecutive label intervals, and their number is bounded by \((r+1)^2\), rather than \(r+1\). It does not reintroduce the false lemma.

I independently checked the first 11-leaf witness in `hunt.out`: its maximum agreement size is \(4\), and it admits no partition into the proposed four consecutive intervals satisfying the simultaneous rooted bounds, even when empty intervals are permitted.

The equality \(P(m)=p_{m-1}+1\) remains **conjectural** beyond the established small cases.

**10. Literature comparison and the small-case documentation gap.**

**Martin–Thatte: verified.** Proposition 13 states the one-caterpillar lower bound \(\frac13\log_2n\). Its proof explicitly follows the method of Steel–Székely’s Theorem 1. Section 1 gives the balanced-tree/caterpillar obstruction with coefficient \(2\). Thus the comparison at line 39 is accurate as an asymptotic comparison; the perfectly balanced example is naturally stated for powers of two. I did not independently inspect the Steel–Székely paper. [Martin–Thatte, Proposition 13 and Section 1](https://arxiv.org/pdf/1201.5168)

**Markin: verified.** Theorem 2 states \(\mathrm{mast}(n)=\Theta(\log n)\) for two arbitrary unrooted binary trees. The manuscript correctly distinguishes this from its sharper coefficient for the one-caterpillar problem. Since the arbitrary-pair minimum is at most \(g(n)\), the new upper estimate also bounds that minimum, but the new lower estimate does not transfer to arbitrary pairs. [Markin, Theorem 2](https://arxiv.org/pdf/1812.06951)

**The case \(m=4\): verified literature.** Snir–Yuster’s Section 5 states \(h(2)=h^*(2)=6\), with references to earlier sources. Together with the five-leaf construction, this establishes \(P(4)=6\). [Snir–Yuster, Section 5](https://arxiv.org/html/2602.23096v1#S5)

**Line 43: a computational-provenance GAP.** The assertion

> “any two trees with 13 leaves have a common subtree with 5 leaves”

is broader than the one-caterpillar enumeration supplied here. The manuscript expressly says its unrestricted computation is not enclosed. Neither its supplied enumeration nor mine establishes that broader arbitrary-pair assertion.

There are two available repairs:

- For this paper’s needed conclusion, cite the independently reproduced one-caterpillar enumeration below, which confirms \(P(5)=13\).
- For the broader statement, cite literature: Kleinman’s thesis, Chapter 4, printed page 52, states that the unrestricted threshold is \(f(5)=13\), attributes it to Humphries, and describes its derivation as a case analysis. This is verified secondary-source support; I could not retrieve Humphries’s original thesis during this review. [Kleinman, Chapter 4](https://escholarship.org/content/qt6cp9n3nj/qt6cp9n3nj.pdf#page=61)

The context comparison is also correct: Corollary 3 determines the leading constant for the one-caterpillar \(k=2\) case of AMR-2026-052’s constants question. AMR-2026-060 concerns two caterpillars and does not supply an upper bound for the present larger class.

Literature inspection and searches were performed on **24 December 2026 JST**. Searches covered the named works, the 13-leaf assertion, and combinations involving caterpillars, agreement subtrees, Pell numbers, and Delannoy numbers. These searches do **not** establish priority. I did not reproduce the manuscript’s bulk DataCite/arXiv search at line 123.

**11. Independent numerical verification and limitations.**

**Numerical.** The independent programs and completed logs are in the designated working folder:

| Files | Completed verification |
|---|---|
| `verify.py`, `verify.log` | Rooted chains, constructions, and Lemmas 5–7 |
| `enumerate.cpp`, `enumerate.log` | Exhaustive one-caterpillar five-leaf forcing check |
| `check_intervals.py`, `check_intervals.log` | Rejected interval lemma and separate-root example |

The completed checks were:

- **All 11,465 rooted labelled binary trees on \(1\le n\le7\):** the Delannoy bound held. An exhaustive rooted-triple checker agreed with an independently implemented root-to-leaf path checker.
- **Rooted constructions:** all \(1\le a,d\le4\), up to \(D(4,4)=321\) leaves, had the stated size and chain limits.
- **Lower constructions:** the 5-, 12-, and 29-leaf examples had exact maximum agreement sizes \(3,4,5\), respectively, checked using quartets.
- **Lemmas 5–7:** 240 random trees with 4–9 leaves and nonempty selected leaf subsets. Checks covered 6,974 pairs of minimizing root edges, 23,998 path components, and 149 balanced-edge median splits. In 117 instances no edge simultaneously attained both minima. All tested inequalities held.

For the exhaustive five-leaf check, trees were generated by inserting the next largest leaf on every edge. Deleting that leaf and suppressing its parent uniquely recovers the predecessor, so this enumerates every labelled unrooted tree. Avoidance is hereditary, permitting pruning. Each candidate was tested directly through quartet splits obtained from graph distances.

The numbers of surviving trees avoiding a five-leaf agreement with the fixed increasing caterpillar were:

| Leaves | Surviving trees |
|---:|---:|
| 3 | 1 |
| 4 | 3 |
| 5 | 14 |
| 6 | 78 |
| 7 | 422 |
| 8 | 1,768 |
| 9 | 4,920 |
| 10 | 8,168 |
| 11 | 7,040 |
| 12 | 2,520 |
| 13 | 0 |

The checker examined **427,780 candidates** and exited successfully. Together with the 12-leaf lower construction, this independently confirms **numerically** that \(P(5)=13\).

I inspected the supplied programs and saved outputs but did not rerun their full computation suite. The general theorem verdict rests on the mathematical arguments above.

The requested `nice -n 15` invocation reported `setpriority: Operation not permitted`; the command nevertheless executed and completed with exit code zero. No permission workaround was used. Direct Humphries retrieval and PDF screenshot rendering were unavailable; the literature findings above use accessible extracted text. No Lean process or subagent was used.

The full manuscript was read before every rederivation was completed, so the strict derive-before-reading protocol was not fully preserved. The independent checkers were written from the definitions before reading the supplied program sources.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about Draft 1 of [AMR-2026-062](../papers/common-subtrees-caterpillars-and-a-tree/paper.md); its line numbers, its numbering of the results and the checksum refer to that draft, which is not included. Theorem 1 of Draft 1 is Theorem 3 of the paper. The lower bound in Theorem 2 of Draft 1 is the lower bound in Theorem 1 of the paper. The upper bound in Theorem 2, Corollary 3 with its error term $O(\log\log n)$ and Lemmas 5 to 7 were replaced: the paper proves the equality that Draft 1 stated as Conjecture 4 (now Theorem 1), and Corollary 2 with the error term $O(1)$, in another way. The computation for arbitrary pairs of trees that part 10 of the report asks about is not in the paper. See [ANS-616](ANS-616-codex-onecat-pell.md) and [ANS-622](ANS-622-codex-onecat-v3.md) for the later drafts. The request number and the name of an internal folder were removed; nothing else was changed. The programs of the review and their logs are not included. SHA-256 of the original report: `459e38e647a105186cf8627cdbce0b017ac296494c150df4f71630e75913f28d`.
