**Confirmation review of Appendix A**

References below are to the submitted `appendix.md` and `programs/unequal_examples.py`. This is a confirmation audit, supplemented by independent calculations; it is not a blind review.

| Requested item | Verdict |
|---|---|
| 1. Proposition A.1 and Lemma A.2(i) | **CORRECT** |
| 2. Example 3: no deficits outside the 140 light cores | **CORRECT** |
| 3. Rational rates, outward rounding, series remainder, and four margins | **CORRECT** |
| 4. Consistency with ANS-550/557 and the stated open status | **CORRECT**, with the provenance update explained below |

No mathematical repair is required in the requested passages.

**1. Proposition A.1 and Lemma A.2(i): CORRECT.**

For Proposition A.1, `appendix.md:33–37`, a smaller-side core before \(z\) has \(c\ge1\). Its outgoing payments are bounded by
\[
G_{c-1}(y)-G_{c-1}(w).
\]
If it is inactive, its cost and receipts vanish, and this bound is at most \(G(y)-G(w)\). If it is active and \(w\le1\), then \(\kappa\ge c\), so the cost is bounded by the complementary tail of \(G(y)\). This proves the cases in line 35.

For the remaining case, \(w>1\), the receipt comparison in line 37 is valid. An earlier opposite-side donor has \(w_i=xa\le xb=w\). If \(w_i\ge g_k\), its payment equals \(\ln(y_i/w_i)\), which dominates \(\ln^+(y_i/(g_kw))\); if \(w_i<g_k\), the same domination follows directly.

Thus the receipt bound (3.3) applies with \(\lambda=w\). The replacement of the middle term of (3.4) by \(G_{c-1}(w)\) is correct. The other terms are nondecreasing in \(\zeta=y/w\), and at \(\zeta=1\) the inequality is Lemma 3.1 with \(s=b\). This includes \(q=0\), with the convention specified in the main text.

There is also no mismatch with the zero-bound convention in `appendix.md:23`: an inactive core making no payment has zero cost and receives nothing.

For Lemma A.2(i), `appendix.md:55–69`, the reduction to (A.4) is valid. The \(r=0\) cost term is exactly \(\ln(H/g_k)\), and replacing \(r+\kappa_k\) by \(r\) bounds the remaining terms from above.

The newly supplied argument for \(l\le n-1\) is complete:
\[
E(y)-\ln(y/n)
=(n-1)\ln(1+t/n)-t\sigma_n
\le t(1-1/n-\sigma_n)\le0.
\]
Here \(n\ge1\) automatically. Together with \(P(x\alpha)\le G(\alpha)\), this proves (A.4).

When \(l\ge n\), the case \(x\alpha\le1\) follows from \(P(x\alpha)=0\) and \(E(y)<0.06<G(\alpha)\). This also covers \(y<1\), where \(E(y)=0\).

When \(x\alpha>1\), the implication
\[
l>y-1
\quad\Longrightarrow\quad
y(1-x)>x(\alpha-1)>0
\]
justifies both \(x<1\) and the reciprocal inequality used in line 66. Every subsequent comparison there is valid for \(\alpha\ge2\). Finally,
\[
P(\alpha)-P(x\alpha)\ge\alpha(1-x)\ln2,
\]
because the entire interval lies above \(1\). Since \(P(\alpha)=G(\alpha)\), (A.4) follows.

These are **proved** statements; no computation is needed.

**2. Example 3, exclusion of other deficits: CORRECT.**

The argument in `appendix.md:155–159` accounts for every core.

The first two cores have rates at least \((b-1)/b>x\). Each subsequent \(A(0)\) has rate at least \(2(b-1)/b>x\). They are therefore inactive.

No \(B\)-core makes a payment: every later \(A(0)\) is inactive, while \(z\) is excluded as a receiver. Every \(A(0)\) makes zero payment because \(y_i=w_i\). Consequently all ordinary transfers in this example vanish.

For each remaining heavy core \(B(L)\),
\[
g_k\ge141,\qquad
\kappa_k\ge(a+L)\,141\,\frac{a-1}{b}>w_k+1.
\]
Putting \(K=\lfloor\kappa_k\rfloor-1\) gives \(K\ge\lfloor w_k\rfloor\) and
\[
\begin{aligned}
\mathrm{cost}_k
&\le\sum_{r\ge K+1}\ln^+(y_k/r)\\
&=G(y_k)-G_K(y_k)\\
&\le G(y_k)-G(w_k).
\end{aligned}
\]
Thus an active heavy core has no deficit. An inactive heavy core has zero cost and zero payments, so its assigned zero bound also suffices.

Therefore **only the 140 light cores can have a deficit**. There is no core strictly between \(z\) and \(m\), so \(\Delta_+=0\).

The accompanying claim \(C<P(j)\) is also proved by the stated coarse bound. Independently evaluating its rational quantities gives at most \(1862\) active heavy cores and
\[
C\le\frac{5958408047619}{2}
<
2559887201611504
=\frac{j-1}{2}
<P(j).
\]
The last strict inequality follows from
\[
j^j/j!\ge2^{j-1},\qquad \ln2>1/2.
\]

**3. Program arithmetic and numerical claims: CORRECT.**

The five input files were copied into the working folder and verified byte-identical to the submitted sources. I ran the complete `run_unequal.sh`; it finished with **exit status 0**. All six generated output files matched the submitted outputs byte for byte.

The arithmetic audit gives the following conclusions.

- **Exact rates:** `stars`, lines 115–123, uses rational reciprocal-degree sums and the correct occupied-to-unoccupied cut formula. `cost`, lines 102–109, forms exactly \(x/(\rho+r/d)\); its stopping comparison is integral.
- **Product enclosures:** `Pos.mul`, lines 29–37, rounds the lower endpoint down and the upper endpoint up, including during rescaling. The exponent update preserves the enclosed value.
- **Logarithm enclosures:** `Ln` addition, subtraction, signed scaling and positive-part operations, lines 49–60, preserve interval inclusion. Negative multipliers correctly exchange endpoints.
- **Series remainder:** `series`, lines 70–75, includes the powers \(t,t^3,\ldots,t^{89}\). At exit, `ph` bounds \(2^{128}t^{91}\), and
  \[
  \sum_{r\ge0}\frac{t^{91+2r}}{91+2r}
  \le\frac{t^{91}}{91(1-t^2)}
  \le\frac{9t^{91}}{8\cdot91}.
  \]
  This is exactly the outward-rounded remainder added by the code. The factor \(2\) for \(2\operatorname{artanh}(t)\) is included.
- **All-\(j\) test:** `all_j`, lines 153–169, constructs and sorts the rates using exact integers with a common denominator. Its successive product is
  \[
  \prod_{i=1}^j\frac{NA_{(i)}}i.
  \]
  Testing its lower enclosure against \(1\) certifies (II) for every indicated \(j\), without logarithms.

The reproduced **certified numerical enclosures** are:

| Example | Violated inequality | Margin: right side minus left side |
|---|---|---:|
| \(K_{2,14000}\) | (A.10) | \([-29.70211590,-29.70211589]\) |
| \(K_{2,48}\) | (A.8) | \([-0.08568096,-0.08568095]\) |
| \(K_{800,3200000}\) | (A.8) | \([-4982.83889094,-4982.83889093]\) |
| \(K_{2,30}\) | (A.7), (A.9) | \([-0.00309838,-0.00309837]\) |

For the fourth example, \(\Delta_-=0\) follows mathematically: the earlier \(A\)-core is covered by Proposition A.1, and the earlier \(B(0)\) is inactive and pays nothing. Thus the same negative margin refutes both inequalities.

The second and fourth margins also admit the exact checks
\[
e^{M_2}
=\frac{12995027412202837}{14157545545729024}<1,
\qquad
e^{M_4}
=\frac{416025}{417316}<1.
\]

Independent scratch calculations, importing no submitted module, reproduced all four margins numerically using rational cut weights and 65-digit log-gamma evaluation. These independent decimal calculations are **numerical corroboration**, not additional interval certificates. A separate direct construction from \(A(S)\) verified all 43 values of \(j\) in the fourth example using exact fractions.

The full runner additionally confirmed:

- (II) for every \(1\le j\le1{,}655{,}137\) in example 1;
- (II) for every \(1\le j\le2{,}208{,}050\) in example 2;
- \(C<P(j)\) at the specified \(j=N/2\) in example 3;
- (II) for all 43 values of \(j\) in example 4;
- the counterexample to replacing \(G(y_z)\) by \(P(y_z)\);
- zero failures in the 3,000 product/logarithm selftests and 400 sampled-order selftests;
- detection of all 400 perturbed-rate controls;
- all eight tested assertions becoming false in example-control mode.

**4. Open status and prior-review provenance: CORRECT, with a provenance update.**

The statements in `appendix.md:3` and `182–184` agree with ANS-550 and ANS-557:

- Proposition A.1 and Lemma A.2 survive for unequal sides.
- Proposition A.3 controls \(\mathrm{cost}_z+\Delta_+\).
- The displayed examples refute auxiliary sufficient inequalities.
- None refutes (II).
- The general unequal-side problem remains unresolved even for core-by-core orders.

The heuristic explanations in line 163 are explicitly labelled, and are not presented as proofs. The failed universal strengthening using \(P(y_z)\) correctly incorporates the counterexample from ANS-557.

The A.4 attribution was accurate for the earlier reports: they did not repeat that table. **This review did rerun the author’s table computation**, because it is included in the requested runner. The rerun reproduced all four rows, with zero undecided cases, and reproduced the 120 failing-or-undecided control cases. It also reran the exact checks on 156 graphs and 6,372 orders.

This is repetition of the author’s computations, not an independent reimplementation of the exhaustive A.4 search. Accordingly, replace the sentence at line 178,

> “The reviewer has not repeated this table.”

with wording such as:

> “The table was computed by the author. The confirmation review reran the supplied programs and reproduced their outputs; it did not independently reimplement the exhaustive search.”

The “have not been reviewed” sentence at line 3 should likewise be updated when this report is incorporated.

**Execution record.** The retained supplementary files are `independent_check.py`, `independent_check.out`, and the copied runner’s logs and outputs under the working folder. No novelty claim or external priority search was made.

The operating system rejected the requested `nice` priority adjustment with `Operation not permitted`. The invoked runner nevertheless continued automatically and completed; no retry or workaround was used.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of Appendix A of [AMR-2026-043](../papers/colonization-balanced-bipartite-core-by-core/paper.md), version 2, before it was put into the paper. Line $k$ of `appendix.md` is line $k+332$ of `paper.md`. After the report only two places of the appendix were changed: the sentences about the reviews at its beginning, and the sentence about the table in Section A.4, for which the wording of the report is used. The references to the appendix in the rest of the paper, the status note and the README were also written or changed after the report. These changes were not reviewed. The programs and their outputs were not changed. The programs and logs written for the review are not included. The request number was removed, one word was left out in two places, and the word “frozen” was replaced; nothing else was changed. SHA-256 of the original report: `387691eee91536cff907118c45cdd8a299c9613f01ca0c082a7d246b9bf51b89`.
