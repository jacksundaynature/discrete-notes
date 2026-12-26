# Referee report on AMR-2026-157, frozen v1

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a first draft of [AMR-2026-157](../papers/zarankiewicz-below-design-threshold/paper.md); the line numbers refer to it. The changes made afterwards are the subject of [ANS-976](ANS-976-codex-confirm-zarankiewicz-157.md). The programs of the reviewer are not included. In this copy every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `939880dc9fa68d61e25587af4747b1c14ee8a90d3774da83c0a3374e95ec1e20`.

**Verdict: CORRECT for Theorems 1–5.** Theorem 1 refutes Sadhu’s Conjecture 9.1 as printed. Every member with \(m\ge10\) also refutes the proposed repair using the better of the two orientations of Roman’s bound. Theorems 2–5 give partial answers to Questions 9.2–9.4.

**Section 6 needs an update.** The lower bound in Theorem 5 follows from a single Davies–Gill–Horsley inequality together with the ordinary counting constraint. I give the derivation below. The finite comparisons in the paper reproduced exactly. Two phrases need tighter scope, “any even deficiency” in the abstract and “for most” in Section 6.

Line numbers refer to `paper.md` in `frozen-v1`. All seven entries in `SHA256SUMS` matched. The frozen check script reproduced `output/run_checks.out` byte for byte. I also used independent programs for the small cases and bound comparisons.

## 1. Source text and scope of the answers

I checked the version header and extracted the text directly from the PDF of [Ankan Sadhu, arXiv:2608.07607v2](https://arxiv.org/pdf/2608.07607v2), dated 19 November 2026. The quotations below preserve the wording, with mathematical typography restored and line-break hyphenation removed.

**Definition, §1.1, p. 1**

> The general Zarankiewicz problem asks for the maximum number of ones in an \(m\times n\) zero-one matrix with no \(s\times t\) all-ones submatrix [25]. We write \(z(m,n;s,t)\) for this maximum, and abbreviate \(z(m,n;s,s)\) to \(z_s(m,n)\).

**Conjecture 9.1, §9, p. 13**

> For odd \(s\) in the situation of Theorem B, the bound is tight: \(z(m,T-c;s,t)=\mathrm{Rom}(m,T-c)-1\) for every \(c\equiv\frac{s+1}{2}\pmod s\) in the stated range, whenever an \(s\)-\((m,s+1,\lambda)\) design exists.

**Question 9.2, p. 13**

> What happens when \(d\mid\lambda\), so that \(\mu=0\) and, for even \(s\), neither alternative of Theorem B is available? The smallest instance is \(s=4\), \(t=3\), where \(d=2\) and \(\lambda=2\): every local slack is then even, every residue is \(0\), and the method is silent at every \(c\). Is Roman’s bound in fact attained there, or is there a further obstruction? By Theorem A the bound is still the counting bound, so this is a clean test case.

**Question 9.3, p. 13**

> How far below Roman’s bound does \(z\) fall for large \(c\)? Theorem B establishes a deficit of at least one by ruling out attainment of Roman’s bound. A larger deficit would require analysing profiles below that value. For \(c\) close to \(sT/(s+2)\) we expect the true deficit to grow. Tan’s values for \(m=8\), \(s=t=3\) are consistent with this: there \(z=\mathrm{Rom}-2\) at \(n=22\), \(16\) and \(13\).

**Question 9.4, p. 13**

> Can the congruence be iterated? A second application, at pairs rather than points, would constrain the distribution of the local slacks further. This is the natural route into the cases left open when \(\mu=0\): for \(s=3\) and \(3\nmid m\) these are \(c\equiv0\) and \(c\equiv1\pmod3\), where Theorem B is silent and, by §7, sometimes rightly so.

**CORRECT — lines 13–18, 43, 59, 69.** In the source, \(m\) counts rows, \(s\) counts forbidden rows, and the \(n\) columns are sets on those \(m\) points. Sadhu defines \(\mathrm{Rom}\) on p. 2 by minimizing the floored expression (3) over \(k\ge s-1\) in that orientation. There is no additional minimization over transposes in Conjecture 9.1. Transposition is valid for the extremal number with **both** parameter pairs exchanged. It gives a second upper bound, and line 39 correctly treats its use as a proposed modification.

The exact scope is as follows.

| Source | Verdict and scope |
|---|---|
| Conjecture 9.1 | **CORRECT, PROVED refutation**, lines 18–39. The predicted equality fails for \(s=3,t=2,c=8\) throughout the stated family. Theorem B’s upper bound and Theorem C’s equality at \(c=2\) survive. |
| Question 9.2 | **CORRECT, PROVED partial answer**, lines 43–55. There is a further obstruction for \(s=4,t=3\), including infinitely many \(m\) and every positive even \(c\) in the indicated interval for the specified residue class. A second obstruction gives exact values under a design hypothesis. This leaves other parameters open. |
| Question 9.3 | **CORRECT, PROVED partial answer**, lines 69–77. A quadratic lower bound holds for the indicated \(s=3\) parameters near the endpoint, with matching order along an infinite sequence for each \(\lambda=1,2\). This does not determine the general deficit for large \(c\). |
| Question 9.4 | **CORRECT, PROVED partial answer**, lines 59–65. Pair congruences give exclusions at \(c=3\) in the zero-residue setting. The paper gives no general iteration theorem or treatment of the class \(c\equiv1\pmod3\). |

**GAP in wording — line 9.** Replace “for any even deficiency” by “for every positive even \(c\le2T/3\) when \(m\ge7\) is admissible and \(m\equiv1\pmod3\).” Theorem 2 has the correct scope. Including \(c=0\) would give a false statement. For example, on ten points two copies of the blocks of a \(4\)-\((11,5,1)\) design derived or restricted arbitrarily would not by themselves justify such an extension. A direct example at \(c=0\) is \(m=7\), where a \(4\)-\((7,5,2)\) design is precluded by the same pair divisibility. The essential editorial point is to keep the stated interval explicit.

## 2. Theorem 1 and the orientation issue

### Hypotheses and predicted value

**CORRECT — lines 13–24, PROVED.** Write \(T=\binom m3/4\), \(n=T-8\). Hanani’s theorem supplies a Steiner quadruple system for every indicated \(m\). For the powers of two the construction in line 24 is self-contained, since three distinct vectors \(x,y,z\) have a unique fourth distinct vector \(x+y+z\).

Here \(m\ge8\), \(T\ge14\), \(8\le3T/5\), \(d=3\), \(\lambda=1\), and \(\mu=\binom{m-1}{2}\bmod3=0\). The residue is \(r=2\), with \(\sigma(2)=2\). Thus \(1\le2<3\) and \(m\mu=0\ne6\), precisely hypothesis (7). Sadhu’s Theorem A gives \(R=4n+5\), so the conjecture asks for \(4n+4\).

### Counting and exclusion of all profiles

**CORRECT — lines 26–30, PROVED.** Deleting ones preserves feasibility. At \(4n+4\) ones, subtracting the affine function \(4+6(k-4)\) from \(\binom k3\) gives the listed nonnegative values and total budget \(8\), including the uncovered triples. The successive differences of \(g\) are \(\binom k2-6\), which also verifies the tail. Writing \(a,b,u,v\) for the counts of sizes \(5,6,3,2\), respectively, gives
\[
a+2b-u-2v=4,\qquad 4b+3u+8v+U=8.
\]

Let \(P_o\) count pairs in an odd number of 5-columns. At a pair, the sum of its covered and uncovered triple counts is even. Only 3- and 5-columns contribute odd counts, so \(P_o\le3u+3U\). Two 5-columns can share at most one pair. Consequently, if \(j_p\) counts 5-columns through \(p\),
\[
P_o\ge\sum_p\left(j_p-2\binom{j_p}2\right)
\ge10a-2\binom a2=a(11-a).
\]
This handles multiplicities \(j_p\ge3\) as well.

| Lines | Case | Independent check | Verdict |
|---|---|---|---|
| 32 | \(b=0\) | \((u,v)=(0,0),(1,0),(2,0),(0,1)\). Thus \(a=4,5,6,6\). Lower bound at least 28, upper bound at most 24. | **CORRECT** |
| 33 | \(b=1\) | \(v=0,\ u=0,1\), so \(a=2,3\). Lower bound at least 18, upper bound at most 12. | **CORRECT** |
| 34 | \(b=2\) | All triples are covered, with two 6-columns and all other columns of size 4. A row in a 6-column requires \(3x+10y=\binom{m-1}2\), with \(y=1,2\). The right side is divisible by 3, forcing \(3\mid y\). | **CORRECT** |
| 35 | \(b\ge3\) | \(4b>8\). | **CORRECT** |

This proves \(z\le4n+3\) without any search over matrices.

**CORRECT — line 37, PROVED.** For \(m=12\), each pure triple lies in its own 6-set. A mixed triple determines an edge on one side, its unique factor, and the unique edge in the matching on the other side through the remaining point. Hence every triple occurs exactly once. There are \(2+5\cdot3^2=47\) columns and \(12+45\cdot4=192\) ones. This controls the necessity of \(3\nmid m\) for the inequality. The order 12 lacks the design hypothesis of the conjecture.

### Transposition and the smallest example

**CORRECT — line 39, PROVED.** In the transposed problem \(s'=2,t'=3\). Before flooring, the Roman expression is
\[
\frac{n(n-1)}k+\frac{m(k+1)}2
\ge \sqrt{2mn(n-1)}+\frac m2.
\]
The additive term justifies the lower estimate even after flooring. For \(m\ge10,\ n\ge22\),
\[
2mn(n-1)-(4n+4)^2
\ge4(n^2-13n-4)>0.
\]
Thus even \(\min(R,R^{\rm tr})-1\ge4n+3\) requires care about flooring. In fact the displayed estimate gives \(R^{\rm tr}\ge4n+9\), so the minimum is \(R=4n+5\). The modified prediction is still \(4n+4\), contradicting Theorem 1.

At \(m=8,n=6\), \(k=3\) gives \(30/3+16=26\), and the real minimum is \(4+2\sqrt{120}>25\), with integer minimum after flooring 26. For a direct check excluding 26, view the eight rows as subsets of six positions. Their pair budget is \(2\binom62=30\). At weight 26, strict discrete convexity forces six 3-sets and two 4-sets, saturating every pair. At each position, its pair-incidence total is \(10\), so the number of incident 4-sets is even. The two 4-sets therefore coincide. Every remaining 3-set meets this common 4-set in at most one point and must contain both outside points, violating their pair capacity. The witness in line 39 gives 25. Hence \(z(8,6;3,2)=25\).

This last exact value is consistent with subtracting one from the transposed minimum. It refutes the original conjecture, whose right side is 28.

## 3. Theorems 2–4

| Lines | Verdict | Verification |
|---|---|---|
| 43–49, Theorem 2 | **CORRECT, PROVED** | At \(5n+c/2\) ones, the supporting line \(\binom k4\ge5+10(k-5)\) consumes all \(2\binom m4\) incidences. Equality forces sizes 5 and 6 and exact double coverage. Every pair would require \(3x+6y=(m-2)(m-3)\equiv2\pmod3\). The progression \(15j+10\) satisfies the integrality condition. |
| 51–55, Theorem 3 | **CORRECT, PROVED** | At \(5n+1\) there is exactly one 6-column. A point in it requires \(10+4x=2\binom{m-1}3\equiv0\pmod4\), impossible. In a design every point instead contributes in units of 4. Deleting two blocks gives the lower bound. Repeated column supports are allowed. |
| 59–63, Theorem 4(a) | **CORRECT, PROVED** | The zero budget forces two 5-columns and otherwise 4-columns. Every pair lies in an even number of 5-columns, so their pair sets and hence their supports coincide. Multiplicity one rules this out. At \(m=6\), \(T=5,n=2\), and the same proof applies. |
| 61–63, Theorem 4(b) | **CORRECT, PROVED** | The repeated 5-set saturates its internal triples. Each remaining 4-column meets that set in at most two points and covers at most two of the relevant mixed triples. Required multiplicity is \(2\binom52\cdot3=60>46\). |
| 65 | **CORRECT, PROVED** | Roman at \((7,11;3,2)\) with \(k=3\) gives \(\lfloor35/3+88/3\rfloor=41\). Averaging gives \(\lfloor8\cdot41/7\rfloor=46\), which alone misses 45. Using \(k=4\) instead gives \(\lfloor35/6+110/3\rfloor=42\). The needed one-row value is **40** from \(k=3\), since \(35/3+88/3=41\) exactly. See the correction immediately below. |

**Correction to the last row — line 65, WRONG as written.** The direct minimum is 41. Transposed Roman at \((11,7;2,3)\) is \(\min_k\lfloor110/k+7(k+1)/2\rfloor=42\). Thus a single deleted row followed by Roman gives 46. The paper’s `known.py` allows **repeated** deletion. In fact deleting a **column** first gives \(z(8,10;3,2)\le41\) by transposed Roman at \(k=5\), since \(90/5+24=42\) and \(90/4+20=42.5\). The correct short derivation uses the smaller row subproblem below.

For \((7,11;3,2)\), the value at \(k=3\) is exactly \(41\). Deleting a further row gives \(z(6,11;3,2)\le36\) by Roman at \(k=3\), giving \(\lfloor7\cdot36/6\rfloor=42\). A reliable repair is to cite the **depth-six computation** for 45 in place of the single-row assertion. The result of Theorem 4(a) itself is independent of this comparison.

## 4. Theorem 5 and the Davies–Gill–Horsley comparison

### The paper’s proof

**CORRECT — lines 69–75, PROVED.** Let \(P=\binom m2\), \(H=\lambda(m-2)\), \(r=H\bmod3\), and \(\delta=3T/5-c\). Then \(r\in\{1,2\}\), \(0\le\delta<3\), and
\[
M=\frac{P}{10}\left\lfloor\frac H3\right\rfloor
=\frac{2T}{5}-\frac{rP}{30}.
\]
For each pair, every column of size at least 5 containing it consumes at least three units. Summing and dividing by ten proves the asserted capacity bound. For \(k\le4\) the pointwise inequality follows from \(g\ge0\), for \(k=5,6\) it is equality, and for \(k\ge6\) the successive differences of \(g\) are at least 9. With \(4n+x\) ones,
\[
x\le M+\frac{4c-6x}{4},\qquad
R-z\ge\frac{2c-1}{3}-\frac25(M+c)
=\frac{rP}{75}-\frac{4\delta}{15}-\frac13.
\]
This gives the stated constant \(17/15\).

**CORRECT — lines 73, 77, PROVED.** For \(m=4^h+6\), \(4\mid m-2\), so \(T\) is integral for both multiplicities. Also \(m-2\equiv2\pmod3\), and already \(m=10\) has \(T\ge30\). The field \(\mathbb F_{4^h}\) contains \(\mathbb F_4\). The projective linear group acts sharply transitively on ordered triples of distinct points. Given an ordered triple, the unique map taking \((\infty,0,1)\) to it gives a block. Every other subline containing the triple can be normalized to the same map by precomposing with a transformation over \(\mathbb F_4\). Thus the distinct images cover each triple once, including \(h=1\).

There are \(b=\lambda\binom{m-5}3/10\) blocks with copies counted. Since \(n=2T/5+\delta\), the number of empty columns needed is
\[
n-b=\frac{\lambda}{10}\left(\binom m3-\binom{m-5}3\right)+\delta=O(m^2).
\]
The construction has \(5b\) ones and \(R\le5n\). This proves the matching order on that sequence.

### Section 6, line 87 can be settled analytically

**CORRECT as a report of an unchecked comparison. PROVED here that the DGH program implies the stated lower bound.** The pair-capacity estimate \(M\) itself needs care when the residue is 2, since some coefficients in the linear program are negative.

Use [Davies, Gill and Horsley, Theorem 1.2](https://arxiv.org/pdf/2411.18842), with \(v=2,k=5\). Write \(N_i\) for the number of columns of size \(i\), \(i\ge2\), as in their relaxation. Its inequality is
\[
\sum_{i\ge5}\binom i2N_i+
\sum_{i=2}^4\frac{i-2-r}{3-r}\binom i2N_i
\le P\left\lfloor H/3\right\rfloor.
\]
Let \(a_i\) be the coefficient of \(N_i\) divided by 10. Then \(a_i\ge1\) for \(i\ge5\), and for \(i=2,3,4\) its smallest possible values are \(-1/5,-3/10,0\), respectively. In both residues,
\[
i-4\le a_i+\frac{g(i)}5.
\]
Indeed the right side at \(i=2,3,4\) is at least \(7/5,3/10,0\). At \(i=5\) it is 1, and at \(i=6\) it is \(3/2+4/5\). For \(i\ge6\) the increase of \(g/5\) alone exceeds 1 per step.

Summing and using the ordinary triple constraint gives
\[
x\le M+\frac{4c-6x}{5},\qquad
R-z\ge\frac{rP}{66}-\frac{10\delta}{33}-\frac13.
\]
For \(P\ge60\) this implies the claimed result, since
\[
\frac{P}{66}-\frac{41}{33}
-\left(\frac P{75}-\frac{17}{15}\right)
=\frac{P-60}{550}\ge0.
\]
For \(P<60\) the claimed right side is negative and Roman suffices. This proves the comparison for both multiplicities and the entire range of Theorem 5. The construction giving the other direction remains necessary for the order estimate.

## 5. Roman, deletion and DGH checks

### Roman and deletion

**CORRECT — lines 13–16, 39, 81–84, PROVED except for the explicitly finite tests.** The supporting line for \(\binom is\) at \(k,k+1\) gives Roman’s formula. The breakpoints enclosing \(T-c\) are \(T\) and \(2T/(s+2)\). This recovers the paper’s expression for \(R\). Deleting each row in turn counts each one \(m-1\) times, proving the averaging recurrence with the floor taken at each step. The column recurrence is identical with the dimensions exchanged.

At \((6,12;4,3)\), taking \(k=4\) gives
\[
\left\lfloor\frac{2\binom64}{4}+\frac{15}{4}\,12\right\rfloor=52.
\]
Consequently \(z(7,12;4,3)\le\lfloor7\cdot52/6\rfloor=60\). Complements of the edges of \(K_{3,4}\) have size 5, and a complementary triple contains at most two crossing edges. This proves equality. At \((8,6;3,2)\) transposed Roman gives 26, sufficient to contradict 28.

**COMPUTED.** I independently minimized Roman by locating the largest \(j\) with \(n\binom js\le\lambda\binom ms\) and interpolating to \(j+1\), then used a bottom-up deletion recurrence. The two raw orientations and the best result after the prescribed deletions were as follows.

| \((m,n;s,t)\) | Direct | Transposed | With deletions | Depth |
|---|---:|---:|---:|---:|
| \((8,6;3,2)\) | 29 | 26 | 26 | 6 |
| \((10,22;3,2)\) | 93 | 101 | 93 | 6 |
| \((14,83;3,2)\) | 337 | 443 | 337 | 6 |
| \((16,132;3,2)\) | 533 | 751 | 533 | 6 |
| \((7,12;4,3)\) | 61 | 65 | 60 | 12 |
| \((10,80;4,3)\) | 402 | 538 | 402 | 12 |
| \((11,130;4,3)\) | 651 | 931 | 651 | 12 |
| \((8,25;3,3)\) | 102 | 129 | 102 | 12 |
| \((8,11;3,2)\) | 46 | 46 | 45 | 6 |

The actual paper script uses depth 6 for \((10,80)\). My depth-12 result there agrees with the depth-6 result. For Theorem 1 the deletion test covers all 19 eligible \(m\) from 8 through 64, with 18 from 10 through 64. For Theorem 2 it selects \(m=7,10,13,16\) and \(c=2,4,6\) and the largest allowed even \(c\). The candidate \(m=19\) fails admissibility. For Theorem 4(a) it uses \(8,10,14,16,20\). The three individual depth-12 calls in the paper are \((7,12),(11,130),(8,25)\).

### DGH profiles and the meaning of the tests

**CORRECT — lines 81, 84–86, 89, COMPUTED within the ranges below.** I checked the formula against [DGH v2, Theorem 1.2](https://arxiv.org/abs/2411.18842) and Sadhu’s equation (23). With \(K=\binom{k-v}{s-v}\), \(H=\lambda\binom{m-v}{s-v}\), \(\alpha=H\bmod K\), I tested the integer form
\[
\sum_i \binom iv\left(\min\left\{\binom{i-v}{s-v},K\right\}-\alpha\right)N_i
\le \binom mv\lfloor H/K\rfloor(K-\alpha).
\]
All \(1\le v<s,\ s\le k\le m\) were included. The frozen script uses rational arithmetic. My comparison used integer coefficients.

A passing profile with objective above the claimed bound proves feasibility in the specified relaxation. For the rejection counts in lines 85–86 there is an extra logical step worth printing. The supporting line at \(s+1,s+2\) is strict at every other integer size. When \(2c/s\) is integral, an LP solution attaining Roman must have
\[
N_{s+2}=2c/s,\qquad N_{s+1}=n-2c/s.
\]
Thus rejection of this unique real profile forces the LP optimum strictly below the integer Roman value, and flooring saves at least one. Theorem 1 uses a feasible witness below the real optimum and needs no uniqueness claim.

| Paper lines | Actual test | Independent result |
|---|---|---|
| 84 | \(10\le m\le400,\ m\equiv2,4\pmod6\), \(N_4=n-4,N_5=4\) | All 131 profiles feasible at \(4n+4\). |
| 85 | Every allowed positive even \(c\) for the seven \(m\) below | All counts reproduced. |
| 86 | \(N_5=129,N_6=1\) at \((11,130)\) and \(N_4=23,N_5=2\) at \((8,25)\) | Both feasible, objectives 651 and 102. |
| 86 | Even admissible \(10\le m<200,\ c=3,t=2\) | Exactly \(36,42,\ldots,198\) rejected, 28 values. |

| \(m\) in Theorem 2 | Even \(c\) tested | DGH exclusions |
|---:|---:|---:|
| 7 | 4 | 1 |
| 10 | 28 | 5 |
| 13 | 95 | 13 |
| 16 | 242 | 23 |
| 22 | 975 | 61 |
| 25 | 1,686 | 89 |
| 31 | 4,195 | 170 |

At \(m=10\) the rejected values are \(2,50,52,54,56\). For \(c=4\), the LP admits \(78\) columns of size 5 and two of size 6, with objective 402. These comparisons concern the original orientation of the DGH program. The deletion routine uses Roman in both orientations. It does not recursively apply DGH.

**PROVED refinement of line 84.** The DGH feasibility test there extends to every eligible \(m\ge10\). For the stated profile the total triple count is \(\binom m3-8\). Write \(P_v=\binom mv\) and \(L_v=\sum_i\binom ivN_i\). For \(k\le4\) the residues vanish by the quadruple-system divisibilities. For \(k=5\), the capacities at \(v=1,2\) are multiples of \(3,2\), respectively. Each residue is either zero or exactly the contribution of a 4-column through that \(v\)-set. In the latter case only the four 5-columns contribute on the left after normalization, and \(4\binom5v\le P_v\lfloor H/K\rfloor\) already at \(m=10\) and thereafter.

For \(k\ge6\) the minima in the integer inequality are uncapped on both sizes. It suffices that \(L_v\ge P_v(\lfloor H/K\rfloor+1)\), since the ordinary budget already holds. For \(v=1\),
\[
L_1/P_1=H/3-28/m\ge H/10+1,
\]
and for \(v=2\),
\[
L_2/P_2=(m-2)/2-8/\binom m2\ge(m-2)/4+1.
\]
Both inequalities hold from \(m=10\) on. This proves the all-\(m\) LP comparison independently of the cutoff 400.

**PROVED refinements of lines 85–86.** For Theorem 2, \(v=2,k=5\) alone gives
\[
10T-\frac{15c}{2}\le10T-\frac23\binom m2,
\]
so every even \(c<2m(m-1)/45\) is excluded by that constraint. Other constraints can exclude large \(c\) as well. For Theorem 4(a), \(6\mid m\) gives \(\binom{m-1}2\equiv1\pmod3\). The \(v=1,k=4\) constraint requires \(4T-10\le4T-m/3\), impossible for \(m>30\). This proves the exclusion at every multiple of 6 from 36 onward.

**Section 6 wording.** The frozen text does not call the remaining values “unknown.” Lines 81, 84, 86 and 89 describe limited tests correctly. Line 85 should say “for most of the even \(c\) tested” to keep the frequency claim within its evidence. Line 87 should be updated using §4 above. “Already known” at line 83 is justified as a consequence of published inequalities. The label `ALREADY KNOWN` in the computation has this same limited meaning. It does not document a prior table entry or a published exact value.

## 6. Independent computations and controls

**COMPUTED.** I generated column-size multisets directly at fixed weight \(E\), recursively choosing the multiplicity of each size from \(m\) down to zero. A branch with \(N\) columns, \(e=aN+r\) remaining ones and remaining capacity \(B\) was discarded if
\[
(N-r)\binom as+r\binom{a+1}s>B.
\]
This pruning is exact by discrete convexity. For the surviving profiles I tested pair parity and attainable local incidence sums. I separately counted the multiplicity of every \(s\)-subset in explicit constructions.

| \(m\) | \(n\) | Tested weight \(4n+4\) | Profiles within budget | Removed by pairs | Removed at a point | Survivors |
|---:|---:|---:|---:|---:|---:|---:|
| 8 | 6 | 28 | 5 | 4 | 1 | 0 |
| 10 | 22 | 92 | 7 | 6 | 1 | 0 |
| 12, control | 47 | 192 | 7 | 6 | 0 | 1 |
| 14 | 83 | 336 | 7 | 6 | 1 | 0 |
| 16 | 132 | 532 | 7 | 6 | 1 | 0 |

For each odd column size \(k\) of multiplicity \(j\), I checked whether \(j\binom k2\) could be covered by the pairs in the other odd sizes, the three pairs per uncovered triple, and at most \(2\binom j2\) cancelled incidences. The point test enumerated possible incident submultisets through a row in a specified column. This is a profile enumeration with necessary local tests. The general proof establishes the upper bound.

I constructed quadruple systems by zero XOR for 8 and 16 and by exact cover of triple orbits for 10 and 14, using a permutation of order 4 on the first eight points for 10 and order 3 on the first twelve for 14. The full block counts were \(14,30,91,140\), with \(56,120,364,560\) distinct triples, respectively, each covered once. Deleting eight blocks supplies \(24,88,332,528\) ones. At \(m=8\) a separate search with one fixed 5-set and five 4-sets yielded 25. The paper’s six supports also give 25, covering 30 distinct triples once. The \(m=12\) control covered all 220 triples once and achieved 192.

**PROVED and COMPUTED — lines 51–55.** For \(m=11\), \(T=132\), and \(2\binom{10}3=240\). The only size profile at 651 with capacity at most \(2\binom{11}4=660\) was \(N_5=129,N_6=1\), with zero unused capacity. The equation \(4j+10=240\) had no solution for \(0\le j\le129\). The contradiction is also immediate modulo 4.

An independent exact cover of the 30 translation orbits of 4-sets on \(\mathbb Z_{11}\) returned the following six bases, up to ordering:
\[
01235,\quad01269,\quad01278,\quad01347,\quad01368,\quad01579.
\]
These match line 55. All 66 translates are distinct, and all 330 four-sets occur once. Doubling and deleting two distinct blocks from the first copy gave 320 four-sets of multiplicity 2 and ten of multiplicity 1. Deleting both copies of one block instead gave 325 of multiplicity 2 and five of multiplicity 0. Both matrices have 130 columns and 650 ones. As a negative control, enlarging a retained block in the independent construction by one point produced multiplicity 3. Together with the argument above this certifies
\[
\boxed{z(11,130;4,3)=650}.
\]

**CORRECT — line 93, with a cross-reference typo.** `verify.py` checks the constructions, including \(m=12\) and the sublines at \(q=4,16\). Its comment identifying the latter as “the blocks of Theorem 4” should say “Theorem 5.” The general proofs can be read without running the programs. The small listed witnesses require finite incidence checks.

## 7. Prior work and limits of the search

Searches and source checks were made on **26 December 2026 JST**. I make no novelty assessment.

- **Handbook and Hanani — lines 24, 77, 103.** The accessible second-edition preview locates Chapter II.4, *\(t\)-Designs with \(t\ge3\)*, beginning at p. 79, and II.5, *Steiner Systems*, beginning at p. 102. The preview includes the historical attribution to Hanani and ends before the relevant chapter tables. I could not inspect their full entries. Hanani’s original §3 theorem on p. 148 explicitly gives the required spectrum \(2,4\bmod6\). Cite it directly in line 24. For line 77 the projective-line argument above proves the required design property. The \(4\)-\((11,5,1)\) example is the small Witt design and has a directly checkable certificate. [Handbook preview](https://api.pageplace.de/preview/DT0400.9781420010541_A25103714/preview-9781420010541_A25103714.pdf) · [Hanani, *On Quadruple Systems*, 1960](https://doi.org/10.4153/CJM-1960-013-3) · [Witt design](https://mathworld.wolfram.com/WittDesign.html)
- **Published bounds and tables — lines 81–95, 99–107.** I checked Sadhu v2, DGH v2 including Theorems 1.1–1.3 and Appendix A, and Tan’s §4. Tan’s Tables 2–4 concern \(z_2,z_3,z_4\). Table 3 ends at \(n=23\) in the heading and \(n=22\) in row 8. DGH Table 2 also stops at \(n=23\). Neither supplies the entry \((8,25;3,3)\). The original Roman citation has the correct volume and pages. [Sadhu](https://doi.org/10.1016/j.disc.2026.115552) · [Davies, Gill and Horsley](https://arxiv.org/abs/2411.18842) · [Tan](https://arxiv.org/abs/2203.02283) · [Roman](https://doi.org/10.1016/0097-3165(75)90007-2)
- **Citing papers.** The journal DOI returned zero cited-by counts in OpenAlex and Crossref. OpenCitations returned empty lists for the journal and arXiv DOIs. The OpenAlex citing-works request and a dated title search returned HTTP 429, as did Semantic Scholar. I also searched for the exact title, arXiv number, surname with “Conjecture 9.1,” and combinations of Roman, Zarankiewicz, congruence and counterexamples. I identified no citing paper answering these questions in those results. Citation coverage is incomplete. [OpenAlex record](https://api.openalex.org/works/https://doi.org/10.1016/j.disc.2026.115552) · [Crossref record](https://api.crossref.org/works/10.1016/j.disc.2026.115552) · [OpenCitations](https://api.opencitations.net/index/v2/citations/doi:10.1016/j.disc.2026.115552)
- **DataCite.** `Zarankiewicz` returned 367 records, of which I inspected the first 100. A larger request timed out. `"Roman" AND "Zarankiewicz"` returned three records, Sadhu, DGH and *Exact values for unbalanced Zarankiewicz numbers*. Combining `Zarankiewicz` separately with `"design threshold"`, `"congruence obstruction"` and `"Sadhu"` returned only Sadhu in each case. The combinations with `"counterexamples"` and the standalone quoted number `"2608.07607"` returned zero. Both `"He, Zixuan" AND Zarankiewicz` and `"He, Zixuan" AND Sadhu` returned zero. Additional topic requests involving `Steiner` and `quadruple` timed out. [DataCite topic query](https://api.datacite.org/dois?query=Zarankiewicz&page%5Bsize%5D=100) · [He with Zarankiewicz](https://api.datacite.org/dois?query=%22He%2C%20Zixuan%22%20AND%20Zarankiewicz) · [He with Sadhu](https://api.datacite.org/dois?query=%22He%2C%20Zixuan%22%20AND%20Sadhu)
- **GitHub code search.** One API request for `2608.07607` returned HTTP 403, rate limit exceeded. The search produced no usable result. No retry was made.

**CORRECT — lines 93–95 as a qualified account of limited searches.** The statement about Tan’s tables checks out. The historical claim about what the authors searched is their own report. The comparison at line 87 should now explicitly credit the implication from DGH. The partial literature search cannot establish priority.

## 8. Recommended disposition

Retain all five theorems. Tighten line 9 to the interval in Theorem 2, correct the row-deletion wording at line 65, qualify the finite proportions at line 85, and replace the unchecked comparison at line 87 with the one-constraint derivation above. Cite Hanani directly and include the short projective-line normalization argument. The main refutation holds independently of the finite comparisons and the incomplete citation search.
