# Referee report on REQ-517

**Overall verdict: PROVED.** The mathematical claims in the five requested focus areas are correct. I found no substantive gap in either proof of Theorem 1, the formula in Theorem 2, the counterexamples, or the square-cost argument.

The Lean statements match the stated mathematical scope. I did **not** independently rebuild the Lean files. Literature priority remains unresolved: I found no explicit earlier theorem giving this minimum for fixed \(k\ge3\), but Lev supplies the essential inequality, and the max–min statistic itself has earlier public use.

Line references below refer to the frozen `paper.md`, `lean/KBal.lean`, and `lean/KBalFin.lean`.

## 1. Verdicts by statement

| Statement | Location in `paper.md` | Verdict |
|---|---:|---|
| Balanced-tree definition, uniqueness, and conversion between internal-vertex and leaf counts | 13–21 | **PROVED / CORRECT** |
| Attribution and use of Lev’s Lemma 1 and Theorems 3, 7 | 49–64 | **CORRECT** |
| Scaling, balanced-split equality, and negative-interval shift | 66–84 | **PROVED / CORRECT** |
| Tree inequality, leaf values, and boundary-term cancellation | 86–108 | **PROVED / CORRECT** |
| Theorem 2 | 27–33, 110 | **PROVED / CORRECT** |
| Theorem 1, including general \(f\) and uniqueness | 23, 112–114 | **PROVED / CORRECT** |
| Theorem 3 and propagation \(m\mapsto km+1\) | 118–122 | **PROVED / CORRECT** |
| Extended recursion (6) | 138–144 | **PROVED / CORRECT** |
| Lemma 5, including every case | 154–174 | **PROVED / CORRECT** |
| Proposition 4, including \(n=-1,0\) | 146–150, 176–198 | **PROVED / CORRECT** |
| Unique optimality for the sum of squared pairwise differences | 204–210 | **PROVED / CORRECT** |
| Consequences for variance and ternary median-deviation Colless-like indices | 212 | **PROVED / CORRECT** |
| Reported first exceptions and finite computational checks | 45, 132, 214, 236–248 | **NUMERICAL / reproduced**, as detailed below |
| Lean–text correspondence | 218–230 | **CORRECT**, with the rebuild limitation stated below |

## 2. Transfer from Lev’s inequality to trees

### 2.1. The citations are correct

I checked the relevant statements and proofs in [Lev, arXiv:1202.2566v2](https://arxiv.org/pdf/1202.2566v2).

- **Lemma 1**, p. 9, gives exactly the interpolation identity quoted at line 57, including arbitrary integer \(t\) and the correction \(k^{-r}\).
- **Theorem 3**, p. 6, gives the ternary inequality, even for arbitrary real arguments.
- **Theorem 7**, p. 7, identifies Lev’s extremal function with \(k\omega_k\) precisely for \(k=2,3,4\). Its membership in the class defined by inequality (12) gives the required quaternary inequality on \([0,1]\).

Thus the coefficients and domain restrictions at lines 58–64 are correct. Lev’s extremal function \(F_k\) should remain distinguished from the manuscript’s integer sequence \(F(m)\).

### 2.2. Scaling and the period shift: PROVED

For integer \(x\), the terms of \(\omega_k(x/k^r)\) beyond the first \(r\) vanish. Reindexing the remaining terms proves line 69:
\[
W_r(x)=
\sum_{j=1}^{r}
\min\!\left(\operatorname{dist}(x,k^j\mathbb Z),k^{j-1}\right).
\]

If the \(y_i\) consist of \(k-\rho\) copies of \(t\) and \(\rho\) copies of \(t+1\), multiplying the interpolation identity by \(k^r\) gives (3a). If \(\rho=0\), the identity follows directly from
\[
W_r(kt)=kW_{r-1}(t).
\]

The period shift at line 84 is valid, including for \(k=4\). Put \(L=k^{r-1}\). Replacing every \(y_i\in[-L,0]\) by \(y_i+L\):

- moves all normalized arguments into \([0,1]\);
- changes their sum by \(kL=k^r\), a period of \(W_r\);
- changes each individual argument by a period of \(W_{r-1}\);
- preserves the spread.

This proves (3) on the required negative interval. No extension of Lev’s quaternary inequality beyond \([0,1]\) is being assumed.

### 2.3. Leaf values: PROVED

Line 94 is correct. For \(1\le j\le s\),
\[
N_s\equiv N_j\pmod{k^j}.
\]
For \(k\ge3\),
\[
k^{j-1}\le N_j=\frac{k^j-1}{k-1}
\le\frac{k^j-1}{2}.
\]
Consequently both \(N_j\) and \(k^j-N_j\) are at least \(k^{j-1}\). Every summand in \(W_s(-N_s)\) therefore equals \(k^{j-1}\), yielding
\[
V_s(0)=W_s(-N_s)=N_s.
\]
For \(s=0\), both sides are zero.

The restriction \(k\ge3\) matters here; the manuscript observes it.

### 2.4. Telescoping and Theorem 2: PROVED

The identity
\[
m-N_r=\sum_i(m_i-N_{r-1})
\]
and the child-subtree bounds justify (4). Iterating it leaves exactly the boundary contributions displayed at line 99.

For a full \(k\)-ary tree, the Kraft identity gives
\[
\sum_\ell k^{-\operatorname{depth}(\ell)}=1.
\]
Writing \(L=(k-1)m+1\) for the number of leaves,
\[
\sum_\ell N_{r-\operatorname{depth}(\ell)}
=\frac{k^r-L}{k-1}
=N_r-m.
\]
Thus (5) follows with the stated sign and constant.

Every local step is an equality for a balanced tree. Taking \(r=h\) and using \(N_h\equiv N_j\pmod{k^j}\) proves formula (1). The induction bounding the height of \(B_m\) at line 110 is also correct, including \(m=0\).

### 2.5. General \(f\), including \(f(1)=0\): PROVED

For any tree,
\[
\sum_v f(d_v)\ge f(1)\sum_vd_v\ge f(1)F(m).
\]
Balanced trees attain this bound.

For clarity, the uniqueness argument can be written using
\[
\varepsilon(d)=f(d)-df(1).
\]
Then
\[
\operatorname{cost}_f(T)-f(1)F(m)
=
f(1)\!\left(\sum_vd_v-F(m)\right)
+\sum_v\varepsilon(d_v).
\]
Every term is nonnegative. Under the strict hypothesis, any vertex with \(d_v\ge2\) makes the difference positive. Hence every optimal tree is balanced. This also covers \(f(1)=0\).

## 3. The direct proof

### 3.1. Recursion at the artificial endpoint: PROVED

At \(n=0\), the quotient and remainder are \((-1,k-1)\), and the right side of (6) is
\[
-1+1=0.
\]
At \(n=-1\), they are \((-1,k-2)\), and the right side is
\[
-2+1=-1.
\]
The assumption \(k\ge3\) ensures that the remainder in the second case is nonzero.

### 3.2. Lemma 5: PROVED

The initial bounds at lines 162–164 follow from the union bound and its complementary intersection version. The subsequent cases exhaust the possibilities.

| Case | Verification |
|---|---|
| \(U=I=0\) | If \(\delta=1\), at least one remainder is nonzero, so \(p\ge1\). |
| \(U>0,\ I=0\) | For \(R=1\), \(U\le t-1\). Otherwise \(U\le2\). The only potentially failing configuration forces \(k=4\) and the only two nonzero remainders to be \(2,2\), contradicting \(\delta=1\). |
| \(U=0,\ I>0\) | Positive intersection loss forces every remainder in \(Q\) to be nonzero. The complementary argument gives the same exceptional configuration and contradiction. |
| \(U,I>0,\ P\cap Q=\varnothing\) | Necessarily \(k=4\), with two indices in each group and all four remainders positive. Each loss is at most \(2\). Both losses can equal \(2\) only when all remainders are \(2\), in which case \(\delta=0\). |
| \(U,I>0,\ P=Q=[k]\) | All remainders are positive. With \(\rho=\min r_i\), \(U+I\le k-R+\rho\). This is at most \(k-1\) unless \(R=\rho\); in that remaining case \(\delta=0\). |

The exceptional-case arguments at lines 168 and 170 are sufficient; they do not omit another possible distribution.

### 3.3. Proposition 4 for \(n=-1,0\): PROVED

At line 178, let \(c\) count the entries equal to \(-1\), and let \(s\) be the sum of the nonnegative entries. Then
\[
s=c+n-1,\qquad 1\le c\le k-1.
\]
If \(M\) is the largest nonnegative entry, the right side of Proposition 4 is at least
\[
-c+M+1.
\]
Its difference from \(F(n)=n\) is \(M-s\).

If \(c=k-1\), there is one nonnegative entry, so \(M=s\). Otherwise \(c\le k-2\le2\), giving \(0\le s\le1\), and therefore \(M\ge s\). This proves both endpoint cases.

### 3.4. Positive induction step: PROVED

The cyclic assignment at line 180 produces row sums \(r_i\) and column sums differing by at most one.

The resulting \(z_j\) are integers differing by at most one and summing to \(n-1\ge0\). Hence they are nonnegative: a negative minimum would force all entries to be at most zero and the total to be negative. They also satisfy \(z_j<n\). Thus the induction hypotheses are legitimate.

The final identification of the spread at line 195 is correct because
\[
x_i=kq_i+r_i+1,\qquad 0\le r_i<k.
\]
A larger quotient always gives a larger \(x_i\), regardless of its remainder. Therefore
\[
\max_i x_i=kq^++1+\max_{i\in P}r_i,\qquad
\min_i x_i=kq^-+1+\min_{i\in Q}r_i.
\]
Combining this with Lemma 5 completes the proof.

## 4. Counterexamples for \(k\ge5\)

### 4.1. The stated construction: PROVED

For \(m=2k\), the balanced root split consists of \(k-1\) parts of size \(2\) and one of size \(1\). Its cost is
\[
1+(k-1)F(2)=k.
\]

For the proposed competitor,
\[
a=\left\lceil\frac{k+1}{2}\right\rceil,\qquad
b=\left\lfloor\frac{k+1}{2}\right\rfloor,
\]
the size is \(2k\), the root cost is \(a-1\), and the two nontrivial child costs are both \(1\). Its total is \(a+1<k\).

The leaf-count costs in the table at lines 126–130 are consequently correct.

### 4.2. Propagation: PROVED

Let a competitor of size \(m\) improve on \(B_m\) by \(\eta>0\). The tree \(B_{km+1}\) has \(k\) copies of \(B_m\) below its root. Replacing them by \(k\) copies of the competitor preserves the root spread, which remains zero, and improves the total by \(k\eta\).

Repeated propagation gives distinct sizes
\[
m_t=k^tm+\frac{k^t-1}{k-1}.
\]
This proves the asserted infinitude.

### 4.3. Optional strengthening: a counterexample at \(m=k+5\)

**PROVED.** For every \(k\ge5\), use root subtrees
\[
B_3,\ B_3,\ \underbrace{B_1,\ldots,B_1}_{k-2}.
\]
The size is \(k+5\), and the cost is
\[
(3-1)+F(3)+F(3)=4.
\]
The balanced split at that size has four parts of size \(2\) and \(k-4\) parts of size \(1\), so
\[
F(k+5)=1+4=5.
\]

This explains the reported exceptions \(10,11,12\) for \(k=5,6,7\). The construction proves an upper bound for the first failing size; minimality for arbitrary \(k\) is not established here.

## 5. Squares and Colless-like indices

### 5.1. Square-cost optimality for every \(k\ge2\): PROVED

The telescoping identity at line 204 is correct. If
\[
Q(T)=\sum_v\sum_{i<j}(m_i-m_j)^2,
\]
then
\[
Q(T)=\sum_{v\text{ internal}}\varphi(m_v)-km^2,
\qquad
\varphi(x)=(k-1)x^2+2x-1.
\]
Leaves contribute zero as children, so no leaf correction is missing.

For completeness, the strict-convexity induction can be stated explicitly. Define
\[
H(0)=0,\qquad
H(n)=\varphi(n)+
\min_{\substack{x_i\ge0\\\sum_i x_i=n-1}}\sum_iH(x_i)
\quad(n\ge1).
\]
Assume \(H\) is strictly discretely convex through \(n-1\). If a split has \(a\ge b+2\), replacing \((a,b)\) by \((a-1,b+1)\) decreases its cost by
\[
\Delta H(a-1)-\Delta H(b)>0.
\]
Thus only the balanced split minimizes the sum. Induction on the child trees gives uniqueness of the minimizing tree.

It remains to maintain convexity. For the balanced recurrence,
\[
\Delta H(0)=k,\qquad
\Delta H(j)=
\Delta\varphi(j)+
\Delta H\!\left(\left\lfloor\frac{j-1}{k}\right\rfloor\right)
\quad(j\ge1).
\]
Here
\[
\Delta\varphi(j)=(k-1)(2j+1)+2
\]
is strictly increasing, while the second term is nondecreasing by induction. At the initial boundary,
\[
\Delta H(1)=4k-1>k=\Delta H(0).
\]
This closes the induction for every \(k\ge2\).

The binary attribution is correct: Theorem 3 of [Coronado–Mir–Rosselló, arXiv:2007.14731v1](https://arxiv.org/pdf/2007.14731v1) gives unique minimization by the maximally balanced binary tree.

### 5.2. Colless-like consequences: PROVED

Put
\[
A=g(k)+(k-1)g(0)>0.
\]
A child subtree with \(m_i\) internal vertices has \(g\)-size
\[
\delta_i=Am_i+g(0).
\]

Using the sample-variance and mean-deviation conventions in [Mir–Rosselló–Rotger, §“Colless-like balance indices”](https://arxiv.org/pdf/1805.01329),
\[
\operatorname{var}(\delta_1,\ldots,\delta_k)
=
\frac{A^2}{k(k-1)}
\sum_{i<j}(m_i-m_j)^2.
\]
The multiplier is positive and fixed, so the square-cost theorem proves the claimed unique minimum for every \(k\).

For \(k=3\), ordering \(m_1\le m_2\le m_3\) gives
\[
\operatorname{MDM}(\delta_1,\delta_2,\delta_3)
=\frac{A}{3}(m_3-m_1).
\]
Thus ternary optimality follows from Theorem 1. No corresponding general conclusion for standard deviation follows merely by taking square roots of the local variance terms; the manuscript correctly makes no such claim.

**Minor bibliographic error — WRONG author order, readily repaired.** At line 212 and reference [MRR], change “Mir, Rotger and Rosselló” to **Mir, Rosselló and Rotger**.

## 6. Lean statement–text correspondence

**Verdict: CORRECT at source level.**

| Mathematical content | Lean location | Assessment |
|---|---|---|
| Balanced cost \(F\) and extension \(F(-1)=-1\) | `KBal.lean:22–45` | `B` and `G` agree with the manuscript on the relevant domains. |
| Recursion (6) | `KBal.lean:48–93` | `B_rec`, `G_rec` have the required hypotheses. |
| Cyclic arrangement and finite inequality | `KBalFin.lean:12–44, 47–90` | Covers the arrangement used in the induction. |
| Proposition 4 | `KBal.lean:121–289` | `Ineq` allows any upper bound \(R\) on pairwise differences, a stronger formulation than using the exact spread. |
| Full ordered \(k\)-ary trees, size, spread, cost, balance | `KBal.lean:295–356` | Corresponds to the paper’s definitions. |
| Leaf conversion | `KBal.lean:321–345` | Establishes both the leaf formula and the spread multiplier. |
| Linear-cost lower bound and balanced cost | `KBal.lean:364–419` | Supplies the bridge from `B` to tree costs. |
| General \(f\) | `KBal.lean:423–445` | Real-valued \(f\), with exactly the required assumptions. |
| Uniqueness up to child permutations | `KBal.lean:447–536` | `thm1_unique` gives cost equality iff `Iso b t`. |
| Balanced-tree existence | `KBal.lean:538–556` | Every size, for all \(k\ge1\). |

One useful qualification concerns `KBalFin.P`: it uses existential witnesses from the top and bottom index groups, rather than explicitly selecting maximal and minimal remainders. This is sufficient. Its witness inequality implies the required union/intersection bound because the selected top remainder is at most the top maximum and the selected bottom remainder is at least the bottom minimum.

The manuscript correctly states that the unrestricted set version of Lemma 5 is not fully formalized. It also correctly excludes Theorems 2–3, the Lev derivation, and §5 from the formalization claim.

**Rebuild limitation.** No fresh Lean compilation or axiom-output check was performed. Project rules require a shared lock outside this task’s permitted write directory, so I did not run Lean. I inspected both complete source files, found no `sorry`, `admit`, `native_decide`, or custom axiom declaration, and verified their hashes against the README. Those source checks do not independently reproduce the reported successful build or axiom output.

## 7. Numerical verification

The independent checker `independent_check.py` was written from the root-split definitions before inspecting the supplied checker. It enumerates all nondecreasing root splits and uses exact integer arithmetic.

This was not a blind review: I had read the manuscript’s arguments before completing all independent derivations.

The independent run completed with exit code \(0\), checking:

| Check | Independently verified range |
|---|---|
| Linear-cost balanced optimality | \(k=3,\ m\le250;\ k=4,\ m\le90\) |
| Squared-range cost, unique balanced optimum | Same ranges |
| First additional optimal root split | \(m=6\) for \(k=3\); \(m=7\) for \(k=4\) |
| First failure of linear-cost balanced optimality | \(k=5,\ m\le40;\ k=6,\ m\le30;\ k=7,\ m\le24\): first failures \(10,11,12\) |
| Formula and equality at three heights | \(3\le k\le12,\ 0\le m<5000,\ r=h,h+1,h+2\) |
| Proposition 4 | \(-1\le x_i\le45\) for \(k=3\); \(-1\le x_i\le20\) for \(k=4\), whenever \(n\ge-1\) |
| Lemma 5, all ordered proper subsets and all admissible \(P,Q\) | 4,459 cases for \(k=3\); 2,581,875 cases for \(k=4\) |
| Integer inequality (3), including negatively shifted inputs | The exact \(k,r,\max y_i\) ranges listed at manuscript line 240 |
| Stated \(m=2k\) counterexample costs | \(5\le k\le20\) |
| Additional \(m=k+5\) construction | \(5\le k\le100\) |
| Pairwise-square cost and uniqueness | \(k=2,\ldots,6\), with bounds \(80,60,40,30,26\) |
| Quaternary median-deviation and absolute-pair exceptions | All sizes through \(m=20\) |

In particular, the first quaternary exceptions reproduce exactly:

- Median-deviation sum: \(m=11\), balanced cost \(8\), minimum \(6\).
- Absolute-pair sum: \(m=16\), balanced cost \(16\), minimum \(15\).

I also ran the supplied checker and its control mode. The ordinary run returned exit code \(0\) and `ALL OK 699620`. The control returned its expected exit code \(1\). Both outputs were byte-identical to the frozen data files. All five README hashes matched.

## 8. Literature and priority

**Finding: no explicit earlier fixed-\(k\ge3\) minimum theorem located; priority remains unresolved.**

The searches were performed on **2026-12-24 JST**. They included:

- “Colless” with “k-ary”, “m-ary”, “d-ary”, “ternary”, “quaternary”, “minimum”, and “Lev”;
- “tree balance” with “range” and “k-ary”;
- OEIS searches involving Colless and ternary trees;
- GitHub code and issue searches for “Colless” in `the-omega-institute/trureturing`;
- a search of all pull-request states for “Colless” in `lefttosolve2/open-math-agents`, and a search of its locally available upstream statement files.

The GitHub connector searches returned no matches; these negative results are not exhaustive evidence of absence.

The closest relevant sources examined were:

1. **Lev:** the essential \(k=3,4\) inequality and its \(k=5\) boundary are correctly credited. The manuscript’s linear-cost optimality is therefore an application of established work, as it already says.
2. **The binary minimum paper:** its Theorem 3 and Corollary 4 give the distance-sum formula and Takagi representation for binary trees. They do not state the fixed-\(k\ge3\) result. [Coronado et al., arXiv:1907.05064v2](https://arxiv.org/pdf/1907.05064v2)
3. **The multifurcating Colless-like paper and survey:** their unrestricted-tree zero minima and binary restrictions do not supply the positive minima over fixed-arity classes required here. The survey’s relevant discussion is §9.7. [Survey preprint](https://arxiv.org/pdf/2109.12281)
4. **Earlier use of the exact statistic:** a public tskit discussion dated May 9, 2022 explicitly proposes summing the maximum minus minimum child leaf counts for nonbinary trees and supplies code. I found no fixed-arity minimization theorem there. This is worth adding to the manuscript’s discussion of the statistic’s provenance. [tskit discussion #2245](https://github.com/tskit-dev/tskit/discussions/2245)
5. **Later survey book:** the relevant Springer chapters were available only as subscription previews, so their full contents remain unchecked. [Colless-like indices chapter](https://link.springer.com/chapter/10.1007/978-3-031-39800-1_16)

The manuscript’s existing statement “Novelty is not claimed” remains appropriate. The additions recommended by this review are the earlier-statistic reference, the corrected [MRR] author order, and—optionally—the simpler uniform counterexample at \(m=k+5\).

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-039](../papers/colless-k-ary-trees/paper.md) before its last changes; its line numbers refer to that version. After the report the remark in Section 3 on m = k + 5 and the reference to the earlier use of the index in Section 8 were added, both from the report, the order of the authors of [MRR] was corrected, and the descriptions of the review were added. These changes were not reviewed. The programs written for the review are not included. The report above is unchanged. SHA-256 of the original report: `6bf5c469dcd14454dfd7c25209aae6ba6d1e9123bba6a2633f9fd4cdfb9f2f01`.
