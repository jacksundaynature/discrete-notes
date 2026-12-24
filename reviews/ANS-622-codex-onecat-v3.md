**Referee report — Draft 3**

Reviewed: `paper.md`, SHA-256  
`967ed24ff25351fccd6b319a318309016d34ffbe2741cdce479a9bbb96a70631`.

All manuscript line references below refer to this version.

**Overall mathematical verdict: PROVED.** Theorem 7, Corollary 8, Theorem 9 and Remark 1 are correct. I found no unrepaired mathematical gap in their proofs. The numerical claims \(P_3(4)=11\) and the all-caterpillar control threshold \(10\) were independently confirmed.

There is one literature correction: at line 153, Currie et al.’s displayed Theorem 2 gives a **three-times**, rather than four-times, iterated exponential bound in \(m\) when \(k\) is fixed.

| Item | Manuscript lines | Verdict |
|---|---:|---|
| Sections 2–4 unchanged | 43–121 | **PROVED: byte-identical** |
| Orientation types and their partial orders | 141–143 | **PROVED** |
| Theorem 7, upper bound | 145 | **PROVED** |
| Theorem 7, construction and loss of two leaves | 147–149 | **PROVED** |
| Corollary 8, window and constant | 133–139 | **PROVED** |
| Remark 1 | 151 | **PROVED** |
| Theorem 9, product upper bound and attainment | 155–157 | **PROVED** |
| Transfer of the lower bound to arbitrary trees | 153 | **PROVED** |
| Description of Currie et al., Theorem 2 | 153 | **WRONG as a description of the displayed bound; repair below** |
| Snir–Yuster descriptions | 153, 174 | **PROVED as source attributions** |
| Kleinman’s definition and stated bounds | 183 | **PROVED as source attributions** |
| Quartet enumeration | 166 | **PROVED enumeration logic; numerical result confirmed** |
| Rooted enumeration | 167 | **PROVED enumeration logic; numerical results confirmed** |
| Product examples and controls | 168 | **PROVED bounds; numerical witnesses confirmed** |
| Recorded quartet-run limits | `quartet3.out` | **GAP in provenance alone; repaired by independent enumeration below** |

**Comparison with Draft 2.** Sections 2, 3 and 4 are byte-identical to `paper.md` of Draft 2: respectively 2,192, 2,152 and 7,256 bytes. All seven pre-existing program/output files are also byte-identical. Their ANS-616 verdicts therefore carry over.

The convention added at line 25 explicitly includes the two-leaf edge, as requested in ANS-616. Line 41 additionally contains a cross-reference to the new section. Neither changes the earlier proofs.

**Theorem 7, upper bound (lines 141–145): PROVED.** Each relation \(<_\varepsilon\) is a strict partial order: it is the intersection of the appropriately oriented linear orders. Orienting a pair by \(\pi_1\) assigns it exactly one normalized type, so there are precisely
\[
q=2^{k-2}
\]
types, and every pair is comparable in exactly one of these partial orders.

On a chain \(C\) of one type, every caterpillar order agrees with \(\pi_1|C\), possibly after reversal. Consequently, any agreement subset of \(T|C\) with the first caterpillar is an agreement subset of all the trees. If no common \(m\)-leaf subtree exists, Theorem 1 gives
\[
|C|\le p_{m-1}.
\]

For each type define
\[
h_\varepsilon(x)=
\max\{|C|:C\text{ is a chain of }<_\varepsilon
                    \text{ ending at }x\}.
\]
Then \(1\le h_\varepsilon(x)\le p_{m-1}\), and
\[
x<_\varepsilon y\implies h_\varepsilon(x)<h_\varepsilon(y).
\]
Every two distinct leaves are comparable for some type. Therefore the map
\[
x\longmapsto \bigl(h_\varepsilon(x)\bigr)_\varepsilon
\]
is injective. It follows that
\[
|T|\le p_{m-1}^{\,q},
\qquad
P_k(m)\le p_{m-1}^{\,q}+1.
\]

This also justifies the stated Mirsky partitions and their successive refinement. Restricting to an antichain class cannot invalidate any chain-size bound.

**Theorem 7, lower bound (lines 147–149): PROVED.** Put
\[
r'=m-4,\qquad N=p_{m-3}.
\]
For \(m\ge5\), Theorem 1 supplies an \(N\)-leaf tree \(T_0\) whose agreement sets have at most
\[
r'+1=m-3
\]
leaves.

Subdividing an edge gives a valid rooted version for substitution. Successive substitutions produce a binary unrooted tree on \(N^q\) word-labelled leaves. Because distinct levels receive distinct normalized sign vectors, two words have type \(\varepsilon^{(j)}\) exactly when their first differing coordinate is \(j\).

The endpoint argument is valid with a loss of **two leaves total**. Suppose a common agreement set has a caterpillar order
\[
y_1,\ldots,y_s,\qquad s\ge5.
\]
Every other order representing this caterpillar differs only by reversal and exchanges within its two endpoint cherries. Deleting \(y_1\) and \(y_s\) leaves
\[
Y'=\{y_2,\ldots,y_{s-1}\}.
\]
Each endpoint cherry now contributes only one leaf. Thus all restricted orders on \(Y'\) coincide or are reversals, and every pair in \(Y'\) has one common type \(\varepsilon^{(j)}\).

Since each type occurs at only one level, every pair of words in \(Y'\) first differs at coordinate \(j\). Hence all words have a common prefix of length \(j-1\), and their \(j\)-th coordinates are pairwise distinct. They select one leaf from each of distinct substitution blocks at this level.

The induced unrooted tree is therefore exactly the restriction of \(T_0\) to these coordinate values. Any subdivided root disappears when degree-two vertices are suppressed. Moreover, \(\pi_1\) orders these coordinate values naturally. Thus \(Y'\) corresponds to an agreement set of \(T_0\), giving
\[
s-2\le m-3,\qquad s\le m-1.
\]
This proves
\[
P_k(m)\ge p_{m-3}^{\,q}+1.
\]

The separate \(m=4\) treatment is sufficient. What matters in the construction is the distinct sign vector at each level; literal alternation in every individual order is unnecessary.

**Corollary 8 (lines 133–139): PROVED.** Maximality of \(L\) gives
\[
p_{L-1}^{\,q}<n\le p_L^{\,q}.
\]
Since these quantities are integers,
\[
P_k(L)\le p_{L-1}^{\,q}+1\le n,
\]
whereas
\[
P_k(L+3)\ge p_L^{\,q}+1>n.
\]
Therefore
\[
\boxed{L\le g_k(n)\le L+2.}
\]
Both endpoint inequalities are correct. This is a window of width two, containing three possible integer values.

With \(\alpha=1+\sqrt2\), Binet’s formula gives
\[
\log p_j=j\log\alpha-\log(2\sqrt2)+o(1).
\]
Inverting the preceding inequalities yields, for fixed \(k\),
\[
L=\frac{\log n}{q\log\alpha}+O_k(1).
\]
The width-two window consequently proves
\[
\boxed{
g_k(n)=
\frac{\log n}{2^{k-2}\log(1+\sqrt2)}+O_k(1).
}
\]

**Remark 1 (line 151): PROVED.** On a chain of one type, all the caterpillars coincide. Restrict the additional \(l\) trees to that chain. If it had more than \(n_1\) leaves, the definition of \(n_1\) would supply a common \(m\)-leaf subtree, contradicting the hypothesis.

Thus every type-order has height at most \(n_1\). The same injective rank-vector argument gives at most \(n_1^q\) leaves. For \(l=0\), this includes \(n_1=m-1\).

**Theorem 9 (lines 155–157): PROVED.** Fix a type \(\varepsilon\) and a chain \(C\) of its partial order. Every subset of \(C\) remains a chain of that type. Rooted restriction preserves the rooted-triple relations defining increasing and decreasing chains. Therefore \(R|C\) satisfies
\[
a(R|C)\le a_\varepsilon,\qquad
d(R|C)\le d_\varepsilon.
\]
Theorem 3 implies
\[
|C|\le D(a_\varepsilon,d_\varepsilon).
\]
Applying the rank-vector injection with these type-dependent bounds proves
\[
|R|\le\prod_\varepsilon D(a_\varepsilon,d_\varepsilon).
\]

For attainment, use the rooted substitution construction with the \(j\)-th factor
\[
R(a_{\varepsilon^{(j)}},d_{\varepsilon^{(j)}}).
\]
A type-\(\varepsilon^{(j)}\) chain with at least two leaves has a common prefix before coordinate \(j\) and distinct values at coordinate \(j\). Its rooted restriction is the corresponding restriction of the \(j\)-th factor: outer levels contribute only suppressed initial paths, and lower substitutions contribute one selected leaf per block. Hence every increasing or decreasing rooted chain of this type respects the prescribed bound. The leaf count is the required product.

The simultaneous-zero condition is sufficient. In fact, **it can be removed under the present “at most” formulation**. If either parameter is zero, then
\[
D(a,0)=D(0,d)=1,
\]
and a one-leaf factor satisfies both bounds, including when the other parameter is positive. The same construction therefore attains the product for all nonnegative parameters. This is an optional strengthening, not a correction needed for the stated theorem.

**Remark 2 (line 153): partly PROVED, with one literature correction.** The lower bound transfers to \(M_k(m)\) because the examples are also examples of \(k\) arbitrary binary trees. The upper-bound argument requires the caterpillar orders and supplies no corresponding bound for arbitrary trees.

The sentence describing Currie et al. is **WRONG as a description of their displayed Theorem 2**. Their equation (2.4), for \(m\ge6\) and \(k\ge3\), is
\[
M_k(m)\le R^4_{2^{k-1}}(m)
\le \operatorname{tw}_3\!\left(
2^k(k-1)m+O(\log k)\right),
\]
where \(\operatorname{tw}_0(x)=x\) and
\(\operatorname{tw}_{i+1}(x)=2^{\operatorname{tw}_i(x)}\).
Thus the fixed-\(k\) bound is triple exponential in \(m\). The stated \(O\)-term concerns \(k\to\infty\); the fixed-\(k\) interpretation also follows from their Ramsey recurrences (2.1)–(2.2). Their abstract and introductory prose use “four-times,” but the displayed theorem and its proof use \(\operatorname{tw}_3\). [Currie et al., §2, Theorem 2](https://arxiv.org/html/2607.12778v2#S2)

Replace the sentence by:

> For fixed \(k\ge3\), [9, Theorem 2] gives a three-times iterated exponential upper bound in \(m\), for \(m\ge6\).

**Snir–Yuster: PROVED as source attribution.** Their \(h(k)\) concerns arbitrary unrooted binary phylogenetic trees; \(h^*(k)\) restricts every tree to be a caterpillar. Section 5 states
\[
h(2)=h^*(2)=6,\qquad h(3)>h^*(3)=10.
\]
Figure 4’s caption reads:

> Three unrooted phylogenetic trees, each on taxa set \([10]\) with no common quartet

This supports lines 153 and 174. It proves \(h(3)\ge11\), not \(h(3)=11\). The diagram’s edges were not independently checked because image retrieval failed; the source’s statement and caption were accessible. [Snir–Yuster, §5 and Figure 4](https://arxiv.org/html/2602.23096v1#S5)

**Kleinman: PROVED as source transcription.** Reference [11] is Aaron Douglas Kleinman, *Combinatorial Phylogenetics of Reconstruction Algorithms*, Berkeley PhD thesis, 2012. Printed page 54, PDF page 63, defines:

> Define \(f_C(n)\) to be the smallest number such that if \(|X|\ge f_C(n)\) and \(T_1,T_2\) are caterpillar \(X\)-trees, then \(\operatorname{MAST}(T_1,T_2)\ge n\).

The complete statement of **Theorem 4.1.8** is
\[
n^2-2n-2\le f_C(n)\le n^2-2n-1.
\]
These are **unrooted binary leaf-labelled caterpillars**, so \(f_C(m)=\kappa_2(m)\), rather than \(P(m)\). Line 183 identifies the correct extremal problem. [Kleinman, p.54](https://escholarship.org/content/qt6cp9n3nj/qt6cp9n3nj.pdf#page=63)

I found no general exact formula for \(f_C\) in §§4.1 or 4.3. Page 52 states \(f(4)=6,f(5)=13\) for unrestricted pairs; combining \(f_C\le f\) with the displayed lower bound gives
\[
f_C(4)=6,\qquad f_C(5)=13.
\]
These are deductions here, not an explicit general \(f_C\) formula. The printed theorem omits a range—its upper bound fails at \(n=3\). Page 57 also recalls \(-3\) instead of \(-2\) and ends with \(f\) instead of \(f_C\); cite page 54 precisely. [Kleinman, Chapter 4](https://escholarship.org/content/qt6cp9n3nj/qt6cp9n3nj.pdf#page=60)

**Quartet computation (line 166): enumeration logic PROVED; results numerical.** In `quartet3.cpp:11–28`, every extension inserts the new maximum leaf on every edge and in every second-order position. Deleting that leaf and suppressing its attachment vertex recovers its parent, so this exhausts the possibilities. Fixing \(0\) before \(1\) removes only reversal. Lines 22–26 correctly test agreement of the newly completed quartets. For \(n\ge5\), the caterpillar control correctly uses the characterization by exactly two cherries.

An independent subset dynamic program was written from edge-split definitions before inspecting the supplied code. It fixes the first caterpillar, forbids every split that would display a quartet already common to the two caterpillars, and constructs trees from compatible binary subdivisions. It exhausts nine-leaf order classes modulo caterpillar symmetries, then extends every viable restriction to ten and eleven leaves.

A counting version gave:

| Leaves | Eligible order–tree pairs, arbitrary third tree | Third tree also a caterpillar |
|---:|---:|---:|
| 9 | 537,712 | 259,744 |
| 10 | 192 | 0 |
| 11 | 0 | 0 |

Here the first order is fixed and the second order is counted up to reversal. Therefore the independently confirmed numerical conclusions are
\[
\boxed{P_3(4)=11},\qquad
\boxed{\kappa_3(4)=10}.
\]

There is a **GAP in the saved output’s provenance alone**: `quartet3.cpp:29` does not print its requested search cap. A “largest 10” output does not by itself certify that level 11 was attempted. Record the commands `quartet3 11` and `quartet3 10 cat`, or explicitly print the next-level zero. The independent DP repairs this gap for the conclusions above.

**Rooted computation (line 167): enumeration logic PROVED; results numerical.** The recurrence in `rooted2.cpp:12–17` correctly either inherits a chain within one child or prepends its first leaf to a chain in the opposite child. Lines 20–23 try every attachment edge, attachment above the root, and second-order position.

The four single-type maxima were reproduced:
\[
3,\ 5,\ 5,\ 7.
\]
An independent rooted-triple DP reproduced the all-ones counts for \(n=1,\ldots,9\):
\[
1,\ 2,\ 14,\ 138,\ 1330,\ 9970,\ 49138,\ 138310,\ 172550.
\]
For this case every monotone triple must have its middle leaf as outgroup. The resulting requirements prohibit a monotone four; the two increasing/decreasing ending ranks then give \(n\le9\). Thus the maximum \(9=D(1,1)^2\) is independently confirmed.

**Product computation (line 168): bounds PROVED; witnesses numerical.** The parameter mapping is consistent:
\[
r_1=m-4,\qquad N=p_{r_1+1}=p_{m-3}.
\]
The three-level examples with three orders use three of the four available types, as indicated in the manuscript.

Independent edge-split checks verified the following witnesses. Product trees and orders were obtained from the supplied builders; the agreement tests used a separate quartet implementation.

| Leaves | \(m\) | Maximum with prescribed orientations | Control agreement size verified |
|---:|---:|---:|---:|
| 4 | 5 | 4 | 4 |
| 8 | 5 | 4 | at least 5 |
| 16 | 5 | 4 | at least 5 |
| 25 | 6 | 5 | at least 6 |
| 144 | 7 | 6 | at least 7 |
| 125 | 6 | 5 | at least 6 |

The matching upper bounds follow from the proved construction argument. The controls are lower bounds, which suffice to establish the claimed increase. All 600 supplied random rank-partition trials were also rerun successfully.

**Verification limits and records.** The environment rejected `nice -n 15`; the heavy rerun line was stopped. The original quartet and all-ones rooted enumerators were run only through seven leaves. The full product search completed the 4-, 8-, 16- and 25-leaf cases, then reached a self-imposed CPU limit at 144 leaves before reaching 125. The independent DP and witness checks cover the reported conclusions without claiming those larger original searches completed.

The independently checked programs and records are in the designated working folder:

- `computation/split.cpp`, `split.log`;
- `computation/count.cpp`, `count.log`;
- `computation/triplets.cpp`, `triplets.log`;
- `computation/product_witness.py`, `product_witness.log`;
- `computation/smoke.log`, `product.log`, `environment.log`.

The counting DP, rooted-triple DP, product witnesses and 600 random trials were freshly rerun successfully during final verification. No Lean process was run, and the frozen files were not modified.

This was not a blind review: the manuscript diff exposed the new proofs before all independent rederivations were finished. The independent quartet DP preceded inspection of the author’s implementation. Literature inspection covered the three requested primary sources on 24 December 2026 JST; no priority claim is made.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about Draft 3 of [AMR-2026-062](../papers/common-subtrees-caterpillars-and-a-tree/paper.md); its line numbers and the checksum refer to that draft, which is not included. The numbering of the results is the one of the paper. After the report Remark 2 was corrected and rewritten, and the condition on zeros in Theorem 9 was removed as the report suggests; the program `quartet3.cpp` now prints the sizes that it tried. These and the other changes listed in Section 9 of the paper were checked in a confirmation review, [ANS-627](ANS-627-codex-062-confirm.md). "ANS-616" is the [report on Draft 2](ANS-616-codex-onecat-pell.md). The request number was removed, and the names of two internal folders were removed or replaced by the number of the draft; nothing else was changed. The programs of the review and their logs are not included. SHA-256 of the original report: `b3267d2c7e0061cec10cf96e189d010ccf5828155e0ed4da550d95eed23fcaac`.
