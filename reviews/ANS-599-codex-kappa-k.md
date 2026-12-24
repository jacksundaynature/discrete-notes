**Referee report — exact values of \(\kappa_k(m)\)**

Reviewed manuscript: `paper.md`, Draft 2, SHA-256  
`c988dcc36b1a0476c0fbb669edb5828898520d9a5a7395f5c83a2be497f7851c`.

All manuscript line references below refer to this version.

**Overall mathematical verdict: PROVED.** Lemma 2 and Proposition 3 are correct, and they establish
\[
\boxed{\kappa_k(m)=(m-3)^{2^{k-1}-1}(m-3+2^k)+1}
\]
for every \(k\ge2\), \(m\ge4\), with \(m=4\) handled separately as stated. No mathematical GAP or WRONG step was found. The direct-source literature gap at lines 96–98 can be repaired using the findings below; no priority conclusion is drawn.

| Requested item | Manuscript lines | Verdict |
|---|---:|---|
| Lemma 2: construction and upper bound | 49–59 | **PROVED** |
| Weighted splitting induction | 51–59 | **PROVED** |
| Proposition 3: upper bound, including H | 65–72 | **PROVED** |
| Proposition 3: lexicographic construction and endpoint obstruction | 74–78 | **PROVED** |
| Evaluation of the sum and \(m=4\) treatment | 39–45, 61 | **PROVED** |
| Consequences for 055’s open points 1 and 2 | 25 | **PROVED** |
| Literature and methodological attribution | 61, 94–98 | **GAP in direct-source verification, repaired within the stated scope below** |

**1. Lemma 2: the lower bound is correct.**

At line 49, inserting \(p_i\) at a suitable end of each order makes every pair between \(p_i\) and an earlier point have type \(\varepsilon_i\).

If \(\sigma(\varepsilon_i)=L\), then \(p_i\) lies below all earlier points. Every earlier point consequently has exactly one predecessor of this type, and \(p_i\) has none. If \(\sigma(\varepsilon_i)=H\), the dual statement holds for successors. Later insertions use different types and do not change these counts.

An M-type never occurs. Thus the construction satisfies the whole pattern and gives
\[
s(\sigma)\ge1+j(\sigma).
\]

**2. Lemma 2: the weighted induction is correct, including all boundary cases.**

For clarity, write \(l_+,l_-,h_+,h_-\) for the four extension counts at line 57. Work in \(\pi_{i+1}\).

The last point \(a\) of the first \(l_++1\) points of \(A\) has rank \(l_++1\) within \(A\). The first point \(a'\) of its last \(l_-+1\) points has rank \(|A|-l_-\). Therefore
\[
|A|\ge l_++l_-+1
\quad\Longrightarrow\quad
a\preceq a'.
\]
Likewise,
\[
|B|\ge h_++h_-+1
\quad\Longrightarrow\quad
b'\preceq b.
\]

Because \(A\) and \(B\) are disjoint, \(a\ne b\). There are exactly two cases:

- If \(a\prec b\), every point of \(A^+\) precedes every point of \(B^+\), giving
  \[
  A^+\to_{\delta^+}B^+.
  \]
- If \(b\prec a\), then
  \[
  b'\preceq b\prec a\preceq a',
  \]
  so every point of \(B^-\) precedes every point of \(A^-\). This is precisely
  \[
  A^-\to_{\delta^-}B^-.
  \]

All previously imposed order relations remain valid on the selected subsets. Each branch retains the required sizes for its extension, so induction applies.

The permitted equalities \(a=a'\) and \(b'=b\) cause no problem: the strict comparison between \(a\) and \(b\) supplies the necessary strict separation. Zero values among the four counts also cause no problem, since every selected set still contains at least one point.

The weighting distinguishes the two conditions correctly. At a terminal type:

- L needs two lower points and one upper point;
- H needs one lower point and two upper points;
- M needs one point on each side.

Thus the lower-side threshold counts L-types, while the upper-side threshold counts H-types. Counting both kinds identically would lose the sharp conclusion.

Finally, at line 59, the first \(l+1\) and last \(h+1\) points of \(\pi_k\) are disjoint whenever
\[
n\ge l+h+2=j(\sigma)+2.
\]
They satisfy the claim for the empty prefix, contradicting the pattern. Hence
\[
s(\sigma)\le1+j(\sigma),
\]
and Lemma 2 follows.

**3. Proposition 3: the upper bound is correct, especially case H.**

The four label properties at lines 67–70 follow from the definition.

For property 3, if \(A_\varepsilon(x)\ge m\), take a witnessing initial segment of \(m\) points and combine its last two chain points into the final group. This gives an \(m\)-configuration.

For property 4, a witness ending at \(x\) with \(A_\varepsilon(x)=m-2\), followed by two distinct successors, gives
\[
\{u,u'\},c_3,\ldots,c_{m-2}=x,\{y,y'\},
\]
with exactly \(m\) points.

Now consider a class \(C\) with a fixed vector of merged labels.

For L, property 1 gives the required predecessor bound. For M, comparable points cannot have the same intermediate label, by property 2.

For H, the following pointwise formulation makes the argument particularly explicit. If \(x\in C\), then:

- when \(A_\varepsilon(x)=m-1\), \(x\) has no successor anywhere, since one would have label at least \(m\);
- when \(A_\varepsilon(x)=m-2\), \(x\) has at most one successor anywhere, by property 4.

Consequently every point of \(C\) has at most one successor of this type within \(C\). The manuscript’s pair-based argument at line 72 is equivalent and valid.

There are exactly \(q-2\) intermediate labels per M-coordinate, and one merged label for each L- or H-coordinate. Summing the bounds \(|C|\le s(\sigma)\) over all possible label vectors therefore gives
\[
n\le\sum_\sigma(q-2)^{K-j(\sigma)}s(\sigma).
\]

Empty classes do not affect this inequality. For \(m=5\), there are no intermediate labels: only patterns without M contribute, consistently with \(0^0=1\).

**4. Proposition 3: the matching construction is correct.**

At line 74, each coordinate order is a genuine lexicographic order: the priority order of positions is fixed, and the alphabet order at each position is either increasing or decreasing. Reversing selected alphabet orders preserves transitivity.

If distinct block words first differ at position \(\delta\), every pair between those blocks has type \(\delta\). Therefore:

> Two \(\varepsilon\)-comparable points in different blocks must have words first differing at position \(\varepsilon\), with their letters there increasing in the direction \(<_\varepsilon\).

This establishes the key assertion at line 76.

Choose one representative from each group of a hypothetical \(m\)-configuration. Their letters at position \(\varepsilon\) are nondecreasing. There are \(m-2=q+1\) representatives but only \(q\) letters, so consecutive representatives \(x_i,x_{i+1}\) have the same letter.

They must lie in the same block: otherwise their first differing position would be \(\varepsilon\), contradicting equality of their letters there. Since their pair has type \(\varepsilon\), the block cannot have M at that position. Its letter is therefore \(1\) or \(q\).

The endpoint argument at line 78 is also correct:

- If the letter is \(1\), any external point below \(x_{i+1}\) would need a smaller letter at \(\varepsilon\), which is impossible. Its predecessors therefore all lie in the same block, where L permits at most one. Both points of \(K_1\) are predecessors, a contradiction.
- If the letter is \(q\), every successor of \(x_i\) lies in the same block, where H permits at most one. Both points of \(K_{m-2}\) are successors, again a contradiction.

The index bounds ensure these are distinct groups: \(i+1\ge2\) and \(i\le m-3\).

An editorial clarification would help: equality of a letter does **not** place arbitrary points of the construction in one block. It does so here because the selected points are comparable in type \(\varepsilon\). The manuscript uses precisely that additional hypothesis.

Finally, the blocks need not coincide with the actual label classes of the upper-bound proof. Their sizes and avoidance property independently attain the same total, which is sufficient to prove equality.

**5. Theorem 1 and its stated consequences are correct.**

By Lemma 2,
\[
\begin{aligned}
\kappa_k(m)-1
&=\sum_{j=0}^K\binom Kj2^j(q-2)^{K-j}(1+j)\\
&=q^K+2Kq^{K-1}.
\end{aligned}
\]
The first contribution is the binomial expansion of \(q^K\); the second follows by distinguishing one of the \(K\) positions. This remains valid when \(q=2\).

Proposition 3 should not be applied at \(q=1\), where its multiplicities would become negative. The manuscript correctly treats \(m=4\) separately. In the induction of Section 2, requiring each side to have one more point than the number of extending types leaves two points on each side at a terminal type. Initially this requires
\[
2(K+1)=2^k+2
\]
points and forces a 4-configuration. The matching lower bound is supplied by [1, Theorem 3], whose construction and endpoint argument cover \(m=4\).

The examples evaluate to
\[
\kappa_3(5)=81,\qquad
\kappa_3(6)=298,\qquad
\kappa_4(5)=2305.
\]

For 055’s open point 1, the exact identity is
\[
\frac{\kappa_k(m)}{(m-3)^K}
=1+\frac{2^k}{m-3}+(m-3)^{-K}.
\]
For every fixed \(m\ge5\), this ratio is unbounded as \(k\to\infty\), and
\[
\frac{\kappa_k(m)}{(m-3)^K}
\sim1+\frac{2^k}{m-3}.
\]

For open point 2, with \(k\) fixed,
\[
(m-3)^K=m^K-3Km^{K-1}+O_k(m^{K-2}),
\]
and
\[
2K(m-3)^{K-1}=2Km^{K-1}+O_k(m^{K-2}).
\]
Hence
\[
\boxed{\kappa_k(m)=m^K-Km^{K-1}+O_k(m^{K-2}).}
\]
The second coefficient is indeed \(-K=-2^{k-1}\).

**6. Literature: the named-source verification gap can be repaired.**

**Humphries — verified literature.** Chapter 7 does give a bound for \(k\ge3\). Corollary 7.2.10, equation (7.1), states
\[
\kappa_k(m)\le g^{\circ(k-1)}(m),
\qquad g(x)=(x-1)^2+1,
\]
for \(k\ge2,m\ge4\). Since \(g(x)-1=(x-1)^2\), this is
\[
\kappa_k(m)\le(m-1)^{2^{k-1}}+1.
\]
Section 7.3 concerns two caterpillars; its numerical table contains only \(\kappa_2(m)\). I found no exact value for \(k\ge3,m\ge5\) in the inspected chapter or full-text searches for the relevant notation. [Humphries, Chapter 7](https://ir.canterbury.ac.nz/server/api/core/bitstreams/2bed26e5-f6ae-41af-a58c-37ffb04da516/content#page=87)

Elsewhere, Section 9.1, printed page 110, writes \(\tau_k(m)=\kappa_k(m)=\Theta(m^2)\) while referring to Conjecture 7.2.11. This is conjectural prose, not a proved general-\(k\) bound. The numbered conjecture itself asserts equality of the two thresholds. [Humphries, Section 9.1](https://ir.canterbury.ac.nz/server/api/core/bitstreams/2bed26e5-f6ae-41af-a58c-37ffb04da516/content#page=117)

**Snir–Yuster — verified literature.** I read Section 5 of the accessible arXiv version. Proposition 5.2 proves \(f(2,k)=2^{-k}\) using permutation separation. The final discussion defines \(h(k)\) and its caterpillar counterpart \(h^*(k)\), and states \(h^*(k)=2^k+2\). It supplies the forcing argument and sketches the recursive construction. I found no threshold theorem there for common subtrees with \(m\ge5\). The paper mentions MAST more generally in its introduction, but that is a different statement. [Snir–Yuster, Section 5](https://arxiv.org/html/2602.23096v1#S5)

The attribution at line 61 is substantively justified. A more precise description is:

> A type-dependent weighted refinement of the permutation-separation induction in Snir and Yuster, Proposition 5.2.

Their proof itself points to Alon–Maass, Lemma 2.1, for the related induction. Thus “weighted version of Snir–Yuster” reasonably describes the immediate methodological comparison, without establishing the historical origin of the method. Add the original paper as a direct reference. [Snir–Yuster, Proposition 5.2](https://arxiv.org/html/2602.23096v1#S5)

These findings repair the named-source checking at lines 96–98. They do not establish priority.

**7. Independent numerical checks and review limitations.**

**Numerical.** I wrote independent checkers without reading the supplied program sources. Their completed logs record:

- Exhaustive enumeration for \(k=3\), fixing the third order and trying all pairs of other orders on \(1\le n\le6\): **533,417 pairs**. For every one of the **81 patterns**, the maximum size was \(1+j(\sigma)\).
- Agreement between the configuration evaluator and direct checking of all induced quartet splits on **450 random tuples**, with \(k=2,3,4\) and \(4\le n\le8\).
- Verification of the upper-bound class conditions and class-size bounds for all avoiding instances in those tests, for \(5\le m\le8\).
- Construction checks for the following ten parameter pairs. Every construction had the predicted number of points and maximum agreement size exactly \(m-1\).

| \(k\) | \(m\) | Number of points |
|---:|---:|---:|
| 2 | 5 | 12 |
| 2 | 6 | 21 |
| 2 | 7 | 32 |
| 2 | 8 | 45 |
| 2 | 9 | 60 |
| 2 | 10 | 77 |
| 3 | 5 | 80 |
| 3 | 6 | 297 |
| 3 | 7 | 768 |
| 4 | 5 | 2304 |

The programs and logs are in the designated working folder: `classes.c`, `classes.log`, `verify.py`, and `verify.log`. Both completed checkers exited successfully. These computations support the review; the general mathematical verdict rests on the arguments above. I did not rerun the author’s supplied programs or verify their random-test totals.

Literature searches and source inspection were performed on **24 December 2026 JST**; the final clock reading was **21:59:57 JST**. The comparison used accessible extracted thesis text and Snir–Yuster’s arXiv version, rather than a comparison against the journal PDF. Searches covered the named works, their relevant numbered results, and occurrences of the caterpillar-threshold notation elsewhere in the thesis.

The frozen manuscript was read before every rederivation was completed, so the strict derive-before-reading protocol was not fully preserved. The computational implementations were independently written from the order and quartet definitions. No Lean process or subagent was used.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about Draft 2 of [AMR-2026-060](../papers/common-subtrees-of-caterpillars-exact/paper.md); its line numbers and the checksum refer to that draft. "055" is [AMR-2026-055](../papers/common-subtrees-of-caterpillars/paper.md). The statements are unchanged since then, and the proofs too, except for one sentence in the proof of the lower bound of Proposition 3 that states the point which part 4 of the report asks to clarify. The comparison with earlier work was rewritten according to part 6 of the report. These and the other changes listed in Section 7 of the paper were not reviewed. Version 2 added a Lean proof of Theorem 1 and Lemma 2, and bounds of Kleinman (2012) for two caterpillars, versions 3 and 4 extended the Lean proof, among others to Proposition 3 and to the consequences stated after Theorem 1, version 5 added to it that agreement by quartets is agreement as defined in the text, and version 6 states Theorem 1 there with this definition; this report does not cover these additions. The request number and the name of an internal folder were removed; nothing else was changed. The programs of the review and their logs are not included. SHA-256 of the original report: `43c8719fa44a6a4da44319f6e1c131c64a534b1ebff6b1cc1cc41839fe956bb2`.
