# Referee report on *Equilateral lattice polygons at the largest prime factor*, version 1

> *Editorial note (2026-12-31, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-422](../papers/equilateral-polygons-prime-threshold/paper.md), version 1. The referee worked in a separate session of the same kind of system as the author. The referee and the overlap reviewer each checked all 128 certificates independently. The publication edits received no further referee review. The referee’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This copy adds the publication heading, this note and a final newline where needed. The heading replaces the original heading where present. Progress lines are omitted where present, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `b93b754ba760748fc43733971455e237ca23c09ed5c9c85ff85a4eef6cdce6aa`.

CORRECT

## Results

- **PROVED — CORRECT** (`paper.md`, lines 9, 21–38, 42–62). The paper answers Open Problems 2 and 3 at largest prime factor 29 under the source’s squarefree convention. The lower bound makes 29 the least odd size in each case.
- **COMPUTED — CORRECT** (lines 9, 44–66). All 128 certificates give simple, strictly convex equilateral 29-gons. I independently recovered the vertices, matched each traversal against its convex hull, and verified all 100,224 strict supporting inequalities.
- **PROVED — CORRECT** (lines 68–72). The characterization for arbitrary planar lattices follows from the certificates and the cited results, including the earlier computational range reported in [2, Remark 3.6].
- **PROVED — CORRECT** (lines 11–17, 74–91, 97–109). The three-vector equivalence, the family \(m=pq\) with \(q<p\), and the asymptotic maximum \(p^4/27\) hold. The construction permits subdivided sides, as the source does.
- **COMPUTED — CORRECT** (lines 17, 93–95). Exactly 16 parameters at 29 admit three directed vectors. Of the remaining 112, exactly 97 exceed the arithmetic–geometric mean bound.
- **OPEN — CORRECT as a statement of scope** (lines 19, 119). The paper leaves the universal threshold question for \(p\ge31\) unresolved. The exclusions for three directed vectors give no nonexistence result for polygons with more vectors.

## Source and conventions

**PROVED — CORRECT** (lines 21–27, 113–115). I checked the cited versions of the three papers. Open Problem 2 asks for the largest prime factor of \(m\) as the size, and Problem 3 adds convexity. Section 2 defines \(\Lambda(m)\) for positive squarefree \(m\). It allows repetitions in the ordinary vector criterion, and §3 explicitly counts consecutive copies along a parallelogram side. These passages justify the convention used for the triangular runs. The 29-gons also meet the stricter requirement that all vertices be extreme points. [Mahabaduge, §§2–3 and 5](https://arxiv.org/pdf/2512.07839#page=2)

The squarefree qualification matters. For example, \(m=27\) would give largest prime 3 under a literal extension to nonsquarefree integers. An equilateral triangle is indeed possible there by scaling one in \(\Lambda(3)\), but the paper’s squarefree classification uses \(m=3\). In general, scaling from \(\Lambda(h)\) to \(\Lambda(s^2h)\) preserves the number of edges while the largest prime factor can change. The paper states its domain explicitly.

The cited earlier range is correct. Proposition 3.2 gives \(p<17\), and Remark 3.6 explicitly extends it to \(p<29\). Theorems 1.2–1.3 and Lemmas 2.1–2.3 have the hypotheses and conclusions used in lines 70–72. Corollary 2.15 of [3] gives eventual convex existence for each admissible squarefree parameter, with no threshold of \(p\) in that conclusion. [Iino and Sakiyama, pp. 1–6](https://arxiv.org/pdf/2503.01911#page=6) · [Misawa, Sawa and Špiranec, pp. 10–11](https://arxiv.org/pdf/2611.25516#page=11)

## Lower bound and equality

**PROVED — CORRECT** (lines 29–38). Write a step as \(x+y\sqrt{-m}\). The quotient by a nonzero first step belongs to the same quadratic field by multiplication by the conjugate and division by the squared length. The quotients have absolute value one and sum zero. Clearing both rational coordinates with the least common positive denominator \(N\) gives
\[
X_i^2+mY_i^2=N^2,\qquad (X_1,Y_1)=(N,0),\qquad
\sum X_i=\sum Y_i=0.
\]
If \(r\mid m\) and \(r\mid N\), reduction modulo \(r\) forces \(r\mid X_i\) for every \(i\). Then \(r^2\mid mY_i^2\), so \(v_r(m)=1\) forces \(r\mid Y_i\) for every \(i\). This contradicts minimality of \(N\).

Thus \(X_i\equiv\pm N\bmod r\), with distinct signs since \(m\) is odd and \(N\) is a unit modulo \(r\). Their signed count is a multiple of \(r\) by closure and is nonzero by oddness. Its absolute value is at most \(n\), proving \(n\ge r\). At \(n=p=r\) the only possibilities are \(\pm p\), and the first sign rules out \(-p\). For the supplied rows the same sign argument works directly with the displayed length whenever it is a unit modulo \(r\).

## The 29-gon certificates

**PROVED — CORRECT** (lines 42–44, 55–62). The odd primes below 29 are \(3,5,7,11,13,17,19,23\). Squarefreeness and \(29\equiv1\bmod4\) give exactly the subset products \(q\equiv3\bmod4\) from this list, multiplied by 29. Toggling 3 gives a fixed-point-free pairing with the other residue class. Hence there are \(2^7=128\) parameters.

For each row, the prescribed reverse reflection cancels the vertical sum and doubles the upper horizontal sum. The closing condition is precisely \(N+2\sum X_i=0\). The transformation to physical coordinates has determinant \(\sqrt m>0\). A positive determinant against every nonincident vertex puts those vertices strictly on the left of each directed edge. The intersection of its supporting line with the hull is exactly that segment. Distinct vertices give 29 distinct exposed edges, and a hull of 29 points has at most 29 edges. The segments therefore trace the whole hull once, with every vertex extreme. This also excludes self-intersections and straight angles.

**COMPUTED — CORRECT** (lines 44–64, 119, `programs/polygons.py` lines 7–47, 60–90). My independent program `audit.py` generated the parameter set before reading the supplied checker. It rejected duplicate keys, recovered ordinates by integer square root, and checked the full norm equation on each successive difference of vertices. For each monotone hull chain it removed the last point while the new turn was nonpositive. After rotating the resulting counterclockwise cycle to start at zero, I compared all 29 vertices in order. I also directly tested every indicated determinant.

| Quantity | Independent result |
|---|---:|
| Distinct parameters, all covered | 128 |
| Minimum and maximum \(m\) | 87 and 3,234,846,615 |
| Closed cycles with 29 distinct hull vertices in the stated order | 128 |
| Strict inequalities | \(128\cdot29\cdot27=100,224\) |
| Smallest determinant in lattice coordinates | 1,863,400 |
| Largest listed length | 209,506,579,465,457,859,502 |
| Parameter attaining that length | 646,969,323 |

The minimum occurs at \(m=87,\ i=3,\ j=5\), indexing the horizontal step by zero. It is \(8041\cdot1540-1485\cdot7084=1,863,400\).

**COMPUTED — CORRECT** (lines 46–55). I parsed all 14 printed pairs and matched them to the first record. A complete example is \(m=87,\ N=16016\), with upper steps
\[
\begin{aligned}
&(15668,356),(10738,1274),(8041,1485),(7084,1540),\\
&(5837,1599),(3952,1664),(2618,1694),(791,1715),\\
&(-2834,1690),(-8866,1430),(-9968,1344),(-12172,1116),\\
&(-13013,1001),(-15884,220).
\end{aligned}
\]
Start at zero, take \((16016,0)\), then these pairs in order, then their reflections \((x,-y)\) in reverse order, interpreting each second coordinate in units of \(\sqrt{87}\). The upper abscissas sum to \(-8008\), and all 14 squared norms are \(16016^2\).

**PROVED and COMPUTED — CORRECT** (line 66, `programs/polygons.py` lines 47, 70–80). Modulo \(r\), the horizontal sum is
\[
N+2(14-2k_r)N=(29-4k_r)N.
\]
In \(0\le k_r\le14\), the unique solutions for 19 and 23 are respectively 12 and 13. Their intersection has size between \(12+13-14=11\) and 12. At a common index, \(X_i\equiv-N\bmod437\), and \(X_i\equiv N\bmod29\) makes \(2(N-X_i)/29\) integral. Its residue is \(4N\cdot29^{-1}\bmod437\). The sum is \((28N-2\sum X_i)/29=N\).

I found \(\gcd(m,N)=1\) in all 128 rows. I checked all upper residues at 29, the sign counts at every prime dividing each \(m\), the sum identity, and the common-index residues. The 32 rows divisible by \(19\cdot23\) split into 13 with overlap 11 and 19 with overlap 12.

## Arbitrary planar lattices

**PROVED — CORRECT using [2]** (lines 68–72). On one line, equal-length opposite steps must occur in equal counts for closure. On two distinct lines, linear independence gives this balance on each separately. An odd closed equilateral walk thus uses at least three lines. Taking both signs on three of them gives six distinct equal-length vectors of sum zero. Lemma 2.1 gives a convex hexagon, so Theorem 1.2 gives similarity to an integral lattice \(L'\). Similarity preserves the original odd polygon. Theorem 1.3 gives \(\nu(L')\equiv3\bmod4\), and Lemma 2.2 transfers the 29-gon to \(\Lambda(\nu(L'))\), where the lower bound gives \(p\le29\).

Conversely, at \(p=29\) the verified certificates supply a convex 29-gon. At \(p<29\), Proposition 3.2 with Remark 3.6 supplies a convex \(p\)-gon. Lemma 2.3 then reaches every odd \(k\ge29\), including 29 itself. Theorem 1.3 covers every even \(k\ge30\) in \(L'\). Lemma 2.2 and similarity give the claimed conclusion in the original lattice. The use of the earlier range is explicit and correctly attributed. [Iino and Sakiyama, Theorems 1.2–1.3, Lemmas 2.1–2.3 and Remark 3.6](https://arxiv.org/pdf/2503.01911)

## Three directed vectors

**PROVED — CORRECT** (lines 11–17, 76–83). With three distinct directed vectors \(u,v,w\) and positive multiplicities \(a,b,c\), closure gives \(au+bv+cw=0\). Collinearity forces equal counts of opposite steps and an even total. A parallel pair would force the third onto the same line. Thus the weighted vectors give a nondegenerate triangle, so \(a,b,c<p/2\). The integers \(A=p-2a,\ B=p-2b,\ C=p-2c\) are positive, odd and sum to \(p\).

Divide by \(u\) and write \(v/u=x+y\sqrt{-m}\) with \(x,y\in\mathbb Q,\ y\ne0\). Then \(x^2+my^2=1\) and \(|a+b(v/u)|^2=c^2\), whence \(2abx=D=c^2-a^2-b^2\). Therefore
\[
m(2aby)^2
=4a^2b^2-D^2
=(a+b+c)(a+b-c)(c+a-b)(c-a+b)
=pABC.
\]
At every prime the valuation of the rational square is even. Since \(m\) is squarefree, this identifies \(m=\mathrm{sf}(pABC)\).

**PROVED — CORRECT** (lines 85–91). For the reverse implication all parts lie strictly below \(p\), so \(p\) occurs exactly once and is the largest prime factor. If \(j\) parts are \(3\bmod4\), then \(pABC\equiv(3-2j)(-1)^j\equiv3\bmod4\) for \(j=0,1,2,3\). Removing an odd square preserves this. Set \(T=\sqrt{pABC/m}\) and take the specified half-differences \(a,b,c\). They are positive integers of sum \(p\). In lattice coordinates put
\[
U=(2abc,0),\quad V=(cD,cT),\quad W=(-b(2a^2+D),-bT).
\]
The factorization above gives \(D^2+mT^2=4a^2b^2\), hence \(|U|=|V|=2abc\). Direct substitution gives \(aU+bV=-cW\), and \(U\cdot V=(2abc)^2D/(2ab)\). Consequently
\[
c^2|W|^2=(2abc)^2(a^2+b^2+D)=(2abc)^2c^2.
\]
The vertical coefficients have signs \(0,+,-\), so all three vectors are distinct and the triangle is nondegenerate. Traversing the three runs subdivides its boundary without any crossing or repeated vertex before closure. At \(p=3\) all three counts are one. At \(p>3\) at least one exceeds one, giving a straight angle.

**COMPUTED — CORRECT** (line 93). For \((5,7,17)\) the multiplicities are \((12,11,6)\), \(D=-229,\ T=1,\ m=17255\). The three steps are \((1584,0),(-1374,6),(-649,-11)\), each of squared norm \(2,509,056\). The run endpoints are \((19008,0),(3894,66),(0,0)\).

**COMPUTED — CORRECT** (line 95, `programs/triangles.py` lines 7–65). I enumerated all 378 ordered positive triples of sum 29 against all 128 parameters, using the positive-square test with exact integer reconstruction. Independently, I took the 21 unordered multiplicity triples satisfying the strict triangle inequalities and removed square factors from the four-factor area product. Both gave
\[
\begin{gathered}
87,\ 203,\ 319,\ 435,\ 551,\ 667,\ 1015,\ 1479,\\
1595,\ 2639,\ 3335,\ 5423,\ 5655,\ 11571,\ 17255,\ 20735.
\end{gathered}
\]
The value 87 occurs five times in the unordered enumeration, and 551 occurs twice. Each other value occurs once. Since \(29^4=707281\), the integer upper bound is \(26195\). The 15 excluded values below that bound are
\[
\begin{gathered}
1131,\ 2755,\ 3451,\ 4147,\ 6699,\ 7163,\ 7395,\ 8671,\\
9367,\ 11339,\ 13195,\ 14007,\ 18183,\ 19227,\ 22011.
\end{gathered}
\]
This leaves \(128-16-15=97\) above the bound. The control \((5,3)\) fails because the only odd partition is \(1+1+3\), giving \(m=15\). The other control exceeds the bound.

## Families and asymptotic maximum

**PROVED — CORRECT** (line 99). Admissibility makes \(p,q\) odd with opposite residues modulo 4. Thus \(B=C=(p-q)/2\) are positive odd integers. With \(A=q\), the product is \(pqB^2\), whose squarefree part is \(pq\). This includes \(q=1\) and allows composite squarefree \(q<p\).

**PROVED — CORRECT** (lines 95, 101–109). Write \(M(p)\) for the largest three-vector parameter. The arithmetic–geometric mean inequality gives \(M(p)\le p(p/3)^3\). For fixed \(0<\delta<1/12\), the specified interval has length \(\delta p\), and
\[
p/3<C=p-A-B<(1/3+2\delta)p<p/2.
\]
Odd \(A,B\) give odd \(C\). For each odd prime \(r\), any pair of parts is an affine change of variables with determinant \(\pm1\). Each single square-divisibility condition and each pairwise divisibility condition therefore occupies \(r^2\) of the \(r^4\) residue pairs modulo \(r^2\). The union bound gives survival at least \(1-6/r^2\), including at \(r=3\).

For fixed \(K\), use modulus \(2\prod_{3\le r\le K,\ r\ {\rm prime}} r^2\). Each residue in one coordinate has count equal to interval length divided by that modulus up to an error of at most one. Multiplying and summing over allowed residue pairs gives the stated lower bound with error \(O_K(p)\). The finite products have a common positive lower bound \(c_0\) by convergence of \(\sum_r6/r^2\) and positivity of every factor.

For \(r>K\), a square divisor requires \(r\le\sqrt p\). Fixing one other part gives at most \(p(p/r^2+1)\) choices per affected part. Two divisible parts give at most \((p/r+1)^2\) choices per pair since the third is determined. Summing these bounds over integers and allowing three choices of each type gives
\[
O(p^2/K+p^{3/2}+p\log p).
\]
Choose \(K\) so the \(p^2/K\) contribution is below \(c_0\delta^2p^2/8\), then take \(p\) sufficiently large to absorb the remaining errors. The survivors have \(ABC\) squarefree, and \(p\) divides none of the parts. Thus \(M(p)>(1/3-\delta)^3p^4\). Letting fixed \(\delta\) tend to zero yields \(M(p)\sim p^4/27\). Since \(1/3-\delta>1/4\), the \(p^4/64\) consequence follows.

**COMPUTED — CORRECT** (`programs/triangles.py` lines 59–65). My second program `families.py` used prime-exponent parity and recovered the third vector by exact division from closure. For all 45 odd primes through 199 it checked 12,300 unordered odd partitions and 861 admissible pairs with \(1\le q<p\). All passed.

## Reproduction and attempted failures

**COMPUTED — CORRECT** (lines 64, 66, 95, 119). I ran `run_checks.sh` on a copy in the working folder. All eight checksums passed, both outputs matched the saved files byte for byte, and the script exited successfully. The geometry checker rejected both coverage changes and all 128 instances of each of the four row changes. Its support test skips exactly the two incident indices, including on the closing edge. The scrambling preserves the multiset and closure.

One wording detail is worth clarifying. Line 64 says “invalidating an ordinate”. `programs/polygons.py` line 81 sets the first upper **abscissa** to \(N\), forcing the recovered ordinate to zero. The positive-ordinate test rejects it. This accurately tests the recovery rule. “Forcing an upper ordinate to zero by setting \(X_1=N\)” would describe the mutation exactly.

**PROVED — CORRECT** (line 117, specific issue citation). The linked symmetry issue explicitly discusses both cited lattice papers as contextual readings. [Issue 27151](https://github.com/the-omega-institute/trureturing/issues/27151)

The version dates at lines 3 and 123 precede the search date at line 117. This is an editorial chronology point. The search paragraph can be dated separately as an update. Line 5’s review status also describes the pre-review copy.

## What I did not check

- I did not rerun the earlier \(p<29\) search, verify Maehara’s original journal proofs independently, or audit the full proof of Corollary 2.15 in [3]. I checked the cited statements and their use.
- I did not reproduce the discovery search, its timing, or the authors’ historical hull run. I independently recomputed all 128 hull cycles from the distributed records.
- I did not reconstruct the full search history in line 117, determine optimal side lengths, enumerate arbitrary polygons, or settle the remaining universal threshold question.
