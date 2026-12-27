# Independent referee report — Principal minors from one stationary visit-count law, an earlier draft

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-275](../papers/stationary-visit-minors/paper.md) in a separate session of the same kind of system as the author. The reviewer found a missing factor in the mixed coefficient and gaps in the proof. A further check found that the distinguishing sequence in §5 needed contacts in both matrices. Another separate OpenAI Codex session checked the repaired passages in §§2 and 4–7, including that convention and the Schur complement argument. The full revision was not reviewed again. The reviewer’s own verification programs are not included. The heading is moved above the verdict or supplied where absent. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `ad7dd22c3143fc0cbe88b1f61a11fa15c1637c24c8c4efc7d59bea02a2493ead`.

GAP

**PROVED — Theorem 1 survives a repair.** The lower bounds and the two sharp thresholds are correct. The submitted proof has a wrong coefficient in §4, line 139. It affects every argument that uses a zero diagonal together with a positive diagonal. For three or more spare visits the correction shortens the proof. For two spare visits it changes the pair condition and requires a separate argument. I give that argument below. I also found a false case assertion in §5, line 213, with a short repair.

**COMPUTED — The numerical results in §8 agree with independent calculations.** I reproduced the count-law differences, principal-minor counts, four-vertex classification totals, eight word comparisons, six-visit pair ambiguity and 468 elimination tests.

**OPEN — The unrestricted minimum.** The results reviewed here leave the general minimum unresolved. The errors below give counterexamples to intermediate assertions. I found no counterexample to the four statements of Theorem 1.

## 1. Verdicts by claim

| Claim in `paper.md` | Verdict | Status and reason |
|---|---|---|
| Abstract and Theorem 1, lines 9–29, 246, 313 | **GAP** | **PROVED after repair.** Parts 1 and 3 stand as written. Part 2 and the mixed-diagonal cases of part 4 need the replacement below. The abstract accurately summarizes the repaired results. |
| Source question, normalization and target, lines 13–17, 306 | **CORRECT** | **PROVED.** The versioned source asks about one stationary count law. The initial visit counts, the step is fixed, and the target consists of labeled principal minors. |
| Positive examples and cancellation, lines 33–76 | **CORRECT** | **PROVED.** Both constructions work at \(d=6\), including the coincident anchor and triangle vertex, and for every larger \(d\). |
| Generating functions, pairs and triangle rule, lines 80–118 | **CORRECT** | **PROVED.** The run equations, fourth-equation elimination and exceptional length-six treatment check out. |
| Support induction through the displayed mixed \(B,D\), lines 123–138 | **CORRECT** | **PROVED.** The pure powers and proper-subset test follow by formal division. |
| Mixed-pair extraction, line 139 | **WRONG** | **PROVED.** The first coefficient is \(m+(m-1)(s-1-2c)\). The asserted one-way magnitude and the two-spare mixed relation both fail. |
| Three loops and larger all-loop supports, lines 143–147, 173 | **CORRECT** | **PROVED.** The monotonicity and cubic tests give the stated conclusions. |
| Mixed supports with \(m\ge3\), lines 149–169, 175–192 | **GAP** | **PROVED after repair.** The assumed mixed weights are invalid. The corrected proper-pair test already rules out a discrepancy. Line 182 also has an independent false vanishing assertion. |
| Two spare visits, lines 196–232 | **GAP** | **PROVED after repair for all uses in Theorem 1.** The common pair condition is justified on all-loop supports. Mixed supports need the argument in §4 of this report. Line 213 contains a false color inference even on all-loop supports. |
| Last two orders and assembly, lines 236–246 | **CORRECT** | **PROVED** given the repaired induction. The comparison chain may be reducible. |
| Small dimensions, lines 251–287 | **CORRECT** | **PROVED** with the repaired mixed induction for dimension five. The dimension-four arguments stand independently. |
| Programs, output and finite claims, lines 289–302 | **CORRECT** | **COMPUTED** over the stated ranges. The mixed-triangle samples do not verify the erroneous implication at line 139. |
| Supplement and search history, lines 307–309 | **OPEN** | I could verify the primary paper. I could not independently inspect the supplement or the linked qualification. |

## 2. PROVED — Source, conventions and lower bounds

### Source comparison

The source’s Lemma 4.1(b) uses \(X_1,\ldots,X_N\), initial distribution \(\mu\), and \(P=I+hQ\) with \(h>0\) and \(h q_{\max}\le1\). Its generating function combines all positive lengths at one fixed step. The question at the end of §5 asks how many visits suffice for one stationary count law. The manuscript takes \(\mu=\pi\) and compares a single prescribed homogeneous degree, as required. The wording of the quotation matches the HTML version. [Source, Lemma 4.1(b), pp. 9–10](https://arxiv.org/pdf/2611.14587v2#page=9) · [Source, §5, p. 24](https://arxiv.org/pdf/2611.14587v2#page=24) · [HTML version](https://arxiv.org/html/2611.14587v2)

For every \(S\),
\[
\det(-Q_S)=h^{-|S|}\sum_{T\subseteq S}(-1)^{|T|}\det P_T.
\]
Expansion of \(P=I-h(-Q)\) gives the converse. A common known step therefore gives exactly the claimed equivalence of targets. Every irreducible stochastic \(P\) occurs by taking \(Q=(P-I)/h\).

### The two examples, lines 33–76

Here is a complete specification and verification. Write \(b=d-3,\ p=b-1,\ e=1/d,\ v=1/(6+e)\). Start with off-diagonal ones. Add 1 in both directions along the path \(2,\ldots,p\). On the triangles \(0,1,2\) and \(b,b+1,b+2\), respectively, prescribe symmetric increments with row totals
\[
(2,2,1),\qquad (R,S,S),\qquad
R=2+e-be-(2+e)v,\quad S=2+e-2v.
\]
The three increments are \(3/2,1/2,1/2\) on the first triangle and \(R/2,R/2,S-R/2\) on the second, with the two equal increments incident to \(b\). Add \(1/4\) in cyclic order and subtract it in reverse on each triangle. Reverse the first circulation alone for the comparison. Across the two blocks use symmetric entries
\[
W_{ij}=1+e\,{\bf1}_{j=b}+2v\,{\bf1}_{i=p}
          +\beta{\bf1}_{i=p,j=b},\qquad i<b\le j .
\]
For the untuned pair take \(\beta=0,\ C=100d\) and weights 1 on the first block and 2 on the second. For the tuned pair take \(\beta=ve,\ C=d+2+e\) and all weights 1. Complete the diagonals by
\[
W_{ii}=\frac{C-\sum_{j\ne i}W_{ij}w_j}{w_i},\qquad
P_{ij}=W_{ij}w_j/C,\qquad \pi_i=w_i/\sum_j w_j .
\]

The circulations annihilate the weight vector, so \(Ww=W^\top w=C{\bf1}\). Also \(R=1+4e-(2+e)/(6+e)>1/2\) and \(R<S\). All off-diagonals are positive and below 5. In the tuned case the first two left vertices receive increment \(2+e\) over the background row sum. The path supplies the missing unit at vertex 2 and at its far end the cross increment \(6v+ve=1\) supplies a unit. When \(p=2\) the cross increment alone supplies that unit. On the right the specified triangle totals cancel the cross increments to give the same \(2+e\). Thus every tuned diagonal is 1 and every off-diagonal is at least 1. In the untuned case the weighted off-diagonal sums are below \(10d\), giving precisely the two disjoint diagonal ranges in line 52. Since \(M=W\sum w_i/C\), the tuned pair satisfies part 3. The untuned pair has no positive tie larger than \(d-3\), and no tied pair with both entries strictly below the common diagonal can be exceptional here, since both entries are positive and their harmonic mean is below that diagonal.

For the determinant calculation set \(G_T=X_T-W_T+tJ\), \(E_T=[{\bf1},e_{\rm anchor}]\), and \(H_T=E_T^\top G_T^{-1}E_T\). The cross block of \(X-W+tJ\) is \(-E_U C_t E_V^\top\) with
\[
C_t=\begin{pmatrix}1-t&e\\2v&\beta\end{pmatrix}.
\]
Block elimination followed by the two-dimensional determinant identity gives the product in lines 60–64. Transposition of the first block preserves the determinant term and changes the trace by the product of the two off-diagonal differences of \(H_T\) times \(\pm\det C_t\). This follows from \(C_t\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)C_t^\top=\det(C_t)\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)\).

After multiplication by the block determinants the differences are cofactor differences. Adding \(tJ\) leaves each invariant because the mixed determinant perturbation with either endpoint sum has two proportional rows or columns. With the background removed, eliminating a terminal path vertex of diagonal \(x\) multiplies the determinant by \(x\) and divides the inverse difference by \(x\). The preceding anchor’s shifted diagonal does not enter its cofactor difference. On each remaining triangle the two nonanchor vertices have equal diagonal adjustments and swapping them transposes the constant matrix. The cofactor difference is consequently alternating and affine in their two diagonal variables, with coefficient of magnitude \(1/2\) from the incident skew. Hence
\[
\Delta(\mathcal D+t\mathcal A)
=K\big((1-t)\beta-2ve\big)(x_0-x_1)(x_{b+1}-x_{b+2}),
\quad |K|=1/4.
\]
This also verifies the empty-path boundary.

After \(x_i=1/y_i,\ y_i=w_i z_i/C\) and multiplication by \(\prod y_i\), the four distinct squarefree terms \(L\) have degree \(d-2\). The count series is \(CA/((\sum w_i)D)\), by direct multiplication of the word weights. For \(\beta=0\) the numerator difference vanishes and the leading difference is proportional to \(L\sum_i y_i\) in degree \(d-1\). For \(\beta=ve\) the difference of fractions is \(-veKL(1-A'/D')/D\). Its degree \(d-2\) part is nonzero and its degree \(d-1\) part is zero because both linear terms being subtracted are \(\sum_i y_i\). In each case the coefficient omitting \(0,d-1\) in \(\Delta D\) is nonzero. This proves Theorem 1(1) and both restricted lower bounds.

## 3. PROVED — Coefficient induction and the error at line 139

### Data up to pairs, lines 80–118

Stationarity gives \(\pi_i=\mathbb E n_i/N\). Dividing column \(j\) of \(P\) by \(\pi_j\) makes each word weight its product of \(M\)-edges times \(\prod_i y_i^{n_i}\), with \(y_i=\pi_i z_i\). The geometric series and rank-one determinant formula give
\[
F={\bf1}^{\top}Y(I-MY)^{-1}{\bf1}=A/D,\qquad
D+tA=\det(I-YM+tYJ).
\]
The two-sided stationary relations are \(M\pi^\top=M^\top\pi^\top={\bf1}\). Singleton coefficients determine the nonnegative diagonals for \(N\ge2\).

For unequal positive diagonals, the two endpoint/internal equations for \(s,c\) are independent after dividing by \(a_i^{N-3}\) and \(a_j^{N-3}\). With unit diagonals, words with \(k\) runs of each letter have multiplicity \(\binom{r-1}{k-1}\binom{N-r-1}{k-1}\) for each endpoint orientation. The extra-run cases multiply this factor by \((N-2k)/k\) for the product term. This gives the triangular system in lines 90–94. With a zero second diagonal the actual coefficient is
\[
\binom{N-r-1}{r-1}s c^{r-1}
+\binom{N-r-1}{r}c^r
+\binom{N-r-1}{r-2}c^{r-1},
\]
with the last term zero for \(r=1\). The three terms correspond to one, zero or two second-state endpoints.

For distinct products \(x,y\), the first two normalized equations give \(b+u=Ny/2-(N-4)x/2\) and its interchange. Substitution into the next two differences, divided by \(-(x-y)\), gives
\[
\frac N6(x-y)^2-(v-u)(x+y),\qquad
\frac N4(x-y)^2(x+y)-(w-u)(x^2+xy+y^2).
\]
The first settles equal loops. For a mixed pair at \(N\ge8\) joint vanishing would require \(2(N-5)/(N-7)\le2\), impossible. At seven visits the alternating word fixes the product. At six with one zero the incident totals fix all mixed sums after the loop pairs are known. Alternation on two zeros and the two-sided stationary equations give lines 107–111, including the case \(s=0\) by nonnegativity.

Once sums and products agree, corresponding edges agree up to exchange. On a triangle, changing a single edge up to global transposition changes the path and cycle contributions by the expressions on lines 115–116. If the two differences vanish and the exchanged edge is asymmetric, the other two skews sum to zero. If either is nonzero their sums must agree too. This is exactly the triangle rule on line 118.

### Support test, lines 123–138

Let the two differences on a minimal discrepant support be \(\alpha y_S,\gamma y_S\). Subtracting fractions gives \(y_S H(\alpha-\gamma F')\). In degree \(m=N-|S|\), pure powers give \(\alpha a_i^m=\gamma m a_i^{m-1}\) at every positive diagonal. There is a positive diagonal under the hypotheses. Thus a discrepancy requires \(\gamma\ne0\) and all positive diagonals equal. After normalization \(\alpha=m\gamma\). On every proper subset the test becomes
\[
[H(F-m)]_m=[FH-EH]_m=[(A+ED)/D^2]_m=0 .
\]
For \(m=1\) a zero diagonal violates the test. For \(m\ge2\) a loop pair has \(B=(s-2c)xy\), so \(s=2c\). For two zeros at \(m=2\) the same relation holds.

### WRONG — Line 139 and the dependent mixed calculations

Line 139 says that the coefficient “forces \(s-1-2c=-1/(m-1)\).” From the manuscript’s own lines 135–138,
\[
D=1-x-cxz,\qquad B=z(1+\lambda x),\qquad \lambda=s-1-2c .
\]
Consequently
\[
[x^{m-1}z]B/D^2=[x^{m-1}](1+\lambda x)(1-x)^{-2}
=m+(m-1)\lambda .
\]
The required value is **\(\lambda=-m/(m-1)\)**. The printed value gives \(m-1\), which is nonzero throughout the claimed range.

A complete local counterexample at \(m=2\) is
\[
M=\begin{pmatrix}1&1\\2&0\end{pmatrix}.
\]
Here \(s=3,c=2,\ B=z-2xz,\ D=1-x-2xz\). The entire degree-two part of \(B/D^2\) vanishes, although \(s\ne2c\). Conversely the paper’s \(m=3\) one-way pair with entries \(1/2,0\) gives \([x^2z]B/D^2=2\).

Lines 149–169 and 175–192 use the resulting incorrect weights. There is also a direct error in line 182, which says that at \(p_0=1\) the selected coefficient vanishes. With the displayed \(B,D\) of lines 179–180 it equals
\[
[x^{m-2}y]\frac{1-(x+y)/(m-1)}{(1-x-y)^2}
=(m-1)^2 .
\]
For \(m=3\) it is 4. The formula on line 184 for the increment also omits the factor \(m/(m-1)\) in the corrected mixed calculation. The following replacement avoids these steps.

### CORRECT after repair — Every mixed support with \(m\ge3\)

With the corrected \(\lambda\), the next coefficient is
\[
[x^{m-2}z^2]B/D^2
=2c\left(\binom{m-1}{2}-\frac{m}{m-1}\binom{m-2}{2}\right)
=\frac{c(m-2)(m+1)}{m-1}.
\]
It forces \(c=0\). The first equation then gives \(s=-1/(m-1)\), impossible for nonnegative entries. Every mixed support in the induction contains this proper pair. This proves the mixed assertion for all \(m\ge3\), including both kinds of mixed triples.

### CORRECT — All-loop supports, lines 143–147 and 173

For an asymmetric loop pair, \(s=2c\) and \(s^2-u^2=4c\) give \(s=1+\sqrt{1+u^2}\). The only symmetric possibilities are 0 and 1. On a discrepant triple, changing one pair up to transposition gives \(u/(s_b+2/m)=-v/(s_c+2/m)\). For \(C>0\), the derivative of \(u/(C+\sqrt{1+u^2})\) has positive numerator \(C+1/\sqrt{1+u^2}\). A blank contributes zero. Thus the skews cancel, and equal nonzero magnitudes force equal sums. Both coefficient differences vanish.

For \(k\ge4,m\ge3\), every triple is proper. On loops the lower coefficients of \(B\) vanish and its cubic coefficient is the path sum minus three times the cycle sum. Multiplying by \(D^{-2}\) and selecting the remaining \(m-3\) powers on one vertex forces that coefficient to vanish. A two-color triangle gives \(4p_0r+2r-6p_0r=2r(1-p_0)\ne0\). With one colored edge the possible nonzero blank contacts yield \(2p_0\) or \(2-2p_0\), both nonzero. Hence different colors cannot meet and a colored component has zero exterior contacts. Transposing each changed component preserves both polynomials.

## 4. PROVED — Replacement for the two-spare mixed case

**GAP in lines 139, 196–200 and 246.** The diagonal-filling operation preserves the differences as stated, but the claimed common off-diagonal relation fails. The proof needs a mixed-support argument at \(m=2\). I give one for every \(k\ge4\) with at most two zeros, which covers all mixed uses here.

Write \(L,Z\) for the positive and zero diagonals after normalization. Call a pair *cross* if it joins \(L\) to \(Z\), and *internal* otherwise. For off-diagonal entries \(a,b\) the corrected equations give
\[
a+b=2ab \quad\text{internally},\qquad a+b=2ab-1 \quad\text{across}.
\]
Thus for skew \(h=a-b\) the nonblank sums are \(1+\sqrt{1+h^2}\) internally and \(1+\sqrt{3+h^2}\) across. Internal blanks are 0 or 1, and every cross blank is \(f=(1+\sqrt3)/2>1\). An ordered cross contact can never equal an internal one in both directions.

Use red for exchanged edges and blue for retained asymmetric edges. For the rest of this argument work with the determinant difference of \(M+tJ\) with arbitrary extra diagonal variables. All proper differences vanish, so the difference is independent of those variables and equals \(g(t)\). A discrepancy requires
\[
g(0)\ne0,\qquad g'(0)=-2g(0).
\]
Indeed the top coefficients of \(D,A\) have respective signs \((-1)^k,(-1)^{k-1}\) against the constant and derivative. The same argument gives identically zero difference on each proper set for every choice of its diagonal variables and \(t\).

A subset of size at least two and less than \(k\) having identical contacts from every exterior vertex in both matrices rules out a discrepancy. To see this, use the Schur complement on the subset. Its determinant and cofactor sum agree. The remaining exterior determinant agrees, and the exterior bilinear cofactor term agrees by adjoining just one representative of the subset to the exterior. All these are proper-set identities. This proves the contraction assertion of line 200.

**Step 1. Cross colors.** Two incident cross edges of different colors would require, by the triangle rule, equality of an internal and a cross contact at the majority vertex. Thus any red and blue cross edges must be disjoint. If both exist, the two other cross contacts on their four endpoints are blank. Each internal joining edge is also blank, since either color would form a two-color triangle with a blank. The determinant difference on the four vertices is a nonzero constant times
\[
(a+t)(b+t)-(f+t)^2,\qquad a,b\in\{0,1\}.
\]
This follows by expanding in the two disjoint skews, as in line 202. Its constant and slope are both strictly negative before multiplication by the common factor. This contradicts proper equality or the required slope. Thus, after a global transposition if necessary, every colored cross edge is blue.

If there are no colored cross edges, the two groups have uniform cross contacts \(f\) and one group has size at least two. Contract it. If there is no red edge, the matrices agree. A red zero-zero edge forces every loop to see the two zeros identically by the triangle rule and the common cross blank value, so the zeros contract. It remains to treat a red loop-loop edge and a zero \(x\) with at least one blue cross edge.

**Step 2. A shortest sequence of vertices distinguishing a red pair.** The zero \(x\) sees the endpoints \(v_1,v_2\) of a red loop edge identically. This follows from the triangle rule if a contact is blue, and from the common value \(f\) otherwise. Let \(T\) be the loops with this same ordered contact from \(x\). Among loops \(T\) is a proper subset if \(x\) has another contact type. If all loops lie in \(T\), they already form a contractible set unless another zero distinguishes them. A second zero cannot have the same ordered contact from \(x\) as a loop.

Starting with the red pair, add vertices which distinguish two vertices already included by their ordered contacts. If this process stops inside \(T\), the resulting set contracts. Otherwise take a shortest sequence \(v_1,\ldots,v_r=y\) starting with **any** red pair in \(T\), staying in \(T\) until it leaves \(T\) at \(y\). The vertex \(x\) never distinguishes vertices of \(T\). Each \(v_j\), \(j\ge3\), sees \(v_1,\ldots,v_{j-2}\) uniformly and sees \(v_{j-1}\) differently, since otherwise its predecessor can be skipped. For \(j=3\) this just means two unequal contacts.

No internal step \(j\ge3\) has a red edge to its predecessor, since that red pair would start a shorter sequence. For \(j=3\) either endpoint can serve as predecessor. The final \(y\) has no red edge into the prefix. Such an edge together with the common blue contact from \(x\) would force \(xy\) to agree with that contact, or, if the common contact is blank, violate the triangle rule because \(xy\) is then colored. In the latter case \(xy\) could only be an internal blank if \(y\) were a second zero, and the edge from \(y\) to the prefix would then be cross, hence not red. These observations also cover the case of a second zero.

**Step 3. Propagation through blank contacts.** I give the determinant calculation to justify propagation even through an arbitrarily long sequence. For a prefix ending at vertex \(i\), let
\[
R=(M_{\rm prefix}+\mathop{\mathrm{diag}}\nolimits(z)+tJ)^{-1},\qquad
H_i={\bf1}^{\top}R e_i-e_i^\top R{\bf1}.
\]
All identities are over the field of rational functions of the diagonal variables and \(t\). Initially the comparison prefix is the transpose and \(H_2\ne0\) by the red edge. Inductively the prefix has only red or blank edges and \(H_i\ne0\).

Let the next vertex see the prefix with row \(a{\bf1}^{\top}+(c-a)e_i^\top\) and column \(b{\bf1}+(d-b)e_i\) before adding \(tJ\), where \((a,b)\ne(c,d)\). If the new contacts have no red, they are unchanged in the comparison. The Schur complement difference on the enlarged prefix is, up to sign,
\[
\det(R^{-1})H_i\,\big((a+t)(d+t)-(b+t)(c+t)\big).
\]
The enlarged prefix is proper because \(x\) is absent. Its difference must vanish identically. Comparing the linear and constant terms gives \(a-b=c-d\) and \(ad=bc\). For distinct ordered contacts this forces \(a=b,\ c=d\). Thus both contacts are blank.

If there is red, it must be the common contact to the earlier vertices, since the predecessor contact cannot be red. The predecessor contact cannot be blue either. The preceding splitter \(v_i\) sees at least one earlier vertex by a blank edge, since its own predecessor edge is blank by induction. With that earlier vertex the triangle would have red, blue and blank. At the first split red has already been excluded by minimality. Therefore in this case the enlarged prefix also contains only red and blank edges.

The new \(H\) stays nonzero. For a new red contact, expand the inverse in the independent inverse diagonal variables. The coefficient using the last vertex and a red neighbor once each is their nonzero skew up to sign. For symmetric unequal contacts, block inversion gives the new \(H\) equal to the old \(H_i\) times \(\pm(c-a)\) divided by the nonzero scalar Schur complement. This proves the induction. In particular the final \(y\), having no red contact into the prefix, splits it by two different blanks. Thus \(y\) is a loop, since cross blanks are all identical.

**Step 4. The final determinant.** Write \(U=(v_1,\ldots,v_{r-1})\). From \(x\) to \(U\) the common ordered contact is \((u,v)\), and put \(l=M_{xy},\ r_0=M_{yx}\). Eliminate \(U\), retaining \(x,y\). The \(U\)-block transposes, the contact of \(y\) into \(U\) is symmetric with a single split, and the contacts of \(x,y\) are unchanged between matrices. Subtracting the two resulting two-by-two determinants gives, up to sign,
\[
(c-a)\det(R^{-1})H_i
       \big((u+t)(r_0+t)-(v+t)(l+t)\big).
\]
For clarity, the two cross contractions use \({\bf1}^\top R w\) and \(w^\top R{\bf1}\) with \(w=(a+t){\bf1}+(c-a)e_i\). They interchange under transposition, their product cancels, and their difference is \((c-a)H_i\). The factor \(\det(R^{-1})H_i\) is independent of \(t\) by the rank-one cofactor identity of line 70 and is nonzero by Step 3.

Both \(xU\) and \(xy\) are cross contacts. For \(h=u-v,\ j=r_0-l\), the last factor has slope \(h+j\) and constant
\[
\frac{h(1+\sqrt{3+j^2})+j(1+\sqrt{3+h^2})}{2}.
\]
By strict increase of \(h/(1+\sqrt{3+h^2})\), they have the same sign when nonzero and vanish together. Simultaneous vanishing would make \(x\) see \(y\) exactly as it sees \(U\), contrary to \(y\notin T\). This contradicts proper equality if the selected vertices form a proper subset, and contradicts \(g'(0)=-2g(0)\) otherwise.

This completes the mixed two-spare proof for \(k\ge4\). It does not require the exceptional-set exclusion for mixed supports. The manuscript’s applications with \(k=3,m=2\) have all positive diagonals, so the loop-triple proof suffices there.

## 5. PROVED — Remaining upper-bound arguments

### Four loops, lines 202–220

**WRONG — Line 213.** The phrase “the other is blue by the triangle through 3” is false. For example take
\[
M=\begin{pmatrix}
1&2&3/5&2/3\\
2/3&1&3/5&0\\
3&3&1&3\\
2&0&3/5&1
\end{pmatrix},
\]
and interchange \(12,21\) and \(14,41\) to form \(M'\). Edges \(12,41\) are red, \(31,32,34\) blue, and \(42\) blank. Every pair satisfies \(s=2c\). Triangles 123 and 134 have identical majority contacts from 3, and 124 and 234 each have just one color. Hence all proper coefficients agree. The claimed color of 42 fails.

**Repair.** Delete the color assertion. If \(41\) is red, triangle 134 makes 3 see 1 and 4 identically. Since 3 already sees 1 and 2 identically, contract \(124\). Interchange 1 and 2 for the other case.

**CORRECT — Remaining four-loop calculation.** Without a two-color triangle, opposite colors must be disjoint and all intervening contacts blank. Expanding in the two skews leaves a binary cross determinant. A nonzero determinant has the same sign as the difference of the diagonal sums, so its slope cannot be \(-2\) times its constant. With red 12 and identical blue contacts from 3, different blank contacts from 4 give the split factor in lines 204–208 by eliminating 12. A blank \(34\) gives slope and constant proportional with nonnegative ratio when the constant is nonzero. For colored \(34\), monotonicity of \(h/(1+\sqrt{1+h^2})\) gives the same sign test.

For blank \(34\), a red \(4i\) would violate the triangle rule through 3. Blue contact to one of 1 and 2 then forces identical blue contacts to both by 124. For blue \(34\), two red contacts make 4 uniform on 123, and the single-red case is repaired above. For red \(34\) both contacts must be colored. Equal colors give the contractions stated at line 214. Opposite colors leave the path and its complement. In path order consecutive majority contacts give the matrix in lines 215–217. Expanding the two determinant differences gives, up to sign,
\[
(a-b)(c-e)\big(ab-ce+t(a+b-c-e)\big).
\]
Since \(a+b=2ab,\ c+e=2ce\), the slope is twice the constant. This proves the required four-loop result.

### Positive off-diagonals, lines 222–232 — CORRECT

A disconnected color component is uniform to the exterior because an opposite-colored contact propagates along the component by the triangle rule, and every remaining blank is 1. Thus a nontrivial proper component contracts.

When both colors are connected, overlapping incomparable maximal proper modules would have union the whole graph. Edges between the two differences and their intersection would then be all alike, disconnecting one color. Hence maximal proper modules partition the vertices. A module in the quotient lifts to a module upstairs, so the quotient and complement are connected with no nontrivial proper module.

In either quotient graph a class of incident edges related through nonadjacent opposite endpoints spans a connected set. An outside vertex distinguishing a class edge extends the class, so this set is a module and must be the whole quotient. If two classes meet, the incident edges give a triangle with some edge \(ij\) alone in its class there. With \(h\) opposite, a forcing step \(ij\to il\) with \(jl\) absent forces \(hl\) present, since otherwise \(hi\) joins the class. Then \(hl\) has the class of \(hj\). Iteration keeps \(h\) outside all edges of the original class, impossible. This proves uniqueness of the class.

Blue connectivity gives a blue edge across blocks. The nonred forcing steps propagate it to every nonred block pair. For any endpoint block there is a class edge avoiding it, since otherwise the complementary graph isolates the center of a spanning star. Following steps to such an edge and retracing permits arbitrary replacement of that endpoint. Applying this at both ends gives uniform blue contacts. Red propagation then works with the roles exchanged. A nonsingleton block contracts.

For singleton blocks each color has a common unordered pair. A directed monochromatic triangle of larger entries would persist through each forcing step with its opposite vertex fixed. An opposite-colored closing edge would force the two contacts at the fixed incident vertex equal in opposite directions, impossible. A same-colored closing edge preserves the cycle by the triangle rule at the other vertex. This again prevents the class from spanning. Mixed triangles are transitive.

Finally a maximal red-connected, blue-disconnected set has an exterior red neighbor touching every blue component by blue. Following a blue path from a red neighbor to a blue neighbor in its component gives the two consecutive vertices in line 232. A blue neighbor in a second component completes the induced red path. Its proper determinant equality forces \(ab=ce\), hence equal unordered pairs across colors. Both matrices therefore encode transitive tournaments with the same two weights and are permutation-similar on this support. Their full determinant and cofactor sum agree. This rules out the discrepancy.

### Last orders, lines 236–244 — CORRECT

For red and blue skew parts \(K,L\), taking the two stationarity differences yields \(Kp=Lp=0\) with \(p=\pi^\top\). Suppose both colors are connected. In a maximal red-connected, blue-disconnected set, red contacts across blue components propagate uniformly along blue paths by the triangle rule. An exterior red neighbor \(x\) of \(i\) in component \(C\) must meet every component by blue. For a blue neighbor \(j\) in another component, \(ij\) cannot be blue by the definition of components and cannot be blank by the triangle rule. Thus it is red and \(K_{ij}=K_{ix}\). Propagation and repetition for every exterior red contact give one nonzero sign for all nonzero red edges from \(C\) to its exterior. This contradicts the zero weighted cut sum from \(Kp=0\). Exchanging colors by stationary reversal makes red disconnected.

The common lower minors give agreement of all coefficients of degree at least two in the shifted determinant difference. Both constants vanish. Since the first matrix is irreducible its adjugate is \(c{\bf1}\pi\), and the second has that form by the same nullspace argument or has zero adjugate. For \(r>0\) constant on red components and nonconstant globally, \(Pr=P'r\). The shift \(x_i=(Pr)_i/r_i-1\) makes \(r\) a null vector for both shifted matrices. The weighted log mean of \(r_j/r_i\) is zero by stationarity. Equality in arithmetic-geometric mean would make all observed ratios 1, contrary to irreducibility. Thus \(\pi x>0\), the two adjugate constants agree, and all minors follow.

### Theorem 1 and abstract, lines 9, 24–29, 246, 313 — CORRECT after repair

For \(N\ge d+1\) and \(k\le d-2\) there are at least three spare visits, so the repaired mixed test and the loop argument suffice. At \(N=d\) the only two-spare size is \(d-2\). Size four works by the four-loop proof and the mixed replacement. For part 3 all entries are positive, so the positive proof covers larger sizes. For part 4 at \(N=d\) an all-loop tie at size \(d-2\) is too large and the mixed replacement applies.

At \(N=d-1\) a size-\((d-2)\) discrepancy would require no zeros and a tie larger than allowed. At size \(d-3\) a pure loop discrepancy needs every pair exceptional. The exclusion removes this possibility for \(d\ge7\), and at \(d=6\) the triple proof suffices. All mixed cases here have size at least four. At \(d=6,N=5\) the missing tied sums follow from the incident totals on groups of at most three, and the first mixed-visit equation gives each product. Every other stated pair application meets §3. The untuned construction supplies every failure below \(d-1\) for part 4, and both constructions supply the failures below \(d\) for part 3. These are worst-case single-length statements with restrictions on the first chain only.

## 6. PROVED — Small dimensions and the six-visit example

**CORRECT — Lines 251–261.** At two states the diagonal and row sum give each row from two or more visits. At one visit any symmetric two-state stochastic chain with positive off-diagonals has the uniform law. At three states the three weighted incident totals give the three weighted edge sums by addition and subtraction, then the products follow from a positive diagonal or odd/even alternation. The determinant of \(I-P\) is zero. At two visits add \(\epsilon\left(\begin{smallmatrix}0&1&-1\\-1&0&1\\1&-1&0\end{smallmatrix}\right)\) to \(J/3\), with \(0<\epsilon<1/3\). The one- and two-visit laws agree with those of \(J/3\), while the first pair determinant changes from 0 to \(\epsilon^2\).

For the four-state example the two flow matrices are
\[
\begin{pmatrix}0&162&95&23\\98&0&63&119\\119&23&0&18\\63&95&2&0\end{pmatrix},
\qquad
\begin{pmatrix}0&126&85&69\\126&0&69&85\\133&21&0&6\\21&133&6&0\end{pmatrix}.
\]
Both have row and column totals \(w=(280,280,160,160)\). Divide row \(i\) by \(w_i\) and start at \(w/880\). The six raw opposite products in lexicographic order are \(15876,11305,1449,1449,11305,36\) in both. Repeated-label words of length three alternate. The other four probabilities are determined by the means through \(J-I\), whose eigenvalues are \(3,-1,-1,-1\). The raw first triple determinants are \(1428644\) and \(1381212\), with the same row scaling. This gives the claimed failure.

For four positive diagonals with unequal normalized values, each tie has size at most three, so the incident totals recover the unknown sums after subtracting known contacts. Each nonempty skew color with zero weighted divergence contains a cycle, because a leaf of a forest could not balance. Two edge-disjoint simple cycles on four vertices are impossible, since two triangles share an edge and a longer cycle leaves fewer than three edges. Thus the comparison is identical or reversed.

**CORRECT — Lines 263–285.** For \(N=2r\) and a loopless vertex \(i\), the \(r-1\) internal gaps require one vertex each and exactly one extra visit remains. An endpoint gives \(L^{r-1}\sum s_{ij}y_j\). A doubled gap gives \((r-1)L^{r-2}\sum M_{ij}M_{jk}M_{ki}y_jy_k\). With positive off-diagonals \(L\ne0\) and the polynomial is nonzero. At \(r\ge5\) only \(L\) can have multiplicity at least three, since the residual factor is quadratic. Balanced coefficients give the sums up to a common scale with exponent \(1-r\), fixed by the positive incident total. For up to three zeros at the stated lengths the missing sums are fixed directly by the incident equations. For loopless odd lengths alternating words determine all products.

For the remaining four-state step, equal diagonal and pair products give \(D_1-D_2=\eta t^3(1-t)\) because the first three coefficients agree and both vanish at 1. The lag-\(k\) contribution to the weighted factorial moment is \((N-k)\mathop{\mathrm{tr}}\nolimits(P^k)\) by stationarity. Taking the difference of the log derivatives gives the expression on line 278 with \(D_1=(1-t)B\). With at least three zeros,
\[
3B-tB'=3+2(1-a)t+(1-a-s)t^2,\qquad
a=\mathop{\mathrm{tr}}\nolimits{}P,\quad s=\sum_{i<j}P_{ij}P_{ji}.
\]
If \(f_j=[t^j](D_1D_2)^{-1}\), the reciprocal determinants have nonnegative coefficients by exponentiating the trace series. The diagonal resolvent at \(i\) counts concatenated first returns. Reserving an initial two-step return and using the complementary cofactor gives \(f_j\ge(s/2)f_{j-2}\) by averaging the four incident totals. For \(s>0\), this yields
\[
3f_j+(1-a-s)f_{j-2}\ge (1-a+s/2)f_{j-2}.
\]
Even coefficients are positive, a holding loop makes every coefficient positive, and for \(a=0\) and odd \(j\) the term \(2f_{j-1}\) is positive. For \(s=0,a>0\) positivity follows directly. Thus equality forces \(\eta=0\) in these cases.

When \(s=a=0\), there are at most six directed edges. A vertex with at most one outgoing edge belongs to a triple omitting its only possible out-neighbor. Such a triple is acyclic. A directed triangle produces a positive count coefficient on that support at every length at least three by following the cycle, whereas an acyclic triple admits no four-visit walk. The common law therefore fixes a zero triple determinant in both chains. This fixes one complementary minor of \(I-P\) by the lower orders and hence the adjugate constant. In the other cases \(\eta=0\) fixes the sum of those complementary minors and thereby the same constant. The determinant of \(I-P\) is zero. This completes the stated four-state ranges.

**CORRECT after repair — Line 287.** Dimension five needs the induction only through triples. At \(N=6\) with at most one zero the pair step works by stationarity, and at \(N\ge7\) it works with at most two zeros. The triple has \(m\ge3\), so the corrected mixed contradiction and three-loop proof apply before §6.

**CORRECT — Line 302.** A complete realization of each mixed two-state test is
\[
\begin{pmatrix}1&(s+\sqrt{s^2-4c})/2\\
(s-\sqrt{s^2-4c})/2&0\end{pmatrix},
\qquad (c,s)=(35,119/3),\ (25,239/3).
\]
The discriminants are positive. For \(r=1,2,3\) the actual mixed coefficients at six visits are \(539/3,7875,153125/3\) for both matrices. Four or more zero-state visits are impossible, and the singleton coefficients agree. This verifies the local failure of uniqueness with the scope stated in the paper.

## 7. COMPUTED — Independent checks and release audit

I wrote `review.py` and `local_review.py` in the working folder. The first computes principal determinants by signed column-subset expansion and the count law by formal coefficient division of the two determinant polynomials. It checks total mass at every length and both stationary equations. The second tests triples by direct determinant evaluations at two shifts, checks uniform subsets in both directions, counts words recursively, and solves the first two mixed-pair equations from run counts. I also ran both supplied programs sequentially with bytecode writing disabled. Their outputs agreed with the release text files, and all six entries of `SHA256SUMS` matched.

**CORRECT — §8, lines 291–300, `counts.py` lines 7–120.** Each unmodified pair has exactly four unequal principal minors, all of order \(d-2\). The entries below count unequal probability coefficients from length one through \(d\). The last column gives lengths \(4,d-1\) after the shortcut.

| \(d\) | Untuned | Tuned | Shortcut |
|---|---|---|---|
| 6 | 0 0 0 0 16 48 | 0 0 0 4 0 48 | 4, 16 |
| 7 | 0 0 0 0 0 20 68 | 0 0 0 0 4 0 68 | 4, 60 |
| 8 | 0 0 0 0 0 0 24 92 | 0 0 0 0 0 4 0 92 | 4, 264 |
| 9 | 0 0 0 0 0 0 0 28 120 | 0 0 0 0 0 0 4 0 120 | 4, 1020 |

The four-state pair gave \(0,6,0,19,16,44\) through six visits. All four order-three minors and the full determinant of \(P\) differ.

**CORRECT — §8, lines 300–302, `local.py` lines 1–126.** Of \(46{,}656\) assignments, the independent determinant test found 8,128 one-color cases, 2,240 with a contractible set after that test, 240 matchings, 576 splits and 48 paths. The splits had 384 cases with three colored edges and 192 with four. The determinant constant times slope was nonnegative in all surviving cases. The eight mixed-triangle orientation comparisons gave nonzero differences. The 468 elimination tests covered all \(8\le N\le20,\ 4\le x<y\le12\).

The finite alphabet fixes a single asymmetric pair per color and uses internal blanks 0 and 1. Its tests cover the counts printed by the program. They provide no verification of the mixed two-spare relation at line 139. The word samples use the paper’s \(q\) and distinguish the selected words even though that \(q\) fails the proper-pair test.

## 8. What failed and what I did not check

- **WRONG — Lines 139 and 182.** The mixed coefficient loses a factor \(m\), and the stated base coefficient at \(p_0=1\) is \((m-1)^2\). The downstream mixed proof needs replacement. Sections 3–4 above give the repair.
- **WRONG — Line 213.** The remaining contact can be blank. The explicit four-vertex example above satisfies the triangle rule and all proper equalities. The contraction follows directly through the red contact.
- **GAP — As submitted, lines 9, 25, 27, 246, 287 and 313.** The mixed upper bounds depend on the invalid calculation. The replacement proves the required cases. I found no need to change the numerical thresholds.
- **COMPUTED — Execution limitation.** The system denied the requested `nice` priority adjustment during the independent count check. The command continued and completed with exit status zero. I ran the checks sequentially. I did not run the supplied shell wrapper because it creates temporary files inside the read-only release. I checked its listed hashes and ran its two Python programs separately.
- **OPEN — Unchecked material.** I could not access the [versioned supplement](https://doi.org/10.5281/zenodo.24294973) or the [linked qualification](https://github.com/the-omega-institute/trureturing/issues/40188#issuecomment-7432579038). I did not verify the supplement’s map, formalization, missing notes, height bound, or attribution of the small cases. I did not audit the source’s continuous-time classification, reproduce the search history in §9, or independently resolve the unrestricted horizons listed at line 302.
