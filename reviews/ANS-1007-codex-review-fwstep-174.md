# Referee report on report 174, frozen v1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-174](../papers/frank-wolfe-adaptive-steps-distance-rate/paper.md), which it calls frozen v1; the line numbers refer to it. The corrections it asks for were made afterwards, and an argument from this report was added as Proposition 4; this was not reviewed again. The programs of the reviewer are not included. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `2b1cb346cd35c5b56db498405f8eebbbcada94cb2d43179b5d60d7c4b71378ac`.

**Theorem 1 and Corollaries 2–3 are CORRECT. I withdraw no mathematical claim from ANS-937, part D.** The fixed trapezoid answers the last-iterate rate question for the stated single-vertex update. The proof covers all admissible step sizes and all minimizing-vertex ties, path by path.

Two **GAP** findings need correction. Lines 9 and 79 omit hypotheses from the classical comparison. Line 88 describes rounded sequences as Frank–Wolfe trajectories. Two further statements are **WRONG** as written. Line 9 overstates the source’s upper bound, and line 73 denies an objective-gap consequence that follows directly from the quadratic. None of these findings affects the main proof.

Line references below refer to `paper.md` unless a filename is given. **PROVED** denotes an argument given below. **COMPUTED** denotes a finite check. I verified all five entries in the frozen SHA-256 manifest.

## 1. Source question and quantifiers

**CORRECT — lines 13–25, 37–41, 69–71, 86.** The quotation agrees with §5.3, p. 22 of v1. The source asks about distance under the same VI assumptions with a single vertex-oracle update. Its Theorem 1 is uniform over starts and vertex ties on each fixed instance. Its Theorem 2 fixes a deterministic schedule before choosing a start and vertex selections. The remark on adaptive rules appears on p. 19. I checked the supplied v1 PDF and source against the online paper. [Harks, pp. 1–3, 19, 22](https://arxiv.org/pdf/2610.17127v1#page=22)

**PROVED.** The report uses one fixed problem and one fixed start for every sequence of admissible choices. Knowing \(x^*\), choosing the vertex at a tie, using a horizon, and randomizing all produce trajectories covered by the same finite-prefix inequality. Corollary 2 also supplies a hard start at every vertex. The conclusion rules out a general \(o(1/k)\) last-iterate guarantee for the update on line 20. It leaves open improvements in constants, transients, and other output models. In particular, the separate minimax question in the next paragraph of §5.3 has different quantifiers.

**WRONG — line 9, source summary.** The phrase “prescribed steps of order \(1/k\)” is too broad. For \(g_k=a/(k+b)\), \(b\ge a>0\), the source guarantees \(O(k^{-\min\{a,1\}})\). For example, take \(K=[0,1]\), \(\Phi(x)=x\), \(x_0=1\), \(a=1/2\), \(b=1\). The minimizing vertex is always zero and

\[
x_k=\prod_{j=1}^k\left(1-\frac1{2j}\right)
=\binom{2k}{k}4^{-k}\sim(\pi k)^{-1/2}.
\]

This schedule is of order \(1/k\). Replace the first clause with “Harks proves \(O(1/k)\) last-iterate distance for \(g_k=a/(k+b)\) with \(b\ge a\ge1\).” Add the schedule qualifications from line 23 to the abstract’s lower-bound clause. [Harks, Theorems 1–2](https://arxiv.org/pdf/2610.17127v1#page=2)

## 2. Trapezoid and proof

**CORRECT — lines 29–35, PROVED.** Write \(z=(x,y)\). The polytope is exactly \(0\le y\le1,\ |x|\le1+3y\). The objective difference is \((x^2+y^2+y)/2\), positive except at the origin. The VI holds there because \(\langle\Phi(0),z\rangle=y/2\ge0\). The map is smooth and strongly monotone with constant one. Its Jacobian is the identity, and its exposed minimizing face is the bottom edge. The face coercivity constant is one. Both the start and solution are feasible.

**CORRECT — lines 43–47, PROVED.** Minimizing separately on the two horizontal edges gives scores \(-|x|\) and \(-4|x|+y+1/2\). For \(x\ne0\), both minimizing endpoints have horizontal sign opposite to \(x\). For \(x=0\), either bottom endpoint is legal. Thus \(|a-x|\ge1\) and \(g\le |x'-x|\le |x|+|x'|\). A bottom selection requires \(3|x|\le y+1/2\), including equality. The bounds on \(r\) follow from \(0\le y\le1,\ |x|\le4\) and \((|x|-1/2)/4\le |x|\).

**CORRECT — lines 49–51, PROVED.** On a top step, \(y'\ge\max(y,g)\) and the horizontal term in \(r\) can drop by at most \(8g/4=2g\). Thus \(r\le3r'\). On a bottom step \(r=y\). For \(g\le5/6\), \(r'\ge y/6\). Otherwise

\[
|x'|\ge g-(1-g)/2>3/4,\qquad r'>1/16\ge r/16.
\]

This includes full steps. The tie between the top and bottom scores admits both arguments. Positivity follows by induction from \(r_0>0\).

An independent check of the constant gives a slightly stronger inequality. On a bottom step,

\[
r'\ge\max\{(1-g)y,(3g-2)/8\}.
\]

For \(g\le10/11\) the first term is at least \(y/11\), and for \(g\ge10/11\) the second is at least \(1/11\). Thus \(r'\ge r/11\) globally, with equality from \((-1/2,1)\) toward \((1,0)\) at \(g=10/11\). The paper’s \(1/16\) suffices.

**CORRECT — lines 53–61, PROVED.** For \(s=d_i+d_{i+1}\le1/2\), both potentials equal the heights. On a bottom step,

\[
\log(r_i/r_{i+1})=-\log(1-g)
=\int_0^g\frac{du}{1-u}\le2g\le2s.
\]

A top step gives a nonpositive logarithm. For \(s>1/2\), \(\log16<3<6s\). The sum to any \(j\le T\) counts each distance at most twice, so

\[
\log(r_0/r_j)\le12S_T,\qquad
S_T\ge (T+1)r_0 e^{-12S_T}.
\]

Since \(S_T>0\), taking logarithms gives \(\log(r_0(T+1))\le12S_T+\log S_T\le13S_T\). This includes \(T=0\) and gives the asserted constant for \(r_0=1\).

**CORRECT — lines 65–71, PROVED.** The other-start argument needs only \(r_0>0\). The bottom and top vertex values are \(1/8\) and \(1\), respectively. A limsup strictly below \(1/13\) supplies an eventual upper bound \(c/k\) with \(c<1/13\), contradicting the harmonic sum comparison. The pathwise statement holds almost surely for a randomized rule. Taking expectations of the finite sums gives the same argument for \(\limsup k\,\mathbb E d_k\ge1/13\). No exchange of expectation and limsup is needed.

**WRONG — line 73, “It gives no information on the objective gap.”** Here \(h_i=f(z_i)-f^*=(d_i^2+y_i)/2\ge d_i^2/2\). Consequently

\[
\sum_{i=0}^T\sqrt{h_i}\ge\frac{\log(T+1)}{13\sqrt2},
\qquad
\limsup_{k\to\infty} k^2h_k\ge\frac1{338}.
\]

The proof on line 55 also gives \(\min_{j\le T}d_j\ge r_0e^{-12S_T}\), which depends on the trajectory. Replace the two absolute disclaimers with “We obtain no \(1/k\) lower bound for the objective gap or for the best-iterate distance from this argument.” The restrictions on recombination, away steps, and query points are appropriate.

**CORRECT — line 75, PROVED.** On the source square a bottom vertex always minimizes the vertical part, with a tie at height zero. Choose a minimizing bottom corner, take a full step, then the opposite bottom corner is a minimizer and a half step ends at \((1/2,0)\). This explains why the square cannot support the report’s universal claim.

## 3. Classical lower bounds and scope

**CORRECT as a description of the introduction, GAP as a theorem invocation — lines 9, 79, 92.** Wirth, Kerdreux and Pokutta do cite both originals in the introduction for the stated primal-gap exponent. Their §4 adds “under mild assumptions” and cites Wolfe there. The geometric and strong-convexity conditions in line 79 alone are insufficient. The two original full texts were unavailable to me. I checked the secondary account, the publication metadata, and a detailed modern theorem with proof. [Wirth, Kerdreux and Pokutta, introduction and §4](https://arxiv.org/pdf/2205.12838) · [Canon and Cullum, SIAM record](https://doi.org/10.1137/0306032) · [Wolfe, volume record](https://books.google.com/books/about/Integer_and_Nonlinear_Programming.html?id=hkfxAAAAMAAJ)

**PROVED counterexample to the unrestricted reading.** On \(K=[-1,1]\times[0,1]\), take \(f(z)=\|z\|^2/2\) and start at \((1,0)\). The minimizer is in the relative interior of the bottom edge. Choose \((-1,0)\), a minimizing vertex. Exact line search and the standard short step with \(L=1\) both use \(g=1/2\) and terminate immediately. Even an off-face start can terminate if the rule takes a full step onto the face first. The qualification about starting points on line 79 should accompany the initial statement of the lower bound.

A precise replacement is available. Braun et al., Theorem 2.8, require step-size and descent inequalities and an iterate outside the face whose objective is below every vertex value on that face. They obtain a gap lower bound of order \(1/[t(\log t)^{2+\delta}]\) infinitely often for every \(\delta>0\). The accompanying discussion covers short steps and strongly convex line search. This suffices for the weaker \(t^{-1-\epsilon}\) comparison **along a subsequence**. It also makes the extra hypotheses explicit. [Braun et al., *Conditional Gradient Methods*, pp. 26–27, Theorem 2.8](https://arxiv.org/pdf/2211.14103#page=39)

**CORRECT conditionally — line 79, PROVED.** With zero gradient at the optimum, smoothness gives \(h\le Ld^2/2\). A lower bound \(h_t\ge c_\epsilon t^{-1-\epsilon}\) on a subsequence gives \(d_t\ge\sqrt{2c_\epsilon/L}\,t^{-(1+\epsilon)/2}\) there. Choose \(0<\epsilon<1\). To meet Harks’s differentiability assumption one should explicitly specialize to a \(C^2\) strongly convex objective near \(K\). Smoothness in the sense of Lipschitz gradient alone does not imply a continuously differentiable gradient. On the report’s trapezoid \(h=(d^2+y)/2\le (1+\sqrt{17})d/2\), so the quoted weaker exponent alone gives only the stated linear conversion.

**PROVED repair for lines 9 and 79.** The stronger two-rule distance obstruction can be established directly, independently of the exact scope of either original. Use the rectangle above with \(z_0=(0,1/4)\). For \(u=|x|\), \(y>0\), every minimizing vertex is on the bottom with horizontal sign opposite to \(x\), allowing either sign at zero. Exact line search and the short step with \(L=1\) coincide. Put \(D=(1+u)^2+y^2\). Direct minimization gives

\[
g=\frac{u(1+u)+y^2}{D},\qquad
u'=\frac{y^2}{D},\qquad y'=\frac{(1+u)y}{D}.
\]

Thus \(0<y'\le y\le1/4\) and \(u'/y'^2=1+y^2/(1+u)^2\le2\). Inductively \(u\le2y^2\). Writing \(A=u+y^2/(1+u)\le3y^2\), we get

\[
\frac1{y'^2}-\frac1{y^2}
=\frac{2A+A^2}{y^2}\le6+9/16<7.
\]

Hence \(d_k\ge y_k\ge(16+7k)^{-1/2}\) for both rules. This example also satisfies the off-face condition of Theorem 2.8 at the start, since \(1/32<1/2\). The report can retain the two-rule conclusion with this argument or the qualified theorem above.

**CORRECT — lines 80–82.** Theorem 1 quantifies over every choice of the scalar in \([0,1]\) and every minimizing vertex on a single fixed planar instance. The quoted classical comparison concerns restricted step choices. Harks’s Theorem 2 concerns prescribed schedules, and Proposition 2 allows growing dimension and convex recombination. The open-loop comparison concerns primal error under additional hypotheses. These distinctions delimit the mathematical statements correctly. [Harks, Theorem 2 and Proposition 2](https://arxiv.org/pdf/2610.17127v1) · [Wirth et al., §4](https://arxiv.org/pdf/2205.12838)

## 4. Computations and controls

**CORRECT — line 88, `programs/check.py` lines 5–49, 71–74, `output/check.txt` lines 1–2, COMPUTED.** I reproduced all six output lines exactly with diagnostic counters added in memory. The one-step test compares rational scores, steps, coordinates and potential ratios exactly. The loop finishes the current batch after passing its target, giving 200,003 transitions. The minimum was \(401/4000=0.10025\). The maximum floating-point log residual was \(-0.02163134741675414\). Line 47 records this maximum without asserting its sign. The ratio test on line 48 does raise on a violation.

**GAP — line 88, “on 3,000 trajectories,” `programs/check.py` lines 17, 51–69, `output/check.txt` line 3, COMPUTED.** Lines 63–64 independently approximate the two coordinates by rationals with denominators at most \(10^6\), accepting the result if feasible. Feasibility does not ensure an admissible Frank–Wolfe step. The logarithmic one-step test is on lines 45–47 of the separate transition sample.

Of 180,000 updates, **70,987** changed through rounding in **2,010** runs. In **70,918** updates the stored point was off every line from the preceding point to a minimizing vertex. I tested this by exact cross multiplication. For example, in zero-based run 0, step 3, the old point, exact update and stored point were respectively

\[
\left(\frac{18225}{625066},\frac{105165}{625066}\right),\quad
\left(\frac{-11059677225}{424882987906},\frac{67651698015}{424882987906}\right),\quad
\left(\frac{-10321}{396505},\frac{107888}{677585}\right).
\]

The unique minimizing vertex is \((-1,0)\). The stored point fails the line equation \(y_{\rm new}(1+x)=y(1+x_{\rm new})\). The printed margin \(1.3027541629166373\) reproduces for the implemented sequences.

**Repair verified — COMPUTED.** I reran the trajectory routine with `p=q`, a fresh seed of 174, and a cutoff after either coordinate denominator exceeded \(10^{40}\). Across 3,000 runs of up to 60 steps, 111,064 transitions were evaluated and 1,560 runs stopped early. The exact ratio checks and floating-point log checks passed, and the minimum cumulative margin was \(1.3027541629166373\). State that the iterates are rational and the norms, logarithms and cumulative margins use floating point. The docstring on line 1 currently describes the whole check as exact.

**CORRECT controls, defective assertion — line 88, `programs/check.py` lines 76–88, `output/check.txt` lines 4–6.** The rectangle reaches \((1,0)\) and then \((0,0)\) exactly. The trapezoid loop found 11,593 violations of \(r'\ge r/2\). Line 81’s `assert ... or True` always succeeds, and line 88 only prints the count. Remove the vacuous assertion and assert `bad > 0`. A deterministic witness is \((0,1)\to(1,0)\) by a legal full step, giving \(r'/r=1/8\).

**Independent checks — COMPUTED.** I separately enumerated \(y=j/16\), \(0\le j\le16\), and \(x=i/16\), \(|i|\le16+3j\), scoring all four vertices and retaining every tie. The step set included eighths, \(5/6\), \(10/11\), feasible axis crossings, nearest-point steps and intersections of the two potential branches. All 18,382 transitions passed the exact \(16r'\ge r\) test, including 230 with \(r=0\). The smallest positive-start ratio was \(1/11\), attained at the witness above. I also checked 120 unrounded trajectories of 81 updates each from the four vertices and \((0,1)\), with 9,720 exact potential checks and floating-point logarithmic and cumulative checks. Both rectangle steps were independently reproduced.

## 5. Disposition

**Retain Theorem 1 and both corollaries.** Correct the schedule wording on line 9, narrow the scope disclaimer on line 73, supply the missing classical hypotheses or the direct two-rule example on line 79, and correct the trajectory description and controls on line 88. The mathematical lower bound is independent of the historical attribution and the numerical checks. No priority assessment was made.
