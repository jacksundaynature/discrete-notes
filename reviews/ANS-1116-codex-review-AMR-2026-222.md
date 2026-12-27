# Independent referee report on AMR-2026-222, version 1

> *Editorial note (2026-12-27; added on publication, not part of the report).* The report is by OpenAI Codex (model gpt-6.2-sol) and is about version 1 of [AMR-2026-222](../papers/mixed-updating-complete-bipartite-graphs/paper.md). The search for earlier work and the source simulations were outside the review. The reviewer’s own verification programs are not included. In this copy the original title is moved above the verdict and this note is added; a final newline is added. Nothing else was changed. SHA-256 of the original report: `accffd45a7e999bb1f27f37d430cbdc13ae659ed3e23428c71e6ef3a575e14c8`.

CORRECT

**PROVED — CORRECT.** The uniform single-cooperator threshold is exactly \(n/m>3+2\sqrt2\) for \(1\le m\le n\). Whenever it holds, one can choose a strict mixture and a donation game for which the uniform slope is positive and both pure slopes are negative at those same payoffs. The proof covers singleton parts, equal parts and both pure endpoints. See `paper.md`, lines 9–19 and 65–124.

**COMPUTED — CORRECT.** On \(K_{2,16}\) at \((b,c)=(1000,1)\) and \(\delta=9/10\), I obtained the uniform slope \(10734266801/6722844480\). I verified the printed quadratic coefficients against all 49 transient equations for each of the three update rules. The cooperator slopes have the claimed signs at every location. The two defector slopes at the mixture have opposite signs. See lines 17 and 126–167.

**PROVED — CORRECT.** The polynomial-time test decides benefit blindness for every single-mutant placement as Brewster defines it. The complete-bipartite characterization concerns the stronger requirement of independence for every initial set. The variable-mixture procedure decides strict first-order advantage under the stated rational-input assumptions. See lines 19 and 169–207.

**OPEN.** The paper leaves the structural classification for singleton blindness and Brewster’s third question about finite gains unresolved. Its opening summary accurately states the scope of the results.

## 1. Source and conventions

**PROVED — CORRECT, lines 9–11, 19, 23–34, 63, 191–199, 217 and 221–222.** I read the saved text of Brewster’s v1, including §§2.1–2.6, §3.2, Theorem 4, the discussion on p. 14 and the relevant supplementary formulas. The source uses accumulated payoffs, pre-update fitness, a uniform death followed by local fitness competition in dB, and global fitness selection followed by uniform neighbor replacement in Bd. Its \(\delta\) is the dB probability. Its blindness definition concerns the derivative at zero for a single cooperator at **each** possible location. The paper retains these conventions. The degree bound for fitness follows from \(\pi_i\ge-cd_i\). [Brewster, v1](https://arxiv.org/pdf/2612.17061v1)

The first source question is broader than the bipartite threshold. The paper gives a family classification under uniform weak selection, a nonstar example that works from every vertex, and a decision method for individual graphs. The second question asks for a way to decide blindness, which the singleton test supplies. The third concerns the magnitude of gains at finite selection. Lines 19 and 217 distinguish these scopes correctly.

The attribution of the low-degree reduction agrees with the replacement-probability expansion and fixed-initial-state theorem in McAvoy and Allen, especially Eq. (7), Definition 1 and Theorem 2. [McAvoy and Allen](https://arxiv.org/pdf/1908.03827)

## 2. Neutral fixation and differentiation

**PROVED — CORRECT, lines 29–61.** For either pure rule, every oriented edge has positive probability whenever fitnesses are positive. A prescribed sequence of copies along a rooted spanning tree reaches consensus within \(N-1\) steps. Taking the minimum of these positive probabilities over the finite transient state space gives a geometric absorption bound in blocks. Consequently \(I-U\) is invertible. The transition denominators and the transient determinant are nonzero at zero selection, so the solution is analytic there.

For a pool \(P\) of size \(k\), differentiation gives

\[
\left.\frac{d}{dw}\frac{f_i}{\sum_{h\in P}f_h}\right|_0
=\frac{\pi_i-k^{-1}\sum_{h\in P}\pi_h}{k}.
\]

The constant fitness derivative cancels. A replacement \(i\to j\) changes \(v\cdot x\) by \(v_j(x_i-x_j)\). Equating its neutral drift to zero gives exactly line 41, including the orientation of the rates. The backward lineage chain is irreducible, so the normalized weights exist uniquely and are positive. The martingale’s two boundary values identify \(p_0\). Differentiating the harmonic equation now gives lines 48–52. Summing the neutral iterates of this equation proves the factor \(1/N\) in lines 55–61.

**PROVED — CORRECT, line 63.** Let \(T x=\mathbf1-x\). Since the drift is multilinear of degree at most two after reducing squares, \(g-g\circ T\) is affine. Its two boundary values force its constant term and the sum of its linear coefficients to vanish. Neutral copying commutes with \(T\) and preserves this linear subspace. On that finite-dimensional subspace \(I-U\) is injective, hence surjective. Thus \(Y-Y\circ T\) belongs to the same subspace, and its sum over the singletons is zero. With defector slope \(-Y(\mathbf1-e_i)\), this proves the uniform comparison. Both uniform neutral probabilities are \(1/N\), so strict slope signs imply the stated comparisons for sufficiently small positive \(w\). This argument gives no such equality of slopes at an individual vertex.

## 3. Complete bipartite graphs

### Neutral moments

**PROVED — CORRECT, lines 67–89.** A first-part target copies at rate \(u\) in units of \(N\) steps, and a second-part target at rate \(v\). Hence \(vX+uZ\) has zero drift. Normalization gives line 74.

I derived the integrated moments independently by tracing two neutral ancestral lines. Let \(T_{AA},T_{BB},T_{AB}\) be mean meeting times in units of \(N\) steps for distinct vertices in the indicated parts. A same-part pair jumps to opposite parts at its first move. For an opposite-part pair the moving lineage may immediately hit the other lineage. First-step conditioning therefore gives

\[
T_{AA}=T_{AB}+\frac1{2u},\qquad
T_{BB}=T_{AB}+\frac1{2v},\qquad
(u+v)T_{AB}=1+u\gamma T_{BB}+v\alpha T_{AA}.
\]

A nonexistent same-part pair is omitted when its part has size one. Its multiplier is then zero. Under a uniform singleton start, conditional on two distinct ancestors, the probability that the first is cooperative and the second defective is \(1/N\). Coincident ancestors contribute zero. Thus

\[
a=\frac{\alpha T_{AA}}N,\qquad
h=\frac{\gamma T_{BB}}N,\qquad
s=\frac{2T_{AB}}N.
\]

Solving gives exactly lines 77–79, since \(u+v-u\gamma-v\alpha=u/n+v/m>0\).

The paper’s forward calculation also works. The scaled mean and second moment of \(\Delta X\) are \(u(Z-X)\) and \(uD/m\), and \(\Delta X\Delta Z=0\). These give the three displayed generator equations. The initial means are \(\alpha/N,\gamma/N,2/N\), and the initial mean of \(X-Z\) is zero. Its drift is \(-(u+v)(X-Z)\), proving \([X-Z]=0\).

### Drift, cost and threshold

**PROVED — CORRECT, lines 91–112.** Write \(E=X-Z\). Expanding the two parent pools directly gives the following alternative form of the scaled drift:

\[
\begin{aligned}
(u+v)g={}&\beta b\left(mF+nH-\frac N2D+\frac{n-m}{2}E\right)\\
&-c\left\{\delta(mvH+nuF)
+\beta\left[\frac N2D+\delta(m-n)(F-H)+\frac{n-m}{2}E\right]\right\}.
\end{aligned}
\]

Indeed, the dB benefit is constant within each competing pool. For Bd, use \(Z(1-X)=(D-E)/2\), \(X(1-Z)=(D+E)/2\), and \(W(Z-X)=mn(F-H-E)/N\). The two simplifying identities are \(nv+mu=N\) and \((mu/n-nv/m)mn/N=\delta(m-n)\). Integration removes \(E\) and gives lines 95–98.

Since \(\alpha\le\gamma\) and \(u\ge v>0\), the moment formulas imply \(a\le h\). Thus \(\delta(m-n)(a-h)\ge0\). The Bd cost bracket is at least \(Ns/2>0\). At pure dB the cost is positive for \(n>1\), and on \(K_{1,1}\) pure dB gives zero slope. This accounts for the exceptional endpoint.

**PROVED — CORRECT, lines 11–17 and 116–124.** Direct substitution gives

\[
2S=-2s+\frac{m-1}{Nu}+\frac{n-1}{Nv}.
\]

Multiplying by \(Nuv(v/m+u/n)\) and substituting \(s\) gives

\[
2Nuv(v/m+u/n)S=Juv-\gamma u^2-\alpha v^2.
\]

For pure Bd, \(t=v/u=(m/n)^2\), and

\[
Jt-\gamma
=\left(\frac{m-1}{n}-4\right)t-\gamma(1-m/n)<0.
\]

This includes \(m=n=1\). Pure dB has \(G=0\). For \(m<n\), \(v\) increases and \(u\) decreases strictly as \(\delta\) increases, so the strict mixtures cover exactly \(t\in((m/n)^2,1)\). On that interval \((\gamma/t+\alpha t)'=\alpha-\gamma/t^2<0\). The infimum is \(\gamma+\alpha\), attained only at the excluded endpoint. Consequently a positive \(G\) is possible exactly when

\[
J-\gamma-\alpha=\frac mn+\frac nm-6>0.
\]

For \(m=n\), substitution at \(t=1\) gives a negative sign. A positive \(G\) allows \(b/c>\max(1,C/G)\). Otherwise \(C\ge0\) precludes a positive slope. The two pure slopes are strictly negative for the successful sizes because \(n>1\). Solving the quadratic for \(n/m\ge1\) gives the claimed strict threshold. In particular \(m=1\) first works at \(n=6\), in agreement with Brewster’s Supplement S2.2, and \(m=2\) first works at \(n=12\).

### Fixed-payoff certificate

**COMPUTED — CORRECT, lines 17, 128–167 and 211.** I used exact rational arithmetic to draw from the four classes \(A_C,A_D,B_C,B_D\), differentiating the within-part and global draws separately. I solved the overdetermined equations on the count states and compared the resulting coefficients and slopes with the fractions parsed from the paper. The results at \(b=1000,c=1\) were

| \(\delta\) | Uniform | Small-part cooperator | Large-part cooperator |
|---|---:|---:|---:|
| \(0\) | \(-3683933/10530\) | \(-1379999/25350\) | \(-14707228/38025\) |
| \(9/10\) | \(10734266801/6722844480\) | \(1364201551/142574784\) | \(5512213699/9183493440\) |
| \(1\) | \(-79/81\) | \(-103/24\) | \(-323/576\) |

At the mixture the benefit coefficient was \(61456/21008889\) and the cost penalty was \(992405911/746982720\). The defector slopes were \(13243895729/142574784\) and \(-123128879299/9183493440\), respectively. Their weighted mean is the negative of the uniform cooperator slope.

**PROVED — CORRECT, lines 144–167.** A short way to verify the certificate is to compare coefficients of \(F,H,D,E\). For the proposed polynomial, \(-LY\) has coefficient vector

\[
\left(
2um^2 A_1-2vmn A_3,\ 
2vn^2 A_2-2umn A_3,\ 
-u m^2\alpha A_1-v n^2\gamma A_2+(u+v)mn A_3,\ 
(u+v)A_4
\right).
\]

This follows from lines 85–89. Equate this vector to the expanded drift above with \(m=2,n=16\). Both boundary values are zero, so uniqueness suffices. My independent count calculation recovered all twelve entries of lines 154–156 and gave zero residual at every transient state for each row.

The deliberate change to \(A_1\) adds \(4u(2F-D/2)\) to the residual. For \(i=1\), \(F=1/4,D=1/2\), so this is \(u\). For \(i=0,2\), it is \(-2uD\), which is nonzero except at consensus. This proves the reported 49 failures per mutation.

## 4. Arbitrary graphs

**PROVED — CORRECT, lines 171–183.** The quadratic cross coefficient of \(D_{ij}\) is \(-2\) and occurs in no other basis element. The remaining linear forms \(x_i-x_N\) are independent. Reduction of squares and elimination of \(x_ix_j\) leave a linear form whose coefficients sum to zero by the boundary values. Copying preserves this space, including when a disagreement collapses to zero. Invertibility follows by restriction and finite dimension. Expanding \(D_{jk}-D_{ik}\) verifies line 182 even for \(k=i,j\).

**PROVED — CORRECT, lines 185–197.** At pure dB, \(r_{ij}v_j=1/\sum_k d_k\) on every oriented edge. The differentiated equation is linear in \(b,c\), so the formal input \((1,0)\) extracts exactly the benefit coefficient. Evaluation at \(e_i\) gives \(\lambda_i+\sum_{j\ne i}h_{ij}\). Testing each of these numbers implements the source quantifier. The uniform test gives only their average.

The dimension is \(O(N^2)\). Each ordered replacement and each payoff term can be enumerated in polynomial time. Clearing the degree and population denominators takes polynomially many bits, even using their product over the polynomially many terms. For integer entries bounded by \(M\), a minor of order \(k\) has absolute value at most \(k!M^k\). The same bound applies to augmented minors with the corresponding entry bound. Fraction-free elimination with pivoting thus uses polynomially many operations on polynomial-bit integers.

**PROVED — CORRECT, lines 199–205.** The \(-x_j\) terms in the dB benefit drift cancel because centered benefits sum to zero in each pool. In a triangle, putting the singleton at a triangle vertex makes every surviving summand nonpositive and at least one strictly negative. In a triangle-free graph with adjacent cooperators \(p,q\), both receive coefficient 1 and every vertex receives at most 1. Thus every surviving summand is nonnegative. On a walk \(q,p,j,k\) whose ends are nonadjacent, \(k\) misses \(q\) by assumption and misses \(p\) by triangle-freeness. The competition at \(j\) therefore gives a strictly positive contribution from \(p\).

If no such walk exists, contraction of any three consecutive steps to one edge reduces every odd walk to an edge with the same ends. An odd closed walk would require a loop. Hence the graph is bipartite, and connectivity supplies an odd path between every two vertices in opposite parts, forcing adjacency. Conversely, complete bipartite graphs give equal benefits within each pool. Invertibility transfers the criterion \(g_b\equiv0\) to \(Y_b\equiv0\). The two-cooperator witness justifies the stronger all-sets statement only.

**PROVED — CORRECT, line 207.** The normalized balance and restricted transient matrices are nonsingular at both endpoints and throughout the interval. Cramer’s rule gives rational functions with nonvanishing denominators there. For rational inputs, real-root isolation and interval sampling decide strict positivity, including repeated roots and the identically zero case. For variable \(r>1\), a positive slope \(B\) permits large \(r\), while \(B\le0\) requires and suffices that \(B+K>0\). Imposing the two strict pure-rule inequalities first produces an open interval or the empty set. On a bounded interval, positivity somewhere is equivalent to a positive limiting value at one end by affinity and continuity. On an unbounded interval the same large-\(r\) argument applies. This proves the stated decision rule.

## 5. Reproduction and attempts to falsify the claims

**COMPUTED — CORRECT, lines 211–215.** I ran the supplied checker on a copy in the working folder. All eight manifest entries verified and all three output comparisons passed. I inspected `moments.py` lines 5–38, `pairs.py` lines 27–94 and `states.py` lines 35–141. The pair solver transposes the matrix of basis images correctly. The direct solver includes absorption in the differentiated right-hand side. Its mutation assertion checks for at least one failure, and its saved output records the full count of 49, independently proved above.

My independent programs used exact rational arithmetic.

- `independent.py` solved both payoff coefficients on \((1,1),(1,5),(2,2),(2,3),(2,16),(3,5),(4,4),(2,11),(2,12),(3,17),(3,18),(5,29),(5,30)\) at \(\delta=0,1/3,9/10,99999/100000,1\). All 65 cases passed the stated sign and consistency checks. The three fixed-payoff certificates were also checked separately.
- `full.py` enumerated every nonconsensus bit configuration, solved neutral fixation, then solved for the two payoff derivatives. On \(K_2,K_{1,3},K_{2,3},K_3,P_4\), the paw and \(C_6\), I compared every singleton neutral value and slope with the supplied pair solver at \(\delta=0,2/5,1\) and \((b,c)=(1,0),(0,1),(7,2)\). All 63 comparisons passed. The uniform defector identity held for both coefficients.
- `grid.py` used the two-lineage recurrence above on all 414 pairs \(1\le m\le12,\ m\le n\le40\), with the 21 grid probabilities and the additional near-dB value in line 213. It also matched both coefficients of Brewster’s Eq. (S1.25) for \(2\le n\le50\) and \(\delta=k/20,\ 0\le k\le20\), giving 1,029 star comparisons.

The independent pure-dB benefit results were as follows. The path is in path order, and the pendant vertex of the paw comes last.

| Graph | Singleton benefit coefficients |
|---|---|
| \(K_2,K_{1,3},K_{2,3}\) | Zero at every vertex |
| \(K_3\) | \(-1/6\) at every vertex |
| \(P_4\) | \(1/18,\ 11/126,\ 11/126,\ 1/18\) |
| Paw | \(-9/104,\ -9/104,\ -9/104,\ -3/208\) |
| \(C_6\) | \(1/6\) at every vertex |

**COMPUTED — CORRECT with the stated finite range, line 213.** I tested whether the fixed near-dB sample could miss a successful size just above the threshold. For \(m=6930,n=40391\), \(n^2-6mn+m^2=1\), yet at \(\delta=99999/100000\) I obtained

\[
G=-\frac{77847658475742729838264000}
{38990342575997600964135418619459650241991}.
\]

At \(\delta=999999/1000000\) I obtained

\[
G=\frac{3486384279004318245736000}
{38949287920459192631934731800359221350991}.
\]

Thus the fixed sample would fail as a universal test. The paper confines it to the stated grid and proves the general existential assertion by varying \(\delta\).

## What failed

**PROVED — CORRECT with a notation clarification, lines 36 and 82.** Line 36 defines \(U\) with zero boundary values. Line 82 uses the drift of \(X\), which equals one at all-cooperator consensus. For that intermediate calculation use the full neutral expectation operator \(P_0\) in \(N(P_0-I)X\). On \(F,H,D,X-Z,Y\) the full and zero-boundary calculations agree. Reading line 82 literally with a killed operator on \(X\) would omit the probability of jumping to all cooperators. The displayed moment equations follow directly from actual increments, so this notation issue does not leave a proof gap.

**OPEN — access and execution limitations.** The web tool could not retrieve the v1 PDF of [Brewster](https://arxiv.org/pdf/2612.17061v1). I used the locally saved v1 text identified by its title, author, arXiv version and date. The environment denied the requested priority adjustment for the supplied checker. The command continued and completed all checks. I ran calculations sequentially.

## What I did not check

**OPEN.** I did not verify the saved Brewster text byte for byte against a fresh PDF, check later versions, audit the source’s Lean proofs or simulations, or reproduce the historical search log in line 217. I checked the relevant portions of McAvoy and Allen. I did not implement the symbolic root-isolation procedure, exhaustively classify graphs by singleton blindness, or evaluate finite-selection gains. The computations above cover the specified finite ranges. The unrestricted threshold and decision claims rest on the proofs.
