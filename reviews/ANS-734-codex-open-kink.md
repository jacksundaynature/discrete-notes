# ANS-734: Partial results for the remaining kink-overlap cases

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is not a review, but an attempt of Codex at the classes that Corollary 6 of version 2 of [AMR-2026-078](../papers/subtraction-games-kink-overlaps/paper.md) leaves open. The "supplied report" is a draft of version 2, and line numbers refer to it. Inequality (1) is Theorem 7 of version 3, (5) and (7) are Lemma 4.1, the conditions after (6) and (8) and condition (2) are Corollary 8, and the second uniform consequence is in Corollary 9. Claude read these proofs again and tested the statements with the program of the paper. The programs and logs of Codex are not included. In this copy the request number in the title is replaced; nothing else was changed. SHA-256 of the original report: `41c99cfe6d5b5178dd5794938d610fa13a62b8aa39dec4b0ba3e32e0c0a721cb`.

**PROVED — partial result.** Relative to the height theorem and cycle lemmas in the supplied report, I obtain explicit sufficient conditions for both remaining families:

\[
\boxed{\begin{aligned}
\text{(iii)}\quad &(q+2)r\ge\delta
    &&\Longrightarrow\quad \Delta\le\Lambda,\\
\text{(iv)}\quad &qs+2\min(s,\beta)\ge\delta,\qquad s=h-r
    &&\Longrightarrow\quad \Delta\le\Lambda.
\end{aligned}}
\]

A weaker condition sufficient for the desired stabilization of the period is

\[
\boxed{2L_0\ge\delta-2.}
\]

Consequently, stabilization for every residue class holds whenever
\[
q\ge \left\lceil\frac{\delta}{2}\right\rceil-2;
\]
in particular, it holds whenever \(\delta\le4\).

**CONJECTURED — unresolved remainder.** I did not prove either family in full. The general assertion \(\Delta\le\Lambda\), and the general applicability of Corollary 4, remain unproved outside the sufficient conditions below.

**PROVED — dependencies.** The arguments use Theorem 2, Lemma 2.5, the forward/backward description, and reduction (D) of the supplied `paper.md`. Relevant locations are lines 37–45, 158–160, 188, 208–215, and 226. These are deductions from the supplied results; they do not constitute a fresh audit of their earlier dependencies.

**PROVED — notation.** Write
\[
b=2aq+\beta,\qquad h=a+b,\qquad \delta=|\beta-a|.
\]
Throughout the arguments concerning survivors, the class is not of type (H), \(\kappa>0\), and its final sign is \(\sigma=-1\). Let
\[
P=\#\{x\in K_0:s_0(x)=+1\}.
\]
For cycles containing survivors, put
\[
I=\sum_C I(C),\qquad I_{\max}=\max_C I(C).
\]

**PROVED — a general counting bound.** Set
\[
B_*=\min\left(P,\frac{\delta+\kappa}{2}\right).
\]
Then
\[
\boxed{\Delta\le\Lambda-L_0+B_*.} \tag{1}
\]

To prove this, let a surviving cycle initially contain \(m_C\) kinks, comprising \(F_C\) forward and \(B_C\) backward kinks, and eventually contain \(\kappa_C\) survivors. Every deleted pair contains one forward and one backward kink, including the nested deletions described in the report. Therefore
\[
F_C-B_C=\kappa_C,\qquad
F_C+B_C=m_C,
\]
and hence
\[
F_C=\frac{m_C+\kappa_C}{2}
\le\frac{\delta+\kappa}{2}.
\]
For \(\sigma=-1\), every forward kink counted by \(F_1(C)\) has initial sign \(+1\). Thus
\[
F_1(C)\le\min(P,F_C)\le B_*.
\]
The supplied Theorem 2 gives, for every survivor \(x\) of \(C\),
\[
2U(x)\le I(C)+F_1(C)
\le\Lambda-L_0+B_*.
\]
Now use
\[
\Delta=2(\max U-\min U)\le2\max U.
\]
This proves (1).

**PROVED — consequences of (1).** Each of the following is sufficient:

\[
\begin{array}{c|c}
\text{Condition}&\text{Conclusion}\\ \hline
B_*\le L_0&\Delta\le\Lambda\\[2mm]
B_*\le L_0+\kappa/2+1&
\Delta\le\Lambda+\kappa/2+1
\end{array}
\]

The second conclusion is precisely the inequality required by reduction (D). Since \(B_*\le(\delta+\kappa)/2\), the condition
\[
2L_0\ge\delta-2 \tag{2}
\]
is sufficient for (D), independently of the survivor count.

**PROVED — an additional bound using reversed lengths.** For every surviving cycle,
\[
F_1(C)\le I(C).
\]
Indeed, each forward kink of value \(1\) is followed by a reversed In segment, by Lemma 3.1. These segments are distinct and each has positive integer length. Consequently,
\[
M(x)\le I(C)+F_1(C)\le2I(C),
\]
so
\[
\boxed{\Delta\le2I_{\max}.} \tag{3}
\]
The report also establishes \(I\le\Lambda-L_0\). Therefore
\[
\boxed{2I_{\max}\le L_0+I
\quad\Longrightarrow\quad
\Delta\le\Lambda.} \tag{4}
\]
In particular, if at least two cycles contain survivors and all their reversed lengths \(I(C)\) are equal, then
\[
\Delta\le I\le\Lambda-L_0.
\]

**PROVED — exact initial counts in family (iii).** Suppose
\[
\beta\ge a,\qquad 0<r<\delta=\beta-a.
\]
Then
\[
\boxed{L_0=(q+1)r,\qquad P=\delta-r.} \tag{5}
\]

The initial losing set, in ordinary residue coordinates, is
\[
Y_0=\bigcup_{j=0}^{q}[2aj,\,2aj+a),
\]
where the intervals contain integers. Every interval has length \(a\), and every intervening cyclic gap has length at least \(a\). Since \(r<\delta<a\), translating by \(r\) produces exactly \(r\) points outside \(Y_0\) from each interval. Hence \(L_0=(q+1)r\).

Also,
\[
K_0=[(2q+1)a,\,(2q+1)a+\delta).
\]
Its first \(\delta-r\) kinks are overlaps and have sign \(+1\). The remaining \(r\) kinks have \(x+r\in[b,b+r)\), which is disjoint from \(Y_0\), so their signs are \(-1\). This proves the formula for \(P\).

Substituting \(P\) into (1) gives
\[
\boxed{\Delta\le\Lambda+\delta-(q+2)r.} \tag{6}
\]
Thus \((q+2)r\ge\delta\) proves \(\Delta\le\Lambda\) throughout this portion of family (iii).

**PROVED — exact initial counts in family (iv).** Suppose
\[
\beta<a,\qquad 0<s=h-r<\delta=a-\beta.
\]
Then
\[
\boxed{L_0=qs+\min(s,\beta),\qquad
P=\delta-\min(s,\beta).} \tag{7}
\]

Here \(q\ge1\). Moreover, \(\beta=0\) would force \(a=1\) by coprimality, leaving no integer \(s\) in the required range. Thus \(\beta\ge1\).

The initial losing set is
\[
Y_0=
\left(\bigcup_{j=0}^{q-1}[2aj,\,2aj+a)\right)
\cup[2aq,\,2aq+\beta).
\]
Its cyclic gaps have length \(a>s\). Translating by \(-s\) contributes \(s\) new points from each full interval and \(\min(s,\beta)\) from the final interval. This proves the formula for \(L_0\).

The initial kink interval is
\[
K_0=[2aq-\delta,\,2aq).
\]
The last \(\delta-s\) kinks are overlaps and have sign \(+1\). Write a non-overlap as
\[
x=2aq-\delta+i,\qquad 0\le i<s.
\]
Then
\[
(x-s)\bmod2a=a+\beta-s+i.
\]
By the initial-row formula, its sign is \(+1\) exactly when \(i<s-\beta\). Hence exactly \(\min(s,\beta)\) of these non-overlaps have sign \(-1\). This proves the formula for \(P\).

Substitution into (1) gives
\[
\boxed{\Delta\le
\Lambda+\delta-qs-2\min(s,\beta).} \tag{8}
\]
Thus \(qs+2\min(s,\beta)\ge\delta\) proves \(\Delta\le\Lambda\) throughout this portion of family (iv).

**PROVED — uniform consequences for fixed \(a,b\).** Combining these results with Corollary 6 of the supplied report yields:

1. If
   \[
   q\ge\delta-2,
   \]
   then \(\Delta\le\Lambda\) for every non-(H) class with survivors.

2. If
   \[
   q\ge\left\lceil\frac{\delta}{2}\right\rceil-2,
   \]
   then the least-period type is stable for every residue class whenever
   \[
   c\ge N_1=\frac{(b-a)(a+b+1)}2+a+b.
   \]

For the first assertion, in family (iii),
\[
(q+2)r\ge q+2\ge\delta.
\]
In family (iv),
\[
qs+2\min(s,\beta)\ge q+2\ge\delta.
\]
All other classes are covered by the supplied results.

For the second assertion, both remaining families satisfy \(L_0\ge q+1\), by (5) and (7). Hence
\[
2L_0\ge2(q+1)\ge\delta-2,
\]
so (2) applies. Classes of type (H), classes without survivors, and the cases already settled by Corollary 6 are covered by the supplied reductions.

In particular, \(q\ge0\) makes the second condition automatic for \(\delta\le4\).

**COMPUTED — independent verification through \(a+b=160\).** I wrote `independent.cpp` directly from the outcome recurrence
\[
z(n)=1
\iff
z(n-a)=z(n-b)=z(n-C)=0,
\]
with unavailable moves omitted. It uses
\[
C=(3h+7)h+r,
\]
extracts rows, tracks kink identities and displacements, and stops at a stationary row or a row with uniform signs and no adjacent kinks. It does not invoke the supplied checker.

The final run terminated with exit code \(0\) and reported:

```text
PASS bound=160 bands=43535 open=8562
```

It checked both initial-count formulas throughout the 43,535 residue-band cases. For all 8,562 cases with final sign \(-1\) and \(\kappa\ge2\), it checked (1) and \(\Delta\le\Lambda\), without a failure.

**COMPUTED — coverage of the sufficient conditions.** The following counts concern those 8,562 cases only. “Combined stabilization” means either \(B_*\le L_0+\kappa/2+1\) or condition (4).

| Family | Cases | \(P\le L_0\) | \(B_*\le L_0\) | \(B_*\le L_0\) or (4) | Combined stabilization |
|---|---:|---:|---:|---:|---:|
| (iii) | 6,389 | 5,250 | 5,282 | 5,710 | 5,872 |
| (iv) | 2,173 | 1,886 | 2,017 | 2,088 | 2,127 |
| Total | 8,562 | 7,136 | 7,299 | 7,798 | 7,999 |

**COMPUTED — remaining limitation.** For example, \((a,b,r)=(23,37,2)\) has
\[
\delta=14,\quad \kappa=2,\quad L_0=2,\quad
\Lambda=26,\quad \Delta=4.
\]
Here \(B_*=8\), so (1) gives only \(\Delta\le32\), whereas (D) requires \(\Delta\le28\). This example satisfies the conjecture, but the counting estimate alone does not establish it.

**COMPUTED — reproducibility and resources.** The working folder contains `independent.cpp`, `explore.py`, `summarize.py`, the recurrence output `independent-160.tsv`, the successful-run log, and `summary-160.json`. The recurrence program restricts its bound to \(160\) and reserves less than 14 MB for its main array. An attempted `/usr/bin/time -l` profile encountered a permission error while reading `kern.clockrate`; that profiling attempt was stopped. The successful verification was run directly, and no measured peak-RSS claim is made.

**COMPUTED — literature search record.** The record timestamp, read after the searches, was **2026-12-26 10:21:28 JST**. The exact 20 queries are preserved in `search-log.md`. They included searches for three-move periods, kink overlaps and heights, the report’s exact title fragment, Zhang’s paper, and searches restricted to arXiv-related results, OEIS pages, `the-omega-institute/trureturing`, and Left to Solve pull requests. The repository-restricted searches were inconclusive and frequently returned irrelevant results. No MathOverflow, Stack Exchange, or `oeis.org/search` endpoint was fetched.

**PROVED in the cited sources — related results, not independently re-audited here.**

- Ho studies periodicity and expansion sets for three-element subtraction sets and gives classifications in several cases. This provides relevant background rather than the requested kink bound. [Ho, *On the expansion of three-element subtraction sets*](https://arxiv.org/abs/1202.2986).
- Zhang studies eventual linear dependence on a varying added move and proves the piecewise-linearity conjecture for several classes of fixed subtraction sets. The author-hosted version states the remaining general conjecture explicitly. [Zhang, *On the linearity of the periods of subtraction games*](https://zhangshenxing.github.io/publications/Zhang2024tcs%20On%20the%20linearity%20of%20the%20periods%20of%20subtraction%20games.pdf).
- Manabe’s latest version classifies pure periodicity and determines least periods in the purely periodic cases. It explicitly leaves general positive-preperiod eventual periods undetermined. [Manabe, version 3](https://arxiv.org/abs/2609.05358v3).
- Low proves equality of the least eventual outcome and Grundy periods for subtraction games with at most three moves. This supports the outcome-to-Grundy transfer used by the supplied report. [Low, *Equality of Outcome and Grundy Periods in Three-Move Subtraction Games*](https://arxiv.org/abs/2612.36820).

**COMPUTED — search conclusion.** A general proof of the remaining kink inequality was **not found in searched literature**. No novelty is claimed for the deductions above.

**CONJECTURED — outstanding statement.** Neither family (iii) nor family (iv) is completely resolved here. The remaining task is to control the initial heights more sharply when the explicit sign-count and reversed-length bounds above are insufficient.
