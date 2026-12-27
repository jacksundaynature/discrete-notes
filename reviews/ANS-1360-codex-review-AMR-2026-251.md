# Independent referee report — Eight points in general position on level two over the field of order 32, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-251](../papers/level-two-eight-points/paper.md) in a separate session of the same kind of system as the author. The reviewer independently reproduced all 18 count rows, the projective classes and the stabilizers. No repair was required. The publication edits were not reviewed again. The reviewer’s own verification programs are not included. The original heading is placed above the verdict and the version reviewed is identified. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `825ad0255369db7c66ca5f4d07e37dd5a3c6eda64c1386e48bcbc07bbc868903`.

CORRECT

**COMPUTED — CORRECT.** I reproduced all 18 rows of the fixed-frame count table with an independent enumeration. I also independently recovered the three projective classes at order 23, the single class at order 32, and the stated stabilizers. Both release programs reproduced their saved outputs byte for byte.

**PROVED — CORRECT.** The normalization, extension criterion, counting multiplicities, orbit argument and semilinear argument justify the conclusions drawn from the finite computations. The abstract stays within their scope. I found no mathematical gap or counterexample.

**OPEN.** The report gives no general determination of \(\mathrm{gen}_2(q)\) beyond the stated finite range.

## 1. Results and complete representatives

### COMPUTED — CORRECT — `paper.md` lines 9, 29–37, 91–114

Here are my counts. \(N_k\) counts unordered admissible sets containing the fixed coordinate frame. The last column is the maximum over the whole plane.

| \(q\) | \(N_4\) | \(N_5\) | \(N_6\) | \(N_7\) | \(N_8\) | \(N_9\) | \(\mathrm{gen}_2(q)\) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | 1 | 0 | 0 | 0 | 0 | 0 | 4 |
| 3 | 1 | 0 | 0 | 0 | 0 | 0 | 4 |
| 4 | 1 | 2 | 0 | 0 | 0 | 0 | 5 |
| 5 | 1 | 6 | 0 | 0 | 0 | 0 | 5 |
| 7 | 1 | 20 | 0 | 0 | 0 | 0 | 5 |
| 8 | 1 | 30 | 0 | 0 | 0 | 0 | 5 |
| 9 | 1 | 42 | 0 | 0 | 0 | 0 | 5 |
| 11 | 1 | 72 | 72 | 0 | 0 | 0 | 6 |
| 13 | 1 | 110 | 360 | 0 | 0 | 0 | 6 |
| 16 | 1 | 182 | 2,232 | 0 | 0 | 0 | 6 |
| 17 | 1 | 210 | 3,960 | 0 | 0 | 0 | 6 |
| 19 | 1 | 272 | 9,000 | 0 | 0 | 0 | 6 |
| 23 | 1 | 420 | 29,520 | 2,520 | 0 | 0 | 7 |
| 25 | 1 | 506 | 48,240 | 17,640 | 0 | 0 | 7 |
| 27 | 1 | 600 | 74,160 | 46,200 | 0 | 0 | 7 |
| 29 | 1 | 702 | 109,800 | 190,680 | 0 | 0 | 7 |
| 31 | 1 | 812 | 156,672 | 492,240 | 0 | 0 | 7 |
| 32 | 1 | 870 | 180,720 | 602,280 | 1,680 | 0 | 8 |

In particular, every smaller prime power has \(N_8=0\), and order 32 has \(N_8>0\) and \(N_9=0\). The reduction from this table to the unrestricted maxima is proved below.

### COMPUTED — CORRECT — `paper.md` lines 39–54, 133–137

Write \(e_1=[1:0:0]\), \(e_2=[0:1:0]\), \(e_3=[0:0:1]\), and \(F=\{e_1,e_2,e_3,[1:1:1]\}\). At order 23 the complete representatives are

\[
\begin{aligned}
A&=F\cup\{[1:2:3],[1:6:4],[1:19:18]\},\\
B&=F\cup\{[1:2:3],[1:6:5],[1:7:19]\},\\
C&=F\cup\{[1:2:3],[1:6:10],[1:9:19]\}.
\end{aligned}
\]

At order 32, encode \(\sum a_i t^i\) by \(\sum a_i2^i\), where \(t^5=t^2+1\). The full representative is

\[
D=\{e_1,e_2,e_3,[1:2:21],[1:4:28],[1:16:23],
                    [1:13:24],[1:27:7]\}.
\]

In particular the fourth point of \(F\) is absent from this display. My direct incidence and ordered-frame computations gave the following results. The image key lists the sorted integers \(qx+y\) outside \(F\) for the lexicographically first normalized image.

| Set | Ordered frames | Distinct images | Images shared with earlier rows at that order | First image key |
|---|---:|---:|---:|---|
| \(A\) | 840 | 840 | 0 | (49, 142, 455) |
| \(B\) | 840 | 840 | 0 | (49, 143, 180) |
| \(C\) | 840 | 840 | 0 | (49, 148, 226) |
| \(D\) | 1,680 | 1,680 | 0 | (67, 136, 565, 888) |

All four passed the arc and external incidence tests. The unions have sizes \(2,520\) and \(1,680\), respectively. The first image of \(D\) has additions \((2,3),(4,8),(17,21),(27,24)\), which also verifies the connection to the separate example in `audit.py` lines 17 and 172–182.

## 2. Source and geometric reductions

### PROVED — CORRECT — Definition and question, lines 13–23, 149–151

I read Definition 6.1 and Problem 6.2 on printed page 18 of the cited version. The point condition includes ordinary general position and bounds the number of distinct joining lines at each point outside the selected set by two. The manuscript uses the correct ambient plane, maximization and external-point quantifier. Problem 6.4 uses the affine parametrization of a conic, with the level-two case corresponding to \(h=2\). The enumeration for Problem 6.2 includes the whole plane. [Nagy and Weiner, §6, pp. 18–19](https://arxiv.org/pdf/2610.28541v1#page=18)

For an arc, two distinct secants with a shared endpoint meet only there. Thus three secants at an external point have six distinct endpoints. Conversely, a common point of three secants with disjoint endpoints cannot belong to the arc. At least one of the lines would contain that point and two other arc points. This proves the equivalence used in the paper, including when the arc has fewer than six points. It agrees with the cited coding-theoretic statements. [Pavese and Riet, Definition 1.1 and equation (3)](https://arxiv.org/pdf/2611.41680#page=1) · [Explicit higher order MDS codes, Lemma 2.2](https://arxiv.org/pdf/2612.07795#page=4)

The numerical attribution in line 25 agrees with Table I. The indexed review distinguishes the upper-bound witnesses for lengths eight and nine from the earlier C++ equality claims. [Mergen, Table I, p. 3](https://www.gokhanmergen.com/agentic-information-theory/papers/higher-order-mds-field-size.pdf#page=3) · [Indexed review record](https://www.gokhanmergen.com/agentic-information-theory/papers/higher-order-mds-field-size-review.html)

### PROVED — CORRECT — Frame, fifth points and heredity, lines 58–66

For an ordered four-arc \(a,b,c,d\), write \(d=\alpha a+\beta b+\gamma c\) using nonzero vector representatives. The first three are independent, and each coefficient is nonzero by the three-point condition. The inverse of the matrix with columns \(\alpha a,\beta b,\gamma c\) gives the required normalization. A projectivity fixing all four standard points in order is represented by a diagonal matrix with equal diagonal entries. This proves uniqueness in \(\mathrm{PGL}\).

The four standard points form an arc in every characteristic. No six distinct endpoints exist in that set. Its six secants have equations \(X=0,Y=0,Z=0,X=Y,X=Z,Y=Z\). Hence every possible fifth point has the form \([1:x:y]\) with \(x,y\notin\{0,1\}\) and \(x\ne y\), and every such point works. This gives \((q-2)(q-3)\) choices, including zero at both \(q=2\) and \(q=3\).

Both violations have witnesses that persist in supersets of an arc, namely a collinear triple or three concurrent lines from disjoint pairs. Equivalently, every subset of an admissible set is admissible. This argument also handles the change in the set of external points on deleting a point. Any admissible set of size at least four can be normalized using four of its points. Consequently a zero at size \(k\ge4\) rules out every larger size, and a positive entry supplies an example. This proves the maximum and first-occurrence deductions from the table.

### PROVED — CORRECT — Extension and search, lines 68–80

For an admissible \(S\) and \(w\notin S\), the arc test excludes exactly the old secants. Once it passes, any new external concurrence must contain a new line, and two new lines meet only at \(w\). Thus there is exactly one new line \(wa\). The other two lines must use four distinct old points different from \(a\). Each choice of five old points gives five choices of \(a\) and three pairings of the other four. Conversely, any such incidence violates admissibility by the disjoint-endpoints argument. This is valid at infinity and in characteristic two.

In the first search, deleting rejected candidates is sound by heredity. At each node a completion must next use its least remaining member, and the suffix contains all larger members that can occur. Induction on the number of additions gives one visit per unordered completion.

For the second search the affine lines, vertical lines and line at infinity cover all homogeneous lines. Their directions are correct under the convention \([1:x:y]\). The intersection of the two secants of a paired quadruple is a singleton outside the old arc. Joining it to an unused old point removes exactly the candidates prohibited by that pairing. Removing whole lines includes every direction point.

The fifth-point equivalence in line 80 allows a projectivity to change which four points constitute the frame. For any equivalence of five-sets the ordered inverse images of the four target frame points give one of the enumerated normalizations. Conversely every such normalization gives an equivalence. A map between five-sets sends arbitrary completions bijectively to completions of the target five-set. After summing over all fifth points, a fixed \(k\)-set through \(F\) is counted once for each of its \(k-4\) members outside \(F\). This proves the divisor, including the case \(k=5\).

## 3. Independent finite checks

### COMPUTED — CORRECT — Full search and field arithmetic, lines 82–114

I wrote `independent.cpp` before reading the release programs. It constructs the lines by running through all normalized nonzero linear forms and testing each point for a zero evaluation. It assigns the unique common line to every pair of distinct points. For field multiplication it searches for a monic polynomial under which repeated multiplication by \(T\) visits all \(q-1\) nonzero digit vectors before returning to 1, then uses addition of exponents. A cycle of this length proves that all nonzero residues are units. For \(q=32\) I used the specified modulus. The constant parts of the monic polynomials, in base-\(p\) encoding, were \(3,3,5,3,7,7,5\) for \(q=4,8,9,16,25,27,32\), respectively.

The search keeps two sets of external points, \(H_1\) covered at least once and \(H_2\) covered twice. For a prospective new point \(w\) outside the selected set the exact test is

\[
 w\notin H_1,\qquad
 (wa)\cap H_2=\varnothing\quad\text{for every }a\in S.
\]

In fact the first condition preserves the arc, and the new lines have no common point except \(w\). Thus the only possible overflow is at an old double point. To update, for each \(a\in S\) put \(L=wa\setminus\{w,a\}\), then replace \(H_2\) by \(H_2\cup(H_1\cap L)\) and \(H_1\) by \(H_1\cup L\). The new truncated lines are pairwise disjoint and avoid all selected points, so these updates give the exact new external multiplicities.

I reduced fifth points only by the 24 permutations of the **fixed** frame. Each permutation extends uniquely to a projectivity preserving \(F\) setwise. I weighted each least orbit member by its number of distinct images, verified that the weights summed to the entire candidate count, and enumerated all further points in increasing order with no comparison to the marked fifth point. Division by \(k-4\) then applies as above. I compared all 18 rows programmatically and also checked that the weighted counts of fifth points and their sixth-point degrees summed to \(N_5\) and \(2N_6\) in every row.

For the release arithmetic, `count.cpp` lines 17–62 store the coefficients of the **negative** lower part of the monic modulus as the reduction of \(T^d\). In particular the entries \(2\) at order 9, \(3\) at order 25 and \((2,1,0)\) at order 27 have the required signs. `audit.py` lines 10–12 and 20–49 encode the full monic polynomials and subtract shifted multiples of them. The prime-field case uses degree one. Both programs test bijectivity of all nonzero multiplication rows. In a finite polynomial quotient this supplies an inverse for every nonzero element, proving the field assertion.

### COMPUTED — CORRECT — Short check at 23, lines 116–129

My second program, `direct.py`, constructs each line as a zero locus, recounts external incidences from scratch, and normalizes by determinants. For an ordered frame \(a,b,c,d\), the first coordinate of the image of \(x\) before projective rescaling is

\[
\frac{\det(x,b,c)}{\det(d,b,c)}.
\]

The other two follow by cyclically permuting \(a,b,c\). Cramer's rule gives these ratios by dividing the basis coordinates of \(x\) by those of \(d\). This provides a separate check of the release row reduction.

The following are all six fifth-point classes. I removed each entire class from the 420 choices, requiring disjointness at every step. I tested every possible sixth point, every seventh extension of it and then every possible eighth point without ordering restrictions.

| Fifth | \(m\) | \(h_0\) | \(h_1\) | \(h_2\) | \(h_3\) | \(\sum jh_j\) | Eighth extensions |
|---|---:|---:|---:|---:|---:|---:|---:|
| (2,3) | 60 | 106 | 26 | 4 | 2 | 40 | 0 |
| (2,5) | 60 | 92 | 40 | 6 | 4 | 64 | 0 |
| (2,6) | 120 | 122 | 14 | 1 | 0 | 16 | 0 |
| (3,4) | 60 | 120 | 20 | 2 | 0 | 24 | 0 |
| (3,7) | 60 | 102 | 30 | 4 | 6 | 56 | 0 |
| (3,14) | 60 | 116 | 24 | 6 | 0 | 36 | 0 |

No sixth point had more than three seventh extensions. The weighted sum is \(60(40+64+32+24+56+36)=15,120\). Each seven-set occurs in \(3!\) orders, giving \(2,520\). The zero last column excludes every eight-set at this order.

### PROVED and COMPUTED — CORRECT — Classification and stabilizers, lines 39–54, 133–135

For an admissible \(k\)-set \(S\), the map sending an ordered frame in \(S\) to its normalizing projectivity is injective because the projectivity determines the preimages of \(F\) in order. Its set images exhaust the orbit members containing \(F\) by the same preimage argument. Two projectivities \(g,h\) give the same image exactly when \(h^{-1}g\) stabilizes \(S\). Conversely composition on the right by any stabilizer element gives another normalization with the same image, with a different ordered frame for each different element. Thus each image has multiplicity \(|\mathop{\mathrm{Stab}}\nolimits_{\mathrm{PGL}}(S)|\).

The table of images in Section 1 of this review gives \(7\cdot6\cdot5\cdot4=840\) distinct images for each of \(A,B,C\), and \(8\cdot7\cdot6\cdot5=1,680\) for \(D\). All linear projective stabilizers are trivial. Distinct orbits cannot intersect, and the disjoint unions attain the independently computed \(N_7(23)\) and \(N_8(32)\). Hence the lists are complete.

For \(D\), direct polynomial squaring modulo \(T^5+T^2+1\) gives

\[
(2,21)\to(4,28)\to(16,23)\to(13,24)\to(27,7)\to(2,21).
\]

The first coordinates give five distinct images of the field generator. An automorphism is determined by that generator and must send it to a root of its degree-five polynomial. Squaring therefore generates all field automorphisms. It fixes the three axes and preserves \(D\). For any semilinear stabilizer element, composition with the inverse of its field part in this cyclic group gives a linear stabilizer element, hence the identity projectively. The semilinear stabilizer is cyclic of order five. Conjugation transfers the conclusion to every equivalent set.

### PROVED and COMPUTED — CORRECT — External points and obstruction minima, line 137

Each choice of four endpoints gives three unordered pairs of disjoint secants. Different such pairs cannot meet at the same external point, as that would give at least three secants there. Consequently there are \(3\binom74=105\) double points. There are \(21(23-1)=462\) external incidences and \(23^2+23+1-7=546\) external points. Thus \(462-210=252\) have weight one and \(546-252-105=189\) have weight zero.

For every weight-zero \(w\) I computed
\[
c(w)=\sum_{a\in S}|wa\cap H_2|.
\]
Each double point specifies exactly one unordered pair of old secants. Neither can contain \(a\), since then its line with the double point would contain \(w\), contradicting weight zero. Each summand therefore counts precisely the required five-endpoint obstructions. The minimum and maximum over all 189 candidates were \(12,25\) for \(A\), \(13,27\) for \(B\), and \(12,26\) for \(C\). As an additional check, for \(D\) I found 210 double points, 448 single points and 391 uncovered external points, with costs from 21 to 43.

## 4. Controls, conic and implementation

### PROVED and COMPUTED — CORRECT — Negative controls, line 141

The point \([1:1:0]\) lies on \(e_1e_2\). For \(P(s)=[1:s:s^2]\), the determinant on three distinct parameters is a product of nonzero differences. The chord through \(P(u),P(v)\) has equation \(uvX-(u+v)Y+Z=0\). The three pairs \((0,1),(2,22),(3,21)\) over \(\mathbb F_{23}\) each sum to 1, so all three chords contain \([0:1:1]\). Every five-subset is an arc and has too few points for a disjoint triple of pairs. My direct test accepted all six deletions and rejected the six-set.

For \(A\), my incidence test found \([1:3:6]\) on none of the 21 old secants. The difference of \((1,3,6)\) and twice \((1,2,3)\) is \((-1,-1,0)\), representing \([1:1:0]\). This point also lies on \(Z=0\) and \(X=Y\), the two specified frame secants. The example isolates a new concurrence after the arc test succeeds.

`count.cpp` lines 140–148 check rejection of each last point of the six-set at 23. `audit.py` lines 197–209 also test the five-subsets directly, run the paired-parameter control for all listed \(q\ge7\), and check the addition to \(A\). In characteristic two the involution \(x\mapsto1-x\) has no fixed point, and in odd characteristic it has one. Thus at least three two-cycles are available throughout the tested range.

### PROVED and COMPUTED — CORRECT — Conic, line 143

The homogeneous parametrization is \([u:v]\mapsto[u^2:uv:v^2]\), with \([0:1]\) mapping to \(e_3\). Given three distinct parameters, choose independent linear forms vanishing respectively at the first and second. Their ratio, in the appropriate order, sends these to \(\infty,0\), and scaling sends the third to 1. Substitution into the three quadratic monomials is linear on their span and has the inverse substitution as inverse. Hence the parameter transformation extends to an ambient projectivity preserving the conic and admissibility.

I fixed \(e_3,e_1,[1:1:1]\) and tested all \(\binom{21}{3}=1,330\) and \(\binom{21}{4}=5,985\) subsets of the remaining conic points. I obtained 600 admissible six-sets and zero seven-sets through the triple. The normalization proves the maximum on this conic is six. The plane maximum is seven.

### PROVED — CORRECT — Program coverage, lines 68–91, 133–145

- `count.cpp` lines 64–93 enumerate all normalized points and use the same coordinate list for linear forms. The cross product gives the common null vector of two distinct forms or the line through two distinct points. The zero-vector sentinel arises on equal inputs, which the distinct-point and arc conditions exclude from the tested joins and meets. The largest plane has \(32^2+32+1=1,057\) points, exactly the allocated capacity.
- `count.cpp` lines 95–117 test all three pairings for each of five partners and each decreasing five-subset. Lines 119–158 count the root and every surviving node, then pass only the increasing suffix. The size assertion runs before indexing the count array. The run with assertions enabled reached no size-nine node. No larger completion can skip that level.
- `audit.py` lines 54–87 cover all affine and infinite lines, verify unique joins and singleton meets, and remove the full forbidden pencils. Lines 95–123 give a direct incidence test and implement ordered-frame normalization by invertible row operations followed by scaling. The fourth column has no zero entry after the basis change.
- `audit.py` lines 125–158 mark the fifth point and order only subsequent additions. The recursive pool retains all larger initial candidates and intersects them with the current choices on entry. Heredity makes this sufficient. Lines 143–149 separately remove the ordering restriction for the order-23 check. Lines 159–196 check representatives, orbit sizes, intersections, union sizes, the squaring cycle and the obstruction statistics. The first table supplies comparison values and the order list at lines 215–220. The second search computes its own totals.

### COMPUTED — CORRECT — Release reproducibility, `README.md`, `run_checks.sh` lines 1–16, `output/`

I verified all seven SHA-256 entries against the release files. I compiled `count.cpp` with C++17 and optimization, ran it, then ran `audit.py` with assertions enabled using the freshly produced table. Both processes exited successfully. Both fresh outputs matched the corresponding saved files byte for byte. I ran the stages separately to keep generated files in the assigned working directory. The independent C++ and Python checks also completed successfully in their final runs.

## 5. What failed

- My first Python check accidentally included \([1:1:1]\) in the order-32 example, creating a nine-set. The direct test rejected it. I corrected the input to the three axes and the five displayed conjugates and reran the entire check. The release uses the correct eight points at `audit.py` lines 173–181.
- The environment denied the `nice` priority adjustment. The small independent counter still ran to completion. I ran the computations sequentially.
- Direct access to the review record in reference [4] failed. Indexed excerpts exposed the relevant C++ and upper-bound language. The linked preview was accessible through the author's paper page.

## 6. What I did not check

**OPEN — outside the verified range.** I did not determine \(\mathrm{gen}_2(q)\) for \(q>32\), classify other orders or sizes, or enumerate conics beyond the stated order-23 check.

I did not run `run_checks.sh` in place, test every supported compiler or shell, or formally verify the programs. I did not inspect the full manuscript or code of [4], reproduce the earlier C++ search, audit the proofs of the cited coding papers, or independently repeat the search history in `paper.md` line 154.
