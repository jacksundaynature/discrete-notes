# Referee report on *One modular extension step does not guarantee a tensor product with U₂,₃*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-410](../papers/modular-tensor-obstruction/paper.md), version 1. The referee worked in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer independently checked the flat counts and tensor obstruction. Section 6 now distinguishes Padró’s polymatroid example. The publication edits received no further referee review. The referee’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This copy adds the publication heading, this note and a final newline where needed. The heading replaces the original heading where present. Progress lines are omitted where present, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `7ddb4a3370ed27083d782c6a04f551c4234636c4849572c6111eb2ae68e215bb`.

CORRECT

**PROVED — CORRECT.** The 28-element example answers [§8, question 1 of the source](https://arxiv.org/pdf/2507.10709v2#page=47) in the negative. Every pair of subsets has a witnessing matroid extension using at most two new elements. The tensor argument rules out even a real-valued polymatroid product. I found no missing case or stronger assertion in the abstract.

**COMPUTED — CORRECT.** My independent programs reproduced the flat-pair counts and the two certificate values. I also ran both supplied Python programs sequentially and obtained byte-for-byte matches with both saved outputs.

## 1. Source and quantifiers

**PROVED — CORRECT.** `paper.md`, lines 9–33 and 141. I checked the definitions, the direction of the implication, and the question against version 2 of the cited source.

For \(k=1\), the quantifiers are \(\forall X,Y\subseteq\Omega\ \exists M',Z\). The extension must restrict to the original matroid, and \(Z\) must be spanned by both sets and have rank \(r(X)+r(Y)-r(XY)\). The source allows \(Z\) to contain old elements. Its reduction to a single quotient element for polymatroids does not impose a singleton witness on matroid extensions. The additional cardinality bound on all subsets of the extension matters here. [Source, §2, pp. 8–9](https://arxiv.org/pdf/2507.10709v2#page=10)

For the tensor product, one function on the entire product ground set must satisfy the rank identity on every rectangle. At \(k=1\) there is just one tensor operation. A matroid product would in particular be a normalized, nondecreasing, submodular real function with the specified rectangle values. The manuscript therefore rules out a class containing every product asked for in the question. [Source, §2, pp. 5–6](https://arxiv.org/pdf/2507.10709v2#page=7)

The forward implication is indeed Corollary 5.4. The non-Desargues example cited in line 33 admits the first product and fails at the second, as explained before Lemma 7.14 and in Corollary 7.15. The discussion in reference [2] also describes one-step extendability as necessary. [Source, §5.1](https://arxiv.org/pdf/2507.10709v2#page=21) · [Source, §§7–8](https://arxiv.org/pdf/2507.10709v2#page=46) · [Reference 2, pp. 4–5](https://arxiv.org/pdf/2612.37264#page=5)

## 2. Construction and triangle classification

**PROVED — CORRECT.** `paper.md`, lines 37–50, Lemma 1. Take two distinct points for each of the fourteen labels \(A_i,B_i,C_i,D_i,E_i,F_i\) for \(i=1,2\), and \(R,S\). Use juxtaposition for union. The five planes are
\[
H=A_1A_2D_1D_2,\quad K=B_1B_2S,\quad T=C_1C_2R,\quad
U=E_1E_2S,\quad V=F_1F_2R.
\]
Add the three pairwise unions from each of
\[
(A_1,B_1,C_1),\quad(A_2,B_2,C_2),\quad
(D_1,E_1,F_1),\quad(D_2,E_2,F_2).
\]
Two of the five planes share at most one block. Each displayed triple meets each of the five planes in at most one block, and different displayed triples are disjoint. Thus no point triple occurs twice among the seventeen planes. Completing with the uncovered point triples gives exactly one plane through every triple.

Declare all sets of size at most three independent, and declare a four-set independent exactly when it lies in no plane. For augmentation from size at most two any element of the larger independent set outside the smaller works. From size three, the larger independent set has four elements and cannot lie in the unique plane of the smaller triple. An element outside that plane augments the triple. All planes are proper, so a basis exists. This gives rank four and paving. A set of size at least three has rank three precisely when it lies in the plane of any chosen triple in it. This also gives the stated proper flats, including **every** two-point set.

**PROVED — CORRECT.** Lines 52–54, Lemma 2. For a triangle of disjoint lines, coincidence of two pair-planes would put all three lines in one plane. Thus the pair-planes are distinct, and each line is the intersection of two large planes. Such an intersection of size two is a complete block. This excludes all lines formed from points of different blocks.

In the block graph, an outside vertex has at most one neighbor in \(H\) because each indexed vertex outside \(H\) has a unique displayed triple and \(R,S\) have no neighbors in \(H\). For \(K\), the outside neighbor lists of \(B_1,B_2,S\) are respectively \(\{A_1,C_1\},\{A_2,C_2\},\{E_1,E_2\}\), which are disjoint. Exchanging the two rows and exchanging the last two positions together with \(R,S\) covers \(U,T,V\). Consequently a graph triangle containing a five-plane clique edge lies entirely in that plane and has rank three. The remaining edges form four disjoint triangles, each spanning rank four. No pair has a second completion.

## 3. Extension argument

**PROVED — CORRECT.** Lines 58–66, closure reduction and Lemma 3. Passing from \(X,Y\) to their old closures preserves both individual ranks and the union rank. In any extension restricting to the old rank, \(X\) still spans its old closure. A witness for the closures therefore works for the original sets.

For the cut construction let \(d(X)\) be zero on sets whose closure belongs to the cut and one elsewhere. The rank on \(X+p\) is \(r(X)+d(X)\). Monotonicity follows because a drop in \(d\) along an inclusion requires a strict increase of the integral old rank. The cardinality bound and normalization are immediate. With \(p\) on just one side of submodularity, the extra slack is nonnegative by antitonicity of \(d\). With \(p\) on both sides the amount required from the old slack is
\[
d(X\cap Y)+d(XY)-d(X)-d(Y).
\]
By antitonicity this can be positive only when \(d(X)=d(Y)=d(XY)=0\) and \(d(X\cap Y)=1\). If the old slack were zero, then for \(F=\mathop{\mathrm{cl}}\nolimitsX,\ G=\mathop{\mathrm{cl}}\nolimitsY\),
\[
r(X\cap Y)\le r(F\cap G)\le r(F)+r(G)-r(FG)=r(X\cap Y).
\]
Thus \(F\cap G=\mathop{\mathrm{cl}}\nolimits(X\cap Y)\) and \(F,G\) are modular, contradicting the cut property. Otherwise the old slack is at least one. This proves all rank axioms.

**PROVED — CORRECT.** Lines 68–72, Lemma 4. Select the given disjoint coplanar lines and their third triangle line when present. Distinct selected lines are disjoint and nonmodular. A plane containing one selected line and a point of another contains the second line, by uniqueness of the plane through the first line and that point. Thus a selected line and a cut plane are comparable or disjoint, and in the latter case their intersection has rank zero while their required common rank is one.

Distinct planes in the cut have join rank four and are modular exactly when their meet is a line \(N\). Take selected lines \(L'\) and \(M'\) in the respective planes. If either plane contains both, the common selected line is \(N\), including the case \(L'=M'\). Otherwise \(N\) is disjoint from both by the point argument. Each of \(L'N,M'N\) has rank three, and the three lines together span the two distinct planes, hence have rank four. Uniqueness in Lemma 2 forces \(N\) into the selection. This also covers a pair involving the third selected line. The top flat and comparable pairs require no further additions.

**PROVED — CORRECT.** Lines 74–83, proposition and the two-point bound. For modular flats take their intersection as witness. For incomparable flats of positive rank, a point outside a flat raises its rank by one. Distinct intersecting lines have union rank three, and disjoint spanning lines have union rank four. A line meeting a plane in one point and two planes meeting in a line also give modular equality. The remaining cases are as follows.

| Flats | Required witness rank | Construction |
|---|---:|---|
| Disjoint coplanar lines | 1 | Lemma 4 excludes the bottom flat, so Lemma 3 adds a common nonloop. |
| Disjoint line \(L\) and plane \(P\) | 1 | If a line in \(P\) is coplanar with \(L\), use that line and \(L\). Otherwise take the upward closure of \(L,P\). Two distinct planes through \(L\) meet in \(L\), and a line meet with \(P\) would contradict the assumption. |
| Planes meeting in a point \(e\) | 2 | The two planes and the top form a cut. It omits \(\{e\}\), so \(e,p\) have rank two and both planes span them. |
| Disjoint planes \(P,Q\) | 2 | Use the same cut. The enlarged planes \(P+p,Q+p\) have rank three, and each outside old point raises the corresponding rank to four. Their meet is \(\{p\}\). Apply the previous case with a fresh \(q\). |

In the last case \(P,Q\) each span \(p\), hence each spans \(q\) by transitivity of closure. The second cut omits \(\{p\}\), giving \(r'(pq)=2\). Both additions together constitute one extension of the original matroid for this pair. Two new points are necessary here because the old closures are disjoint and every member of a witness must lie in both extended closures.

## 4. Tensor obstruction

**PROVED — CORRECT.** Lines 87–98, rectangle bounds. Write \(f(X,Y,Z)\) for the three column subsets. Submodularity with a single column \(X'\supseteq X\) bounds the increment by \(r(X')-r(X)\). Completing two columns to full columns gives
\[
8\le f(X,Y,\varnothing)+(4-r(X))+(4-r(Y)).
\]
Subadditivity gives the reverse bound on \(f(X,Y,\varnothing)\), hence equality with \(r(X)+r(Y)\).

If two columns contain \(W\), submodularity with \((W,W,W)\) makes the cost of filling the third with \(W\) at most \(2r(W)-2r(W)=0\). Monotonicity gives equality. For \(X\subseteq Z\), both \((X,Y,Z)\) and \((\varnothing,XY,Z)\) can thus reach \((X,XY,Z)\) at zero cost. The analogous argument works for \(Y\subseteq Z\). Completing \(Z\) to \(\Omega\) now gives
\[
f(X,Y,Z)\ge f(X,Y,\Omega)-4+r(Z)=r(XY)+r(Z).
\]
Every column permutation uses the same rectangle identities. No symmetry of \(f\) is required.

**PROVED — CORRECT.** Lines 100–104, first bound. In any displayed triple the two ranks with third coordinate \(AC\) and \(BC\) are each \(3+3=6\). The meet has third coordinate \(C\), and the join has third coordinate \(ABC\) of rank four. Thus
\[
f(A,B,C)\le 6+6-(3+4)=5.
\]
The lower bound is \(r(AB)+r(C)=5\), so this estimate is tight under the hypothetical product.

**PROVED — CORRECT.** Lines 106–113, combining the bounds. The enlargements \(B_1\to K,\ C_1\to T,\ A_2\to H,\ B_2\to K\) each cost at most \(3-2=1\). The resulting triples \((A_1,K,T)\) and \((H,K,C_2)\) each have upper bound seven. Their meet is \((A_1,K,C_2)\), with lower bound \(4+3=7\) because \(A_1C_2\) lies in no plane. Their join is \((H,K,T)\), of rank at most seven. The same argument on \((D_1,U,V),(H,U,F_2)\) uses \(r(D_1F_2)=4\) and yields \(f(H,U,V)\le7\).

**PROVED — CORRECT.** Lines 115–119, contradiction. As \(R\subseteq T\cap V\), both \(f(H,K,R)\) and \(f(H,U,R)\) are at most seven. Their join and meet have respective lower bounds
\[
f(H,KU,R)\ge r(HR)+r(KU)=8,\qquad
f(H,S,R)\ge r(H)+r(SR)=7.
\]
Indeed \(K\cap U=S\), \(R\) is outside \(H\), \(K,U\) are distinct hyperplanes, and no designated plane contains \(SR\). Submodularity would imply \(14\ge8+7=15\). This proves the abstract's real-valued obstruction.

## 5. Finite checks and controls

**COMPUTED — CORRECT.** Lines 123–126, `programs/flats.py` lines 8–103 and `output/flats.txt` lines 1–10. My `audit.py` built the dependent four-sets and recovered each triple's closure by testing all possible fourth points. There were 142 dependent four-sets, 20,333 bases and 3,092, 12, 4, 1 planes of sizes 3, 4, 6, 8 respectively. I tested all 378 lines for disjoint coplanar neighbors and found exactly the four specified triangles. I checked the proposed line cuts directly using incidences and plane intersections. The unordered flat pairs including repetitions gave the following counts.

| Case | Count |
|---|---:|
| Modular | 536,193 |
| Line–line, two selected lines | 414 |
| Line–line, three selected lines | 12 |
| Line–plane, one selected line | 914,390 |
| Line–plane, two selected lines | 17,184 |
| Line–plane, three selected lines | 452 |
| Planes meeting in one point | 1,331,512 |
| Disjoint planes | 3,386,246 |
| **Total** | **6,186,403** |

For the 452 three-line cases, 440 planes contained one eligible partner and 12 contained two. Both choices in each of the latter cases produced the same selection. In the supplied program, `join_rank`'s fallback of four is safe because the caller already handles points and comparable pairs. Lines 77–82 track intersection sizes. The hyperplane and independence arguments in §3 justify that shortcut.

**PROVED — CORRECT.** Line 126, added-plane control. Adding \(A_1B_2\) preserves the triple condition. A cut containing \(A_1,B_2\) contains \(H,K,A_2B_2,A_1B_1\). Modular meets \(H\cap A_2B_2=A_2\) and \(K\cap A_1B_1=B_1\) force both lines. They are disjoint and span rank four together, so their modular meet forces the bottom. This precludes a common nonloop. My program independently recovered both intersections and the spanning four-set.

**COMPUTED — CORRECT.** Lines 127–128, `programs/tensor.py` lines 8–112 and `output/tensor.txt` lines 1–6. My `dual.py` used sets of individual column–block cells and accumulated signed coefficients of intersections and unions. It left 66 nonzero rectangle coefficients and no nonrectangle coefficient. The eight lower bounds each use three submodularity inequalities and one monotonicity inequality. Each of four triangle bounds adds five further submodularity and two monotonicity inequalities. Eight enlargements and three joins add eleven submodularity inequalities, and two restrictions add two monotonicity inequalities. This gives 55 and 18. Grouping the surviving terms by the two rectangle ranks gives
\[
-8(2)+17(3)+7(4)-8(2\cdot4)=-1.
\]
On uniform ranks the same calculation gives \(-8(2)+24(4)-8(2\cdot4)=16\). I separately verified all seven manifest hashes and reproduced both saved outputs.

**PROVED — CORRECT.** Line 128, uniform control. Use \(v_i=(1,i,i^2,i^3)\) for \(1\le i\le28\) and \(w_1=(1,0),w_2=(0,1),w_3=(1,1)\). Every four distinct \(v_i\) have nonzero Vandermonde determinant and every two \(w_j\) are independent. The vectors \(v_i\otimes w_j\) on a rectangle span the tensor product of the two spans by bilinearity. Its dimension is \(\min(4,|X|)\min(2,|J|)\), including empty rectangles.

## 6. Scope

**PROVED — CORRECT.** Line 132. For any witness \(Z\), submodularity on \(XWZ,YWZ\) gives \(i(XW,YW)\ge r'(WZ)\) because the intersection contains \(WZ\) and the union has rank \(r(XYW)\). Applying this to \(P,Q\) and using submodularity on \(PZ,QZ\) gives
\[
i(XP,YP)+i(XQ,YQ)\ge r'(Z)+r(PQ)=i(X,Y)+r(PQ).
\]
Expansion gives the stated Ingleton inequality. The intermediate lower bounds are also exact as reported, with \(r(AB)+r(C)=5\) and \(r(HK)+r(T)=7\). [Source, §7.1, inequality (Ing)](https://arxiv.org/pdf/2507.10709v2#page=36)

## What failed

The added-plane control forced the bottom flat as intended. The attempted counterexamples to the original cut construction and tensor inequalities yielded no mathematical defect.

The environment rejected the `nice` priority adjustment. I ran the Python checks directly, sequentially, with bytecode writing disabled. The release wrapper creates a temporary directory inside the read-only release folder, so I compared captured standard output with the saved files in memory.

## What I did not check

I did not run the shell wrapper end to end, enumerate every subset of each extended matroid, or independently verify the historical search log in line 134. I checked the cited definitions, statements and relevant discussion without auditing every proof in the references. I did not determine the minimum ground-set size or perform a formal proof verification.
