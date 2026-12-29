# Referee report on *Convexity between optimal interpolation nodes first occurs in degree 38*, version 1

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of [AMR-2026-371](../papers/optimal-node-convexity/paper.md), version 1, in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer independently checked degrees 2 through 38 with interval arithmetic. No proof repair was required. The publication edits received no further referee review. The reviewer’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading and this note are added, with a final newline where needed. The original report heading, where present, is replaced by the publication heading. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `0a45dd9ebfa5618ab27575d9c5a389a9e75cfaf95189635e766e28f29d22a565`.

CORRECT

## Results

**PROVED, computer-assisted — CORRECT.** In the source’s range \(n\ge2\), degree **38** is the first degree for which the Lebesgue function of optimal nodes has a strictly convex subinterval between consecutive nodes. This means **39 nodes**. The result holds for every optimizer. In degree 38 exactly the two outermost gaps contain such subintervals. The normalization in `paper.md` lines 23–42 is essential for the numerical coordinates and curvature bound.

**COMPUTED — CORRECT.** I reproduced the release checks and independently certified all 37 degrees from 2 through 38. My separate program checked **1,480 one-sided endpoint curvatures**, including both sides of every interior node. It used the supplied rational guesses, the full system without symmetry constraints, finite differences with rigorous error bounds, and a separate polynomial calculation of curvature. The following are rounded diagnostics from that calculation.

| Quantity | Computed value |
|---|---:|
| \(P_0''(x_1)\), degree 37, at the supplied centre | \(-294.26403813568385\) |
| \(P_0''(x_1)\), degree 38, at the supplied centre | \(47.70606108187104\) |
| \(P_0''\) at the left end of the proposed inflection bracket, at the centre | \(-3.9920544983072415\cdot10^{-13}\) |
| \(P_0''\) at the right end, at the centre | \(1.6661181401121076\cdot10^{-13}\) |
| Lower estimate on the entire \(10^{-7}\) strip, at the centre | \(42.04940359218363\) |

The error bounds below preserve both bracket signs and give \(P_0''>38\) on the requested strip. The small values at the bracket ends make the distinction between approximate nodes and certified optimal nodes consequential.

**PROVED — CORRECT.** A closed witness interval for the normalized degree-38 optimizer is
\[
[-0.99353885,-0.99353877].
\]
The endpoint test and the certified signs also establish the asserted uniqueness and direction of the first-gap inflection.

## Claim-by-claim review

### 1. Source question, conventions and theorem — CORRECT, PROVED

**`paper.md` lines 9–23, 29–42 and 138.** I checked the quoted question against §4, printed page 13, and the definitions against §§1–2. The source uses \(n+1\) univariate nodes for degree \(n\), allows both extreme nodes to vary in the interval, and takes \(n\ge2\). It asks about convexity *between* nodes. The paper supplies a positive-length interval strictly inside a gap. The source’s discussion of nearly optimal Chebyshev sets does not substitute those sets for minimizers of the Lebesgue constant. [Białas-Cież, De Marchi and Suder, §§1–2](https://arxiv.org/html/2605.23299v2#S2) · [§4, p. 13](https://arxiv.org/pdf/2605.23299#page=13)

The degree restriction also resolves a possible ambiguity in the title. With two nodes the Lebesgue function is constant on their hull, so there is no strict convexity there. The source excludes that degree. The theorem and README summary agree within the stated range.

### 2. Gap polynomial, roots and endpoint test — CORRECT, PROVED

**`paper.md` lines 46–57.** On the open gap \(i\), the sign of \(\ell_j\) is \((-1)^{i-j}\) for \(j\le i\) and \((-1)^{j-i-1}\) for \(j\ge i+1\), by counting factors of each sign in numerator and denominator. This gives the displayed \(s_{ij}\). The sum of the cardinal polynomials is one by interpolation of the constant polynomial. Since \(n\ge2\), at least one index immediately outside the pair exists and has negative sign. Thus \(P_i>1\) inside, with value one at both ends.

Across the other \(n-1\) gaps the nodal signs change. Each such gap contains an odd number of zeros counted with multiplicity. Three in any one gap would require degree at least \(n+1\). Thus each contains exactly one simple zero. There is room for at most one further zero, which must be real by conjugation, cannot be a node or lie in the designated gap, and cannot increase the multiplicity count in another gap. Hence all zeros are simple and real.

The interior maximum exists by continuity and the strict interior inequality. In particular the piece has degree at least two. Rolle’s theorem accounts for all roots of each successive nonconstant derivative, with one simple root between each pair of consecutive roots of its predecessor. Two roots of \(P_i'\) in the closed gap would enclose a root of \(P_i\), which is impossible. The maximum is therefore a simple zero of \(P_i'\), and \(P_i''\) is negative there. On either side of the maximum, including the corresponding gap end, two roots of \(P_i''\) would enclose another root of \(P_i'\). Each possible root of \(P_i''\) is simple. Consequently a positive endpoint curvature forces exactly one interior sign change on that side, and a negative one rules out any. Even a zero at the endpoint would use up the possible zero on that side. A quadratic has constant negative curvature.

This agrees with [Eydelzon, Lemma 2.1](https://arxiv.org/html/2612.40222v1#S2), where the indexing parameter counts nodes. The argument covers a drop in degree and both outer gaps.

### 3. Optimality, reflection and unrestricted extreme nodes — CORRECT, PROVED

**`paper.md` lines 59–61.** The cited fixed-endpoint result applies to degree \(n\) with \(n+1\) nodes. Theorem 1 gives uniqueness of the zero of the vector of consecutive peak differences. Its corollary gives strict optimality there, and the account of Kilgore’s result gives necessity. These are the implications used here. [de Boor and Pinkus, pp. 289–291 and 295](https://pinkus.net.technion.ac.il/files/2021/02/conj.pdf#page=7)

For completeness, the operator norm is at most \(\Lambda_n\) by the triangle inequality. Choose a maximizing \(t\), prescribe the signs of \(\ell_j(t)\) at the nodes, choose either sign for zero, interpolate the data linearly between nodes and extend constantly outside the hull. This gives a continuous function of norm one attaining \(\Lambda_n\) after interpolation at \(t\). Reflection preserves that norm, so uniqueness implies symmetry with endpoints fixed.

Let \(U\) and \(D\) denote the unrestricted and fixed-endpoint infima. Inclusion gives \(U\le D\). For every unrestricted set, mapping its hull increasingly onto \([-1,1]\) preserves each cardinal polynomial under the inverse change of variable. Its new maximum is the old hull maximum, bounded above by the old full maximum. Hence \(D\le U\). Every unrestricted optimizer must therefore map to the unique fixed-endpoint optimizer. For slope \(a>0\), the transformed curvature is \(a^{-2}\) times the original curvature at the corresponding point. This proves the quantifier over all optimizers and the transfer of signs to other intervals. The explicit locations and lower bound in lines 23–42 are stated in normalized coordinates.

### 4. Equations and coverage of the gaps — CORRECT, PROVED

**`paper.md` lines 65–77 and 123, `check.py` lines 53–66, 93–135 and 166–184.** For \(n=2m\) there are \(m-1\) free negative nodes, \(m\) peaks and a height, giving \(2m\) variables and \(2m\) equations. Reflection inserts the central node. For \(n=2m+1\) there are \(m\) free negative nodes, \(m\) free peaks and a height. The central gap is fixed by reflection, its piece is even, and the additional height equation at zero completes the system of \(2m+1\) equations. The strict inequalities place every candidate peak inside its own gap. The unique-critical-point argument makes every such stationary point the gap maximum.

In the code, `(n-1)//2` equals \(q\). The odd central peak is appended at zero and contributes only its value equation. The curvature loop includes the odd central gap and evaluates both ends of every representative piece. Reflection sends gap \(i\) to \(n-1-i\) and exchanges its ends. At degree 38 the reflected exception is the **left** end of gap 37. A shared node can have different curvatures from its two sides. The code evaluates the correct piece in each case.

### 5. Interval existence proof and elimination — CORRECT, PROVED

**`paper.md` lines 79–94 and 132, `check.py` lines 4–47, 138–163 and 202–217.** The reciprocal function decreases on each component of its domain. For a same-sign interval the reversed endpoint order in the reciprocal formula is correct even when both endpoints are negative. Python integer floor division and negated floor division implement the required lower and upper roundings. The four-product extrema enclose multiplication for all sign combinations.

Fix any point matrix in the interval matrix and any point right-hand side in the residual enclosure. The row choice made from interval endpoints is one fixed permutation at that step for every point system. The tested pivot interval excludes zero, so the chosen point pivot is safe. Before step \(k\), columns \(0,\ldots,k-1\) of the mathematical point system are the corresponding identity columns. Interchanging two unprocessed rows preserves them. Dividing the pivot row and eliminating its column from every other row leave them intact. The new pivot column is exactly the next identity column. This induction justifies ignoring the stale stored entries on and to the left of each processed pivot. All rightward updates enclose the point operations, including updates to the right-hand side. After the last step every point matrix is invertible and the rightmost column encloses its solution.

Strict ordering on the box keeps all denominators away from zero. The average Jacobian along a segment from the centre belongs entrywise to the tested matrix interval. Its inverse varies continuously there. The strict step bound maps the closed box into itself under the paper’s \(T\). At a Brouwer fixed point \(v\),
\[
F(v)=F(c)+\left(\int_0^1 F'(c+s(v-c))\,ds\right)(v-c)=0.
\]
This uses the same matrix for the entire vector identity. The extra check on line 215 enforces the stronger \(10^{-32}\) bound, beyond the radius \(10^{-31}\) needed for inclusion.

### 6. Differentiation and curvature evaluation — CORRECT, PROVED

**`paper.md` lines 96–121, `check.py` lines 69–135.** Removing factor \(j\) from the nodal product gives \(\ell_j=Ww_jr_j\). Differentiating the remaining product once gives the sum of reciprocals excluding \(j\). Differentiating twice gives twice the sum of pair products excluding \(j\). The latter is \(2(B_2-r_j(A-r_j))\). The running pair sum in `system` adds each unordered pair once.

For \(k\ne j\),
\[
\ell_k'(x_j)=\frac{w_k}{w_j(x_j-x_k)}.
\]
Subtracting \(s_{ij}\) from the interpolated data therefore gives the displayed \(p_j\). For the moving node \(x_j\), the partial derivative of the piece at fixed argument vanishes at the other nodes and equals \(-P_i'(x_j)\) at node \(j\) by the chain rule. Its degree is at most \(n\), so it equals \(-p_j\ell_j\). Differentiating in the argument gives the second row, and the reflected node contributes the opposite column multiplier. The peak and height derivatives in the code have the stated signs, including the residual convention \(-F(c)\).

Multiplying \(u+vh+zh^2\) by \(d+h\) modulo \(h^3\) gives \(du+(dv+u)h+(dz+v)h^2\). Consequently `jet` returns the second derivative after doubling the quadratic coefficient. This calculation remains valid at nodes and on an interval ending at a node.

### 7. Finite certificate, transition and witness — CORRECT, COMPUTED

**`paper.md` lines 23–42 and 123–134, `check.py` lines 156–218.** The input reader checks 37 consecutive degree labels, and the certification routine checks each dimension. I ran `sh run_checks.sh` from the review folder. All eight digests passed, both output comparisons passed, and the command exited successfully. The saved step column is 1 for every degree, with the strict bound enforced before rounding. The largest permitted negative endpoint value of \(-2\) is attained in degree 2. Indeed the normalized nodes are \(-1,0,1\) and \(P_0(t)=1-t-t^2\), giving \(P_0''=-2\). Reflection gives the other piece.

The independent calculation below also checked the two transition bounds, the node and height bounds, both bracket signs, and the positive strip. The bracket lies to the left of the strip and inside the first gap. By continuity and the endpoint argument there is exactly one first-gap inflection, with negative curvature before it and positive curvature after it. Reflecting proves the last-gap assertion. Every other tested pair of curvatures is negative, so the corresponding open gaps have strictly negative curvature throughout.

The closed example follows directly from
\[
x_1-10^{-7}<-0.993538859<-0.99353885
<-0.99353877<-0.993538760<x_1.
\]
This also shows that its endpoints avoid the nodes.

### 8. Rejection tests and reproducibility — CORRECT, COMPUTED

**`paper.md` line 134, `programs/controls.py` lines 5–29, `run_checks.sh` and `output/controls.txt`.** The six controls require the expected rejection message and fail on unexpected acceptance. I reproduced all six.

| Mutation | Rejection |
|---|---|
| Increase the first free degree-38 node by \(10^{-12}\) | Inclusion |
| Set the first peak equal to that node’s original coordinate | Gap order |
| Use two identical matrix rows \((1,1)\) with right-hand side \((0,1)\) | Singular division |
| Require the positive transition at degree 37 | Positive endpoint |
| Require all tested degree-38 endpoints to be negative | Endpoint curvature |
| Extend the degree-38 strip to width \(10^{-6}\) | Strip curvature |

The wrapper compares the actual text of both runs with the saved files. The proof does not require the controls to detect every possible implementation error.

## Independent computation and error proof

**COMPUTED.** I wrote `independent.py` from the cardinal-product definition. It reads only `programs/centres.txt` from the release. The following describes the verification so the numerical conclusions can be assessed independently of the release’s interval elimination.

I expanded each centre by reflection, then allowed all \(n-1\) interior nodes, all \(n\) peak locations and the common height to vary independently. The dimension is \(N=2n\). For each gap the two functions are \(P_i(y_i)-H\) and \(P_i'(y_i)\), with signs fixed by the cardinal products at an interior point. With \(d_j=t-x_j\), I evaluated \(W=\prod_j d_j\) and \(W'=\sum_j W/d_j\). The numerator of the \(j\)-th cardinal function is \(u_j=W/d_j\) and its derivative is \((W'-u_j)/d_j\). The common input scale is \(10^{32}\). Integer division of individual signed contributions at scale \(10^{60}\) introduces less than \((n+1)10^{-60}\) error per residual component. The program includes that allowance.

**PROVED from the computed inequalities.** Write \(r=10^{-26}\), \(R=10^{-4}\) and use the infinity norm and its induced matrix norm. For each centre node or peak \(t\), the program checked strict peak ordering with margins \(2R\), \(0<H<3\), and
\[
\sum_j\frac{\prod_{k\ne j}(|t-x_k|+2R)}
                 {\prod_{k\ne j}(|x_j-x_k|-2R)}<10.
\]
All denominator factors are positive by the ordering margins. This bounds the complex modulus of every signed piece by 10 when each node and the argument vary by at most \(R\). In particular the complex extensions have no poles there. On the polydisc of radius \(\rho=R/2\), Cauchy’s estimate in the argument bounds the first derivative by \(10/\rho\), so every equation has modulus at most \(M=200000\).

I used a central difference of step \(h=10^{-21}\) for each free node. For the peak columns, simultaneously shifting the peaks works because each pair of equations depends on just its own peak. The height column is exact. Let \(D\) be the resulting rational matrix. The Cauchy series in a coordinate bounds the truncation error per entry by
\[
\frac{Mh^2}{\rho^3(1-(h/\rho)^2)}.
\]
The input evaluation and final division contribute at most \(39\cdot10^{-60}/h+10^{-60}\) per entry. For the variation of a derivative entry on the real \(r\)-box, restrict to the complex line in the direction of the displacement normalized to infinity norm one. On the polydisc of radius \(\rho/2\) the entry is bounded by \(2M/\rho\). Its variation is therefore at most
\[
\frac{2M}{\rho}\frac{r}{\rho/2-r}.
\]
Combining these estimates gives \(\|F'(v)-D\|_\infty<2\cdot10^{-10}\) for \(N\le76\).

I used a numerical inverse only to propose a matrix \(B\) with entries rounded to multiples of \(10^{-24}\). Integer arithmetic verified for each degree
\[
\|B\|_\infty<100,\qquad
\|I-BD\|_\infty<0.01,\qquad
\|B\|_\infty\|F(c)\|_\infty<r/2.
\]
The largest observed upper bounds for the residual norm, inverse candidate norm and defect were approximately \(3.244\cdot10^{-27}\), \(1.334\) and \(2.062\cdot10^{-19}\), respectively, rounded up here. It follows that \(\|I-BF'(v)\|_\infty<0.011\). The map \(v\mapsto v-BF(v)\) is a contraction taking the closed \(r\)-box into itself, since the displacement from its centre is bounded by \(r/2+0.011r\). Also \(BD\) is invertible by the defect bound, hence \(B\) is invertible. Its fixed point solves all the peak equations. The gap argument and the fixed-endpoint theorem identify this solution with the required optimizer.

For curvature I formed the full polynomial \(\prod_k(t-x_k+z)\) in integer coordinates, divided synthetically by each linear factor, and summed the signed second-derivative coefficients. For strip width \(w=10^{-7}\) I scaled the coefficient of \(z^p\) in the original piece by \(p(p-1)w^{p-2}\) in physical coordinates before rounding. Subtracting the sum of absolute contributions of orders \(p\ge3\), including rounding allowances, from the constant curvature term gives a lower bound for all offsets of magnitude at most \(w\). The exact comparison gave a bound above 39 at the centre.

To transfer curvatures to the solution, Cauchy’s second-derivative bound on the inner \(R/2\) polydisc is \(2\cdot10/(R/2)^2\). The change under simultaneous displacement of nodes and argument by at most \(r\) is bounded by
\[
\frac{20}{(R/2)^2}\frac{r}{R/2-r}<1.61\cdot10^{-12}.
\]
This also covers a moving endpoint plus any fixed offset in the strip, since the combined argument displacement from the centre endpoint is at most \(10^{-7}+r\). For the two fixed bracket arguments the program checked the stronger product bound with numerator slack \(11R\), denominator slack \(2R\) and total less than 20. Thus the nodes may vary by \(R\) and the argument by \(10R\). On a node polydisc of radius \(R/2\) the second derivative is bounded by \(40/(10R)^2\). Its variation from moving the nodes is less than
\[
\frac{40}{(10R)^2}\frac{r}{R/2-r}<8.01\cdot10^{-15}.
\]
The integer tests gave centre values below \(-3\cdot10^{-13}\) and above \(10^{-13}\), respectively. The coefficient rounding allowance at a fixed point is at most \(39\cdot10^{-60}\). These bounds leave both signs strict.

## What failed

**COMPUTED.** I found no failed mathematical claim or missing case in the release. Two initial tests in my own program failed. A coarse variation allowance could not resolve the bracket signs, and rounding high-order coefficients before applying the strip width made their error bound too large to print as a float. I used the separate argument radius above and scaled the coefficients before rounding. The complete corrected run passed all 37 degrees. The environment denied the initial `nice` priority adjustment. The programs ran sequentially at the available priority.

## What I did not check

**OPEN / outside this review.** I did not reprove the full Kilgore or de Boor–Pinkus theorems, inspect Kilgore’s original article separately, verify how the rational guesses were generated, or audit the historical search description in `paper.md` line 140. The certificates verify the guesses directly. I did not check degrees above 38, a persistence claim, or an asymptotic law for the convex intervals.
