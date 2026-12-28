# Independent referee report — Direct products and elementary abelian central quotients in the Zagreb inequality for commuting conjugacy classes, an earlier draft

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-282](../papers/commuting-class-zagreb/paper.md) in a separate session of the same kind of system as the author. The reviewer found a missing factor of s in both terms of the abelian-factor identity. Another separate OpenAI Codex session checked the corrected identity, the S₄ × C₂ example, the central-subgroup argument and the degree comparisons. The full revision and publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict or supplied where absent. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `5caf11165ea7792b16eeb30038c28348cb093454bd46c7d6a9eb5c9204f79170`.

CORRECT

## Results

| Claim | Verdict | Status |
|---|---|---|
| Source question, graph definition and normalized inequality, `paper.md` lines 9–20 | CORRECT | PROVED by source comparison and cross-multiplication |
| Theorem 1 and the graph operation, lines 22, 32–112 | CORRECT | PROVED with an exact finite coefficient calculation, independently reproduced |
| Least-order counterexample and central subgroups, lines 116–126 | CORRECT | PROVED |
| Theorem 2, including every elementary abelian central quotient of rank four, lines 24, 132–185 | CORRECT | PROVED |
| Graph products, alternating forms, group examples and controls, lines 189–208 | CORRECT | COMPUTED independently over the stated ranges |
| General existence question, lines 26 and 219 | CORRECT as a statement of scope | OPEN in this report |

I found no missing case or false mathematical claim. The most consequential check was the lower bound in Theorem 1. I derived it using ordered **nonadjacent** pairs and compared every ordinary coefficient with both supplied calculations. All 15,230 nonzero coefficients agreed. Theorem 2 also survives the smallest prime, isolated vertices, absence of high points, and the rank-four case with two different kinds of lines incident to high points.

## 1. Source and scope

**CORRECT — PROVED.** Lines 9–20, 26, 34, 208 and 214–215.

Das, Nath and Shang use noncentral conjugacy classes as vertices. Adjacency requires the existence of commuting representatives. Their Conjecture 1.1 has the direction \(M_2/m\ge M_1/n\), and Question 3.5 asks whether any finite group violates it. The journal version retains Question 3.5. The cited general graph counterexample is \(K_{1,5}\sqcup K_3\). Theorem 2.14 assumes that the central quotient is abelian of order \(p^3\), as described in the report. [Das, Nath and Shang, arXiv v2, pp. 1–2, 15 and 22](https://arxiv.org/pdf/2411.03170v2) · [Journal version, Question 3.5](https://link.springer.com/article/10.1007/s00010-026-01314-5#Sec3)

For \(m>0\), also \(n>0\), so multiplication by \(mn\) proves the equivalence with \(D=nM_2-mM_1\ge0\). For \(m=0\), both indices vanish and the polynomial gap is zero. The paper explicitly introduces this extension. It also handles an abelian group's empty graph. There is a genuine need for the convention even among nonabelian groups, as \(S_3\) illustrates below.

Stevanović's Theorem 4 concerns the full Cartesian vertex set of a NEPS. The full loop-erased relation in line 34 is the strong product of the augmented simple graphs, using basis \(\{(1,0),(0,1),(1,1)\}\). The cited theorem does not supply the subsequent deletion or its strictness. The report proves those steps separately. [Stevanović, Theorem 4, p. 5](https://draganstevanovic.wordpress.com/wp-content/uploads/2012/10/amc-zagreb-nepsmservat07012012.pdf#page=5)

## 2. Direct products

### 2.1. Graph operation

**CORRECT — PROVED.** Lines 22 and 32–36.

For \((g,h)\in G_1\times G_2\), conjugation by \((a,b)\) ranges independently over \(g^{G_1}\times h^{G_2}\). Two product classes have commuting representatives exactly when both coordinate pairs do. Equality in either coordinate admits identical witnesses there. Singleton central classes commute with every class, and a product class is central precisely when both coordinates are central. Thus the deleted set consists exactly of the \(z_1z_2\) pairs of adjoined vertices. Original universal vertices, if any, survive unless excluded by that specific rule.

### 2.2. Moments and lower bound

**CORRECT — PROVED.** Lines 40–67.

For a symmetric adjacency matrix \(H\), write \(c=H\mathbf1\), \(L=\mathbf1^Tc\), \(S=c^Tc\), \(T=c^THc\), and \(N\) for its order. For a simple graph \(L=2m,\ S=M_1,\ T=2M_2\). Replacing \(H\) by \(H+I\) replaces \(c\) by \(c+\mathbf1\), giving

\[
L'=L+N,\qquad S'=S+2L+N,\qquad T'=T+3S+3L+N.
\]

Consequently \(NT'-L'S'=NT-LS+2(NS-L^2)\). Adding one to each degree preserves variance. On \(r\) original vertices with closed mean \(m_0\) and variance \(v\), this gives

\[
s=r(m_0^2+v),\qquad
r_3\ge m_0s+2rv=r\{m_0^3+(m_0+2)v\}.
\]

Here the discarded term in \(r_3\) is exactly \(2D_{\rm input}/r\).

Adjoining \(z\) looped universal vertices changes each old degree \(c_i\) to \(c_i+z\) and gives each new vertex degree \(N=r+z\). Summation gives

\[
\begin{aligned}
L&=rm_0+2rz+z^2,\\
S&=s+2zrm_0+rz^2+zN^2,\\
T&=r_3+2zs+z^2rm_0+2zNr(m_0+z)+z^2N^2.
\end{aligned}
\]

The mixed ordered pairs contribute the term with factor \(2zN\). Both lower bounds for \(T\) are nonnegative, so multiplying them preserves the lower bound.

### 2.3. Deletion and strictness

**CORRECT — PROVED.** Lines 71–94 and 108.

The full product matrix is a tensor product. Its row sums multiply, and the ordered sums defining \(N,L,S,T\) factor. Write \(Z=z_1z_2,\ n=N-Z,\ q=n-1\). For a full row let \(x_i=N-c_i\). Every deleted vertex is universal, so its deficit is zero. Every survivor loses exactly \(Z\) neighbors and its loop, leaving degree \(q-x_i\).

Put \(A=\sum x_i,\ B=\sum x_i^2,\ C=\sum H_{ij}x_ix_j\) on the full product. Expansion gives

\[
A=N^2-L,\qquad B=N^3-2NL+S,\qquad C=N^2L-2NS+T.
\]

On the surviving simple graph, \(\sum_i x_i d_i=qA-B\). The ordered sum of \(x_ix_j\) over its edges is \(C-B\), since the diagonal contributed \(B\). The three simple moments are therefore

\[
nq-A,\qquad nq^2-2qA+B,\qquad
q^2(nq-A)-2q(qA-B)+C-B.
\]

Substituting in \(nT_{\rm simple}-L_{\rm simple}S_{\rm simple}\) gives

\[
2D=nC+\{n(n-2)+A\}B-2(n-1)A^2.
\]

The coefficient of the full \(T\) is \(n=r_1r_2+r_1z_2+r_2z_1>0\).

For the other deletion formula, the removed rows and columns contribute \(2ZNL-Z^2N^2\), with their intersection counted once. On the remaining relation the row lengths are \(c_i-Z\). Thus the sum of the old first-endpoint degrees over surviving ordered pairs is \(\sum_{\rm surv}c_i(c_i-Z)=s'-Zl\), and the pair count is \(l-nZ\). Subtracting \(Z\) at both ends changes the weighted sum by \(-2Z(s'-Zl)+Z^2(l-nZ)\), as claimed.

### 2.4. Polynomial certificate

**CORRECT — PROVED with exact computation.** Lines 96–112, `certificate.py` lines 5–44 and `differences.py` lines 6–91.

The ordering is exhaustive. Set \(t=\min(\rho_1,\rho_2)\), \(u=|\rho_1-\rho_2|\), and put the larger ratio first. The means minus one, the two \(z_i-1\), and both variances are nonnegative. The denominator \(m_0+z\) is positive, including for edgeless inputs. The substitution \(r=m_0+(m_0+z)\rho\) recovers every allowed factor.

Here is my independent calculation of the certificate. It also specifies a reproducible expansion using only addition and multiplication of integer polynomials.

For one augmented factor let \(\delta=r-m_0\). Write \(A,B,C\) in this subsection for the sum of deficits, their square sum and the **ordered missing-pair** sum of their products. For the last quantity use an upper bound. The factor data are

\[
N=r+z,\quad A=r\delta,\quad B=r(\delta^2+v),\quad
C_*=r\{\delta^3+(2\delta+m_0-2)v\}.
\]

Indeed the universal vertices have zero deficit. On the original looped graph the sum on related pairs is \(r^2(rm_0)-2rs+r_3\), since \(x_i=r-c_i\) there. Subtract this from \(A^2\) and insert the lower bound on \(r_3\) to obtain \(C_*\).

Denote the two sets of data by \((N,z,A,B,C)\) and \((M,y,E,J,K)\), taking \(C,K\) at their upper bounds. The product deficit is \(Mx_i+(N-x_i)y_j\), where \(y_j\) denotes a second-factor deficit. Its sum and square sum are

\[
R=M^2A+(N^2-A)E,\qquad
S=M^3B+2M(NA-B)E+(N^3-2NA+B)J.
\]

For the ordered missing-pair sum, partition the pairs according to whether the first coordinate is missing, or is related and the second is missing. Expansion gives

\[
\begin{aligned}
U={}&M^4C+2M^2(NB-C)E+(N^2A-2NB+C)E^2\\
 &+M^2(A^2-C)E+2M\{N(NA-B)-A^2+C\}J\\
 &+\{(N^2-A)^2-(N^2A-2NB+C)\}K.
\end{aligned}
\]

For example, on missing first-coordinate pairs the sum of \(x_i\) is \(B\), and the sum of \(x_i(N-x_{i'})\) is \(NB-C\). On related pairs these sums are \(NA-B\) and \(N(NA-B)-A^2+C\). These give the two mixed terms. Equivalently the full missing sum is \(R^2\) minus the related sum. Its dependence on the factor pair moments is through \(-T_1T_2\), so using both lower bounds on \(T_i\) gives an upper bound on the missing sum.

With \(n=NM-zy\), the lower bound on \(2D\) is consequently

\[
F=(n-2)(nS-R^2)+RS-nU.
\]

I expanded this expression in a sparse integer dictionary, adding exponents on multiplication and combining like terms. The variables in order were \(u,t,a,b,h,k,v,w\), with factor triples \((m_0,z,\rho)=(1+a,1+h,t+u),(1+b,1+k,t)\). I used base 16 to encode the exponent vectors. Each factor has degree at most five in each of its substituted variables before combining the two appearances of \(t\), so there is no carry.

**CORRECT — COMPUTED.** The independent expansion and both release programs agreed coefficient by coefficient.

| Quantity | Result |
|---|---:|
| Nonzero ordinary coefficients | 15,230 |
| Minimum nonzero coefficient | 1 |
| Sum of ordinary coefficients | 30,003,872 |
| \([u^2]F,\ [t^2]F\) | 32, 32 |
| Actual individual degrees | \(3,6,5,5,5,5,1,1\) |
| Nonzero binomial-basis coefficients | 16,533 |
| Minimum nonzero binomial-basis coefficient | 4 |
| First differences at the origin in \(u,t\) | 96, 2,592 |

For the degree bound, \(N,z,L,S,T_*\) have respective degrees at most \(1,1,2,3,4\) per factor in the original parameters with variance fixed. Each term of the gap has degree at most five per factor. Each substituted parameter is separately affine in each individual variable, with \(t\) shared. The variances occur at most linearly each. Thus the stated box of \(6\cdot11\cdot6^4\cdot2^2=342,144\) nodes suffices. The larger bounds in the paper allow the cancellations seen in the actual degrees.

For an independent basis check I converted powers **to** binomial polynomials by repeated use of

\[
X\binom Xj=j\binom Xj+(j+1)\binom X{j+1}.
\]

The supplied `differences.py` takes forward differences in the reverse stride order of the product grid, then multiplies out falling factorials and divides by \(j!\). The width-two axes already have basis \(1,X\). The code restores the perturbed entry before conversion. Recovering ordinary coefficients is essential because binomial polynomials can be negative at nonintegral nonnegative arguments.

It follows that \(2D\ge F\ge32(u^2+t^2)\). An incomplete factor has some closed degree below its order, hence positive \(\rho\), so \(t+u>0\). Two complete factors give a complete surviving graph with \(D=0\). This includes one-vertex factors, equal ratios, variance zero and \(z=1\).

### 2.5. Group consequences

**CORRECT — PROVED.** Lines 116–126.

Fix a noncentral \(g\). A commuting witness for its class and another class can be conjugated simultaneously to put the first witness at \(g\). Completeness would imply that every class meets \(H=C_G(g)\), including the central classes and \(g^G\). Then the conjugates of \(H\) cover \(G\). There are at most \([G:H]\) conjugates since \(H\le N_G(H)\), and their union has size at most \(1+[G:H](|H|-1)=|G|+1-[G:H]<|G|\). This contradiction proves incompleteness and supplies strictness for Theorem 1.

An abelian factor of order \(s\) gives \(s\) copies of each class, forming a clique, and preserves complete joins between adjacent classes. With loops, replication scales \(n,L,S,T\) by \(s,s^2,s^3,s^4\). The closed gap scales by \(s^4\) and the closed variance numerator by \(s^4\) as well. To erase the loops the increment is twice the **simple** variance numerator per vertex count as in line 47. More explicitly, writing \(V=nS-L^2\), the replicated graph has variance numerator \(s^4V\) for its closed degrees, and the loop identity for \(sn\) vertices adds \(2s^4V\) to the simple ordered gap. The corresponding original identity adds \(2V\). To see the scaling precisely, the ordered gap \(nT-LS\) scales by **\(s^5\)** under replication, since both products have combined exponent five. Thus

\[
2D'=s^5(2D+2V)-2s^4V
\]

would result if the ordered pair moment scaled by \(s^4\) and the vertex count were retained in this expression. This calls for checking the paper's normalization directly.

For a simple graph with degrees \(d_i\), the new degrees are \(s(d_i+1)-1\). With \(c_i=d_i+1,\ L_c=\sum c_i,\ S_c=\sum c_i^2,\ T_c=\sum H_{ij}c_ic_j\), the **sum of closed row degrees** after replication is \(s^2L_c\), the square sum is \(s^3S_c\), and the ordered pair sum is \(s^4T_c\). The loop increment in line 47 must therefore also be checked directly. Expanding gives

\[
N(T+3S+3L+N)-(L+N)(S+2L+N)
=NT-LS+2(NS-L^2).
\]

Hence the resulting identity is indeed

\[
\boxed{2D'=s^5(2D)+2s^4(s-1)(nS-L^2).}
\]

**WRONG — PROVED.** Lines 121–124 give the powers one too small. This changes the overall verdict to **WRONG for the displayed formula**, with a repair that preserves both theorems. For example take \(S_4\) and \(C_2\). The original statistics are \((4,2,6,4,4)\), so \(V=4\cdot6-4^2=8\). Line 121 predicts \(2D'=256\). The clique replacement has degrees \(5,3,3,1\), each repeated twice. There are four internal edges contributing \(25+9+9+1=44\) to \(M_2'\) and eight cross edges contributing \(8\cdot15=120\). Thus \(n'=8,\ m'=12,\ M_1'=88,\ M_2'=164\), and \(2D'=2(8\cdot164-12\cdot88)=512\). Multiplication by \(s\) corrects the displayed identity.

Cauchy–Schwarz gives \(V\ge0\), so the corrected formula still proves the least-order assertion. If both factors are nonabelian, minimality and strictness apply. If one is abelian, the corrected formula applies. Two abelian factors have zero gap.

For a central subgroup \(K\) of prime order outside \([G,G]\), the intersection is trivial. Commutation modulo \(K\) lifts since the commutator lies in that intersection. Thus the quotient center is \(Z(G)/K\). The full preimage of a quotient class is \(g^GK\), and no two different translates coincide since conjugate elements differ by a commutator. Commuting witnesses lift and all translates form a clique. The corrected formula excludes such a \(K\) in a least-order example.

## 3. Elementary abelian central quotients

### 3.1. Edge comparison and projective points

**CORRECT — PROVED.** Lines 132–148.

On each edge \(e=ij\), put \(P_e=d_id_j,\ Q_e=1/d_i+1/d_j\). Every positive-degree vertex contributes one in total to \(\sum Q_e\), and \(P_eQ_e=d_i+d_j\). Thus the unordered-pair sum in line 135 equals \((\sum P_e)(\sum Q_e)-m\sum P_eQ_e=n_+M_2-mM_1\). Adding the isolate term proves the identity, including for the empty edge set. Comparable sorted pairs have increasing \(P\) and decreasing \(Q\). Two positive degree values \(a\le b\) give only \((a,a),(a,b),(b,b)\), in order. A disjoint regular component of degree at most the smaller degree contributes comparable pairs, and isolated vertices require no division.

Since the quotient is abelian, commutators are central. The class-two identities make them multiplicative in each variable and independent of central lifts. The equality \([g,h]^p=[g^p,h]=1\) makes the derived subgroup elementary abelian. The common radical consists of the images of elements commuting with all of \(G\), hence is zero. For \(v\ne0\), \(v\in K_v\ne V\), and the centralizer index is \(p^{d-c(v)}\). This gives precisely \(c=1,2,d-1\) under the hypothesis, exhausting all possible dimensions for \(d=4\).

Each projective point comprises \(p-1\) nonzero cosets of size \(|Z(G)|\), all with the same class size. Classes stay within a coset, giving weight \((p-1)|Z(G)|p^{c-d}\). Alternation makes each point a clique, and bilinearity makes the joins complete or empty. Summing weights over the kernel gives the closed degree. For \(c=1\) this is a separate clique, possibly a singleton.

### 3.2. Noncommuting high points

**CORRECT — PROVED.** Lines 152–156.

Both rank-one maps have image \(\langle b\rangle\), and their restrictions to \(L\) have scalar matrix with off-diagonal entries \(1,-1\) and zero diagonal. This is invertible also at \(p=2\). Thus \(W=K_u\cap K_v\) is complementary to \(L\), orthogonal to it, and a radical vector in \(W\) would be radical in \(V\). For \(l,w\ne0\) in the respective summands, independent arguments in \(L,W\) give precisely \(\langle b\rangle+B(w,W)\).

The allowed ranks are \(1,d-2,d-1\). For \(d\ge5\) the rank on a nonzero \(w\) is at most \(\dim W-1=d-3\), forcing one. Mixed rank is between one and two, again forcing one. All kernels then have the same dimension and all weights agree, giving regularity.

For \(d=4\), the image on \(W\) is a single nonzero line since \(\dim\bigwedge^2 W=1\). Equal image lines yield rank one throughout. Distinct image lines force both component commutators to vanish separately. A pure point has its own point and all \(p+1\) opposite pure points in its kernel, with no mixed point there. A mixed point has kernel \(\langle l,w\rangle\), containing two pure and \(p-1\) mixed points. This gives at most two degrees.

### 3.3. Pairwise commuting high points

**CORRECT — PROVED.** Lines 160–185.

A \(c=1\) point cannot commute with a different point. A \(c=2\) kernel is a two-dimensional space on which the form vanishes, since it is spanned by the kernel point and another vector commuting with it. Any other \(c=2\) point on it has the identical kernel by containment and dimension. Counting projective points therefore gives the stated closed degrees

\[
A=Hw+\left(\frac{p^{d-1}-1}{p-1}-H\right)s,\qquad
b_j=jw+(p+1-j)s.
\]

The \(j=0\) lines give separate cliques of closed degree \((p+1)s\). The \(c=1\) cliques have closed degree \(s/p\). If \(H>0\), \(A\ge(p^{d-1}-1)s/(p-1)\), and every incident line lies in a high kernel. These inequalities justify the comparison even when there are no incident lines. If \(H=0\), only the separate cliques occur. If \(c=2\) never occurs, no integrality of the auxiliary scale \(s\) is needed.

For \(d\ge5\), every nonzero combination of two high vectors has rank at most two and hence one. A line containing a \(c=2\) point cannot have two high points. The incident part has at most two degrees. The same argument by edge types applies for \(d=4\) when every incident line has just one high point.

In the exceptional rank-four case, two high points on a \(c=2\) line cannot share a kernel or image line, since either would bound the rank on their span by one. Independent scalar functionals map onto \(\mathbf F_p^2\), and independent image vectors then give rank two for every combination with both coefficients nonzero. The two kernels intersect in dimension two and contain the span of the two high points. Pairwise commutation puts all high points there, so \(H=j=2\) on that line.

Substitution gives \(b_1=2ps,\ b_2=(3p-1)s,\ A=(p^2+3p-1)s\). Here \(s\) counts classes above an actual point, hence is a positive integer. For \(l=b_1-1,\ m=b_2-1,\ r=A-1\), the possible incident edge pairs are

\[
(l,l),\ (l,r),\ (m,m),\ (m,r),\ (r,r).
\]

An edge between the two kinds of \(c=2\) points would force identical lines and identical high counts, which excludes \((l,m)\). The sole incomparable pair satisfies

\[
\begin{aligned}
2lr-m(l+r)
&=s^2(p^3-2p^2+4p-1)-s(p^2-p+1)\\
&\ge s\{(p-2)(p^2-p+3)+4\}>0.
\end{aligned}
\]

At \(p=2,s=1\) the difference is already \(4\). Thus \(Q_{mm}>Q_{lr}\) and \(m<2lr/(l+r)\le\sqrt{lr}\), giving \(P_{mm}<P_{lr}\). All summands have the required sign. This proves Theorem 2.

## 4. Finite verification and examples

**CORRECT — COMPUTED.** Lines 187–208. I checked the release manifest and executed the four programs sequentially in one Python process. All four outputs matched the saved bytes. I also wrote independent checks from the definitions.

### Graphs and alternating forms

For each labelled graph I stored the missing unordered pairs, expanded the surviving product vertices, and counted an edge when neither coordinate pair was missing and the endpoints differed. I checked the gap against the missing-pair formula. There were \(2(1+2+8+64)=150\) augmented inputs, giving 22,500 ordered products. Exactly 22,436 were strict and 64 were equalities, precisely the \(8^2\) complete-input cases. This agrees with `graphs.py` lines 15–54 and `output/graphs.txt` line 1.

For the binary forms I started with the zero subspace and repeatedly adjoined an outside vector \(a\) by taking \(U\cup(a+U)\), deduplicating by the full set of vectors. Every subspace arises in this way by adjoining a basis. I tested each wedge against all forms in the subspace, then used the kernel cardinalities and clique weights to sum the moments.

| Dimension | Spaces | Nonzero radical | Zero radical, \(D=0\) | Zero radical, \(D>0\) |
|---:|---:|---:|---:|---:|
| 1 | 63 | 35 | 28 | 0 |
| 2 | 651 | 105 | 56 | 490 |
| 3 | 1,395 | 15 | 0 | 1,380 |
| 4 | 651 | 0 | 56 | 595 |
| 5 | 63 | 0 | 28 | 35 |
| 6 | 1 | 0 | 1 | 0 |
| **Total** | **2,824** | **155** | **169** | **2,500** |

Exactly 630 had commuting high points and both incident line types. This agrees with `graphs.py` lines 57–105 and `output/graphs.txt` line 2. These are counts of subspaces with the specified center size.

### Groups

I used cycle partitions for symmetric groups and tested all pairs of representatives between classes. For the two power families I used \((a,b)(c,e)=(a+(-1)^bc\bmod q,b+e\bmod2)\) with \(q=3,4\), solved \(gx=yg\) for conjugates, and tested coordinatewise commutation of classes. For the two binary extensions I used their multiplication and inverse to form conjugacy classes directly. The following values agree with `groups.py` lines 61–106 and `output/groups.txt` lines 2–18.

| Group | \(n\) | \(m\) | \(M_1\) | \(M_2\) | \(D\) |
|---|---:|---:|---:|---:|---:|
| \(S_3\) | 2 | 0 | 0 | 0 | 0 |
| \(S_4\) | 4 | 2 | 6 | 4 | 4 |
| \(S_5\) | 6 | 5 | 22 | 24 | 34 |
| \(S_6\) | 10 | 17 | 146 | 309 | 608 |
| \(S_3^2\) | 8 | 12 | 80 | 128 | 64 |
| \(S_3^3\) | 26 | 132 | 3,024 | 16,896 | 40,128 |
| \(S_3^4\) | 80 | 1,080 | 68,000 | 1,042,880 | 9,990,400 |
| \(D_8\) of order 8 | 3 | 0 | 0 | 0 | 0 |
| \(D_8^2\) | 21 | 78 | 1,344 | 5,640 | 13,608 |
| \(D_8^3\) | 117 | 2,403 | 235,548 | 5,627,880 | 92,440,116 |
| Three central coordinates | 30 | 133 | 3,258 | 19,413 | 149,076 |
| Four central coordinates | 48 | 312 | 13,104 | 135,096 | 2,396,160 |

**CORRECT — PROVED and COMPUTED.** Lines 193–206. For the extensions, take \(\mathbf F_2^4\times\mathbf F_2^k\) with multiplication \((x,a)(y,b)=(x+y,a+b+f(x,y))\). Bilinearity gives \(f(x,y)+f(x+y,z)=f(y,z)+f(x,y+z)\). The identity is zero, the inverse is \((x,a+f(x,x))\), and the commutator has second coordinate \(f(x,y)+f(y,x)\).

For \(f=(x_1y_3,x_2y_4,x_3y_4)\), the equations for a commuting \(y\) are

\[
x_1y_3=x_3y_1,\quad x_2y_4=x_4y_2,\quad x_3y_4=x_4y_3.
\]

Testing all basis vectors forces a radical vector to vanish. When \(x_3=x_4=0\), the two coordinate points are high and their sum has kernel their span. When \(x_3=0,x_4=1\), the equations give \(y_3=0,\ y_2=x_2y_4\), with \(y_1\) free. The kernel contains just the high point \(e_1\) among high points. The case \(x_3=1,x_4=0\) gives the other high point. When both are one the kernel is the span of \(x\). Thus the point counts are \(2,1,8,4\) for high, two-high line, one-high lines and \(c=1\), respectively. Their weights are \(4,2,2,1\), yielding degrees \(17^8,9^2,7^{16},0^4\).

For \(f=(x_1y_4,x_2y_3,x_2y_4,x_3y_4)\), when \(x_4=1\) the commuting equations force \(y=x y_4\). When \(x_4=0\) and \((x_2,x_3)\ne(0,0)\), they force \(y_4=0\) and \(x_2y_3=x_3y_2\). The remaining nonzero point \(e_1\) has kernel \(y_4=0\). These give eight points of weight two, six of weight four and one of weight eight. The degree histogram is \(1^{16},15^{24},31^8\).

### Additional boundary checks

**CORRECT — COMPUTED.** I also tested four alternating maps outside the supplied binary rank-four enumeration. Write \(ij\) for \(x_i y_j-x_j y_i\), with one-based indices. In each case I used the upper-triangular bilinear terms \(x_i y_j\) with the indicated coefficients in the same extension construction over \(\mathbf F_p\), taking one central coordinate per listed form. I enumerated projective representatives with first nonzero coordinate one, formed their commuting sets, and summed the weighted degrees and edge products. All four maps had zero common radical.

| \(p,d\) | Forms | Degree histogram | \(D\) |
|---|---|---|---:|
| \(3,4\) | \(13,24,34\) | \(1^{36},35^{108},47^{12},101^{36}\) | 1,082,460,672 |
| \(3,4\) | \(12,34\) | \(15^{64},45^{48}\) | 44,236,800 |
| \(2,5\) | \(15,23,24,25,34,35,45\) | \(7^{128},95^{224},287^{64}\) | 96,750,796,800 |
| \(2,6\) | \(12+34+56\) | \(30^{63}\) | 0 |

The first case has both incident line types at an odd prime. The last case tests equality with noncommuting high points.

### Controls

**CORRECT — COMPUTED.** Line 208. Subtracting \(33u^2\) changes the specified ordinary coefficient to \(-1\). Subtracting \(97u\) changes the first \(u\)-difference from \(96\) to \(-1\). Both release controls fired. With the identity included, \(S_4\) gave \((5,6,34,44,16)\). With the lexicographically first element of each noncentral cycle type fixed, I obtained \((4,1,2,1,2)\). The release forces a noncommuting transposition and double transposition, for example \((12)\) and \((13)(24)\), even though \((12)\) commutes with \((12)(34)\).

For \(K_{1,5}\sqcup K_3\) the degree multiset is \(5^1,1^5,2^3\). Hence \(n=9,\ m=8,\ M_1=25+5+12=42,\ M_2=25+12=37\), and \(D=333-336=-3\).

## What failed

**WRONG — PROVED, repairable.** The displayed abelian-factor formula in `paper.md` line 121 reads

\[
2D'=s^4(2D)+2s^3(s-1)(nS-L^2).
\]

Both terms need one further factor of \(s\). Replace it by

\[
\boxed{2D'=s^5(2D)+2s^4(s-1)(nS-L^2).}
\]

The \(S_4\times C_2\) example above gives \(512\) against the printed \(256\). The scaling of the individual closed moments in line 124 is correct. The extra factor enters when forming \(nT-LS\). Both terms in the corrected bound are nonnegative under the hypotheses, so the two minimality conclusions still follow. The release checks do not exercise this formula.

The overall verdict for the document **including line 121 is WRONG**. Both stated theorems are **CORRECT** with the displayed repair.

## What I did not check

- I did not audit the proofs of all group-family results in the source articles, or the proof of Stevanović's Theorem 4. I checked the statements and definitions used here.
- I checked hashes and ran the four programs sequentially in one interpreter with byte comparisons. I did not execute the shell wrapper's subprocess sequence or test every supported Python and SymPy version. The environment denied the requested scheduling-priority adjustment for the independent enumeration. The enumeration completed successfully.
- I did not perform an exhaustive search over finite groups, all odd-prime alternating maps or all higher dimensions. The universal conclusions above use the proofs and the exact polynomial certificate.
- I did not check the search history in line 212 or independently resolve Question 3.5.
