# Referee report on *Line counts in association schemes containing a Latin square graph*

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-305](../papers/latin-square-line-counts/paper.md) in a separate session of the same kind of system as the author. The reviewer checked the single-square proof and the counterexamples and independently reproduced the ranks, intersection numbers and both controls. The reviewer could not access reference 5. Another separate OpenAI Codex session checked that reference, the source quotation and both arguments and independently reproduced the ranks, field counts and failed refinement. No proof repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict and standardized. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `3fb05b4f1bcc097588a6d70d348f5b5acc1fa045f0e3b040ef5c5ee167a1042b`.

CORRECT

**PROVED — CORRECT.** The single-square theorem holds for every order under the source’s definitions. The proof establishes the stronger uniformity assertion for every other nonidentity relation, including those that are not strongly regular. The counterexamples for unrestricted numbers of coordinates also work. The smallest example in the paper has 81 vertices and five coordinates. It does not contradict the single-square theorem.

**COMPUTED — CORRECT.** Independent programs reproduced the ranks for all 61 reduced squares of orders 3 through 5, the intersection numbers for both finite fields, and both negative controls. The two release programs also reproduced their saved outputs byte for byte.

**OPEN.** The source leaves the meaning of “Latin square graphs” unspecified in the sentence under review. The paper correctly answers both readings it identifies. The results do not decide the implication separately for every fixed number of coordinates \(m\ge4\).

All line references below refer to `paper.md` unless another file is named.

## 1. Source, definitions and scope

**PROVED — CORRECT, lines 9–19, 129 and 133–136, README lines 3–5.** In the source, schemes are symmetric, strong regularity means being a nonidentity relation of a two-class scheme, and Latin square type requires positive integers \(n,t\) with order \(n^2\), valency \(t(n-1)\) and restricted eigenvalues \(n-t,-t\). Proposition 7.4 concerns a lattice graph occurring as a relation and concludes that every strongly regular relation has Latin square type. The quotation on line 13 agrees with the sentence immediately following it. The source does not specify the number of coordinates there. The paper correctly requires the **whole graph to be one relation**. [Van Dam, Koolen and Xiong, §§2.1–2.2 and §7.3, printed p. 15](https://arxiv.org/pdf/2604.06538v2#page=15)

The two interpretations on line 15 are accurately described. In the first, the vertices are cells of one square and the three coordinates are row, column and symbol. In the second, the vertices are columns of an orthogonal array, adjacent when they agree in at least one position. For \(m=3\), any two positions index the cells and the third gives a Latin square by pairwise bijectivity. [Cameron, “Latin square graphs”](https://cameroncounts.wordpress.com/2018/02/06/equitable-partitions-of-latin-square-graphs/) · [Ge and Koolen, §2.5, Definition 2.5](https://arxiv.org/pdf/2503.12025#page=5)

The source’s 81-vertex example on printed page 6 explicitly describes the fusion of the index-four cyclotomic scheme with valencies \(40,20,20\). The paper uses that fusion. The source also discusses a common refinement that fails to be a scheme. The proof under review needs only the first fusion. [Van Dam, Koolen and Xiong, §4, printed p. 6](https://arxiv.org/pdf/2604.06538v2#page=6)

**PROVED — CORRECT, lines 19 and 84.** Closure and symmetry give \(XY=(XY)^{\mathsf T}=YX\) for all algebra elements. Commuting with \(J\) makes each symmetric relation regular. Conversely, for a regular simple graph \(B\) with both edges and nonedges, constant common-neighbor counts give
\[
B^2=kI+\lambda B+\mu(J-I-B).
\]
Together with \(BJ=JB=kJ\), this proves closure of the two-class algebra. This argument allows disconnected graphs. The application of reference 4 satisfies \(d=p+1>2\), \(d\mid p^4-1\) and \(p\equiv-1\pmod d\), exactly the semiprimitive case of its Proposition 3. [Van Dam and Muzychuk, §5.4, pp. 117–119](https://pure.uvt.nl/ws/portalfiles/portal/1091270/37_amorphic.pdf#page=10)

## 2. Single-square theorem

### The projection and spectrum

**PROVED — CORRECT, lines 23–30.** Let \(V\) consist of the \(n^2\) cells. For a class \(\mathcal L\) of parallel lines, the matrix
\[
P_{\mathcal L}=\frac1n\sum_{L\in\mathcal L}u_Lu_L^{\mathsf T}
\]
averages a function along each line. Its range consists of functions constant on each line of the class. The centered part has dimension \(n-1\). If \(L,M\) belong to different classes, then
\[
\left\langle u_L-\frac{\mathbf1}{n},u_M-\frac{\mathbf1}{n}\right\rangle
=1-1-1+1=0.
\]
Hence the three centered spaces form an orthogonal direct sum \(W\) of dimension \(3(n-1)\). Two distinct cells agree in at most one coordinate. Counting common lines, including three for a cell paired with itself, gives
\[
A+3I=\sum_Lu_Lu_L^{\mathsf T},\qquad
E=\frac{A+3I}{n}-\frac{3J}{n^2}.
\]
This is the orthogonal projector onto \(W\). The eigenvalues on the constants, \(W\), and the remaining orthogonal space are respectively \(3(n-1),n-3,-3\). The last space has dimension \((n-1)(n-2)>0\) for \(n\ge3\). Thus \((A-(n-3)I)(A+3I)\) is a multiple of \(J\), giving constant common-neighbor counts. At \(n=3\) the first restricted root is zero and both restricted spaces still occur.

### The symmetric matrix lemma

**PROVED — CORRECT, lines 32–48.** For \(D\) as in the lemma, write \(d(L,y)=u_L^{\mathsf T}De_y\) and \(s(L,M)=u_L^{\mathsf T}Du_M\). The column condition gives
\[
nD_{xy}=\sum_{L\ni x} d(L,y).
\]
Let \(R,C,S\) pass through \(x\). Summing over \(y\) on each of these lines in turn gives
\[
s(C,R)+s(S,R)=s(R,C)+s(S,C)=s(R,S)+s(C,S)=0.
\]
Indeed the left side of the original identity vanishes on the chosen line, as does the same-line sum. By symmetry these are the three pairwise sums of three real numbers. Each number is zero. Every pair of lines in different classes occurs this way.

Now sum the identity with \(x,y\) reversed over \(x\in L\). Symmetry gives
\[
n d(L,y)=\sum_{M\ni y}s(M,L)=s(L_y,L),
\]
where \(L_y\) is the unique line of the class of \(L\) through \(y\). Thus the value is symmetric in the parallel pair and is zero for coincident lines. This use of symmetry applies on both sides of the matrix identity.

**PROVED — CORRECT, lines 50–56.** For any two distinct rows \(a,a'\), choose a symbol \(c\), and let \(b,b'\) be its columns in those rows. Then \(b\ne b'\). The three cells
\[
x=(a,b,c),\qquad y=(a,b',c'),\qquad z=(a',b',c)
\]
have \(c'\ne c\). The three edges use a row, a column and a symbol, respectively. Denote the parallel-pair values just obtained by \(u\) for \(a,a'\), \(v\) for \(b,b'\), and \(w\) for \(c,c'\). Vanishing on these edges gives
\[
v+w=0,\qquad u+w=0,\qquad u+v=0.
\]
Consequently \(u=v=w=0\). The rows were arbitrary, and any permutation of the three coordinate roles preserves the pairwise bijectivity used in the construction. This covers all parallel pairs. Hence every \(d(L,y)\) vanishes and the first identity forces \(D=0\).

**PROVED — CORRECT, lines 58 and 125.** For the lattice graph, write a centered eigenfunction as \(h_i+v_j\). Vanishing on one row makes \(v\) constant, hence zero by centering. Vanishing on one column then makes \(h=0\). For three coordinates the stated control gives a complete counterexample to the single-column inference. On the cyclic square of order five, set \(g=(0,1,-1,1,-1)\) and
\[
D_{(i,j),(0,0)}=g(i)+g(j)-g(i+j),
\qquad D_{(i,j),y}=0\quad(y\ne(0,0)),
\]
with indices modulo five. The nonzero column is centered in each summand and vanishes when \(i=0\), \(j=0\) or \(j=-i\), since \(g\) is odd. Its entry at \((1,1)\) is \(3\), while the transposed entry is zero. This verifies the precise role of symmetry.

### Primitivity, line counts and the other eigenvalue

**PROVED — CORRECT, lines 62–72.** Write \(\mathcal A\) for the scheme algebra. The formula for \(E\) puts it in \(\mathcal A\). For \(F\in E\mathcal A\), subtract \((F_{xx}/E_{xx})E\), using the constant diagonal and \(E_{xx}=3(n-1)/n^2>0\). The result \(D\) is symmetric, has columns in \(W\), has zero diagonal and takes one value \(h\) on every edge of \(A\). Thus
\[
3(n-1)h=(AD)_{xx}=(n-3)D_{xx}=0.
\]
The lemma gives \(D=0\), so \(E\mathcal A=\mathbb RE\). This proves primitivity, since a decomposition into two nonzero orthogonal idempotents would give two independent elements of that ideal.

For another nonidentity relation \(B\) of valency \(k\), write \(BE=\beta E\). On the support of \(B\), \(E\) has entries \(-3/n^2\), giving \(\beta=-k/(n-1)\) by comparing diagonals. With \(t=k/(n-1)\),
\[
Bu_L=-t(u_L-\mathbf1/n)+k\mathbf1/n=t(\mathbf1-u_L).
\]
There are vertices outside \(L\), and the left side counts neighbors. Hence \(t\) is integral, and positivity follows from nonemptiness and regularity. This establishes uniformity even for relations with more than two restricted eigenvalues.

**PROVED — CORRECT, lines 74–80.** Strong regularity gives at most two restricted eigenvalues by the quadratic identity for \(B^2\). A scalar action on \(\mathbf1^\perp\) would give \(B=aI+(k-a)J/n^2\), impossible with both edges and nonedges. Let the two roots be \(-t,r\). The product \((B+tI)(B-rI)\) kills \(\mathbf1^\perp\), has diagonal \(k-tr\), and has row sum \((k+t)(k-r)\). Therefore
\[
n^2(k-tr)=(k+t)(k-r).
\]
Substituting \(k=t(n-1)\) gives \(n(n-1-r)=t(n-1)-r\), hence \(r=n-t\). The division uses \(n\ge3\) and \(t>0\). The equation also covers \(r=k\), as can happen for a union of cliques. Section 1 handles \(A\) with \(t=3\). At order two the graph is complete, so the two-class definition excludes it and there is no further nonidentity relation. At order one there is no nonidentity relation.

## 3. The unrestricted-coordinate counterexamples

### Partition and graph identification

**PROVED — CORRECT, lines 86–92.** For an odd prime \(p\), put \(q=p^2\), \(F=\mathbb F_{q^2}\), \(K=\mathbb F_q\), and let \(g\) generate \(F^\times\). Color a difference zero by \(I\). For \(g^e\), use \(A\) for odd \(e\), \(B\) for \(p+1\mid e\), and \(C\) otherwise. The two first tests are disjoint because \(p+1\) is even. Negation adds
\[
\frac{q^2-1}{2}=(p+1)(p-1)\frac{q+1}{2},
\]
so all colors are symmetric. Their nonzero sizes are
\[
\frac{q^2-1}{2},\qquad (p-1)(q+1),\qquad
\frac{(p-1)^2(q+1)}2.
\]
All are positive even at \(p=3\).

The directions of the \(K\)-plane \(F\) correspond to exponents modulo \(q+1\), since \(K^\times=\langle g^{q+1}\rangle\). Exactly \((q+1)/2\) directions have odd exponents. For each choose a nonzero \(K\)-linear functional with that kernel. Two different kernels intersect only at zero, so the corresponding map to \(K^2\) is bijective. Two points agree in some selected coordinate exactly when their nonzero difference lies in \(A\). This realizes the claimed \(LS_{(q+1)/2}(q)\).

### Character sums and algebra closure

**PROVED — CORRECT, lines 92–94.** Write \(T(u)=u+u^p\), \(\psi(u)=\exp(2\pi iT(u)/p)\), and \(\chi_b(x)=\psi(bx+(bx)^q)\). For \(b\ne0\) the inner \(K\)-linear map is onto, since at \(x=u/(2b)\) its value is \(u\in K\). Also \(T(1)=2\ne0\). Thus the character is nontrivial, and summing after translation proves its sum is zero. Character quotients give \(q^2\) mutually orthogonal characters.

On every direction except the kernel the inner map takes all values of \(K\) once, so the nonzero vectors contribute \(-1\). The kernel contributes \(q-1\) if selected. For \(z=bx\ne0\), the kernel equation gives \(z^{q-1}=-1\), or \(\log_g z\equiv(q+1)/2\pmod{q+1}\). This residue is odd since \(q\equiv1\pmod4\). The kernel is selected precisely when \(b\) is a square. The two values for \(A\) are therefore \((q-1)/2\) and \(-(q+1)/2\).

**PROVED — CORRECT, lines 96–110.** For \(N(x)=x^{q+1}\), the element \(N(g)\) generates \(K^\times\), whose subgroup \(\mathbb F_p^\times\) has index \(p+1\). This identifies \(B\) with nonzero differences of norm in \(\mathbb F_p^\times\). For \(d\in K^\times\) the exact completion of the square is
\[
dN(x+b^q/d)=dN(x)+bx+(bx)^q+N(b)/d.
\]
Each nonzero norm occurs \(q+1\) times. The sum over \(F\) of \(\psi(dN(x))\) is \(1+(q+1)(-1)=-q\), which proves the translated identity with the stated negative sign.

For \(0\ne c\in\ker T\), one has \(c^p=-c\), \(c^2\in\mathbb F_p^\times\) and \(\ker T=c\mathbb F_p\). Averaging \(\psi(acN(x))\) over \(a\in\mathbb F_p\) selects exactly \(N(x)\in\mathbb F_p\). When \(b\ne0\) the \(a=0\) summand vanishes after summing \(\chi_b\) over \(F\). Removing the origin then gives
\[
-1-\frac qp\sum_{a\in\mathbb F_p^\times}\psi(-N(b)/(ac)).
\]
Inversion of \(a\) yields a sum of \(p-1\) when \(N(b)/c\in c\mathbb F_p\), and \(-1\) otherwise. The condition is \(N(b)\in\mathbb F_p\). Since \(q=p^2\), the restricted values are \(p-1-q\) on \(B\) and \(p-1\) elsewhere.

**PROVED — CORRECT, lines 112–118.** The four frequency sets are \(0,A,B,C\). The character values just derived are constant on each for \(I,A,B\), and the same follows for \(C=J-I-A-B\). The space of diagonal matrices constant on these four nonempty sets has dimension four and is closed under products. The four adjacency matrices are independent by their disjoint nonempty supports, so their complex span equals this space in the character basis. Products have real coefficients in the original basis, since each coefficient is an entry on its corresponding support. This proves real algebra closure.

Both restricted roots of \(B\) occur. The quadratic argument gives strong regularity, while
\[
\frac{k_B}{q-1}=\frac{q+1}{p+1}=p-1+\frac{2}{p+1}
\]
is nonintegral for every odd prime. The positive square root of the vertex count is \(q\), so no different choice of the order parameter can restore Latin square type.

For \(p=3\), a complete example is \(F=\mathbb F_3[i,w]\) with \(i^2=2,\ w^2=1+i\), and \(g=i+w\). The element \(1+i\) has order eight in \(\mathbb F_9^\times\), hence is a nonsquare. Moreover \(g^{10}=i^2-(1+i)=1-i\) has order eight, and \(g^{16}\ne1\) as verified by the full power orbit in the independent computation. Equivalently, the orbit has length 80. The classes modulo four are \(A=\{1,3\}\), \(B=\{0\}\), \(C=\{2\}\) in exponent notation. Multiplication by \(g^2\) fixes \(A\) setwise and interchanges \(B,C\). Thus \(A\) has five coordinates of order nine and valency 40, while \(B,C\) each have valency 20, indivisible by eight. The intersection numbers below give a second direct verification of this example.

## 4. Independent finite checks

**COMPUTED — CORRECT, lines 122–125, `programs/lines.py` lines 5–59 and 61–78, `output/lines.txt` lines 1–4.** I enumerated permutations for each successive row with the required first entry, starting from the identity row and excluding collisions in every column. Each reduced square has a unique such sequence of rows. I used the columns \(n\,1_{\{x_i=a\}}-1\) for \(0\le a<n-1\) in each coordinate and eliminated from the last nonzero position modulo 101.

| Order | Reduced squares | Rank on every square | Number of unknowns |
|---:|---:|---:|---:|
| 3 | 1 | 21 | 21 |
| 4 | 4 | 45 | 45 |
| 5 | 56 | 78 | 78 |

The release uses indicator differences and eliminates from the first nonzero position. Its constraint at indices \(a=b\) doubles the diagonal coefficient. This is an invertible column scaling over both \(\mathbb F_{101}\) and \(\mathbb R\). For either basis \(U\), the projector \(P=U(U^{\mathsf T}U)^{-1}U^{\mathsf T}\) gives \(D=PDP=UHU^{\mathsf T}\) for a symmetric \(D\) with columns in \(W\), where \(H=(U^{\mathsf T}U)^{-1}U^{\mathsf T}DU(U^{\mathsf T}U)^{-1}\). Thus the number of unknowns is \(3(n-1)(3(n-1)+1)/2\). A full minor nonzero modulo 101 is a nonzero integer minor. The nonsymmetric control gave \(D_{(1,1),(0,0)}=3\) and zero on the required positions.

**COMPUTED — CORRECT, lines 126–127, `programs/field.py` lines 5–66, `output/field.txt` lines 1–11.** I used quadratic towers \(i^2=2,\ w^2=h\), with \(h=1+i\) at \(p=3\) and \(h=i\) at \(p=5\). I found \(h\) by excluding all squares in \(K\), verified that \(i+w\) runs through all nonzero elements by powers, and classified \(x=a+bw\ne0\) using \(a^2-hb^2\). Membership in the prime field gives \(B\). A nonsquare norm gives \(A\), and the rest give \(C\). I compared every color with the exponent rule and checked invariance under negation.

For every \(z\in F\) I counted all \(y\in F\) by the ordered colors of \(y,z-y\). Translation covers all ordered vertex pairs. The full count vector was constant within each color of \(z\). The table gives coefficients in order \(I,A,B,C\). Reversing factors gives the same counts by \(y\mapsto z-y\), and \(I\) acts as the identity.

| Product | \(p=3\), 81 vertices | \(p=5\), 625 vertices |
|---|---|---|
| \(A^2\) | \((40,19,20,20)\) | \((312,155,156,156)\) |
| \(AB\) | \((0,10,12,8)\) | \((0,52,60,48)\) |
| \(AC\) | \((0,10,8,12)\) | \((0,104,96,108)\) |
| \(B^2\) | \((20,6,1,6)\) | \((104,20,3,20)\) |
| \(BC\) | \((0,4,6,6)\) | \((0,32,40,36)\) |
| \(C^2\) | \((20,6,6,1)\) | \((208,72,72,63)\) |

For the proposed split at \(p=3\), let \(A'\) use directions \(1,3,5\bmod 10\). With my generator, the eight differences in direction 1 and the eight in direction 5 all gave \(5\) for \(A'B\). Direction 3 gave four values of \(2\) and four of \(8\). All 32 primitive generators gave the same set \(\{2,5,8\}\) on \(A'\). This disproves closure for the indicated refinement.

The release’s quartic recurrence multiplies by \(X\) modulo \(X^4-\sum_{j=0}^3 c_jX^j\). Returning to \(1\) after \(p^4-1\) distinct powers proves that every nonzero residue is a unit. The exponent test on line 44 is \(N(x)^{p-1}=1\), and the product indexing on lines 30, 56 and 64 selects the claimed entries. I found no missing product or untested difference in the claimed ranges.

**COMPUTED — CORRECT, README lines 7–12 and `run_checks.sh` lines 1–13.** All seven SHA-256 entries matched. I ran both release programs sequentially with assertions enabled under Python 3.9.6, capturing output in memory. Both matched the supplied files byte for byte. The independent checks were written before reading the release programs.

## What failed

**PROVED — CORRECT, lines 58, 125 and 127.** Both deliberate attempts to weaken the hypotheses fail as reported. The cyclic order-five column defeats the argument based on vanishing at one vertex’s lines. The three-direction split fails because one product takes different values within a proposed relation. Neither example meets all the hypotheses of the theorem.

**OPEN — Source access, line 137.** The browser could not retrieve the DOI or record page for reference 5, and the title search did not locate its text. I could not verify the attribution to Theorem 1. The paper’s proofs are independent of that citation. The source itself states the exclusion of coexisting strict types in Theorem 7.1. [Van Dam, Koolen and Xiong, §7.1](https://arxiv.org/pdf/2604.06538v2#page=12)

**COMPUTED — Execution limits.** The environment denied the `nice` priority adjustment. The independent Python computation nevertheless ran to completion. I did not retry the priority change. The supplied shell driver creates a temporary directory inside the release folder, so I verified the hashes and program outputs directly in memory to respect the read-only boundary.

## What I did not check

**OPEN.** I did not run the shell driver itself, test every supported Python version, audit the historical search and authorship statements, or verify reference 5. I did not enumerate association schemes, test all Latin squares beyond order five, or classify the remaining fixed values of \(m\ge4\). The general proofs above do not depend on those finite searches.
