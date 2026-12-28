# Referee report on *Centered maximal variation on paths through eighteen vertices and on contact profiles*, before the repairs to §5

> *Editorial note (2026-12-29, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-317](../papers/edge-dependent-path-variation/paper.md), version 1, in a separate session of the same kind of system as the author. The first reviewer independently verified the cut bound in both orientations through 18 vertices and found a false endpoint estimate in §5. The revision excludes the affected endpoints from (2a) and doubles the subtraction in (3) on each side. A second OpenAI Codex session checked both repairs and the corrected loss of 1972/195 in the 16-vertex example. It did not repeat the exhaustive cut search. The overlap review required the new title, the corollary and relabelling, the comparison with three public manuscripts and the revised scope statement. The publication edits were not reviewed again. The original report below gives 656/65 and uses half the required subtraction. The revised paper gives 1972/195 and the full subtraction. The reviewer’s own verification programs are not included. The heading is standardized above the verdict. The original verdict and line numbers refer to the draft reviewed. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `e88fe599181d3c07f2d405fde3f2e1f4437bec8d7a0179a859510da8c0a03bda`.

GAP

**PROVED — Theorem 2 is repairable.** Equation (2a) in `paper.md`, lines 105–111, is **WRONG** at one endpoint. A 16-vertex contact profile gives \(8<65/8\). The proof of (3) needs (2a) only away from that endpoint in the affected case. Restricting the quantifier and explaining the strict rise at the endpoint repairs the proof.

**COMPUTED — Theorem 1 is CORRECT.** I independently verified the weighted cut bound for every \(3\le n\le18\), including all 7,498,696 oriented cases at \(n=18\). I also reproduced the release checks. The equality characterization is **PROVED** from the weighted bound.

**OPEN — Unrestricted lengths.** The report establishes the stated special classes for all \(n\ge3\) after the repair. Its finite computation stops at 18.

## 1. The false endpoint estimate and its repair

### WRONG — PROVED by counterexample, lines 105–111

The assertion is “for every \(z\in[a,b]\)” in (2a). The problematic sentence is “At \(z=b\) the contact inequality \(2u(b)\ge u(b-1)+B\) suffices.”

Take \(n=16\) and
\[
u=(0,52,0,0,0,0,0,0,0,0,0,0,6,8,10,0).
\]
The centered maximal output is
\[
g=\left(
26,52,\frac{52}{3},\frac{52}{5},\frac{52}{7},\frac{52}{9},
\frac{76}{15},\frac{66}{13},
\frac{76}{15},\frac{76}{15},\frac{76}{15},\frac{76}{15},
6,8,10,6
\right).
\]

**COMPUTED.** I evaluated every distinct integer radius at each of the 16 centers using exact rational arithmetic. The complete list of maximizing intervals, in vertex order, is

| Center | Maximizing interval(s) |
|---:|:---|
| 1 | \([1,2]\) |
| 2 | \([2,2]\) |
| 3–6 | \([2,2i-2]\) at center \(i\) |
| 7 | \([1,15]\) |
| 8 | \([2,14]\) |
| 9–12 | \([2,16]\) |
| 13 | \([13,13]\) |
| 14 | \([14,14]\), \([13,15]\) |
| 15 | \([15,15]\) |
| 16 | \([14,16]\), \([13,16]\) |

**PROVED.** These values can also be obtained by grouping balls according to the positive entries they contain. At centers \(2\) through \(6\), the shortest ball containing 2 has length \(2i-3\). Reaching 13, 14 or 15 as well gives a prefix with average at most \(76/15\). At center 1 the best prefix ends at 2. At center 7 the best ball containing 2 alone among the positive entries has average \(52/11\), and the best longer prefix gives \(76/15\). At center 8 the ball of radius 6 gives \(66/13>76/15\), while smaller radii miss 2 and larger ones give the global mean. At centers 9 through 12 the shortest ball containing 2 is \([2,16]\). A ball there missing 2 and reaching 13, 14 or 15 as its last positive entry has average at most \(6/3,14/5,24/7\), respectively. At 13, 14 and 15 the singletons attain the displayed values, as seen by considering radii 1 and 2 and then bounding the remaining averages by \(24/4\) when they miss 2 and \(76/15\) when they include it. At 16 the best suffix average is 6.

All positive vertices are contacts. The successive block maxima are at 2 and 15, with \(A=52\), \(B=10\). The unique interior peak in the gap is at 8, with unique active ball \([2,14]\). Consequently
\[
a_0=a=2,\quad b_0=13,\quad b=14,\quad h=15,\quad d=12.
\]
At \(z=b\), (2a) requires
\[
8=g(14)\ \ge\ \frac{13\cdot10}{16}=\frac{65}{8}.
\]
Even the contact inequality cited in the proof holds with equality, since \(2\cdot8=6+10\).

This example refutes the auxiliary estimate. The output variation between 2 and 15 is
\[
62-2\frac{76}{15}+2\left(\frac{66}{13}-\frac{76}{15}\right),
\]
so the actual loss is \(656/65>62/16\), consistent with the theorem.

### CORRECT after repair — PROVED, lines 103–111 and 127–140

Replace the right-hand quantifier in (2a) by
\[
z\in[a,b]\quad\text{if }b=h,\qquad
z\in[a,b-1]\quad\text{if }b<h,
\]
at integer vertices. Make the reflected change on the left. Replace the sentence about contact at \(b\) by the following argument.

If \(b<h\), line 103 gives \(b=h-1>b_0\). Hence \(b-1,b\) belong to the same positive block, and the nearest maximum is still ahead. Concavity and contact imply
\[
g(b-1)=u(b-1)<u(b)=g(b).
\]
Every chosen gap peak is strictly left of \(b_0\). If the right group is empty, the interval on which \(v\) minimizes \(g\) ends at \(b\) and contains \(b-1\), so \(v<b\). If the right group is nonempty, the final valley \(t\) after the last right peak satisfies \(t<b\) by the same strict rise. These are the only two arguments at which the right-hand estimate is used. Reflection gives the corresponding exclusions on the left.

For \(b=h\), the ball at \(z\) of radius \(b-z\) contains \(B\) and has size at most \(2(b-z)+1\). For \(b<h\), the selected ball ending at \(b\) has length at least \(d+1\) and average at least \(B/2\). Thus \(g(z)\ge(d+1)B/(2n)\), which suffices when \(z<b\). This proves the corrected estimate everywhere it is needed.

## 2. Source, reduction and peak geometry

### CORRECT — PROVED, lines 9–17 and 34

The source uses closed graph balls with radius at least zero, averages of absolute values, one contribution per undirected edge at \(p=1\), and the best constant over all real inputs. On a path, distance is \(|i-j|\), and once the radius reaches the eccentricity the ball is the whole path. The definitions and the range \(n\ge3\) agree with Conjecture 5 on page 4. The source describes numerical evidence through ten. [González-Riquelme, Kovač and Madrid, §1](https://arxiv.org/html/2603.12462v1)

The reverse triangle inequality gives \(V(|f|)\le V(f)\). Subtracting \(\min u\) preserves nonnegativity and shifts every average and hence the maximum by the same amount. For \(u=\mathbf1_{\{1\}}\), the smallest ball at \(i\) containing 1 has size \(\min(2i-1,n)\). Its reciprocal decreases from 1 to \(1/n\), proving sharpness in all the stated classes.

### CORRECT — PROVED, lines 38–48

For a detached peak of height \(H\), suppose \(L\ge x\). At centers \(j\) from \(p\) to \(\min(y,R)\), keeping right end \(R\) gives left end \(\max(1,2j-R)\). At \(p\) this reproduces the original ball even when its right end was clipped, since \(L\ge x\) and a prefix is separately excluded whenever \(x\) exists. All deleted entries are at most \(H\) on \([x,y]\). Thus the new averages are at least \(H\). Reaching \(y\) contradicts the valley height. Reaching \(R<y\) forces \(u(R)=g(R)=H\) with no intervening drop, giving contact. Reflection gives \(R>y\). An active prefix at \(p\) is available at any earlier center by holding its right end fixed, and the suffix argument is symmetric.

At the first peak the same deletion works from any left end because no previous value exceeds \(H\). If there is no subsequent valley, a maximum of \(u\) gives a contact on the global peak. At an initial endpoint peak all entries of an active prefix ending before the valley are at most \(H\), so their average \(H\) forces contact at 1. Reflection handles the last peak. This also justifies using singleton measures at contacts on flat tops.

## 3. Finite theorem and equality

### CORRECT — PROVED, lines 52–67 and `programs/cuts.cpp` lines 37–188

Assign the signs of nonzero output differences to their edges and continue the signs across flat runs with changes at the chosen representatives. Then \(c_i=s_{i-1}-s_i\) gives the variation by summation by parts. The positive terms use actual maximizing averages. At negative terms, replacing \(g\) by any convex average of the centered averages gives an upper bound. The resulting signed measure has mass zero, so
\[
V(g)\le\sum_{k=1}^{n-1}\eta([1,k])(u(k)-u(k+1)).
\]
The absolute cut tests therefore imply (1) simultaneously for all real data with those peak choices.

The following implementation details cover the quantifiers in this reduction.

- **CORRECT**, lines 118–136 and 176–186 of `cuts.cpp`. Every nonconstant sign pattern is determined by the initial sign and its change positions. Reflection reverses the extrema and swaps starting types precisely for an even number of extrema. The mask reversal implements \(x\mapsto n-1-x\) in zero-based coordinates. A valley strictly inside the peak radius on each side implies that both nearest valleys are strictly inside it. The strict path-end tests implement (2). First and last peaks require only the singleton.
- **CORRECT**, lines 39–47, 78–115 and 137–163. The length of the intersection of a zero-based ball \([l,h]\) with the first \(k\) vertices is \(\min(h-l+1,\max(0,k-l))\). The search places all pure rows before mixed rows. If remaining positive valley contributions at a cut range individually from \(l_j\) to \(h_j\), a feasible current balance must be in \([{-C_k}+\sum l_j,C_k+\sum h_j]\). Equal mixtures respect these limits. The pruning therefore preserves every feasible pure choice, and every split choice in the designated search. Failure of all searches terminates the program.
- **CORRECT**, lines 51–75 and 170–175. The second calculation reconstructs masses from distances, checks the number of split valleys, and checks the suffix beginning at zero-based index \(k\) against cut \(k\). Total mass zero makes this equivalent to the prefix test. The scale is \(2\,\mathrm{lcm}(1,\ldots,18)=24,504,480\) at its largest. Coefficient weight is at most \(2(n-1)\), and \(35D=857,656,800<2^{31}\). The row products are bounded by the scaled weight because the population count is at most the denominator. The masks, indices and counters also fit their declared types.

### CORRECT — COMPUTED, lines 69–79 and `output/cuts.txt`

I wrote a separate C++ checker using all \(2^{n-1}\) edge-sign words, with no reflection reduction. I formed coefficients by differencing the signs with zero boundary values. For an eligible interior peak \(p\) with flanking valleys \(x,y\) in one-based coordinates, I used radius zero and every integer
\[
\max(p-x,y-p)<r<\min(p-1,n-p).
\]
I built the prefix rows by counting vertices satisfying the distance inequality, used signed 64-bit arithmetic, and searched pure choices before allowing one equal split. For the final length I visited outer valleys first to finish within the run limit.

| \(n\) | Independent oriented cases | Independent mixed | Release cases up to reflection | Release mixed |
|---:|---:|---:|---:|---:|
| 3 | 4 | 0 | 3 | 0 |
| 4 | 8 | 0 | 4 | 0 |
| 5 | 16 | 0 | 10 | 0 |
| 6 | 32 | 0 | 16 | 0 |
| 7 | 68 | 0 | 39 | 0 |
| 8 | 144 | 0 | 72 | 0 |
| 9 | 344 | 0 | 188 | 0 |
| 10 | 824 | 0 | 412 | 0 |
| 11 | 2,248 | 0 | 1,188 | 0 |
| 12 | 6,112 | 0 | 3,056 | 0 |
| 13 | 18,544 | 4 | 9,596 | 2 |
| 14 | 56,128 | 8 | 28,064 | 4 |
| 15 | 185,144 | 20 | 94,560 | 10 |
| 16 | 607,592 | 58 | 303,796 | 29 |
| 17 | 2,137,464 | 108 | 1,083,042 | 54 |
| 18 | 7,498,696 | 164 | 3,749,348 | 82 |

All cases passed. I also ran `run_checks.sh` on a private copy in the working folder. All seven manifest entries passed, the tightened control failed at three as expected, and both regenerated outputs matched byte for byte.

### CORRECT — PROVED given the computation, lines 19–26 and 81

Only the first and last edge have \(C_k=1-1/n\). Thus uniform equality forces \(u=(a,h,\ldots,h,b)\), including \(n=3\) where there is only one interior vertex.

If \(a,b>h\), write \(x=a-h,\ y=b-h,\ t=(x+y)/n\). The output is valley-shaped by the argument in §4 below. Its minimum is at least \(h+t\), and the endpoint heights are \(h+\max(x,t)\) and \(h+\max(y,t)\). The loss is at least \(\min(x,t)+\min(y,t)>t\), since either one term equals \(t\) and the other is positive, or their sum is \(nt\).

If \(a,b\le h\), the interior stays at \(h\) and endpoint pair averages give \(V(g)\le V(u)/2\). Otherwise reflect to obtain \(a\ge h\ge b\). Monotonicity gives \(g(1)=a\) and \(g(n)=(a+(n-2)h+b)/n\), since extending a suffix to the left can only raise its average. The loss is
\[
\frac{a-b+(n-2)(h-b)}{n}.
\]
For nonconstant input this equals \(V(u)/n\) exactly when \(h=b<a\). The endpoint example proves sufficiency. Equality in the absolute-value reduction requires \(f(i)f(i+1)\ge0\) on every edge.

## 4. Analytic classes

### CORRECT — PROVED, lines 85–87

Let \(S=\sum_i(H_i-h_i)\) over peaks followed by descents. Disjoint edge intervals to the input minimizers give downward variation at least \(S\) for \(u\). The output downward variation is \(S-\sum e_i\). For the remaining list starting at \(l\), its intervals cover \([p_l,n]\), including a possible final rise to the endpoint peak. Choose \(j\) with least remaining \(h_j\). The indicated ball starts at \(p_l\), contains \(p_l,\ldots,p_j\) among the indexed contacts, and has all entries at least \(h_j\). Its average exceeds \(h_j\) by at least \(\sum_{i=l}^j(H_i-h_i)/n\). The successive groups partition the list, giving \(\sum e_i\ge S/n\). Hence downward variation contracts by the required factor. Reflection proves the increasing part, including the empty-list case.

### CORRECT — PROVED, lines 89–91

Reflect to the weak pattern up, down, up. On the first arm, reducing a positive radius by one while shifting right deletes only leftmost terms bounded by the current value of \(u\), hence by \(g\). The singleton comparison gives the same monotonicity.

After the first arm, a strict output rise at \(i\) attained by a singleton forces an input rise there, so all later inputs are at least \(g(i)\). For a positive active radius, shrinking left leaves a ball of average strictly below \(g(i)\), so a deleted rightmost entry exceeds \(g(i)\). The input from \(i\) onward first falls weakly and then rises weakly, starting at most at \(g(i)\). Thus the farthest deleted entry and every subsequent entry exceed \(g(i)\). Expanding right with fixed nominal left end gives \(g(j)\ge g(i)\) for all later \(j\), including when clipping leaves the ball unchanged. The last strict rise before a later fall would contradict this inequality. This gives at most two output turns and therefore at most two peaks. For a valley input the first arm may be empty. The peak lemma and contact argument apply.

### CORRECT — PROVED, line 93

Three peaks require at least three interior turns, with equality only for the pattern peak–valley–peak–valley–peak starting and ending high. In the detached case (2) gives \(a<x<p<y<b\). Extending left raises prefix probabilities. Extending right adds at most \(2(y-p)<b-a+1\) entries, so \(X_k\ge P_k\) and \(P_k/2\le Y_k\le P_k\). Therefore
\[
0\le (X_k-P_k)+(2Y_k-P_k)=X_k+2Y_k-2P_k\le X_k\le1.
\]
The residual lies in \([-k/n,1-k/n]\), whose absolute values are at most \(1-1/n\) for every proper cut.

## 5. Positive vertices in contact

### CORRECT — PROVED, lines 97–103

After normalization, radius one implies nonincreasing first differences within a positive block. Thus the arms up to the nearest maximum are strictly increasing when read toward that maximum, apart from a possible flat top. Contact transfers their variation to the output. An interior peak between the nearest maxima can occur only on the zero gap. If its active ball misses the left positive end, moving right with fixed right end deletes zeros until leaving the gap or reaching a singleton. The first lower neighbor contradicts preservation of the average, and a zero singleton cannot attain the positive height. Reflection forces the other end. Without an interior peak the output decreases then increases, with minimum at least \((A+B)/n\), giving loss at least \(2(A+B)/n\).

For the common reach of the selected balls, take \(a\) to be the larger of the left maximum position and the largest left end, and \(b\) the smaller of the right maximum position and the smallest right end. If \(b<h\), a ball ending there cannot be a prefix, since it would be available before the plateau. Shrinking left removes exactly two entries, and expanding right adds at most two. Maximality gives
\[
u(b-1)+u(b)\ge2F\ge u(b+1)+u(b+2)
\]
with zero padding. Strict increase to the nearest maximum excludes \(b\le h-2\). Thus \(b=h-1\) and \(2F\ge B\). Ending at \(b_0<h\) would force \(u(b_0)\ge B\) because \(u(b_0-1)=0\). Hence \(b>b_0\), the strict inequality needed in the repair.

### WRONG — PROVED, lines 105–111

The full endpoint quantifier in (2a) fails for the example in §1 of this review. The restricted estimate proved there suffices.

### CORRECT — PROVED, lines 113–119

For a ball reaching left to \(a\) whose right end is uncut, its clipped length is at least \(2w_z\). Expanding by the center displacement retains its mass and adds at most twice the displacement in length. Rightward movement gives the first comparison, and leftward movement from \(j\) gives the second. For a right-clipped ball \([L,n]\), one may keep the interval unchanged down to \((L+n)/2\) and at all larger centers. Below that midpoint the uncut argument applies because \(z\mapsto(z-i)/w_z\) is increasing for \(z\ge i\). This also covers the whole path.

If \(U(i)\ge U(j)\), the first comparison bounds their difference by \((j-i)U(i)/w_j\). In the opposite order the second bounds it by \((j-i)U(i)/w_j\) as well. Bounding both values by \(w_t U(t)/w_i\) and summing consecutive half-steps yields
\[
V_{[s,t]}(U)\le (w_t/w_s-1)U(t).
\]
The common reach ensures equality \(U=g\) at each chosen peak.

### GAP as written, CORRECT after the repair — PROVED, lines 121–147

For an empty right group there is no outward drop on that side. The corrected (2a) at \(v\) gives (3). Otherwise every descending run from a chosen peak to its next valley contributes at least its output drop to the downward variation of \(U\), with an additional \(g(t)-U(t)\) on the last run. Since twice the downward variation equals variation plus initial value minus final value,
\[
2D_R\le U(s)-(2-w_t/w_s)g(t).
\]
Here \(w_t/w_s<2\) because \(s\ge c\) and \(w_b<2w_c\).

If \(v\le c\), the comparison at \(v,c\) bounds \(U(c)\) by \((b-v+1/2)m/w_c\). The subtracted term is at least \(B/(2n)\) by \(2w_c-w_t=b-t+1/2\), \(2w_c=d+1\), and the repaired (2a) at \(t\).

If \(v\ge c\), let \(p\) be the first right peak. Then \(w_tg(t)\ge w_pU(p)\ge w_vm\). The identity on lines 136–138 splits the subtraction into at least \((v-c)m/w_c\) and \(B/(2n)\). Since \(U(v)\le m\), this gives (3) again. The repair guarantees \(t<b\) whenever the right endpoint estimate is unavailable. The reflected proof works with midpoint ties assigned to the original right group, since the reflected peaks being estimated all lie on or beyond the reflected midpoint.

Adding the two estimates cancels \(2m\) and gives loss at least \((A+B)/n\) between successive block maxima. On an initial zero segment and rise to height \(H\), monotonicity gives loss \(g(1)\ge H/n\). If the block starts at 1, contact there and the prefix averages force the initial rise to be flat. Reflection handles the terminal segment. Summing the restricted input variations proves the third clause of Theorem 2. Constant data have zero variation, and for two-valued data every vertex above the minimum attains the global maximum and is a contact.

## 6. Direct tests and controls

### CORRECT — COMPUTED, line 151 and `programs/direct.py` lines 20–79

I independently formed each output from clipped interval sums using exact integer scaling by \(n!\), compressed equal runs before counting turns, and measured loss between successive maxima of positive blocks. For all nonconstant words of minimum zero on \(\{0,\ldots,q-1\}\), I tested (1), uniform equality, the two-turn implication and, under the contact hypothesis, the loss between maxima.

| \(n\) | \(q\) | Inputs | Contact inputs | Gaps | Gaps with a higher block maximum |
|---:|---:|---:|---:|---:|---:|
| 12 | 2 | 4,094 | 4,094 | 9,217 | 0 |
| 9 | 3 | 19,170 | 4,758 | 8,961 | 1,669 |
| 7 | 4 | 14,196 | 1,780 | 2,449 | 482 |
| 14 | 2 | 16,382 | 16,382 | 45,057 | 0 |
| 10 | 3 | 58,024 | 12,001 | 26,089 | 4,989 |
| 8 | 4 | 58,974 | 4,872 | 8,119 | 1,645 |

All six rows passed. The first three reproduce the release. The released gap test uses the positive ends and adds the block heights to the required loss. This is equivalent to using the maxima since the intervening positive arms are monotone and in contact. These tests do not check (2a).

### CORRECT — PROVED and COMPUTED, line 151

At \(n=3\) the endpoint spike gives output \((1,1/3,1/3)\), so decreasing the first cut bound by even one scaled unit fails.

For the 13-vertex example let \(X,Y\) be the pure prefix probabilities at 5 and 13. The residual is \(1+2\mathbf1_{k\ge7}-2X_k-Y_k\). If the radius at 5 is at least 4, then \(X_7\le7/9\), \(Y_7\le7/13\), and
\[
2X_7+Y_7\le 14/9+7/13<17/8,
\]
violating cut 7. Otherwise cut 1 forces the whole path at 13, since \(X_1=0\) and \(Y_1\ge1/13\). Then \(X_6\ge5/7\), giving \(2X_6+Y_6\ge10/7+6/13>13/7\), violating cut 6. This excludes all \(9\cdot13=117\) pairs.

I also enumerated all 117 pairs with rational arithmetic. For the equal split over 2 and 4 at 5 and radius 9 at 13, the twelve residuals were
\[
\left(
\tfrac89,\tfrac79,\tfrac7{15},\tfrac1{18},-\tfrac{16}{45},
-\tfrac{23}{30},\tfrac{37}{45},\tfrac{11}{18},\tfrac25,
\tfrac3{10},\tfrac15,\tfrac1{10}
\right).
\]
Each satisfies its cut bound. This establishes the need for mixing for that certificate tuple.

### CORRECT — PROVED as a comparison of statements, lines 113 and 153

The cited infinite-line argument treats discrete local variation and inserts a midpoint. The finite proof above explicitly accounts for clipping. The cited uncentered operator allows the center to vary. I also read the eleven-vertex statement and signed certificate lemma in the available local manuscript. [Bilz and Weigt, §4.2](https://arxiv.org/pdf/2107.12404#page=14) · [Uncentered operator definition](https://arxiv.org/html/2612.08898v2)

## What failed

- **WRONG — PROVED.** The contact inequality at line 111 does not imply (2a) at \(b=h-1\). The reflected endpoint has the same issue. The repair in §1 removes exactly the unnecessary endpoint cases.
- **COMPUTED.** My first independent checker used the wrong sign for a valley contribution and failed on the first three-vertex case. I corrected the sign before the reported enumerations. I stopped the initial unsorted run after 17 and completed 18 separately with outer valleys first.
- **COMPUTED.** The environment rejected the requested priority adjustment by `nice`. The commands continued at the available priority. The release checks passed in the working-folder copy.

## What I did not check

- **OPEN.** I did not establish the unrestricted inequality for \(n>18\), or verify a general equality classification beyond the finite theorem.
- **OPEN.** I did not replay the eleven-vertex archive or authenticate its local text against the linked GitHub revision. The web tool could not open that file. I did not audit the search history described at line 155.
- **OPEN.** I did not formally verify the compiler, runtime or proofs, independently measure peak memory, or test the runner on other operating systems.
