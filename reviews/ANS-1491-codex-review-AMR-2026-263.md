# Independent referee report — Restrictions on extremal pairs in synchronizing Eulerian binary automata, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-263](../papers/eulerian-extremal-pairs/paper.md) in a separate session of the same kind of system as the author. The reviewer found both theorems correct and reproduced the ten-state census. The publication text credits the prior proof of Theorem 2. A further separate OpenAI Codex session checked the revised collision assumptions in Section 4. The full revision was not reviewed again. The reviewer’s own verification programs are not included. The original heading is placed above the verdict and the version reviewed is identified. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `7cb3b2bad84e32963d2c23112cc45080a38bcb0a498794e74378ee3f325ee1f9`.

CORRECT

**PROVED — CORRECT.** Theorems 1 and 2, the dimension and parity arguments, and the odd-order construction hold as stated. The proof covers complements, the smallest admissible orders, and the case in which one first row vanishes. I found no mathematical gap.

**COMPUTED — CORRECT.** I independently reproduced every entry of the ten-state table. The only attaining subsets among the tested sizes had size three, with 454 occurrences. Complementation gives the corresponding size-seven occurrences. The two supplied programs also reproduced both saved logs byte for byte.

**OPEN.** The paper gives necessary conditions for extremal pairs at even order. It leaves unresolved the case satisfying all those conditions and the general coprimality conjecture at arbitrary composite orders.

## 1. Source, definitions and scope

**PROVED — CORRECT.** `paper.md`, lines 9–27 and 189–193. I compared the question with the local v1 text of [Certificates for short extending words in a finite automaton](https://arxiv.org/abs/2609.21603v1), §2, §4, §5.2, pp. 7–8, and Appendix B. The online abstract was inaccessible through the web tool. The local text identifies the version and contains the cited statements and proofs.

The word action, inverse image, strict increase in cardinality, synchronization and total indegree agree with the source. The conjecture after Theorem 4 concerns **binary**, synchronizing, Eulerian automata and equality at \(n-1\). The report preserves all three hypotheses and the equality. Its opening summary and the release README have the same scope as the proofs.

For clarity, let \(A,B,C\) be the targets with respective indegrees \((2,0),(0,2),(1,1)\). Counting the \(n\) edges of each letter gives
\[
2|A|+|C|=2|B|+|C|=n.
\]
Thus \(|A|=|B|=\kappa\), and either letter misses exactly \(\kappa\) targets. This agrees with the source's collision number. For even \(n\) and size two or \(n-2\), the common prime divisors consist precisely of 2. Proposition 1 of the source therefore excludes \(\kappa<2\) and supplies no further exclusion by that inequality.

I also checked the attainment direction quoted on line 15. In the source's \(E(n,k)\), put \(\ell=n-k\). The map \(b\) advances along the tail \(0,\ldots,\ell-1\) and then around the cycle \(\ell,\ldots,n-1\). The map \(a\) fixes everything except \(\ell a=0\). The two exceptional targets are \(0,\ell\), so the automaton is Eulerian. If \(\gcd(k,n)=1\), first move both members of a pair onto the cycle by \(b^\ell\). Rotate the first to phase zero, apply \(a b^\ell\), and the second phase relative to the first advances by \(\ell\bmod k\) until they merge. This works because \(\gcd(\ell,k)=1\). Repeated pair merging synchronizes the automaton.

For \(k\ge3\), balanced sets have equal membership at \(0,\ell\), so their \(a\)-inverse image is unchanged. Balance through depth \(n-3\) therefore amounts to equality of membership at \(0b^t,\ell b^t\) for \(0\le t\le n-3\). This determines the tail from the cycle. On cycle indices it imposes equality along the edges \(j\mapsto j+\nu\bmod k\) for \(0\le j\le k-3\), where \(\nu=n\bmod k\). Removing the other two edges from this single cycle leaves two arcs. For the arc ending at \(k-1\), the indices are \(-1-t\nu\bmod k\) for \(0\le t<e\), where \(1\le e<k\) and \(e\nu=1+hk\). Exactly \(h\) of those indices are in \([0,\nu)\), by counting multiples of \(k\) in the consecutive intervals \([t\nu+1,(t+1)\nu]\). Writing \(n=qk+\nu\), the resulting size is \(qe+h=(en-1)/k\). The complementary size gives the other sign modulo \(n\). For any coprime size \(m\), at least one representative of \(\pm m^{-1}\bmod n\) is at least three for \(n\ge4\), including \(n=4\). This proves the quoted realization using the extension bound below.

## 2. Dimension chains, complementation and parity

**PROVED — CORRECT.** `paper.md`, lines 31–64. I derived the chains from the two indegree identities and checked the indices at both ends.

Let \(M_w(q,r)=[qw=r]\), \(d=\mathbf1_A^T-\mathbf1_B^T\), \(f=\mathbf1_S\), and \(N=n-2\). For every column \(g\),
\[
\mathbf1^TM_ag=\mathbf1^Tg+dg,\qquad
\mathbf1^TM_bg=\mathbf1^Tg-dg.
\]
Thus a first change of inverse-image size gives growth under one prepended letter and shrinkage under the other. Taking complements reverses the changes. This proves equality of the two minimum extension lengths, including the case of no change.

Use the spaces
\[
W_i=\mathop{\mathrm{span}}\nolimits\{\mathbf1,M_wf:|w|\le i\},\qquad
D_i=\mathop{\mathrm{span}}\nolimits\{dM_w:|w|\le i\}.
\]
If a chain stops growing, applying both letters preserves it forever. A reset sends the inverse-image size to zero or \(n\), so some \(dM_wf\) is nonzero. Starting at dimension two, the columns cannot remain in \(\ker d\) through step \(N\) with strict growth at every step. This proves extension within \(n-1\).

At equality the first nonzero pairing occurs at length \(N\). A stationary step through \(N\) in either chain would preclude that first pairing. As \(d\ne0\) and every row has sum zero, the available dimensions force
\[
\dim W_i=i+2,\qquad \dim D_i=i+1\quad(0\le i\le N).
\]
For \(i<N\), concatenation gives orthogonality to \(D_{N-1-i}\), and the dimensions sum to \(n\). Hence \(W_i=D_{N-1-i}^{\perp}\). Conversely, if \(D_N=\mathbf1^\perp\) and a nonconstant indicator annihilates \(D_{N-1}\), the first discrepancy occurs at \(N\). Full row span also makes every proper nonempty subset extendible. Starting with a singleton and successively taking larger inverse images terminates at \(Q\), giving a reset word.

For \(p\mid n,|S|\), work over \(\mathbb F_p\). The initial columns remain independent because \(f\) takes both values zero and one. All generators through \(N\) have sum zero modulo \(p\). Strict growth throughout would give dimension \(n\) in a hyperplane of dimension \(n-1\). Stationarity therefore implies divisibility of every inverse-image size by \(p\). Each one-letter difference has magnitude at most the collision number, since the positive indegree excess and the number of omitted targets are both that number. This recovers the use of Proposition 1.

For an even-order extremal pair, every \(dM_wM_vf\) is even, as a difference of two even sizes. If \(dM_w=e_i^T-e_j^T\) with \(i\ne j\), these pairings lie in \(\{-1,0,1\}\) and must vanish. The row also kills \(\mathbf1\), contradicting \(W_N=\mathbb R^n\). This excludes \(\kappa=1\) using the empty word. At \(\kappa=0\) both maps are permutations and cannot reset.

## 3. Theorem 2, no single fibres

**PROVED — CORRECT.** `paper.md`, lines 66–70. The proof works for every proper nonempty size. Parallel matching edges and the order-two boundary are covered.

Suppose \(C=\varnothing\) and equality holds. Each letter partitions the sources into pairs. Their union as a multigraph is a disjoint union of alternating even cycles, including possible two-edge cycles. The row alternating \(+1,-1\) on one cycle and zero elsewhere kills \(\mathbf1\) and every positive-length inverse-image column, since such a column is constant on the fibres of its first letter. With two or more cycles, the independent alternating rows admit a nonzero combination also killing \(f\), contradicting full column span.

For a single cycle its alternating row must be nonzero on \(f\). Thus \(f\) is independent of the constant and both one-step columns together. Since \(\dim W_1=3\), those three columns span dimension two. The one-step columns each have the original proper nonzero size, so both are nonconstant. An affine dependence between two nonconstant binary columns makes them equal or complementary.

The graph whose edges join \(qa\) to \(qb\) is connected. Consecutive sources around the matching cycle share an endpoint of their corresponding edges, and every doubled target occurs. Equality forces \(f\) constant on this graph. Complementarity forces \(f\) to be the indicator of one bipartition side, contradicting \(df=0\). Equality is therefore impossible. At \(n=2\), the maps \((0,0)\) and \((1,1)\) are Eulerian and synchronizing, and each singleton extends in one letter.

## 4. Theorem 1, extremal pairs at even order

### 4.1. Choice of the first distinguishing row

**PROVED — CORRECT.** `paper.md`, lines 74–102. The distinction between pure columns on \(A\cup B\) and projections onto those coordinates is essential and is used correctly.

By complementation choose the pair. Set \(m=N-1\). All actual inverse images through \(m\) are balanced pairs, hence either crossing \(A,B\) or contained in \(C\). Write \(U_i,V_i\) for their respective spans and \(P=\ker d\) on \(A\cup B\), embedded by zero extension. A label unseen at \(i\ge1\) has both successors unseen at \(i-1\), since a lift of any edge containing a successor would contain the label.

We have \(\kappa\ge2\), \(c>0\), \(W_m=\ker d\). At the first \(j\) with \(P\subset W_j\), subtracting \(\mathbf1_{A\cup B}\in P\) from \(\mathbf1\) gives \(\mathbf1_C\in W_j\). Hence
\[
2\kappa-2\le j\le m,\qquad W_j=P\oplus H,\quad H=W_j\cap\mathbb R^C.
\]
In particular \(j-2\ge0\). Put \(t=N-j\ge1\). Orthogonality gives that \(D_{t-1}\) restricts to multiples of \(d\) on the doubled sides, whereas \(D_t\) contains a word row violating that restriction. Choose it as \(h=rM_a\) after a possible letter swap. It vanishes on \(B\) and is nonzero somewhere on \(A\). The codimension-one identity \(W_{j-1}=W_j\cap\ker h\) follows from the dimension chain. For \(t\ge2\), each nonempty prefix before the last letter vanishes on one doubled side and is proportional to \(d\) on both sides together, hence vanishes on both. Unique predecessors on \(C\) give entries of magnitude at most one by induction. For \(t=1\), \(r=d\).

Projection from \(W_j\) to the doubled sides has rank \(2\kappa-1\), so the preceding rank is at least \(2\kappa-2\). Only the constant can contribute beyond \(U_{j-1}\), giving \(\dim U_{j-1}\ge2\kappa-3\ge1\). Each seen \(A\)-label has zero \(h\)-coordinate since its crossing partner is in \(B\). Thus some \(A\)-label is missing.

### 4.2. Number of missing labels

**PROVED — CORRECT.** `paper.md`, lines 104–116. The two cases exhaust the possibilities.

With \(s\) unseen doubled labels and a crossing edge, balance on the remaining coordinates gives \(\dim U\le2\kappa-s-1\). Thus at most two are missing at \(j-1\). A missing coordinate makes the constant independent of all actual edges at both \(j-2\) and \(j-1\). Consequently
\[
\dim U_{j-1}+\dim V_{j-1}=j=2\kappa-3+\dim H.
\]
Only one dimension is gained between those stages. Projection onto all newly seen coordinates has rank at most one. Every nonzero projected binary edge must therefore have the same support, so all new labels occur together.

If \(h\mathbf1_C=0\), the nonzero entries on \(A\) sum to zero, requiring two missing \(A\)-labels, both with nonzero entries. The rank bound gives \(\dim U_{j-1}=2\kappa-3\), \(V_{j-1}=H\), and all \(C\)-labels are seen. Otherwise \(\mathbf1_C\notin V_{j-1}\), forcing \(\dim U_{j-1}\ge2\kappa-2\). The missing label then gives equality and is the only missing doubled label.

### 4.3. The case \(t=1\)

**PROVED — CORRECT.** `paper.md`, lines 120–126. I checked the zero-span boundary and the exceptional fibre at \(x\).

Here \(j=m\). If \(dM_b\ne0\), the two nonzero images are each independent of \(d\) individually, since each vanishes on one doubled side. Their dependence modulo \(d\) forces \(h=dM_a\) constant on \(A\). A seen crossing edge makes that constant zero, a contradiction. Thus \(dM_b=0\). The \(c\) single \(b\)-fibres use all of \(C\), and each double \(b\)-fibre has one source on each doubled side. In particular \(b:A\to B\) is bijective.

Two missing \(A\)-labels imply at least four missing doubled labels at \(j-2\), so the crossing rank would drop from \(2\kappa-3\) to at most \(2\kappa-5\) if positive. If zero, the crossing edge at \(j-1\) requires \(\kappa\ge3\), giving a drop of at least three. Either contradicts unit growth. With only \(x\) missing, the earlier missing labels include \(x,xb\). The lower bound \(2\kappa-3\ge1\) on the earlier crossing rank makes these exactly the missing labels and leaves \(V_{j-2}=V_{j-1}\).

Write \(h=\alpha e_x^T+z\), with \(z\) on \(C\) and \(z\mathbf1=-\alpha\ne0\). The common \(V\) has dimension \(c-1\) and equals the kernel of \(z\) on \(C\). Lifting its generating edges shows that \(zM_u\) kills it for both letters. On doubled targets the \(b\)-fibres are crossing, and the \(a\)-fibres other than the one at \(x\) are lifts of seen crossing edges through \(j-1\), so all these entries vanish for \(zM_u\).

Since \(xb\) is seen at \(j-1\), a \(b\)-lift sees \(x\) at \(j\). Its crossing edge pairs with \(h\) to give \(\alpha\), even by Section 2 and nonzero of magnitude at most two. Therefore \(\alpha=\pm2\), requiring both \(a\)-sources outside \(C\). This settles the final fibre. Each \(zM_u\) is now supported on \(C\) and proportional to \(z\), with multiplier one by the nonzero sum. A reset would send \(z\) to a single entry of magnitude two, whereas all entries of \(z\) have magnitude at most one. This contradiction excludes \(t=1\).

### 4.4. The case \(t\ge2\)

**PROVED — CORRECT.** `paper.md`, lines 130–142. The proof establishes nonvanishing of both first rows before relying on their common support.

Both first rows vanish on the doubled sides. Each doubled fibre therefore crosses or lies in \(C\). Every missing \(A\)-target has nonzero \(h\)-entry and hence both \(a\)-sources in \(C\), since \(r\) is supported there.

If \(x,y\in A\) are missing, all four successors are unseen at \(j-2\). Neither \(a\)-successor can be \(x\) or \(y\). If a doubled successor occurs, it is newly seen at \(j-1\), consuming the one rank increase in \(U\). All \(C\)-labels were then already seen at \(j-2\). The two \(b\)-successors would be distinct new \(B\)-labels, since a double \(b\)-fibre cannot contain two \(A\)-sources. They cannot occur together in one crossing edge. Thus \(xa,ya\) are distinct new \(C\)-labels, occurring together. Their \(a\)-lift is \(\{x,y\}\), unbalanced at \(j\le m\).

With just \(x\) missing, suppose it remains unseen at \(j\). The missing coordinate in an expression for \(\mathbf1_C\) forces the constant coefficient to be zero, so \(V_j\) sees all of \(C\). Both successors are in \(C\) and new at \(j\), since \(xa\ne x\) by its fibre and \(xb\notin A\). One new edge contains both, even if they coincide, and generates \(W_j\) over \(W_{j-1}\). Its two lifts contain \(x\) and are balanced because \(j+1\le m\). They lie in \(P\subseteq W_j\), making \(W_j\) invariant, a contradiction.

Thus \(x\) is seen at \(j\), and at least one successor first appears at \(j-1\). If one successor is doubled, the loss in crossing rank leaves \(V\) unchanged and permits only one additional missing doubled label at \(j-2\). Both successors would have to be this same doubled target, which cannot receive both letters. Hence both lie in \(C\). Their unique predecessors under the respective letters are \(x\in A\), so both first rows are nonzero. Their dependence modulo \(d\) is actual proportionality because they are supported on \(C\). Their common support \(L\) contains both successors.

The row \(dM_a\) kills all actual edges through \(j-1\), as \(j\le m-1\). Its nonzero entries there are signs, so every new label at \(j-1\) lies in \(L\) by the common-edge argument. For any still unseen \(v\in C\) at \(j-1\), \(vb\) is unseen at \(j-2\), cannot be a newly seen doubled label, and cannot belong to \(L\) because its predecessor is in \(C\). Therefore \(b\) maps the set \(T\) of such labels injectively into itself, hence onto itself. This gives \(T\subseteq C\setminus L\), so both successors of \(x\) appeared at \(j-1\).

Finally \(dM_a\) has zero sum and entries \(\pm1\) on \(L\), and size two would be the forbidden coordinate difference. Thus \(|L|\ge4\) is even. On \(C\), \(h=rM_a\) vanishes on \(L\) and has sum \(-h(x)\ne0\). Consequently \(C\setminus L\) is nonempty and even. If it had two elements, parity of the pairing with \(dM_a\) would force every actual edge through \(m\) to contain both or neither. The constant also equates those coordinates, contradicting \(W_m=\ker d\), which contains either coordinate column separately. Hence \(|C\setminus L|\ge4\). This proves all three necessary conditions and the stated \(n-2\) consequences.

## 5. Odd-order family

**PROVED — CORRECT.** `paper.md`, lines 146–159 and 187. For \(k\ge2\), take \(A_i,B_i\) modulo \(k\) and \(s\), with
\[
A_i a=B_i a=A_i,\quad sa=s,\quad
A_i b=B_{i+1},\quad B_0b=s,\quad sb=B_0,\quad B_i b=B_i\ (i\ne0).
\]
Each \(A_i\) has two \(a\)-sources, each \(B_i\) two \(b\)-sources, and \(s\) one of each. Thus \(\kappa=k=\lfloor n/2\rfloor\).

Put \(E_q=e_q^T-e_s^T\). Directly \(dM_a=0\), \(dM_b=E_{B_0}\). The actions are
\[
E_{B_i}M_a=E_{A_i},\quad E_{A_i}M_a=E_{A_i},\quad
E_{A_i}M_b=E_{B_{i+1}}-E_{B_0},
\]
and \(E_{B_0}M_b=-E_{B_0}\), \(E_{B_i}M_b=E_{B_i}-E_{B_0}\) for \(i\ne0\). These formulas add exactly one difference per step in the order
\[
B_0,A_0,B_1,A_1,\ldots,B_{k-2},A_{k-2},B_{k-1}.
\]
The unused \(A_{k-1}\) coordinate ensures independence from \(d\). Full row span gives synchronization. One step earlier, the orthogonal columns are constant off \(\{A_{k-1},B_{k-1}\}\) and equal on that pair. This proves the claimed uniqueness up to complementation. The word \((ab)^k\) extends that pair because \(dM_{b(ab)^{k-1}}\) pairs to \(1\) with it. The pair \(\{A_0,B_0\}\) is balanced and \(ab\) extends it since \(dM_b\) pairs to \(1\).

**COMPUTED — CORRECT.** My `examples.py` constructed the maps directly and found merging words for successive pairs of current image states. For every \(2\le k\le40\) it verified the degrees, synchronization and both lengths. For \(2\le k\le6\) it checked all proper nonempty subsets and evaluated forward words for both pairs. At the first change the late pair had counts \(1,2^{2k}-2,1\) for sizes \(1,2,3\), and the early pair had \(1,2,1\).

## 6. Ten-state census

**PROVED — CORRECT.** `paper.md`, lines 163–176, and `programs/census.cpp`, lines 16–193. The filters cover every possible attaining subset.

- **Enumeration, lines 103–175.** Fixing the three target classes loses only relabelings. Taking the earliest available equal copy gives one branch per distinct value. The recurrence counts completions by first choice, and the rank sums the disjoint blocks with a smaller first differing digit. The group tests force preservation of all three classes. The assignment at line 161 implements conjugation. Every second map is tried for each surviving first representative. Residual symmetries can repeat occurrences.
- **First filter, lines 51–60.** If both images are nonzero, neither is a multiple of \(d\). In a relation \(\alpha dM_a+\beta dM_b=\gamma d\), both coefficients on the left are nonzero. Restriction to \(A,B\) gives \(\alpha u=\gamma=-\beta v\). On \(C\) this gives \(v dM_a=u dM_b\), with the sign used in the code. When \(u=v=0\) the filter can pass extra tables, which the rank test handles.
- **Growth, lines 61–71.** The images of all earlier generators already belong to the current space. The last original independent word row therefore suffices. Sequential insertion must succeed exactly once. The code retains the original successful image, preserving the word-row norm bound.
- **Arithmetic, lines 22–49 and paper line 174.** A word row is a difference of two nonnegative masses of total \(\kappa\le5\), so its squared norm is at most \(50\). After \(r\) eliminations, the residual is proportional to the bordered minors of order \(r+1\) using the original pivot rows and candidate. This follows by subtracting the unique combination zeroing the pivot columns and expanding in the last row. Dividing by the gcd leaves a primitive vector no larger entrywise in absolute value than the integer minors. Skipped zero factors preserve this bound, and a dependent candidate becomes zero. The possible order-ten determinant is zero by the common zero-sum condition. For orders through nine, \(50^{9/2}<45{,}000{,}000\), and \(2(45{,}000{,}000)^2=4.05\cdot10^{15}<2^{63}-1\). This covers the intermediate subtraction before reduction. The array capacity also suffices.
- **Search, lines 74–101 and 166–174.** Every queued subset has the starting size until the first discrepancy. The two lift sizes sum to twice that size, so testing one detects any first change. A previously visited subset has the same future lifts and was reached no later. The mask range covers every size from one to five, with both size-five complements counted. Full row growth implies synchronization, and the cases \(\kappa=0,1\) are already settled.

**COMPUTED — CORRECT.** My independent `audit.cpp` classified the first functional digraph by rooted predecessor trees attached to directed cycles. Sorting child encodings, minimizing cyclic rotations and sorting components gives an isomorphism invariant that determines the graph. The three classes are recovered from first-map indegrees. I grouped second maps by the primitive direction of \(dM_b\) modulo \(d\), admitting zero against any direction. I then pushed every basis vector at each step and propagated exact-length sets of inverse images, checking both letters for growth. I repeated the computation with signed overflow trapping enabled.

| \(\kappa\) | First representatives | Tables | Passed independent first filter | Unit growth through 8 | Size 1 | Size 2 | Size 3 | Size 4 | Size 5 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | 624 | 566,092,800 | 22,429,440 | 0 | 0 | 0 | 0 | 0 | 0 |
| 3 | 831 | 376,941,600 | 7,614,864 | 758 | 0 | 0 | 454 | 0 | 0 |
| 4 | 377 | 85,503,600 | 2,723,040 | 0 | 0 | 0 | 0 | 0 | 0 |
| 5 | 31 | 3,515,400 | 1,139,400 | 1,980 | 0 | 0 | 0 | 0 | 0 |

The independent first-filter column is additional. All published columns agree with lines 167–170 and the saved census. The noncoprime sizes at ten are \(2,4,5,6,8\), all excluded.

**COMPUTED — CORRECT.** As a separate small-order test, `examples.py` enumerated both labeled maps with the target classes fixed, without quotienting the first map. It checked synchronization by pair merging and searched every subset of size at most half the order in each synchronizing table.

| \(n\) | \(\kappa\) | Tables | Synchronizing | Attaining sizes up to \(n/2\) |
|---:|---:|---:|---:|---|
| 4 | 1 | 144 | 112 | 1 |
| 4 | 2 | 36 | 20 | none |
| 5 | 1 | 3,600 | 3,096 | 1, 2 |
| 5 | 2 | 900 | 832 | 2 |
| 6 | 1 | 129,600 | 107,520 | 1 |
| 6 | 2 | 32,400 | 27,776 | none |
| 6 | 3 | 8,100 | 6,624 | none |

## 7. Explicit examples, controls and reproduction

**COMPUTED — CORRECT.** `paper.md`, lines 178–187, and `programs/check.py`, lines 12–133. On \(Q=\{0,\ldots,9\}\) I used
```text
a = 0 1 2 0 1 2 6 7 8 9
b = 6 7 8 3 4 5 4 5 9 3
```
The total indegrees are all two. The word `bbbabbabbabbbabbabbabbb` sends all ten states to 3. For \(S=\{2,5,8\}\), each of the \(2^i\) words at each \(0\le i\le8\) gives size three. The only exceptions to size three among the 512 words at length nine are

| Word | Inverse image |
|---|---|
| `abbabbabb` | \(\{8,9\}\) |
| `bbbabbabb` | \(\{2,3,8,9\}\) |

The four early controls gave the following extensions.

| Set | Minimum length | Word | Inverse image |
|---|---:|---|---|
| \(\{0,3\}\) | 2 | `bb` | \(\{3,8,9\}\) |
| \(\{0,1,3,4\}\) | 2 | `bb` | \(\{0,3,4,6,8,9\}\) |
| \(\{0,1,3,4,6\}\) | 2 | `bb` | \(\{0,3,4,6,8,9\}\) |
| \(\{0,1,2\}\) | 1 | `a` | \(\{0,1,2,3,4,5\}\) |

Changing the last \(b\)-entry to 4 gives total indegrees one at 3 and three at 4. Replacing \(b\) by \((3,4,5,3,4,5,6,7,8,9)\) restores the degrees but fixes states 6 and 7 under both letters, preventing synchronization.

For the source's ternary example, use \(a=(0,0,2,2)\), \(b=(0,1,3,2)\), \(c=(3,1,1,3)\). Every state has total indegree three. For \(\{0,1\}\), all \(1,3,9\) words at respective lengths \(0,1,2\) give size two. At length three the counts at sizes \(0,2,4\) are \(1,25,1\), and `cbc` pulls the pair back to all four states. In fact `cbc` resets to 1. This confirms why the binary hypothesis matters.

**COMPUTED — CORRECT.** I verified all six SHA-256 manifest entries, ran the supplied Python checks, compiled and ran the supplied C++17 census, and compared both outputs with the release logs using `diff`. Both comparisons exited successfully with no differences. I ran the components separately so all generated files stayed in the assigned working folder.

## What failed

The online source lookup failed. The local v1 text supplied the definitions, conjecture, cited results and appendix proofs needed for the comparison. I found no failed mathematical claim, counterexample, arithmetic overflow or output mismatch in the reviewed release.

## What I did not check

I did not independently authenticate the local extraction against a downloaded arXiv PDF, rerun the source author's full census through nine states, audit the search history in Section 7, or verify the proofs in a formal proof assistant. I did not run the release wrapper in its read-only directory. I checked its commands separately and inspected its cleanup logic. The independent exhaustive computations covered the ranges given above.
