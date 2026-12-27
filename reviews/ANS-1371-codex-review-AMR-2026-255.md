# Independent referee report — Cyclic difference matrices with adders at orders 9p, earlier draft

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-255](../papers/cyclic-difference-matrices-adders/paper.md) in a separate session of the same kind of system as the author. The reviewer found the proof correct and flagged an ambiguity about the negative entries. A further separate OpenAI Codex session checked the revised projections, routing, support separation and character estimate. The full revision was not reviewed again. The reviewer’s own verification programs are not included. The original heading is placed above the verdict and the version reviewed is identified. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `d0fe9c0624e40de1332295f825b4f8c8219c43bc119913bdbc32278112418a28`.

CORRECT

**PROVED — CORRECT.** The theorem in `paper.md`, lines 15–19, holds with the stated constants
\[
q=677\,987\,138\,466,\qquad k=99q=67\,120\,726\,708\,134,\qquad B=(4kq^k)^2.
\]
For every prime \(p>B\) congruent to \(1\bmod q\), the construction gives a cyclic four-row difference matrix with an adder at order \(9p\). There are infinitely many such primes. I found no missing case or estimate requiring repair.

**COMPUTED — CORRECT.** Independent programs verified the signed seed, all eleven kernels and matchings, the local polynomial cancellations, the balancing plane, the constants, and the examples at orders \(27,45,65\). The release checks also reproduced both saved outputs exactly.

**OPEN.** The theorem leaves Lu’s universal question unresolved. It supplies no decision for \(81,243\), for primes \(7\le p\le B\), or for primes outside the stated progression.

## Proof and source audit

### 1. Abstract, problem, and equivalence — CORRECT, PROVED

**Lines 9, 13–33, 153.** I checked Lu’s definition of an adder, Lemma 2.3, Theorem 3.1, Definition 3.2, Lemma 3.3, Example 4.5 and Problem 4.6. The question concerns the cyclic group for every odd order greater than nine divisible by nine. The reduction gives \(81,243\) and \(9p\) for primes \(p\ge7\). The abstract restricts the prime cases correctly. [Lu, §§2–3](https://arxiv.org/pdf/2612.20554v1#page=2) · [Lu, Example 4.5 and Problem 4.6](https://arxiv.org/pdf/2612.20554v1#page=12)

For an odd-order abelian group, multiplication by two is invertible. From a quadruple \((a,b,c,z)\), form the column
\[
(a,-a,z-b-c,z+b-c)^{\mathsf T}
\]
and adder entry \(2c\). The two within-pair differences are \(2a,2b\) in suitable orientations, and the four cross differences are \(z\pm a\pm b-c\). Adding \(2c\) to rows 3 and 4 changes the latter to \(z\pm a\pm b+c\). Thus exactly the eleven required permutations suffice. Conversely, subtract \((d_1+d_2)/2\) from every entry of a column, retaining its adder \(e\). With \(d_i\) now denoting the translated entries, the inverse is
\[
(a,b,c,z)=\left(d_1,\frac{d_4-d_3}{2},\frac e2,\frac{d_3+d_4+e}{2}\right).
\]
The first coordinate separates columns because \(2a\) is a permutation. The CRT applies since \(p>B>3\). [Lu, pp. 4–5](https://arxiv.org/pdf/2612.20554v1#page=4)

**Line 21 — CORRECT, PROVED.** Taking \(3s=9p\) forces \(3\mid s\). The proper nontrivial factor pairs are \(3,3p\) and \(9,p\). Lu’s §2 excludes orders \(3,9\) even for ordinary cyclic four-row matrices. The additive group of \(\mathbb F_9\) has exponent three. Wu and Peng require pairwise column differences. Adding a fifth vector \(w\) to the last two vectors would require the four permutations \(d_h-d_\ell+w\), \(h=3,4,\ \ell=1,2\), beyond the ordinary differences. [Lu, §2](https://arxiv.org/pdf/2612.20554v1#page=2) · [Wu and Peng, §1](https://hexagonmath.org/pdf/2611.01413v1#page=1)

### 2. Signed seed and matching lemma — CORRECT, PROVED

**Lines 37–48.** In the stated sign order, direct substitution gives the following nonunit evaluations modulo nine.

| Direction | Form indices with nonunit evaluation | Values in that order, using signed representatives |
|---|---|---|
| \((3,3,3,1)\) | \(0,1,2\) | \(3,3,3\) |
| \((1,1,1,0)\) | \(3,10\) | \(-3,3\) |
| \((1,1,-1,0)\) | \(4,9\) | \(-3,3\) |
| \((3,3,1,0)\) | \(0,1\) | \(3,3\) |
| \((1,-1,3,0)\) | \(2,3,4,9,10\) | \(3,-3,3,-3,3\) |

The first three index sets are disjoint and have the same union as the last two disjoint sets. The nonunit contributions therefore cancel, including at zero. The remaining unit directions have signed count \(3-2=1\) in each form. Padding adds \(432\cdot9^4\) occurrences of either sign, giving \(b_0=314930\).

**Lines 50–62.** For a coordinate form, delete its constrained coordinate. For a signed form, eliminate \(z\). The two displayed free-coordinate matrices have determinants of absolute value \(4,1\), both units modulo nine. In the coordinate case the other coordinates required by the forms are nonzero, and the signed evaluations are odd with absolute value at most five. For \(z+a+b+c\), changing a nonempty subset of signs gives \(-2\) times an integer from one through four. The stated symmetries preserve the property of vanishing on exactly one form.

The change from \(u,v',w\) to \(-2u,v'-u,w-u\) has determinant \(-2\), a unit. Adding \(u\) to these increments gives \(-u,v',w\), all allowed. In each fiber, the initial positive surplus is one, so the initial pairing exists. For a pair \(x,y\), write
\[
y-x-u=\sum_{\nu=1}^3 c_\nu d_\nu,\qquad 0\le c_\nu\le8.
\]
At current point \(t\) use a fresh translated edge with base \(t+d_\nu\). The replacement displacement is \(d_\nu+u\), and the next current point is \(t+d_\nu\). The last displacement is \(u\), including for an empty path. There are at most \(18\cdot24=432\) uses **over the entire matching for this form**. Even if every use visits the same base, its 432 labels suffice. Translation by \(u\) bijects the padded endpoints, so the unused edges complete the matching. Different forms may reuse the padding independently. A given pair of vertices cannot be matched in two types because an edge agrees on its own form alone.

### 3. Signed lift and separation — CORRECT, PROVED

**Lines 66–81.** A form \(j\) annihilates all of \(\ker i\) over the field precisely if it is proportional to \(i\). The coordinate forms have different supports, and the eight signed forms have last coefficient one and different sign patterns in odd characteristic. Thus every block of type other than \(j\) survives under \(j\).

For a fixed projection \(j\), the first alternating sum cancels by toggling \(j\) except for the singleton \(\{j\}\), contributing \(s_v\) at zero. For the edge replacement with \(i=j\), both endpoints have the same residue, the same projected polynomial for each \(T\), and opposite signs. For \(i\ne j\), all terms cancel by toggling \(j\) except \(T=\{j\}\), which contributes \(s_v\) at \(j(h_e)\). This restores the removed singleton in that projection. The signed identity therefore holds separately in every group \((j,x)\).

**Lines 83–88.** The stronger assertion about individual occurrences also holds. In a fixed group, a surviving old block can belong to only one vertex there. Its other endpoint, if present, has a different \(j\)-value. Thus a nonempty old support determines the vertex and the subset up to toggling \(j\). For a support consisting of just \(h_e\) of type \(i\ne j\), the removed singleton is replaced by precisely \(T=\{j\}\), opposite the old subset \(\{i,j\}\).

A surviving fresh block determines the edge. When \(j\ne i\), the residue determines the endpoint and the surviving fresh types determine the two choices differing by \(j\). When \(j=i\), the entire nonempty \(T\) survives, and the two endpoints pair. The only empty support comes from the unique unmatched positive incidence in that group. Different surviving supports use different sets of independent variable blocks, so their polynomials cannot be proportional. Within a pair the polynomials agree exactly, including the scalar. This also covers repeated residue points with different occurrence labels.

**Lines 90–93.** There are \(2^{10}-1=1023\) nonempty even subsets and \(2^{10}=1024\) odd subsets at each vertex. Each edge deletes one negative and inserts one negative per nonempty subset of the ten other types. Thus
\[
\frac{|N_{\rm old}|}{9}
=1023(b_0+1)+1024b_0+11(1023-1)b_0
=4\,185\,105\,793=r.
\]

### 4. Balancing and assignment of cosets — CORRECT, PROVED

**Lines 97–107.** The first two coordinates distinguish the 81 plane parameters. Each coordinate form has a unit coefficient. For a signed form the coefficients are \(1+\epsilon_a+\epsilon_c\) and \(-1+\epsilon_b+\epsilon_c\). Their simultaneous divisibility by three would require both \(\epsilon_c=1\) and \(\epsilon_c=-1\). Each projection therefore contains each residue nine times per plane, including after translation. Counting the old negative only once, the two copies require \(161\) new cancelling pairs. Each group receives \(18\cdot9r=162r=q\) negatives.

**Lines 109–111.** A proportionality class meets each group at most once by §3. If an occurrence is \(\lambda F\), prescribing its coset specifies the representative’s coset by multiplication by \(\lambda^{-1}\). Each previously used coset at a group met by the class therefore rules out one choice. Summing over those groups counts at most \(99r<162r\) earlier occurrences. The greedy choice succeeds even if a class meets many groups. Every new negative has its own four variables, and its eleven projections are mutually nonproportional. Thus the remaining slots in each group can be filled independently.

### 5. Simultaneous realization and bound — CORRECT, PROVED

**Lines 115–131, 154.** There are \(99q\) negative projections counting multiplicity, so the number \(m\) of classes satisfies \(1\le m\le k\). For the direction \(D\), at most \(m\) hyperplanes are forbidden. With \(F_i(D)\ne0\), equality of two roots on the line is precisely the equation
\[
(F_i(D)F_j-F_j(D)F_i)(C)=0.
\]
The functional is nonzero by nonproportionality. Both union bounds are strict since \(p>B>k^2\). This argument works in the full variable space regardless of its dimension.

The character has exact order \(q>1\). For a nonzero exponent vector the monic part of the polynomial is
\[
\prod_{e_i>0}(t-t_i)^{e_i},\qquad 1\le e_i<q
\]
on the included indices. The roots are distinct and at least one multiplicity is outside \(q\mathbb Z\). This suffices also for composite \(q\). The nonzero leading scalar is permitted in Theorem 5.41. The bound uses the number of distinct roots \(d\), giving \((d-1)\sqrt p\), including zero for \(d=1\). I checked the cited theorem’s hypotheses and the same application to products of linear factors. [Lidl and Niederreiter, *Finite Fields*, Theorem 5.41, p. 225](https://djvu.online/file/2xcgvSoQJrUVr) · [Mattarei, equation (4.3)](https://arxiv.org/pdf/0706.1810#page=8)

At the \(d\) included roots the extended character already vanishes. Removing the other \(m-d\) roots costs at most \(m-d\). The roots-of-unity coefficients have modulus one, and the \(q^m-1\) error terms have total averaging weight below one. Consequently the count is at least
\[
\frac{p-m}{q^m}-(m-1)\sqrt p-m
\ge \frac p{q^k}-k\sqrt p-2k.
\]
Writing \(s=\sqrt p>4kq^k\), the right side exceeds \(3ks-2k>0\). The common specialization preserves all paired equalities, while the prescribed cosets prevent zeros or collisions among negatives within a group.

### 6. Development and infinitude — CORRECT, PROVED

**Lines 135–141.** For fixed \((j,x)\), the positives supply one zero and \(q\) representatives \(y\), one per coset. Each map \(h\mapsto hy\) is a bijection from \(H\) to its coset. Omitting \(1\) leaves precisely the values missing from the positives. The residue stays fixed, so every group has \(1+q|H|=p\) entries after development. Each form consequently takes all \(9p\) values exactly once. The first form prevents repeated quadruples.

Let \(M=qL!\) with integer \(L>B\). Every factor \(M-\zeta\) for a primitive \(q\)-th root has modulus at least \(M-1>1\), and the product is positive by conjugation. Since \(\Phi_q(0)=1\), any prime divisor \(p\) of \(\Phi_q(M)\) divides neither \(M\) nor \(q\) and exceeds \(L\). The reduction of \(X^q-1\) is separable, so \(M\) cannot also be a root of any \(\Phi_d\) for a proper divisor \(d\mid q\). Its order is exactly \(q\), whence \(q\mid p-1\). Arbitrarily large \(L\) give unbounded primes. This proves both quantifiers in the theorem and the abstract.

## Independent finite checks

**Lines 145–147 — CORRECT, COMPUTED.** I wrote independent Python checks from the definitions. I also read `programs/check.py` and `programs/matrices.py` and ran `run_checks.sh` sequentially. It exited successfully, verified the manifest, and matched both saved outputs byte for byte.

| Check | Independent result |
|---|---|
| Signed seed | All 45 occurrences, all 99 signed counts equal to one |
| Allowed differences | Enumerated all \(9^4\) points. Each coordinate kernel has 336 allowed steps and each signed kernel has 288 |
| Routing | All \(11\cdot729\) offsets covered exactly once by the increment coordinates. All 18 negatives paired for every form |
| Plane | All 81 points distinct, all eleven histograms uniform, also for all 45 seed translates |
| Counts | \(b_0=314930,\ r=4185105793,\ q=677987138466,\ k=67120726708134\) |
| Formal star | Two choices of neighbors over \(\mathbb F_5\), including the release choices. Each gave 23,529 positives and 23,519 negatives, with ten positive zeros per form counted with residue multiplicities |
| Cyclic controls | At \(27,45,65\), all eleven permutations, all six row differences before and after addition, and the adder passed |

**Matching cross-check — CORRECT, COMPUTED.** I also enumerated all sums of two allowed steps for each type. Their sumset was the entire 729-element kernel in each of the eleven cases. This gives a separate check of the routing argument. Fix an allowed \(U\). For each paired \(x,y\), choose allowed \(a,b\) with \(a+b=y-x+U\). Take the provisional edge based at \(t=x+a-U\). The two new edges \(x\to t+U\) and \(t\to y\) have differences \(a,b\). Using the initial negative’s serial number as the layer prevents reuse even at repeated bases. I checked all 198 such replacements and the nine leftover residues for each form.

**Formal star — CORRECT, COMPUTED.** I generated the alternating subsets by successive doubling, represented each kernel restriction by three coefficients in its own variable block, and normalized by the first nonzero coefficient modulo five. Within each residue and projective class I compared the original coefficient vectors and signs. Every nonzero class had exactly two equal vectors of opposite signs. The zero multiplicities were the histogram of the ten leaves other than the leaf of the projected type. This checks the local example in `check.py`, lines 118–176. The general separation argument above covers larger graphs.

**Source examples — CORRECT, COMPUTED.** I transcribed the first column of Lu’s Table 3 independently. With the common seed \((0,1,-1,0)\), the remaining seeds were as follows. [Lu, Table 3 and Example 4.5](https://arxiv.org/pdf/2612.20554v1#page=11)

- \(27\): \((2,3,10,8),(4,8,20,6),(6,22,12,8),(9,11,14,1)\).
- \(45\): \((17,18,11,2),(15,37,10,14),(12,26,14,14),(21,29,7,10),(22,9,25,0),(4,13,39,2),(2,3,5,0)\).

For each seed \(P=(a,b,c,z)\), I took the union of \(\rho^j P,\rho^j\sigma P\) for \(0\le j<3\), where \(\rho P=(b,c,a,z+n/3)\) and \(\sigma P=(-a,-c,-b,-z)\), reducing modulo \(n\). This yielded exactly \(n\) distinct quadruples in each case. Direct tests on the columns from §1 passed.

**Order 65 — CORRECT, COMPUTED.** A complete description of the release example uses \(H=\{1,3,4,9,10,12\}\) modulo thirteen. For each \(r=0,\ldots,4\), take the multiset of parameters
\[
[0,1,2]\ \sqcup\ [h,2h:\ h\in H\setminus\{1\}].
\]
For each parameter \(t\), use the quadruple
\[
(26r+40t,\ 26r+80t,\ 26r+160t,\ 0)\pmod{65}.
\]
The CRT coefficients select \(r\bmod5\) and the indicated multiples of \(t\bmod13\). The signed slopes modulo five are \(\pm1,\pm3\), and modulo thirteen they are \(\pm1,\pm3,\pm5,\pm7\), all units. The two cosets partition the nonzero parameters. Replacing \(2\) by \(4\) in both lists gave exactly 35 distinct values in **each** of the eleven projections, confirming the collision control in `matrices.py`, lines 50–69.

## What failed and what I did not check

**PROVED — No mathematical GAP or WRONG claim found.** The abstract’s reference to negative entries is most precise if read as referring to the expanded and balanced list. The original 18 negative occurrences are vertices of the construction. The coset representatives are the final negative **projections** in each group. Lines 90–111 make the distinction explicit.

**COMPUTED — Reproduction limits.** The supplementary PDF linked at line 154 was inaccessible through the web tool. I checked the bound against the cited book and a separate published application. I also corrected a displacement error in my own alternative routing check and a Python compatibility issue before rerunning the independent tests successfully.

**OPEN / not checked.** I did not materialize the full matching graph, specialize the theorem-scale polynomials, or generate a matrix at a prime above \(B\). I did not reprove the multiplicative Weil bound, independently establish the historical spectrum cited by Lu, audit all earlier searches, or verify the search history and authorship statements at lines 5 and 149. The finite tests cover the ranges stated above. The full-size conclusion rests on the proof in §§1–6.
