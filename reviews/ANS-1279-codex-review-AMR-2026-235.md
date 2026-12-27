# Independent referee report on *When do vertex orders give the maximum number of excedance polynomials?*, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-235](../papers/vertex-orders-excedance-polynomials/paper.md) in a separate session of the same kind of system as the author. The reviewer found the proof correct, reproduced the finite examples and censuses independently and reran the supplied program. The reviewer’s own verification programs are not included. In this copy the original heading is moved above the verdict and the version reviewed is identified. Operator names use mathop with roman letters. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `64b97edaa6b9f6696c52e27a5d997a0c1d7a7c1f88d314b1da55d2f4cbaf0ce1`.

CORRECT

**PROVED.** The finite criterion, its witness and offset bounds, the scaling corollary, the classification of parallel paths, and both seven-vertex examples are correct. The abstract accurately states their scope.

**COMPUTED.** I reproduced the reported graph and path censuses, both example differences, all 16 Laurent polynomial comparisons, and all eight sets of realizable signed vectors. I also reran the supplied Python program and obtained a byte-for-byte match with the saved log.

## 1. Source, definitions and class count

### CORRECT — PROVED. Question and scope, `paper.md` lines 9–25, 218–219

The source asks for equality with \(N(G)\) for the unweighted polynomial in all three variables. Fixed points count as cycles, and the order comparison is strict. The common sign applies to every cycle in a block, with independent choices across blocks. The manuscript correctly distinguishes this question from the edge-weighted result and from the sufficient condition involving distinct cycle lengths. The second cited work addresses Question 8.3. [Yaqubi and Mirzavaziri, Definition 2.1](https://arxiv.org/pdf/2612.39302v1#page=2), [§6](https://arxiv.org/pdf/2612.39302v1#page=8), [Question 8.4, p. 12](https://arxiv.org/pdf/2612.39302v1#page=12), [He, abstract](https://hexagonmath.org/2612.07173v1).

Theorem 1 gives an effective criterion for each fixed core before its lengths are supplied. The claims about all finite simple graphs follow because suppression also handles components that are cycles, trees or isolated vertices.

### CORRECT — PROVED. Similarity and collisions, lines 27–33

Every acyclic orientation has a topological order. Orientations chosen independently on the blocks combine to an acyclic orientation because every simple cycle is in one block. On a cycle of length \(L\) with circulation \(h\), the number of ascending arcs is \((L+h)/2\). Inverting the long permutation cycles in the reversed blocks therefore preserves the three statistics under the change of order. Transpositions always have one ascending arc. This gives a bijection proving equality within each similarity class.

For a connected block, fix a root. On an arrow \(u\to v\), the distances in line 31 satisfy \(d(u)-1\le d(v)\le d(u)\). The updated sign is \(1\) or \(-1\), and a tight traversal on a shortest path has updated sign \(1\) in its traversal direction. The gradient telescopes on cycles, precluding any directed cycle. Every vertex is now reachable from the root. Conversely, equal circulations imply that the difference of the signs integrates to a potential, since every closed walk splits into cycles and backtracks. This potential is nonincreasing along the first orientation and nondecreasing along the second. Reachability in both makes it constant. In a finite acyclic orientation with a unique source, following predecessors backwards proves the required reachability.

For an independent set \(S\) prescribed to be sources, all incident edges are forced outwards, leaving \(A(F-S)\) choices. Inclusion-exclusion gives the stated recursion. Choosing a colour class and evaluating at zero gives the identical recursion for \((-1)^{|V(F)|}\chi_F(-1)\), with initial value one. For the sole source \(o\), inclusion-exclusion gives
\[
\sum_{\substack{S\ \mathrm{independent}\\o\in S}}
(-1)^{|S|-1}A(B-S)
=(-1)^{|V(B)|-1}[q]\chi_B(q).
\]
Indeed the root colour class identity in line 33 gives the equality after substitution. Expanding the chromatic polynomial over monochromatic edge sets leaves only connected spanning sets in the linear coefficient, giving \(T_B(1,0)\).

Reversal fixes only the zero vector. An odd cycle excludes zero by parity, and orienting from one bipartition class to the other gives zero on every cycle. Thus the involution has zero or one fixed point, giving \(\lceil T_B(1,0)/2\rceil\) orbits. Multiplying over blocks proves the count, including singleton and bridge factors. The empty graph has one class and one polynomial. Consequently \(D<N\) is equivalent to a collision between nonsimilar orders.

## 2. The finite criterion

### CORRECT — PROVED. Core and cycle grouping, lines 37–59

A simple expanded cycle that enters a private internal vertex must continue along its path. Contracting these traversals gives exactly a core cycle, including a loop or digon in the indicated cases. Conversely simplicity of the expansion makes each such lifted cycle have length at least three. Distinct directions remain distinct even for the loop and digon. Disjointness of the lifted cycles is precisely disjointness at core vertices, since path interiors are private.

Cycles sharing an edge belong to the same block. In a two-connected block, subdividing two distinct edges preserves two-connectivity, and two internally disjoint paths between the new vertices form a cycle through both edges after undoing subdivision. Thus cycles in the same block are connected by the stated relation, using a common cycle through one edge from each if necessary. A cycle component gives a single loop. A forest has no possible nonsimilar pair.

### CORRECT — PROVED. Realizability, lines 79–87

A cycle of length \(L\) has signed sum congruent to \(L\) modulo two. Acyclicity excludes \(\pm L\), giving the bound \(L-2\). Integrating the signed path values on the forest and subtracting the resulting gradient leaves exactly the fundamental-cycle coordinates.

Conversely, solve the edge parity equations for potentials along the forest, choosing one initial residue per component. The fundamental-cycle equations give consistency on each chord, including loops. Integer lifts give \(g'\) of the required parity. For either traversal of an edge put
\[
c_{uv}=(\ell_e-g'_{uv})/2.
\]
A directed simple circuit has cost \((\ell(C)-h_a(C))/2\ge1\), except that returning along the same edge costs \(\ell_e>0\). The two traversals of a loop separately satisfy the cycle bound. Decomposition into simple circuits rules out negative closed walks. Integral shortest distances from the added source then give
\[
-\ell_e\le g'_{uv}+2(d(v)-d(u))\le\ell_e.
\]
The middle value \(z_e\) has parity \(\ell_e\), so choose \((\ell_e+z_e)/2\) forward edges along the path. No expanded cycle can be directed because its signed sum is unchanged and strictly below its length in absolute value. A topological order realizes the vector. The argument works independently in disconnected components.

### CORRECT — PROVED. Polynomial identity, lines 59–66 and 89–113

The substitution is injective. The images of \(x,t\) are algebraically independent, and the image of \(xy\) is transcendental over \(\mathbb Q(s,w)\) because \(z+z^{-1}\) is. Also \(x,xy,t\) rationally recover \(x,y,t\).

After division by \((xy)^n\), an \(L\)-cycle with \(a\) ascending arcs contributes
\[
\frac{x t^a}{(xy)^L}
=-s^{L-2}w^{2a-L}\frac{z^L}{(1+q)^L}.
\]
This gives \(u=-q/(1+q)^2\) for a transposition. Fixed points contribute one. The remaining transpositions are exactly a matching. Splitting at an endpoint gives the stated recurrence and, by substitution into it,
\[
F_i=\frac{1-q^{i+1}}{(1-q)(1+q)^i}.
\]

For an unused path of length \(l\), let \(e\) be the number of its two selected end incidences. For \(l\ge3\), multiplying \(u^eF_{l-1-e}\) by \((1-q)(1+q)^{l-1}\) gives
\[
\frac{(-q)^e-(-1)^e q^l}{(1+q)^e}.
\]
At \(l=1\) the unscaled states \(00,10,01,11\) have weights \(1,0,0,u\), and at \(l=2\) they have weights \(1,u,u,0\). Both agree with the formula. In particular the single edge can select both ends in one transposition.

Choosing the second numerator term on \(S\) extracts \((-1)^{|S|}q^{\ell(S)}\). At a free vertex the unselected option contributes \(1+q\), each selected \(S\)-incidence contributes \(-1\), and each selected \(R\)-incidence contributes \(-q\). There is room for one incidence, so a loop contributes two competing choices. At a covered vertex there are no choices. Each used path leaves \((1-q)/(1+q)\) after scaling, and \(|U|=|W|\) cancels all these denominators. The scaling uses exactly \(n=b+\sum_e(\ell_e-1)\) vertex factors. This proves the displayed identity, including the empty collection and isolated vertices.

### CORRECT — PROVED. Pairings, offsets and the example, lines 68–75 and 115–121

A signed copy has exponent triple
\[
(\ell(U)-2k,\ h_a(Q),\ \ell(U)+2\ell(S)+2j).
\]
Equality of first coordinates gives \(\ell(U)-\ell(U')=2(k-k')\). Substitution into equality of third coordinates gives \(\ell(S)-\ell(S')=j'-j-(k-k')\). Both offsets have magnitude at most \(2b\). Vanishing of the difference at each triple is precisely equality of its positive and negative multiplicities, equivalent to a complete pairing. This includes cancellations within one side.

For the eight-vertex example take \((032)(145)\) fixing \(6,7\), and \((0176)(23)\) fixing \(4,5\). The first has \(1+2\) excedances and the second \(2+1\). Both have four cycles and two fixed points, giving \(x^4y^2t^3\) with different numbers of long cycles.

### CORRECT — PROVED. Bounded witnesses and corollary, lines 123–129

Let \(d=2r>0\). Each listed form has coefficients bounded by two in magnitude because the cycles in a collection are vertex-disjoint. The coordinate conditions put the cone in a closed orthant. Its section by the unit \(1\)-norm is a compact polytope, and the section equation is linear on this orthant. At a vertex the tight homogeneous rows have rank \(d-1\). A lower rank would allow a nonzero two-sided perturbation preserving all tight rows and the section equation, while rank \(d\) would force zero. Cofactors of \(d-1\) independent rows give a nonzero integer generator with maximum norm at most \(2^{d-1}(d-1)!\) by determinant expansion.

Splitting along lines in faces expresses the normalized witness as a convex combination of vertices. Affine dependence elimination reduces the number to at most \(d\) since the slice has dimension at most \(d-1\). Rescaling gives generators \(u_i\) with positive coefficients \(\lambda_i\). Replace each coefficient by
\[
\lambda_i-2\big(\lceil\lambda_i/2\rceil-1\big)\in(0,2].
\]
The change is an even integral combination of integral generators. Every zero form stays zero. For each strict form some generator contributes strictly with the correct sign, all others contribute compatibly, and the new coefficients stay positive and never increase. Thus the strict sign persists and the magnitude cannot increase. This preserves both failures of a common block sign, all parity and feasibility tests, and all paired circulation equalities. The new maximum norm is bounded by
\[
2d\,2^{d-1}(d-1)!=2^{2r}(2r)!=B.
\]

Each cycle uses at most \(r\) chords, so its threshold is at most \(2+rB\). Conversely any satisfied conjunction gives two realizable nonsimilar vectors with equal transformed polynomials, hence equal original polynomials. All lists and tests are finite and depend only on the core. Once the thresholds hold automatically, multiplying lengths by an integer \(p>2b\) makes a nonzero subset difference too large to match any offset. Zero differences persist, and cycle parity depends only on the parity of \(p\). The stated lower bound on \(p\) ensures the thresholds. The forest case is immediate.

## 3. Parallel paths

### CORRECT — PROVED. Class count, lines 133–142

Every simple cycle uses one branch in each direction. The only directed-cycle obstruction is a wholly forward branch and a wholly backward branch. Assigning any prescribed number of forward edges on each branch otherwise gives an acyclic orientation.

The signed sums \(s_i-s_j\) determine the forward counts \(p_i\) up to common translation. Translating upwards until the first upper bound is reached gives a unique representative with every count positive, since a zero together with a maximum would be forbidden. Conversely every such representative is feasible. There are \(\prod_i l_i-\prod_i(l_i-1)\) representatives. Reversal fixes precisely the class with all \(s_i\) equal. It exists exactly for common parity, using \(s_i=0\) for even lengths or \(s_i=1\) for odd lengths. Thus
\[
N=\frac{\prod_i l_i-\prod_i(l_i-1)+
\mathbf1_{\text{common parity}}}{2}.
\]

### CORRECT — PROVED. Distinct lengths, lines 144–164 and 168

Every long cycle uses both terminals. Deleting branches \(i,j\) with their terminals leaves independent internal paths of orders \(l_h-1\) on the other branches. The matching-only contribution is order-independent. Dividing the remaining difference by \(x(xy)^n\) yields the equation in lines 153–154.

Writing \(v=(xy)^{-1}\) gives \(y=tv/u\) and \(x=u/(tv^2)\), so separation by \(v^L\) is valid. Dividing by the product of the path matching sums and substituting \(u=-q/(1+q)^2\) removes a common factor \((1-q)^2(1+q)^{L-2}\) for each \(L\). Thus the reduced equation in lines 159–162 follows.

Discard identically zero terms before specializing. For fixed \(L\) the largest remaining length \(M\) occurs in one pair because lengths are distinct and its partner must have length \(L-M<M\). At a primitive \(M\)-th root, multiplication by \(1-q^M\) kills every other term and leaves the selected numerator divided by a nonzero constant. This is an identity over the field with \(t\) indeterminate, so the numerator must be zero. This proves recovery of every labelled distance. Aligning two distinct coordinates at \(0,d\) recovers any other coordinate \(u_0\) from \((u_0^2-(u_0-d)^2+d^2)/(2d)\). The all-equal case has zero sums. Hence similarity follows.

For \((1,2,3,4)\), the complements of the pairs \((1,4),(2,3)\) have matching sums \(F_1F_2=1+u\) and \(F_0F_3=1+2u\), and the count is \(24/2=12\). In \(1,\ldots,k\), exactly \(\lfloor k/2\rfloor\) unordered pairs sum to \(k+1\).

### CORRECT — PROVED. Repetitions and diamond, line 166

Two equal branches of length \(a\ge2\) with forward counts \(1,2\) have coordinates \(2-a,4-a\). Swapping them by an automorphism preserves the polynomial. A third coordinate \(2-b\) distinguishes their distances unless \(b=a-1\). In that case \(b\ge2\) permits changing its count to two, moving it off the midpoint. Positivity excludes a wholly backward branch. If every untouched branch has length one and \(a=2\), simplicity allows just one such branch, giving the diamond.

With the direct edge forward, the diamond has the other two coordinates in \(\{0,2\}\). Reversal followed by translation acts by reflection about one. Its two orbits consist of equal and unequal coordinates. Four moved vertices with \(n-3\) total cycles and \(n-4\) fixed points must constitute one four-cycle. Its two directions contribute \(2t^2\) or \(t+t^3\) to that coefficient. Hence the two classes are distinguished.

## 4. Complete collision examples

### CORRECT — PROVED and COMPUTED. Rigid graph, lines 172–194

The spanning seven-cycle guarantees two-connectivity. Degrees fix \(0,2\), adjacency to \(0\) separates \(1,5\), adjacency to \(5\) fixes \(3\) among the degree-three vertices, and adjacency to \(2\) separates \(4,6\). Independently enumerating all \(7!\) relabellings gave one automorphism.

For chords \(02,03,04,26\) and orders \(0123465,0132456\), I obtained the following changed cycles by summing the signs of consecutive comparisons, including the closing edge.

| Cycle | First \(h\) | Second \(h\) | Induced complement edges |
|---|---:|---:|---|
| 0123 | 2 | 0 | 45, 56 |
| 0234 | 2 | 0 | 56 |
| 0326 | 0 | 2 | 45 |
| 0456 | 0 | 2 | 12, 23 |
| 01234 | 3 | 1 | 56 |
| 03456 | 1 | 3 | 12 |
| 012654 | 2 | 0 | none |
| 026543 | 0 | −2 | none |

Deleting \(0\) leaves a five-cycle with leaf \(1\) at \(2\). There is one path for the pair \(1,2\) and two for each of the other nine neighbour pairs, giving 19 cycles through \(0\) and one avoiding it. The unchanged absolute sums are \(0\) on \(032654\), \(1\) on \(012,023,026,034,02654,04326,23456,0126543\), \(2\) on \(0126,023456\), and \(3\) on \(0123456\).

Each changed complement is a forest. At length four pair \(0123\) with \(0456\) and \(0234\) with \(0326\). At lengths five and six pair the two rows of each length. Each pair exchanges the two directional weights with identical complementary matching sums. All remaining collections have unchanged products after summing over directions. The difference is zero, while \(0123\) rules out similarity. I obtained \((N,D)=(22,21)\).

### CORRECT — PROVED and COMPUTED. Equal single-cycle distributions, lines 196–202

With chords \(02,04\), deleting \(0\) leaves a path. Its four neighbours give six pairs and hence exactly the six cycles listed. In the order \(012,01234,0123456,0234,023456,0456\), the orders \(0136542,0143265\) give
\[
(1,1,-1,0,-2,-2),\qquad (1,-1,-1,-2,-2,0).
\]
The two changed squares exchange \(2t^2\) and \(t+t^3\). Their complements on three vertices have one and two edges respectively. Thus the first polynomial minus the second is
\[
x(2t^2-t-t^3)\big((xy)^3+xt(xy)-(xy)^3-2xt(xy)\big)
=x^3y(t^2-2t^3+t^4).
\]
All cycles contain \(0\), so this exhausts the difference. My coefficient calculation gave exactly these three nonzero coefficients and \((N,D)=(9,9)\).

## 5. Independent finite checks

### CORRECT — COMPUTED. Census and implementation, lines 206–212, `programs/check.py` lines 7–220

I wrote `audit.py` to grow unlabelled graphs by adding a vertex with every possible neighbourhood and identifying all relabellings. Every graph occurs because deleting the last vertex reverses such a step. I tested connectivity after each vertex deletion. I counted \(N\) by signed cycle vectors modulo simultaneous negation on these two-connected graphs. For \(D\) I recursively covered the least available vertex by a fixed point, an incident transposition, or a simple cycle, expanding both directions of every long cycle into an exact coefficient dictionary. This gives each supported permutation once. Cyclic rotation permits fixing vertex zero first.

| Vertices | Two-connected graphs | \(D=N\) | Theta tuples | \(D=N\) for theta tuples |
|---:|---:|---:|---:|---:|
| 4 | 3 | 2 | 1 | 1 |
| 5 | 10 | 2 | 3 | 1 |
| 6 | 56 | 2 | 6 | 1 |
| 7 | — | — | 10 | 2 |
| 8 | — | — | 17 | 4 |

The two winners at each of orders four through six were the cycle and the chord cutting off a triangle. For theta graphs I enumerated nondecreasing lengths with \(3\le k\le7\), \(1\le l_i\le6\), at most one unit length and \(2+\sum_i(l_i-1)\le8\). These bounds follow because all but at most one branch require an internal vertex. All 37 individual \((N,D)\) entries agreed with the saved log. The nine passing tuples were
\[
(1,2,2),\ (1,2,3),\ (1,2,4),\ (1,2,5),\ (1,3,4),\
(1,2,6),\ (1,3,5),\ (2,3,4),\ (1,2,3,4).
\]

The supplied degree-group canonicalization covers every isomorphism because isomorphisms preserve degrees. Its base \(2^{\mathop{\mathrm{bitlength}}\nolimits(n!)}\) exceeds the total number of supported permutations, so no coefficient can carry. The connected spanning sum is valid on every graph for which the census uses it.

### CORRECT — COMPUTED. Core identities and controls, lines 211–214, `programs/check.py` lines 222–351

I wrote `algebra.py` to generate supported permutations by extending partial bijections. On the direct side I expanded each permutation's transformed monomial with its fixed-point and edge factors. On the other side I selected permutations without transpositions to enumerate directed long-cycle collections, including the empty one, recovered their used paths, and expanded every subset polynomial by linear-factor multiplication. I compared the full signed coefficient maps in both specified orders. I also used a breadth-first spanning forest to compare predicted and realized circulation sets, fixing zero first by cyclic rotation.

| System in `identities` | Vertices | Laurent maps agreeing | Signed vectors | Extra relaxed vectors with my forest |
|---:|---:|---:|---:|---:|
| 1 | 6 | 2/2 | 6 | 0 |
| 2 | 7 | 2/2 | 4 | 0 |
| 3 | 8 | 2/2 | 24 | 0 |
| 4 | 6 | 2/2 | 16 | 2 |
| 5 | 7 | 2/2 | 6 | 0 |
| 6 | 6 | 2/2 | 6 | 0 |
| 7 | 5 | 2/2 | 7 | 2 |
| 8 | 8 | 2/2 | 12 | 0 |

The strict sets agreed in every case. The relaxed test keeps strict bounds on the chosen fundamental cycles, so its count can depend on the forest. In system 4 my fundamental lengths were \(4,3,4\), giving only \(3\cdot2\cdot3=18\) candidates before filtering. The supplied forest gave eight extra relaxed vectors, as logged. In system 7 two length-two paths with sums \(2,-2\) and a third with sum zero give fundamental differences of magnitude two against the third path, but the first two form a saturated four-cycle. This explains the failure of the relaxed test.

Counting loops once failed the first identity in natural order. The example in line 75 and the two examples in §4 supply the remaining negative controls. I recomputed all five manifest hashes and ran the supplied Python entry point with assertions enabled, capturing its output in memory. All hashes matched, and the output matched the saved log byte for byte.

## What failed

**COMPUTED.** The deliberately weakened tests failed as reported. The apparent discrepancy in the relaxed count for system 4 was resolved by checking the two different fundamental-cycle bases. I found no counterexample or missing proof step requiring a revision.

## What I did not check

**OPEN.** I did not construct the full forbidden lists, exhaust the cone reduction computationally, determine an optimal witness bound, benchmark large cores, or enumerate all seven-vertex graphs. I checked the cited follow-up's stated scope only. I did not audit its proof, the historical search account in line 221, or the shell wrapper's temporary-file handling.
