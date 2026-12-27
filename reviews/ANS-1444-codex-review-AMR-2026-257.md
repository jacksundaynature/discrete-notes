# Independent referee report — Avoidance by principal Latin isotopes from order 128, version 1

> *Editorial note (2026-12-27, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on version 1 of [AMR-2026-257](../papers/principal-latin-isotopes/paper.md) in a separate session of the same kind of system as the author. The reviewer found both bounds correct and checked the numerical estimates and order-eight searches. No repair was needed. The publication edits were not reviewed again. The original heading is placed above the verdict and the version reviewed is identified. Operator names use mathop with roman letters where present. This editorial note and a final newline are added. Progress lines are dropped and local paths and request numbers are neutralized where present. Line references and verdicts refer to the text reviewed. SHA-256 of the original report: `35f321d570078a90a23828e6e9bfcaf97fc4ff64364877835599065ac4166afa`.

CORRECT

**PROVED — CORRECT.** Theorem 1 holds as stated. For every pair of Latin squares of the same order \(n\ge128\), the fraction of row permutations admitting an avoiding column permutation is greater than \(0.017\). The proof gives a failure probability below \(0.982940\), including both orientations of Hall failure.

**PROVED — CORRECT.** The block proposition and Theorem 2 hold with the stated hypotheses. The list bound is uniform for \(1\le t\le(1-\varepsilon)\log n\) for each fixed \(0<\varepsilon<1\) and sufficiently large \(n\).

**COMPUTED — CORRECT.** I reproduced all 1,128,960 order-eight cases, the 28 individual histograms, the ten full-permutation samples, the four-trial witness, and the numerical certificates. I found one minor discrepancy in the description of the implementation at line 279. It has no effect on the search or its coverage.

**OPEN.** The paper leaves general pairs of orders 8 through 127 unresolved. The four-trial bound applies to the displayed representatives and relative symbol labellings.

Line numbers below refer to `paper.md` unless a program is named.

## 1. Source and quantifiers — CORRECT, PROVED

**Lines 9–23, 221–227, 287.** I compared the definitions, Theorem 1, the partial square, Conjectures 4 and 5, and the report of verification through seven with [Cambie and Wanless, version 1, pp. 1 and 4](https://arxiv.org/pdf/2610.20008v1). The quotation at line 13 agrees with Conjecture 4. The two independent permutations act on rows and columns with symbols fixed. Taking inverse permutations accommodates either convention for moving indices.

Exchanging the last two coordinates of every triple in both squares preserves disjointness and the property that any two coordinates determine at most one triple. It turns the source’s row and symbol permutations into row and column permutations. This proves the implication at line 21 even for a partial target. The source reports the computation through seven. The list conditions match Conjecture 5, including separate restrictions in every row and every column. The [public argument cited as reference 2](https://github.com/the-omega-institute/trureturing/issues/22783) does formulate the fixed-bound problem and uses an asymptotic overlap estimate with fixed parameters.

## 2. Small Hall witnesses — CORRECT, PROVED

**Lines 27–39.** For each pair of columns, matching equal symbols gives a bijection of the two row sets. With either column fixed, every row pair belongs to exactly one board as the other column varies. Thus the number of missing colours is the degree on either side.

If the colour multiplicities are \(m_\alpha\), the excess \(\sum_{m_\alpha>0}(m_\alpha-1)\) equals \(d\). Since \(m\le2(m-1)\) for \(m\ge2\), at least \(n-2d\) positions have singleton colours. Each new cell shares a row with one removed cell and a column with the other. The matching property excludes both removed colours there. Every previously present colour available at a new cell therefore still occurs elsewhere. This proves both conditional bounds, including when the two new colours coincide.

**Lines 42–55.** Reversing the transposition interchanges \(a,a'\). For \(\lambda\ge0\), put \(Q=-M'/M\). The two conditional bounds give
\[
1-2Q/n\le e^{2\lambda}Q/(n-1).
\]
Consequently \(Q\ge(n-1)/(2-2/n+e^{2\lambda})\), which implies the weaker bound used in the paper. Integrating from zero gives line 47.

A deficient set of size \(k\) has at least \(n+1-k\) non-neighbours. Taking exactly that many and orienting the smaller side first gives the required rectangle. All its smaller-side degrees are at most \(s-1\). The logarithm of \(s z^{(s-1)/2}\) has second derivative \(-1/s^2\). At \(n=24\) the right endpoint is \(4.5(0.3)^{7/4}<1\), and its logarithmic derivative in \(n\) is \(1/n+3\log(0.3)/32<0\) thereafter. Thus the endpoint used at line 50 is valid even when \(3n/16\) is nonintegral.

Taking \(e^{-2\lambda}=z=0.3\) gives the stated Markov bound. Its fourth power at 128 is
\[
(32/3)^4(8/15)^{127}(3/10)^{-46}<0.024^4.
\]
The ratio per unit increase of \(n\), raised to the 32nd power, is \((8/15)^8/z^3<1\).

## 3. Board avoidance lemma — CORRECT, PROVED

**Lines 60–87.** For a minor permutation, the \(r\) possible expansions are indexed by direct insertion or the edge to split. Each forbidden inserted incidence loses at most \(t\) times the minor weight in the lower estimate, and deleting an old factor at most one can only help. This gives \(Z\ge(r-2td)Z_e\). Conversely each full permutation compresses uniquely. In the split case the compressed weight is at least the full weight times \(1-tB_{kl}\). Given the image \(l\ne j\) of \(i\), the residual law is a weighted permutation of side \(r-1\). Each possible preimage of \(j\) has probability at most \(1/(r-1-2td)\), since its entry weight is at most one. At most \(d\) preimages incur the loss. Summing compression weights counts each minor \(r\) times and proves the lower estimate.

Two successive deletions give the lower bound by discarding the positive product of the relative errors and using \(2n/(n-10)<2.2\). For the upper bound,
\[
\frac{n^2}{(n-2td)(n-1-2td)}-1
=\frac{n(1+4td)-2td(1+2td)}{(n-2td)(n-1-2td)}.
\]
The denominator is at least \((n-8)(n-9)\). This proves both upper estimates at line 84.

**Lines 89–113.** Splitting the inserted product gives the exact remainder
\[
(1-tx)(1-ty)-(1-tz)(1-t(x+y))
=tz+t^2(xy-zx-zy).
\]
The constant and linear terms multiplying \(1-tz\) sum by minor expansion to \((n-1-t(a-1))q_e\). Direct insertion supplies the missing \((1-t)q_e\). Substitution of \(u\) gives line 101 with the displayed signs.

For the lower estimate on \(\epsilon\), use \(m-a\le nd\) in the upper bound for \(n^2R\), \(n^2S\le1.17(d-1)^2\), and \(a(a-\mu)\ge-d^2/4\). For the upper estimate use \(m-n^2R\le a+2.2td\mu\) and \(-n^2S\le1.17d(a-1)\). The coefficient of \(\mu\) in \(2.2d\mu+a(a-\mu)\) is positive. At \(\mu=d\) the larger endpoint value of \(a(a-d)\) on \([1,2d-1]\) occurs at \(2d-1\). The reciprocal factor is at most \(128/121<1.06\). These calculations give precisely the two majorants at lines 108–109.

**Lines 115–129.** One row and column deletion removes at most four forbidden cells from the original \(2n\). Removing the star of a remaining forbidden cell loses at most three more. Thus \(2n-7\) is safe. The two relative losses total at most \(4/(n-7)<4.4/n\). Also \(z(x+y)\) sums to at most four, giving the negative contribution \(4.68/(n-1)\). At the worst endpoint the lower bound on \(r(R+tS)\) exceeds \(1.81\). Solving the insertion equation gives
\[
rq_e\le1+\frac{1.19t}{r-3}\le1+\frac{1.23t}{r}.
\]
This applies on the residual board as well. On the original board,
\[
n^2R\le(2n-3)(1+(1.1+2.6t)/n)\le2n-0.8+5.2t.
\]
With \(a=3,\mu=2,n^2S\le1.17\), this yields \(0.8t-3.37t^2\) as claimed. Division by \(1-3t/n\) permits the lower bound \(0.8t-1.06(3.37)t^2\), whose integral exceeds \(-1\).

Finally the derivative of the permanent sums the single minors with a minus sign. Integrating gives
\[
\log P(F)=-\mu-\frac{\sum_e a_e-m^2/n}{2n^2}
-\frac1{n^3}\sum_{e\in F}\int_0^1\epsilon_e(t)\,dt .
\]
Use \(m\le dn\) for the general bound and \(m=2n\) for the sharper upper bound. At \(t=1\) every allowed line has size at least \(n/2\). A set of at most \(n/2\) vertices has enough neighbours by a single degree, and a larger set meets every opposite neighbourhood. This justifies the logarithm at the endpoint.

## 4. Joint estimates — CORRECT, PROVED

**Lines 133–151.** Three positions in a rectangle include an incident pair, so no edge has multiplicity three. For either diagonal, fixing the first column and an edge of its board determines a unique different column in the other row containing that edge. The mean is therefore \(n/(n-1)\) per diagonal. In a triple the two incident boards meeting at its corner are disjoint, and the remaining board has degree one at each vertex, ruling out two doubled edges at one vertex.

Counting row and column stars gives
\[
\sum_e a_e=\sum_x(d-u_x)^2-m
=2nd^2-4dh+2h+2l-m.
\]
Subtracting \(m^2/n\) with \(m=dn-h\) gives the coefficient \(2d-3\) in line 144. In a triple the nonnegative overlap terms contribute at least \(\bar h/n\ge1/n\) to the average lower estimate from \(e^x\ge1+x\). This recovers the stated \(-2-243/(4n)\) factor.

**Lines 153–160.** With \(y=h/n\le d/2\), the quadratic term \(y^2/(2n)\) is at most \(dy/(4n)\). After the indicated enlargement of the linear coefficient, the overlap exponent is at most \(y(1+(5d-4)/(4n))\). The chord on \([0,d/2]\) gives the multiplier \(n/(n-1)\) after averaging. The baseline exponent is nonpositive in every case, and the quadratic Taylor upper bound contributes at most the displayed \(D_d^2/(2n)\) after scaling. All positive corrections decrease with \(n\).

**COMPUTED — CORRECT.** My rational enclosures at \(n=128\), in the order incident pair, opposite pair, triple, quadruple, give respectively an upper, upper, lower and upper bound of approximately
\[
-0.132692016,\quad 0.1229707004,\quad
-0.1232035461,\quad 0.0400250593.
\]
I used the degree-20 exponential sum with the geometric remainder and reciprocal bounds for \(e^{-1}\). All four strict roundings in lines 137–140 and 160 hold.

## 5. Fourth-degree statistic and Theorem 1 — CORRECT, PROVED

**Lines 164–171.** The cross term with \(J\) is \(-2n\delta^2\|H^T\mathbf1\|^2\). Adding the correction leaves only a constant and a multiple of the total entry sum of \(U\) from these two terms. The remaining trace expressions are invariant under transposition. This proves the orientation identity pointwise, including for irregular degrees.

**Lines 173–189.** Expanding \(G_j^2\) using \(X^2=X,Y^2=Y\) gives coefficient \(1-4c+2c^2+2b>0\) on \(XY\). For two different columns the expansion gives one quadruple, four triples with coefficient \(-c\), two within-column pairs with coefficient \(b\), and four cross-column pairs with coefficient \(c^2\). Two cross-column pairs share a row. Averaging works for each fixed row pair and each pattern. No independence assumption on the actual rectangle is required.

There are \(n(n-1)\) off-diagonal Gram entries, each contributing at most \(0.158n+(n-1)B\) apart from the single means. The diagonal identity follows from \(b=\!c^2-\delta^2\) and \(v+\delta^2=c^2+(1-2c)p\). The degree second moment uses \(n(n-1)\) ordered pairs in one line, giving \(v+wa\) after division by \(n\). The single-mean errors are bounded by the stated factorial allowance. This gives line 186.

Using the paper’s rounded lower bound on \(b\) gives \(B\le0.31330556\), and \(C=0.44955818\). Since \(-aC<0.158\), discarding the remaining negative terms gives
\[
\mathbb ET/n^3\le0.158+0.31330556+0.1C+10^{-9}
=0.516261379<0.517.
\]
`programs/bounds.py`, lines 74–89, uses \(0.84-0.3678794\) in place of \(0.4722\) in this last calculation. That gives \(0.516246383188872\), explaining the saved upper bound of 516247 millionths.

**Lines 191–204.** For an empty rectangle the contribution from the \(n+1-s\) specified columns alone to \(\|H^T\mathbf1_S\|^2\) is at least \((n+1-s)c^2s^2\). Subtracting the two centring terms gives line 194. The Frobenius inequality uses \(\|\mathbf1_S\mathbf1_S^T\|_F=s\). The lower endpoint at 128 exceeds \(0.06491725\), and the limiting right endpoint exceeds \(0.06495108\). The left correction increases with \(n\) since \(3c^2/16<v\), and the right correction is positive since \(b/2>v\). Concavity covers the whole interval, including odd orders.

Thus a remaining Hall failure forces \(T\ge0.0649^2 n^4\) in either orientation. The union with the small-witness event costs at most
\[
0.024+\frac{0.517}{128(0.0649)^2}
=0.982939437465\ldots<0.983.
\]
This proves the strict percentage in line 15 for the row permutation itself.

## 6. Common internal group — CORRECT, PROVED

**Lines 208–217.** With initial sum \(g\), a common symbol with labels \(g,g'\) conflicts exactly when \(a_i+b_j=g'-g\). Every \(g\) occurs, and the fixed group coordinates make all translations simultaneous permutations.

For \(m=2\) the two equal-sized partitions force intersection sizes \(h,k-h,k-h,h\). The two coarse Latin patterns agree everywhere or disagree everywhere after alignment. Swapping the two coarse columns toggles this choice. Each row group consequently excludes at most \(2\min(h,k-h)\le k-1\) shifts for odd \(k\).

For the balanced case each difference set has size at most \(k/m\). Failure requires equality throughout and disjointness after translation. The expected intersection size of the first two independently translated full sets is \(k/m^2>0\). Hence the first \(m-1\) sets are disjoint with probability strictly below one. Given disjointness, a specified element of the last translated set hits the complement with probability \(1/m\), necessary for failure. The union bound over the \(m\) row groups is strictly below one. The order-ten example works because the two possible equations require \(z=-1\) or \(z=5\) as ordinary integers with \(0\le z\le4\).

## 7. Growing lists and Theorem 2 — CORRECT, PROVED

**Lines 221–231.** For fixed target and source columns, each target row forbids at most \(t\) source rows, and each source row is forbidden by at most \(t\) target rows. From an avoider with a specified assignment there are at least \(m-2t\) legal swaps including the identity. The output determines the original by swapping the specified image back, and identifies the swap partner. This proves the assignment bound whenever the conditioning set is nonempty. Starting with all permutations, each new forbidden cell retains at least \(1-1/(n-2t)>0\) of the survivors, proving positivity inductively and giving \(p_{ij}\ge p_*\).

One changed row assignment affects at most \(t\) entries per graph row by list size, and at most \(t\) per graph column by the target row occurrence condition. A swap involves two old and two new assignments. Coupling uniform completions by exchanging the two candidate images thus gives the absolute line bounds and the spectral bound \(4t\).

**Lines 233–248.** Given a surviving entry, consistent past assignments leave a uniform residual avoider. For \(m>4t\), Bayes’ rule bounds the next conditional mean by \(wm/(m-2t)\). The expected absolute increment equals twice its expected positive part, so it is at most \(4tw/(m-2t)\le8tw/m\). For \(m\le4t\), \(2w\) suffices. Before stopping, summing along a line and multiplying by \(4t\) bounds each conditional product’s absolute line sum by \(64t^2np_*/m\). The same calculation bounds the scalar conditional variance since the absolute line increment is at most \(4t\). The decision to include the crossing increment is determined by the preceding state, so the stopped differences retain conditional mean zero.

**Lines 250–256.** [Tropp, Theorem 1.2 and Corollary 1.3, pp. 2–3](https://arxiv.org/pdf/1101.3039) give the quoted maximal inequality, including the two predictable products and the rectangular dimension prefactor. Here the exponent is at least
\[
\frac{np_*}{32(64t^2H_n+t/3)}
\ge\frac{np_*}{2080t^2H_n}.
\]
The matrix costs \(2n\) in the prefactor and the two tails of \(2n\) scalar lines cost \(4n\). A stopped path would have a line deviation at least \(np_*\), so a successful path reaches the final matrix. A deficient side of size \(s\) would have mass above \(3np_*s/4\) in at most \(s-1\) neighbours, while the mean plus the operator-norm error gives strictly less than this. This includes \(s=1\), where the neighbour set is empty.

Finally \(\log(1-x)=-x+O(x^2)\) with \(x=1/(n-2t)\) gives the claimed uniform expansion. Thus \(np_*\ge(1-o(1))n^\varepsilon\) throughout the specified range, and \(t^2H_n\log(6n)=O(\log^4 n)\). Both numerical hypotheses eventually hold.

## 8. Finite searches and examples — CORRECT, COMPUTED

**Lines 260–277 and `programs/eight.cpp`, lines 24–54, 95–140.** I constructed the seven tables from their products, formed forbidden column masks by locating each target symbol in the aligned source row, and used augmenting paths for existence. The intercalate counts were \(16,48,112,80,16,24,32\). The two tied tables had 16 and 0 unordered row pairs inducing eight-cycles. Both invariants survive reindexing because row pairs are permuted and symbol relabelling conjugates their relative permutations. For group tables the relative map is left translation by the second row element times the inverse of the first.

Applying a common inverse symbol labelling leaves one arbitrary relative labelling. Inverting both witness permutations reverses the pair, and reindexing composes with the witnesses. This justifies \(28\cdot8!=1,128,960\) cases for existence. My first-success totals were as follows.

| Row images | First successes |
|---|---:|
| `01234567` | 1,086,496 |
| `01234576` | 37,400 |
| `01234657` | 3,440 |
| `01234675` | 1,624 |

For \(T_1,T_2\) with symbol images `02457136`, direct enumeration of all \(8!\) column permutations on each trial gave \(0,0,0,7\). The complete fourth-trial list is `16273045`, `62473051`, `62703145`, `62703451`, `62730145`, `62730451`, `62753041`. With `01234675` and `62473051`, the avoiding square is

```text
34065721
65107234
07321465
21643507
43756012
70412356
12534670
56270143
```

**Lines 279–285 and `programs/eight.cpp`, lines 56–64, 141–156.** I counted matchings by starting \(D(\varnothing)=1\) and adding \(D(S)\) to \(D(S\cup\{j\})\) for every \(j\in N_{|S|}\setminus S\), with zero-based rows. Each partial injection extends once per available neighbour. The resulting counts over all \(8!\) row permutations were as follows.

| Bases | Symbol images | Successful rows | Avoiding pairs |
|---|---|---:|---:|
| 0,2 | `01234567` | 38,144 | 2,283,264 |
| 0,3 | `01234567` | 38,464 | 2,185,344 |
| 0,0 | `01234567` | 40,320 | 6,005,800 |
| 1,2 | `01234567` | 39,168 | 4,992,288 |
| 3,4 | `01234567` | 39,168 | 4,585,120 |
| 5,6 | `01234567` | 39,168 | 3,817,200 |
| 0,6 | `01234567` | 39,552 | 4,107,808 |
| 2,6 | `01234567` | 38,400 | 2,842,048 |
| 4,6 | `01234567` | 36,672 | 2,246,496 |
| 0,0 | `02461357` | 37,440 | 1,653,376 |

The paper’s inclusion-exclusion counts the same injections by removing maps missing a column. Its signed sum is safe in 32-bit signed arithmetic since even the sum of absolute values is bounded by \(\sum_{k=0}^8\binom8k k^8=179084288\) or, more simply, by \(128\cdot7^8+8^8<2^{31}\) using the even and odd subset counts separately for a signed partial sum. The ten totals also fit since \((8!)^2<2^{31}\).

**Lines 287–289.** The fixed XOR differences are \(0,3,6,5,7,4,1,2\). Every column difference therefore conflicts. For zero arrays every entry conflicts. The order-three cyclic row and column permutations produce twelve distinct squares, all conflicting with `01.`, `102`, `.20`. There are exactly twelve since the first row has six choices, the second has two derangements relative to it, and the third is forced. The empty lists allow all \(6^2=36\) pairs.

My subset permanent calculation gave scaled weights 88,272 and 1,489,969 for the six- and eight-sided boards in `programs/identities.py`, checking every forbidden-cell insertion. I checked all ordered distinct row and column pairs on cyclic boards of orders 2–9 for the three patterns in that program. I also checked every permutation and unordered transposition on cyclic boards of orders 2–8 for reversal of the singleton counts and the degree jump bound.

For the order-six control I obtained row degrees \((4,2,2,4,2,2)\) and column degrees \((3,2,3,3,2,3)\). With the rational centres and the program’s scaling, the same-side values were 96,768 and 65,664, and both corrected values were 81,216. Expanding the two corrections gives the claimed difference \(4n\delta^2(48-44)\) before scaling.

## What failed

**PROVED — editorial correction, line 279.** The phrase “compares all positions of each proposed column pair” overstates the work done by `programs/eight.cpp`, lines 40–42. The loop stops at the first equality. With two identical cyclic tables and identity permutations, the pair of columns \(0,0\) stops at row zero. A precise replacement is “For each proposed column pair the program scans rows until a conflict is found or all rows have been checked.” One conflict suffices to exclude an edge.

**COMPUTED — negative controls.** In a working-folder copy, `run_checks.sh` verified the manifest, reproduced the three outputs and rejected all five controls. The three-trial cap first failed for bases 0 and 1 with labelling `01357246`. The opposite-pair certificate gives about \(0.1229707004>0.122\), and the reduced Hall margin gives \(1.0100992431640625>1\). The order-six example above detects the wrong orientation. For the wrong overlap coefficient, take the two opposite cells of the cyclic order-two rectangle. They give \(d=2,h=2,l=0\), with union a single matching. The exact scaled correction is zero, whereas replacing \(2d-3\) by \(2d-2\) gives \(-4\).

**COMPUTED — execution limitation.** The system denied the requested `nice` priority adjustment. The independent order-eight executable continued at its inherited priority and completed. The original release directory was read-only throughout.

## What I did not check

I did not repeat the source authors’ full verification through order seven, enumerate general order-eight pairs, or settle the remaining orders. I checked the statement and relevant estimates in the linked public issue and the concentration results in Tropp against their uses here. I did not audit a formalization of the issue, reprove Tropp’s theorem, or verify the search history in §9. I did not run Lean or measure peak resident memory independently.
