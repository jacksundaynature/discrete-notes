# ANS-986: Referee review of AMR-2026-163

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the first text of [AMR-2026-163](../papers/resistance-curvature-products/paper.md), which was not published; line numbers refer to that text. The two edits it asks for were made: the summaries for the release (a file that is not published) now state $`m\ge2`$, and the number of complete bipartite graphs checked is now 12. The changes are listed in Section 7 of the paper and were not reviewed again. The programs of the reviewer are not included. The title was changed to give the number of the report; nothing else was changed. SHA-256 of the original report: `da2df884017449cea61985a3333fe95df958b2387da653b2ba2a357d79d71cf2`.

**Verdict.** Theorem 1, Corollaries 2 and 3, and Theorem 4 are **CORRECT**. The corrected tree weights cover \(m=\Delta\). The use of Batagelj–Pisanski, including equality, is **CORRECT**, and “partial answer” is the right scope. I withdraw my preliminary objections to the quotation and author names. The quotation matches the cited version, and I found no author-name correction to make.

Two edits are needed. The release summaries omit \(m\ge2\), which makes their equivalence **WRONG** for \(H=K_1\). The computer-check paragraph gives 11 complete bipartite graphs, while the supplied loop and output give **12**. Neither issue affects the proofs in `paper.md`.

Line numbers below refer to the frozen `paper.md` unless another file is named.

## PROVED — Mathematical review

### 1. Foundations and threshold LP — CORRECT, lines 13, 19–33, 51–59

The conductance-weighted spanning-tree marginal is \(c_eR_c(e)\), so the curvature formula gives the stated expected-degree criterion. For RN, full support matters. For RP, finitely many strict inequalities survive mixing in a sufficiently small positive proportion of the uniform distribution. This matches [Devriendt, Theorem 3.8 and Corollary 3.9](https://arxiv.org/pdf/2410.07756). The spanning-tree polytope in (2) has the correct total and all nonempty induced-set inequalities.

For the LP, introduce a variable bounding all \(p_v=r_v+d_x(v)/2\). A bound \(L\) gives \(r_v\le L\) and \(x_e\le2L\), so a feasible sublevel set is compact. For separation, give the original edges capacities \(x_e/2\) and the new root edges capacities \(r_v\). The cut with non-root side \(S\) has exactly the left side of (1) as its capacity. A global minimum cut, or the minimum over root-to-vertex cuts, suffices. The examples of tree-uniformity follow by averaging, since every tree has degree sum \(2(m-1)\).

### 2. Theorem 1 — CORRECT, lines 35–41, 63–116

**Necessity, lines 63–77.** For an RN product take a full-support distribution. Each \(H\)-fiber contains an edge because \(m\ge2\), and any such edge extends to a spanning tree. Hence \(t_v>0\), giving the indispensable strict inequality \(p_v=m-t_v<m\). Summing degrees in that fiber gives \(d_x(v)+2t_v\le2m\), hence \(r_v\ge0\). Counting all tree edges gives \(r(V)=p(V)-x(E)=1\). Applying (2) to \(S\times V(H)\) yields
\[
p(S)-x(E[S])=r(S)+\tfrac12x(\delta S)\ge1.
\]
This argument works for every connected \(H\) of order \(m\). The reverse implication from statement 3 to statement 1 uses \(K_m\), so there is no vacuous quantifier.

**Preparation, lines 79–87.** The auxiliary solution with uniform \(r\) and weight 2 on a spanning tree is feasible. A sufficiently small mixture preserves all strict upper bounds and makes every \(r_v>0\). Minimization in the resulting coordinate box attains its minimum. If a positive edge crossed no tight cut, the finitely many affected constraints would permit a small decrease. A tight cut has weight \(2(1-r(S))<2\). Splitting \(A\) across such a cut through a positive internal edge gives the two induction bounds plus less than 2, proving (4). For a singleton \(G\), the preparation and the empty-edge case also work.

**Lift and degree calculation, lines 89–94.** Each vertical multiplier is nonnegative and at most 1 because \(1\le p_v<m\). The horizontal total is \(x(E)\), the vertical total is \(m|V|-p(V)\), and their sum is \(m|V|-1\). The degree at \((v,h)\) is
\[
\frac{d_x(v)}m+\frac{2(m-p_v)}m
=2-\frac{2r_v}m<2.
\]
The hypothesis on \(H\) supplies precisely the equal expected degrees used here. Zeros among the tree probabilities of \(H\) cause no problem for RP.

**All induced-set inequalities, lines 95–116.** For each occupied fiber, its internal \(y\)-mass is at most \(s_v-1\). Each horizontal edge contributes at most \(\min(s_u,s_v)\) copies. The resulting \(f\) is affine on each ordered region. One explicit justification of the extreme-point reduction is to put \(q_i=(s_i-1)/(m-1)\). Then \(1\ge q_1\ge\cdots\ge q_k\ge0\). The successive differences, including \(1-q_1\) and \(q_k\), are convex coefficients of the initial-segment indicator vectors. This includes both empty and full initial segments.

For \(F=\varnothing\), (4) gives \(f\ge1\), including \(m=2\). For \(F\ne\varnothing\), the expression in lines 111–112 can be written exactly as
\[
f(s)-1=
\frac{m|B|-p(B)}m+
\frac{m-1}{m}\bigl(p(F)-x(E[F])-1\bigr)+
\frac{p(A)-x(E[A])-1}{m}.
\]
All three terms are nonnegative. This covers \(B=\varnothing\) and accounts for all edges between \(F\) and \(B\). Thus the lift lies in (2) and gives RP. The least-order formula in line 41 follows from strict inequality and integrality of \(m\).

### 3. Corollary 2 and the equality case — CORRECT, lines 43, 120–128, 181

For \(n\ge3\), take \(r_v=1/n\) and **\(x_e=2(1-1/n)\)**. Every proper nonempty set has at least one vertex and one crossing edge, so its constraint holds. The full set has value 1. At degree \(d\) the objective coordinate is
\[
d-\frac{d-1}{n}.
\]
Consequently
\[
\Delta-1\le\lambda(T)\le\Delta-\frac{\Delta-1}{n}<\Delta
\qquad(\Delta\ge2).
\]
For the lower bound, the components of \(T-v\) at a maximum-degree vertex partition \(V\setminus\{v\}\), and each incident edge is counted once. Their constraints give \(p_v\ge\Delta-1+2r_v\).

In particular, **\(m=\Delta\) gives RP** for every tree-uniform \(H\). If \(m<\Delta\), integrality gives \(m\le\Delta-1\le\lambda(T)\), excluding RN for every connected \(H\) of that order. For \(K_2\) the displayed solution gives \(\lambda=1\) by the singleton bound. The extension in line 128 works by assigning zero to edges outside the spanning tree. The remark in line 181 correctly identifies why weight 2 alone missed equality.

### 4. Corollary 3 and the control example — CORRECT, lines 45, 130–138

Summing the singleton constraints over \(Y\) counts every edge once and gives
\[
p(X)=r(X)+\tfrac12x(E)\ge b-1+2r(X).
\]
Thus \(\max p_v\ge(b-1)/a\). The proposed weights attain the two coordinate values \((b-1)/a\) and 1. For \(j=0\), feasibility follows from \(b-1\ge a\). For \(j\ge1\), the endpoint checks in \(i\) suffice. At \(i=a\), one can also write
\[
g(a,j)=1+\frac{(b-2)(b-j)}b\ge1.
\]
Hence \(\lambda(K_{a,b})=(b-1)/a\), including \(a=1\) and \(b=a+1\). The strict threshold is equivalent to \(b\le am\). In particular \(b=am+1\) gives \(\lambda=m\) and rules out RN.

The example in line 138 is valid. The two bipartition sizes are \(1\cdot1+3\cdot2=7\) and \(1\cdot2+3\cdot1=5\). Every tree contributes degree sum 11 on the smaller side, exceeding its capacity 10. This disproves sufficiency for an arbitrary fixed \(H\).

### 5. Theorem 4 — CORRECT, lines 142–168

- **Blocks and minimum cost, lines 142–150.** A path of retained edges gives a walk through incident blocks. Conversely, consecutive product vertices sharing a block can be connected inside it. Every block contains a vertex, so there are no extra isolated block components. Kruskal leaves exactly \(b_t-1\) tree edges above each threshold \(t\). Summing over integer thresholds counts each chosen edge of price \(w\) exactly \(w\) times.
- **Separation and strictness, lines 152–158.** The upward-closed polyhedron \(C\) has lower supporting inequalities with nonnegative normals. Strict feasibility follows from strictness of (5) by normalizing \(\sum a=1\). The continuous slack has a positive minimum on this compact simplex, so \(\mathbf2-\eta\mathbf1\in C\) for some \(\eta>0\).
- **Full support, line 160.** At equality, a full-support distribution forces every tree to attain the minimum. Conversely, every tight defining inequality of \(C\) has nonnegative normal and is tight also at \(u\). The proposed perturbation preserves those equalities, and all finitely many slack inequalities persist for sufficiently small \(\varepsilon\). Mixing restores positive probability for every tree.
- **Constant edge prices, line 162.** The three-edge path obtained from a Cartesian square extends to a spanning tree. Adding its missing edge and removing each of the three others compares all four prices. Both factors have positive minimum degree, so a transverse edge is available at every vertex. Connectedness propagates equality to all edges.
- **Finite bound, line 164.** A fixed tie-breaking order compatible with the cell gives one minimum tree throughout that closed cell. Once all vertex slacks are nonnegative, a zero-slack convex combination uses only zero-slack vertices. Constant edge prices are preserved by those combinations. Active edge comparisons cancel shared endpoints, leaving coefficients in \(\{0,\pm1\}\). Multiplication by the absolute determinant gives a nonzero integral array, and the determinant expansion bounds every numerator by \(N!\). This proves the stated bound for both tests.
- **Equality, lines 166–168.** Constant edge price forces alternating vertex prices along paths. An odd cycle forces a single price, giving positive slack for nonzero arrays. In the bipartite case every tree costs \((s+t-1)(\alpha+\beta)\), giving the displayed \(D\). RN forces \(t-s\le1\) by pricing only the smaller class. Conditional on RN and a nonzero array, equality therefore occurs precisely for \(t=s+1,\ \beta=0\). The array count is \((N!+1)^N-1\).

### 6. Batagelj–Pisanski and scope — CORRECT, lines 9, 13–17, 47, 166, 183–185, 189–195

Both secondary sources explicitly include equality. The first gives the criterion in its introduction and the second states it as Theorem 1.1. I verified the attribution through these sources. I could not inspect the original [BP] text. [T1, Introduction](https://arxiv.org/pdf/2408.06770) · [T2, Theorem 1.1](https://arxiv.org/pdf/2607.09270)

There is also a direct proof. For \(m\ge3\), root \(T\) and color its edges properly with the \(m\) edges of \(C_m\). Each nonroot vertex has at most \(m-1\) children and can avoid its parent color. Start with the disjoint fiber cycles. For each tree edge, delete the two copies of its color at its endpoints and insert the two corresponding horizontal edges. The color condition keeps both deleted edges available. Each step joins two cycles because the processed tree edges form a forest. The result is Hamiltonian, including at equality. Conversely, removing a maximum-degree fiber leaves \(\Delta\) components, and deleting \(m\) vertices from a Hamiltonian cycle leaves at most \(m\) components. This proves the cited equivalence.

For Hamiltonian \(H\), the spanning cycle gives the required spanning subgraph, and a strict expected-degree witness survives adding edges. For \(K_{a,b}\), the degree sum on the \(a\)-side of any spanning tree is \(a+b-1\), so maximum degree at most \(m\) requires \(b\le a(m-1)+1\). The stated \(K_{2,4}\) distinction is valid. The classification cited in line 47 applies because deleting one product vertex leaves a connected graph. The intact fibers in one direction connect through any intact transverse layer, and each surviving vertex in the damaged fiber has a neighbor in an intact fiber. I could verify the classification statement from the indexed abstract only. The paper also proves the product-specific implication independently in lines 148–166. [Garcia, abstract](https://arxiv.org/abs/2609.23394)

**“Partial answer” is accurate.** The question in Section 5 asks for conditions on more general connected factors. Theorem 1 resolves the fixed tree-uniform case and the existential question for every order \(m\ge2\). Line 138 exhibits the obstruction to using the same threshold for an arbitrary prescribed factor. Theorem 4 gives a complete finite criterion for two nontrivial factors. Its enumeration is much longer than the polynomial recognition procedure already cited. The path-product example follows from Corollaries 4.7–4.8 of the cited paper. [Guo, Sun and Yang, Theorem 2.1, Corollaries 4.7–4.8 and Section 5](https://arxiv.org/pdf/2608.20778v1)

## COMPUTED — Independent checks

I generated connected graphs by adding one vertex to smaller connected graphs and removing isomorphic copies by permutations. I computed \(\lambda\) using all nonempty cuts with variables \(x_e/2\). For the product classification I used a separate LP over spanning-tree degree vectors, adding trees by minimum-cost spanning-tree pricing. I checked rational primal weights and dual prices, including the minimum tree cost. At optimum 2, I tested whether a feasible mixture could include a positive share of an interior distribution. The reference distribution averaged a base tree and all its single-edge exchanges. These suffice because any linear functional minimized on the base tree and all its exchanges assigns equal weights on each fundamental cycle, hence has constant cost on all trees.

**CORRECT — lines 172–174.** The numbers of connected isomorphism classes at orders 2 through 6 were \(1,2,6,21,112\). The corresponding tree-uniform counts were \(1,1,3,8,48\). All 311 ordered pairs with both orders between 2 and 6 and product order at most 12 gave the following results.

| Second factor | Threshold | RP | RN but not RP | Not RN |
|---|---|---:|---:|---:|
| Tree-uniform | \(\lambda<m\) | 198 | 0 | 0 |
| Tree-uniform | \(\lambda\ge m\) | 0 | 0 | 18 |
| Other | \(\lambda<m\) | 74 | 1 | 20 |
| Other | \(\lambda\ge m\) | 0 | 0 | 0 |

The sole strictly RN pair was \(P_3\square P_3\). The minimum possible maximum expected degree was \(11/6\) for \(K_{1,3}\square K_3\) and \(11/5\) for \(K_{1,3}\square P_3\). Both \(K_{2,5}\square K_2\) and \(K_{2,7}\square K_3\) attained exactly 2 and failed RN. These cases exercise the full-support requirement.

**CORRECT — lines 79–116, 175.** I independently reduced edge weights successively by the available cut slack and tested every nonempty product subset using integer-scaled weights. All 162 lifts passed, with 124, 29 and 9 cases for \(m=2,3,4\), respectively. All 162 perturbed vectors failed. My LP returned fractional optimal edge weights in 11 lifts. A separate read-only run of the supplied lift program reproduced its count of 7. The count concerns the particular optimizers returned by the solver.

**CORRECT — lines 47, 120–138, 176, except for the count below.** All 13 trees of orders 2–6 satisfied the threshold. Exactly seven graphs, all of order 6, improved on the smallest spanning-tree maximum degree. In this range an improvement requires threshold 2 or less after imposing \(m\ge2\), since a spanning tree on six vertices can have maximum degree above 3. I independently counted seven graphs with \(\lambda<2\) and no Hamiltonian path. The supplied spanning-tree enumeration checks the full comparison. For the 24 tree-cycle products with tree order 2–6, cycle length 3–5 and product order at most 20, Hamiltonian cycle search gave 15 successes below the boundary, **6 successes at equality**, and 3 failures above it. I also found a Hamiltonian cycle in \(K_{2,4}\square K_2\).

**WRONG — line 176, “for 11 graphs \(K_{a,b}\)”.** The loop in `programs/check_lambda.py`, lines 10–12, and its recorded output contain \(6+4+2=12\) cases. They are \(a=1,\ b=2,\ldots,7\), \(a=2,\ b=3,\ldots,6\), and \(a=3,\ b=4,5\). I recomputed all 12 values and found agreement with Corollary 3 throughout. Replace “11” with “12”.

**CORRECT — lines 142–150, 177.** For the same 25 products in the stated small-product check, I compared the block count with minimum tree cost on 20 independently generated arrays per product, with 500 agreements. Direct classification gave 22 RP, one strictly RN and two failing RN. I also checked all 5,371 nonzero binary arrays on the 21 ordered products with factor orders 2–4 and product order at most 9. There were 5,368 positive slacks and three zero slacks. A separate negative witness on \(K_{1,4}\square K_2\) puts price 1 on the two copies of the center and 0 elsewhere, giving \(D=-1\). I did not enumerate the full factorial box.

## Release wording

**WRONG as written — `rows/ROWS.md`, lines 4, 10, 13.** The summaries say “with \(m\) vertices” and omit the lower bound. Take \(H=K_1\) and \(G=P_3\). The unique tree of \(H\) has equal expected degrees, while \(G\square H=P_3\) is RN and its middle vertex has curvature zero for every choice of conductances. Also \(\lambda(P_3)=1\) by Corollary 3, so \(\lambda(P_3)<1\) fails. Insert **\(m\ge2\)** in all three summaries. The abstract and Theorem 1 already include this hypothesis.