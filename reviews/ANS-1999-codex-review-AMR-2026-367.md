# Referee report on *Counting Einstein metrics on three full flags under a coefficient bound*, version 1

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-367](../papers/flag-einstein-counts/paper.md), version 1, in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work and reviewed the revisions. The referee found a false cut identity. The overlap reviewer verified the corrected expansion and the independent compactness argument, then checked the saved boxes without rerunning the cover. The added attribution received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `46de615aadef92bddb516473efbf58affdc5a33f917845a5dfd74c6881dbe8ac`.

GAP

**PROVED — GAP in the submitted proof, repaired below.** The three-member cut identity in `paper.md:63–69` is wrong. For \((a,b,c)=(1/16,1/4,1)\), the weighted sum is \(-203/64\), while line 66 gives \(-27/64\). The corrected expression still gives the required upper bound. The repair preserves the constant \(112\), the search domain, and every subsequent computation.

**COMPUTED — CORRECT after that repair.** I reproduced all five searches and independently certified the 21 representative roots, the inclusion of all 154 terminal boxes, the orbit sizes, the volume separation, and the C3 fixed sets. Under the stated binary64 assumptions, the resulting counts are as follows.

| Full flag | Positive labelled solutions | Isometry classes at Einstein constant one |
|---|---:|---:|
| \(SU(5)/T^4\) | 396 | 12 |
| \(SO(7)/T^3\) | 48 | 5 |
| \(Sp(3)/T^3\) | 64 | 4 |

**PROVED — CORRECT.** The argument in §6 also covers homogeneous metrics with an unspecified transitive group. Thus the distinction between counting invariant metrics for a given presentation and counting arbitrary homogeneous metrics introduces no additional classes here.

**OPEN in this report.** The other two cases of the five-space conjecture, \(SU(6)/T^5\) and \(SO(8)/T^4\), are outside the certificate.

## 1. Source, scope and equations

**PROVED — CORRECT, `paper.md:9–19, 214–216`.** I compared the question with Theorem E and the conjecture immediately following it, the normalization with §§2.2–2.3, and the data with §§6.1–6.3, including Tables 2–3 and Remark 6.1. The conjecture concerns homogeneous Einstein metrics up to isometries. The source uses Einstein constant one, and Table 3 counts isolated solutions without multiplicity. The three pairs of counts agree. The draft’s assertions of completeness and simplicity require the additional proof reviewed below. The opening and closing scope agree. [Bettiol and Friedman, *Counting Homogeneous Einstein Metrics*, pp. 2, 4, 6–7, 22–25](https://arxiv.org/pdf/2509.09830)

**PROVED — CORRECT, `paper.md:23–35`, `cover.cpp:189–224`, `isolate.py:8–49`.** The real root planes are inequivalent irreducible torus modules because their characters differ up to sign. On each plane an invariant inner product is a scalar multiple of the fixed inner product. In the source’s equation (1.2), \(d_i=2\) and \(b_i=1\). The two orders of \(j,k\) give, after multiplication by four and substitution \(w_i=1/x_i\),

\[
4r_i=2w_i-\sum_{T\ni i}l_T
\left(w_i\frac{w_j}{w_k}+w_i\frac{w_k}{w_j}
-\frac{w_jw_k}{w_i}\right).
\]

No repeated-index triple contributes because the root systems are reduced and the zero weight belongs to the isotropy algebra. The source’s correction for the B sum root includes both types of mixed edge terms and the two short roots. These all occur in the draft. [Source, equation (1.2), Table 2 and Remark 6.1](https://arxiv.org/pdf/2509.09830)

I also reconstructed the triples by enumerating ordered roots \(\alpha,\beta\) with \(\alpha+\beta\) a root, identifying opposite roots, and checking the root string through \(\alpha\) in direction \(\beta\). For string lengths \(p,q\) in the negative and positive directions, the weight in these coordinates is \(q(p+1)\|\beta\|^2\), with the Euclidean squared length divided by \(10,10,16\) in A, B, C respectively. All presentations of a given triple gave the same weight. The resulting incidences are as follows.

| Type | Triples | Incident weights by plane |
|---|---|---|
| A4 | 10 triangles of weight \(1/5\) | \(3/5\) everywhere |
| B3 | 4 edge triangles and 6 short-root triples of weight \(1/5\) | \(3/5\) on edges, \(4/5\) on axes |
| C3 | 4 edge triangles of weight \(1/8\) and 6 triples of weight \(1/4\) | \(3/4\) on edges, \(1/2\) on doubled axes |

For the edge triangles, cancellation requires an even number of sums. The third edge in `cover.cpp:209` is a difference precisely when the first two edge types agree. In C, either endpoint can supply the doubled axis. These checks account for all ten triples in each system.

**PROVED — CORRECT, `paper.md:37–49`.** At a global minimum \(a\), every incident \(F(a,b,c)\le a\), so \(E_i\ge(2-4/5)a>0\). At a maximum \(c\), \(F(c,a,b)>0\), giving \(q\le2\) after normalization. Homogeneity gives \(w=4y/q\) uniquely. In a subset meeting no triple exactly once, summing two entries of a triple gives \(2ab/c>0\) when \(c\) is excluded. Summing all three gives \(ab/c+ac/b+bc/a>0\). This proves the subset inequality.

**COMPUTED — CORRECT, `paper.md:49`, `tests.py:82–89`.** In edge order the example is

\[
w=(5,5,5/2,5/3,5/2,5,5/2,5/3,5/4,5).
\]

Independent rational substitution gave \(E_i=4\) for all ten entries. Its minimum is \(5/4\), so \(4>2\min w_i\). The supplied control also located it in a terminal box.

## 2. The compactness lemma

**PROVED — CORRECT, `paper.md:55–61, 71–77`, subject to the following repair for full triples.** Write \(P_a=bc/a\), \(P_b=ac/b\), \(P_c=ab/c\), and \(D=P_a-P_b\). In increasing order the three \(F\)-values are \(P_c-D,P_c+D,P_a+P_b-P_c\). A lower cut includes an initial segment, with ties included together. For one member use \(P_c\le a\). For two members the weighted sum is

\[
(a^{-1/2}+b^{-1/2})P_c-(a^{-1/2}-b^{-1/2})D
\le \sqrt a+\sqrt b\le2\sqrt h.
\]

**PROVED — WRONG, `paper.md:63–66`.** The sentence “After division by \(\sqrt c\) the sum becomes” is followed by

\[
t+t^{-1}-(t^{-1}-1)(t^{-1}-t)/s+(t+t^2)s^3-t^2s^4.
\]

With \(a=1/16,b=1/4,c=1\), we have \(t=s=1/2\) and \(P_a=4,P_b=1/4,P_c=1/64\). The weighted sum is

\[
4(-239/64)+2(241/64)+271/64=-203/64.
\]

The displayed expression gives \(-27/64\). It also fails as a general upper bound. For \(t=9/10,s=1\), the actual sum is \(10561/3645\), larger than the displayed \(2339/810\).

**PROVED — GAP, `paper.md:69`, repaired.** Substitute \(a=t^2s^2c,\ b=s^2c\). Then \(P_a/c=t^{-2}, P_b/c=t^2, P_c/c=t^2s^4\). The correct normalized sum is

\[
\boxed{t^2+t^{-2}-(t^{-1}-1)(t^{-2}-t^2)/s
 +(t+t^2)s^3-t^2s^4.}
\]

For \(0<t,s\le1\), the first group is largest at \(s=1\), where it is at most two because

\[
(t^{-1}-1)(t^{-2}-t^2)-(t^2+t^{-2}-2)
=\frac{(1-t)^3(1+t)}{t^3}\ge0.
\]

The derivative of the last group in \(s\) is \(s^2[3t+3t^2-4t^2s]\ge s^2t(3-t)\ge0\). Its maximum is \(t\le1\). The total is therefore at most \(3\sqrt c\le3\sqrt h\) before normalization. This proves the exact estimate needed in the cut argument, including \(a=b\) and \(b=c\).

**COMPUTED — WRONG as printed, `paper.md:66`.** My independent rational test evaluated \(F\) directly on all 3,600 pairs \(t=i/60,\ s=j/60\), \(1\le i,j\le60\), at \(c=1\). The printed equality held in 60 cases. The corrected expression agreed in all 3,600 cases and the normalized sum never exceeded three.

**PROVED — CORRECT after repair, `paper.md:71–87`.** For the target triple with \(a<b\), put \(h=a\). Exactly one member is included and contributes at most \(\sqrt a-D/\sqrt a\). Bound each other triple by its number of included members times \(\sqrt a\). Total incident weight is at most \(4/5\), so the sum of the weighted \(F\) contributions is at most \(\#H\sqrt a-l_TD/\sqrt a\). It is also strictly positive since it equals \(q\sum_{i\in H}1/\sqrt{y_i}\). Thus \(l_TD\le2\#H\,a\). The two excluded members give \(\#H\le8,7,7\) for A, B, C respectively. The constants are at most \(80,70,112\). When \(a=b\), \(D=0\).

A gap of ratio **at least** \(R\) rules out any triple with exactly one low member by \(D/a\ge(b/a)^2-1>112\). The low set therefore gives \(q\le2m/R\). At the least high member \(m\), an all-high triple has \(F\le m\). Two low neighbors give

\[
F(m,a,b)\le m(b/a+a/b)\le2m+D\le(2+112/R)m.
\]

The resulting lower coefficients for \(E_{i(m)}/m\) are at least \(2-(2+112/128)3/5=11/40\) in A and \(2-(2+112/256)4/5=1/20\) in B and C. Both exceed \(2/R\). Thus equality at the gap threshold is excluded as well. The products of the gap limits are \(128^9=2^{63}\) and \(256^8=2^{64}\), proving the strict floor. For the middle coordinate \(F(b,a,c)=D+P_c\le D+b\), and for the largest the preceding calculation applies. Together these prove the cap at line 87.

## 3. Exhaustive search and arithmetic

**PROVED — CORRECT, `paper.md:91–96`, `cover.cpp:35–41, 189–224`.** In A, after orienting the maximum edge, its endpoint interchange and permutations of the other three vertices act transitively on the six adjacent edges. After selecting 02, swapping 3 and 4 gives the remaining order. In B and C the two sorts of maxima exhaust the root lines. For pivot 0 the endpoint swap preserves the difference line and the sign of axis 2 is still free. For pivot 6 the remaining two axes can be sorted and their signs chosen independently. The code’s common comparisons \(6\ge7,\ 1\ge4\) and extra comparisons \(7\ge8,\ 0\ge3\) for pivot 6 implement those choices using index notation. All ties survive. These chambers can overlap, which is harmless for an upper cover.

**PROVED — CORRECT, `paper.md:100–121`, `cover.cpp:22–100`.** The coefficient of the reciprocal of each neighbor in \(F\) is positive, so separate convexity gives the corner maximum. AM–GM gives \(2x-UV/x\). For the ordered alternative write the first neighbor’s contribution as \(u'(x^2-v'^2)/(xv')\). Its coefficient is positive and decreases in \(v'\) for \(v'\le V<x\), giving the factored lower estimate. The other term is at least \(xv/U\).

For fixed neighbors the derivative of \(F\) is \(u'/v'+v'/u'+u'v'/x^2\). The extreme ratios occur at opposite corners, and the derivative of \(E_i\) increases in \(x\). The left cap has slope two, within the allowance for the upper derivative of \(F\). At the right the code restores exactly the weighted \(uv/b_i^2\) for a selected cap. This permits use of the cap at the unknown solution even if it would fail for a nonsolution at an endpoint. The convex upper estimate uses the uncapped lower estimates for \(F\).

For a solution \(x\), \(q\ge L_a+d(x-a)\) and \(q\le U_b-d(b-x)\). These imply both endpoint moves when \(d<0\). If \(d\ge0\), the range intersection already catches either incompatibility. The mask closes under adding a third member to two marked members. Its nonempty complement would meet no triple once and would have every upper bound strictly below \(q_{\min}/2\), which is impossible. Sequential intersections only shrink the input box and preserve these necessary conditions.

**PROVED — CORRECT, `paper.md:125–137`, `cover.cpp:102–187`.** The remainder follows by subtracting \(1+t_j+t_k-t_i\) from \((1+t_j)(1+t_k)/(1+t_i)\). Each denominator monomial has signs \(+,-,-\) in its three rows, as implemented. The pivot’s relative displacement is zero in these terms. Its column represents \(q-1\) with derivative \(-1\) in every row. From \(f+Jt'+R=0\), multiplying by any stored \(B\) gives \(t'+Bf=(I-BJ)t'-BR\). Thus a poor inverse only weakens refinement. The guards skip refinement conservatively. Both children share a stored endpoint, and every unsplit survivor is emitted. All five runs finished without either abort.

**PROVED — CORRECT under the stated arithmetic assumptions, `paper.md:141–147`, `cover.cpp:11–12, 23–33, 48–98, 119–161`.** I checked the directions and budgets against the actual expressions, including the following boundary cases.

- The corner groups have opposite biases. The ordered lower formula has a positive factored difference and a downward bias. For the basic lower formula the final subtraction can round upward. Its absolute error is covered by the upper-equation padding. The cap comparison selects between two valid propagations, with the right derivative correction taken on the same branch.
- For a derivative sum \(2-S\), the adjustment uses \(4-(2-S)=2+S\). The factor \(2^{-38}=32768u_0\) dominates the stated \(64u_0\) error and the final adjustment rounding. The extra slope has only positive summands. Clipped upper estimates for \(F\) lie in \([-256,115]\). For the other direction the positive contributions to the absolute sum are bounded using \(2+0.8\cdot256\), so twice that quantity is below 420. Consequently the two accumulation budgets in line 144 fit their pads. A slope displacement exceeding 512 cannot give a positive lower candidate. For a feasible move the displacement is at most the width, hence at most one. If the demanded move exceeds one, the rounded and shortened move either falls short of the demand or already excludes the full unit interval.
- The test \(a_i\ge0.78b_i\), allowing for rounding, gives a relative half-width below \(0.13\). The stored midpoint and width errors are covered by \(8u_0\) in relative radius. For \(g=(s+t)(s+v)/(1-s)\) the sum of the absolute partials on the stated cube is at most \(4(0.28)/0.86+0.28^2/0.86^2<2\). There are at most twelve weighted monomials per row and the guard skips values above eight. The input and dot-product budgets of lines 145–146 therefore apply. The four explicit charges sum to \(275{,}320u_0M\), below \(10^6u_0M\), and \(2^{-29}=2^{24}u_0\). The padding has room for its own rounding.
- The coordinate floor, the fixed pivot and intersections with prior intervals keep the scalar denominators positive. Spacing above the floor is at least \(2^{-116}\). The elimination pivots have magnitude at least \(10^{-10}\) when used, and each unprocessed column entry divided by its selected pivot has magnitude at most one before rounding. This bounds growth of the unprocessed rows by a factor slightly above two per stage, while normalization costs at most about \(10^{10}\) per stage. Even the looser ten-stage bound in line 147 lies within binary64 range. The accepted matrix has entries of magnitude below \(10^7\). The later proof treats those stored numbers as exact.

## 4. Finite verification and root counts

**COMPUTED — CORRECT, `paper.md:151–163, 210`, `run_checks.sh:1–24`, `output/A.txt`, `output/B.txt`, `output/C.txt`.** I compiled the supplied C++ source with C++17, `-O3 -fno-fast-math -ffp-contract=off`, ran each type separately, then ran the two Python programs with assertions enabled against the replayed outputs. All five output files matched byte for byte. The distribution manifest also matched.

| Type | Pivot | Replayed nodes | Replayed terminal boxes |
|---|---:|---:|---:|
| A4 | 0 | 93,047,623 | 74 |
| B3 | 0 | 18,821,091 | 0 |
| B3 | 6 | 29,323,427 | 43 |
| C3 | 0 | 23,773,357 | 37 |
| C3 | 6 | 8,685,511 | 0 |

**PROVED — CORRECT, `paper.md:163–178`, `isolate.py:36–113, 115–135`.** For each monomial the three absolute derivative magnitudes are monotone in the respective numerator and denominator factors. Their extrema occur at opposite simultaneous perturbations. Each is convex along the line increasing numerators and decreasing denominators, so the increase bounds the decrease. Accumulating in all three affected rows is valid by the triangle inequality. The computed norm bounds imply \(\|I-BE'(z)\|_\infty<1/2\) throughout the large cube. In particular \(B\) is invertible. The center defect and the Lipschitz bound give a self-map of the small cube. Banach’s theorem gives existence there and contraction gives uniqueness throughout the large cube. Invertibility of \(BE'(z)\) proves simplicity, also in the original positive \(x\) coordinates since taking reciprocals has invertible derivative.

**COMPUTED — CORRECT, independent rational verification of `paper.md:163–186`.** My checker used the printed centers as proposals, formed the Jacobian from the signed denominator monomials, inverted the center Jacobian by exact rational elimination, and compared both extrema of every derivative magnitude with its center value. It searched all Weyl images for a covering cube for each box. For exact binary endpoints \([a_i,b_i],[q_-,q_+]\) it used \([4a_i/q_+,4b_i/q_-]\). All denominators were positive. The following are rounded-up bounds on the maxima over every representative or box of the indicated type.

| Type | Representatives | Maximum center correction | Maximum contraction bound | Maximum required box radius |
|---|---:|---:|---:|---:|
| A4 | 12 | \(4.89\cdot10^{-11}\) | 0.140 | 0.000374 |
| B3 | 5 | \(4.78\cdot10^{-11}\) | 0.159 | 0.000591 |
| C3 | 4 | \(4.98\cdot10^{-11}\) | 0.455 | 0.000513 |

These satisfy the required thresholds \(5\cdot10^{-9},1/2,10^{-3}\). In particular, the C3 contraction bound is below \(1/2\) even with the independent inverse and variation calculation. The search and inclusions cover all positive zeros, including any hypothetical singular or nonisolated ones. The cube argument excludes both possibilities.

**PROVED and COMPUTED — CORRECT, `paper.md:180–186`, `isolate.py:123–135`.** A Weyl action fixing a center preserves the small cube and hence fixes its unique solution. Distinct images of that center differ in some coordinate by more than \(2\cdot10^{-8}\). I generated the actions on root lines and checked separation and disjointness of the center orbits. The orbit sizes were

- A4 — \(60,60,60,60,60,15,20,30,5,15,10,1\), totaling \(396\).
- B3 — \(24,12,6,3,3\), totaling \(48\).
- C3 — \(24,12,24,4\), totaling \(64\).

Each real plane contributes \(x_i\) to the volume multiplier, giving \(\prod_i w_i^{-1}\). I compared all pairs of rational product intervals within each type. The smallest relative gaps, measured as the next lower endpoint divided by the preceding upper endpoint minus one, exceeded \(0.0001120,\ 0.003509,\ 0.0000427\) respectively. Distinct orbits therefore have distinct volumes. Weyl representatives give isometries within each orbit, so arbitrary isometries give precisely the reported classes.

**COMPUTED — CORRECT, `paper.md:188`, `tests.py:59–81`.** I applied all 12 signed swaps to the 64 C3 centers using signed coordinate transformations on the roots followed by passage to lines. For each of the three axis pairs, signs \(++\) and \(--\) each gave the fixed-count vector \((0,2,0,2)\) in certificate order. Signs \(+-\) and \(-+\) each gave \((0,0,0,0)\). Separation and uniqueness transfer these results to the exact roots.

**COMPUTED — CORRECT, `paper.md:210`, `tests.py:4–57, 82–89`.** The three shifted-center and three missing-triangle controls were rejected. The indexing, chamber, symmetry and exact A4 controls passed. The missing-triangle control changes the isolation system while retaining the original cover. Its scope is a consistency test for that mismatch. The independent root enumeration and inspection of `cover.cpp:193–212` establish the match of the actual systems.

## 5. Homogeneous presentations

**PROVED — CORRECT, `paper.md:192–196`.** The simply connected cover of the original group has connected torus isotropy, giving a simply connected quotient. Even-dimensional Bruhat cells give positive Euler characteristic. For a homogeneous metric the compact isometry group acts transitively, and its identity component has the same orbit dimension. Its open orbits on the connected manifold give transitivity. The stabilizer is connected by the homotopy sequence. A dense one-parameter subgroup of a maximal torus has a vector field with a zero, so the whole torus fixes that point. Conjugate the stabilizer accordingly. The connected center lies in this torus and fixes every point by transitivity. Effectiveness eliminates it.

In the simply connected semisimple cover, the connected stabilizer contains the product torus. Its complexified algebra is the torus algebra plus root spaces, each supported in a single simple factor. Thus the stabilizer splits as the product of the connected subgroups of these factors. No factor acts trivially at Lie algebra level. In the sequence for each quotient \(G_j/K_j\), the map from \(\pi_3(G_j)\otimes\mathbb Q\) to \(\pi_3(G_j/K_j)\otimes\mathbb Q\) is onto since \(\pi_2(K_j)=0\). A nonabelian \(K_j\) contains a root \(SU(2)\) up to finite kernel. The Cartan three-form restricts to a nonzero volume form there because the ambient invariant inner product restricts to a positive multiple of the simple one. Thus the image of \(\pi_3(K_j)\) has rational rank one. Toral isotropy gives zero image. The original flag has rational third homotopy rank one by its torus fibration, so exactly one factor is a full flag.

**PROVED — CORRECT, `paper.md:198–206`.** For a simple full flag the rational coinvariant ring is generated in degree two and the kernel in symmetric degree two is the invariant quadratic line. Its tensor has full rank. In the product decomposition the full flag factor supplies a nonzero relation supported on its own degree-two space. Since the total kernel is one-dimensional and its generating tensor has full rank, the other factors have no degree-two cohomology. Generation in degree two would then give no positive-degree cohomology on restriction to any other factor, contradicting its nonzero top class. This rules out every extra factor.

The rank and number of positive roots leave A4 or the pair B3, C3 as stated. The integral relation can be tested in the symmetric algebra of the weight lattice because the integral degree-four group is torsion free. In C3 the primitive relation reduces to \((e_1+e_2+e_3)^2\) modulo two. In B3 substituting \(e_3=2h-e_1-e_2\) gives

\[
\tfrac12\sum_i e_i^2=e_1^2+e_2^2+e_1e_2+2h^2-2h(e_1+e_2).
\]

The coefficient of \(e_1e_2\) proves primitivity and prevents the reduction from being a square. In characteristic two this square property is invariant under a change of basis. The two flags are therefore distinguished intrinsically. Conjugacy of maximal tori now gives the required invariant presentation. This justifies the unrestricted homogeneous interpretation of the three isometry counts.

## What failed

**PROVED — WRONG at `paper.md:66`, GAP at `paper.md:69`.** Replace the first group of line 66 by \(t^2+t^{-2}-(t^{-1}-1)(t^{-2}-t^2)/s\) and replace the algebraic identity at line 69 by the one in §2 of this review. The rest of the proof uses only the upper bound of three. The corrected calculation supplies it with the same constants. I found no counterexample to the three counts.

## What I did not check

- I replayed the full C++ traversal and audited its pruning and rounding arguments. I did not implement a second exhaustive search or formally verify the compiler, processor, or floating-point operations.
- I used the source’s homogeneous Ricci formula and standard Lie-theoretic and topological results. I did not rederive all of those results from first principles or audit the earlier papers’ continuation runs.
- I checked the positive cone for A4, B3 and C3. I did not check the indefinite or complex counts, A5 or D4.
