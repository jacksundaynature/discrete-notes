# Referee report on *Minimum distance multiplicity in maximum planar sets with few distances*, version 1

> *Editorial note (2026-12-31, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-427](../papers/minimum-multiplicity-few-distances/paper.md), version 1. The referee worked in a separate session of the same kind of system as the author. The overlap reviewer checked the corrected passages, found one extra entry in a table row and proposed a conditional nine-distance corollary with its proof. Anthropic Claude made both changes; the edited text was not reviewed again. The publication edits received no further referee review. The referee’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This copy adds the publication heading, this note and a final newline where needed. The heading replaces the original heading where present. Progress lines are omitted where present, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `ca0d4911d9caa922df3978ac28d57d22ddf5e056bbd27848de42db04f3f710d8`.

CORRECT

**PROVED — CORRECT overall**, with the standard convention that the lattice radius \(r\) and the cut index \(t\) are integers. I found no gap in the proofs under that convention. **Corollary 6 needs an explicit integer qualifier** because its real-parameter reading is false. At \(r=13,\ t=5/2\), it contradicts Proposition 7. I give the full example below.

**COMPUTED — CORRECT.** Both supplied programs reproduced their saved outputs byte for byte. My independent program reproduced the claimed finite results and tested additional radii, slices, and the stronger multiplicity inequality.

**OPEN.** The paper leaves the unrestricted planar question unresolved from \(m=9\) onward. Its multiplicity-one examples are certified optima inside \(H_r\). Their unrestricted optimality remains unproved.

Line references below are to `paper.md` unless a program is named.

## PROVED — CORRECT. Source, definitions, and summary, lines 9–25

I checked Conjecture 5 on page 4 and the explicit range in §5.2 on page 18. The latter specifies \(m\ge3\) and quantifies over every maximum set. Page 1 distinguishes largest cardinality from maximality under extension. The edge interpretation in §4.2 and the eight-distance row on page 13 agree with unordered pairs. In particular, the eight entries sum to \(171=\binom{19}{2}\). The zero padding in some other rows concerns unused budget. The paper correctly restricts the multiplicity assertion to realized distances and explicitly states its planar scope. [Bao and Yu, version 1](https://arxiv.org/pdf/2509.00880v1)

For two distinct anchors, every other point lies on one of at most \(m^2\) pairs of circles, with at most two intersections per pair. Thus \(G(m)\le2+2m^2\). Equally spaced collinear points give \(F(m)\ge m+1\). If \(G(m)>G(m-1)\), every \(G(m)\)-optimizer realizes exactly \(m\) distances, so \(F(m)=G(m)\) and the optimizers coincide. All the unrestricted positive results in the summary occur at such jumps. The distinction between the two budgets is respected.

## PROVED — CORRECT. Theorem 1, lines 29–64

Deleting a vertex cover of the pairs in \(t\) chosen classes leaves at most \(m-t\) classes. The cover therefore costs at least \(G(m)-G(m-t)\) points. For one class, taking one endpoint of each pair gives \(\mu_X(s)\ge\Delta_m\).

For the lower bound, let \(B(x)\) count the positive sums of two squares up to \(x\). The cited asymptotic is \(B(x)\sim Kx/\sqrt{\log x}\), with \(K=0.764223\ldots\). A disk of diameter \(\sqrt{x}\) has \(\pi x/4+O(\sqrt{x}+1)\) integer points by the unit-square inclusions in line 43. All positive squared distances are counted by \(B(x)\). For the stated \(x=(1-\epsilon)M\sqrt{\log M}/K\), we have \(\log x\sim\log M\), hence \(B(x)\sim(1-\epsilon)M<M\) eventually. Taking the lower limit and then letting \(\epsilon\downarrow0\) gives the claimed coefficient \(\pi/(4K)\). [Landau–Ramanujan counting theorem](https://mathworld.wolfram.com/Landau-RamanujanConstant.html)

For the upper bound on a jump, each diameter endpoint is exposed by the tangent to its opposite endpoint’s enclosing disk. Three collinear exposed points are impossible because the middle one is a convex combination of the others. Thus each pair has at most two diameter endpoints on its perpendicular bisector. If the populations of the radii around an endpoint are \(n_i\), padding with zeros to length \(m\) gives
\[
\sum_i\binom{n_i}{2}\ge\frac12\left(\frac{(n-1)^2}{m}-(n-1)\right).
\]
Counting over the \(u\) endpoints gives the displayed inequality on lines 51–54. As \(n\ge2m+1\), division is valid and
\[
\Delta_m\le u\le\frac{2m(n-1)}{n-m}<4m.
\]
Deleting all endpoints also works if the remainder is empty.

Summation by parts gives the stated term \(-G(0)\). The lower bound contributes \(\pi/(6K)\) in units of \((\log M)^{3/2}\). Outside \(I\), bounding the jump by \(3+\sqrt{\log j}/4\) gives leading coefficient \(1/6\). Dividing the difference by four gives exactly \((\pi/K-1)/24\). Finally, a maximizing index for \(G(j)-j\sqrt{\log M}/4\) escapes every fixed finite set because its value at \(M\) tends to infinity. Comparison with every \(m-t\) gives the simultaneous bound, including \(t=m\). The abstract’s quantifiers follow.

## PROVED — CORRECT. Theorem 2, lines 68–105

I checked the small classification directly against Erdős–Fishburn, Theorem 1 and Figure 1. The theorem uses **exactly** \(k\) distances. Its values through four are strictly increasing, including \(g(1)=3\), so they also give the required at-most bounds. The three nonregular configurations at four distances give an upper bound of four types including \(R_9\). The paper exhibits four distinct types, which suffices without matching each drawing individually. [Erdős and Fishburn, pp. 115–117](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Erdos2.pdf)

The other classification input uses **at most** seven distances. Theorem 1 gives the bound 16 and the two stated configurations. Theorem 28 gives one 12-point five-distance type, three 13-point six-distance types, and no larger sets at the respective budgets. The coordinates of \(E_1,E_2\) agree with the source. [Amit and Claude, version 3, Theorems 1 and 28](https://hexagonmath.org/pdf/2610.00534v3)

For the odd regular polygons each chord step occurs once per vertex in unordered pairs. For \(R_{12}^{+}\), step six gives six diameters, step two gains twelve radii, and each other step gives twelve pairs. For \(T\), set \(a=(\sqrt3-1)/2,\ b=-(\sqrt3+1)/2\). The three within-triangle squared lengths are \(3,3a^2,3b^2\). The three same-ray cross lengths squared are those same values in a different order, since
\[
(a-b)^2=3,\quad (1-a)^2=3a^2,\quad (1-b)^2=3b^2.
\]
All three different-ray cross values equal \(3/2\). The multiplicities are therefore \(6,6,6,18\).

The independent lattice counts below distinguish every remaining tie up to seven distances. The 19-point \(H_2\) gives \(G(8)-G(7)\ge3\). Neither the exact value of \(G(8)\) nor a classification of its optimizers is required.

## PROVED — CORRECT. Proposition 3, lines 107–115

The nine-distance witness has 21 points by the count below. Deleting one endpoint per pair of a class of size at most two leaves at least 19 points and at most eight distances. Since \(G(7)=16\), exactly eight remain.

Suppose a normalized copy of \(E_1\) or \(E_2\) occurs. For any additional point \(p\), the exceptional circle meets each ring of \(J\) at most twice because \(p\ne0\). If the origin is ordinary, at least four ordinary unit vertices include consecutive ones. If the origin is exceptional, two exceptional unit vertices cannot be opposite, since a circle meets a line at most twice. At angular separation \(120^\circ\), the circumcenter of the three exceptional points is their intermediate unit vertex, already occupied. Adjacent exceptional vertices leave three intact unit edges. With at most one exceptional vertex there are at least four. The outward third vertices of these edges are distinct on the outer ring, so one triangle has all three values ordinary.

Normalize that triangle by a lattice isometry. Subtracting its integer squared distances gives \(2x+y,x+2y\in\mathbb Z\). Thus \(i=3x,j=3y\) are integers and \(9\mid i^2+ij+j^2\). Modulo three this form equals \((i-j)^2\). Substitution of \(i=j+3u\) then gives \(3\mid j\) and \(3\mid i\).

For an exterior lattice point in the stated sector, the first two squared lengths at \(y<0\) are
\[
Q(x,y)+3x+3,\qquad Q(x,y)+3x+3y+3.
\]
Their difference is \(-3y\), and minimizing on \([-x/2,0]\) gives the bounds in line 115. At \(x=3\) these are \(75/4\) and \(75/4\), both above 13. For \(y=0\) the two displayed lengths are distinct and at least 16. Thus every point of the eight-distance subset belongs to \(H_2\), forcing equality by size. A further point would again be a lattice point. Its squared distances to \((-2,j)\), \(j=0,1,2\), are all at least \(75/4>16\) and cannot all coincide. This precludes a nine-distance extension.

## PROVED — CORRECT. Lemma 4, lines 119–125

In each homogeneous degree, elimination gives as many available leading indices as the dimension of the subspace. Summing the deficiencies over all degrees therefore counts precisely the missing monomials in the original coordinates. Averaging under interchange sends each monomial to its orbit average. Distinct orbits have disjoint supports, so the image codimension counts exactly the types missing in both orders, including each diagonal once.

Fix \(i\). For a proposed \(z^p w^{2i}\), the \(p+1\) splits use each left exponent and each right exponent once on the two index-\(i\) lines. Blocking all splits requires at least \(p+1\) holes counted with their side. Otherwise a product has nonzero leading term \(z^p w^{2i}\), which survives averaging. At most \(\alpha_i+\beta_i\) exponents fail on this even line. Summing proves the bound. This reasoning works degree by degree and requires no closure of either exponent set under addition.

## PROVED — CORRECT. Theorem 5, lines 129–166

I checked the stronger shortfall estimate on lines 158–166. It implies both conclusions of the theorem.

For a normalized displacement write \(s=a+b\). When \(a\ge r,\ b\ge1\), the two start rows give \(2r+1\) different directed translations. The bound \(a-b\le r-1\) ensures the extra row fits. Each hole destroys at most two translations, leaving at least \(2r+1-2(r-1)=3\). When \(a\ge r,\ b=0\), normalization forces \(a=r\). The three opposite-side matchings have different directions and a vertex lies on at most two sides. At least \(3(r+1)-2(r-1)=r+5\) pairs remain. For \(a<r,\ s\ge r\), both offsets are positive and
\[
(a+1)(b+1)-2s=(a-1)(b-1)\ge0.
\]
At least \(2r-h\ge r+1\ge3\) pairs remain.

For \(s<r\), each split of \(a,b\) gives an edge of the corner matching. The three cyclic copies form a matching together. Conflicting signs exclude overlap, and sharing a designated sign would require two components of the other sign with absolute sum at least \(2r-s>r\). Thus a class having \(u\le2\) survivors satisfies
\[
3(s+1)\le3(a+1)(b+1)\le h+u.
\]
All its splits lie within depth \(L=\lfloor(h+2)/3\rfloor-1<r/2\). The six depth regions are disjoint, with empty regions allowed. A class represented in one opposite pair uses an edge belonging to that pair alone. Consequently at least \(3-u\) opposite pairs lack both orientations of its chosen type. Distinct lengths choose distinct types, even if a length has several representations. Applying Lemma 4 in all three pairs gives
\[
3k+\sum_{\lambda\in D(X)}(3-\mu_X(\lambda))_+\le h.
\]
This covers \(h=0\), \(h=r-1\), and diagonal types.

## PROVED — CORRECT. Corollary 6, lines 168–178, for integer \(t\ge0\)

The two depths \(p=\lfloor t/2\rfloor,\ q=\lceil t/2\rceil\) give
\[
\binom{p+1}{2}+\binom{q+1}{2}
=\sum_{s=0}^{t-1}(1+\lfloor s/2\rfloor)
=\lfloor(t+1)^2/4\rfloor.
\]
An intact split would have depth at least \(p+q=t\). At each smaller depth the product \(ab\) strictly distinguishes the unordered splits. The next interval’s upper endpoint minus the current lower endpoint is \((s+1)^2-2r<0\) for \(s<t\). The deeper upper bound through \(s=r\) decreases. On the cut square it is at most \(3r^2\) by convexity, and for \(a\ge r\) the same bound follows from the two nonnegative components being at most \(r\). This excludes all collisions with the deleted lengths.

Any competitor of at least the constructed size has \(h\le3k_t<r\) and must lose at least \(k_t\) classes. Theorem 5 forces equality in both inequalities and the multiplicity conclusion. For \(t=0\) the whole hexagon is the unique optimizer.

**PROVED — WRONG if \(t\) ranges over reals.** Line 168 says “for \(t\ge0\).” Take \(t=5/2,\ r=13\). Then \(k_t=\lfloor49/16\rfloor=3\) and \(9<13\). The formula would give \(547-9=538\) points at budget \(172-3=169\). Proposition 7 gives exactly 535, with minimum multiplicity one possible. The proof on line 170 uses \(\lfloor t/2\rfloor+\lceil t/2\rceil=t\), which fails here. Write \(t\in\mathbb Z_{\ge0}\) on line 168 and \(r\in\mathbb Z_{\ge1}\) on line 129. The indexing, split sum, and computations all indicate this intended convention.

## PROVED — CORRECT. Proposition 7, lines 180–184

If at least three classes disappear with \(h\le11\), one opposite pair has at most three holes. Each missing type there requires \((a+1)(b+1)\le3\), so all three types \(00,10,20\) would be required. The two axial depth-two matchings have six edges altogether. Only the two origins can hit two edges each, and a third hole hits at most one more. Thus at least twelve holes are necessary. For at most eleven holes the only possible losses are zero, one, or two, and Corollary 6 attains each at cost \(3k\). A planar maximizer in this range must attain that cost.

For an explicit twelve-hole example, use the charts of lines 141–146 and their cyclic rotations. In two opposite pairs take hole sets
\[
\big(\{00\},\{00,10,01\}\big),
\]
and in the third take
\[
\big(\{00,10\},\{00,01\}\big),
\]
where \(ij=(i,j)\). Both origins are gone in every pair. Each axial depth-two split either uses an origin or two equal unit indices, one of which is deleted. For type \(11\) the only surviving split is \(01+10\) in the third pair. Its squared length is \((2r-1)^2\). Separation through depth three follows from \(2r>9\). A further loss would have depth at most three since \(3(s+1)\le12\). Type \(21\) needs six holes in each pair, and type \(30\) survives as \(10+20\) in an ordinary pair. Exactly the squared lengths \(4r^2,4r^2-2r+1,4r^2-4r+4\) disappear. This proves the claimed tie and its scope.

## PROVED — CORRECT. Proposition 8, lines 188–200

For a sum-zero displacement \(v\), the positive and negative totals both equal \(l=\max|v_i|\). Translating the allowed start intervals leaves widths \(A_i-|v_i|\) and required sum \(s-l\), yielding exactly the stated feasibility criterion.

For \(A>B\), \(B+C>A\) and \(s\le A+C\) ensure the added point fits in its first and third components. If the old second coordinate is positive, the three magnitudes are at most \(B\). If it is zero, the first and third old coordinates exceed the proposed ones by positive integers summing to \(B+1\), so each is at most \(B\). In either case the smallest magnitude is at most \(\lfloor A/2\rfloor\). Assign it to width \(C\), the largest to \(A\), and the other to \(B\). The displacement criterion supplies the old length.

For \(A=B\), the same permutation works for every \(l\le A\). If \(C<A\), the layer \(z=C+1\) is feasible since \(0\le s-C-1\le2A\). With all widths equal, two simultaneous upper-bound violations are impossible at these levels. Inclusion-exclusion gives the displayed count and forward difference \(3A-2s-1\), positive before \(\lfloor3A/2\rfloor\). Cycling has order three, so a fixed unordered pair would consist of two fixed points. There is at most one. Every distance class therefore has cardinality divisible by three. Filling a subset already realizing the whole spectrum preserves its budget.

## COMPUTED — CORRECT. Programs, saved results, and controls, lines 202–208

I wrote `audit.py` from the definitions. I encoded each occupied site by one bit at \(x-x_{\min}+(2w+1)(y-y_{\min})\), with \(w=x_{\max}-x_{\min}\). For each displacement with positive second component, or zero second component and positive first component, I counted the intersection with the shifted mask. The stride prevents different displacements in the enumerated range from sharing a shift. Each histogram summed to \(\binom{|X|}{2}\).

The independent multiplicities in increasing squared-length order were as follows.

| Set | Points | Multiplicities |
|---|---:|---|
| \(H_1\) | 7 | 12, 6, 3 |
| \(P_1\) | 9 | 16, 9, 7, 4 |
| \(P_2\) | 9 | 15, 9, 6, 6 |
| \(P\) | 12 | 24, 15, 12, 12, 3 |
| \(J\) | 13 | 24, 18, 15, 12, 6, 3 |
| \(E_1\) | 16 | 33, 24, 20, 24, 9, 12, 4, 6 |
| \(E_2\) | 16 | 33, 24, 18, 24, 9, 6, 6 |
| \(H_2\) | 19 | 42, 30, 27, 36, 12, 9, 12, 3 |
| Nine-distance witness | 21 | 45, 36, 30, 42, 18, 9, 18, 6, 6 |

- I tested all \(1,20,704,37882\) deletion patterns respectively for \(r=1,2,3,4\) and \(h<r\). Each satisfied the full shortfall inequality. Exactly eight three-hole patterns at \(r=4\) lost one class.
- I tested all admissible positive integer \(t\) for \(r=4,7,13,18,25,31,37,50\). The largest tested \(t\) was respectively \(1,2,3,3,4,5,6,7\). Each cut had minimum multiplicity six. The twelve-hole construction had exactly the claimed losses and a unique singleton class at every listed radius from 13 onward.
- I tested all 834 admissible slices through \(A=16\), extending to 1,870 through \(A=20\). I checked the comparison sizes and complete distance sets, and divisibility by three in the central equal-width cases.
- I checked all \(512^2\) ordered pairs of hole sets in \(\{0,1,2\}^2\) by combining the sumset with its transpose and counting diagonal gaps once. Every target with a coordinate at least six splits into two points outside the hole square by allocating three on that axis to one summand and the rest to the other.
- Within \(H_{60}\), the points extending either \(E_i\) by at most one new length were precisely its three missing \(H_2\) corners. No point outside \(H_2\) in that search extended \(H_2\) by at most one length.
- Deleting \((2,0)\), then also \((0,2)\), from \(H_2\) left eight classes with diameter counts two and one. Taking \(U=V=\mathbb N_0^2\setminus\{(0,0)\}\) leaves exactly the ordered gaps \(00,10,01\), since every total degree at least two splits into two positive degrees.

I checked `pairs.py` lines 7–100 and `rows.py` lines 6–119 against their stated ranges. The row shift bound covers all tested points since \(|2x+y|\le2r\) on \(H_r\), hence differences have magnitude at most \(124\) through \(r=31\). The pair-count identity also detects omitted pairs. The loop through \(t=9\) covers every admissible integer at the release radii because \(3k_6=36>31\). All seven SHA-256 entries matched. Sequential execution with assertions enabled reproduced both output files exactly, including the ten tight sumset cases. All 31 common output lines agreed.

## What failed and what I did not check

**COMPUTED.** My first implementation interchanged the two offsets a second time at the opposite corner. At \(r=13\) this removed squared length 625 and retained 628. Correcting my chart to follow lines 141–146 gave the claimed unique pair at 625. The supplied programs use the correct orientation. The environment rejected priority changes and two attempted resource-limit settings. The successful runs used one process at a time, with reported peak resident memory below 16 MB and elapsed time below five minutes each.

**OPEN.** I checked the cited theorem statements and their application. I did not reprove the external classifications, rerun their certificate searches, or independently prove Landau’s asymptotic. I did not repeat the search history on line 217, establish unrestricted optimality of the twelve-hole sets, or settle the planar conjecture for every \(m\ge9\).
