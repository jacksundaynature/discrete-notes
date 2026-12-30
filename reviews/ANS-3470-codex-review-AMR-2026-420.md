# Referee report on *Regularity of squarefree powers on wheels via Betti numbers of graph joins*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-420](../papers/wheel-regularity-graph-joins/paper.md), version 1. The referee worked in a separate session of the same kind of system as the author. The referee withdrew the opening CORRECT verdict in “What failed” because the draft misstated the homological index. Both theorem statements survived. Another OpenAI Codex session checked the sources and overlap with earlier work. Section 3 now derives the index shift and gives the pentagon example. The overlap reviewer checked the shift, attainment of the regularity bound, path maximality and the seven-cycle calculation. The full revision received no second referee report. The publication edits received no further referee review. The referee’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This copy adds the publication heading, this note and a final newline where needed. The heading replaces the original heading where present. Progress lines are omitted where present, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `a41c2f6156bf4811afa94b7ccf68ec7f00a3fa60f69e201705c6683a0dd13bab`.

CORRECT

**PROVED — CORRECT.** Theorem 2 gives the nonlinear multigraded Betti numbers of a join over every field. The regularity corollary and the path and cycle lemma imply Theorem 1 throughout the stated matching ranges. In particular, for either type of hub graph, the quotient regularity is
\[
\boxed{2q-1+\max\left(0,\left\lfloor\frac{n-2q}{3}\right\rfloor\right)}
\qquad(1\le q\le \nu(J)).
\]
The proof covers the intermediate wheel powers asked about in the source.

**PROVED — CORRECT.** The counterexample at `paper.md:151` to the cited row cancellation is valid. The cyclic-gap functional in lines 153–189 supplies an independent nonvanishing proof, including in characteristics dividing its integer pairing.

**COMPUTED — CORRECT.** I reproduced the reported join and wheel counts, the five negative controls, and the twelve cycle tests. My independent cycle calculation extended to all twenty pairs \(1\le q\le5,\ 1\le j\le4\). The pairing equaled \(2q+3j\) in every one of these cases.

## Claim-by-claim review

### 1. Source, conventions and scope — CORRECT, PROVED

`paper.md:9–25, 204, 218`. I checked the source's Definition 2.2, formula (2), Definition 2.5, Theorems 3.1 and 4.2, Definition 7.8 and §8. The generators are the distinct monomials on matching supports. The wheel has \(n\) rim vertices and a single extra vertex. The first question uses quotient regularity and the strict interval \(1<q<\nu(\mathcal W_n)\). The second asks for Krull dimension of the generalized wheels. The manuscript answers the first question. Its two hub families agree with the source. [Wani and Shah, v2, §§2–4](https://arxiv.org/pdf/2607.04964#page=4) · [Generalized wheels and concluding questions](https://arxiv.org/pdf/2607.04964#page=21)

The two-part matching formula gives the minimum of
\[
\left\lfloor\frac{n+m}{2}\right\rfloor,\qquad
\lfloor n/2\rfloor+m,\qquad n+\nu(H).
\]
The middle term is at least the first. For a clique the last term is also at least the first, and for independent hubs it is \(n\). At \(m=1\) both give \(\lceil n/2\rceil\). Above the matching range there are no generators and the polynomial ring has regularity zero. Thus the independence of hub type and number in line 204 applies when the power is in range for the graphs being compared. The examples give \(3+\lfloor3/3\rfloor=4\) and \(5+\max(0,\lfloor-1/3\rfloor)=5\).

### 2. Homology conventions and the vertex sequence — CORRECT, PROVED

`paper.md:29–53`. A monomial belongs to the power exactly when a matching of size \(q\) lies in its support. In a squarefree multidegree \(W\), complementing a Koszul wedge \(T\) therefore gives a quotient cochain on the face \(W\setminus T\). For a deleted wedge vertex at position \(j\) in \(W\), the numbers of preceding vertices in the wedge and in its complement sum to \(j-1\). The sign correction in line 44 converts the two incidence signs. This proves \(\beta_{i,W}=h_{|W|-i}\) by duality of finite-dimensional complexes. In a degree with exponent at least two at \(v\), the insertion homotopy \(e_v\wedge(-)\) with coefficient divided by \(x_v\) is defined whenever the wedge lacks \(v\). The coefficient still contains \(x_v\), so its support is preserved. On wedges containing \(v\) the homotopy is zero. The usual deletion identity gives \(\partial H+H\partial=1\).

Every face of size at most \(2q-1\) is present. Coning a cycle of smaller cardinality stays within this skeleton on a nonempty support. A matching support of size \(2q\) gives precisely the boundary of a simplex, attaining \(2q-1\). The empty support accounts for the quotient's degree-zero generator.

For a vertex \(v\), the relative chains modulo deletion are \(v\wedge C_{r-1}(L)\), with differential induced by \(-\partial\) on the link. The omitted term in \(\partial(v\wedge z)=z-v\wedge\partial z\) gives the connecting inclusion. Exactness gives the stated cokernel and kernel sequence. A cone containing the link inside the deletion kills that inclusion on augmented homology. The void complex contributes zero, while \(\{\varnothing\}\) contributes in cardinality zero. This distinction matters in the induction below.

### 3. Matching formula and nonlinear splitting — CORRECT, PROVED

`paper.md:57–83`. For two parts the three bounds count total vertices or count the internal edges on one side plus edges meeting the other side. Pair all possible exposed vertices across after taking maximum internal matchings. If at least two vertices remain exposed on side \(A\), replacing one internal matched edge on side \(B\) by two cross edges increases the size by one. When this stops, either the endpoint bound is attained or every vertex of \(B\) is matched across and the internal matching on \(A\) still has its original maximum size. In the latter case the size is \(\nu(A)+|B|\). Interchanging the sides covers the other case. On iteration the intermediate term \(\lfloor a/2\rfloor+b\) is redundant because it is at least \(\lfloor(a+b)/2\rfloor\). This proves the displayed multipart formula, including induced subgraphs and empty parts. The two-part statements agree with the source. [Wani and Shah, Theorems 3.1 and 4.2](https://arxiv.org/pdf/2607.04964#page=6)

For two distinct indices \(i,k\), the sum of the two outside counts is at least \(|F|\). Thus simultaneous membership in \(Y_i(q),Y_k(q)\) forces \(|F|\le2q-2\). For \(|F|\ge2q\) the endpoint bound is at least \(q\), so a face must belong to exactly one \(Y_i\). Its immediate subfaces have size at least \(2q-1\), remain in that \(Y_i\), and cannot lie in any other. Consequently both the outgoing kernel and incoming image split by parts even at \(r=2q\). Unused rows in cardinality \(2q-1\) do not affect that kernel. An empty \(W_i\) contributes no high faces.

This proves the exact cutoff. At \(q=1\) it gives the higher reduced homology of the disjoint union of the factor independence complexes. The example \(K_2=K_1*K_1\) below shows why the linear row needs separate treatment.

### 4. Outside vertices, integer costs and the regularity corollary — CORRECT, PROVED

`paper.md:85–110`. In \(Y(t,d)\), removing an outside vertex reduces the outside count by one in the link condition. The deletion keeps threshold \(t\) and the link uses \(t-1\). A fixed inside vertex \(a\) increases the inside matching number by at most one, so adjoining it to any link face stays in the deletion. For \(t=1\) the link is void. The exact sequence therefore adds the deletion dimension in degree \(r\) and the link dimension in degree \(r-1\). Each choice of \(b\) link steps among \(d\) vertices contributes once for \(b<t\), and reaching zero threshold contributes nothing. This gives
\[
h_r(J,q,W)=\sum_{i:W_i\ne\varnothing}
\sum_{b=0}^{\min(d_i,q-1)}
\binom{d_i}{b}h_{r-b}(G_i,q-b,W_i).
\]
Indeed \(|W_i|-(r-b)=|W|-r\) **for a term on the support obtained by taking exactly those \(b\) outside vertices**. For the fixed support of Theorem 2 the factor index is generally \(|W_i|-r+b=|W|-r-(d_i-b)\).

**WRONG — PROVED, local index assertion at `paper.md:66`.** The sentence “In particular a summand uses the same homological index \(|W|-r\) on the factor” is false for \(b<d_i\). The displayed formula itself is correct. For a complete example take \(J=C_5*K_1,\ q=1,\ W=V(J),\ r=2\). The independence complex of \(C_5\) is a pentagon, so \(h_2(C_5,1,V(C_5))=1\). The hub adds a disjoint point, leaving \(h_2(J,1,W)=1\). The only nonzero summand has \(d_i=1,\ b=0\). Its factor Betti number is \(\beta_{3,V(C_5)}=1\), while the join Betti number is \(\beta_{4,W}=1\). Replace line 66 by “A summand uses factor homological index \(|W|-r-(d_i-b)\), so its contribution is shifted up by \(d_i-b\) in homological degree.” This correction leaves the proof and all regularity calculations intact.

The cost extension follows from the same direct-sum proof. The costs are nonnegative by monotonicity from zero, and the one-step bound gives the cone. The displayed minimum is monotone and increases by at most one under a single insertion because each candidate does. This also permits costs on singleton sets equal to one.

For the linear row the alternating sum of augmented chain dimensions equals that of homology, since every boundary rank occurs twice with opposite signs. On a nonempty support all rows below \(2q-1\) vanish. All faces through that size occur, and every larger face can be counted by its unique part and its outside set. Thus the missing row is determined.

A nonlinear contribution has cardinality at most \(R_{q-b}(G_i)+b\). A nonempty factor support carrying it necessarily admits a \((q-b)\)-matching, since otherwise it is a simplex. Conversely, whenever the bound exceeds \(2q-1\), choose an attaining inside support and exactly \(b\) outside vertices. The corresponding summand is positive. Subtracting \(2q-1\) gives \(e_{q-b}(G_i)-b\), and any \(q\)-matching supplies the baseline. This proves the corollary without the index assertion.

### 5. Path and cycle upper bound — CORRECT, PROVED

`paper.md:114–139`. The source gives ideal regularity \(2q+\lfloor(n-2q)/3\rfloor\), one above the quotient formula. I checked the power range and the divisible case in the source. [Das, Roy and Saha, Proposition 3.3](https://arxiv.org/pdf/2409.06021#page=7) · [Proposition 4.1 and Theorem 4.2](https://arxiv.org/pdf/2409.06021#page=11)

For any restriction, the relative groups when forbidding an edge have the faces containing it as basis. Deleting a fixed endpoint gives zero in the quotient and deleting any other vertex has the ordinary residual sign with the two endpoints first. This gives the two-place shift. A missing endpoint gives zero relative chains. At \(q=1\) the edge is already forbidden.

In a path the leaf exchange forces the first edge in some maximum matching on any set containing both endpoints. In a cycle, using both neighboring edges compresses to the shortcut \(3n\), losing one edge. With at most one neighboring edge one can use \(12\) by exchange or addition. Conversely a shortcut can be expanded into \(n1,23\), and a matching avoiding it can be extended by \(12\). For \(n=4\) the edge \(34\) already exists, but expanding it still gives two disjoint edges, so the equality of matching numbers with a difference of one persists. At the second step the other neighbor is forbidden, making the chosen vertex a leaf. After both steps deleting it leaves a path, possibly with an isolated vertex, and its link excludes both neighbors. The path lengths and restricted complexes in lines 128–132 follow.

Put \(a=n-2q\). For the four expressions in lines 134–137, subtract \(2q-1\). The results, when applicable, are
\[
\lfloor a/3\rfloor,\quad
\lfloor(a-1)/3\rfloor,\quad
\lfloor(a-1)/3\rfloor,\quad
1+\lfloor(a-3)/3\rfloor.
\]
Each is at most \(\lfloor a/3\rfloor\). A nonempty short restriction is a simplex, an isolated retained vertex gives a cone, and the empty restriction can contribute at most two after an edge shift with \(q\ge2\), or one after the vertex shift. These are within the claimed bounds. At \(n=2q\) a perfect matching gives a simplex boundary on the full support. At \(n=3,q=1\) the path gives an edge and a separate point in its independence complex, and the triangle gives three separate points. Both have maximum cardinality of nonzero reduced homology one. This closes the induction.

### 6. Lower bounds and the source's row operation — CORRECT, PROVED

`paper.md:141–151`. On the indicated path support each term of the boundary product has at most \(q-1\) disjoint edges in its initial block and none elsewhere. Adding the missing initial vertex gives \(q\) edges. Adding the second endpoint of an isolated edge also gives \(q\), because deleting any vertex of \(P_{2q}\) leaves two paths whose orders have opposite parity and matching numbers summing to \(q-1\). The cycle has coefficients \(\pm1\) on maximal faces, so no boundary can equal it. When an unused rim vertex remains, taking the consecutive path avoids the closing edge. The case \(j=0,n=2q\) was handled by the perfect matching.

For \(n=2q+3j,\ j\ge1\), the complement of \(X\) consists of the block \(A\) of order \(2q-1\) and isolated \(c_i\)'s. It has matching number \(q-1\). Restoring \(a_1\) or \(z\) extends \(A\) to an even path, and each other restoration supplies an edge disjoint from \(A\) as described in line 149. Hence the formal first boundary exists in the ideal complex and its second boundary is zero.

I checked the source's row definitions, Step 1 and Claim 4. For \(q=2,j=1\), \(X=\{4,5,7\}\), and the operation adds the rows \(57\) and \(67\). The complement of \(167\) contains the matching \(23,45\). Its boundary is
\[
[6,7]-[1,7]+[1,6].
\]
The row sum evaluates to \(1\) over every field. Thus the paper correctly identifies an error in the cited cancellation. [Das, Roy and Saha, v2, pp. 13–15](https://arxiv.org/pdf/2409.06021#page=13)

### 7. Cyclic-gap functional — CORRECT, PROVED

`paper.md:153–189`. I checked the list identities, the wraparound signs, the possible parent gaps and the evaluation separately.

**Lists and signs, lines 155–179.** With \(j\) doubles and \(j\) units the total tile length is \(3j\). Deleting the marked tile leaves length \(3j-2\) or \(3j-1\). In each product the adjacent blocks have starts separated by at least two, including across the fixed middle pair. The largest possible double start is at most the strip length minus one. For \(j=1\) the empty product gives \(E=1\) and \(O=2x_1\), with both end terms counted.

The list differential satisfies
\[
D(AB)=(DA)B+(-1)^{|A|}A(DB)
\]
on homogeneous lists, by counting the entries preceding a deletion. Each consecutive pair sum has differential zero. The left and right end terms of \(O\) give \(-V\) and \((-1)^{h+d}W=-W\). In the middle term the first fixed start has exponent \(3i-2+i-1=4i-3\), the second has exponent \(3i+i=4i\). Their contribution is \(x_{3i-2}-x_{3i}=W_i-U_i\). Including the flanking products and summing gives \(W-U\) by telescoping. Therefore \(DE=0,\ DO=-U-V\), including \(h=0\).

**Incoming boundaries, lines 181–183.** A parent has \(2q+j-1\) complementary vertices, so a \(q\)-matching leaves at most \(j-1\) compulsory unmatched vertices from odd runs. An even gap gives exactly one odd run. Merging odd–odd increases the even count by one, while either other parity pattern decreases it by one. Only a parent with \(j-1\) even gaps and an odd–odd merge can contribute. Such a merge adds the two surpluses without a constant term.

For a given original surplus, rotate the odd-sized parent past its mark. This rotation is even. A unit–unit merge at position \(s\) with \(t\) earlier doubles deletes the vertex after \(s-t\) tiles, giving sign \((-1)^{s-t}=(-1)^{s+t}\). Inserting a double at an unoccupied pair of positions reverses this merge uniquely. A marked double therefore gives \(DE\). A marked unit gives \(DO\) internally. At either end the sign is positive because the first and last indices of the parent are odd. A trailing unit leaves \(U\), and a leading unit shifts the \(U\) starts by one to give \(V\). These are precisely the available cases, since the respective end position must be uncovered. The total is zero. This proves annihilation on every incoming basis boundary.

**Evaluation and fields, lines 185–189.** Deleting \(z\) merges gaps \(2,2q\), yielding surplus \(q\) and the \(E\)-list of starts \(2,5,\ldots,3j-4\), with the list empty for \(j=1\). Its coefficient is one. For the old final gap the interior deletions in positions \(2i,2i+1\), \(i<j\), have opposite signs and identical reduced strips, since the two merges in \(1,2,1\) both yield \(1,1\). Position \(2j\) contributes \(-(q-1)\). For each newly merged odd gap the rotation by \(i-1\) on \(2j\) survivors has sign \((-1)^{i-1}\), canceling the deletion sign. All these remaining contributions are nonnegative. This includes the first deletion, where the old last gap is merged. The pairing is at least one, also when \(q=1\) or \(j=1\).

The resulting rational homology dimension is positive. Each boundary rank over a field is bounded by the rational rank via integral minors, while the basis counts are unchanged. Hence the homology dimension stays positive in every characteristic. The ideal class in degree \(2j\) gives quotient degree \(2j+1\) in Tor, with shift \(n-2j-1=2q+j-1\). This completes the lower bound.

### 8. Wheel application and scope — CORRECT, PROVED

`paper.md:193–204, 218`. For a clique the face cardinality is at most \(2q-1\) at each nonzero power, and a matching support attains that bound. The independent part has matching number zero. The only possible positive excess thus comes from the cycle, where the expression is
\[
\left\lfloor\frac{n-2q+2b}{3}\right\rfloor-b
=\left\lfloor\frac{n-2q-b}{3}\right\rfloor .
\]
It is weakly decreasing in \(b\). If \(q\le\lfloor n/2\rfloor\) its maximum occurs at the admissible \(b=0\). Otherwise even the expression at zero is negative and the baseline wins. This proves Theorem 1 for all the claimed powers and fields.

The cited preregistration contains the two proposed dimension formulas and the matching-based outline. I read its cached issue body. The comparison with connected induced sets also matches the cited hyperedge definition. The threshold-graph paper treats squarefree strongly stable powers in the indicated family. [Preregistration, issue 28870](https://github.com/the-omega-institute/trureturing/issues/28870) · [Patra and Roy](https://arxiv.org/pdf/2311.07308) · [Shah and Wani](https://arxiv.org/pdf/2612.20404)

## Independent finite checks — CORRECT, COMPUTED

`paper.md:206–210`, `programs/check.py:7–153, 156–283`, `output/check.txt:1–25`.

I used two independent programs, `independent.py` and `gaps.py`. For each nonempty vertex set \(S\), the first chooses a vertex \(v\) and computes
\[
M(S)=\max\left(\{M(S\setminus\{v\})\}\cup
\{1+M(S\setminus\{v,w\}):w\in N(v)\cap S\}\right),
\quad M(\varnothing)=0.
\]
These alternatives exhaust the possibilities for \(v\) in a matching. I computed augmented face homology modulo the closed star of a fixed support vertex \(v\). The star is a cone, so the quotient has the same reduced homology. Its basis consists of \(T\subseteq S\setminus\{v\}\) with \(M(T)<q\le M(T\cup\{v\})\). I used signed sparse elimination on the surviving deletion entries. For the predicted linear row I reconstructed the Euler sum from the factor face counts, including the full low skeleton.

| Fixed labeled parts | Field | Nonzero graph-power cases | With nonlinear full-support homology | Disagreements |
|---|---:|---:|---:|---:|
| \(4+3\) | \(\mathbb F_2\) | 1,536 | 24 | 0 |
| \(5+2\) | \(\mathbb F_2\) | 6,142 | 374 | 0 |
| \(4+3\) | \(\mathbb F_3\) | 1,536 | 24 | 0 |
| \(3+2+2\) | \(\mathbb F_5\) | 96 | 0 | 0 |

The \(5+2\) count is \(3\cdot2^{11}-2\). Exactly two pairs have no internal edge on the five-vertex side, giving only two powers apiece. The \(4+3\) count is \(3\cdot2^9\) since three cross edges are always available.

| Rim and hub ranges | Field | Powers | Supports containing a generator, summed over powers | Disagreements |
|---|---:|---:|---:|---:|
| \(3\le n\le8,\ 1\le m\le3\) | \(\mathbb F_2\) | 108 | 26,950 | 0 |
| \(3\le n\le10,\ m=1\) | \(\mathbb F_2\) | 28 | 7,865 | 0 |
| \(3\le n\le7,\ 1\le m\le2\) | \(\mathbb F_3\) | 46 | 4,068 | 0 |

The one-hub extension overlaps the first row. Each range counts the single-hub graph once and both types for \(m>1\). I compared the maximum over supports for each power.

For the cycle test I computed matchings on the complementary runs cut at a missing vertex. I evaluated list coefficients directly from the allowed starting positions of each factor in lines 163–171, counting repeated contributions. I enumerated every incoming wedge of size \(2j+1\) with an admissible complement. The following cells show **pairing / admissible incoming wedges / incoming wedges on which the proposed row sum fails**. The functional gave zero on every incoming boundary in the table.

| \(q\backslash j\) | 1 | 2 | 3 | 4 |
|---:|---:|---:|---:|---:|
| 1 | 5 / 5 / 1 | 8 / 40 / 2 | 11 / 275 / 4 | 14 / 1,806 / 8 |
| 2 | 7 / 14 / 2 | 10 / 150 / 4 | 13 / 1,248 / 8 | 16 / 9,360 / 16 |
| 3 | 9 / 30 / 3 | 12 / 420 / 6 | 15 / 4,230 / 12 | 18 / 36,630 / 24 |
| 4 | 11 / 55 / 4 | 14 / 980 / 8 | 17 / 11,832 / 16 | 20 / 118,140 / 32 |
| 5 | 13 / 91 / 5 | 16 / 2,016 / 10 | 19 / 28,842 / 20 | 22 / 330,330 / 40 |

The release's `verify_join` takes the Euler sum directly from the joined ideal at lines 119–122. My calculation independently tested the factor-count reconstruction in `paper.md:100`. The supplied code's signed ranks, ideal-to-quotient shift, tile expansion and support loops agree with their descriptions. I verified all five entries of `SHA256SUMS` and reran `programs/check.py` with byte-for-byte agreement with `output/check.txt`.

## What failed

**WRONG — PROVED.** The overall verdict requires correction to **WRONG as written** because of the homological-index sentence at `paper.md:66`. The counterexample and replacement are in §4 above. Both numbered theorem formulas and their applications survive this correction.

**CORRECT — COMPUTED.** The five deliberately false predictions at `programs/check.py:239–267` failed as intended.

| Test | False prediction | Direct value |
|---|---:|---:|
| \(C_5*K_1,\ q=2\), full support, \(r=3\), extending the split | \(4+1=5\) | 10 |
| \(C_8*K_1,\ q=2\), full support, \(r=4\), keeping only \(q=2\) | 7 | \(7+1=8\) |
| \(K_1*K_1,\ q=1\), full support, \(r=1\), extending the split | 0 | 1 |
| \(C_7*K_1,\ q=2\), dropping the excess | 3 | 4 |
| \(C_5*K_1,\ q=3\), omitting the maximum with zero | 4 | 5 |

**WRONG — PROVED for the cited source's Claim 4.** The column \(167\) survives with coefficient \(+1\) as calculated in §6. The paper's replacement proof does not depend on that claim.

## What I did not check

**OPEN — verification limits.** I did not audit the entire proofs of the cited papers, other versions, journal corrections, the subsequent formal status of the dimension proposal, or the historical search log in line 214. The live issue page was inaccessible through the web tool, so I used the locally cached issue body. I did not execute the shell wrapper, which creates a temporary file in the read-only release directory. I verified the hashes and compared the rerun output in memory. I did not formally mechanize the argument or test arbitrary integer costs by enumeration. The finite computations cover the ranges given above.
