# Rational harmonic functions on complementary bases of paired matroids

2026-12-27 (version 1)

> **Status.** AMR-2026-401, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof uses basis exchange, polynomial restrictions and determinants. Computations check finite instances. Nothing in Lean. A separate OpenAI Codex session ([ANS-3349](../../reviews/ANS-3349-codex-review-AMR-2026-401.md)), the same kind of system as the author, reviewed an earlier draft and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee found an incorrect identification of two binary matroids and a faulty exchange argument. The overlap reviewer checked the corrected comparison and forced vanishing and independently enumerated both matrices in ranks 4, 6, 8 and 10. The publication edits received no further referee review. Oki and Schwarcz’s binary obstruction already forces vanishing on the odd transversals of their example. The parity matrix has a different set of dependent triples. [Filmus and Mossel](https://arxiv.org/abs/1507.02713) study harmonic expansions and [Wu and Sun](https://arxiv.org/pdf/math/0606708#page=4) give a spike determinant formula. The support criterion prescribes individual zeros on the cube. No human has checked anything. There is no formal proof or claim of novelty.

## Abstract

For every even $`r\ge 8`$ we construct a rank-$`r`$ matroid on $`2r`$ elements with a rational harmonic function nonzero exactly on its complementary bases. The matroid has no representation over any field. Even its family of complementary bases cannot come from a matroid representable in characteristic zero. This gives an infinite class for the question of Oki and Schwarcz [1, §7, item 1].

We characterize exact support for a larger family by the zero sets of even polynomials of degree at most $`2d`$ on the sign cube, where $`d`$ bounds the number of full pairs in a basis. Under the parity restriction in even rank, exact support holds precisely for $`r\le 4d`$. In even ranks $`r>4d`$ all transversal coordinates are forced to vanish. The failures have unbounded connectivity. At $`d=1`$ we distinguish the parity matroid from the binary example of [1, p. 40] and prove forced vanishing for both in even ranks at least six.

## 1. Question and scope

Oki and Schwarcz ask in [1, §7, item 1, printed p. 41] to “find further classes of matroids for which such a harmonic function, over, say, $`\mathbb F=\mathbb Q`$ exists”. Here is the precise problem. For a rank-$`r`$ matroid $`M`$ on $`E`$ of size $`2r`$ put
```math
\mathcal C(M)=\{S\subseteq E:S\text{ and }E\setminus S\text{ are bases}\}.
```
We seek $`g:\binom Er\to\mathbb Q`$ with support **equal** to $`\mathcal C(M)`$ and satisfying [1, §5.1, (22), p. 21]
```math
\sum_{e\in E\setminus T} g(T\cup\{e\})=0
\qquad (T\in\binom E{r-1}).
```
Call this property exact support. A coordinate is *forced zero* if it vanishes for every harmonic function zero off $`\mathcal C(M)`$.

For comparison, order the ground set and let $`K`$ be an $`r\times 2r`$ representing matrix over a characteristic-zero field. For an $`r`$-set $`S`$ let $`\epsilon(S)`$ be the sign of the permutation listing $`S`$ and then its complement, each in order. The signed product from [1, Theorem 5.1] can be taken as
```math
g(S)=\epsilon(S)\det K[S]\det K[E\setminus S],
```
where brackets select columns. Indeed, list $`E\setminus T=\{f_1,\ldots,f_{r+1}\}`$ in order. The alternating sum of the columns $`K_{f_j}`$ weighted by $`(-1)^{j-1}\det K[(E\setminus T)\setminus\{f_j\}]`$ is zero by expansion with a duplicated row. Append this sum to the ordered columns on $`T`$ and take the determinant. Moving $`f_j`$ past the larger elements of $`T`$ to sort the first determinant gives exactly the signs above up to the fixed sign of listing $`T`$ before its complement. This proves the equations and the two determinants give the required support.

A rational linear functional on the span of the finitely many values can preserve every required nonzero. In a rational basis use weights $`1,t,t^2,\ldots`$, avoiding the finitely many integer roots of the resulting nonzero polynomials. The resulting rational-valued function works for every matroid with the same $`\mathcal C`$. Section 3 rules out even this transfer from characteristic zero for the block examples.

We study the given ground set. Applying the result to exchanges on a different ground set would require checking the corresponding support condition there.

## 2. A criterion on the cube

Let $`r\ge3`$, $`1\le d\le\lfloor r/2\rfloor`$. Split $`E`$ into legs $`L_i=\{a_i,b_i\}`$ for $`i\in[r]=\{1,\ldots,r\}`$. Write $`h(S)`$ for the number of legs contained in $`S`$. An $`r`$-set with $`h`$ full legs has $`h`$ empty legs. A transversal $`T_x`$ chooses $`a_i`$ if $`x_i=1`$ and $`b_i`$ if $`x_i=-1`$, for $`x\in\{\pm1\}^r`$.

Let $`H`$ be any set of sign vectors with no two differing in exactly one coordinate. Define $`M(r,d,H)`$ by the following bases.

- All $`r`$-sets with $`1\le h\le d`$.
- All $`T_x`$ with $`x\notin H`$.

**Basis exchange.** One-full-leg bases exist. For bases $`X,Y`$ and $`e\in X\setminus Y`$ put $`I=X\setminus\{e\}`$. If $`h(I)=0`$, adding on an occupied leg gives one full leg. Of the two choices on the missing leg at most one is forbidden by the condition on $`H`$. A sole candidate in $`Y\setminus X`$ gives $`Y`$. If $`0<h(I)<d`$ every candidate works. If $`h(I)=d`$, then $`Y`$ occupies at least $`r-d`$ legs and $`I`$ occupies $`r-1-d`$. Pick from $`Y`$ on a leg missing in $`I`$. This element is outside $`X`$ since $`e\notin Y`$. Thus the listed sets are the bases of a matroid.

Write $`F=H\cup(-H)`$. Complementation interchanges full and empty legs and reverses all transversal signs. Thus the allowed nontransversals in $`\mathcal C(M)`$ are as above and the allowed transversals have $`x\notin F`$. Put
```math
\chi_A(x)=\prod_{i\in A}x_i,\qquad
V_d=\mathrm{span}_{\mathbb Q}\{\chi_A:A\subseteq[r],\ \lvert A\rvert\le2d,\ \lvert A\rvert\text{ even}\}.
```

**Theorem 1 (proved).** Exact support holds precisely when some $`Q\in V_d`$ has zero set exactly $`F`$ on the cube. This includes $`Q=0`$ if $`F`$ is the whole cube. More precisely, write $`v(x)`$ for the vector of the displayed characters at $`x`$. A transversal is forced zero exactly when
```math
v(x)\in\mathrm{span}_{\mathbb Q}\{v(y):y\in F\}.
```
Every allowed nontransversal can receive a nonzero value.

**Proof.** Take a harmonic $`g`$ zero off $`\mathcal C(M)`$ and encode it by the homogeneous multilinear polynomial
```math
P=\sum_{S\in\binom Er}g(S)\prod_{e\in S}z_e,\qquad
D=\sum_{e\in E}\partial_{z_e}.
```
The harmonic equations say $`DP=0`$ by coefficient comparison. Equivalently $`P`$ is invariant under adding a common scalar to all variables, by differentiation in that scalar over the rationals. Write $`u_i,v_i`$ for the variables on leg $`i`$. Adding one to the point with legs $`(x_i,-x_i)`$ leaves just the chosen variables nonzero, each equal to two. Thus
```math
Q(x):=\chi_{[r]}(x)g(T_x)=2^{-r}\chi_{[r]}(x)P((x_i,-x_i)_{i=1}^r).
```
A full leg contributes $`-1`$, an empty leg contributes $`1`$ and a singleton contributes $`\pm x_i`$ before sign multiplication. Thus each surviving monomial gives a scalar times the character on its full and empty legs, of even degree $`2h\le2d`$. This proves necessity.

Conversely set $`s_i=u_i+v_i`$, $`p_i=u_iv_i`$, $`z_i'=u_i-v_i`$ and
```math
K_{ij}=s_i s_j-2p_i-2p_j.
```
Since $`Ds_i=2`$ and $`Dp_i=s_i`$, both $`K_{ij}`$ and $`z_i'`$ are killed by $`D`$. For a pairing $`\pi`$ of any admissible $`A`$ take
```math
P_{A,\pi}=\prod_{\{i,j\}\in\pi}K_{ij}\prod_{\ell\notin A}z_\ell'.
```
This is homogeneous multilinear of degree $`r`$, uses at most $`\lvert A\rvert/2`$ full legs per term and has transversal coefficient $`\prod_{\ell\notin A}x_\ell=\chi_{[r]}(x)\chi_A(x)`$, since each paired factor contributes one there. Linear combinations lift all $`Q\in V_d`$ vanishing on $`F`$.

To reach a target with full leg $`i`$ and sole hole $`j`$, use a third leg $`k`$ and the polynomial
```math
C_{ijk}=\big[p_i(s_j-s_k)+p_j(s_k-s_i)+p_k(s_i-s_j)\big]
\prod_{\ell\notin\{i,j,k\}}z_\ell'.
```
Applying $`D`$ to the bracket gives $`s_i(s_j-s_k)+s_j(s_k-s_i)+s_k(s_i-s_j)=0`$ since the derivatives of the differences vanish. Every term has one full leg, and the target coefficient is $`\pm1`$. For a target with $`h\ge2`$ full legs take $`A`$ to be the full and empty legs. Pair full to empty in $`\pi`$. Change two such pairs to a full-full and an empty-empty pair in $`\pi'`$. Then $`P_{A,\pi}-P_{A,\pi'}`$ vanishes on transversals and gives $`\pm 2^h`$ at the target, since the second product misses it. Both constructions preserve all required zeros.

The coefficient vectors of the possible $`Q`$ form the annihilator of the span of the forbidden rows. Its annihilator is that same row span, proving the test since $`\chi_{[r]}`$ never vanishes. Given a witness for each desired coordinate, a single rational combination suffices by weighting successive witnesses by powers of one integer and avoiding the finitely many roots of the nonzero coordinate polynomials. This proves the theorem.

At $`d=\lfloor r/2\rfloor`$ every $`H`$ as above works. Indeed the characters are an orthogonal basis under summation on the cube (a nonempty character sums to zero by flipping one sign). The indicator of the complement of $`F`$ is invariant under total sign reversal, so its expansion uses only even characters.

**Dimension for one full leg.** When $`d=1`$ the dimension of the space of harmonic functions zero off $`\mathcal C(M)`$ equals
```math
\binom r3+1+\binom r2-\mathrm{rank}_{\mathbb Q}\{v(y):y\in F\}.
```
Indeed the last three terms give the dimension of the transversal image by Theorem 1. In the kernel of transversal restriction only one-full-leg terms remain. Expand the singleton factors in the basis $`s_i,z'_i`$. Fix the legs with difference factors $`z'_i`$ and call the remaining set $`U`$. After suppressing the fixed product the terms are $`b_{ij}p_i\prod_{k\in U\setminus\{i,j\}}s_k`$ for distinct $`i,j\in U`$. Differentiation preserves the difference factors. Coefficients with hole $`j`$ and no full leg give $`\sum_{i\ne j}b_{ij}=0`$. Those with full leg $`i`$ and holes $`j,k`$ give $`b_{ij}+b_{ik}=0`$. These are all conditions, since on singleton legs the two linear forms are independent. There are no terms with fewer than two indices. With two indices the column sums force zero. With four or more, the pair sums at three different holes force each row zero. For $`U=\{1,2,3\}`$ after relabeling, the row and column conditions give $`b_{12}=b_{23}=b_{31}=t`$ and $`b_{21}=b_{32}=b_{13}=-t`$. These satisfy all equations and give the cyclic polynomial above. Thus each triple contributes one dimension.

## 3. Examples beyond characteristic-zero complementary bases

**Theorem 2 (proved).** For $`r=2m`$, $`m\ge4`$, group the legs into blocks of two. Put $`y_i=x_{2i-1}x_{2i}`$ and let $`H`$ consist of strings with exactly two negative $`y_i`$. Then $`M=M(r,1,H)`$ has exact support and is unrepresentable over every field. No matroid on this ground set representable in characteristic zero has the same family of complementary bases.

**Existence.** A single flip changes the count by one and total reversal preserves it. Thus $`H`$ is admissible and $`F=H`$. Use Theorem 1 with
```math
Q(x)=4-m+\sum_{i=1}^m y_i.
```
Its value at $`k`$ negative blocks is $`4-2k`$. For example at rank eight there are $`6\cdot 16=96`$ forbidden transversals. The other $`160`$ and all $`8\cdot7\cdot 2^6=3584`$ sets with one full leg are complementary bases.

We give three steps to prove the representation assertions.

### 3.1. What the complementary bases force

Suppose $`N`$ has this same $`\mathcal C`$. Its dual $`N^*`$ also has that family, since the dual bases are complements of bases. In both matroids any two legs together have rank at least three, since three points from them extend to a one-full-leg basis.

Fix two legs with union $`U`$. Suppose $`U`$ has rank four in both matroids. Fix a transversal $`W`$ on the remaining $`r-2`$ legs. In either matroid, $`U`$ and any $`r-3`$ points of $`W`$ span, by using three elements of $`U`$. Consider the restriction to $`W`$ after contracting $`U`$. Its bases are the subsets of $`W`$ completing $`U`$ to a basis. Its rank is $`r-4`$ and every single deletion spans, so its rank-two dual has no loops. For two such rank-two matroids a common basis always exists. Choose a pair independent in the first. If it is parallel in the second, choose an element outside that parallel class. It forms a basis in the second with either original element, and in the first with at least one of them, by transitivity of parallelism. Here parallelism of nonloops means that the pair has rank one, and transitivity follows from rank submodularity.

Removing this common dual pair from $`W`$ leaves a common basis of the two restrictions. Adjoining $`U`$ gives a basis of both $`N`$ and $`N^*`$ with two full legs, impossible. Hence each leg pair has rank three in at least one of $`N,N^*`$.

In either matroid the relation of having union of rank three is transitive on distinct legs. Two such unions sharing a leg have combined rank at most four by submodularity. If the two outside legs together had rank four, adding one point of the middle leg would give five independent points, since one can leave a fourth leg empty and fill all remaining legs singly to get a one-full-leg basis. This is impossible. Thus each matroid gives an equivalence relation after adjoining equality. If the first has two or more classes, all cross-class pairs are related in the second, so the second has just one class. We can therefore take either $`N`$ or $`N^*`$ with **all** unions of two legs of rank three. For $`N=M`$ this holds in $`M`$ directly, since two full legs are excluded from every basis.

### 3.2. The resulting matrix

If $`N`$ is represented, so is its dual over the same field, by taking a basis of the orthogonal row space. Indeed projection of that space onto a set of $`r`$ coordinates is injective precisely when the complementary columns of the original matrix are independent. Use the orientation just established. The all-plus transversal is a complementary basis, so normalize the representation to $`[I\ B]`$ with the $`a_i`$ first.

All off-diagonal entries of $`B`$ are nonzero by a one-element replacement giving one full leg. All minors on two rows and two columns with disjoint index sets vanish, since two column legs together have rank three when their identity columns are included. Thus for rows $`i,j`$ the ratio $`B_{ik}/B_{jk}`$ is constant over $`k\notin\{i,j\}`$. These ratios multiply consistently on triples by using a common outside column. Taking ratios to a reference row gives nonzero $`\alpha_i`$ such that $`B_{ik}/\alpha_i`$ depends only on $`k`$ for $`i\ne k`$. Rescale rows and columns, restoring the identity columns, to obtain
```math
B=\mathbf 1\mathbf 1^{\mathsf T}+\mathrm{diag}(t_1,\ldots,t_r).
```
The minor with ordered rows $`i,j`$ and columns $`i,k`$ for distinct $`i,j,k`$ is $`t_i\ne0`$ since the corresponding two replacements give one full leg. For $`S=\{i:x_i=-1\}`$ the determinant on $`T_x`$, up to sign, is
```math
\det B[S,S]=\Big(\prod_{i\in S}t_i\Big)L(S),
\qquad L(S)=1+\sum_{i\in S}c_i,\qquad c_i=t_i^{-1}.
```
Expand in columns, noting that two all-ones columns give zero.

If the original $`M`$ were represented, $`L(S)`$ would vanish for every choice with exactly two negative blocks. In any given block one can switch between the two singleton choices while keeping one other block negative. Its two coefficients must therefore be equal. One can also switch between neither and both in that block with two other blocks negative. Its two coefficients must sum to zero. As they are nonzero this forces characteristic two. Comparing the sums for any two negative blocks with one block fixed shows the common coefficients of all blocks are equal. Then $`L(S)=1`$ for two individual switches in distinct blocks, a contradiction.

### 3.3. Excluding the same complementary bases in characteristic zero

Over any characteristic-zero field the only members of $`V_1`$ with coefficients extended to that field vanishing on $`H`$ are multiples of $`Q`$. To see this, fix $`y`$ with two negative entries and write each block as $`(z_i,z_i y_i)`$. The $`z_i`$ vary freely. For each pair of blocks the coefficient of $`z_i z_j`$ is of the form
```math
a+b y_i+c y_j+e y_i y_j.
```
It vanishes by character orthogonality. All four patterns on those two blocks occur because $`m\ge4`$. Thus all cross-block coefficients vanish. The remaining form $`a_0+\sum b_i y_i`$ vanishes whenever exactly two entries are negative. Comparing pairs sharing one index shows all $`b_i`$ are equal, giving the assertion.

By §3.2, a characteristic-zero realization of the same complementary bases would have $`L(S)L([r]\setminus S)`$ vanishing exactly on $`H`$. In signs this product is
```math
\left(1+\tfrac12\sum_i c_i\right)^2-
\tfrac14\left(\sum_i c_i x_i\right)^2.
```
It belongs to $`V_1`$ over the field after reducing $`x_i^2=1`$. Every cross-block coefficient is $`-c_i c_j/2\ne0`$, contradicting the preceding calculation. This completes the proof.

**Why the particular zeros matter.** A related construction forbids just weights $`j,r-j`$, where weight counts minus signs and $`1\le j<r/2`$ with $`r-2j\ge2`$. Here $`(\sum x_i)^2-(r-2j)^2`$ works for $`d=1`$. But the same complementary bases arise over the rationals from $`[I\ B]`$ with $`B=\mathbf1\mathbf1^{\mathsf T}-jI`$. Indeed the transversal determinant vanishes just at weight $`j`$, one full leg supplies $`\mathbf1`$ and the occupied unit vectors, and two full legs give a dependence. Thus these two layers alone would allow direct use of [1]. Theorem 2 avoids this issue.

## 4. The parity threshold

**Theorem 3 (proved).** Take $`H=\{x:\chi_{[r]}(x)=1\}`$. Odd ranks always have exact support. Even ranks have it exactly when $`r\le4d`$. In the failing range every allowed transversal is forced zero, and the matroid is $`(2d+1)`$-connected.

**Proof.** In odd rank $`F`$ is the whole cube, so use zero with Theorem 1. In even rank $`F=H`$. Vanishing there gives
```math
Q+\chi_{[r]} Q=0
```
on the cube. The first term uses degrees at most $`2d`$ and the second degrees at least $`r-2d`$, since multiplication complements the index set. When $`r>4d`$ the degrees are disjoint and orthogonality forces $`Q=0`$. Otherwise split $`[r]`$ into even parts $`A,B`$ of sizes at most $`2d`$, for instance $`\lvert A\rvert=2d`$. Then $`\chi_A-\chi_B=\chi_A(1-\chi_{[r]})`$ has the right zeros.

For connectivity suppose $`r\ge4d+2`$. Take $`X`$ of size $`s\le r`$ and $`Y=E\setminus X`$. Write $`h=h(X)`$. If $`X`$ is not a transversal, the ranks are
```math
\rho(X)=s-\max(0,h-d),\qquad
\rho(Y)=r-\max(0,h-d).
```
For $`X`$ keep one per occupied leg and up to $`d`$ second points. A partial set of size below $`r`$ with at most $`d`$ full legs extends by filling empty legs until size $`r`$, choosing an allowed final sign if completing a transversal. For $`Y`$ there are $`r-h`$ occupied legs and at least $`h`$ doubles. With $`h>0`$ take one per occupied leg and $`\min(h,d)`$ extra points. With $`h=0`$ and $`s<r`$ take a full leg and one point in each of $`r-2`$ other legs. These counts attain the bounds from size, rank and the cap on full legs. Hence
```math
\rho(X)+\rho(Y)-r=s-2\max(0,h-d)\ge\min(s,2d).
```
For a transversal split both ranks are at least $`r-1`$ by the last-sign choice, so the same bound holds. This excludes every $`k`$-separation with $`1\le k\le 2d`$, meaning both sides of size at least $`k`$ and rank sum minus $`r`$ below $`k`$. Take $`r=4d+2`$ for unbounded connectivity.

### 4.1. Two binary configurations

Let $`r\ge4`$ be even, let $`e_i`$ be the unit vectors over $`\mathbb F_2`$ and let $`\mathbf1`$ be the all-ones vector. Order each leg as $`(a_i,b_i)`$. The two matrices below differ in their first column.

- **Parity, $`d=1`$.** Use $`(\mathbf1+e_1,e_1)`$ and $`(e_i,\mathbf1+e_i)`$ for $`i\ge2`$.
- **Oki and Schwarcz [1, p. 40, after Theorem 6.19].** Use $`(\mathbf1,e_1)`$ and $`(e_i,\mathbf1+e_i)`$ for $`i\ge2`$.

The second matrix has a dependent triple $`\mathbf1,e_2,\mathbf1+e_2`$. In the first matrix the columns are distinct and nonzero. Adding three of them gives one or three distinct unit vectors summed together, possibly plus $`\mathbf1`$. This is nonzero for $`r\ge4`$. Thus even relabeling cannot identify the matroids.

For the first matrix, before interchanging the two labels on leg one, each pair is $`(e_i,\mathbf1+e_i)`$. A transversal of weight $`w`$ (number of minus signs) then has determinant $`1+w`$ by column expansion. Interchanging labels reverses parity. A full leg supplies $`\mathbf1`$ and hence all occupied unit vectors, so with just one hole the set spans. Two full legs give equal pair sums. This proves the entire basis rule for $`M(r,1,H)`$ in Theorem 3. Its complementary bases are all one-full-leg sets and the odd-weight transversals, since $`r`$ is even.

For the second matrix a transversal containing $`\mathbf1`$ is always a basis, by adding it to each chosen $`\mathbf1+e_i`$ to recover $`e_i`$. One containing $`e_1`$ has determinant $`1+w'`$, where $`w'`$ counts minus signs on legs $`2,\ldots,r`$. The first leg contributes one minus sign to the member containing $`e_1`$, so this member is a basis exactly when its total weight is odd. The complement contains $`\mathbf1`$ and has the same weight parity since $`r`$ is even. Again the complementary transversals are precisely the odd ones.

Consider a partition into two nontransversal $`r`$-sets in the second matrix. If leg one is split, the side containing $`\mathbf1`$ contains a full leg $`i\ge2`$ and hence a dependent triple. If the first leg is full on one side, that side must have no other full leg for the same reason. With exactly one full leg there, it spans by recovering the occupied unit vectors together with $`\mathbf1`$. The other side misses leg one and has one full leg, so recovers $`\mathbf1,e_2,\ldots,e_r`$. This proves that the second family of complementary bases is a strict subset of the first. For example a set with leg two full, leg three empty and all others single belongs only to the first family.

For even $`r\ge6`$ the forced zeros of Theorem 3 therefore carry over to the second matrix. Every harmonic function supported within its complementary bases is supported within those of the first, and both require all odd transversals for exact support.

## 5. Finite checks

**Computed.** The following counts use individual sets. Nullity is for the rational system after deleting disallowed columns. The parity rule forbids even weights, the layers rule forbids weights two and four at rank six, and the asymmetric rule forbids only the all-plus basis. In that last case the all-minus set also disappears from the support.

| Rank | d | Rule | Columns | Nullity | Forced zeros among columns |
|---:|---:|---|---:|---:|---:|
| 3 | 1 | parity | 12 | 1 | 0 |
| 4 | 1 | parity | 56 | 7 | 0 |
| 5 | 1 | parity | 160 | 10 | 0 |
| 6 | 1 | parity | 512 | 20 | 32 |
| 6 | 1 | layers | 514 | 21 | 0 |
| 5 | 1 | asymmetric | 190 | 20 | 0 |
| 5 | 1 | unrestricted transversals | 192 | 21 | 0 |
| 4 | 2 | parity | 62 | 10 | 0 |
| 5 | 2 | parity | 220 | 26 | 0 |

[incidence.py](programs/incidence.py) eliminates integer rows of the unsigned equations and expresses each coordinate in rational free variables. All 32 forced zeros in rank six are the allowed transversals. Two artificial rank-five controls fail. Just the two constant transversals give nullity zero. Removing only the all-plus column from the 192-column case gives nullity 20 with the all-minus coordinate forced zero.

[witness.py](programs/witness.py) expands integer witnesses, checks the support against all $`r`$-sets and sums every row. It covers Theorem 2 for ranks 8 and 10, the two layers at rank 6, and parity at $`(r,d)=(3,1),(4,1),(5,1),(6,2),(8,2)`$. At each step a correction scaled by one more than the largest absolute coefficient preserves all previously covered positions. Deleting a nonzero value breaks exactly $`r`$ equations in each run.

[restriction.py](programs/restriction.py) enumerates the cube for Theorem 2 in ranks 8, 10, 12 and 14. On the forbidden strings the constant and pair characters have ranks 28, 45, 66 and 91 modulo 101. Each gives a rational lower bound by a nonzero minor, and $`Q`$ gives the matching upper bound of one less than the column count.
[binary.py](programs/binary.py) uses Gaussian elimination over the binary field on all triples and all rank-sized subsets of both matrices of §4.1 for ranks 4, 6 and 8. It checks the parity basis rule and both descriptions of complementary bases. The parity matrix has zero dependent triples in each run, while the second has 3, 5 and 7. At rank four both have eight complementary transversals, with 48 and 24 complementary nontransversals respectively.

These checks illustrate the proofs. Run `sh run_checks.sh` to reproduce the [saved output](output/).

## 6. Sources and limits

1. Taihei Oki and Tamás Schwarcz, [*Generalizing the Multiple Exchange Property for Matroid Bases*](https://arxiv.org/pdf/2511.16021v3), arXiv:2511.16021v3, 28 July 2026. See [p. 21](https://arxiv.org/pdf/2511.16021v3#page=21), [p. 40](https://arxiv.org/pdf/2511.16021v3#page=40) and [p. 41](https://arxiv.org/pdf/2511.16021v3#page=41).

**Reading and verification.** For this revision we consulted [1] at the definition and determinant result (§§5.1–5.2), the binary example (p. 40) and the question (§7, item 1). We did not read the whole paper or independently repeat the earlier literature search. We did not inspect preliminary scripts or rerun the separate review computations. Section 5 lists the full ranges checked by the accompanying programs.

**Scope.** Theorem 1 classifies exact support under the stated leg and basis rules. Theorem 2 excludes representations of the constructed matroids in every characteristic and excludes transfer of their complementary bases from characteristic zero. Realization of that same family by a different matroid in positive characteristic remains undecided here. Theorem 3 gives the parity threshold and unbounded connectivity of failures. We leave general matroids and individual exchange assertions in the failing range untreated.

## Changes

- 2026-12-27 (version 1). Corrected the identification in the draft (§4, former line 168). The matrix of [1] has a dependent triple absent from the parity matrix. Section 4.1 proves the precise inclusion of complementary families and derives forced vanishing from Theorem 3.
- Removed the draft's direct argument (former lines 170–175). In $`A-e-i+f+b`$, with $`A`$ a transversal, $`f`$ the mate of $`e`$ and $`b`$ on a third leg, the leg of $`e`$ remains single, the leg of $`i`$ is empty and only the leg of $`b`$ is full. The support restriction allows that term. For example take $`A`$ all plus, remove $`a_1,a_2`$ and add $`b_1,b_3`$.
- Added the binary matrix check, made the determinant argument explicit and clarified the scope of the proofs and computations.
