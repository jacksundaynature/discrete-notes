# Referee report on *Rational harmonic functions on complementary bases of paired matroids*, version 1

> *Editorial note (2026-12-30, added at publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-401](../papers/paired-matroids/paper.md) in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee found an incorrect identification of two binary matroids and a faulty exchange argument. The overlap reviewer checked the corrected comparison and forced vanishing and independently enumerated both matrices in ranks 4, 6, 8 and 10. The publication edits received no further referee review. The referee’s own check programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading replaces the original heading. This note and any missing final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `552bf42ea41722b64fb022c4ed14bfbde9069984d5c3719dd879a38c052598df`.

CORRECT

**PROVED — CORRECT overall.** Theorems 1–3, the one-full-leg dimension formula, and the mathematical claims in the abstract hold as stated. The strongest point requiring verification was Theorem 2. A different matroid with the same complementary bases could have additional bases. The argument in lines 105–111 handles that possibility, and the matrix obstruction then applies to either that matroid or its dual.

**COMPUTED — CORRECT.** I reproduced all nine incidence cases, both artificial controls, all eight witness cases and all four restriction ranks. I also checked basis exchange and the forced-coordinate criterion for every admissible \(H\) in ranks 3 and 4, for every permitted \(d\). All 1,521 parameter choices passed.

**OPEN — outside the conclusions.** The proof leaves open whether a different matroid in positive characteristic can have the same complementary bases as the examples in Theorem 2. The paper explicitly limits its claim about this transfer to characteristic zero.

Line references below refer to `paper.md` in the supplied release unless another file is named.

## 1. Source, formulation and abstract

**PROVED — CORRECT, lines 9–11, 15–28, 201 and 207.** I read the cited portions of Oki and Schwarcz, arXiv:2511.16021v3. Equation (22) uses the unsigned sum over all extensions of each \((r-1)\)-set. Section 7, item 1 requires nonvanishing exactly when both the set and its complement are bases. The report preserves both directions of that condition and the ground-set size \(2r\). The source’s signed change of variables between exchange pairs and subsets explains why the equations for \(g\) itself have no alternating signs. [Oki and Schwarcz, pp. 21–22](https://arxiv.org/pdf/2511.16021v3#page=21) and [p. 41](https://arxiv.org/pdf/2511.16021v3#page=41).

For a representation of rank \(r\), choose an equal bipartition of the ground set and apply source Theorem 5.1 with its two parts. The associated function on \(r\)-sets is harmonic and is, up to sign, the product of the two complementary maximal minors. Its support is exactly \(\mathcal C\). In characteristic zero, take a rational basis of the span of its finitely many values. Sending basis vector \(i\) to \(t^{i-1}\) sends each nonzero value to a nonzero polynomial in \(t\). Choose an integer outside the finite union of their root sets. This rational linear map preserves all harmonic equations and all required nonzeros. The same function consequently works for any matroid with that \(\mathcal C\).

The abstract claims a result for an infinite class on the given ground sets. The proof supplies every even rank from eight onward. Its parity threshold is explicitly scoped to even rank, and its unbounded-connectivity assertion follows from the sequence \(r=4d+2\). The qualification in line 28 about other ground sets is appropriate.

## 2. Basis rules and the cube criterion

### Basis exchange and complements

**PROVED — CORRECT, lines 32–41.** There are one-full-leg bases because \(r\ge3\) and \(d\ge1\). For \(e\in X\setminus Y\), put \(I=X-e\). If \(h(I)=0\), there is one missing leg. Adding on an occupied leg creates one full leg and succeeds. Of the two choices on the missing leg, at most one is forbidden by the distance condition on \(H\). If \(Y\setminus X\) has only one element, adding it gives \(Y\). Thus this case always works. If \(0<h(I)<d\), the new full-leg count is \(h(I)\) or \(h(I)+1\), both permitted. If \(h(I)=d\), the occupied-leg counts of \(Y\) and \(I\) are respectively at least \(r-d\) and exactly \(r-1-d\). An element of \(Y\) on a leg missed by \(I\) is outside \(X\), since \(e\notin Y\), and preserves \(h=d\). These exhaust the cases.

An \(r\)-set has as many empty as full legs, so complementation preserves \(h\) and negates a transversal’s signs. The forbidden transversal set for complementary bases is therefore precisely \(F=H\cup(-H)\), including when \(H\) is asymmetric.

### Theorem 1

**PROVED — CORRECT, lines 43–62.** In the degree-\(r\) multilinear encoding \(P\), the coefficient of the monomial for \(T\) in \(DP\) is exactly the unsigned row sum at \(T\). Over \(\mathbb Q\), the derivative of \(P(z+t\mathbf1)\) in \(t\) is zero identically if and only if this polynomial is constant in \(t\). At the sign point \((x_i,-x_i)\), translating by one gives \(2\) on \(T_x\) and zero elsewhere. Consequently
\[
\chi_{[r]}(x)g(T_x)=2^{-r}\chi_{[r]}(x)P((x_i,-x_i)_i).
\]
A full leg contributes \(-1\), an empty leg \(1\), and a singleton \(\pm x_i\) before multiplication by \(\chi_{[r]}\). The resulting character has index set the union of full and empty legs, of size \(2h\le2d\). This proves necessity, including the degree bound and evenness.

**PROVED — CORRECT, lines 64–72.** With \(s_i=u_i+v_i,\ p_i=u_iv_i,\ z'_i=u_i-v_i\),
\[
D(s_i s_j-2p_i-2p_j)=2s_j+2s_i-2s_i-2s_j=0,\qquad Dz'_i=0.
\]
The disjoint pairs in a pairing of \(A\) make the product multilinear. Each pair contributes degree two and at most one full leg. On a transversal the coefficient from each paired factor is \(1\), and the unpaired factors contribute \(\prod_{\ell\notin A}x_\ell=\chi_{[r]}\chi_A\). Thus the image under \(g\mapsto\chi_{[r]}g(T_x)\) is exactly the subspace of \(V_d\) vanishing on \(F\).

**PROVED — CORRECT, lines 74–81.** For one full leg \(i\), one hole \(j\), and a third leg \(k\), differentiating the bracket of \(C_{ijk}\) gives
\[
s_i(s_j-s_k)+s_j(s_k-s_i)+s_k(s_i-s_j)=0.
\]
The term \(-p_i s_k\) reaches either singleton choice on leg \(k\), with the remaining difference factors contributing a sign. Its target coefficient is nonzero even at \(r=3\).

For \(h\ge2\), pair every full leg with a hole. At the target each pair must supply its full-leg term, giving coefficient \((-2)^h\) times a sign. Regroup two pairs into a full-full and an empty-empty pair. The new product cannot supply both full legs from its full-full factor. The two products agree on all transversals, and their difference reaches the target without introducing any term with more than \(h\) full legs. This also covers \(2h=r\).

A coefficient vector for \(Q\) annihilates all the rows \(v(y)\), \(y\in F\), precisely when it belongs to their common annihilator. Its evaluation at \(x\) vanishes for every such vector precisely when \(v(x)\) is in the stated row span. To combine witnesses \(g_0,\ldots,g_n\), use \(\sum_i t^i g_i\). At every desired coordinate this is a nonzero polynomial in \(t\), since at least one coefficient is nonzero. A single integer avoids all their roots. This proves simultaneous exact support, including \(F\) equal to the whole cube.

**PROVED — CORRECT, line 83.** The cube characters form an orthogonal basis since the sum of a nonconstant character cancels under a flip in its index set. The indicator of the complement of \(F\) is invariant under global reversal, which kills its odd-degree coefficients. All even characters are available at \(d=\lfloor r/2\rfloor\).

### Nullity for \(d=1\)

**PROVED — CORRECT, lines 85–89.** The transversal image has dimension \(1+\binom r2-\mathop{\mathrm{rank}}\nolimitsv(F)\). In its kernel only one-full-leg terms remain. On singleton legs use the independent forms \(s_i,z'_i\), and fix the set of difference factors. The remaining leg set \(U\) has size at least two. Write \(b_{ij}\) for the coefficient with full leg \(i\), hole \(j\) and sums on the other legs in \(U\).

Differentiating \(p_i\) gives the column equations \(\sum_{i\ne j}b_{ij}=0\). Differentiating a singleton sum gives \(2(b_{ij}+b_{ik})=0\) for distinct \(i,j,k\). No derivative changes the fixed set of difference factors. For \(|U|=2\) the column equations suffice to kill both entries. For \(|U|\ge4\) any three entries in a row are pairwise opposite and hence zero over \(\mathbb Q\). For \(U=\{1,2,3\}\), setting \(b_{12}=t\) gives
\[
b_{13}=-t,\quad b_{32}=-t,\quad b_{31}=t,\quad
b_{21}=-t,\quad b_{23}=t.
\]
These satisfy every equation. The kernel therefore has dimension \(\binom r3\), proving the displayed nullity.

## 3. Theorem 2 and the representation obstruction

### Construction

**PROVED — CORRECT, lines 93–99.** A single sign flip changes the negative-block count by one, while total reversal fixes every block product. Thus \(F=H\) and \(H\) satisfies the distance condition. With \(k\) negative blocks,
\[
Q=4-m+\sum_i y_i=4-2k,
\]
so its rational zeros are exactly the forbidden strings. At \(r=8\) there are \(\binom42 2^4=96\) forbidden strings, \(256-96=160\) allowed ones and \(8\cdot7\cdot2^6=3584\) one-full-leg sets.

### Recovering the rank-three unions from \(\mathcal C\)

**PROVED — CORRECT, lines 105–111.** Nonempty \(\mathcal C\) forces rank \(r\) in any candidate \(N\). Each member of \(\mathcal C\) is a basis in both \(N\) and \(N^*\). Any three elements on two legs extend to such a basis by omitting another leg and filling the rest singly. Hence every leg pair has rank at least three in both orientations.

Suppose a union \(U\) of two legs has rank four in both. Choose one point on each remaining leg to form \(W\). Removing any one point from \(W\) leaves \(r-3\) points that, together with three points of \(U\), form a one-full-leg basis. Consequently \((N/U)|W\) and \((N^*/U)|W\) have rank \(r-4\), and every single deletion spans in each. Their duals on \(W\) have rank two and no loops.

For two loopless rank-two matroids take a basis \(\{p,q\}\) of the first. If dependent in the second, take \(z\) outside their parallel class there. Both \(\{p,z\}\) and \(\{q,z\}\) are bases in the second. At least one is a basis in the first, since otherwise \(p,q\) would be parallel there as well. The complement in \(W\) of a common dual basis therefore completes \(U\) to a basis in both \(N,N^*\). This would put a two-full-leg set in \(\mathcal C\), a contradiction.

In either orientation, two rank-three unions sharing a leg span at most \(3+3-2=4\) dimensions by submodularity. If the two outside legs had rank four, their four points together with one middle point would be independent, since they extend to a one-full-leg basis by leaving another leg empty. Thus the rank-three relation is transitive. If one orientation has multiple equivalence classes, every pair across classes is related in the other orientation. Two legs in the same class can then be joined through a leg of another class. This proves the required single orientation for **all** pairs. For \(M\) itself no independent set can contain two full legs, so \(M\) already has that orientation.

### Normalization and exclusion over every field for \(M\)

**PROVED — CORRECT, lines 115–128.** For a full-row-rank representing matrix, projection of the orthogonal row space onto \(r\) coordinates has trivial kernel exactly when the complementary columns are independent. This gives the dual representation over the same field. Normalize on the all-plus basis. Replacing \(a_i\) by \(b_k\) for \(i\ne k\) gives a one-full-leg basis, so \(B_{ik}\ne0\). Modulo the span of \(e_k,e_l\), the columns \(b_k,b_l\) have joint rank one. Thus disjoint-row-and-column two-by-two minors vanish.

For rows \(i,j\), write \(\rho_{ij}=B_{ik}/B_{jk}\) using any \(k\notin\{i,j\}\). The minors give independence of \(k\), and an outside column for each triple gives \(\rho_{ij}\rho_{jl}=\rho_{il}\). Set \(\alpha_1=1,\ \alpha_i=\rho_{i1}\) for \(i\ne1\). For every column \(k\), \(B_{ik}/\alpha_i\) has a common nonzero value \(\beta_k\) over \(i\ne k\). Scaling by \(1/\alpha_i\) on rows and \(1/\beta_k\) on the second group of columns, restoring the identity columns, gives \(B=\mathbf1\mathbf1^{\mathsf T}+\mathop{\mathrm{diag}}\nolimits(t_i)\). The minor on rows \(i,j\) and columns \(i,k\) has determinant \(t_i\) and corresponds to a one-full-leg basis, so every \(t_i\ne0\).

In the principal minor on \(S\), terms with two all-ones columns vanish. The remaining terms give
\[
\det B[S,S]=\prod_{i\in S}t_i\left(1+\sum_{i\in S}c_i\right),\qquad c_i=t_i^{-1}.
\]
This includes \(S=\varnothing\). For \(M\), choose a negative block and keep one other block negative. Interchanging its singleton choices shows that the two \(c\)'s in it are equal. With two other negative blocks, switching the given block from empty to both selected shows that its two \(c\)'s sum to zero. They are nonzero, forcing characteristic two. Write \(b_i\) for their common value within block \(i\). For distinct blocks \(i,j\), \(1+b_i+b_j=0\). Comparing pairs through a third block forces all \(b_i\) equal. This gives \(1=0\) in characteristic two. The obstruction covers every field.

### Same complementary bases in characteristic zero

**PROVED — CORRECT, lines 132–143.** Fix a block-sign string \(y\) with exactly two negatives. Writing the signs in block \(i\) as \((z_i,z_i y_i)\) makes the \(z_i\) independent signs. A quadratic even form vanishing on this fiber has zero coefficient at \(z_i z_j\) by orthogonality. For each pair of blocks this coefficient is \(a+b y_i+c y_j+e y_i y_j\). The patterns \(++,+-,-+,--\) require respectively two, one, one and zero negatives elsewhere. All are possible already at \(m=4\). Inverting the four-character matrix kills all four coefficients. The remaining form is \(a_0+\sum b_i y_i\). Comparing negative pairs sharing one index gives equal \(b_i=b\), and \(a_0=(4-m)b\). This proves the claimed one-dimensional space over any characteristic-zero field.

For a representation with the same \(\mathcal C\), the product of the two complementary linear factors must vanish exactly on \(H\). In sign coordinates it equals
\[
\left(1+\tfrac12\sum_i c_i\right)^2
-\tfrac14\left(\sum_i c_i x_i\right)^2.
\]
Every cross-block coefficient is \(-c_i c_j/2\ne0\), which contradicts the fiber calculation. The argument requires only that at least one determinant vanish on a forbidden complementary pair. It allows a candidate matroid to have extra bases.

**PROVED — CORRECT, line 145.** The two weights are separated by at least two, so their union is admissible, and the stated square has exactly those zeros. For \(B=\mathbf1\mathbf1^{\mathsf T}-jI\), a weight-\(w\) determinant is \((-j)^w(1-w/j)\). Its complement has weight \(r-w\). A full leg recovers \(\mathbf1\), and then all occupied unit vectors since \(j\ne0\). With one hole, those \(r-1\) unit vectors together with \(\mathbf1\) span. Two full legs give the dependence \(b_i+je_i=b_k+je_k\). This verifies the entire complementary family, including the nonsymmetric individual determinant zeros.

## 4. Theorem 3 and the binary source example

**PROVED — CORRECT, lines 149–155.** In odd rank, reversal changes parity, so \(F\) is the entire cube and no transversal is required. In even rank \(F=H\), and vanishing on \(H\) is equivalent to \((1+\chi_{[r]})Q=0\). The two terms have character degrees at most \(2d\) and at least \(r-2d\), respectively. When \(r>4d\) the ranges are disjoint, forcing \(Q=0\), while odd-weight transversals are allowed. For \(r\le4d\) even, take \(|A|=2d\) and \(B=[r]\setminus A\). Both sizes are even and at most \(2d\). Then \(\chi_A-\chi_B=\chi_A(1-\chi_{[r]})\) works, including equality \(r=4d\) and \(B=\varnothing\).

**PROVED — CORRECT, lines 157–166.** In the even failing range \(r\ge4d+2\). For \(s=|X|\le r\) and \(h=h(X)\), the occupied-leg count of \(X\) is \(s-h\). Keep one per occupied leg and up to \(d\) extra points. If the result has size below \(r\), fill empty legs, choosing the last sign to avoid forbidden parity when necessary. For nontransversal \(X\) this attains the upper bound \(s-(h-d)_+\). Its complement has \(r-h\) occupied legs and \(r-s+h\ge h\) full legs. When \(h>0\), one per occupied leg and \(\min(h,d)\) extras attain \(r-(h-d)_+\). When \(h=0,\ s<r\), the complement occupies all legs with at least one double, so it contains a one-full-leg basis.

Thus for a nontransversal split,
\[
\lambda(X)=s-2(h-d)_+\ge\min(s,2d),
\]
using \(2h\le s\). For a transversal split, each side has rank at least \(r-1\), giving \(\lambda\ge r-2\ge2d\). A \(k\)-separation for \(k\le2d\) would have smaller side \(s\ge k\) and \(\lambda<k\), impossible. Taking \(r=4d+2\) gives the asserted unbounded connectivity.

**PROVED — CORRECT, lines 168–175.** Before relabeling, the binary matrix has determinant \(1+w\) on a weight-\(w\) transversal. Swapping the first leg reverses parity. The first pair is then \((\mathbf1+e_1,e_1)\). The invertible binary map fixing \(e_i\) for \(i\ge2\) and sending \(e_1\) to \(e_1+\mathbf1\) would be singular, so that map cannot identify the displayed columns literally. The correct identification uses the **unordered legs** directly. The source’s first pair is \((\mathbf1,e_1)\), and its other pairs are \((e_i,\mathbf1+e_i)\). Apply the map fixing \(e_i\) for \(i\ge2\) and sending \(e_1\) to \(\mathbf1\) to the **source** configuration. It sends \(\mathbf1\) to \(e_1\), and sends \(\mathbf1+e_i\) to \(e_1+e_i\) for \(i\ge2\). More simply, the two matroids can be identified by the following direct basis check, which avoids any choice of row map. [Oki and Schwarcz, p. 40](https://arxiv.org/pdf/2511.16021v3#page=40).

In the source, take \(A=(\mathbf1,e_2,\ldots,e_r)\) and \(B=(e_1,\mathbf1+e_2,\ldots,\mathbf1+e_r)\). Its first pair sums to \(\mathbf1+e_1\), whereas each other pair sums to \(\mathbf1\). In particular, for \(i\ge2\) the four columns \(\mathbf1,e_1,e_i,\mathbf1+e_i\) have rank three, but the three columns \(\mathbf1,e_i,\mathbf1+e_i\) are dependent. They extend to a one-full-leg set by omitting a different leg and choosing one point on each remaining leg. This contradicts the one-full-leg basis rule.

**WRONG — source identification, line 168, and the attribution in lines 170–175.** The preceding direct check shows that the source configuration is different. In the paper’s binary matrix every three points on two legs are independent for \(r\ge4\), and in fact there are no three-element circuits. A sum of three distinct columns equals either the sum of three distinct unit vectors, possibly plus \(\mathbf1\), or a unit vector, possibly plus \(\mathbf1\). Neither is zero for \(r\ge4\). The source has the dependent triple just exhibited. This rules out even an arbitrary relabeling. The sentence “For even rank these are precisely the binary examples on [1, p. 40, after Theorem 6.19]” must be deleted. The source also has one-full-leg failures, so its displayed configuration cannot be silently substituted for the paper’s full basis rule.

**PROVED — CORRECT for the paper’s own parity matroid, lines 170–175.** Translation gives \(g(S)=(-1)^rg(E\setminus S)\), hence the upper equations by complementation. Write \(u=g(A-e+f)\). The upper equation on \(A+f\) gives \(\sum_{i\in A-e}g(A-i+f)=-u\). The \(r-1\) lower equations contribute \((r-1)u\), this sum of \(-u\), and the displayed double sum. If \(b\) is the mate of \(i\), the resulting transversal has two switches and is forbidden. Otherwise it has two full legs. Thus \((r-2)u=0\). Every allowed odd-weight transversal is one switch from an even-weight transversal. The proof stands independently of the identification with the source.

## 5. Finite checks

**COMPUTED — CORRECT, lines 179–193, `incidence.py` lines 8–96 and `output/incidence.txt` lines 1–12.** I formed each allowed column directly by testing the set and its complement. I eliminated columns over the rationals, carrying their expressions in the original columns. Each dependent column produces a kernel vector with a new leading dependent coordinate. These vectors are independent and their count equals nullity, so the union of their supports gives exactly the coordinates free to be nonzero.

| \(r\) | \(d\) | Rule | Columns | Nullity | Forced |
|---:|---:|---|---:|---:|---:|
| 3 | 1 | parity | 12 | 1 | 0 |
| 4 | 1 | parity | 56 | 7 | 0 |
| 5 | 1 | parity | 160 | 10 | 0 |
| 6 | 1 | parity | 512 | 20 | 32 |
| 6 | 1 | layers | 514 | 21 | 0 |
| 5 | 1 | asymmetric | 190 | 20 | 0 |
| 5 | 1 | unrestricted | 192 | 21 | 0 |
| 4 | 2 | parity | 62 | 10 | 0 |
| 5 | 2 | parity | 220 | 26 | 0 |
| 5 | 1 | two constant transversals only | 2 | 0 | 2 |
| 5 | 1 | all-plus removed | 191 | 20 | 1 |

The 32 forced positions are exactly the allowed rank-six parity transversals. The single forced position in the last row is all-minus. The two constant transversals share no \((r-1)\)-subset, so either individual column has a row forcing its value to zero. The last control also follows from complement symmetry.

**COMPUTED — CORRECT, line 195, `witness.py` lines 24–111 and `output/witness.txt` lines 1–10.** I built separate integer witnesses from products of differences over perfect matchings of elements. Each factor is killed by \(D\). On three legs I subtracted opposite directed cycles of factors \(v_i-u_j\). On four legs I subtracted a cycle with adjacent full legs from one with alternating full and empty legs. The two cycles in each difference agree on transversals. I chose integer multipliers avoiding exact cancellation at already covered positions, tested equality of support over all \(r\)-sets, summed all rows, then removed one nonzero coefficient and summed again.

| \(r\) | \(d\) | Rule | Transversals | One full | Two full | Rows | Broken after deletion |
|---:|---:|---|---:|---:|---:|---:|---:|
| 8 | 1 | paired | 160 | 3,584 | 0 | 11,440 | 8 |
| 10 | 1 | paired | 704 | 23,040 | 0 | 167,960 | 10 |
| 6 | 1 | layers | 34 | 480 | 0 | 792 | 6 |
| 3 | 1 | parity | 0 | 12 | 0 | 15 | 3 |
| 4 | 1 | parity | 8 | 48 | 0 | 56 | 4 |
| 5 | 1 | parity | 0 | 160 | 0 | 210 | 5 |
| 6 | 2 | parity | 32 | 480 | 360 | 792 | 6 |
| 8 | 2 | parity | 128 | 3,584 | 6,720 | 11,440 | 8 |

The release’s scaling rule works because a nonzero integer correction times \(1+\max|g|\) has magnitude greater than every old coefficient. A deleted nonzero coefficient occurs in precisely the \(r\) distinct rows obtained by deleting one of its elements.

**COMPUTED — CORRECT, line 197, `restriction.py` lines 5–34 and `output/restriction.txt` lines 1–5.** I used the constant column and pair-disagreement indicators \((1-x_ix_j)/2\), an invertible change of columns modulo 101, and pivoted from the last column.

| \(r\) | Forbidden | Allowed | Rank modulo 101 | Columns |
|---:|---:|---:|---:|---:|
| 8 | 96 | 160 | 28 | 29 |
| 10 | 320 | 704 | 45 | 46 |
| 12 | 960 | 3,136 | 66 | 67 |
| 14 | 2,688 | 13,696 | 91 | 92 |

A nonzero minor modulo 101 lifts to a nonzero integer minor. The displayed \(Q\) is a nonzero rational kernel vector, proving the corresponding rational rank in each case.

**COMPUTED — CORRECT, additional checks of lines 39–51 and 85–89.** I enumerated all independent subsets of the sign cube by including a vertex only when none of its already visited neighbors had been included. For each deletion \(I\) from a basis, I checked that every basis meets the set of possible extensions of \(I\). This is basis exchange since the deleted element is absent from a comparison basis whenever exchange is required. I compared the rational incidence kernel’s forced positions with the rank increments from adjoining individual character rows to the forbidden rows. I also checked the dimension formula for every \(d=1\) case.

| \(r\) | \(d\) | Admissible \(H\) tested | Discrepancies |
|---:|---:|---:|---:|
| 3 | 1 | 35 | 0 |
| 4 | 1 | 743 | 0 |
| 4 | 2 | 743 | 0 |

**COMPUTED — CORRECT, `run_checks.sh` lines 1–13.** On a working-folder copy, all nine manifest entries passed and all three sequential program outputs matched their saved files. The independent checks are in `audit.py` and `small.py`.

## What failed

**WRONG — paper line 168.** The source’s first pair contains \(\mathbf1\), which forms a triangle with \(e_2,\mathbf1+e_2\). The paper’s swapped binary representation is triangle-free. This is already a counterexample at \(r=4\). Remove the identification and retain the direct argument for the parity family. The overall verdict should therefore be **WRONG for the source-identification sentence, CORRECT for the three theorems**.

**COMPUTED — execution limits.** The sandbox rejected the attempt to lower process priority with `nice`. The first independent run also encountered Python 3.9’s lack of `int.bit_count()`. I used binary digit counts in the small checks. I interrupted the first exhaustive-check run because its pivot selection used the partial order on sets. With sorted tuples providing a total order, the full enumeration completed. All reported results come from completed runs.

## What I did not check

**OPEN.** I did not decide positive-characteristic realization of the same complementary bases by a different matroid, individual exchange assertions in the failing range, or exact support for general matroids. I did not independently audit the historical search record in lines 203–205, the preliminary scripts mentioned in line 207, or unrelated results of the source. I did not formally verify the proofs or exhaustively enumerate admissible \(H\) beyond rank four.
