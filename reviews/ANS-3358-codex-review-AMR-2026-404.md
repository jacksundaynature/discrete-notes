# Referee report on *Shared inequalities for the relaxation complexity of the standard simplex*, version 1

> *Editorial note (2026-12-30, added at publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of version 1 of [AMR-2026-404](../papers/simplex-relaxations/paper.md) in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the construction and obstruction and independently reproduced all five finite box counts. No proof repair was required. The publication edits received no further referee review. The referee’s own check programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading replaces the original heading. This note and any missing final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `ccb9def09fc5201335a6eb4c47a2f039c0310a8ae00dcff665358126bfd80587`.

CORRECT

**PROVED — CORRECT.** The construction gives \(1\le c\le2\). The maximum reusable number of blocks is exactly \(B_t=\binom{t}{\lfloor t/2\rfloor}\) for the paired tests of §3. The finite upper bound on block size also holds. I found no missing mathematical case or incorrect quantifier.

**COMPUTED — CORRECT.** Independent enumeration reproduced all five accepted sets, all five extra points, the antichain counts and maxima through \(t=5\), and the record counts and capacities through \(t=6\). The release runner verified the checksums and reproduced both saved outputs byte for byte.

**OPEN.** The arguments leave the exact unrestricted value of \(c\) undetermined. In particular, the theorem on reusable blocks supplies no unrestricted lower bound of 2.

Line references below refer to `paper.md` in the reviewed release.

## 1. Source, definitions and question — CORRECT / PROVED

**Lines 9–15, 53, 126–127.** I read the definitions in §1 and the construction and question in §§2–3.1 of Averkov, Keil and Weltge. The real polyhedron, ambient integer lattice, facet minimum, discrete simplex, base-two logarithm and limsup agree. The quotation on line 15 is exact and appears on page 3 after (2). In (1), the source’s \(d\) corresponds to the report’s \(n\). The additive term is \(2k\). Substituting \(k=3\) in (2) gives \(6/\log_2 3=6\ln 2/\ln 3\) after division by \(\log_2 d\) and passage to the limsup. [Averkov, Keil and Weltge, §§1–3.1](https://arxiv.org/pdf/2606.11852v2#page=3)

I checked Theorems 1.2 and 2.2 and the lower-bound argument in §2 of Averkov and Schymura. Theorem 1.2 has the strict inequality and threshold \(d\ge4\) stated on line 15. Indeed, \(\mathop{\mathrm{conv}}\nolimits(\Delta_d)\) consists of nonnegative vectors with sum at most one. Its integer points are precisely \(0,e_1,\ldots,e_d\), and these affinely span dimension \(d\). Thus all hypotheses hold. [Averkov and Schymura, Theorem 1.2 and §2](https://arxiv.org/pdf/2003.07817#page=3)

## 2. Shared inequalities — CORRECT / PROVED

**Lines 17–21 and 34–49.** Deleting the last coordinate on \(E_N\) has inverse
\[
x\longmapsto (x_1,\ldots,x_{N-1},1-\textstyle\sum_a x_a).
\]
Both maps preserve integrality, and the images of the unit vectors are exactly \(\Delta_{N-1}\). Their affine span is all of \(E_N\), so every relaxation there has full relative dimension. A minimum exists because the convex hull is a relaxation and the possible facet counts are nonnegative integers. An irredundant half-space description in this affine space has one inequality per facet. Substituting the missing coordinate therefore incurs no extra inequality.

For a row of length \(D\ge1\), put \(u=2^{1/D}\). Eisenstein at 2 gives \([\mathbb Q(u):\mathbb Q]=D\), including degree one. A rational dependence among \(1/2,u/2,\ldots,u^{D-1}/2\) would give a nonzero polynomial of degree below \(D\) vanishing at \(u\). Also \(1/2\le u^a/2<1\) for \(0\le a<D\). The argument requires independence only within each row. Empty rows require no coefficients.

**Line 51.** Every unit vector passes because its aggregate is a unit vector, its incident heights are one and its nonincident forms and heights vanish. Conversely, both inequalities in a nonempty row imply \(H_r\ge |F_r|\ge0\). At an integer point the heights are integral, and
\[
\sum_r H_r=\sum_i |S_i|b_i=w.
\]
Consequently at most \(w\) heights are positive. Whenever \(H_r=0\), the form vanishes, so row independence forces each incident integer coordinate to be zero. This excludes even a nonzero block of mass zero incident to that row.

Every nonzero block now has its entire \(w\)-element label in the positive-height set \(T\). Some block is nonzero because the total mass is one. Its label equals \(T\), and distinctness rules out every other nonzero block. The surviving block equals the aggregate, which is integral and belongs to the chosen relaxation, hence is a unit vector.

Taking \(w=\lfloor t/2\rfloor\) provides the required labels for every \(1\le k\le B_t\). Pulling back the aggregate inequalities and adding at most two per row proves
\[
\mathop{\mathrm{rc}}\nolimits(\Delta_{kn-1})
\le \mathop{\mathrm{rc}}\nolimits(\Delta_{n-1})+2t.
\]
This includes \(k=1\) and unused rows. For \(n=1\) the aggregate equals 1 automatically, so the scalar construction has cost at most \(2t\).

## 3. Examples and asymptotics — CORRECT / PROVED

**Lines 23–30 and 53–55.** In the order \(12,13,14,23,24,34\), the four rows of the six-block example use block indices
\[
(1,2,3),\quad(1,4,5),\quad(2,4,6),\quad(3,5,6).
\]
For \(n=2\) each row has six coefficients \(2^{a/6}/2\), \(0\le a<6\), in block and position order. Its two inequalities, together with \(0\le y_2\le1\) for the aggregate, give \(4\cdot2+2=10\) inequalities in dimension \(12-1=11\).

Iteration from \(\Delta_1\) gives \(2+8\ell\) inequalities in dimension \(D_\ell=2\cdot6^\ell-1\). For \(D_{\ell-1}<d\le D_\ell\), substituting zero for the extra coordinates preserves exactly the required integer points. Since \(\log_2 d\ge 1+(\ell-1)\log_2 6\), the limsup is at most \(8/\log_2 6\). The comparison with \(6/\log_2 3\) reduces to \(3^2<2^6\).

For the scalar construction choose the least \(t\ge2\) with \(B_t\ge d+1\). Stirling’s formula gives \(B_t=\Theta(2^t/\sqrt t)\) for both parities. For large \(d\),
\[
B_{t-1}<d+1\le B_t,
\qquad
\log_2(d+1)=t-\tfrac12\log_2 t+O(1).
\]
The two adjacent estimates differ by \(O(1)\) on the logarithmic scale. First \(t=\Theta(\log d)\), then \(\log_2 t=\log_2\log_2 d+O(1)\). Doubling gives the expansion on line 27. Its equality describes the displayed construction cost. The bound on \(\mathop{\mathrm{rc}}\nolimits\) is one-sided.

## 4. Maximum reusable block count — CORRECT / PROVED

**Lines 59–75.** The first \(m=B_t+1\) blocks suffice whenever \(k>B_t\). At each position \(p\), repetitions among their strict-test sets give a comparable pair immediately. Otherwise, in a uniformly random permutation of \([t]\), a particular \(h\)-set is a prefix set with probability \(1/\binom th\). Prefix sets form a chain, so the probabilities for an antichain sum to at most one. Each is at least \(1/B_t\), proving the existence of distinct \(i,j\) with \(S_i(p)\subseteq S_j(p)\).

Attainability at \(k=B_t\) uses the full middle layer. Every row occurs because \(1\le\lfloor t/2\rfloor<t\), so there are exactly \(t\) tests. The construction works for every \(n\ge2\).

**Lines 77–85.** Fix the ordered pair and \(S=S_j(p)\). Outside \(S\), both vertices attain endpoints by inclusion and feasibility. The masses are \(e_i\) and \(e_j\) respectively, independent of position within each block. Lower-endpoint tie breaking therefore works even for zero-width intervals. Each outside row has at most four endpoint pairs.

For a class of size \(h+1\), fix \(p\) and use
\[
a_q=v_{iq}-v_{ip}-v_{jq}+v_{jp}\qquad(q\ne p).
\]
These integral directions preserve every block mass and the entire aggregate. Their \((i,q)\) coordinates give an identity matrix. For an affine form \(G_r\), its linear part applied to \(a_q\) equals
\[
[G_r(v_{iq})-G_r(v_{ip})]-[G_r(v_{jq})-G_r(v_{jp})].
\]
Both brackets vanish outside \(S\). Inside \(S\) only the margins at \(v_{jp}\) matter. The record need not include the interior status of block \(i\) there.

**Lines 87–94.** Write \(u_q\in\mathbb R^s\) for the remaining changes, \(s=|S|\). If \(h>s>0\), put \(C=1+\sum_q\|u_q\|_\infty\). The sums with coefficients in \(\{0,\ldots,N\}\) lie in \([-CN,CN]^s\). At most \((1+\lceil2CN/\varepsilon\rceil)^s\) boxes of side at most \(\varepsilon\) suffice. For large \(N\) this is below \((N+1)^h\). Subtracting two distinct coefficient choices in one box gives a nonzero integer vector with combined change of sup norm at most \(\varepsilon\). For \(s=0\) take any one direction.

Choose \(\varepsilon\) below every positive margin at \(v_{jp}\) in \(S\). The perturbed point retains \((b,y)\) exactly, so even arbitrary conditions on these data are preserved. The endpoints stay fixed, and all tests pass. A nonzero coefficient gives a nonzero coordinate in block \(i\), whose mass is zero. This excludes every unit vector and proves \(h\le s\).

There are at most \(m(m-1)\) ordered pairs. Summing the class capacities gives
\[
n\le m(m-1)\sum_{s=0}^t\binom ts4^{t-s}(s+1)
=m(m-1)(5+t)5^{t-1}.
\]
The two terms follow by evaluating \((4+x)^t\) and its derivative at \(x=1\). The bound is independent of all data varying with \(n\), which proves the claimed quantifier.

**Lines 96–98.** For \(f\) facets, \(f+2\) unit vectors with the same tight set yield \(f+1\) independent integral differences from the first. All tight forms have zero change. Applying the preceding approximation to the at most \(f\) strict forms gives a nonzero integral displacement feasible in both signs. If both resulting points were unit vectors, their midpoint could be a unit vector only if they coincided. Hence \(d+1\le(f+1)2^f\). For minimum \(f=O(\log d)\) this gives the lower factor 1.

It also verifies the strict bound on line 15 directly. For \(L=\log_2 d\ge2\), assuming \(f\le L-\log_2 L\) gives \(f+1\le L\) and \(2^f\le d/L\), contradicting \(d+1\le(f+1)2^f\).

## 5. Finite checks — CORRECT / COMPUTED

**Lines 102–110, `programs/boxes.py` lines 6–90, `programs/counts.py` lines 56–69.** My independent program `independent.py` split each vector into two halves and joined sums adding to one. I bisected \(2^{1/D}\) between adjacent multiples of \(10^{-15}\) using integer powers, raised the interval endpoints to each exponent, and used signed integer interval sums. I tested the rows before checking the aggregate. All required decisions resolved, and I compared the full accepted set with the set of coordinate unit vectors.

| \(t\) | \(w\) | \(n\) | \(R\) | Sum one | Pass rows alone | Pass all tests |
|---:|---:|---:|---:|---:|---:|---:|
| 4 | 2 | 1 | 2 | 1,686 | 6 | 6 |
| 5 | 2 | 1 | 1 | 8,350 | 10 | 10 |
| 3 | 2 | 2 | 2 | 1,686 | 12 | 6 |
| 4 | 2 | 2 | 1 | 69,576 | 12 | 12 |
| 2 | 1 | 3 | 3 | 9,156 | 54 | 6 |

The release code bounds \(2^{a/D}\) by taking the integer \(D\)-th root of \(2^{D\,\mathrm{bits}+a}\). Its comparison scale \(2^{\mathrm{bits}+1}\) accounts for the coefficient’s factor \(1/2\). The recursive coordinate range is exactly the intersection of \([-R,R]\) with the values leaving an attainable tail sum. The convolution counts each ordered vector by its successive partial sums.

**Line 120 and `programs/counts.py` lines 6–53.** I enumerated downward-closed families by splitting them into slices without and with the last element, requiring the second slice to be contained in the first. Taking maximal elements gives every antichain exactly once, since downward closure is the inverse. I also enumerated all \(9^t\) ordered word pairs for each \(1\le t\le6\), retaining those with left interior set contained in the right one.

| \(t\) | Antichains | Maximum | Records per ordered pair | Sum of class bounds |
|---:|---:|---:|---:|---:|
| 1 | 3 | 1 | 5 | 6 |
| 2 | 6 | 2 | 25 | 35 |
| 3 | 20 | 3 | 125 | 200 |
| 4 | 168 | 6 | 625 | 1,125 |
| 5 | 7,581 | 10 | 3,125 | 6,250 |
| 6 | — | — | 15,625 | 34,375 |

For every tested \(t,s\), the count with \(s\) right-interior positions was \(\binom ts4^{t-s}\). These are combinatorial records. The converse only needs an upper bound on how many a real system realizes.

## 6. Five controls — CORRECT / PROVED and COMPUTED

**Lines 112–118 and `programs/boxes.py` lines 93–103.** I reproduced all five admissions. Each vector has sum one and a negative entry.

1. **Repeated coefficients.** In the edge order above, \((1,0,0,-1,0,1)\) gives \(H=(1,0,0,1)\) and \(F=H/2\). The scalar aggregate is one.
2. **Weighted columns.** For columns \((2,0),(0,2),(1,1)\) and \(z=(1,1,-1)\), the heights are \(2-1=1\) in each row. Each incident list is \((1,-1)\), giving \(F=(1-\sqrt2)/2\in(-1,0)\). The scalar aggregate is one.
3. **Lower bounds alone.** For \((-1,1),(1,0)\), the aggregate is \((0,1)\), heights are \((0,1)\), and forms are \(((\sqrt2-1)/2,1/2)\). Both lower bounds hold and the first upper bound fails.
4. **Duplicate labels.** For \((1,-1),(0,1)\), the aggregate is \((1,0)\) and the first height is one. Writing \(u=2^{1/4}\), the first form is \((1-u+u^3)/2\). It is positive since \(u^3>u\), and below one since \(u^3<2\) and \(u>1\). The empty row imposes nothing.
5. **Dropped aggregate.** For \((2,-1),(0,0)\), the heights are \((1,0)\) and the forms are \((1-\sqrt2/2,0)\). Both pairs pass. The aggregate \((2,-1)\) fails nonnegativity.

## What failed

**PROVED.** All five weakened constructions fail as claimed. The third and fifth box runs also show why including the aggregate in the finite classification matters. I found no failed claim in the reviewed proofs or numerical tables.

**COMPUTED.** The environment denied the requested process-priority adjustment when launching my independent check. The small check still ran to completion. The release runner reported successful checksums and exact output matches.

## What I did not check

**OPEN.** I did not determine the exact unrestricted factor, the optimal finite threshold in line 70, or which combinatorial records can occur simultaneously in a real system. I did not independently reconstruct the historical search or access failures described on line 124, verify the authorship and review history on line 5, or test every Python version mentioned in the README. The independent enumerations cover the ranges displayed above. The unbounded integer claims and the quantification over real affine tests rest on the proofs.
