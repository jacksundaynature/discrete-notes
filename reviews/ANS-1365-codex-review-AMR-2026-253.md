# Independent referee report — Reversible cyclic Steiner quadruple systems of order 4p, earlier draft

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-253](../papers/reversible-cyclic-quadruple-systems/paper.md) in a separate session of the same kind of system as the author. The reviewer found that the draft omitted arithmetic progressions from its description of the packing. A further separate OpenAI Codex session checked the corrected abstract and packing argument. The full revision was not reviewed again. The reviewer’s own verification programs are not included. A title is added above the original verdict. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `bab6e28484828d8892203979a4fe453a5737e760c1ef18db1d209942454cc132`.

CORRECT

## Overall verdict

**PROVED — CORRECT, `paper.md` lines 9 and 180.** The computer-assisted proof establishes the existence of an \(R\)-cyclic Steiner quadruple system of order \(4p\) for every prime \(p\equiv7,11\pmod{12}\), using Liu–Feng, Lemma 4.15. I found one false statement in the abstract about which triples the parallelograms cover. It has a one-sentence correction and does not affect the theorem.

**COMPUTED — CORRECT, lines 89–96 and 182–193.** I independently reproduced both finite exclusions, constructed and checked systems for all 11 reported primes and four additional primes, and developed both supplied certificates. I also reran the three supplied programs. Their outputs agreed byte for byte with the saved files.

**OPEN — CORRECT as a statement of scope, lines 11, 197 and 206.** The proof answers the specified prime family. It leaves the general order question unresolved.

## Claims and proofs

### 1. Source, definitions and quantifiers

**PROVED — CORRECT, lines 9, 15–21.** I checked the question against Liu–Feng, §7, printed page 31. The quoted sentence agrees with the source, including both prime residues. The source allows negation to exchange translation orbits in an \(R\)-cyclic system. Its definition of \(S\)-cyclicity requires each orbit to be preserved individually. Lemma 1.2 and Theorem 1.3 concern \(S\)-cyclicity. The latter excludes the primes here because \(p\) itself is an odd prime divisor outside the allowed classes. Multiplying \(7,11\) modulo 12 by four gives \(4,20\) modulo 24. [Liu–Feng, §§1 and 7](https://arxiv.org/pdf/2610.25951#page=31)

I also checked the second reference. Theorem 14 gives 5,957 isomorphism classes of \(R\)-cyclic systems of order 28. The discussion immediately following it gives the stated necessary residues \(2,4,10,20\pmod{24}\). [Chang et al., Theorem 14 and following discussion](https://wrap.warwick.ac.uk/id/eprint/80062/7/WRAP-classification-cyclic-systems-Holt-2016.pdf)

### 2. The abstract’s packing claim

**PROVED — WRONG as written, line 11.** The sentence “We pack triples of each of four colors by parallelograms, leaving one prescribed affine class per color” omits the arithmetic progressions. The packing lemma at lines 34–39 leaves **two** classes per color, \(H(2)\) and the prescribed non-AP class. Line 116 covers the APs separately.

A counterexample to the literal sentence is \(p=7\). There are \(\binom73=35\) triples in one color. Exactly \(7\cdot3=21\) are APs, since the midpoint is unique and each midpoint admits three unordered nonzero opposite pairs. The other 14 form \(E\). Leaving just \(E\) would require the parallelograms to cover 21 triples exactly once. Every parallelogram with three points of that color has its fourth point in the same color by the equal-sums equation. It therefore covers four monochromatic triples, and \(4\nmid21\). In fact, Section 2 takes the empty packing at this prime.

Replace the sentence with “In each color, antipodal blocks cover the arithmetic progressions, and parallelograms cover all remaining triples except one prescribed affine class.”

### 3. Shapes, graph and packing

**PROVED — CORRECT, lines 25–39.** Normalizing an ordered pair \(x,y\) of the triple sends the third element \(z\) to \((z-x)/(y-x)\). The six permutations give exactly the displayed list. An affine stabilizer injects into the permutations of the triple because two distinct point images determine the affine map. Conversely, a permutation preserving the normalized parameter is realized by that map. Thus a shape of size \(s\) has triple stabilizer of size \(6/s\).

The transposition \(t\mapsto1-t\) fixes \(1/2\), and its conjugates give \(2,-1\). A three-cycle fixes the roots of \(t^2-t+1=0\), precisely the elements of order six for \(p>3\). When present they are interchanged by inversion and form \(E\). All remaining shapes have size six. At \(p=7\), the five parameters split into the three AP parameters and the two in \(E\). For \(p>7\), \(3\) belongs to neither exceptional type since \(3^2-3+1=7\) and \(3\notin\{-1,2,1/2\}\).

**PROVED — CORRECT, lines 41–45.** Among the non-AP parameters inversion has no fixed point. Negating an inverse pair cannot preserve it since this would require \(t^2=-1\) or \(2t=0\). Of the AP parameters, \(-1\) is fixed by inversion and its negative is outside the parameter domain. Only the pair \(\{2,1/2\}\) takes away an incidence from the non-AP graph, at \(H(-2)=H(3)\). This gives the stated degrees with loops counted twice.

Equating \(-t\) to the six normalizations gives the impossible cases \(2t=0\), \(1=0\), \(t^2=-1\), or one of \(t^2\pm t-1=0\). The two roots of \(t^2-t-1=0\) sum to one, and taking reciprocals gives the other equation. Hence all loop incidences are at a single shape when present.

The reflection \(t\mapsto1-t\) gives a representative in \(3,\ldots,(p-1)/2\) for every non-AP shape. Consecutive entries of the list are joined since \(H(-t)=H(t+1)\), and these steps avoid the discarded pair. This proves connectedness, including the single-vertex case at \(p=11\). Removing \(D\) in the 11 case leaves \((p-11)/6\) vertices. Removing \(E\) in the 7 case leaves \((p-7)/6\). Both numbers are even. The separate \(p=7\) construction avoids any need to distinguish \(D\) from \(E\) there.

**PROVED — CORRECT, line 47, using the cut assertion verified below.** Each odd component has a nonempty boundary in the original connected graph because the deleted vertex lies outside it. The degree sum gives odd boundary for a component of ordinary degree-three vertices, and even boundary if it contains \(D\). A component avoiding the exceptional vertices must therefore contribute at least three, one containing \(D\) at least two, and one containing \(J\) at least one. Charging one loss for \(D\) and two for \(J\) is valid even if the charges overlap.

When \(D\) is deleted, \(3b-2\le3|S|+2\). When \(E\) is deleted, \(3b-3\le3|S|+1\). In either case \(b-|S|\le4/3\), and this integer is even because the remaining graph before removing \(S\) has even order. Hence \(b\le|S|\). Removing loops and merging parallel edges preserves the component counts for every \(S\), so Tutte’s theorem applies, including the empty matching.

**PROVED — CORRECT, line 49.** For a matched edge, the faces containing zero and one of \(t,1\) together with \(1+t\) normalize to \(H(-t)\), while \(\{0,1,t\}\) and its reflection have shape \(H(t)\). More explicitly, \(\{0,1,1+t\}\) has parameter \(1+t\), and \(H(1+t)=H(-t)\). The reflection \(x\mapsto1+t-x\) exchanges each pair of faces. The two endpoint shapes are distinct and ordinary. If two developed blocks contain the same triple, precompose one developing map with this reflection if necessary to align the seed faces. Their quotient then stabilizes an ordinary triple and is the identity. The matching gives disjoint coverage across edges.

### 4. The one-edge boundary

**PROVED — CORRECT, lines 53–59.** All vertices of \(L\) have six parameters. Thus \(|Y|=6|L|=2n\) and \(n\equiv3\pmod6\). Excluding the AP shape and \(D=H(-2)\) removes both signs of \(1,2,1/2\) from the union with the negative. Every crossing edge accounts for exactly two parameters on the inside whose negatives are outside. A loop contributes none. The symmetric difference therefore has size four.

I checked the domain, maps and constant in Liu–Feng. Their projective line includes \(0,\infty\), interchanged by inversion, and their two invariances are exactly inversion and \(x\mapsto1-x\). The set here satisfies both on the full line. Lemma 4.15 gives the factor 1000, hence the bound 4000. The extra point at infinity matters for the subsequent \(3999\) bound. [Liu–Feng, Lemma 4.15, pp. 16–17](https://arxiv.org/pdf/2610.25951#page=16)

**PROVED — CORRECT, lines 63–74.** Since \(Y-1=-Y\), four changes of the cyclic indicator give two nonempty maximal runs. A run preserved by \(x\mapsto1-x\) would have a fixed center \(1/2\) or a middle adjacent pair \(\{0,1\}\). Both are excluded. Thus the runs are exchanged and each has length \(n\). Adding their predecessors gives disjoint reflected intervals with no zero. The lower interval begins at \(u\ge3\) because \(1,2\) are absent. Disjointness gives \(2(u+n)<p\), hence \(p\ge2n+7\).

Inversion preserves \((-Y)\setminus Y=\{u,-u-n\}\) and has no fixed point there, giving \(u(u+n)=-1\). The product over the two enlarged intervals is one, since they are jointly inversion invariant and avoid \(\pm1\). In detail, it equals
\[
(-1)^{n+1}\left(\prod_{i=0}^{n}(u+i)\right)^2
=\prod_{i=0}^{n}(u+i)(u+n-i)
=\prod_{i=0}^{n}\bigl(i(n-i)-1\bigr).
\]
The two endpoint factors multiply to one. This verifies the full product in the paper, including its sign.

**PROVED — CORRECT, lines 76–87.** The map \(\phi(z)=1/(z+1)\) bijects \(-Y\) to \(Y\). The vertices in just the domain are the two starts, and those in just the image are the two ends. Every other vertex has one incoming and one outgoing arrow. With \(\iota(z)=-1/z\), the identity \(\iota\phi\iota=\phi^{-1}\) reverses arrows. No vertex is fixed since \(-1\) is a nonsquare. An edge reversed onto itself would require \(1/(z+1)=-1/z\), so \(z=-1/2\), also excluded. A preserved path would have a fixed center vertex or reversed center edge. On a preserved cycle the reversal would act as \(j\mapsto a-j\), with the same obstruction. Consequently the paths are exchanged and cycles paired. Since \(\iota(u)=u+n\), the endpoint of the path from \(u\) must be \(-u\).

The two fixed points of \(\phi\) are distinct over the algebraic closure since the discriminant is 5. No vertex is one of them by the \(J\) exclusion. A power returning a cycle vertex fixes three distinct projective points and is the identity. Thus every cycle has the projective order \(q\) as length. For common path length \(\ell\) and \(c\) pairs of cycles, \(2n=2\ell+2cq\). Hence \(\phi^n(u)=-u\). The displayed matrix power yields
\[
 F_n(u^2+1)+(F_{n-1}+F_{n+1})u=0.
\]
Using \(u^2+1=-nu\) and \(u\ne0\) gives \(2F_{n+1}-(n+1)F_n=0\) in the field. The hypotheses agree with the interval and arithmetic arguments of [Liu–Feng, Lemmas 4.11–4.12](https://arxiv.org/pdf/2610.25951#page=14).

### 5. Exhaustiveness of the computation

**COMPUTED — CORRECT, lines 91–93, `programs/cuts.py`, function `small`.** I used fast doubling for \((F_n,F_{n+1})\). With \(T=|2F_{n+1}-(n+1)F_n|\), I multiplied only the factors \(1\le i\le(n-1)/2\) modulo \(T\), then squared the result since \(i\) and \(n-i\) give identical factors. I computed the gcd with the square minus one and divided out each prime up to \(2n+6\) to exhaustion.

For all **333** lengths \(3,9,\ldots,1995\), \(T>0\) and the residual gcd was one. The first four starting gcds were \(2,46,34,10810\). The paper’s repeated factorial-gcd removal has the same effect, including repeated prime powers. A prime \(p\ge2n+7\) dividing both expressions would survive. The next length is \(2001\), so the split misses no length.

**PROVED — CORRECT, line 94, reduction and bounds.** When \(n>2000\), the spectral bound forces \(p+1-2n=m+1\le4000\). Since \(2n\equiv6\pmod{12}\), \(m\equiv1,5\pmod{12}\). Put \(w=p-2(u+n)=m-2u\). It is positive and odd. The endpoint identity gives \(uw\equiv2\pmod p\), and
\[
1\le uw-2,\qquad uw=u(m-2u)=\frac{m^2}{8}-2(u-m/4)^2\le\frac{m^2}{8}.
\]
Thus the sieve bound and the inclusive endpoints \(u=1999,w=1\) are sufficient. In the supplied sieve, each prime writes itself into every multiple, and any later overwrite is also a prime divisor. Removing every power of the selected prime therefore enumerates each distinct factor once.

**COMPUTED — CORRECT, line 94, `programs/cuts.py`, function `large`.** I enumerated by \(m\), then \(3\le u\le(m-1)/2\), and set \(N=u(m-2u)-2\). Instead of factoring \(N\), I tried every integer
\[
1\le k\le\left\lfloor N/(m+4002)\right\rfloor.
\]
I retained exact divisions \(p=N/k\) with \(p\) prime by Eratosthenes and \(p-m\equiv6\pmod{12}\). These conditions are equivalent to the paper’s filters because \(p\ge m+4002\) and the two allowed \(m\) residues force the corresponding \(p\) residues. Each admissible prime gives a unique quotient.

All **72,973** cases failed inversion invariance. The histogram gives the first positive \(x\) witnessing failure.

| \(x\) | 3 | 4 | 5 | 7 | 8 | 11 | 12 |
|---:|---:|---:|---:|---:|---:|---:|---:|
| Cases | 72,505 | 419 | 24 | 9 | 6 | 4 | 6 |

For example, \(u=3,w=2347,p=7039\) gives \(m=2353,n=2343\) and runs \([4,2346]\), \([4694,7036]\). Here \(12\) belongs to the first run and \(12^{-1}=2933\) lies outside both, since \(12\cdot2933=5\cdot7039+1\). This case requires the upper endpoint of the witness scan.

**COMPUTED — CORRECT, line 96.** For \(p=71\) I formed the two runs as explicit sets. They are invariant under inversion and \(x\mapsto1-x\), the symmetric difference with the negative has size four, and the roots in the set are \(8,62\). The Fibonacci expression is \(110-340=-230\equiv54\pmod{71}\). Thus omitting the loop hypothesis would invalidate this test.

**COMPUTED — CORRECT, independent graph check of lines 41–47.** For all 216 primes \(11\le p\le3000\) with \(p\equiv3\pmod4\), I built the shapes by closing individual parameters under the two generators, retained inverse pairs as incidences, and tested connectivity by deleting each candidate bridge. I preserved parallel edges and counted loops twice. I found 217 bridges. All 217 odd sides met at least one of \(D,E,J\). This finite check supplements the proof above.

### 6. Completion on four colors

**PROVED — CORRECT, lines 100–106.** The Chinese remainder identification gives the claimed cyclic group. Since \(\chi(-1)=-1\), the action includes negation. For the incidence observation, if \(g_1F_1=g_2F_2\) and a block symmetry \(s\) takes \(F_1\) to \(F_2\), then \(g_1^{-1}g_2s\) stabilizes \(F_1\). Triviality implies \(g_1B=g_2B\). Transitivity on the triple orbit supplies existence.

**PROVED — CORRECT, lines 110–118.** Negation has exactly the two fixed points \(0,h\). The invariant triple forces \(h\) as fourth point. Translating gives the two rules in line 116. For an antipodal pair, using its other endpoint changes \(2x-z\) by \(2h=0\), and \(2x-z=z\) would imply \(z\in\{x,x+h\}\). Two distinct AP midpoints would differ by an element killed by three, which is impossible. When the antipodes are AP endpoints \(x\pm a\), their difference gives \(2a=h\), and the pair rule gives \(2(x+a)-x=x+h\). This also handles elements of order four.

For the remaining two-color, one-parity triples, write the colors as \(c,c,c+2\). The completion \(x+y-z\) has color \(c+2\) and equals \(z\) only for an AP. Cross differences are preserved up to sign by the equal-sums relation, so a new cross-antipode would imply an original one. An AP with midpoint of the repeated color would have endpoints with sum \(2c+2\), which is impossible. A midpoint of singleton color would force the two points of that color in the completed block to coincide. The same argument applies with the colors exchanged. Each face therefore recovers the block uniquely.

**PROVED — CORRECT, lines 120–130.** Monochromatic APs have already been covered. The packing covers exactly the other shapes except the selected one. For \(p\equiv11\pmod{12}\) the selected triple has trivial stabilizer. For \(p\equiv7\pmod{12}\), \((\omega^2-1)/(\omega-1)=1+\omega\) is a root of \(t^2-t+1\). The stabilizer has order three, realized by multiplication by \(1,\omega,\omega^2\). These are squares because they have odd order, and they fix the fourth point. A stabilizer of the color-zero triple has zero color translation. Thus all maps to the same missing triple produce one completion in either case. The other faces have mixed parity.

**PROVED — CORRECT, lines 134–147.** Centering the minority point fixes the translation. The odd-colored pair can have equal field coordinates only if it coincides or is antipodal. Since exactly one orientation has square difference, scaling that difference to one is unambiguous. Nonsquare multipliers differ from negation by a square multiplier and induce exactly the stated involution. Equal colors have a unique orientation with normalized color 1. Opposite colors retain the first color under the involution and lose just its fixed index \(m\), the AP case. The two orbit counts are \(p\) and \(p-1\). An element fixing the centered triple fixes zero. If it exchanges the pair, the field difference forces multiplier \(-1\), which would require \(r=-s\). Otherwise it fixes a nonzero difference, hence is the identity.

**PROVED — CORRECT, lines 151–161.** In the 11 case, \(3\) is a square since \(p\equiv-1\pmod{12}\). The indices modulo \(p\) are \(2,2/3\) and \(3/2\) or \(-5/2\), with the last choice determined by \(\chi(2)\). The outer representatives \(2,2(p+1)/3\) are even. Both candidate middle representatives are odd because \(p\equiv3\pmod4\). The lower bound \((p-5)/2>2\) holds for \(p\ge11\), and \((p+3)/2<2(p+1)/3\) holds for \(p>5\). The wraparound gap is odd since \(p\) is odd. At \(p=11\) the actual holes are \(2,3,8\).

In the 7 case the rotation acts transitively on the mixed faces and fixes the fourth point. Changing its color interchanges \(i\) and \(p-1-i\). An endpoint index would put one field entry at the fourth point’s field coordinate zero, which is impossible. In either case the mixed faces have equal majority colors, so they use only A. The incidence argument gives multiplicity one.

**PROVED — CORRECT, lines 165–174.** At the new singleton \(r-s\) in a shift, subtracting it from \(r,s\) gives \(s,2s-r\). Their field difference remains one. The colors are \(1,1\) for A and \(-c,c\) for B. Reflection in the sum \(r\) exchanges the other two faces with these representatives. Each chosen shift pairs distinct valid orbits.

In a transfer, the fourth color is 2. Relative to \(s\), the pair is \(r,-s\). Its square ordering gives \((-1,3),(0,1)\) at \(i=0\) and \((-1,1),(0,3)\) at \(i=p-1\). The index \(-1\) represents 0 in B, giving respectively \(B_{0,3}\) and \(B_{0,1}\). Reflection in the sum \(r+s\) supplies the remaining two faces. In both constructions the reflection is an allowed translated negation, and the two distinct orbits each have transitive face stabilizer action and trivial triple stabilizer.

**PROVED — CORRECT, lines 176–180.** With one odd hole \(k\), the three gaps are \(k,p-1-k,1\), all odd and positive. With one even hole the cyclic gap is \(p\), and the 11 case was checked above. Each gap has an even number of interior vertices, so the stated shifts exhaust A without overlap. For B the two initial vertices are consumed either by the transfers or by the shift starting at \((-1,1)\), equivalent to \((0,1)\). Since \(m\) is odd, the pairs of indices \((1,2),(3,4),\ldots,(m-2,m-1)\) exhaust the rest for both colors. This works at \(p=7\), where \(m=3\). The preceding classes exhaust the triples, and development under the specified group gives both required symmetries.

### 7. Construction checks and examples

**PROVED — CORRECT, line 184.** Recentering at each block point gives exactly the members of its translation orbit through zero, with duplicates removed. Checking pairs of nonzero points in these blocks tests all triples through zero. Translation then tests every triple. Counting point-block incidences gives \(4|\mathcal B|=4p\,r_0\).

**COMPUTED — CORRECT, lines 184–186.** I used a separate construction in cyclic coordinates. I found a matching by selecting the least remaining shape and trying every parameter of that shape against the shape of its negative. I encoded a translated block by the lexicographically least rotation of its four cyclic gaps. Reversing the gaps tests negation. For a gap word of least rotation period \(j\), there are \(j\) distinct placements through zero and \(vj/4\) distinct translates, by counting incidences. I counted the three nonzero pairs in each placement with multiplicity. In every row below all \(\binom{4p-1}{2}\) pairs occurred exactly once.

| \(p\) | A indices used before A shifts | Blocks through zero | Total blocks |
|---:|:---|---:|---:|
| 7 | 0, 1, 6 | 117 | 819 |
| 11 | 2, 3, 8 | 301 | 3,311 |
| 19 | 2 | 925 | 17,575 |
| 23 | 2, 13, 16 | 1,365 | 31,395 |
| 31 | 8 | 2,501 | 77,531 |
| 43 | 16 | 4,845 | 208,335 |
| 47 | 2, 25, 32 | 5,797 | 272,459 |
| 59 | 2, 27, 40 | 9,165 | 540,735 |
| 67 | 12 | 11,837 | 793,079 |
| 71 | 2, 37, 48 | 13,301 | 944,371 |
| 79 | 18 | 16,485 | 1,302,315 |
| 83 | 2, 39, 56 | 18,205 | 1,511,015 |
| 103 | 0, 15, 102 | 28,085 | 2,892,755 |
| 107 | 2, 51, 72 | 30,317 | 3,243,919 |
| 127 | 6 | 42,757 | 5,430,139 |

The extra primes were \(79,83,107,127\). Both transfer cases occurred. At order 28, allowing antipodal cross-pairs gave 861 blocks and maximum multiplicity two. For instance, \(\{0,4,14,18\}\) would compete with \(\{0,4,14,24\}\) for \(\{0,4,14\}\). At order 44, omitting the central B shift left only 843 of 903 pairs through zero. The supplied verifier also rejected deletion and addition of a block at orders 44 and 76.

**COMPUTED — CORRECT, lines 188–193.** I expanded the two seed files directly, counted sorted triples with multiplicities, and checked closure under translation by one and negation. I tested whether the reversed cyclic gap word is a rotation of the original to detect exchanged orbits.

| Order | Seeds | Blocks | Distinct triples | Maximum multiplicity | Delete first seed | Positive branch only |
|---:|---:|---:|---:|---:|---:|---:|
| 44 | 13 | 3,311 | 13,244 | 1 | 12,364 | 10,604 |
| 76 | 23 | 17,575 | 70,300 | 1 | 67,564 | 58,444 |

The last two columns count distinct covered triples. The exchanged-orbit representatives I obtained were \(\{0,1,3,38\}\) and \(\{0,1,3,10\}\), respectively. Their gap words are \((1,2,35,6)\) and \((1,2,7,66)\). In each, the unique 1 is followed by 2 in the original and by a different number in the reversal.

**COMPUTED — Complete independent example at order 28.** For each row below prepend zero, take every multiplier in \(\{\pm1,\pm9,\pm25\}\), and add every translation modulo 28. Retain distinct sets.

```text
1  2 15
1  3 26
1  4 20
1  5 24
1  6 23
1  7  8
1 12 17
2  4 16
2  6  8
2  7 23
7 14 21
```

I independently expanded this list into 819 blocks and compared its face counter with all 3,276 triples. Every count was one. Translation and negation closure follow directly from the development rule. This example exercises the empty field packing, both transfers and the shortest B paths.

**COMPUTED — CORRECT, release files.** I verified all 11 entries of `SHA256SUMS` and ran `cuts.py`, `design.py` and `examples.py` sequentially with assertions enabled and bytecode generation disabled. All three exited successfully and their complete outputs matched `output/cuts.txt`, `output/design.txt` and `output/examples.txt` byte for byte. The independent checks are in `arithmetic.py`, `bridges.py` and `referee.py` in the working folder.

### 8. Projection obstruction

**PROVED — CORRECT, line 197.** Fix three distinct fibers \(A,B,C\), with \(B\) the middle fiber. There are \(v^3\) triples meeting each fiber once. If every completion repeats \(B\), each participating block has type \(ABBC\), accounts for exactly two such triples and consumes one distinct triple of type \(ABB\). Uniqueness forbids sharing that \(ABB\) triple. This would require \(v^3/2\) blocks, while there are only \(v\binom v2=v^2(v-1)/2<v^3/2\) available \(ABB\) triples. The obstruction has exactly the stated repeated-middle-fiber hypothesis.

## What failed

**PROVED — WRONG, line 11 only.** The parallelogram summary fails at \(p=7\) by the count above. The correction is confined to the abstract.

**COMPUTED — Failed controls and referee checks.** The \(p=71\) control defeats the Fibonacci condition when the loop exclusion is removed. The defective designs and incomplete seed developments failed as reported. In my own first enumeration I erroneously restricted the quotient \(k\) to odd values, obtaining only 40,953 candidates. Allowing all positive quotients gave 72,973. My first construction checks also exposed a sign error in my coordinate conversion and an incomplete search using only a single representative per shape. I corrected both and reran the full ranges reported above.

## What I did not check

- **OPEN — External dependency.** I verified the statement, notation and application of Liu–Feng Lemma 4.15. I did not independently establish the underlying spectral gap or audit the full proof of their \(S\)-cyclic classification.
- **OPEN — Historical scope.** I did not reproduce the searches at line 199, assess their coverage, or verify the authorship and review-history statements at line 5.
- **OPEN — Execution scope.** I ran the three programs individually and checked the hashes and outputs directly. I did not invoke `run_checks.sh` in the read-only release, since it creates a temporary directory there. I did not test every Python version or operating system mentioned in the README.
- **OPEN — Further orders and classification.** I did not classify the constructed systems up to isomorphism, settle the general spectrum, or verify a construction for \(4p^2\) or arbitrary products of primes.
