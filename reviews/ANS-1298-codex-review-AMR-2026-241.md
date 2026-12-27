# Independent referee report on AMR-2026-241, before the attribution and scope changes

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-241](../papers/toric-matchings-width-five/paper.md) in a separate session of the same kind of system as the author. The reviewer verified the width theorem and finite computations. The corrected scope, earlier attributions and added deduction of the corollary were not reviewed again. The reviewer’s own verification programs are not included. A title is added above the original verdict. Operator names use mathop with roman letters. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `fa1be816e1f636253bacabf331fd2c416197e63bd65359d31ab20716d23741b0`.

CORRECT

**PROVED — CORRECT.** The theorem in `paper.md:15` holds with the stated support-based width and distance, for arbitrarily many vertices. The reduction covers disconnected graphs, repeated edges, short periods and both sheet identifications. The all-size proof uses the finite determinant identities in §4. I verified those identities independently by exact integer evaluation on interpolation sets.

**COMPUTED — CORRECT.** The corollary in `paper.md:187` holds through 27 black vertices. I recovered all 69 labeled cases of width above five, 101 nonzero elementary terms and 1,257,510 ordered colorings. The two comparison groups, all five examples, the invalid-period control and the three- and six-column tests also agree. All three supplied programs reproduced their saved outputs byte for byte.

**OPEN.** The six-column calculation stops at height 16. The report gives no all-height result for that direction, no unrestricted three-color proof and no extension to more colors.

## 1. Source and scope

**PROVED — CORRECT, `paper.md:9–26, 230–231`.** I read the relevant parts of the locally available v1 text of [*Toric dimers and Schur positivity*](https://arxiv.org/pdf/2612.21013v1), especially pp. 1–5 and Proposition 4.1 on pp. 20–21. The source takes the first occupied point of the whole slice in the chosen primitive direction. It counts ordered decompositions, treats copies of the same edge as indistinguishable and requires every individual matching height to belong to the line. The paper uses all three conventions correctly. Theorem 1.2, Conjecture 1.3 and Proposition 4.1 have the stated roles. The four-color annular attribution agrees with the discussion on p. 5.

The contractible circle, digon and square identities agree with the proof of Proposition 3.5 and Figure 7 of [*Cylindrical dimers and monomial immanants*, §3.3](https://arxiv.org/html/2611.29860v2#S3.SS3). The transfer of these identities to the torus needs the centered-chain argument below.

The title and theorem state a sufficient width bound. The theorem also covers arbitrary width at distance at most one. The separate finite corollary has a vertex bound and unrestricted direction. I found no stronger assertion in the opening statement.

## 2. Positive reduction

**PROVED — CORRECT, `paper.md:17–34`.** For any decomposition,
\[
\sum_{i=1}^3 h(M_i)=[\mathbf m-3M_0]=3\mu.
\]
Thus \(f(\mu)=c\) is necessary. Once it holds, the individual tests are exactly \(f([M_i-\mathbf m/3])=0\). An integral functional \(\lambda\) with \(\lambda(v)=1\) exists by primitivity. On the slice, \(n(M)=\lambda(h(M)-h_*)\), so the degree is fixed. Permuting colors gives symmetry. Extracting the edge monomial from the three factors counts every ordered tuple once.

In degree \(d\), an elementary monomial with first two powers \(i,j\) has third power \((d-i-2j)/3\). The original polynomial belongs to \(\mathbb Z[e_1,e_2,e_3]\), so every occurring power is integral and nonnegative. Specialization at \(e_3=1\) is injective on this homogeneous part. A common integral shift disappears there, and inversion exchanges \(e_1,e_2\). Even when \(\mu\) is fractional, compare two origins by subtracting the respective exponents of one color. Equality of all pairwise differences gives a common integral shift between the two integer exponent triples. No fractional power is needed.

Replacing edge \(e\) by \(m_e\) separate strands gives \(\prod_e m_e!\) colorings per original tuple. The projection preserves height because the strands are parallel copies. Dividing by this positive factor preserves signs, and the original integral elementary expansion gives integrality.

**PROVED — CORRECT, `paper.md:36–38`.** With external colors fixed, a digon has two completions for equal leg colors and zero for unequal ones. For a square each color appears four times at the vertices, with an internal edge using two occurrences. The boundary multiplicities are even. For \(aaaa\) the other two colors alternate in either order. For \(aabb\) the edges at transitions between \(a,b\) have the third color and the other edges are forced. For \(abab\) every edge would have the third color, which is impossible. The two adjacent pairings therefore give respective totals \(2,1,0\). A free contractible circle has three choices. These rules also apply when external portions connect legs of the same disk.

For a color, use its directed chain minus one third of the total directed chain, including the strands of any free circles. This chain has zero boundary. Corresponding old and new chains agree outside the disk, so their difference is null-homologous. The same argument works for any fixed coloring of the outside. Each matching on the reduced cubic graph extends to a coloring because its complement consists of even cycles, including possible digons. Assign colors to free circles as well. The chosen smoothing then lifts by the boundary counts. Consequently each reduced centered matching height occurs among the earlier centered heights. At the initial stage each matching projects to a support matching. Both transverse radii about the mean can only decrease, which proves the width and distance comparisons even when the original reference disappears.

**PROVED — CORRECT, `paper.md:40–50`.** For one connected component with vertices, removing the interior of its regular neighborhood gives \(\sum_S\chi(S)=E-V\) on the torus. Thus
\[
\sum_S(6\chi(S)-d(S))=6(E-V)-2E=0
\]
by \(2E=3V\). Each nondisk has nonpositive Euler characteristic and positive boundary length. A facial walk cannot reverse immediately at a trivalent vertex. Bipartiteness forces even length. A repeated vertex on a length-four walk would divide it into two length-two excursions whose four ends must be distinct to avoid a reversal, contradicting degree three. A length-two walk uses distinct edges. Hence a positive contribution gives an embedded small disk suitable for a move. A component inside such a disk has a nondisk exterior when considered alone on the torus, forcing a further small disk. Taking an innermost one and removing contractible circles handles nesting. Every vertex move decreases the number of vertices.

With no small disk, all contributions must vanish, so every complementary region of a component with vertices is a hexagonal disk. Another component there would reduce, and an essential circle cannot lie in such a disk. Regular hexagon gluing gives a flat metric because each vertex has three angle incidences of \(2\pi/3\). Compactness gives completeness. The simply connected complete flat cover develops isometrically to the plane, where successive adjacent hexagons are forced. An orientation-preserving Euclidean isometry with nontrivial rotational part has a fixed point, so the deck group consists of translations. The lifted vertex colors descend, requiring translations preserving the bipartition. This argument allows repeated face incidences in the quotient.

In the circle-only case disjoint essential simple curves have a common primitive class up to orientation. Along the line the independent color choices give factors \(\sum x_i=e_1\) or \(\sum x_i^{-1}=e_2\) at \(e_3=1\). Transversely, a centered class lying in both directions must vanish. If the signed total is \(3k\), retain exactly the assignments with each signed color count \(k\). Their specialized enumerator is their constant count. A signed total indivisible by three gives zero. The empty collection gives one.

## 3. Lattice directions and cut states

**PROVED — CORRECT, `paper.md:54–70`.** Subtracting the type-zero displacement from the two others gives a translation basis. With the type-zero matching contracted, the sum of the lifted permutation displacements is \((n_A,n_B)\), an element of the period lattice \(L\). The three pure matchings attain the corners of the count triangle, and using every edge once fixes the mean at \((N/3,N/3)\).

A nonzero count difference sums to zero in three coordinates. After sign and permutation it has one negative entry and two nonnegative entries in increasing order, giving \((-a-b,a,b)\). The change of reference and permutation act unimodularly on differences. A primitive \((a,b)\) extends to an \(L\)-basis of determinant \(\pm N\), proving primitivity of \(f(i,j)=(bi-aj)/N\) on \(L\). The values at the vertices are \(0,b,-a\). At the mean they give \((b-a)/3\), so the two radii are \((2a+b)/3\) and \((a+2b)/3\). The first is the smaller. Integrality of the transverse mean requires \(b-a=3k\) with \(k\ge0\). Hence
\[
W'=2a+3k,\qquad \delta'=a+k.
\]
For \(\delta'=1\) the possibilities are \((1,1),(0,3)\). For \(\delta'=2\) they are \((2,2),(1,4),(0,6)\), the last of width six. Larger distance implies width at least six. Distance zero forces the excluded zero direction.

The index-two example at line 68 works. The two sites have distinct residue classes modulo \(L\), and both \(A,B\) send each site to the opposite one. Giving one color both identities and each other color one \(A\) and one \(B\) in opposite orders gives heights \((0,0),(1,1),(1,1)\). The mean need not belong to \(L\).

**PROVED — CORRECT, `paper.md:74–84, 88, 125–136`.** The new step in counts of old \(0,A\) is \((-a-b,a)=(-gq,g)\). The map \((i,j)\mapsto(i+qj,j)\) is unimodular. The primitive vertical period is \((0,g)\), so the horizontal projection has generator \(H=N/g\). Its lift gives the stated twist. A color carries conserved flow through time cuts. Summing over \(H\) cuts counts each short arc once and each long arc \(q\) times, with multiplicities even if it crosses several translated copies of a cut. The target flow is \(g(q+1)/3\). For \(g=2\) a closed or exchanged walk has displacement \((2H,j)\), so \(j\equiv2\epsilon=0\bmod 2\). Its exponent is \(j/2\).

At each site, the two incoming colors must be distinct. The identity takes the third color and the other two leave in either order. The incoming pair's order can be forgotten because the outgoing choices depend only on its set. In a closed walk each incoming edge color is recovered from its earlier issuance, using the periodic extension and the specified exchange. This works also for \(H=1\) and \(H<q\). A labeled cut counts every coloring once without dividing by the period.

On one sheet the counts of the passing word are obtained by subtracting two distinct colors from the common target. For \(q=5\) this gives \(3\cdot4!/2!=36\) words. Appending a deficit color and dropping the oldest letter keeps a legal word exactly when the other outgoing color differs from that dropped letter. For \(q=2\) the three states give the off-diagonal transition matrix with destination weights.

On two sheets, the passing multiset must equal the multiset of missing colors. In a direct state either outgoing long choice is legal at each site, and the new missing pair is the long pair. The new passing pair is reversed. In a crossed state with distinct missing colors, a passing color sent short would collide with that same color at the next site. Both long choices are therefore forced. This gives precisely the two rows at lines 129–130, with \(9+6=15\) states. Exchange has three fixed states and six transposed pairs, hence dimensions nine and six.

## 4. Determinants and all-period positivity

**COMPUTED — CORRECT, `paper.md:90–119, 136–141`, `programs/certificate.py`.** I independently constructed the full cuts by taking the short incoming color and all live long colors on each sheet. I imposed the per-color flux, enumerated both outputs at every site and merged states only after checking that every representative had the same weighted successor multiset. I obtained the following exact checks in `dettest.py`.

| \(q\) | Sheets | Full states | Merged states | Arcs | Determinant dimension | Sorted integer evaluations |
|---:|---:|---:|---:|---:|---:|---:|
| 2 | 1 | 6 | 3 | 6 | 3 | 7 |
| 5 | 1 | 72 | 36 | 54 | 36 | 1,708 |
| 2 | 2 | 60 | 15 | 42 | 9, plus | 53 |
| 2 | 2 | 60 | 15 | 42 | 6, minus | 23 |

For each sign I used one representative per exchange orbit, omitting fixed states for the minus sign. A transition to the other representative acquires the sign. I evaluated \(I-T\) by fraction-free integer elimination with row pivoting, comparing directly with the printed expressions at \(t=1\). For two sheets the evaluation variables were \(y_i\) and I substituted \(x_i=y_i^2\).

**PROVED — CORRECT, completeness of these determinant checks.** For dimension \(d\) the ordinary determinant has total degree at most \(d\) in its edge-weight variables on one sheet. On two sheets the bound is \(2d\) in the \(y_i\). Both sides are symmetric under color permutations, which commute with sheet exchange. The printed expressions satisfy the same bounds. I tested all \(x\ge y\ge z\ge0\) integral with \(x+y+z\le d\) for one sheet. On two sheets I used the same grid of bound \(d\) in the **unsquared** variables, which suffices as follows.

For a closed or exchanged walk, each color occurs twice on each cut. The time displacement per color over \(h\) steps is \(2h\), so its number of long steps is even by the period calculation above, including an exchanged end. Consequently both projected traces and, by the determinant recurrence, both determinants are polynomials in \(y_i^2\) of degree at most \(d\) in these squares. Thus the grid for them has coordinate nodes \(0^2,1^2,\ldots,d^2\).

Symmetry supplies all permutations of the tested points. For distinct nodes \(z_0,\ldots,z_d\), the polynomials
\[
\prod_{i=1}^3\prod_{j<\alpha_i}(X_i-z_j),\qquad |\alpha|\le d,
\]
are a triangular basis on the simplex of node indices \(|\beta|\le d\). At \((z_{\beta_1},z_{\beta_2},z_{\beta_3})\) a term vanishes unless \(\alpha\le\beta\) coordinatewise, and the diagonal is nonzero. This proves exact identity from the evaluations. Homogeneity restores \(t\) by substituting \(tx_i\) on one sheet and \(ty_i^2\) for the squared variables on two sheets. The checks therefore cover every coefficient used by the proof.

I also recovered the 23 residual entries with sum 653 from the supplied walk calculation. The single-sheet \(q=2\) determinant is \(1-e_2t^2-2e_3t^3\). For \(q=5\) the residual \(pr-D\) matches all seven rows at lines 105–111. The two-sheet determinants agree with lines 139–140, including the signs of \(v^3/4\) and \(u\) in the minus determinant.

**PROVED — CORRECT, `paper.md:78–84, 113–121`.** Formal differentiation gives
\[
-tD'/D=\sum_{h\ge1}t^h\mathop{\mathrm{tr}}\nolimits(T^h).
\]
Equating coefficients after multiplication by \(D\) gives the stated recurrence. A determinant of dimension \(d\) ends by degree \(d\). Lexicographic conversion is valid since the leading monomial of \(e_1^{i-j}e_2^{j-k}e_3^k\) is \(x_1^ix_2^jx_3^k\) with coefficient one. Subtraction preserves symmetry and strictly decreases the leading monomial within a finite degree range.

For \(q=5\), \(1-p,1-r,C\) have nonnegative coefficients and zero constant term. Thus \(1/p,1/r\) are coefficientwise nonnegative and \(C/(pr)\) has zero constant term. Expanding the three negative logarithms of \(p,r,1-C/(pr)\) proves positivity for all periods. For \(q=2\) the same argument applies to \(1-D\). Multiplication by the period extracts the ordinary trace.

**PROVED — CORRECT, `paper.md:136–156`.** The projections \((I\pm J)/2\) give the stated half-traces. The twisted trace is the plus trace plus \((-1)^\epsilon\) times the minus trace. Substituting \(A=1-u,\ z=v/A\) in line 146 gives the displayed \(D_+\), since the cubic term becomes \((1-u)v^3/(4A)=v^3/4\).

For \(K=1-2z+z^3/4\), the series \(1/K\) starts with \(1,2,4\) and \(-zK'/K\) has coefficients \(2,4,29/4\) in degrees one through three. Beyond these initial ranges the recurrence gives
\[
b_n=2b_{n-1}-b_{n-3}/4\ \ge\ 7b_{n-1}/4
\]
for a positive increasing preceding triple. Thus \(-\log K\) has coefficients at least \(2/n\) in each positive degree. The remaining correction after extracting \(A^2K\) is a negative logarithm of one minus a nonnegative series of positive time order. This proves line 154.

For the minus determinant the triangle inequality bounds the absolute coefficients by those of
\[
-\log(1-u)+\sum_{j\ge1}\frac{v^{2j}}{4^j j(1-u)^j}.
\]
At degree \(2j\) in \(v\) the plus lower bound contains \(1/(j(1-u)^{2j})\), which dominates the corresponding term. Its degree-zero part in \(v\) also dominates. Both signs therefore give nonnegative coefficients, including the sheet-exchanging case.

## 5. Side-parallel direction

**PROVED — CORRECT, `paper.md:160–183`.** The primitive horizontal period has length three, so the other period can be chosen as \((-s,H)\) with \(N=3H\). Each color has \(H\) vertical edges. Conservation gives one of each per row. At a site the incoming horizontal and vertical colors must differ, and the identity takes the third color. The outgoing pair is either unchanged or interchanged. A constant carry encounters its own color. A single swap fails to restore the initial carry. For input \(abc\) the legal subsets and weights are
\[
123:\ x_c(c,a,b),\quad
12:\ x_b(b,a,c),\quad
13:\ x_c(c,b,a),\quad
23:\ x_c(a,c,b).
\]
They exhaust the row and give \((I+S)R\). The top displacement \((-s,H)\) identifies the outgoing word after a right shift by \(s\). Summing the changes of the column representatives of one matching gives \(n_A+s-3\,(\text{wraps})=0\), so the exponent has the required positive unit increment.

The three summands of \(S\) are involutions. The two orders \(SR,RS\) both give the three two-swap terms. The cross terms of \(S^2\) at \((c,a,b)\) and \((b,c,a)\) are respectively \(1+x_c/x_a+x_c/x_b=e_2x_c\) and \(1+x_b/x_a+x_c/x_a=e_1/x_a\) at \(e_3=1\). This proves line 173. Odd powers of \(S\) change permutation parity, and \(R^3=I\) with no fixed words for either nonidentity rotation. Expanding \((I+S)^HR^{H+s}\) now gives exactly lines 179–181. The coefficient sum there is nonnegative for every \(H\ge1\) and every shift.

## 6. Finite corollary and examples

**PROVED — CORRECT, `paper.md:187–191`, `programs/finite.py`.** The intersection of \(L\) with the horizontal axis and the image of its vertical projection give the positive generators \(w,h\). Reducing a chosen lift of \(h\) modulo \(w\) gives unique \(s\). The index is \(wh\). In this basis the coordinates of a step are \(((a-sb/h)/w,b/h)\), so the divisor test is equivalent to coprimality of the basis coordinates.

A slice through the mean is forced by the superposition. If it has at least three lattice points, successive points differ by the primitive step and its vertical change is at most \(N\). With one point the polynomial is a multiple of a power of \(e_3\). With two consecutive points, after removing the common shift, each exponent is zero or one. Their sum fixes how many ones occur, and symmetry gives a multiple of the corresponding elementary function. This argument also allows unoccupied triangle points because the common normalization is restored by homogeneity.

In the supplied matching search, branching at an uncovered vertex partitions all completions by the edge covering it. The incidence masks remove both endpoints, retaining parallel edges as distinct choices. After two disjoint matchings, the unused edges form a perfect matching and the transverse mean forces it onto the slice. If the first point has vertical coordinate \(j_0\), the three point indices sum to \((N-3j_0)/b\). This justifies the bit-set count. For the large diagonal comparisons, \(j=n_B\) starts at zero on the diagonal and \(n_0=N-2j\). Inverting the elementary generators and shifting by \(\lfloor N/2\rfloor\) gives precisely the powers in `finite.py`. The support-size bound survives every branch because the moves only remove vertices.

**COMPUTED — CORRECT, `paper.md:193–208`.** My `independent.py` generated directions from pairs of triangle lattice points on lines through the mean, dividing their differences by the gcd in the period basis. For each first matching I followed the complementary cycles and convolved the two alternating choices on each cycle, retaining both choices even when they have identical height. The third matching was counted by its actual complementary type counts.

I converted symmetric monomial orbits by inclusion-exclusion. With \(p_j=\sum_i x_i^j\) and \(p_0=3\), the sum over distinct assignments of three labeled indices is
\[
p_a p_b p_c-p_{a+b}p_c-p_{a+c}p_b-p_{b+c}p_a+2p_{a+b+c}.
\]
Divide by the factorials of equal-exponent multiplicities to obtain \(m_{abc}\). I used \(p_1=e_1,\ p_2=e_1^2-2e_2\) and the cubic recurrence \(p_n=e_1p_{n-1}-e_2p_{n-2}+e_3p_{n-3}\) for \(n\ge3\). This also gives the negative controls \(m_{300}=e_1^3-3e_1e_2+3e_3\) and \(m_{210}+2m_{111}=e_1e_2-e_3\).

All cases of width above five with at least three points through \(N=27\) gave the following counts. Omitted sizes had no such case.

| \(N\) | Cases | Nonzero elementary terms | Ordered colorings |
|---:|---:|---:|---:|
| 12 | 3 | 3 | 216 |
| 15 | 3 | 3 | 1,800 |
| 16 | 4 | 4 | 720 |
| 18 | 5 | 8 | 11,568 |
| 20 | 10 | 11 | 14,910 |
| 21 | 4 | 7 | 22,056 |
| 23 | 1 | 2 | 7,728 |
| 24 | 22 | 37 | 341,844 |
| 25 | 6 | 6 | 101,250 |
| 26 | 1 | 2 | 26,832 |
| 27 | 10 | 18 | 728,586 |
| **Total** | **69** | **101** | **1,257,510** |

The second filter gave 34 cases, 69 terms and 1,238,610 colorings, with 23 cases also in the first group. The distance-one comparison gave 15 cases, 51 terms and 153,740,868 colorings. I used the complementary-cycle count for the diagonal cases as well. Every nonzero elementary coefficient in these groups was positive.

**COMPUTED — CORRECT, `paper.md:210–220`.** The following table gives the independent counts per distinct permutation of the listed exponent pattern. The point index starts at zero.

| \((w,s,h)\) | Step | Counts per pattern | Elementary polynomial | Total |
|---|---|---|---|---:|
| \((6,1,1)\) | \((1,1)\) | \(330:2,\ 321:6,\ 222:24\) | \(2e_2^3+12e_3^2\) | 66 |
| \((12,4,1)\) | \((0,3)\) | \(210:12,\ 111:204\) | \(12e_1e_2+168e_3\) | 276 |
| \((9,5,2)\) | \((1,4)\) | \(210:18,\ 111:2256\) | \(18e_1e_2+2202e_3\) | 2,364 |
| \((12,7,1)\) | \((2,2)\) | \(330:6,\ 321:18,\ 222:204\) | \(6e_2^3+168e_3^2\) | 330 |
| \((6,2,2)\) | \((2,2)\) | \(330:2,\ 321:6,\ 222:228\) | \(2e_2^3+216e_3^2\) | 270 |

Indeed \(e_2^3=m_{330}+3m_{321}+6m_{222}\) and \(e_1e_2=m_{210}+3m_{111}\). In the third case the points are \((5,2),(6,6),(7,10)\), giving \(6\cdot18+2256=2364\) and central remainder \(2256-3\cdot18=2202\). For \((18,7,1)\) the step fails since \(18\nmid-27\). The same real line contains only \((6,6)\) in the period triangle, giving the constant 2,256 in point indices. The program's use of \((2,8)\) for this control is valid since it is the primitive period step on that line.

## 7. Row tests and arithmetic controls

**PROVED — CORRECT, `paper.md:222–224`, `programs/seam.py`.** With six columns the average of the vertical counts per row is two for each color, and conservation makes this the exact count on each cut. There are \(6!/(2!)^3=90\) words. A pass-only row is impossible because every color occurs. The final interchange determines the incoming carry at the seam. Each legal subset then determines the whole row. For each color two top edges receive the shift, so the wrap count is \((n_A+2s)/6\). Over all colors the total degree is \(H+s\). Color permutations act freely on the starting words, hence summing all six permutations of the resulting exponent triple with multiplicity is valid even when some exponents coincide.

A word of proper period below six must have repetition number dividing two. Exactly six words are doubled permutations of three letters, giving two orbits of length three. The remaining 84 give fourteen full orbits. Each full orbit contributes one vector of each sign, and the short orbits contribute only to the plus sign. At \(e_3=1\) the weight product around each orbit is one. Translating a row changes its seam exponent by the incoming wrap less the outgoing wrap, which gives commutation with weighted rotation. Averaging \(R^s\) with weights \(1/6\) or \((-1)^s/6\) therefore projects onto the stated dimensions 16 and 14.

**COMPUTED — CORRECT, `paper.md:222–224`.** In `rowcheck.py` I enumerated all horizontal edge words, forcing the identity from the incoming vertical and horizontal colors and then forcing the outgoing vertical color. I propagated every starting word individually. I used exact packed coefficients with 112 bits per cell, checking that the number of starts times the maximum incoming move count to power 16 was below \(2^{112}\). The stride 24 exceeds the largest total degree \(16+5=21\).

| Columns | Words | Moves | Heights | Shifts | Tests | Nonzero elementary terms |
|---:|---:|---:|---|---|---:|---:|
| 3 | 6 | 24 | 1–16 | 0–2 | 48 | 284 |
| 6 | 90 | 804 | 1–16 | 0–5 | 96 | 568 |

Every three-column result agreed with the residue formula at lines 179–181. Every nonzero six-column elementary coefficient was positive. At \(H=4\) the six-column results after setting \(e_3=1\) were

| \(s\) | Polynomial | Colorings |
|---:|---|---:|
| 0 | \(90e_2^2+3912e_1\) | 12,546 |
| 1 | \(6e_1^2+4344e_2\) | 13,086 |
| 2 | \(36e_1e_2+27984\) | 28,308 |
| 3 | \(6e_2^2+4344e_1\) | 13,086 |
| 4 | \(90e_1^2+3912e_2\) | 12,546 |
| 5 | \(108e_1e_2+19128\) | 20,100 |

For the two projected determinants the degree-four coefficients at \(e_3=1\) were
\[
\begin{aligned}
d_4^+&=1095+112(e_1+e_2)+4(e_1^2+e_2^2)+10e_1e_2,\\
d_4^-&=783-30(e_1+e_2)-3(e_1^2+e_2^2)+4e_1e_2.
\end{aligned}
\]
Putting \(e_1=e_2=3\) gives 1,929 and 585. The sum has coefficient one on each of \(e_1^2,e_2^2\). This exhibits the exact loss from integer division by two before specialization.

## 8. Reproduction, failed checks and limits

**COMPUTED — CORRECT, release files.** All nine entries in `SHA256SUMS` matched. I ran `certificate.py`, `finite.py` and `seam.py` sequentially with bytecode writes disabled, captured their standard output in memory and compared the bytes with `output/certificate.txt`, `output/finite.txt` and `output/seam.txt`. All three comparisons passed. The independent programs were `dettest.py`, `independent.py` and `rowcheck.py`. The determinant verification used direct integer elimination, the matching verification used complementary cycles, and the row verification used horizontal edge assignments.

**What failed.** I found no mathematical counterexample, missing direction or failed release check. In my first determinant harness I compared unordered successor lists in generation order and applied sheet reversal to a one-sheet word. I corrected both errors before the interpolation runs. My first six-column decoder used total degree \(H+2s\). Summing the three individual wrap formulas gives \(H+s\), which resolved the symmetry failure. The web tool could not open the first cited PDF. I used the available local v1 source text for that comparison.

**What I did not check.** I did not run the release shell wrapper in its read-only directory, since it creates temporary files there. I checked the hashes and program outputs separately. I did not audit the full proofs of the two source papers, the search history at `paper.md:233`, or the administrative statements about authorship and review history. I did not check unrestricted directions beyond 27 black vertices outside the all-size theorem, six-column heights above 16, or more than three colors.
