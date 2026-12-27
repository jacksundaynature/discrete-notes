# Independent review of AMR-2026-212, version 1

> *Editorial note (2026-12-27; added on publication, not part of the report).* The report is by OpenAI Codex (model gpt-6.2-sol) and is about version 1 of [AMR-2026-212](../papers/error-correcting-ld-triangular-king-grids/paper.md). The reviewer verified the bounds and three fixed-period minima. The rest of the period table was outside the review. The reviewer’s own verification programs are not included. In this copy the original title is moved above the verdict and this note is added; a final newline is added. Nothing else was changed. SHA-256 of the original report: `db5ee49758b4d0ea7ccd96bbef666650f425c2aedb2e50b629390159ec5bbbe9`.

CORRECT

The two strict lower bounds and both periodic upper bounds in `paper.md`, lines 13–16, check out. I independently enumerated the admissible windows, evaluated the supplied potentials in exact arithmetic, reconstructed the stack graphs, and verified three fixed-period minima. I also ran `programs/check_window.py` on both certificates and compared its tight patterns with mine.

| Grid | Strict lower bound | Periodic upper bound |
|---|---:|---:|
| King | \(8028706/18646875\) | \(22/51\) |
| Triangular | \(4519805243/9234000000\) | \(24/49\) |

Two wording clarifications would help. On line 54, “growing rectangles” should specify that both side lengths tend to infinity. On lines 99–102, the constraint counts depend on which redundant pairs the checker includes.

## 1. Lemma 1 and partial windows — CORRECT

**`paper.md`, lines 20–37. Proved.** At a detector, two states contribute one unit of Hamming distance exactly when their reports differ. This includes the two intruder sites for adjacent intruders, where the reports differ as \(2\) versus \(1\). The no-intruder state gives the closed-neighbourhood constraint.

Two radius-one observation balls intersect precisely when the centres differ in at most two coordinates. For distance two, choose the first report on one differing coordinate and the second on the other, retaining all common coordinates. For distance zero or one, either centre works. The reverse implication follows from the triangle inequality. This argument applies to infinite detector sets because the fault-free reports have finite support.

At graph distance at least three the closed neighbourhoods are disjoint, so the two domination inequalities give at least six distinguishing detectors. For a partially visible distinguishing set \(D\), even filling every exterior site leaves a requirement of \(3-|D\setminus(W+\tau)|\) inside. This proves the admissibility implication in lines 33–37.

## 2. Theorem 1 — CORRECT

**`paper.md`, lines 41–64. Proved.** I derived the finite-set estimate by changing variables in each translated sum. The cost term averages \(|S\cap(\Omega+w)|\) over \(w\in W\), so its excess over \(|S\cap\Omega|\) is bounded by the first term of \(E(\Omega)\).

For a symmetry \(\alpha\), the two potential arguments differ by the shift \(A_\alpha^{-1}t_q\), since
\[
\alpha^{-1}(w+t_q)=\alpha^{-1}(w)+A_\alpha^{-1}t_q.
\]
Here the second restriction in line 41 is indexed by \(w\mapsto w+t_q\) on \(L_q\), as implemented in `check_window.py`, lines 46–51. The affine offset cancels. The two sums over the common part of the translated domains cancel as well. Each remaining term has absolute value at most \(M_q\), giving exactly the symmetric-difference term in line 47. This verifies the sign, shift, and normalization in lines 58–62.

The ball formulas in lines 22–23 give an \(O(r)\) shell for each fixed shift and \(\Theta(r^2)\) volume, uniformly in the centre. The Følner conclusion follows term by term from the finite list of shifts. On a finite quotient every translation permutes the cosets, giving exact cancellation.

**Wording on line 54.** The rectangle assertion holds when both side lengths tend to infinity. If “growing” meant only increasing area, the triangular construction on lines 116–119 gives a counterexample. The rectangles \(\{0,\ldots,7n-1\}\times\{2\}\) have density \(2/7\). I recommend specifying “rectangles with both side lengths tending to infinity.”

## 3. Window certificates and gaps — CORRECT

**`paper.md`, lines 92–104. Exhaustive computation.** My checker `window.cpp` generated the windows and symmetry groups from lines 96–97, checked the coordinate order against each certificate, and constructed distinguishing sets from closed neighbourhoods and the two intruder sites. I generated displacements by adding two closed unit balls and translations by aligning a shape site with a window site. I pruned a partial assignment only when a fully assigned mask failed its required count.

I evaluated the two restrictions in window order using split bit-lookup tables. I summed over the generated group directly, which is equivalent to summing over all its inverses. With \(D\) the certificate denominator, I used the integer scale \(|W||\Gamma|D\). The following are the exhaustive results.

| Quantity | King | Triangular |
|---|---:|---:|
| Window cells / symmetries | 26 / 4 | 27 / 6 |
| Admissible patterns | 22,731,533 | 21,645,292 |
| Integer scale | 1,216,800,000 | 2,770,200,000 |
| Minimum numerator | 523,900,000 | 1,355,940,000 |
| Tight patterns | 190 | 643 |
| Next numerator minus minimum | 1,267,136 | 283,122 |
| Minimum \(\theta\) | \(31/72\) | \(93/190\) |
| Gap \(\varepsilon\) | \(1523/1462500\) | \(5243/51300000\) |

The shift supports and nonzero entry counts agree with lines 96–97. The largest absolute table entries were 893,061 and 2,057,472 respectively. Both evaluations use 24 signed lookups per pattern, so the scaled sums fit comfortably in signed 64-bit arithmetic. Both sets of tight bitmasks agreed exactly with `check_window.py`.

**Constraint counts, lines 99–102.** The reported 80 and 184 agree with `checkcert.cpp`’s displacement square \([-3,3]^2\). I regenerated the distinct positive-requirement constraints for three coordinate cutoffs.

| Displacement square | King | Triangular |
|---|---:|---:|
| \([-2,2]^2\), as in `check_window.py` | 71 | 141 |
| \([-3,3]^2\), as in `checkcert.cpp` | 80 | 184 |
| \([-4,4]^2\) | 80 | 198 |

Restricting to graph distance at most two gave 71 and 126. The extra pairs have disjoint closed neighbourhoods. The two partial domination inequalities already force their combined count, even with all exterior sites filled. Thus these differences affect the reported number of inequalities and leave the admissible patterns unchanged. A footnote identifying the enumeration used for “Cons.” would resolve the ambiguity.

**Negative control.** Setting all potentials to zero must fail the claimed window bounds. Among the independently enumerated tight patterns I found king patterns with 9 detectors and triangular patterns with 11. Their uncorrected costs \(9/26\) and \(11/27\) fall below the respective claimed minima.

## 4. Theorem 2 and box exclusion — CORRECT

### Strict improvement

**`paper.md`, lines 66–86. Proved.** Translation invariance applies the exclusion to every translate of \(B\). Each translated box therefore contributes at least \(\varepsilon\) to the sum of the nonnegative excess \(g=F-\theta\). For boxes contained in \(\Omega\), a site occurs at most \(HL\) times. Consequently
\[
HL\sum_{\sigma\in\Omega}g(\sigma)
\ \ge\ \varepsilon\left|\bigcap_{b\in B}(\Omega-b)\right|
\ \ge\ \varepsilon\left(|\Omega|-\sum_{b\in B}|\Omega\triangle(\Omega-b)|\right).
\]
Adding \(\theta|\Omega|\) after division by \(HL\) and using the upper estimate on \(\sum F\) gives line 68, including the boundary coefficient. The finite list of additional shifts gives the asserted limiting bounds. On a periodic quotient, summing over all starting cosets counts each coset \(HL\) times, including when several box positions represent the same coset.

### The stack graph and the supplied checker

**`paper.md`, lines 88 and 101–104. Proved reduction and exhaustive computation.** A valid all-tight box restricts to a walk on \(L\) vertices, hence \(L-1\) edges. Only this implication is needed. Constraints involving more than two stacks could further restrict walks, so omitting those constraints is sound for exclusion.

I inspected `programs/check_window.py` and ran it at \(H=6,L_{\max}=17\) and \(H=10,L_{\max}=18\).

- Lines 10–22 include the no-intruder shape and an orientation of every required displacement. Every shape contains the first intruder site, and a two-intruder shape contains both. The translation ranges cover the windows, stacks and adjacent unions in these runs.
- Lines 56–69 compare the new window with the entire existing overlap, merge consistent assignments, and test contained distinguishing sets. Any restriction of a valid code survives each stage.
- Lines 71–85 compare the right stack in its shifted coordinates. Line 82 tests containment in the union and excludes precisely the shapes wholly in either individual stack. Lines 83–85 count each site of the agreed union once and require at least three detectors on every crossing shape.
- Lines 86–89 start with all possible one-stack walks and repeatedly retain vertices having a successor in the preceding set. Induction gives the possible starting vertices of walks of the indicated number of stacks. This checks the width convention and allows repeated vertices.

My independent `boxes.py` represented site sets by integer masks, generated contained constraints from their centres, and propagated **endpoints** of walks. The supplied program propagates **starting points**, so the intermediate counts can differ.

| Quantity | King | Triangular |
|---|---:|---:|
| Height \(H\) | 6 | 10 |
| Stacks | 272 | 12,181 |
| Crossing constraints | 2 | 3 |
| Overlap-compatible ordered pairs | 154 | 10,702 |
| Edges after crossing checks | 154 | 10,702 |
| Surviving endpoints at width \(L-1\) | 6 | 1 |
| Surviving starts at width \(L-1\) | 6 | 1 |
| First empty width \(L\) | 17 | 18 |

For clarity, the crossing pairs in the coordinates of the left stack and its right neighbour were as follows.

- **King:** \((2,1),(4,1)\) and \((2,8),(4,8)\).
- **Triangular:** \((3,13),(5,11)\), \((3,13),(5,12)\), and \((3,13),(5,13)\). Their graph distances are \(4,3,2\), respectively. The first two are redundant by Lemma 1 and are included by the program’s coordinate cutoff.

All overlap-compatible pairs of actual tight stacks passed the crossing checks. The checks are present and operative. As a control, for each king crossing pair I filled the union with detectors except on its distinguishing set, keeping just the two intruder sites there. Both individual stack checks passed, the overlaps agreed, and the supplied `good` predicate rejected the union. For each triangular crossing shape, zeroing that shape in an otherwise full union also made `good` reject it. Those triangular controls also failed the individual stack checks. As a further control, both graphs admitted walks one stack shorter than the excluded width.

The exact improvements are
\[
\begin{aligned}
{\rm K}:\quad &\frac{31}{72}+\frac{1523}{1462500\cdot6\cdot17}
=\frac{8028706}{18646875},\\
{\rm TRI}:\quad &\frac{93}{190}+\frac{5243}{51300000\cdot10\cdot18}
=\frac{4519805243}{9234000000}.
\end{aligned}
\]
These establish the lower endpoints on lines 13–14 for arbitrary valid codes.

## 5. Periodic upper bounds and deletion controls — CORRECT

**`paper.md`, lines 106–119. Exhaustive computation on the two fundamental domains.** I parsed the coordinate lists and bitstrings separately and checked that they agree. For the king grid, the kernel of \(x-16y\bmod 51\) is the stated lattice, and \((-3,3)\) belongs to it. The triangular reduction is coordinatewise modulo seven.

I compared the ternary reports at each physical site before reducing detector membership modulo the period lattice. This preserves separate contributions from distinct sites in the same orbit. For each state representative I tested the no-intruder case and every nonzero displacement of graph distance at most two.

| Grid | Detectors / index | Comparisons | Minimum distance | Single-orbit deletions rejected |
|---|---:|---:|---:|---:|
| King | \(22/51\) | \(51(1+24)=1,275\) | 3 | 22 of 22 |
| Triangular | \(24/49\) | \(49(1+18)=931\) | 3 | 24 of 24 |

Every single-orbit deletion reduced the minimum to exactly two. Lemma 1 covers all remaining pairs. The lattice indices and detector counts give the upper endpoints on lines 13–14.

## 6. Cylinder method and three spot checks — CORRECT

**`paper.md`, lines 122–152, specifically lines 124, 130, 133 and 143. Proved method and three independently computed minima.**

Write \(v=ge\) with \(e\) primitive, and choose \(f\) with \(\det(e,f)=1\). A \(v\)-periodic assignment consists of layers indexed by \(t\in\mathbb Z\), each with \(g\) bits at \(tf+ke\), \(k\bmod g\). Every translated distinguishing set gives a finite-span inequality for each transverse shift. Coincident cylinder coordinates retain their multiplicities because the underlying plane sites are distinct.

With maximum layer difference \(W\), use \(W\)-layer words as states and consistent \((W+1)\)-layer words as edges. Charge the number of detectors in the appended layer. Every admissible bi-infinite sequence yields a walk. A cycle yields a periodic assignment of density equal to its mean weight divided by \(g\). In the rotational quotient, the accumulated rotation supplies the transverse shift after one circuit. Repetition closes that shift after finitely many circuits. Thus the quotient permits sheared periods.

For a proposed density \(p/q\), the integer inequalities
\[
q\,\mathrm{wt}(u,v)-pg+P(v)-P(u)\ge0
\]
give a lower bound by telescoping. They also cover nonperiodic walks on the cylinder. The potential is bounded on the finite graph, and averaging the layer counts over the \(g\) transverse translates changes a Følner average by \(o(1)\). The potential difference along \(f\) likewise contributes \(o(1)\). Dropping constraints gives a relaxation lower bound. Equality requires a cycle satisfying the full constraints. A full optimum attaining the relaxed mean must use only zero-slack edges in optimal components, which justifies the tight-subgraph test.

I inspected the shape construction, multiplicities, rotation convention, integer edge verification, and cycle checks in `programs/mmc_cyl.cpp`, particularly lines 55–92, 157–184, 950–969, 985–1015, 1141–1184 and 1284–1399. In particular, the omission of nonadjacent shapes with at most one common closed-neighbourhood site is sound since \(3+3-2\ge3\).

My `cylinder.cpp` used unquotiented words, all distance-at-most-two shapes, all transverse shifts, and partial constraints crediting all exterior sites. I checked the integer inequality on every retained edge, extracted a zero-slack cycle, and retested its periodic layers against every original projected shape with multiplicities.

| Grid and vector | Layers per edge | Enumerated edges | Attaining detector count / sites | Minimum |
|---|---:|---:|---:|---:|
| King \((-3,3)\) | 9 | 30,726,418 | \(22/51\) | \(22/51\) |
| King \((2,3)\) | 21 | 536,065 | \(7/15\) | \(7/15\) |
| Triangular \((2,5)\) | 21 | 400,671 | \(25/50\) | \(1/2\) |

**Controls.** Raising each target to \((1000p+1)/(1000q)\) gave negative total reweighted costs of \(-51,-15,-50\), respectively, on the attaining cycles. I also reran `check_cylinder.py` for the seven-layer king relaxation on line 124. It reproduced 120,983 states, 759,944 edges, 25 rounds, maximum potential 174, and rejection at \(22001/51000\). The periodic set on line 110 independently supplies the upper bound for this vector.

## What I did not check

- I did not recompute the remaining cylinder entries, verify the reported resource-limit outcomes, or exhaustively audit every optimization and fallback branch of `mmc_cyl.cpp`.
- I did not rerun the entire reproduction script or separately rerun `checkcert.cpp` and `check_sets.py`. I checked the certificate and periodic-set claims with my own programs and reran both supplied window checks and the specified king cylinder check.
- I did not review the historical attributions, external references, or search procedures used to obtain the supplied certificates and constructions. I did not search for additional certificates.
