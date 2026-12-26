# ANS-847 — Referee report on simultaneous histories and Huffman trees

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the first draft of [AMR-2026-115](../papers/simultaneous-histories-huffman-trees/paper.md); its line numbers refer to that draft. There Lemma 3 was stated for linked pairs, with the proof that is now in Appendix A. The statement about trees with different numbers of children that it calls wrong was corrected afterwards. The reviewer could not open the Zenodo record [S]. The programs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `74a681165443eb13cfd5534e261a456cae338044385b4122eea0fd951c5039b0`.

**Theorem 1 is CORRECT.** The proof establishes the fixed-event maximum for every admissible leaf count and every \(r\ge2\). It settles both conjectures in their intended Huffman-tree sense. The printed formula identifying the tree in the general-arity source needs a ceiling in place of a floor. **Line 27 is WRONG** for \(n=3,\ r\ge3\). This affects the extension to trees of varying degrees, outside the two fixed-degree conjectures.

**Lemma 3 follows from a known four-functions result.** Christofides’s Lemma 2.3 gives both coefficientwise inequalities after grouping pairs of assignments by their used labels and their unordered values at each vertex. The argument below also removes the linkedness hypothesis.

**COMPUTED.** I compared every event count on **7,812,238,846** unordered shapes across the three arities. I found no violation. The prior-work search was incomplete, particularly for DataCite and the subsequent records of Z. He. I make no priority claim.

The SHA-256 of the supplied `paper.md` agrees with its entry in the frozen `ALL-SHA256SUMS`. The digest begins `1251db78`, which differs from the prefix `732916b1` in the request. All manuscript line numbers below refer to that manifest-matching copy dated 26 December 2026.

## 1. Faithfulness to the conjectures

### The two statements

The following quotations preserve the wording of the arXiv v1 texts, with mathematical notation typeset and line breaks removed.

**Dickey and Rosenberg, Conjecture 20(ii), §7, p. 11.** [arXiv:2602.07426v1](https://arxiv.org/html/2602.07426v1#Thmtheorem20)

> (ii) Further, this same unlabeled topology has the largest number of tie-permitting labeled histories with exactly \(z\) events, \(\lceil\log_r n\rceil\leqslant z\leqslant(n-1)/(r-1)\). This topology is not necessarily unique in having the maximal value.

**Dickey and Rosenberg, Conjecture 14(ii), §3.2.3, p. 11.** [arXiv:2511.16799v1](https://arxiv.org/pdf/2511.16799v1#page=11)

> (ii) Further, this same unlabeled topology has the largest number of tie-permitting labeled histories with exactly \(z\) events, \(\lceil\log_2 n\rceil\leqslant z\leqslant n-1\). This topology is not necessarily unique in having the maximal value.

### Definitions and scope

**CORRECT — lines 9, 13, 17, 31–35.** In the general conjecture every internal vertex has exactly \(r\) children. In the binary conjecture every internal vertex has exactly two. The comparison is among rooted, unordered shapes and counts histories for any one fixed labeling of the leaves. A labeling distinguishes the actual vertices in isomorphic sibling subtrees. One neither divides by automorphisms nor multiplies by the number of leaf labelings. Counting edges gives \(rw=n+w-1\), hence \(n=1+(r-1)w\). [Dickey–Rosenberg, definitions in §2](https://arxiv.org/pdf/2511.16799v1#page=2) · [General-arity definitions and §7](https://arxiv.org/html/2602.07426v1#S7)

An event is a nonempty set of internal vertices with the same time. Events are ordered from the leaves toward the root. Thus exactly \(z\) events means a surjection to \([z]\) with strict increase from each internal child to its parent. Transitivity gives strict increase along every ancestral path. The root alone has the last label. The sentence in the binary source saying the map is “not injective” must mean that injectivity is optional, since the source explicitly includes \(z=w\). The manuscript uses the correct convention. [Binary source, §2 and §3.2.3](https://arxiv.org/pdf/2511.16799v1) · [General source, §7](https://arxiv.org/html/2602.07426v1#S7)

A tree with a history using \(z\) events has height at most \(z\), so \(n\le r^z\). Surjectivity gives \(z\le w\). The single leaf has the empty history at \(z=0\). Line 17 covers the full requested range and the zero coefficients outside it.

**CORRECT — lines 15, 19, 21, with a necessary qualification about the source formula.** For \(s>0\) entries of total \(t\), choose \(k\) with \(sq_k\le t\le sq_{k+1}\). Divide \(t-sq_k\) by \(q_{k+1}-q_k=r^k\). The quotient counts upper endpoints, and a positive remainder specifies the one intermediate entry. An exact shared endpoint gives the same constant multiset in both intervals. Under \(c\mapsto1+(r-1)c\) this is precisely the normal sequence of leaf weights in the general paper. [Definition 10 and §5](https://arxiv.org/html/2602.07426v1#S5)

Starting with unit weights, merging \(r\) lower endpoints produces an upper endpoint. When fewer than \(r\) lower endpoints remain, the merge takes them all, any intermediate weight, and enough upper endpoints to fill the group. The unmerged weights are then all upper endpoints, and the new weight is in the next interval. Rechoose the interval at a constant upper endpoint. While a merge remains, there are at least \(r\) trees because the forest count is \(1\bmod(r-1)\). Every merged group is balanced, and equal weights have identical shapes by induction. This proves the shape identification for every tie-breaking choice.

In the binary source, Theorem 7 chooses the power of two \(t=2^{\lfloor\log_2((n-1)/3)\rfloor+1}\) for \(n\ge3\). Equivalently \(3t/2<n\le3t\). For \(n\le2t\) the other child has size in \((t/2,t]\), and for \(n\ge2t\) it has size in \([t,2t]\). These are precisely the balanced children. The split at \(n=2\) is \(1,1\). [Theorem 7, p. 6](https://arxiv.org/pdf/2511.16799v1#page=6)

**WRONG as printed in the source — Proposition 17 and Theorem 19 of the general paper.** Line 19 correctly flags the rounding problem. With \(p=\lfloor\log_r n\rfloor\), put \(L=r^{p-1}\), \(U=r^p\). For the displayed children \((s-1)\) copies of \(L\), one \(L+b\), and \(r-s\) copies of \(U\), the correct choice is
\[
s=\left\lceil\frac{rU-n}{U-L}\right\rceil,\qquad
b=n-[sL+(r-s)U].
\]
It gives \(1\le s\le r\) and \(0\le b<U-L\). The printed floor gives \(s=0,b=-4\) at \(r=3,n=23\), hence a negative multiplicity. The ceiling gives \(5,9,9\). The algorithm and the normal-sequence description pick the intended tree unambiguously. I would put this example and the corrected formula on line 19. [Proposition 17](https://arxiv.org/html/2602.07426v1#S5.S3) · [Theorem 19](https://arxiv.org/html/2602.07426v1#S6)

**PROVED — full scope of both parts (ii).** The intended topology maximizes every \(E(T,z)\). The nonuniqueness qualification is real. For binary \(n=13,z=4\), the root leaf splits \(8+5\) and \(7+6\), with Huffman children, both give 2. For ternary \(n=23,z=3\), the splits \(9+9+5\) and \(9+7+7\) both give 1. In the binary example the available three labels below the root give products \(1\cdot2\) and \(1\cdot2\). In the ternary example each child has only one assignment from two labels. Theorem 1 gives maximality in each example. [Binary Figure 4](https://arxiv.org/pdf/2511.16799v1#page=12) · [Ternary Figure 3](https://arxiv.org/pdf/2602.07426v1#page=11)

## 2. Proof audit

All statements in this section are **PROVED** except where explicitly identified as a correction or a computational report.

### Counting, the two orders, and rooting

| Lines | Verdict | Verification |
|---|---|---|
| 31–35 | **CORRECT** | Choose the \(z\) used labels and compress them in increasing order. This gives a bijection with a \(z\)-event history and a \(z\)-subset of \([j]\). |
| 37–43 | **CORRECT** | For subsets of sizes \(a,b\) with union of size \(z\), choose the union, the first subset, then the \(a+b-z\) common elements in it. This gives the printed product coefficients. Write \(gg'-ff'=(g-f)g'+f(g'-f')\). The hockey-stick identity shifts each binomial basis element up one degree under \(S\). |
| 45–51 | **CORRECT** | Conditioning on root label \(x+1\) makes the children independent with palette \([x]\). Equal child shapes still represent distinct vertex sets. A leaf contributes the constant 1. |
| 53 | **CORRECT** | Vandermonde gives the asserted substitutions and the nonnegative difference after removing the \(d=0\) term. Specialization at \(d=0\) retains exactly the \(y=0\) coefficients. |
| 55–69, Lemma 2 | **CORRECT** | On a basis element, the diagonal contributes \(\mathbf1_{b=0}\binom{j}{a+1}\). The triangle contributes \(\binom{j}{a+b+2}+\mathbf1_{b>0}\binom{j}{a+b+1}\). The rectangle contributes the sum below. |

For the rectangle the exact answer is
\[
\sum_{c=0}^b
\left(\binom j{a+c+1}+\mathbf1_{c>0}\binom j{a+c}\right)
\binom e{b-c+1}.
\]
Split \(y-x=(j-x)+(y-j)\), sum on \(y\), then apply Pascal at \(j-x\) and Vandermonde on \(x\). This also handles \(e=0\) and \(b=0\).

### Lemma 3

**CORRECT — lines 73–90.** Parent closure realizes the internal vertex sets in ordered positions. Intersection and union preserve closure. Every child pair is linked, including when the parent pair is comparable. Each child union has size strictly less than \(|D|\). If one set is empty the symmetric comparison is equality and the only nontrivial ordered comparison is \(F(i)\preceq_2 F(i+d)\).

**CORRECT — lines 90–113, stage 1.** The equal child pairs can all go in \(L\). The remaining comparable pairs are partitioned by the direction of inclusion. There is at most one exceptional pair. With the paper's notation the two favorable products are \(UV\gamma,U_0V_0\delta\), and the two original products are \(U_0V\alpha,UV_0\beta\). For example,
\[
UV\gamma-U_0V\alpha=uV\gamma+U_0V(\gamma-\alpha).
\]
The other comparison follows with the roles interchanged. Expanding the symmetric difference gives
\[
U_0V_0(\gamma+\delta-\alpha-\beta)
+U_0v(\gamma-\alpha)+uV_0(\gamma-\beta)+uv\gamma .
\]
All four summands belong to the cone. In particular the coefficient of \(U_0v\) involves \(\alpha\), and that of \(uV_0\) involves \(\beta\). The assignment of the two subtractions is correct. No positivity of \(\delta-\alpha\) or of \(\delta-\beta\) is needed.

**CORRECT — lines 115–128, stage 2.** The summation domain is the square \([0,j)^2\) plus the strip \([0,j)\times[j,j+e)\). The square contributes its diagonal and the paired off-diagonal values \(\Phi(x,y)+\Phi(y,x)\) for \(x<y\). The strip always has \(x<y\). Thus the proof only needs cone membership with the arguments in increasing order. For the symmetric comparison, \(\Psi\) is already symmetric, giving factor 2 on the strict triangle and factor 1 on the diagonal and strip. This verifies both splittings, including \(e=0\).

### A four-functions proof without linkedness

**CORRECT with a stronger conclusion — lines 75–86, 187, 196.** The useful result is Christofides, Lemma 2.3, a set-difference form of the ordinary four-functions theorem. The rank-generating inequalities in Christofides, Theorem 1.5, and Björner, Theorem 2.1, do not directly convert powers of \(q\) into the two binomial bases. The following reduction proves the required coefficient statement. [Christofides, pp. 3–4](https://arxiv.org/pdf/0909.5137#page=4) · [Björner, §2](https://arxiv.org/pdf/0906.1389#page=3)

Write \(C=A\cap B,D=A\cup B\). For a pair of maps with palettes \([i]\) and \([i+d]\), record the union of used labels in the first \(i\) positions and in the last \(d\) positions. If the two support sizes are \(a,b\), increasing compression within the two intervals gives a count independent of the chosen supports. It is the coefficient of \(\binom ia\binom db\). Thus fix the supports. Call labels in the second interval high.

Fix also, at each vertex of \(C\), the unordered pair of values appearing there, and at each vertex of \(D\setminus C\), its single value. These data preserve the supports under every reassignment. Encode a choice by a subset \(X\) of the vertices with distinct paired values or a single value. Membership means that the first map takes the larger value, or takes the single value. Equal pairs need no bit.

The edge constraints on these bits are particularly simple.

* On a common parent and common child with sorted values \(p_-\le p_+\) and \(c_-\le c_+\), feasibility requires \(p_->c_-\) and \(p_+>c_+\). If \(p_-\le c_+\), the two larger values must go to the same map. Otherwise either orientation works. In the forced case both pairs are unequal.
* On a common parent and a single child of value \(c\), one needs \(p_+>c\). If \(p_-\le c\), the child and the larger parent value must go to the same map.
* On two single vertices joined by an edge, both belong to the same original tree by parent closure. Their values must have the correct strict order and their bits must agree. A single parent with a common child is impossible.

After discarding impossible data, all edge restrictions are equalities between bits. Subset difference preserves these equalities. For \(A,B\) the single vertices have prescribed bits, namely 1 on \(A\setminus B\) and 0 on \(B\setminus A\). For \(C,D\) they must all be 0. If \(X,Y\) are two admissible original choices then both \(X\setminus Y\) and \(Y\setminus X\) have this latter property.

For the first inequality of (3), all high values must be in the second map. A paired vertex with two high values is impossible, and every bit corresponding to a high value is forced to 0. Both differences preserve that restriction. For the second inequality interchange \(A,B\).

For (4), keep the tree order \(A,B\) and count both choices of which map has the larger palette. If there are high values, they must all occur in the same map, so the corresponding bits must all agree. This condition too is preserved by the two differences. With no high values each admissible orientation is counted twice on both sides.

Let \(f,g\) be the indicators of the original and target orientation families for the chosen comparison. We have proved
\[
f(X)f(Y)\le g(Y\setminus X)g(X\setminus Y).
\]
Christofides’s Lemma 2.3 gives \((\sum f)^2\le(\sum g)^2\). Take square roots and sum over the fixed vertex data. This works for each support pair separately, proving (3) and (4) for **all** parent-closed \(A,B\). It also explains why a numerical search for an unlinked counterexample could fail. The manuscript’s linked-pair proof stands independently.

### Proposition 4 and Lemma 5

**CORRECT — lines 132–136.** The increment at level \(k\) has capacity \(r^k\). Each full child block changes its internal size from \(q_{k-1}\) to \(q_k\), and a partial block recursively gives the intermediate child. This proves the canonical representation, including empty and full levels.

**CORRECT — lines 138–142.** With both remainders positive, placing them in the same block leaves \(r-1\) blocks available to each family independently. Incomparability in the common partial block survives every choice outside it. With zero remainders one can reserve a block for each side alone and fill the remaining requirements from the other \(r-2\) blocks. With exactly one positive remainder, including its block and omitting a full block works whenever the second family has a full block. Otherwise avoid its partial block. These constructions cover \(r=2\) and \(k=1\). The base \(k=0\) has no admissible positive proper sizes.

**CORRECT — line 144.** The new excesses have the original sum, and incomparability strictly increases the larger excess. It is bounded by \(N\). The endpoint sentence refers to the excesses \(n,n'\). For clarity, replace “one of the numbers is \(0\) or \(N\)” by “one of the two excesses is \(0\) or \(N\).” The balanced internal sizes then follow by adding \(q_k\).

### Lemma 7 and Proposition 6

**CORRECT — lines 152–154.** An exchange across \(q_l\) decreases the sum of squares by \(2(x_j-q_l)(q_l-x_i)>0\). When no such exchange remains there is no perfect size strictly between the minimum and maximum, so a common interval exists. Within this fixed interval Proposition 4 reduces the number of interior entries by at least one. The two phases have separate termination arguments. The product inequality follows at each step by multiplication in the cone. Rooting uses \(S\) on lines 43–48 and 178.

**CORRECT — lines 148, 156.** Put \(q'=q_{l-1}\), \(q=1+rq'\), \(m=a+b-q\). Then \(b<m<a\), in particular \(m\ge1\). Balanced root decompositions give \(a_i\ge q'\) and, for \(b>0\), \(b_i\le q'\). The induction is simultaneous over every perfect pivot at smaller total. Lemma 7 at total at most \(a+b-1\) uses only previously established instances of Proposition 6. Proposition 4 has already been proved independently.

**CORRECT — line 158, part (a).** Every strict exchange fixes at least one more entry at \(q'\) and keeps the two groups on their designated sides. Once either group is entirely \(q'\), remove its product \(p_q\). The remaining \(r\) entries sum to \(m-1\). The original total here is \(a+b-2\).

**CORRECT — line 160, part (b).** A move with \(b_1\) across \(q\) leaves \(m-1\) for the other \(r\) factors. For the second bound, after \(j\) exchanges the moving entry is \(a-\sum_{i\le j}(q'-b_i)\), decreasing to \(m\). The hypothesis \(m\ge q'\) keeps every exchange legal. Equality at the pivot is an identity move.

**CORRECT — lines 162–166, part (c).** The total is \(a+b-1=m+rq'=q+m-1\).

| Lines | Range | Verification |
|---|---|---|
| 163 | \(m\le q'\) | The moving entry is \(b+\sum_{i\le j}(a_i-q')\), increasing to \(m\le q'\). Every donor is at least \(q'\). The result is \(F_mp_q\). |
| 164 | \(q'\le m\le q\) | The target entries \(m,q',\ldots,q'\) are balanced, with sum \(m+rq'\). Lemma 7 applies directly. |
| 165 | \(q\le m\le q_{l+1}\) | Since \(rq'\le m-1\le rq\), the \(r\) child sizes for \(m\) are in \([q',q]\) with at most one interior entry. Adjoining \(q\) keeps them balanced. |
| 166 | \(m>q_{l+1}\) | Then \(a>q_{l+1}\), so every \(a_i\ge q\). The move with \(b<q\) leaves \(a_1+b-q\ge0\) and the remaining \(r\) sizes sum to \(m-1\). |

At \(m=q'\) and \(m=q\) the overlapping prescriptions agree. For \(q'=0\) the case \(b=0\) requires no definition of \(p_0\).

**CORRECT — lines 168–174.** Splitting the square by the relative order of the two root values gives the stated identity for \((Sf)(Sg)\). For \(m\le q\) use (c) for \(p_qF_m\) and the first bound of (b) for \(F_qp_m\). For \(m\ge q\) reverse the assignment of the cross terms, invoking \(m\ge q'\). Part (a) handles the diagonal. When \(b=0\), only \(S(p_aF_0)\) is needed and either target cross term supplied by (c) suffices. All applications of the inductive hypothesis have strictly smaller total, even if the pivot changes.

**CORRECT — lines 17, 178, Theorem 1.** Induction on the number of internal vertices first replaces each child by the Huffman tree of that size. Lemma 7 balances the resulting \(r\) sizes of total \(w-1\), and \(S\) preserves the comparison. Reading the coefficients of (1) gives all fixed-event inequalities simultaneously.

### The two uniqueness assertions

**CORRECT — lines 23–25, Corollary 2.** Equality of totals forces equality at \(z=w\), where the labels are all distinct. The cited tie-free uniqueness gives the result for the uniform-weight Huffman tree. The following independent argument avoids reliance on the erroneous rounding in the citation. [General paper, §6](https://arxiv.org/html/2602.07426v1#S6)

For each internal vertex \(v\) let \(s_v\) be its internal subtree size. Interleaving the distinct child orders gives \(E(T,w)=w!/\prod_v s_v\) by induction. The \(k\) smallest internal sizes form a descendant-closed forest, since sizes increase strictly toward the root. Including unused leaves as singleton components yields a forest on \(n\) unit leaves with \(k\) merges. Its sum of internal leaf weights equals its total leaf depth. Among forests with that number of merges, Huffman minimizes total weighted depth. Indeed, in an optimal forest one can put the \(r\) lightest weights on sibling leaves of maximum depth by exchanging weights, then contract that sibling group and induct. The added cost is exactly the sum of those weights.

Huffman merge weights are nondecreasing. Its first \(k\) merges therefore minimize every ascending prefix sum of internal leaf weights, hence also of internal sizes by the affine conversion. For any ascending list \(s\),
\[
\sum_i\min(s_i,t)=\min_k\left(\sum_{i\le k}s_i+(w-k)t\right).
\]
Integrating after subtracting \(w\) against \(dt/t^2\) from 1 to infinity gives \(\sum_i\log s_i\). Thus Huffman minimizes the product, with equality only for identical size multisets, since the continuous truncated sums then coincide and determine the list. Processing equal lists in ascending order forces each merge to use the \(r\) smallest available weights, whose sum is the prescribed next Huffman weight. The equal-weight shape is unique by line 19. This proves the strict tie-free step.

**WRONG — line 27.** The assertion that the binary maximizer is “the only tree with the largest total number” for degrees from 2 through \(r\) fails at \(n=3,\ r\ge3\). The three-leaf star has one history with one event. The unique binary shape has one history with two events. They exhaust the shapes and tie for the total. The cited Theorem 13 states existence of a binary maximizer. Its wording does not give the claimed strict comparison against every nonbinary shape. [Dickey–Rosenberg, Lemma 12 and Theorem 13](https://arxiv.org/pdf/2511.16799v1#page=11)

**Repair, PROVED.** Except at \(n=3,\ r\ge3\), the uniqueness conclusion holds. At a vertex \(v\) of degree at least three, group two children under a new binary vertex \(u\). Inject old histories by inserting a singleton event for \(u\) immediately before the event of \(v\), shifting subsequent labels. Deleting that event recovers the original history. If \(v\) has an internal child, leave one such child outside the group. Then \(u\) and that child are incomparable and can tie, giving a history outside the image. The same argument applies if an internal vertex elsewhere is incomparable with \(v\). Two incomparable vertices can always be tied by scheduling all their strict internal descendants first, then the pair, then the rest in a compatible order. In the remaining case all children of \(v\) are leaves and all other internal vertices are its ancestors. The internal vertices form a chain with just one history. For \(n\ge4\) a binary tree containing two incomparable cherries has at least two histories. Thus no nonbinary tree can maximize for \(n\ge4\). The one- and two-leaf cases are immediate.

## 3. Independent exact computations

### Exhaustive comparison by shape and event count

**COMPUTED — lines 17, 178, 180–185.** I wrote `shapes.cpp`, `binary.cpp`, `audit.py`, `extra.py`, and `verify_counts.py` from the definitions. I did not use the manuscript’s checking program. The ranges below include the single leaf. Each arity was run separately. The largest runs used a wall-clock alarm below ten minutes. Only shapes through half the maximum internal size were retained, keeping the calculation below the requested memory limit.

| \(r\) | Internal vertices \(w\) | Maximum leaves | Shapes at largest \(w\) | All shapes through limit | Coefficients compared, \(0\le z\le w\) |
|---:|---:|---:|---:|---:|---:|
| 2 | 0–29 | 30 | 1,406,818,759 | 2,445,263,286 | 71,548,023,458 |
| 3 | 0–26 | 53 | 1,891,993,344 | 3,037,892,650 | 80,178,322,400 |
| 4 | 0–25 | 76 | 1,477,016,717 | 2,329,082,910 | 59,208,903,171 |
| **Total** | | | | **7,812,238,846** | **210,935,249,029** |

There were **zero violations**. For each \((r,w)\) exactly one shape matched the entire Huffman vector. This last test permits ties at individual \(z\).

The enumerator forms nondecreasing multisets of positive-size child identifiers, padding with leaves. A child larger than half the search ceiling is unique if present. Each such subtree is extended immediately with all allowable smaller siblings, recursively. All other roots are generated from the stored small shapes. This partitions the enumeration according to whether a large child occurs. Equal vectors are kept with their separate shape multiplicities.

For each shape I counted assignments into palettes of sizes \(0,\ldots,N\) by conditioning on the root label. Forward differences at zero recover the surjection counts. The comparison vector came from repeatedly merging the \(r\) smallest weights in a heap of unit leaves. A separate multiset count gave the same shape totals using
\[
T_0=1,\qquad
T_w=[x^{w-1}]\sum_{k=0}^r[y^k]\prod_{j=1}^{w-1}(1-yx^j)^{-T_j}.
\]
The next layers alone contain \(3,323,236,238\), \(5,034,704,828\), and \(4,053,631,757\) shapes respectively. I stopped at the largest completed layers within the per-run budget.

**Exactness.** The C++ code uses signed 128-bit integers. For \(N\le26\) the crude bound \(26^{26}<2^{127}\) suffices. For the binary run a tree of size \(s\) has \(\prod_v s_v\ge2^s/(s+1)\) by induction, since \(2(a+1)(b+1)\le s(s+1)\) for \(a+b=s-1\). Strict integer assignments into \([29]\) have count at most \(29^s/\prod_v s_v\), by giving each vertex an independent continuous uniform label and dividing the range into 29 equal bins. Strict bin order implies strict continuous order. Thus tree counts are bounded by \(29^s(s+1)/2^s\) for \(s\le29\), and two-child products by \(29^s(s+2)^2/(4\cdot2^s)\) for \(s\le28\), both below \(2^{127}\). Intermediate forward differences count assignments using specified extra labels, hence are nonnegative and bounded by the corresponding full-palette count. Partial root sums have nonnegative summands. These bounds cover the arithmetic before the final comparisons.

### Independent small counts, lemma tests, and controls

**COMPUTED.** The Python tests used arbitrary-precision integers and seed 847. They generated random internal sets by adding a uniformly selected available child position, including repeated shapes. Bivariate tests took successive finite differences in \(i,d\) on the full grid through the total degree in each variable. Univariate tests went through the polynomial degree. The following counts are per arity unless indicated.

| Result and lines | Independent check | Outcome |
|---|---|---|
| Definitions and (1)–(2), 13, 31–51 | 10 random trees at each \(w=0,\ldots,6\), all assignments in \([w]^w\) filtered for strict edges and initial-interval image, 210 samples overall | Exact agreement |
| Lemma 2, 55–69 | 200 random basis pairs \(0\le a,b\le6\), all three sums | Passed |
| Lemma 3, 77–128 | 200 unrestricted pairs of sizes 0–6 and another 200 linked nonempty pairs of sizes 2–7. Tested both ordered differences and the symmetric difference, also at the child-product stage when applicable | Passed |
| Stages 1 and 2, 90–128 | On the latter 200 pairs, separately evaluated the expansion and both sum decompositions for \(0\le i,d\le3\). The exceptional child occurred 36, 39, 30 times for \(r=2,3,4\) | Exact identities |
| Lemma 5, 136–142 | 200 random positive proper size pairs with \(r^k\le64\), searching for witnesses and checking canonicality, incomparability, intersection, union and linkedness | Witness found in every trial |
| Proposition 4, 132–144 | 200 random same-interval pairs with \(q_{k+1}\le40\), including endpoints | Passed |
| Proposition 6, 148–174 | All strict triples \(b<q_l<a,\ a+b\le40\), testing the proposition and each applicable conclusion in (a), (b), (c) separately | 672 binary, 450 ternary, 394 quaternary, all passed |
| Lemma 7, 152–154 | 200 random multisets of length 1–9 with entries 0–8 | Passed |
| Products, rooting, Theorem 1, 43–51, 178 | 200 random product and summation tests and 200 random single-tree comparisons of sizes 0–8 | Passed |
| Huffman identification, 15–19 | Heap child sizes against balanced division for \(1\le w\le100\) | Agreed |

The four ranges in (c), in printed order, had case counts \((80,131,246,252)\), \((11,96,239,127)\), and \((16,196,90,104)\). Shared endpoints were counted in both applicable ranges. The program checks both targets at \(m=q\). In an initial test-harness run I evaluated \(p_w(j)\) as \(F_w(j-1)\), which failed the test of (b). I corrected the harness to evaluate the child product directly, equivalently \(F_w(j+1)-F_w(j)\), and reran the complete suite. The reported counts use the corrected run.

**Negative controls.** Replacing the binary Huffman comparator by the three-internal-vertex chain gives \(E(\text{chain},2)=0<1=E(H_3,2)\). The two full vectors are \((0,0,0,1)\) and \((0,0,1,2)\). The incorrect one-step variant on line 187 gives
\[
[\tbinom jz]\,(F_4F_2-F_5F_1)_{z=0}^{6}
=(0,0,0,0,-2,-5,-3).
\]
Here the notation denotes the list of binomial-basis coefficients. Both controls fail in the expected direction. The binary \(13\)-leaf check gives \(E(H_{12},4)=2\).

**Lines 180–187 — CORRECT for the mathematical examples independently reproduced.** The manuscript’s own execution time, exact random draws, and the provenance of its reported runs were outside my independent calculation. The unrestricted proof above resolves the question about linkedness in line 187.

## 4. Prior work and limits of verification

Searches conducted **26 December 2026 JST**, with the final local check at **12:35:44 JST**. These are search observations, separate from the proofs and counts.

* **Lines 193, 203–204 — CORRECT for the conjectures and their stated numerical ranges.** The binary source gives \(2\le n\le21\) in §3.2.3, and the general source gives odd \(3\le n\le29\) for \(r=3\) in §7. The general paper explicitly cites the earlier one as reference [8] and presents Conjecture 20 as a generalization. The authors’ publication list also records the journal version of the earlier paper and the in-press general paper. [Binary preprint](https://arxiv.org/abs/2511.16799) · [General preprint](https://arxiv.org/abs/2602.07426) · [Rosenberg laboratory publications](https://rosenberglab.stanford.edu/publications.html)
* **Lines 5, 194, 206 — GAP in independent source verification.** I could not retrieve the Zenodo record, DOI landing page, or DataCite metadata for the cited He paper. The web tool reported the endpoints inaccessible and the shell could not resolve the DataCite host. I attempted DataCite title/description and identifier searches, creator-name searches in both orders with dates after 3 December, and Zenodo and figshare web searches for the title, author, “tie-permitting,” “histories,” and “Huffman.” I could not enumerate all subsequent He records or confirm the abstract’s exact language, the full proof, or its scope. Attribute the account of [S] explicitly to the abstract consulted by the manuscript author. [Cited Zenodo DOI](https://doi.org/10.5281/zenodo.24803066)
* **Citing papers — partial coverage.** I searched both arXiv identifiers and titles, Dickey/Rosenberg with “simultaneity,” “Huffman,” “fixed events,” and the conjecture numbers, using web and literature searches. I verified the general paper’s citation of the binary paper. The accessible ResearchGate snapshot for the general paper reported zero resolved citations. The OpenAlex requests were inaccessible. I could not verify a complete set of citing papers or a later resolution from those searches. [General paper, references and §7](https://arxiv.org/html/2602.07426v1#S7) · [ResearchGate citation page](https://www.researchgate.net/publication/400603888_Maximally_probable_tree_topologies_with_r-furcation)
* **Line 195 — CORRECT at inspection.** The specified issue was open, dated 2 December, with zero comments. Its statement uses an equal-weight \(r\)-way merge and counts strict surjections for one fixed leaf labeling. It cites Conjecture 20(ii) and describes the tie-free endpoint. [Okidoki9903/unsolved-science issue 4042](https://github.com/Okidoki9903/unsolved-science/issues/4042)
* **GitHub coverage — partial.** I searched issues and pull requests in the three requested repositories for the two identifiers, “tie-permitting,” and “Huffman” together with “histories.” The earlier identifier occurs in a search log in an unrelated OEIS problem. The code-search API returned HTTP 429. I also checked the local `upstream/main` snapshot `382e5f7d5de` for the identifiers and relevant phrases in biology and physics, and searched the available kiwi ranking, exclusions, withheld list, README and tree index. I found no applicable proof in those checks. Repository-wide remote code coverage remains incomplete. [trureturing issue 27085](https://github.com/the-omega-institute/trureturing/issues/27085) · [open-math-agents](https://github.com/lefttosolve2/open-math-agents) · [kiwi-math-slopdrop](https://github.com/aadrianvv/kiwi-math-slopdrop)
* **Lines 187, 196 — CORRECT in substance, with bibliographic corrections.** The ordinary theorem is due to **Ahlswede and Daykin**, and the author of the \(q\)-FKG paper is **Björner**. Christofides proves the rank-weighted four-functions result and supplies the set-difference lemma used above. The latter settles the manuscript’s question about deriving Lemma 3. [Christofides, Lemma 2.3 and Theorem 1.5](https://arxiv.org/pdf/0909.5137) · [Björner, Theorem 2.1](https://arxiv.org/pdf/0906.1389)

**Final disposition.** The fixed-event theorem and its fixed-arity total-history corollary are **CORRECT**. The general source’s rounded recursive formula needs the ceiling correction. The varying-arity uniqueness claim on line 27 is **WRONG** at three leaves and is repaired above. The remaining **GAP** concerns the completeness of the bibliographic verification.
