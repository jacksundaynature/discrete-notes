**Referee report**

**Verdict: the fixed-order equivalence and Theorems 1–3 are PROVED, with Theorem 3 retaining its stated hypothesis \(C(a,b)\).** The exhaustive checks for \(5\le n\le15\) use exact arithmetic and were independently reproduced. There is one incorrect computational description: `truth.cpp` uses single-precision state arrays with double-precision intermediate expressions. Its large-case results remain numerical evidence.

References below identify the frozen directory, file, and line numbers.

| Claim or step | Reference | Verdict |
|---|---|---|
| Fixed-order equivalence, simultaneously for all \(j\) | `kab/NOTE.md:10–20` | **PROVED** |
| One-center rate bounds, Lemma 1 | `kab/NOTE.md:50–61` | **CORRECT** |
| Assignment to the star and remainder tables, Lemma 2 | `kab/NOTE.md:63–75` | **CORRECT** |
| Product inequality, including both small exceptions, Lemma 3 | `kab/NOTE.md:77–90` | **PROVED** |
| Theorem 1 and its stated consequences | `kab/NOTE.md:92–96` | **PROVED** |
| Removal of stages with rate at least one | `kab2/NOTE.md:13–19` | **CORRECT** |
| Opposite-side exceptions, Lemma 4 | `kab2/NOTE.md:26–35` | **PROVED** |
| Opposite-side reduction | `kab2/NOTE.md:37–50` | **CORRECT** |
| Two-variable inequality, Lemma 5 | `kab2/NOTE.md:52–91` | **PROVED**, including the finite exact calculations |
| Theorem 2 | `kab2/NOTE.md:93` | **PROVED** |
| \(C(a,b)\Rightarrow\)(II), Theorem 3 | `kab2/NOTE.md:103–115` | **PROVED** |
| Reported finite values of \(C(a,b)\) | `kab2/NOTE.md:117–123` | **CORRECT within the stated range** |
| “Double precision” description of `truth.cpp` | `kab2/NOTE.md:135`; `truth.cpp:2,12` | **WRONG as a precision description** |

The proofs and computational qualifications follow.

**The fixed-order equivalence holds for all \(j\) together.** Put \(z_k=NA_k>0\). The criterion is
\[
\sum_k\log^+(j/z_k)\le j\log j-\log j!.
\]
It immediately implies the product bound for every \(j\)-element set \(J\), since
\[
\sum_{k\in J}\log(j/z_k)\le\sum_k\log^+(j/z_k).
\]

Conversely, assume every subset product bound, and fix \(j\). Let
\[
I=\{k:z_k<j\},\qquad i=|I|.
\]
If \(i=0\), the criterion is immediate. Otherwise,
\[
\sum_k\log^+(j/z_k)
=i\log j-\log\prod_{k\in I}z_k
\le i\log j-\log i!.
\]
For integer \(r\), the increment of \(r\log j-\log r!\) is \(\log(j/r)\). Its maximum is therefore attained at \(r=j\), possibly also at \(j-1\). This proves the claimed criterion.

Thus `kab/NOTE.md:19–20` is also correct: a criterion violation is an actual violation of (II), potentially at a different subset size. This equivalence concerns the actual rate list; it does not make every upper envelope used to estimate that criterion necessary.

**Theorem 1 has no missing starting-vertex case.** Write
\[
\alpha=a-1,\qquad D=b+L,\qquad N=D+\alpha,\qquad
y_g=\frac{\min(\alpha,2g)}a.
\]
The rate estimates in Lemma 1 follow from the displayed rate formulas by taking endpoints of the relevant affine functions. The assumptions about connected occupied cores cover every applicable state. The initial leaf state is handled separately.

The assignment in Lemma 2 correctly supplies the table
\[
\left\{\frac1D,\ldots,\frac DD\right\}
\ \cup\ \{y_1,\ldots,y_\alpha\}.
\]
I checked all four starting types. In particular:

- A leaf start supplies the \(D/D=1\) slot when its center is born.
- From an ordinary \(A\)-vertex, the later births in \(A\), including the birth of \(c\), use each \(g=\alpha,\ldots,1\) once.
- From a \(B\)-vertex, the first \(A\)-birth has rate at least one and supplies the otherwise unused \(D/D\) slot.

The product argument is correct. For \(t\ge1\), let
\[
p=\binom{m+t}{t}\left(\frac DN\right)^m
                    \left(\frac\alpha N\right)^t.
\]
Then the required inequality is equivalent to \(Q_t\ge p\), where
\[
Q_t=\prod_{g=1}^t
\frac{\alpha\min(\alpha,2g)}{(\alpha+1)g}.
\]
Since \(p\le1\), the factor estimates in lines 84–86 settle every case except the two explicitly separated cases:

- If \(\alpha=t=2\), then \(Q_2=8/9\). For \(m=0\), \(p\le1/4\); for \(m\ge1\), maximizing over the success probability gives \(p\le2/3\).
- If \(\alpha=t=1\), Bernoulli’s inequality reduces the assertion to
  \[
  (D+1)(D+m)-2D(m+1)=(D-1)(D-m)\ge0.
  \]

This proves Lemma 3 and Theorem 1, including \(L=0\). The cited consequences through the previously established comparison and bridge lemmas follow.

**Theorem 2’s reduction is valid, including the two exceptional births.** The induction allowing removal of a selected stage with rate at least one is sound:
\[
1\cdot\frac{(j-1)!}{N^{j-1}}\ge\frac{j!}{N^j},
\qquad j\le N.
\]

With the centers on opposite sides, their neighbor sets partition the vertices, and
\[
N=D_1+D_2-1.
\]
Before either center is occupied, applicable stages have rate at least one. After \(c_1\) is occupied, the only possible deficient ordinary-\(A\) births before \(c_2\) are exactly those in Lemma 4:
\[
e=0,\ f=1,
\qquad\text{or}\qquad
(a,b,e,f)=(3,2,1,1).
\]
The endpoint argument in lines 29–35 excludes all other cases.

Each exception occurs at most once. If both occur, necessarily \(a=3,b=2\). Writing \(u=1/D_1\), their rate product is at least
\[
(2/3+u)(5/6+u)\ge1/2+u.
\]
Indeed, subtracting \(1/2+u\) leaves \(1/18+u/2+u^2\).

Also, \(c_1\) is either the starting vertex or is born at a stage of rate at least one. Consequently, the selected group-2 count satisfies the essential restriction
\[
t\le D_2-1.
\]
The distinct neighbor counts and the factorial estimate for the other group-2 stages therefore give exactly the lower bound in line 48. The reduction to Lemma 5 is correct.

**Lemma 5 covers every case.** Its parameters here are integers. Define
\[
p'=\binom{m+t}{m}\frac{D_1^mD_2^t}{(D_1+D_2-1)^{m+t}},
\qquad Y(D_1)=\frac12+\frac1{D_1}.
\]
Both asserted inequalities hold on the stated domain.

For the first inequality, the zero-count cases are immediate. When \(m=1\), put \(s=D_1-1\), \(B=D_2\), and \(j=t+1\). The second-order binomial lower bound reduces the assertion to
\[
B^2-jB+\frac{s^2j(j-1)}2\ge0.
\]
Its discriminant is negative for \(s\ge2,j\ge2\). The same proof handles \(t=1\) after swapping the sides.

When \(m,t\ge2\), the binomial maximum
\[
\beta(m,t)=\binom{m+t}{m}\frac{m^mt^t}{(m+t)^{m+t}}
\]
decreases in either argument. Together with
\[
p'\le\beta(m,t)(1+1/N)^{m+t},
\qquad m+t\le N,
\]
this gives the bounds in line 72.

For the second inequality:

- The case \(m=0\) follows from the first two binomial terms, as in line 60.
- The case \(t=1\) follows from the first inequality.
- **The repaired case \(m=1,t\ge2\), lines 68–70, is correct.** Here \(j=t+1\le D_2\). With
  \[
  v=\frac{j(j-1)}{D_2^2}<1,\qquad
  \kappa=\frac{2(s+1)^2}{s+3},
  \]
  it suffices to show
  \[
  \kappa v\le(1+s/D_2)^j.
  \]
  The latter is at least
  \[
  1+s\sqrt v+\frac{s^2v}{2}.
  \]
  The stated separate estimates for \(s=2\), \(s=3\), and integer \(s\ge4\) prove the claim. This closes the previously missing case.

For \(m,t\ge2\), the continuous boundary reduction is also valid. An interior critical point would require
\[
\frac jN=\frac{t-1}{D_2}
=\frac{m+2/(D_1+2)}{D_1}.
\]
Using \(D_1+D_2=N+1\), this would imply
\[
m+\frac2{D_1+2}=m+1+\frac jN,
\]
which is impossible. The boundary \(D_1=\max(m,3)\) reduces to \(D_2=t+1\). On that boundary,
\[
H(D_1)=
\binom{m+t}{m}
\frac{t(t+1)^{t-1}D_1^m}{(D_1+t)^{m+t}}
\]
is nonincreasing for \(D_1\ge m\). The remaining interval estimates in lines 82–91 cover the whole boundary.

I independently certified the finite constants using exact rational arithmetic:

| \(m\) | Explicit finite range | Maximum there, approximately | Start of analytic tail | Rational tail bound, approximately |
|---:|---|---:|---:|---:|
| 3 | \(2\le t<83\) | 0.608862837158 | 83 | 0.619899694307 \(<0.62\) |
| 5 | \(2\le t<15\) | 0.510300000000 | 15 | 0.549996770093 \(<0.55\) |
| 8 | \(2\le t<11\) | 0.465720699176 | 11 | 0.497092006415 \(<1/2\) |

The decimals only display exact rational comparisons. For the tails, the required bound on \(e\) follows from
\[
e<
\sum_{k=0}^{10}\frac1{k!}
+\frac{12}{11\cdot11!}
<\frac{27183}{10000}.
\]

For \(m=2\), the finite maximum of \(H(3)\) over \(2\le t\le12\) is
\[
\frac{652346383429468}{1081219482421875}<0.7.
\]
The tail estimate is valid. Its last exponential comparison can be certified without floating point by
\[
\sum_{k=0}^{8}\frac{(28/15)^k}{k!}>\frac{45}{7}.
\]
I also checked the rational endpoint constants bounding \(H(5)\), \(H(6)\), and the \(D_1\ge2m\) case. Thus Lemma 5 and Theorem 2 are proved.

**Theorem 3 is proved conditionally on \(C(a,b)\); eventual persistence of \(C\) is unnecessary.** The potentially omitted case is a slow \(A\)-birth before either center has been occupied. It is covered by the stated \(y_g\).

For \(1\le g\le a-1\), define
\[
F_c(g,f)=\frac{(b-f)(a-c-g)}b+\frac{gf}{a}.
\]
With zero, one, or two occupied centers, the contribution from ordinary occupied cores is respectively \(F_0,F_1,F_2\). The definition of \(y_g\) includes \(F_1\) and, whenever feasible, \(F_2\). The zero-center case follows because
\[
F_0(g,f)=F_1(g,f)+\frac{b-f}{b}\ge F_1(g,f).
\]
When \(g=a\), the rate is at least \(f\ge1\), so that stage has already been removed. A center birth directly from an initial leaf likewise has rate one.

Thus every selected \(A\)-birth has rate at least its distinct \(y_g\). Condition \(C(a,b)\) supplies the product bound for any selected collection of these values; no monotonicity of \(y_g\) in \(g\) is assumed.

For class counts \(m,r,t\),
\[
\prod_{k\in J}A_k
\ge\frac{m!}{D_1^m}\frac{r!}{D_2^r}\frac{t!}{M^t},
\qquad M=a-1-b.
\]
Since \(D_1+D_2+M=N\), the multinomial probability inequality proves (II). Here \(M\) is a normalization weight; the argument does not require \(t\le M\).

The exact computations of \(C\) reproduce the reported smallest successful \(a\):
\[
\begin{array}{c|rrrrrrrrrrrrr}
b&2&3&4&5&6&7&8&9&10&11&12&20&30\\ \hline
a_{\min}&9&9&10&12&13&15&16&18&19&21&22&35&51
\end{array}
\]
For each listed \(b\), success continues without gaps through \(a=4b+11\). **These finite computations do not establish persistence beyond that endpoint**, as the note correctly states.

**The exhaustive checks for \(5\le n\le15\) are exact.** In `kab/scan.py`:

- Lines 17–26 enumerate leaf-count partitions, with the side-swap symmetry removed.
- Lines 33–35 quotient only by permutations preserving the core leaf counts.
- Lines 51–60 implement legal births and suppress equivalent successors.
- Lines 61–73 compute the minimum subset products and maximum criterion products.
- All acceptance comparisons use integers or `Fraction`; logarithms are avoided by exponentiating the criterion.

The leaf-start reduction is exact for the unmodified process: both a leaf-first order and the corresponding core-first order have first rate one and reach the same two-vertex occupied set.

I independently implemented a labelled-vertex subset DP, using an independently written graph enumerator and rates computed directly from adjacency. Taking a common degree denominator \(Q\) makes \(QA(S)\) integral, so its product DP uses integer arithmetic. It includes every starting vertex, including every leaf.

Every minimum-product vector matched `scan.py` exactly:

| \(n\) | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Graphs | 1 | 5 | 12 | 29 | 55 | 106 | 183 | 317 | 514 | 833 | 1296 |
| Violations | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Independent mismatches | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

This covers **3,351 graphs**. For every listed \(n\), the smallest normalized margin was exactly
\[
\frac{n-1}{n-2},
\]
at \(j=1\), as reported. This is an exact finite computational result.

Fresh executions also reproduced `brute.py`, `check1.py`, `check2.py`, `dom.py`, `class3.py`, `endopp.py`, `e2truth.py`, `e2ptruth.py`, and `endtoend.py`. Outputs matched their frozen counterparts after excluding elapsed times and appended resource measurements. The absolute-path imports were resolved to the frozen `scan.py`, rather than the mutable working copy.

**The controls are useful perturbation checks, with limited specificity.** The two main scan controls reproduced these numbers of failing graphs:

| Mutation | \(n=5\) | 6 | 7 | 8 | 9 | 10 |
|---|---:|---:|---:|---:|---:|---:|
| Increase core degree denominators by one | 1 | 3 | 3 | 5 | 7 | 12 |
| Alter the remaining-leaf numerator | 0 | 1 | 2 | 9 | 15 | 28 |

The local rate/product controls and Lemma 5 controls also reproduced their stated failures. These establish sensitivity to the specified mutations. They do not separately validate every shared rate formula, transition, or enumeration rule; the independent adjacency-based comparison supplies substantially stronger validation.

The opposite-side end-to-end check reproduced 330 parameter cases with
\[
P_j^{\rm true}\ge P_j^{\rm bound}\ge j!/N^j
\]
throughout, and all 330 cases rejected the raised-bound control. These case counts include symmetry repetitions.

**The withdrawn E2 lower bound is indeed WRONG, and its replacement passes the reported finite checks.** The old and corrected exact checks reproduced respectively six and zero lower-bound failures among the 200 same-side cases through \(n=13\).

A concrete counterexample to the old bound is
\[
a=7,\quad b=2,\quad (L_1,L_2)=(2,1),\quad j=5.
\]
Label the \(A\)-cores \(0,\ldots,6\), the \(B\)-cores \(7,8\), leaves \(9,10\) at core \(0\), and leaf \(11\) at core \(1\). The admissible order
\[
2,7,3,4,5,6,8,1,11,0,9,10
\]
has five selected stage rates
\[
\frac47,\quad\frac{13}{21},\quad\frac27,\quad\frac12,\quad\frac14.
\]
Their product is
\[
\frac{13}{1029}<\frac2{147},
\]
where \(2/147\) is the old E2 lower bound. The true minimum \(13/1029\) was also independently confirmed. This is a counterexample to E2, not to (II), and agrees with the withdrawal in `kab2/NOTE.md:132`.

The large third sweep has additional coverage limitations. Its counts match \(b\le14\), \(2\le a\le3b+6\), the listed leaf grid, and the cap \(abL_1L_2\le4{,}000{,}000\): exactly 188 \(C\)-false pairs, 21,725 included parameter cases, and 1,023 excluded leaf choices. Moreover, `e2gap.cpp:22–24` samples \(q\) when \(L_1\) is large. That sampling should be stated alongside the cap. These limitations do not affect the separate exhaustive \(n\le15\) check or Theorem 3.

**`truth.cpp` is a numerical check, with a precision-description error.** Its line 12 declares
```cpp
vector<float> A(...), G(A.size());
```
and lines 15 and 24 store rates and accumulated DP values into those arrays. Consequently, `kab2/NOTE.md:135` and `truth.cpp:2` should say:

> Floating-point computation with single-precision state arrays and double-precision intermediate expressions; numerical evidence only.

The DP’s state, transition, and evaluation order are correct. Omitting \(j=1\) is harmless for the unmodified connected graph: every nonempty proper occupied set has a boundary edge, giving \(A(S)\ge1/N\). However, there is no outward rounding or proved accumulated-error bound. The nine large-case outputs therefore do not constitute exact certificates.

I checked the small control directly against an exact labelled-vertex criterion DP. For both same-side and opposite-side attachments with
\[
a=b=2,\qquad L_1=L_2=4,
\]
the unmodified calculation and the \(+1\) center-degree mutation satisfy every product inequality exactly. Thus failure to detect the \(+1\) mutation is a true negative for that test, not evidence of a broken detector.

For the \(+4\) mutation, both configurations violate the product inequality. Their exact minimum normalized margin is
\[
\frac{77812273803}{1750000000000}<1.
\]
The corresponding criterion defect is approximately \(3.113071887\), agreeing with `truth.cpp`’s printed \(3.1131\). This supplies an independently confirmed positive control. Notice that `truth.cpp` changes only the two leaf-center denominators, whereas the main scan’s degree control changes every core denominator.

The reproducibility programs and logs are principally `audit.py`, `reproduce.py`, `truth_audit.py`, and `range_audit.py`. I did not rerun the large floating-point sweeps, the nine large `truth.cpp` cases, or resource measurements. No novelty claim or external literature search was made.

The sandbox denied the requested `nice` priority adjustment; the commands nevertheless launched and completed. No workaround was attempted.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about two notes in Japanese (`kab/NOTE.md` and `kab2/NOTE.md`) and their programs, written before the text of [AMR-2026-042](../papers/colonization-complete-bipartite-leaves/paper.md); the notes are not included, and the line numbers refer to them. Theorem 1 of the notes is proved in Section 3 of the paper and Theorem 2 in Section 4; Lemmas 4 and 5 are Lemmas 4.1 and 4.2 there. Theorem 3, which has the condition C(a, b), and the fixed-order equivalence are not in the paper; the case of Theorem 3 is covered without a condition by the result reviewed in ANS-525. The program `scan.py` is included under the same name; `truth.cpp` is not included and not used in the paper. The programs written for the review are not included. The request number and names of internal folders were removed or replaced; nothing else was changed. SHA-256 of the original report: `d2096ca4fc5de7536faf5f48b5794e558268b740e182a57e6cb5959ebe151de3`.
