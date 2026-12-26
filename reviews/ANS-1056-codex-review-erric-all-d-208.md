# ANS-1056: review of a working note for AMR-2026-208 (error-correcting identifying codes, every degree)

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a working note in English with the construction, the certificate and the programs of [AMR-2026-208](../papers/error-correcting-identifying-codes-every-degree/paper.md); the line numbers refer to that note, which is not published. The corrections it asks for were made afterwards. `full3.py` and `ctl_cert.py` are now called `graphs.py` and `controls.py`. The programs of the reviewer are not included. In this copy the title is replaced, and two internal file names are replaced by descriptions. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `08d4dd541f34008d578f743ce726473667137d4d466d306273e7ad0cdd0ec065`.

**Verdict — The theorem and corollary are CORRECT, with one necessary correction to Lemma 2.** I withdraw no theorem or corollary. The assertion in line 80 of the working note that every short set fits in “an arc of fewer than \(D\) consecutive detectors” is **WRONG** as written. Replace it by “an arc of at most \(D\) consecutive detectors.” The checker verifies this corrected bound, and the proof needs only cyclic distances strictly less than \(D\). There is also a minor omission in the stated scope of the degree-sequence argument in Lemma 1.

Line references below are to the frozen working note and `src/check_cert.py` unless otherwise indicated. I read the corrections in lines 3–8 of the exploration log. I use \(L(d)\) in the sense of AMR-2026-094, including its small-degree exceptions.

| Item | Verdict | Basis |
|---|---|---|
| 1. Lemma 1, conditions (a)–(d) and completion | **CORRECT** | **PROVED** below, including the small-degree qualification |
| 2. Lemma 2, arc bound at line 80 | **WRONG** | **PROVED** counterexample and repair below |
| 2. Extension by whole periods, lines 83–99 | **CORRECT** with the repaired bound | **PROVED** from the finite checks |
| 3. Langford construction and all twelve classes | **CORRECT** | **PROVED** using the quoted perfect-sequence theorem |
| 4. Certificate and checker | **CORRECT** for the repaired lemma and supplied data | **PROVED** by code inspection and **COMPUTED** independently |
| 5. Separation, slack, deletion and enlargement | **CORRECT** | **PROVED** |
| 6. Independent whole-graph test | **CORRECT** for the instance tested | **COMPUTED** at \(d=124,\ n=10592\) |

## 1. Lemma 1 and the definition of ERR:IC

**CORRECT — PROVED.** Lines 21–48. The definition in AMR-2026-079 v2, lines 15–20, requires closed traces of size at least three and symmetric differences of size at least three. For sizes \(a,b\), the allowed intersection is at most \(\lfloor(a+b-3)/2\rfloor\). This gives exactly the following bounds.

| Sizes | Maximum intersection | Minimum symmetric difference under that bound |
|---|---:|---:|
| \(3,3\) | 1 | 4 |
| \(3,4\) | 2 | 3 |
| \(4,4\) | 2 | 4 |

Condition (a) covers two outside vertices. For a triple and a detector, (b) gives the first row and (c) gives the second. For a 4-set and a detector, (d) gives the second and third rows. In particular, forbidding containment of the entire middle-vertex neighbourhood in a 4-set suffices. The equalities on line 42 should be read as lower bounds on the symmetric differences.

For two detectors, \(H\) has no triangle or 4-cycle. A cycle projects to a cycle of the prism, whose girth is at least four for \(m\ge5\), and every such cycle uses a subdivided horizontal edge. Adjacent vertices therefore have exactly two common elements in their closed neighbourhoods. At least one endpoint has degree three, because middle vertices are independent. The symmetric difference is at least \(3+4-4=3\). Nonadjacent vertices have at most one common neighbour, giving at least \(3+3-2=4\). This works for every placement of the kept rungs.

For completion, put \(M=n-s\). The residual degree sum is
\[
dM-\sum_{u\in S}(d-\deg_H u)=d(n-2s)+2|E(H)|,
\]
which is even. For \(d\ge5\) the sufficient bound in AMR-2026-072, Lemma 3, with \(\alpha=d-3,\ \beta=d-4\), is
\[
\frac{(2d-6)^2}{4(d-4)}=d-2+\frac1{d-4}<d+9.
\]
All edges added outside \(S\) preserve every closed trace.

**Minor GAP in the citation at lines 37–39, repairable.** The phrase “so by the theorem of Zverovich and Zverovich used there” needs \(\beta\ge1\). Lemma 1 itself only forces \(d\ge3\). For \(d=3\) the incidence requirements force all members to be triples, and the residual graph is empty. For \(d=4\) the residual degrees are zero and one, so pair the even number of ones. Alternatively, state \(d\ge5\) in Lemma 1. The application has \(d\ge121\).

## 2. Lemma 2 and extension to arbitrary lengths

### 2.1. The literal arc bound

**WRONG — PROVED.** Lines 79–81 say “every member lies in an arc of fewer than \(D\) consecutive detectors.” The function `arc` at checker lines 31–32 returns the minimum number of **steps** between the extreme positions of a containing arc. Its number of detector positions is one greater. Thus line 57 allows \(D\) positions. For example, the first cell has \(R=6,\ D=10\) and the pattern triple \(\{1,9,10\}\). Its shortest containing arc has ten positions.

There is also a counterexample to the existential statement itself, independently of the choice of certificate. Take \(R=6,\ e=0,\ s=200,\ m=40\). There are 80 original prism vertices and 120 middle vertices, so the required incidence sum is \(80\cdot6+120\cdot7=1320\) and \(\rho=0\). All sets must be triples. At \(a_i\), the three incident middle vertices and the three opposite endpoints of the corresponding prism edges are six distinct forbidden partners by (b). All six have cyclic distance at most five. An arc of fewer than ten positions permits distance at most eight, leaving only \(16-6=10\) partners. Six triples through \(a_i\) need twelve distinct partners by (a). This is impossible.

**Repair.** At line 80 use “every member lies in an arc of at most \(D\) consecutive detectors,” or equivalently specify a containing arc of span at most \(D-1\) steps. The first formulation preserves the locality argument. The pairwise distance conclusion in lines 119–121 then follows immediately.

**COMPUTED.** All 70 base cells contain sets of span exactly \(D-1\). I counted 6,096 such sets among 22,024 short sets. Both sizes occur at the bound, for example the 4-set \(\{1,4,5,10\}\) in the \(R=6,e=1,s_1=49\) cell.

### 2.2. The insertion argument

**CORRECT — PROVED** with the preceding correction. Lines 83–99 and checker lines 34–58.

Let the last periodic region be the half-open interval \([b,s_1)\), and write \(J=[b+D,s_1-D)\). The internal pattern triples have offsets \(0\le x<P,\ x<y<z<x+D\). Any translate meeting \(J\) is contained in the region, since its span is at most \(D-1\). Its leftmost point determines a nonnegative period index. The enumeration at lines 45–47 therefore includes every such translate. Lines 54–55 exclude every patch meeting \(J\). The columns there are ordinary five-position columns, and \(P\) is divisible by five, so the neighbourhoods meeting the core have the same periodic description as well.

The following gives a precise local version of lines 93–99. For a position \(v\), consider all short sets and closed detector neighbourhoods containing \(v\), with their types and incidences. They lie in the \(2D-1\) positions from \(v-D+1\) to \(v+D-1\), because the short spans are at most \(D-1\) and the detector neighbourhood spans are at most five. This information suffices for degrees and every intersection test, by taking \(v\) in the intersection. The arc bound for an individual short set can be checked at any of its elements.

After insertion the enlarged core has the same phase at each end as before. A window of \(2D\) positions entirely in it has a representative of the same phase in the old core, since \(|J|\ge2D+P\). For a window meeting the exterior, align the exterior and preserve offsets from the respective ends of the core. Such a window cannot cross the entire old core. Each portion it uses inside the core is shorter than \(2D\), and the corresponding old portion has the same periodic incidences. This also covers a window passing through the cyclic seam. Equivalently, for a centre outside the core keep its position relative to the exterior, for a centre within \(D-1\) steps of an end keep its offset from that end, and for a deeper centre use a representative of the same phase with its whole window inside the old core. This proves the local correspondence even for sets crossing the ends of a window.

The exterior patches stay fixed under this identification. No 4-set meets the core, and each added period contributes
\[
PR+3(P/5)
\]
to the prescribed incidence sum, divisible by three for every listed \(R,P\). Hence the number of 4-sets remains exactly \(\rho\). The checked residue \(m_1\bmod k\) and \(s_1\le152<200\) imply that every target in the same cell has \(m=m_1+ik\) with \(i\ge1\).

One clarification would improve lines 78–87. Lemma 2 should explicitly allow **a choice of the \(e\) kept columns**. Lemma 1 works for arbitrary placements. The certificate supplies particular placements, which suffice for the theorem.

## 3. Perfect sequences, differences and the table

**CORRECT — PROVED using the cited existence theorem.** Lines 56–74 and 107–116. The perfect-sequence statement agrees with AMR-2026-077, Theorem 5, line 137, and with the quoted original-text checks in ANS-685, lines 39–46, and ANS-699, lines 399–409. I checked those local statements and the application. I did not independently reread Simpson’s original article.

For a pair of positions \(a_j,b_j\) with \(b_j-a_j=j\), take
\[
(x_j,y_j,z_j)=(j,a_j+D+t'-1,b_j+D+t'-1).
\]
The position pairs partition \(1,\ldots,2t'\), so these numbers partition \([D,D+3t'-1]\) and \(x_j+y_j=z_j\). The maximum is \(d\). Since \(2d<s\), each cyclic pair at any of those distances has a unique orientation realizing that positive difference. Within the base triples each difference occurs once, hence each such pair occurs in exactly one developed triple. This proves distinctness, linearity, and degree \(3t'\), including \(s=2d+1\). It also justifies weakening the bound in the statement of 077, Lemma 6, for the perfect case.

Direct substitution gives \(t'=(d-3-R)/3\), so \(t'\ge2D-1\) is equivalent to \(d\ge7R+24\). The row-by-row calculation is as follows.

| \(r\) | \(t\bmod4\) in the order printed | \(R\) | \(j\) | \(D\) | \(t'\bmod4\) | Minimum bound on \(d\) |
|---:|---|---:|---:|---:|---|---:|
| 0 | 1, 2 | 6 | 2 | 10 | 3, 0 | 66 |
| 0 | 3, 0 | 9 | 3 | 13 | 0, 1 | 87 |
| 1 | 2, 3 | 7 | 2 | 11 | 0, 1 | 73 |
| 1 | 0, 1 | 13 | 4 | 17 | 0, 1 | 115 |
| 2 | 1, 2 | 8 | 2 | 12 | 3, 0 | 80 |
| 2 | 3, 0 | 11 | 3 | 15 | 0, 1 | 101 |

Each of the twelve classes occurs once. The parity of \(D\) gives exactly the requisite pair of residues in each row. The maximum threshold is 115. In particular the table covers every \(d\ge121\), and the construction also works from 115.

## 4. Certificate, checker and controls

**CORRECT for the supplied certificate and the corrected Lemma 2 — PROVED by inspection and COMPUTED.** Lines 83–91 and 148–149. The answer to whether the checker verifies *every literal hypothesis* is **no** for the arc wording at line 80. I found no missing test needed by the construction after that repair.

- **Graph and placement, checker lines 17–30 and 34–43.** The code forms the prism directly, omits precisely the specified rung subdivisions and uses the correct cyclic successor. The gadget intervals are disjoint. Their kept counts sum to \(e\). The intervening periodic lengths give the phase required by the following gadget, including the last-to-first seam. The last length starts at \(\lceil(4D+P)/5\rceil\) columns before the congruence adjustment. The total column residue is checked.
- **Pattern, patches and core, lines 44–58.** The normalization \(0\le x<P\) explains why negative period indices are unnecessary. The exclusive stop `pos(c2)-z` gives exactly the translates wholly in the region. Patch positions near the end of their own cycle become negative offsets from the gadget start. The proof uses the resulting sets on the assembled cycle, so it suffices to check those sets directly. The core length, patch exclusion, cardinalities, short spans and neighbourhood spans are checked. Completeness of the pattern on the core follows from enumeration and the margin, as in §2.2 above.
- **Incidences and separation, lines 59–75.** The code computes the needs from the actual closed neighbourhood sizes, checks the whole degree vector and the exact residue count, and uses lists of indices through each detector. Every intersecting pair is encountered, including two coincident entries with distinct indices. The symmetric-difference tests against detector neighbourhoods are equivalent to (b)–(d). Disjoint pairs satisfy the inequalities automatically.
- **Coverage, lines 76–95.** The code requires a consistent period for each \(R\), coverage of all \(e\) and all column residues, and the existence of a suitable \(R\) for each of the twelve classes. The largest cycle and the complete \(R\) list are printed. The bound 152 and the particular six \(R\)'s are verified from the actual output. The program does not assert a fixed upper bound of 152 or compare against a hard-coded copy of the printed table. An explicit `assert smax < 200` would make the size dependency self-checking for future certificates. Run with Python assertions enabled.

**COMPUTED — supplied files.** The SHA-256 of `SHA256SUMS` starts with `61571c7c`, and all 515 entries matched. Running `python3 -B src/check_cert.py cert.json` against the frozen inputs gave 70 passed, zero failed, largest cycle 152, complete \(R=6,7,8,9,11,13\), and coverage from 115. The supplied `ctl_cert.py` accepted the original and rejected all nine damaged copies.

**COMPUTED — independent checks.** I reconstructed the graph and short families from the JSON without importing the supplied checker or generators. I checked intersections by uniqueness of pairs among all size-three sets and uniqueness of three-element subsets among all sets, including the closed detector neighbourhoods. I also checked degrees, cardinalities, cyclic spans, the core and the residue counts. The 70 distinct keys are exactly the required ones, with 60 single-gadget and 10 double-gadget cells.

| Added periods in the last region | Cells checked | Detector range | Short sets checked | Sets of span \(D-1\) |
|---:|---:|---:|---:|---:|
| 0 | 70 | 45–152 | 22,024 | 6,096 |
| 1 | 70 | 50–167 | 25,264 | 7,013 |
| 2 | 70 | 55–182 | 28,504 | 7,930 |
| 7 | 70 | 80–257 | 44,704 | 12,515 |

I also checked the first size \(s\ge200\) in each cell, ranging from 200 to 214. All passed the repaired conditions. At the base sizes, 24 cells have zero 4-sets, 22 have one and 24 have two.

**COMPUTED — additional corruptions.** I ran the supplied checker on nine modified copies. Each returned status 1. Removing all \(R=9\) cells and deleting the last cell separately both caused coverage failures. Changing the last cell’s residue and shifting the first pattern by a whole period failed assertions. Doubling that pattern and duplicating a patch triple separately failed the degree check. Collapsing two entries of a patch triple failed the size check. Moving a triple into the core failed patch exclusion. In cell \((6,0,0)\), replacing \(\{0,51,59\},\{0,6,57\}\) by \(\{0,6,59\},\{0,51,57\}\) preserved degrees and failed the two-trace intersection test.

## 5. Slack, degrees, separation and the last enlargement

**CORRECT — PROVED.** Lines 103–105 and 118–135.

Write \(q=5d+3,\ s_0=\lceil15n/q\rceil\). The adjustment in AMR-2026-079 v2, lines 22–31, gives \(0\le\delta\le5d+6\) and \(\delta\notin\{1,3\}\). With \(e\in\{0,\ldots,4\}\) chosen by \(e\equiv-s\pmod5\),
\[
\delta\equiv3s\equiv2e\pmod5.
\]
For \(e=0,1,2\) the least nonnegative residue is \(2e\). For \(e=3,4\) the only smaller possibilities are respectively 1 and 3, both excluded. Thus \(X=(\delta-2e)/5\) is a nonnegative integer and \(X\le d+1\), which suffices for the stated bound.

There are \(2m\) original vertices and \(3m-e\) middle vertices. The required outside incidence count is
\[
I=(d-2)s-2m,\qquad
I-3(n-s)=(d+1)s-2m-3n=\frac{\delta-2e}{5}=X.
\]
After the long triples the demand is \(R\) at each original vertex and \(R+1\) at each middle vertex. The short incidence sum is \(I-3t's\), so \(\rho\equiv X\pmod3\). Because \(0\le\rho\le2\) and \(X\ge0\), we have \(X\ge\rho\). Initially the family has \((I-\rho)/3=n-s+(X-\rho)/3\) members.

For the distance bound, in the specified order the previous horizontal middle vertices occur at offsets \(-2,-1\) from \(a_i\), and the current horizontal middle vertices at offsets at most \(3,4\), respectively. The endpoint of a subdivided horizontal edge is at most five steps from the other endpoint. A kept rung only shortens the corresponding column. Thus each \(T_u\) has span at most five, including across the cyclic seam. A member of the corrected Lemma 2 has span at most \(D-1\). Every long pair has distance at least \(D\), so a long triple intersects any such short set or \(T_u\) in at most one point. Two distinct long triples have the same intersection bound by the difference construction.

Delete \(y=(X-\rho)/3\) long triples. This leaves \(n-s\) sets and a list of \(3y\) missing incidences, with multiplicity. For AMR-2026-079 v2, Lemma 5, lines 87–89, take just the remaining long triples, \(k=3t'\), no initial 4-sets, \(3y\) requested enlargements and \(c=0\). If \(y=0\) there is nothing to choose. Otherwise the required strict bound follows from
\[
t's-y\ \ge\ 21(2d+1)-(d+3)/3
\ >\ 3t'+6(d+2)\ \ge\ 3t'+6(3y-1),
\]
using \(3t'\le d-3\), \(t'\ge21\) and \(3y\le X\le d+3\).

Every enlarged triple gains at most one common element with any unmodified long triple, short set or \(T_u\). Its intersection with each is therefore at most two. This suffices even when the other set is a middle vertex’s three-element neighbourhood. The greedy lemma handles pairs of enlarged sets, including repeated requested points. No forbidden triple list is needed. The resulting number of 4-sets is \(\rho+3y=X\), and every removed incidence has been restored exactly once. Finally,
\[
n-s=\frac{I-X}{3}\ge\frac{(d-3)(2d+1)-(d+3)}3>d+9
\]
for \(d\ge121\). This verifies the remaining hypothesis of Lemma 1.

## 6. Independent whole-graph test

**CORRECT — COMPUTED for one two-gadget cell in the other Simpson residue class.** Lines 150–152. I used \(d=124,\ n=10592\), giving
\[
s=256,\quad e=4,\quad m=52,\quad (R,e,m\bmod3)=(13,4,1),
\quad D=17,\quad t'=36.
\]
Here \(t'\equiv0\pmod4\) and \(2D-1\equiv1\pmod4\), so the example exercises the residue class outside the explicit family used by `full3.py`.

I found an exact cover of \(17,\ldots,124\) by 36 triples \(x+y=z\), verified the partition, and developed the triples cyclically. I extended the base cycle from 151 to 256 detectors by seven periods. The slack was 608, \(X=120,\ \rho=0\). I removed 40 long triples and enlarged 120 others. On the 10,336 outside vertices I joined cyclic offsets \(1,\ldots,60\) in both directions and paired the vertices having triple traces by a matching between the two halves of their ordered list.

From the resulting adjacency sets I checked simplicity, symmetry, degree 124 at every vertex, and all closed traces against the definition in 079. The graph had 656,704 edges. There were 10,368 traces of size three and 224 of size four, including the detectors. Over **all 56,089,936 unordered vertex pairs**, the minimum symmetric difference was **3**.

The supplied logs contain 216 and 18 successful rows, respectively, with 234 distinct \((d,n)\), all 30 pairs \((R,e)\), and \(1\le s-2d\le18\). I checked the parameter arithmetic of those rows. The degrees recorded range from 121 through 145 with gaps, so the stated bound \(121\le d\le146\) is valid as an enclosing interval. My independent whole-graph verification covers the single instance above.

## 7. Exploratory remarks and final implication

**CORRECT with a scope clarification — lines 139–144.** The largest difference is \(D+3t'-1\), giving the stated maximum defect. For a subdivided rung, the three incident middle vertices and the three other endpoints exclude six partners. In the periodic **triple pattern**, \(2(D-1)-6=2R\) available partners force exact use of each. Keep “in the patterns” explicit. The count need not hold in patches with 4-sets. For example, at \(d=121,\ s=243,\ R=7,\ e=2\), detector 239 in the constructed short family uses 235 twice and 6 zero times. The patch contains \(\{235,236,237,239\}\).

**COMPUTED.** I independently enumerated periodic triple orbits for \(R=2,3,4,5\) and \(P=5,10,15\), enforcing the middle-neighbourhood pair exclusions, pair uniqueness up to translation, and the degree vector. Six cases fail divisibility of the incidence sum by three. Exhaustive branching on uncovered required pairs, then on remaining degree deficits, found no solution in the other six. This agrees with lines 141–142 and the correction in lines 5–6 of the exploration log. The half-orbit count on lines 143–144 is correct. I draw no conclusion about DET:IC.

**CORRECT — PROVED from the cited results and the repaired construction.** Lines 5–17. AMR-2026-094, lines 25–46, defines \(L(d)\) via the last excluded admissible order and gives the ERR:IC result for \(6\le d\le58\). AMR-2026-079 v2, lines 54–58, supplies \(59\le d\le120\). For \(d\ge121\), Corollary 2 of 094 excludes \(N(d)\), and every admissible order above it has \(F(d,n)\ge2d+1\) by definition of \(N(d)\). The construction attains every such order. Thus \(n_0(d)=L(d)\) for ERR:IC for every \(d\ge6\), with the exceptional small-degree meaning of \(L(d)\) from 094. The correction at line 80 suffices for the main proof.
