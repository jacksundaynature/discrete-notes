# Independent referee report on *Source and sink deletion along a directed path in a symmetric oriented graph*, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-236](../papers/symmetric-oriented-path-deletion/paper.md) in a separate session of the same kind of system as the author. The reviewer found the proof correct and independently reproduced the enumeration and rooted checks. The reviewer did not run the shell wrapper. The reviewer’s own verification programs are not included. In this copy the original heading is moved above the verdict and the version reviewed is identified. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `23b3349369935720035fd57daaa0a13d8b1bab8c8e1b812e4ed22f3e45083854`.

CORRECT

## Results

- **PROVED — CORRECT** (`paper.md`, lines 23–41 and 45–168). The single-length hypothesis \(k+b\ge 2\max(m,b+1)\) suffices for all the stated conclusions, including \(H-u\) and arbitrary replacement tournaments. The proof works at equality, for \(m=1\), and for cores containing directed cycles.
- **COMPUTED — CORRECT** (lines 170–210). I independently enumerated the forward graphs with a fixed spanning path for orders 3 through 9. At order 9, exactly **1,437** of **268,435,456** candidates were symmetric. Every one passed both endpoint deletions. The cited component and Hamiltonian-path results extend the check to all acyclic oriented graphs through order 9.
- **COMPUTED — CORRECT** (lines 75 and 212–227). I reproduced the controls, all reported rooted-core pass sets, all 162 finite-alphabet identities and both failed substitutions in each of the 108 nonempty-tournament cases.
- **OPEN** (lines 13, 234 and 238). The unrestricted question, the cyclic cases of order 9 outside the proved families, and the least sufficient length remain unresolved by this work.

I found no mathematical gap, incorrect quantifier, or discrepancy between the reported tables and my independent calculations. There is no separate abstract. The opening summary and closing statement give the correct scope of the results.

## 1. Source, definitions and scope

**PROVED — CORRECT** (lines 9–21, 39–41, 172, 210 and 231–232). I read the relevant passages in the two cited v1 papers. Question 6.2 on page 25 of the first paper asks about deleting a source or a sink from a symmetric oriented graph, and the authors report verification through eight vertices. The quotation and bound agree. The first paper defines proper colorings, ascents, the ordered positive multiplicities after suppressing zeros, and symmetry coefficientwise in \(q\) exactly as used here. Equality over \(\mathbb Q(q)\) is equivalent since all differences under consideration are polynomials in \(q\). The component reduction and local tournament criterion are [I, §2.1, Corollary 2.4, Proposition 2.7 and §6.2](https://arxiv.org/pdf/2612.31201v1).

The second paper's Proposition 3.5 assumes symmetry of the graph before attaching an out-leaf and conditions its conclusion on symmetry after attachment. Reversal exchanges the corresponding types of leaf. Its Theorem 4.1 includes all three hypotheses used in the enumeration, namely acyclicity, connectedness and symmetry. I also read its argument using the top \(q\)-coefficient and the reachability poset. [II, Proposition 3.5 and Theorem 4.1](https://arxiv.org/pdf/2612.31202v1)

**PROVED — CORRECT** (lines 23–41). The deletion consequence applies to the initial path vertex when the tournament is empty and to a source of the tournament when one exists. A core vertex that is independently a source need not be covered by that argument. The text specifies the relevant vertices. A transitive tournament of order \(b\) has a source of outdegree \(b\) after attachment, counting its arc to \(p_1\). For a one-vertex core, each in- and out-neighborhood in this example induces a tournament. Every proper coloring reverses its ascent count from \(a\) to \(|E|-a\) upon reversing the arcs. This proves the stated reversal formula and the sink version.

## 2. Proof of the length theorem

### Path and tournament series

**PROVED — CORRECT** (lines 45–73). Work on \(N\ge1\) colors over \(\mathbb Q(q)\). For adjacent indices,
\[
B_{j+1}-B_j=z(qx_jB_j-x_{j+1}B_{j+1})
             =z\big((TB)_{j+1}-(TB)_j\big).
\]
Also,
\[
E(qz)-E(z)=(q-1)z\sum_i x_i B_i
\]
by changing the factors from left to right. Thus the common value of \(B_j-z(TB)_j\) is \(E-z\sum_i x_iB_i=Q\). Since \(Q(0)=1\), division gives
\[
PB=(I-zT)^{-1}\mathbf1.
\]
Each application of \(T\) adds an incoming vertex of a different color, multiplying by its variable and by \(q\) exactly when its color is smaller than the current terminal color. Pairing with \(Y_j\) proves \(X=PR\).

For a fixed set of \(b\) tournament colors avoiding the color \(j\) of \(p_1\), the external ascent weight is \(q\) to the number of selected colors below \(j\). The sum over their assignments to the tournament is the ranking polynomial \(A_C\), independent of the selected set. Thus the terminal vector for the tournament is \(A_C[z^b]B\). The path contributes \(T^k\), giving
\[
X_{G_{k,C}}
=A_C\sum_{a=0}^b [z^a]Q\, X_{G_{k+b-a}}.
\]
Here every index \(k+b-a\) is at least \(k\). The empty tournament has \(A_C=1\), and all ranking polynomials are nonzero since \(A_C(1)=b!\). Consequently symmetry of the specified graph gives precisely the symmetry at \(z^K\) used later. All these identities are compatible with deleting zero variables.

### Derivations

**PROVED — CORRECT** (lines 79–93). For a nonempty prefix \(\beta\) of length \(d\) and weight \(r\), the two choices according as \(x\) is skipped or used have multiplicities \(\binom Nd\) and \(\binom N{d-1}\). Polynomial evaluation at \(-1\) gives the two signs in line 84. Multiplicativity holds by polynomial identity from all nonnegative integers \(N\). At \(x=t\) the specialization is the identity on the original alphabet. Differentiating a product there consequently gives the ordinary product rule, with the undifferentiated factors independent of \(t\). The signed extraction yields \((-1)^{r-d}\beta_1\), including \(r=1\). Permutations of the original variables commute with the construction on symmetric inputs.

Since \(D_r e_a=e_{a-r}\) for \(a\ge r\) and zero otherwise,
\[
D_rQ=z^r\frac{qE-q^r E(qz)}{q-1}.
\]
Using \(J=qS+1-q\), the inverse rule gives
\[
D_rP=z^rP\,\frac{q^rJ-qS}{q-1}
     =z^rP(q[r]S-q^r).
\]
Then \(D_rS=z^r S(1+q[r]S-q^r)=z^r[r]SJ\). These calculations use formal \(q\), which permits the divisions later in the proof.

### Root calculation

**PROVED — CORRECT** (lines 95–117). I checked the first-part multiplicity, including an empty initial gap and a shared first class.

Splitting an ordered alphabet into two consecutive alphabets splits \(M_\alpha\) into the sum over all prefix–suffix decompositions. Applying \(\lambda_r\) to the weight-\(r\) first factor implements \(D_r\). For a product of two positive-degree homogeneous functions of total degree \(r\), this scalar is zero by applying the product rule and taking the constant term.

If the root lies outside \(A\), all initial extra letters from \(B\) precede the root. Their contribution is \(q^{r-a}z^{r-a}e_{r-a}\). For \(a>0\), \(r-a\ge m-a>0\), so the preceding vanishing applies to \(X_{H[A]}e_{r-a}\). For \(a=0\), \(\lambda_r(e_r)=1\) and the complementary factor is \(R\), giving \(q^rz^rR\).

If the root lies in \(A\), write \(d\) for the number of original classes and \(j\) for the root class. With \(i\) extra letters and \(t\) of them sharing original classes, the resulting length is \(d+i-t\). The sign is
\[
(-1)^{a+i-(d+i-t)}=(-1)^{a-d}(-1)^t.
\]
Thus after removing the common sign each share contributes a minus sign. Each of the \(j\) gaps before the root allows a sequence weighted by \(qw\), and each of the \(d-j+1\) later gaps allows a sequence weighted by \(w\). Optional shares cancel all but one denominator of each kind, giving \(L=1/((1-qw)(1-w))\).

When the first gap is empty, the correction for the size of the first class is \((\alpha_1-1)(1-qw)L\). A share there is possible only for \(j>1\). Forcing it replaces its optional factor \(1-qw\) by \(-qw\), while the empty gap supplies \(1-qw\). Its correction is therefore \(-\mathbf1_{j>1}qwL\). The coefficient after adding the corrections is
\[
[i+1]+(\alpha_1-1)-\mathbf1_{j>1}q[i]
=\alpha_1+\mathbf1_{j=1}([i+1]-1).
\]
This holds for \(i=0\), \(d=1\), and \(j=d\) as well. The complementary factor is \(E X_{H-A}\), because every remaining color exceeds the root color. The equality
\[
[r-a+1]=q^{1-a}[r]+\frac{1-q^{1-a}}{1-q}
\]
makes the dependence affine in \([r]\) with coefficients independent of \(r\). Including the internal and crossing weights, \(z^{-a}\), and \(X_{H-A}\) gives the asserted \(F,V\) of degree \(m-a\) at \(z^{-a}\). This verifies the uniformity needed for the second derivative.

### Recovery at the boundary

**PROVED — CORRECT** (lines 121–147). For \(r,s\ge h\), each operator kills \(C_b\) since \(b<h\), and kills every coefficient of \(F,V\) since its degree is at most \(m-1<h\). The product rule suffices even if a coefficient of \(C_bF\) has total degree at least \(h\).

The \(q^rX\) terms from \(D_rP\) and \(D_rR\) cancel. With \(f=C_bF\) and \(W=C_b(qX+V)\) this leaves
\[
D_rZ=z^r S(f+[r]W),\qquad D_sW=qD_sZ.
\]
In \(D_sD_rZ-D_rD_sZ\) the terms involving \(W\) cancel, leaving
\[
z^{r+s}([s]-[r])(1-q)S C_bF.
\]
For \(r=h,\ s=K+a-h\) one has \(s\ge h+a>h\), even at \(K=2h\). The scalar is nonzero in \(\mathbb Q(q)\), and \(K-r-s=-a\). These choices recover every coefficient of \(SC_bF\) from \(-m\) through \(-1\). Its lower support bound and \((SC_b)_0=1\) justify triangular inversion from \(-m\) upward. This proves symmetry of \(F\).

For each \(-m\le j\le K-h\), \(h\le K-j\le K+m\), and the input coefficient has degree \(K+m\). Applying this single derivation and subtracting the symmetric contribution of \(Sf\) allows division by \([K-j]\ne0\). Hence \(SC_b(qX+V)\) is symmetric throughout this interval. Inversion from \(-m\) upward now gives symmetry of \(qX+V\) through \(K-h\). The negative support of \(V\) yields the required \(X_{G_j}\) for \(0\le j\le K-h\). Since \(K-h\ge h\ge m\), the next section has enough lengths. This also covers \(b=0\), \(b+1>m\), and \(m=1\).

### Extension to arbitrary lengths and deletion of the root

**PROVED — CORRECT** (lines 151–168). On \(N\le m+1\) colors, \(\deg_zR\le N-1\le m\), so \(R=QX\) is symmetric in the entire finite alphabet coefficientwise in \(z\).

At \(z=-1/x_l\) all \(B_j\) for \(j<l\) vanish, and \(B_l\) is nonzero over the rational function field. Descending induction on \(l\) proves independence. For the adjacent pair the two columns in the basis \(U,zU\) are \((1,y)\) and \((1,qx)\), with determinant \(qx-y\ne0\). Both replacement basis elements and every outside \(B_j\) are fixed by the swap. Uniqueness therefore gives invariance of the outside \(Y_j\), of \(Y_i+Y_{i+1}\), and of \(yY_i+qxY_{i+1}\).

A monomial witnessing failure of a degree-\(m\) identity must use one of the swapped variables. Retaining the other uses at most \(m+1\) variables altogether. In the degree-\(m+1\) identity every term contains both \(x\) and \(y\), including after the swap. For an outside identity \(x_j\mid Y_j\) retains the specified root color. Specializing all unused variables to zero thus preserves a witness and the adjacency of the pair, contradicting the small-alphabet result. This establishes symmetry of \(R\) on every alphabet. Multiplying by \(P\) and using the tournament formula proves all the length assertions.

For a swap among colors greater than 1, \(Y_1\) is an outside term. Its coefficient of \(x_1\) comes from colorings in which only the root has color 1, so every outgoing root arc ascends and every incoming one descends. Division by \(q^{d_H^+(u)}\) proves symmetry of \(H-u\), including the empty graph when \(m=1\).

## 3. Exhaustive acyclic computation

### Coverage and filters

**PROVED — CORRECT** (lines 172–198 and 210). By the cited Hamiltonian-path theorem, a connected symmetric acyclic orientation has a spanning directed path. Reachability along that path forces the unique topological order. Every arc is forward and every consecutive arc is present, leaving \(\binom{n-1}{2}\) free bits. An isomorphism preserves the forced order. The first and last vertices are the unique source and sink.

For a double class at the bottom, a nonedge pair contributes its outgoing degree sum as the crossing ascent count. At the top it contributes its incoming degree sum. The remaining colors are distinct, so the same permutation polynomial \(T_{ij}\) occurs in both. Differentiating at 1 cancels its derivative, and division by \((n-2)!\) gives
\[
\sum_v(n-1-d_v^+-d_v^-)(d_v^+-d_v^-)
=\sum_v((d_v^-)^2-(d_v^+)^2),
\]
since the degree sums agree. The endpoint evaluation at 2 and every other placement of the double class are necessary tests. In the full recurrence a least class \(I\) is independent and the crossing ascents are exactly the arcs from \(I\) to its complement. Each coloring occurs once. For a fixed composition \(\alpha\), at most \(n!/\prod_i\alpha_i!\) assignments contribute. Thus the coefficient and 64-bit evaluation bounds are valid, including order 9.

For a single vertex \(X=e_1\). At order two the possibilities have \(X=e_1^2\) or \((1+q)e_2\). Deletion gives \(1\) or \(e_1\) in these small cases. For disconnected graphs the cited component result gives symmetry of every component. Products of component functions follow from independent choices of colorings, and deletion changes just the affected factor. This proves coverage of all acyclic graphs in the stated range.

### Independent count

**COMPUTED — CORRECT** (lines 198–210 and `output/scan.txt`). I used an independent C++17 program, `audit.cpp`, with ordinary binary masks, recomputed degrees, and a table obtained by choosing the **last** vertex in a color order, weighting its incoming arcs. I projected the full arc sets onto each complement. Every survivor of the two endpoint filters went directly to an exact polynomial comparison. I used cuts between positions of a composition, selected the greatest independent color class, and compared adjacent exchanges of parts. Such exchanges generate every rearrangement. Both deletions were evaluated separately on each accepted graph.

| Order | Candidates | Balanced | Equal endpoints at 2 | Symmetric | Either deletion failed |
|---:|---:|---:|---:|---:|---:|
| 3 | 2 | 2 | 2 | 2 | 0 |
| 4 | 8 | 6 | 6 | 6 | 0 |
| 5 | 64 | 32 | 28 | 16 | 0 |
| 6 | 1,024 | 318 | 158 | 45 | 0 |
| 7 | 32,768 | 6,350 | 940 | 136 | 0 |
| 8 | 2,097,152 | 272,324 | 6,042 | 435 | 0 |
| 9 | 268,435,456 | 25,083,860 | 74,302 | 1,437 | 0 |

**PROVED — CORRECT** (`programs/check.cpp`, lines 36–86, 88–163 and 190–248). I also inspected the released implementation. The tables compress retained edges in their original triangular order. The two 11-bit chunks cover 21 possible edges on seven vertices, and the three 10-bit chunks cover 28 optional edges on nine. Mandatory retained path edges enter the base mask. Gray step \(t>0\) toggles the bit at the least significant one of \(t\). For sign \(\epsilon=\pm1\), the change in the balance is
\[
(d_i^++\epsilon)^2-(d_i^+)^2
-\big((d_j^-+\epsilon)^2-(d_j^-)^2\big)
=2\epsilon(d_i^+-d_j^-).
\]
The update uses the degrees before the toggle.

The one-pair recurrence counts each initial pair once by its larger vertex and otherwise removes a singleton. The full recurrence clears the relevant composition range for each subset, takes its smaller residual subsets first, and uses the static empty entry as the unit. The largest polynomial index is 36. The masks \(2^n-2\) and \(2^{n-1}-1\) delete the first and last vertices respectively. Both calls disable early rejection by the single-pair filter. I found no stale-table, indexing, or integer-range error in the stated domain.

## 4. Complete controls and rooted examples

**PROVED and COMPUTED — CORRECT** (lines 212–225 and `programs/check.cpp`, lines 164–189, 229–232). I independently enumerated the two-color assignments and the residual three-vertex permutations.

For \(0\to1,0\to2\), the center as the low singleton gives two ascents, and the center as the high singleton gives zero. Hence \(c(1,2)=q^2,\ c(2,1)=1\), with the values exchanged on reversal.

For \(0\to1\to2\to3\to4\) with \(0\to3\), the complete residual calculation is as follows.

| Pair | Remaining arcs | \(T_{ij}\) | Bottom exponent | Top exponent |
|---|---|---:|---:|---:|
| \(02\) | \(3\to4\) | \(3+3q\) | 3 | 1 |
| \(04\) | \(1\to2,2\to3\) | \(1+4q+q^2\) | 2 | 1 |
| \(13\) | none | \(6\) | 2 | 3 |
| \(14\) | \(0\to3,2\to3\) | \(2+2q+2q^2\) | 1 | 2 |
| \(24\) | \(0\to1,0\to3\) | \(2+2q+2q^2\) | 1 | 2 |

The bottom-minus-top sum is
\[
3(1+q)(q^3-q)+(q^2-q)(1+4q+q^2)
+6(q^2-q^3)+4(q-q^2)(1+q+q^2)=0.
\]
The connected bipartite graph has classes \(\{0,2,4\}\) and \(\{1,3\}\). The odd class low gives the ascents \(1\to2,3\to4\), and the even class low gives \(0\to1,2\to3,0\to3\). Thus \(c(2,3)=q^2\) and \(c(3,2)=q^3\), exhibiting failure beyond the endpoint filters.

For \(0\to\cdots\to6,\ 7\to6,\ 7\to8\), the odd class low gives three ascents along the first six arcs plus both arcs from 7. The even class low gives the three remaining ascents. Hence \(c(4,5)=q^5,\ c(5,4)=q^3\). I also obtained symmetry by exact ordered-class enumeration for \(0\to\cdots\to8\) with and without \(0\to2\).

**COMPUTED — CORRECT** (lines 75 and 227, `programs/root.py`, lines 8–123, and `output/root.txt`). My independent Python program `core.py` started with all surjective proper colorings of the three-vertex core. Its states recorded the ordered class sizes, the current attachment vertex's class and the exact ascent count. Each new path vertex joined an existing class other than the attachment class or took a fresh class in any gap. For the two-vertex tournament I assigned both vertices to distinct classes avoiding the path root, allowing either or both classes to be new. Removing the added vertices recovers the original state and insertion positions uniquely.

Using the release's zero-based lexicographic order on signs \((-,0,+)\) for \(01,02,12\), I obtained the following complete lists.

- At length 0 the 21 indices were \(0,2,3,4,6,7,8,10,11,12,13,14,15,16,18,19,20,22,23,24,26\).
- At each plain length \(1,2,3,5,6\) and at length 6 with a two-vertex tournament the nine indices were \(12,13,14,15,16,22,23,24,26\). I also obtained this list at plain length 4.

For the finite test I summed proper assignments directly for the plain paths and the capped graphs. I compared the latter with
\[
A_C(q)\sum_{a=0}^b \frac{q-q^a}{q-1}\,e_a X_{G_{2+b-a}}
\]
on \((1,3,4,7)\), for all 27 cores, \(q\in\{2,3\}\), and the empty, two-vertex and cyclic three-vertex tournaments. All \(27\cdot2\cdot3=162\) identities held. In all 108 nonempty cases both the elementary truncation and the omitted factor gave unequal results.

For the core \(1\to0,2\to0,2\to1\) rooted at 0, the two added path vertices give \(4\to3\to0\) and the tournament adds \(5\to3,6\to3,5\to6\). At \(q=2\) the direct value was **131,293,440** and the elementary truncation gave **1,024,437,105**. This also tests the distinction between \(C_2=1-qe_2z^2\) and the truncation of \(E\).

**PROVED — CORRECT** (`programs/root.py`, lines 18–53 and 65–94). The greatest-class recursion counts precisely the arcs entering that class from the rest. For prescribed positive class sizes the number of assignments is at most \(n!\), so base \(n!+1\) recovers all ascent coefficients without carries. Adjacent exchanges include comparisons with missing compositions through the default zero. In the finite test the descending updates multiply each linear factor once. The recursion for \(X\) uses \(QX=R\), and the subtraction through \(b\) implements \(C_b\) with the correct sign.

## What failed

**COMPUTED.** I found no counterexample or failed reported identity. The two deliberately faulty tournament factors failed in all 108 applicable cases, as reported. My first scratch run counted tournament arcs in place of vertices for the two-vertex example and stopped with an indexing error. I corrected the order and reran the full rooted calculation successfully.

The environment denied the requested lower scheduling priority for the independent C++ scan. The launched process continued and exited successfully. I made no further attempt to change its priority. The release manifest check reported all seven listed files as matching.

## What I did not check

- I did not run the release's shell wrapper or reproduce its byte-for-byte output comparison. I read both programs and checked the reported results with independent implementations.
- I used the cited Hamiltonian-path, component and local tournament results as published. I did not independently reprove their external prerequisites or repeat the authors' general eight-vertex computation.
- I did not audit the search history in line 234, enumerate arbitrary cyclic orientations on nine vertices, determine the optimal length bound, or resolve general source and sink deletion.
