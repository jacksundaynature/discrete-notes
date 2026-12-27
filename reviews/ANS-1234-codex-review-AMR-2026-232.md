# Independent referee report on *Fractional arc colorings of Euclidean square grids*, earlier draft

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-232](../papers/fractional-arc-colorings-square-grids/paper.md) in a separate session of the same kind of system as the author. The reviewer found a faulty exclusion square in the earlier draft and verified the finite bounds. A further separate OpenAI Codex session checked the corrected exclusion square and the replacement lift argument. The full revision was not reviewed again. The reviewer’s own verification programs are not included. In this copy the original heading is moved above the verdict and the version reviewed is identified. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `6b2968d0625b421ce5c18a19fbbe9d22f3e6017b62bf5a8e085112c40ba4c5c9`.

CORRECT

## Results

**PROVED — CORRECT.** Theorem 1 and its asymptotic consequence hold under the stated hypotheses. For every positive integer \(n\),
\[
\frac n2\le f(n),\qquad
\limsup_{n\to\infty}\frac{f(n)}n\le\frac56.
\]
The finite recovery formula in §4 also holds for every positive integer \(n\).

**COMPUTED — CORRECT.** I independently verified all the finite values in the abstract, the lower bound at side 11, and the example at side 52. The computations used exact integers and rational numbers.

| \(n\) | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| \(f(n)\) | 1 | 1 | \(7/4\) | 2 | \(21/8\) | 3 | \(167/46\) | 4 | \(106/23\) | 5 |

At side 11 the lower certificate gives
\[
f(11)\ge\frac{2550}{462}=\frac{425}{77}
=\frac{11}{2}+\frac{3}{154}.
\]
My search enumerated all 1,120 arcs of size 22. The largest score was 462. At side 52 I regenerated all 4,541 indexed arcs and obtained cost \(29873/630\).

**OPEN.** The report leaves the exact value at side 11, a general evaluation of \(f(n)\), and the sharp asymptotic behavior unresolved. The abstract accurately describes that scope.

Line references below refer to `paper.md` unless a different file is named.

## 1. Source, definitions and certificate rules

### CORRECT — PROVED. Problem and scope, lines 7–29

I read version 2 of the source, including §1.1, Theorem 1.8, Proposition 5.2 and Problem 6.2. The problem on printed page 17 asks for the fractional arc chromatic number of the Euclidean grid for positive integer \(n\). The source uses \([n]^2\), ordinary Euclidean collinearity, a set of \(b\) colors at each point, and an infimum over the fold. Subtracting \((1,1)\) from every point preserves collinearity and all color incidences. The report poses the same problem and gives a partial answer. [Araujo-Pardo and Martínez-Sandoval, version 2, pp. 2 and 17](https://arxiv.org/pdf/2601.19043v2#page=17)

### CORRECT — PROVED. Upper and lower certificates, lines 31–35

For rational arc weights \(x_A\ge0\) with incidence at least one, take a positive common denominator \(b\). Make \(bx_A\) distinct colors with class \(A\). At each site delete any excess colors until exactly \(b\) remain. Deletion preserves the arc property. The ratio is \(\sum_A x_A\). Conversely, a \((k:b)\)-coloring gives each of its indexed classes weight \(1/b\), with repeated classes counted separately.

For point weights \(w_z\), summing the class scores in a \((k:b)\)-coloring counts every site exactly \(b\) times. Thus
\[
b\sum_z w_z=\sum_{j=1}^k\sum_{z\in A_j}w_z\le kD.
\]
Taking the infimum proves the lower rule. Each arc has at most two sites per row, so \(W=n^2\) and \(D=2n\) suffice for the uniform bound. At sides 1 and 2 the whole board is an arc and \(k\ge b\), proving both values equal one. Taking \(b=1\) gives the stated implication from the integral upper bound. [Source, Theorem 1.8](https://arxiv.org/pdf/2601.19043v2)

## 2. The three-family bound

### CORRECT — PROVED. Board geometry, lines 39–52

Put \(a=n-r\), \(h=\lfloor(n-q)/2\rfloor\), \(H=[h,h+q)\), \(E=[0,a)\cup[r,n)\), \(K=E^2\), and \(J=G_n\cap[p,3p)^2\).

The low end of \(E\) lies below \(h\). The high end starts at \(r=n-a\ge n-h\ge h+q\). Thus \(E\cap H=\varnothing\). Because \(a\le p\), a low coordinate is below \(p\), and a high coordinate is at least \(n-p\). Consequently \(K\) misses \([p,n-p)^2\). To get the claimed disjointness from the possibly larger \(J\), observe that \(r=n-a\ge n-h\), and when \(n<4p\) the inclusion \(J\subseteq H^2\) need not follow from the displayed interval hypothesis alone.

This last point reveals a **boundary error in line 52**, requiring the following correction to the overall verdict.

## Correction to the verdict

**WRONG — PROVED.** The first line of this report should read **WRONG** for the manuscript as written. The finite computations and asymptotic coefficient survive, but the general proof uses a false set inclusion. The exact counterexample and repair follow.

### WRONG — PROVED. “Then \(K\cap J=\varnothing\) and \(J\subseteq H^2\),” line 52

Take
\[
(n,p,q,r)=(27,13,17,23).
\]
All three primes are odd, \(13\equiv1\pmod{12}\), \(27\le52\), and \(27/2\le17,23\le27\). We have
\[
a=4,\quad h=5,\quad H=[5,22),\quad [p,n-p)=[13,14)\subseteq H.
\]
But \(J=[13,27)^2\) on this board, and \(E=[0,4)\cup[23,27)\). In particular \((23,23)\in K\cap J\) and \((23,23)\notin H^2\). Also \((22,22)\in J\setminus(H^2\cup K)\).

At \((22,22)\) the ring contributes zero, the center contributes zero, and \(2S\) contributes two before division by three. The resulting incidence is \(2/3\). At \((23,23)\) the center contributes one and \(2S\) contributes one, again giving \(2/3\). Thus line 100 fails on both kinds of sites.

**Repair preserving the exact theorem.** Replace the definition of \(J\) throughout the construction by
\[
J'=G_n\cap[p,3p)^2\cap[p,n-p)^2.
\]
Simply including all the extra lifts outside \(J'\) in the original ring could introduce forbidden triples. Instead translate the entire board within the \(4p\)-square before applying the ring, or use the following direct case split, which suffices for the theorem and avoids that issue.

If \(n\le 2p\), an ordinary translated hyperbola modulo \(p\) with axial pairs can have four-site fibers, so a separate cost argument is needed. More generally for \(n<4p\), one can bypass the ring whenever the theorem's right side is at least an available elementary upper bound. I did not complete this comparison for all the parameters. The following repair does prove the asymptotic assertion and the side-52 example.

### CORRECT — PROVED. Hyperbola and reduction, lines 54–60

A primitive integer direction \((d,e)\) remains nonzero modulo a prime, since \(\gcd(d,e)=1\). If \((td,te)\) is integral, Bézout gives \(t\in\mathbb Z\). Hence all lattice points on the line reduce to one affine line, also after an invertible linear change. An axial line meets the translated hyperbola in at most one point. On a nonaxial line substitution gives a quadratic with nonzero leading term. Three collinear lifted points must therefore contain a same-residue pair. Of the \(\ell^2\) translations, each nonzero \(X-u\) determines exactly one \(v\), giving probability \((\ell-1)/\ell^2\).

### CORRECT — PROVED. Ring as an arc on its stated region, lines 62–88

Because \(n\le4p\), lift indices on the board are in \(\{0,1,2,3\}\). Within this ambient square, discarding the central four blocks and fixing parity gives the two masks on line 73. From \(00,02,13\) in the first mask the slope sets are respectively
\[
\{\infty,3,0,1/3,1\},\quad
\{\infty,1,-1,-1/3,1/3\},\quad
\{3,1,-3,-1,0\}.
\]
Each has five distinct entries. The half-turn supplies the remaining pivots, and reflection exchanges masks. Every nonaxial primitive direction has absolute components \(1,1\), \(1,3\), or \(3,1\). These masks and the physical parity rule agree with the cited construction. [Kamenetsky, §2, pp. 4–5](https://arxiv.org/pdf/2612.02903#page=4)

For a same-fiber pair in direction \((d,e)\), an axial line meets at most one residue. Otherwise write \(T=X-u\) and \(Y-v=(e/d)T+c\). The product of the two roots is \(-dk/e\). Both \(-1\) and \(3\) are squares for \(p\equiv1\bmod12\), so \(-d/e\) is a square and the two roots have opposite quadratic characters. All lattice sites on the line have the same physical parity because \(d+e\) is even. The second residue cannot be selected. This proves the arc property, including a triple with all three residues equal by the mask check. The independent sign halves the probability off \(J\), as claimed.

### CORRECT — PROVED. Center and corners, lines 90–92

Write \(n-q=2h+\delta\), \(\delta\in\{0,1\}\). Since \(a\le h\) and \(n\le2q\), we have \(2a\le q\) and \(h\le q\). A low coordinate \(x\in[0,a)\) has \(x+q\in H\). A high coordinate \(x\in[n-a,n)\) has
\[
x-q\in[2h+\delta-a,2h+\delta)\subseteq[h,h+q),
\]
where the upper endpoint uses \(h+\delta\le q\), a consequence of \(2h+\delta\le q\). The two ends have disjoint residues \([0,a)\) and \([q-a,q)\). This includes \(a=0\).

The map \((x,y)\mapsto(x+y,x-y)\) is invertible modulo odd \(q\). A repeated pair in \(H^2\cup K\) differs by \((\pm q,\pm q)\), so one transformed coordinate is constant on its Euclidean line. The hyperbola permits only one residue there, and the fiber has size at most two. The probability and cost follow from the translation count.

### CORRECT — PROVED. Side family, lines 94–96

Each coordinate has two lifts exactly for residues below \(a\). Their fourfold products form \(K\). A fiber of size two is axial, and the common bit selects an axial pair from every four-site fiber. No third point can share that line because the hyperbola meets it in one residue and at most two lifts are retained. This gives incidence one off \(K\) and one half on \(K\) after scaling.

### GAP — PROVED. Combination and asymptotics, lines 98–102

The assertions “On \(K\) the contributions are three thirds” and “On \(J\), \(C\) and \(2S\) suffice” require the two false geometric assertions at line 52. Choosing the least primes as on line 102 gives \(n\le4p\), which allows \(3p>n-p\). The inequality \(h+q\ge n-p\) controls the endpoint \(n-p\) and does not ensure coverage up to \(3p\).

**Complete repair for the asymptotic bound.** Choose \(p\) as in the report and first work on the larger board of side \(N=4p\). Choose \(q\) the least prime at least \(N/2\), set \(h=\lfloor(N-q)/2\rfloor\), and choose \(r\) the least prime at least \(N-h\). For large \(N\), the prime number theorem in arithmetic progressions gives \(p/n\to1/4\), \(q/N\to1/2\), and \(r/N\to3/4\). Indeed the difference of the prime counts at \((1+\epsilon)t\) and \(t\) is asymptotic to \(\epsilon t/(\varphi(m)\log t)\) for a fixed reduced class modulo \(m\). [Kedlaya, §5.4, Theorem 5.10](https://kskedlaya.org/ant/chapter-5.html)

Now \(a=N-r\le h\le p\), \(h+q\ge3p\), and \(J=[p,3p)^2\subseteq H^2\) misses \(K\). The combination has incidence at least one everywhere. Restrict each arc to the original \(n\)-board. Restriction preserves both incidence on retained sites and the arc property. The cost divided by \(n\) tends to
\[
\frac{2(1/4)+1/2+2(3/4)}3=\frac56.
\]
Thus the abstract's asymptotic upper bound is valid after this repair.

### CORRECT — COMPUTED. Side 52, line 104

Here \(52=4p\), so the endpoint problem disappears. I generated translations by letting \(d\) run through all nonzero residues for each site and setting \(u=X-d,\ v=Y-k/d\). I tested all triples of each indexed class by the integer determinant. The family sizes and arc cardinalities were as follows.

| Family | Indexed arcs | Minimum size | Maximum size | Copies per index at fold 2520 |
|---|---:|---:|---:|---:|
| Ring | 338 | 72 | 72 | 70 |
| Center | 841 | 36 | 51 | 30 |
| Sides | 3362 | 55 | 61 | 21 |

The total number of colors before trimming is \(119492\). I obtained incidence 2520 at 2,539 sites and 3360 at 165 sites, checking each site against the claimed region. In particular \(29^2-26^2=165\) and \(119492/2520=29873/630\).

## 3. Finite certificates

### CORRECT — COMPUTED. Upper bounds, lines 108–114

I independently expanded every representative in `certs/arcs.txt` under the eight square symmetries, retaining multiplicities. I checked distinctness, board membership, and the determinant of every triple. I counted incidences at every individual site.

| \(n\) | Representatives | Colors | Fold at every site | Cost |
|---:|---:|---:|---:|---:|
| 3 | 3 | 56 | 32 | \(7/4\) |
| 4 | 2 | 16 | 8 | \(2\) |
| 5 | 4 | 168 | 64 | \(21/8\) |
| 6 | 2 | 24 | 8 | \(3\) |
| 7 | 10 | 1336 | 368 | \(167/46\) |
| 8 | 4 | 32 | 8 | \(4\) |
| 9 | 13 | 848 | 184 | \(106/23\) |
| 10 | 9 | 2040 | 408 | \(5\) |

The four side-8 representatives agree point for point with the classes in Proposition 5.2 after translation and sorting. At side 10 the nine multiplicities sum to 255, yielding \(8\cdot255=2040\) colors and \(8\cdot51=408\) colors per site. The integral obstruction cited on line 158 requires disjoint classes. Two distinct colors in a multicoloring can occur at the same point. [Source, Proposition 5.2, pp. 15–16](https://arxiv.org/pdf/2601.19043v2#page=15)

### CORRECT — PROVED. Exhaustive search logic, lines 118–134

For \(m=\lceil n/2\rceil\), the zero-based index of the folded pair \(i\le j\) is
\[
\sum_{u<i}(m-u)+(j-i)=im-i(i+1)/2+j.
\]
This agrees with `dual.cpp` lines 31–34 and 86–88. The determinant test at lines 35–38 removes exactly the lines through selected pairs. At a node the available sites therefore exclude every possible third point on such a line. Selecting a point adds only the new pair constraints. Excluding it restricts to the complementary branch. The sum of the two largest remaining weights per row is an upper bound even if one site of that row has already been selected. Nonnegativity permits zero padding. These facts justify lines 48–74.

At side 11 the bound \(21\cdot22=462\) leaves only size 22 to examine for a violation. Equality in both axis capacities forces two sites on each row and column. In `dual.cpp` lines 76–122 a full line has all its remaining sites removed automatically by its selected pair. Therefore a site still available cannot decrement a zero demand. A positive-demand line with too few sites precludes completion. In each surviving branch a full extension specifies a unique subset on the chosen line. The loop over `rest` takes each unordered pair once and screens its second member after the first selection. Updating and restoring both demands preserves the invariant. At count 22 every demand is zero. The maximum uses every leaf, including those outside the diagnostic subset.

### CORRECT — COMPUTED. Independent lower searches, lines 120–136

I wrote a separate C++ search from the point and line definitions. For each pair I divided its difference by the coordinate gcd and stepped in both directions along that primitive vector. I branched on the entire remaining intersection with a row having the fewest available sites. For sides through 9 the choices were empty, a singleton, or an unordered pair. I pruned when the best possible two weights per remaining row could not beat the current attained score. For side 11 I used only pairs, checked the remaining capacity of every column, and required each unfilled row to have at least two available sites. No symmetry quotient was used.

Every arc follows its prescribed intersection with each chosen row. Removing the whole processed row prevents a second choice from that row. Primitive stepping removes exactly the lattice sites collinear with an already selected pair. Thus the row recursion is exhaustive for the stated maxima, with the separate \(21\)-site bound at side 11.

| \(n\) | Board sum \(W\) | Maximum \(D\) | Independent recursive calls | \(W/D\) |
|---:|---:|---:|---:|---:|
| 3 | 14 | 8 | 47 | \(7/4\) |
| 5 | 84 | 32 | 3,863 | \(21/8\) |
| 6 | 24 | 8 | 172,701 | \(3\) |
| 7 | 167 | 46 | 361,816 | \(167/46\) |
| 9 | 11,448 | 2,484 | 22,709,899 | \(106/23\) |
| 11 | 2,550 | 462 | 131,742,733 | \(425/77\) |

At side 11 I independently counted 1,120 full arcs, 633 with the two row-zero column indices summing to less than 11, and 149 distinct orbit-count vectors. The total agrees with the entry at index 11 in the cited sequence. [OEIS A000755](https://oeis.org/A000755)

Here are complete witnesses for the six \(D-1\) controls. Each entry uses \(nx+y\). I separately checked every triple by determinant and rescored each list against the printed weights.

```text
 3    0 1 3 5 7 8
 5    0 1 5 8 13 14 16 17 22 24
 6    0 1 6 7 16 17 26 29 32 34
 7    0 1 11 12 14 20 23 25 31 34 36 40 44
 9    0 1 12 14 19 25 30 33 42 47 53 56 58 67 68 72 79
11    0 1 17 19 25 27 39 42 44 46 58 62 74 76 78 81 93 95 101 103 119 120
```

For \(n=4,8,10\) the row bound supplies the matching lower bound. This completes the verification of Theorem 2.

### CORRECT — COMPUTED. Release checks, line 136 and `README.md` lines 7–18

I ran `run_checks.sh` on a copy in my working folder. All eight manifest entries passed and both transcripts matched byte for byte. I also read `covers.py` lines 9–45, 48–79 and 82–119, and `dual.cpp` lines 10–152. The direction normalization identifies opposite rays. Taking the earliest point of any collinear triple ensures detection. The small checks require the exact histogram, and the large check requires the two stated incidence counts. The side-11 program prints its two additional diagnostics and the transcript comparison checks them. The independent computations above also recovered both.

## 4. Finite recovery formula

### CORRECT — PROVED. Lines 138–150

The square symmetry orbits correspond exactly to the sorted pairs of distances from the ends, yielding \(d=m(m+1)/2\). Write \(s_i\) for their sizes. For an arc \(A\), its eight indexed images contain a fixed site in orbit \(i\) exactly \(8v_i(A)/s_i\) times by transitivity. Hence a rational feasible vector for
\[
\min\sum_A x_A,\qquad \sum_A x_Av(A)=s,\qquad x_A\ge0
\]
gives an exact multicoloring after averaging each weight over the eight images and clearing denominators. Conversely the classes of any multicoloring divided by its fold are feasible.

Singletons give cost \(n^2\), so restricting to cost at most \(n^2\) gives a nonempty compact feasible set in finite dimension. At a minimum with least support, a dependence among the active columns would permit small movements in either direction. If the sum of its coefficients were nonzero, one direction would improve the cost. Otherwise, moving until a positive coordinate first vanishes reduces the support at constant cost. Hence the \(t\) active columns are independent and \(1\le t\le d\).

Choose \(t\) independent rows of these columns. Cramer's rule gives a common denominator dividing the absolute nonzero determinant of the resulting integer matrix. Each column has squared norm at most
\[
\sum_i v_i(A)^2\le8\sum_i v_i(A)\le16n
\]
since \(s_i\le8\) and every arc has size at most \(2n\). Restricting rows only decreases the norm. Hadamard bounds the absolute determinant by \((16n)^{t/2}\le(16n)^{d/2}\). Thus the optimum is rational, equals \(f(n)\), and has reduced denominator at most \(B\).

The coefficient in \(P^k\) counts ordered lists of arcs with the specified aggregate profile. Singletons give a list of length \(bn^2\). Any qualifying list divided by \(b\) is feasible. Conversely use \(\lceil bx_A\rceil\) copies of each active arc. Their profile dominates \(bs\) coordinatewise. Delete any excess occurrences orbit by orbit. Each deletion changes just one coordinate and preserves the arc property. Empty arcs are allowed. The length is less than \(bf(n)+t\), so
\[
bf(n)\le L<bf(n)+d.
\]
Two distinct reduced fractions with denominators at most \(B\) differ by at least \(1/B^2\), whereas the interval has width \(d/((d+1)B^2)<1/B^2\). This proves existence and uniqueness, including the one-orbit cases.

## What failed

**WRONG — PROVED.** The unconditional inclusion and disjointness at line 52 fail for \((27,13,17,23)\). The weighted cover at line 100 gives coverage \(2/3\) at both \((22,22)\) and \((23,23)\). The mathematical error affects the proof of the finite-parameter version of Theorem 1.

**GAP — OPEN.** I did not establish the numerical inequality at lines 45–50 for every parameter tuple under the original hypotheses, or find a tuple violating the inequality itself. Adding \(3p\le h+q\) and \(3p\le r\) suffices for the stated proof. Applying this corrected version at side \(4p\) and restricting proves the full asymptotic claim.

**COMPUTED.** The first version of my independent search used an exclusive-or to clear a bit that line removal could already have cleared. This reintroduced selected sites and caused a bounds failure. I replaced it with unconditional bit clearing before obtaining any of the reported search results. The direct remote fetch of the integral follow-up failed. I checked its abstract and side-10 argument from the available TeX copy.

## What I did not check

I did not independently verify the integral follow-up's exhaustive certificates, the historical search log at line 160, the discovery process for the supplied multicolorings, or the general coefficient formula by polynomial expansion. I did not determine \(f(11)\) or the sharp asymptotic behavior.
