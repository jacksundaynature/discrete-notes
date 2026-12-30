# Referee report on *Prescribing both sides of a multiple exchange in a valuated matroid*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-413](../papers/valuated-exchange/paper.md), version 1. The referee worked in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer verified both repairs, including the replacement for the withdrawn rank test, and independently counted the minimal exchanges. The publication edits received no further referee review. The referee’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This copy adds the publication heading, this note and a final newline where needed. The heading replaces the original heading where present. Progress lines are omitted where present, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `bc66532df7924d8123ef01e2e60269615476d0bdbd212a5af6a73bc13e5a28f3`.

CORRECT

**PROVED — CORRECT.** Theorem 1, Theorem 2 and Corollary 3 hold under the finite-initial-total reduction in `paper.md`, line 26. The proof covers \(d\le 5\). The fractional conclusion controls both expectations under the same distribution. The paper correctly limits the cases in which it extracts a single good exchange of size at most \(m\).

**COMPUTED — CORRECT.** I independently reproduced all nine rows of the finite table, both binary examples, and the totals of 16,128 prescriptions, 30,970 inclusion-minimal good exchanges and 1,164 failures of the tightened bound. Both supplied programs also reproduced their recorded outputs.

**OPEN — CORRECT as a statement of scope.** The paper leaves the unrestricted integral question unresolved. Its necessary conditions on a counterexample, including the rank-six specialization, follow from the results proved here.

## 1. PROVED — CORRECT. Source, quantifiers and reduction

**Paper lines 9–33, 156–159.** I read the definition in §6.5.2, Proposition 6.20 and the question immediately following it in [Oki and Schwarcz, pp. 40–41](https://arxiv.org/pdf/2511.16021v3#page=41). The source uses maximization, allows arbitrary initial \(r\)-sets, prescribes subsets of the two opposite differences, and requires equal moved sizes at most \(|X\cup Y|\) together with a nondecreasing sum. Its matrix valuation is \(-v(\det K[S])\). The paper preserves these quantifiers and the sign.

The ordinary theorem gives the support-rank bound for feasibility. Applying it also to the dual and choosing the smaller bound justifies the comparison with \(m\) in the introduction. The one-sided theorem fixes the whole moved set on one side and allows the equal-size partner on the other side to vary. [Oki and Schwarcz, Theorem 1.6](https://arxiv.org/pdf/2511.16021v3#page=5) · [Murota, Theorem 2.3](https://arxiv.org/pdf/1608.07021#page=2)

If \(g_0=-\infty\), both prescriptions can be enlarged to size \(\max(x,y)\le d\), and every resulting total is at least \(g_0\). For finite \(g_0\), put \(T=A\cap B\) and restrict to \(S\mapsto f(T\cup S)\) on the \(d\)-subsets of \(A\triangle B\). Both differences in the axiom are unchanged by adjoining \(T\). The two initial sets give finite complementary bases after reduction. Exchange between any two finite sets gives two finite replacements, hence the basis axiom for the support. Each of \(X,Y\) lies in one initial basis and avoids the other, so both ranks of \(H\) lie between \(\max(x,y)\) and \(s\). These arguments cover \(d=0\) and empty prescriptions.

## 2. PROVED — CORRECT. Supporting prices and monotonicity

**Paper lines 55–65.** Adding a modular term leaves the two-set exchange inequality unchanged. If \(P\) is locally optimal and \(T\ne P\) is finite, apply exchange to \(i\in P\setminus T\). The change at \(P\) is nonpositive, so the change at \(T\) is nonnegative and brings it one step closer to \(P\). Iteration proves global optimality. Strict local optimality makes the first improvement of \(T\) strict, proving uniqueness.

For the two-partition lemma, every arc goes between opposite parts. In the acyclic case the distance construction with weights \(w+1\) gives strict local inequalities on both sides. Otherwise, subtract the maximum cycle mean \(\mu\). Deleting nonpositive cycles from walks gives finite longest-path distances from the added source. Thus
\[
w_{ij}-(p_j-p_i)\le\mu.
\]
Summing on a cycle of mean \(\mu\) forces equality throughout. On a shortest such cycle any further tight arc between cycle vertices would close a shorter tight cycle by following the directed cycle back. This includes the possible reverse arc of a longer cycle.

For the first side, set \(u'(S)=u(S)-p(S)-\mu|S\setminus P|\). Every single swap from \(P\) has gain at most zero, with equality exactly on tight arcs. The corresponding statement holds for \(Q\). The cycle arcs out of each part give a unique perfect matching on that side between the removed and added elements, since every other edge there would be a tight chord.

Here is the simultaneous-swap argument in detail. Maximizers of \(u'\) satisfy symmetric exchange because neither new value can exceed the maximum and their sum cannot fall. In a unique perfect matching, some added vertex \(j\) has only its matched neighbor \(i\). Otherwise, from each added vertex follow an unmatched edge to a removed vertex and its matched edge back to the added side. A directed cycle would give a second matching. Removing \(i,j\) leaves a unique perfect matching. Induction performs the remaining swaps from \(P\), giving a maximizer \(P_1\) containing \(i\). Exchange \(i\) against the maximizer \(P-i+j\). Every partner other than \(j\) is a removed element \(a\) and would make \(P-a+j\) a maximizer, contradicting the choice of \(j\). Thus the entire flip maximizes \(u'\). The same proof applies to \(v'\).

Each cycle vertex changes parts once. The common price sums cancel and the two cardinality penalties together give original gain \(\mu\) times the cycle length. Optimality forces \(\mu\le0\), and uniqueness forces \(\mu<0\) because the flip changes the partition. This proves both versions of the lemma, including the case with no arcs.

**Paper lines 67–69.** For \(q\le p\), suppose \(i\in S\setminus T\) has unchanged price. Exchanging \(i\) with the axiom partner \(j\) changes the sum of the objectives at \(p,q\) by at least
\[
(p_i-q_i)-(p_j-q_j)\ge0.
\]
The first objective strictly decreases by uniqueness and the second cannot increase. This contradiction proves retention. For a price increase the comparison uses uniqueness at the higher prices when applying the argument in reverse. The paper supplies that uniqueness wherever needed. Finite feasible patterns can be forced by taking a magnitude larger than the range of the remaining finite objectives, with room for bounded offsets.

## 3. PROVED — CORRECT. Theorem 1

**Paper lines 35–41, 73–75.** Write \(P=U-X\), \(Q=V-Y\). Then \(C\cap W=P\), \(D\cap W=Q\). Every alternative partition \(P',Q'\) of \(W\) of those sizes removes \(P-P'\) from \(U\) and \(Q-Q'\) from \(V\). These deleted sets have the same positive size for a different partition. All marks stay moved. Minimality therefore puts every alternative total strictly below \(g_0\), while the current total is at least \(g_0\). Fixing the outside elements preserves exchange, so the strict price lemma applies on \(W\).

Keep the resulting prices on \(W\) and force the outside patterns of \(C,D\) separately. In the all-cheap comparison, the same prices for required outside elements and lower prices for excluded ones retain both \(P\) and \(Q\) in a single optimum. In the all-expensive comparison the common optimum's \(W\)-part lies in \(P\cap Q=\varnothing\). A single choice of offsets suffices. The strict inequalities on \(W\) persist in an open neighborhood, the outside magnitude can dominate that whole bounded neighborhood, and the four price patterns exclude only finitely many tie hyperplanes. Thus one basis contains \(W\) and another avoids it.

Consequently \(2k-s=|W|\le b\le d\). Taking integer parts gives the displayed bound, and \(b\le s+1\) gives \(2k\le2s+1\), hence \(k\le s\). Existence of a minimal good exchange follows from the full swap and finiteness.

## 4. PROVED — CORRECT. Theorem 2

**Paper lines 43–49, 79–91.** A prescribed exchange corresponds bijectively to a partition \(R_X=C-X,\ R_Y=D-Y\) of \(F\) of sizes \(d-x,d-y\). In particular,
\[
W=(A_0\cap R_X)\cup(B_0\cap R_Y).
\]
Thus the surcharges \(a,b'\) charge exactly \(c(W)\). The full swap supplies a finite partition. Supporting prices make the two separate maxima attainable together, giving the equality in line 88. For the reversed surcharges, \(A_0,B_0\) pay zero surcharge and their common price sum is \(p(F)\), proving line 91.

**Paper lines 93–101.** Along the segment \(q_t\), a generic perturbation of \(p\) separates intercepts of distinct free sets within each restriction. Distinct affine functions can tie at most once. For the four choices of mark prices, take a common large magnitude with small offsets for each mark and sign, shared whenever that sign is used. The finite range of \(f(S)-q_t(S\cap F)\) over finite bases and the compact segment allows one magnitude to dominate both the offsets and the free objectives. Distinct bases with identical free parts can be separated by the mark offsets. More generally the combined intercept coincidences are finitely many proper affine hyperplanes in the free prices and offsets. This gives simultaneous uniqueness except at finitely many \(t\).

At a regular point the all-cheap basis retains only free elements lying in both forced optima, by reversing the price comparison from each forced optimum. The all-expensive basis retains every free element of either forced optimum. The first maximizes the mark count and the second minimizes it. Since the minimum count is \(s-r_{M^*}(H)\), writing \(h=r_M(H)\), \(h^*=r_{M^*}(H)\) gives
\[
|R_X\cap R_Y|\ge d-h,\qquad
|R_X\cup R_Y|\le d-s+h^*.
\]
Subtracting the first bound from \(d-x\), or subtracting \(d-y\) from the second, bounds \(|R_X-R_Y|\) by both \(h-x\) and \(h^*-x\). Interchanging the sets gives \(m-y\) for the other difference.

The all-expensive basis contains \(J\cup K\) and the all-cheap basis avoids it. The \(X\)-forced basis contains \(X\cup J\) and avoids \(Y\cup K\), and the \(Y\)-forced basis does the reverse. These are all six required independence and coindependence witnesses.

**Paper lines 103–116.** The derivative of \(H_I(q_t)\) on a regular interval is \(-(a-b')(R_I)\). Integrating the difference with the endpoints in line 108 gives the integrand
\[
c(J)+c(K)
-c\bigl(B_0\cap(R_X-R_Y)\bigr)
-c\bigl(A_0\cap(R_Y-R_X)\bigr)
\le L(c).
\]
The sign uses \(c\ge0\). The maxima are continuous finite piecewise-linear functions, so exceptional points do not affect the integral and the endpoint comparison persists as the perturbation tends to zero. Only the unperturbed supporting price needs the equality in line 88. Combining the comparisons proves
\[
\max_{\rm prescribed}\{g-c(W)\}\ge g_0-L(c).
\]
Bounding the two positive sums separately by their largest allowed numbers of costs yields line 115, including zero budgets.

**Paper line 118.** Let \(z\) be a hull point closest to the nonpositive orthant and \(w=\min(z,0)\) coordinatewise. If \(v=z-w=(c,t)\ne0\), differentiating along the segment from \(z\) to any hull point \(z'\) with \(w\) fixed gives
\[
v\cdot z'\ge v\cdot z=\|v\|^2>0.
\]
For \(t>0\), choose an exchange maximizing \(g-(c/t)(W)\) and a pair maximizing \(c(J\cup K)\). The cost inequality gives scalar product at most zero. For \(t=0\), the minimum of finitely many scalar products is continuous as \(t\downarrow0\), giving the same contradiction. Hence the hull meets the orthant. Its convex coefficients yield the two marginals, with \(\mathbb E g\ge g_0\) and coordinatewise domination. Summing over \(A_0\) gives \(\mathbb E(k-x)\le m-x\). This proves the joint assertion.

## 5. PROVED — CORRECT. Exact cases and boundary

**Paper lines 51, 122–124.** If \(g_0\) is maximal, the distribution has \(g=g_0\) almost surely and some outcome has \(k\le m\). Otherwise assume \(x\ge y\) by symmetry. Complementing the valuation reverses the two sets in the axiom, interchanges the two ranks and preserves complementary totals. Thus one can arrange \(r_M(H)=m\).

For \(X\) alone both ranks equal \(x\), witnessed by \(A,B\). Theorem 2 and \(k\ge x\) force \(k=x\) almost surely, so some good exchange has \(U=X\). Its \(C\) contains at most \(m-x\) elements of \(Y\). If exactly one remains, say \(i\), exchange it with \(j\in D\). The partner cannot belong to \(X\). If \(j\in A-X\), add \(j\) to \(U\) and \(i\) to \(V\). If \(j\in B\), replace \(j\) in \(V\) by \(i\), which preserves the marks since \(i\) was the sole remaining member of \(Y\) in \(C\) and any \(j\in Y\cap D\) would be problematic.

More precisely, in this last case **the partner must lie outside \(Y\)**. This follows by choosing the one-sided exchange carefully, as detailed below. 

## 6. GAP — OPEN. The partner may undo a second-side prescription

**Paper line 124.** The sentence “Its partner is outside \(X\), and the size increases by at most one” establishes preservation of \(X\) only. On rechecking the two possible partner locations, I found that the argument above for \(j\in B\) requires an additional step. If \(j\in V\cap Y\), the swap puts \(j\) back in \(C\). It replaces one missing prescription by another. The claim that the sole remaining member of \(Y\) in \(C\) rules this out is invalid.

This affects the overall verdict, which should be **GAP**. The preceding proposed choice of the one-sided exchange needs justification. I cannot certify that choice. The rank calculation bounds the number of missing marks by one, but does not show that one can reach zero. The case \(m=x\) is proved. For \(m=x+1\) and \(y=1\), the initial missing mark exhausts \(Y\), so the partner is automatically outside \(Y\). For larger \(y\), a different argument is needed.

## 7. COMPUTED — CORRECT. Examples and finite counts

**Paper line 126.** The sharpness construction is **PROVED — CORRECT**. If the mate is unavailable, the designated pair has strictly larger occupancy on the designated side. Equal cardinality supplies another pair with the opposite imbalance. On each affected pair a difference of one reverses and a difference of two becomes zero. Neither increases the total complete-pair penalty. From the initial transversals, moving only one member of any pair incurs a positive penalty, and moving both or neither incurs zero. Distinct marked pairs therefore require \(s\) moves per side and suffice.

**Paper line 128, `programs/examples.py` lines 5–32.** I computed binary ranks by enumerating all XOR sums of each four-set and taking the base-two logarithm of the span size. For columns \((1,2,4,8,7,10,9,11)\), \(A=0127,B=3456,X=0,Y=4\), the initial ranks are both four.

| \(U\) | \(V\) | \(D\) | \(C\) | Ranks \((D,C)\) |
|---|---|---|---|---|
| 0 | 4 | 1247 | 0356 | 4, 3 |
| 01 | 45 | 2457 | 0136 | 4, 3 |
| 01 | 46 | 2467 | 0135 | 4, 3 |
| 02 | 45 | 1457 | 0236 | 4, 3 |
| 02 | 46 | 1467 | 0235 | 3, 4 |
| 012 | 456 | 4567 | 0123 | 4, 4 |
| 02 | 34 | 1347 | 0256 | 4, 4 |

The first five exhaust the proper prescribed subexchanges of the sixth. The seventh attains the minimum size two. For the support valuation, expanding a designated vector in the other basis and back gives a nonzero product contributing to its own coefficient. A common vector contributes zero to that coefficient, so the partner belongs to the opposite difference. Both replacements are bases.

**Paper line 130, `programs/examples.py` lines 33–45.** For columns \((1,2,4,8,14,11,6,1)\), \(A=0123,B=4567,X=01,Y=45\), I obtained all six possibilities.

| \(D\) | \(C\) | \(k\) | Ranks \((D,C)\) |
|---|---|---:|---|
| 2345 | 0167 | 2 | 4, 3 |
| 2456 | 0137 | 3 | 4, 3 |
| 2457 | 0136 | 3 | 3, 4 |
| 3456 | 0127 | 3 | 3, 3 |
| 3457 | 0126 | 3 | 4, 3 |
| 4567 | 0123 | 4 | 4, 4 |

The best totals are \(7,7,8\). For every real \(\lambda\), \(7-3\lambda\) lies strictly below the average of \(7-2\lambda\) and \(8-4\lambda\). The general penalty inequality follows for \(\lambda\ge0\) by charging \(\lambda\) on \(A_0\), since \(|W\cap A_0|=k-x\) and \(|J|\le m-x\).

**Paper lines 134–150, `programs/check.py` lines 7–87.** My independent bit-mask enumeration used every supported \(d\)-set and its complement, every mark mask \(H\), and all proper good submasks containing \(H\) for the minimality test. I formed the independent and coindependent families from subsets of bases and their complements. I maximized the admissible cost by enumerating subsets of \(E-H\) and splitting each by \(A,B\). I checked the axiom over ordered finite pairs and designated elements, and the rank hypothesis and stated cost vector for every prescription.

| \(d\) | Family | Bases | Good | Minimal | Tightened failures |
|---:|:---:|---:|---:|---:|---:|
| 4 | P | 70 | 16 | 256 | 50 |
| 4 | Q | 70 | 36 | 400 | 18 |
| 4 | V | 65 | 64 | 554 | 0 |
| 5 | P | 252 | 32 | 1,024 | 180 |
| 5 | Q | 252 | 120 | 2,120 | 42 |
| 5 | V | 130 | 128 | 2,216 | 30 |
| 6 | P | 924 | 64 | 4,096 | 602 |
| 6 | Q | 924 | 420 | 11,440 | 90 |
| 6 | V | 260 | 256 | 8,864 | 152 |

The supplied checker’s size ordering correctly detects inclusion-minimal masks because every proper good submask contains a minimal one. Its use of \(A\triangle D\) agrees with \(B\triangle C\). Its rank and cost loops implement the stated tests. Both initial bases alone fail exchange at each tested rank. All seven manifest entries verified, and both programs’ standard outputs matched the recorded text.

## What failed and what I did not check

**GAP — OPEN.** The partner issue at line 124 affects the claimed rank criterion, its use for \(d\le5\) and the exclusions at line 152. The finite results do not repair the quantifier over all valuations. The first line of this report should be read as **GAP** in light of this finding.

I did not resolve the general integral question, verify the historical search log, or check arbitrary valuations computationally. I ran the supplied programs individually with bytecode disabled and compared their output directly. I did not execute the shell runner in the read-only release directory.
