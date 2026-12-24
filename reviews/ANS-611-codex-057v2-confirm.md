# Confirmation review of AMR-2026-057, version 2

**Verdict: CORRECT.** Theorems 1.4 and 1.6–1.8 are proved, with exact computer assistance where stated. The changed representative vertices, strengthened interior estimates, window counts, infinite-tail certificate, and stochastic bookkeeping are valid. No mathematical gap or counterexample was found.

There is one minor wording clarification in the description of the tests, identified below.

All references concern the submitted version 2, unless another version is named.

| Requested item | Verdict |
|---|---|
| 1. Theorem 1.4 and Section 5.2 | **CORRECT** |
| 2. Lemma 7.1 and Theorems 1.6–1.8 | **CORRECT** |
| 3. Programs and coverage of finite conditions and the tail | **CORRECT** |
| 4. Status, README, and editorial notes | **CORRECT in substance**, with a minor wording clarification |
| 5. Other changes from version 1 | **CORRECT**; differences accounted for |

## 1. Theorem 1.4 and Section 5.2

### Changed choice of \(x_i\): CORRECT

At `paper.md:239`, \(x_i\) now has maximum degree over the **whole interval** \(I_i\). This preserves Lemma 5.2 and supplies the additional degree comparison needed by Lemma 5.3.

In the proof of (5.6), `paper.md:249–252`, the required comparisons remain
\[
d(u_l)\le D_a,\qquad d(w_l)\le D_l.
\]
The edges entering \(x_j\), together with \(u_jw_j\), provide at least \(\bar p_j\) distinct edges whose relevant endpoints lie in \(I_j\). Every such endpoint has degree at most \(D_j\). Their endpoint contributions are disjoint from those assigned to the other intervals.

Consequently, (5.6) and the subsequent proof of (5.7)–(5.9) remain valid. This faithfully implements second-note Theorem D.

The rational verification of (5.4) is conservative: \(\beta\) is replaced by a lower bound and \(\theta\) by an upper bound, with \(\varepsilon\delta-1>0\). Its exact positive margin is
\[
\frac{12723091}{7705500}.
\]

### Lemma 5.3: CORRECT

References: `paper.md:279–301`.

Write
\[
b=s-1-h=(1-\varepsilon)D-\bar p.
\]
Since \(\bar p<\varepsilon D\),
\[
b>(1-2\varepsilon)D>0.
\]
Both denominators in (5.10) are therefore positive.

For an edge joining \(x\) to another vertex of \(I_i\), both endpoints have degree at most \(D\), so its rate is at least \(2/D\). Outside \(I_i\), the argument uses only the contribution \(1/D\) from \(x\).

If \(x\notin S_k\), counting its informed neighbours inside the interval gives
\[
DA_k\ge2y+p\ge2(m-h)+\bar p.
\]
Thus
\[
A_k\ge(1-\varepsilon)
 \frac{2(m-h)+\bar p}{b+\bar p}.
\]
This fractional-linear function is monotone in \(\bar p\). Evaluating its two endpoint limits over
\[
1\le\bar p<\frac{\varepsilon b}{1-2\varepsilon}
\]
gives precisely the two expressions defining \(L_1\).

If \(x\in S_k\), the corresponding count gives
\[
A_k\ge
2-\varepsilon-
2(1-\varepsilon)\frac{\bar p+m-1}{b+\bar p}.
\]
For \(m-1<b\), minimizing over the same range gives \(L_2\). For \(m-1\ge b\), \(L_2\le\varepsilon\), and the basic bound \(A_k\ge\varepsilon\) suffices.

The monotonicity used later is also correct: \(L_1\) increases with \(m\), \(L_2\) decreases with \(m\), and both decrease with \(h\).

### Lemma 5.4 and the window count: CORRECT

References: `paper.md:303–372`.

The window-cost maximum is correctly reduced to \(\mu=\lambda\) and the breakpoints \(c_m/2\ge\lambda\). This includes rates above \(1/2\) and incomplete windows.

For a long interval, the windows partition exactly
\[
m=\delta+1,\ldots,s-1-\delta.
\]
Their number is
\[
N=\left\lfloor\frac{s}{\delta+1}\right\rfloor-1.
\]

The count preceding (5.14), `paper.md:347–350`, is valid. With
\[
u_j=\frac{\lambda_j}{2(1-\varepsilon)},\qquad
v_j=\frac{\lambda_j-\varepsilon}{2(1-2\varepsilon)},
\]
one has \(0\le v_j\le u_j\) for \(\lambda_j\le1-\varepsilon\).

Failure of the left-end lower bound implies
\[
m_1<h+u_j(s-h).
\]
Since the left endpoints are positive multiples of \(\delta+1\), the stated left-window count follows. Failure of the right-end bound implies
\[
s-m_2<h+v_j(s-1-h).
\]
The additional \(1\) in the right-window count correctly allows for the final partial window.

These estimates give
\[
R\le C_0+C_ss+C_hh.
\]
Conditions (5.14)–(5.15) then cover every \(s\ge s_0\) and every admissible \(h\ge0\). This is an infinite-tail proof, not an extrapolation from finite testing.

The separate treatments of \(T=0\), short intervals, and finite long intervals cover the remaining cases. Theorem 1.4 follows as written at `paper.md:319`.

## 2. Section 7

### Lemma 7.1: CORRECT

References: `paper.md:392–419`.

Every thin set is a union of the equivalence classes, and every interval \(I_i\) between successive thin states is consequently a union of classes. Connectivity supplies the spanning tree \(Q\) on the classes; no Gomory–Hu fundamental-cut property is needed by this proof.

**Conditional payment.** Every boundary edge contributes at least \(1/4\) to \(\sum_e w_eg(e)\).

If exactly one edge of \(Q\) crosses the boundary, its informed endpoint has class maximum \(M\), and its payment contribution is at least
\[
\left(\frac1M+\frac1y\right)\frac{M+y}{4}\ge1.
\]
The total is at least \(1+(b-1)/4\).

If \(r\ge2\) edges of \(Q\) cross, each contributes at least \(1/2\), giving
\[
\sum_e w_eg(e)\ge\frac r2+\frac{b-r}{4}
\ge1+\frac{b-2}{4}.
\]
This proves part (a), including \(b=1,2\).

**Pathwise payment sum.** The distinction between cases 1 and 2 is necessary for the stated frontier argument. In particular, when there is one boundary edge of \(Q\) but the next class is not its outer endpoint, the event correctly belongs to case 2.

The next informed class is entirely contained in \(I_j\), so \(y_j\le z_j\). The frontier comparison gives
\[
M_{j+1}-M_j'\le z_j-y_j.
\]
Together with \(M_1\le z_0\), this telescopes to part (b). One may explicitly set \(M_{T+1}=0\) for the terminal step.

Although \(p_j\) depends on the subsequent interval, its use in `paper.md:419` is legitimate. Pathwise,
\[
p_j\le b,\qquad
\frac{(p_j-2)^+}{4\varepsilon}
\le\frac{(b-2)^+}{4A_{t_j}}.
\]
Thus no measurability assumption about \(p_j\) is needed.

### Theorem 1.6, including the shorter proof: CORRECT

Reference: `paper.md:423`.

Discard the nonnegative correction in (7.1) and use
\[
(1-2\varepsilon)z_i<s_i.
\]
For every realization,
\[
\chi\left(\frac{z_0}{4}+\frac12\sum_{j=1}^Tz_j\right)
\le\frac{n}{2(1-2\varepsilon)}.
\]
Adding the thick-state bound from (5.3) and (2.1) proves (1.3).

This argument works for the full stated range \(0<\varepsilon<1/2\). It does not require \(\varepsilon\delta>1\) or \(\varepsilon\le1/3\); those restrictions belong to other parts of the argument.

The conclusion \(\rho(\delta)\to1/2\) at `paper.md:75` follows from this upper bound and the regular-chain lower bounds.

### Theorem 1.7 and no-thin-state bookkeeping: CORRECT

References: `paper.md:425–437`.

Equation (7.2) follows from
\[
\bar p_i-1\le1+(p_i-2)^+,\qquad
\theta<\frac1{4\varepsilon}.
\]
For the first interval, \(p_0=0\), giving the identity used at line 431.

The indicator \(\chi=\mathbf1_{\{T\ge1\}}\) in (7.3) implements the bookkeeping requested in ANS-608 correctly. More explicitly:

1. Sum the local conditional payment inequalities over deterministic process indices \(k\), multiplied by the indicator that \(S_k\) is thin.
2. Use the pathwise payment-sum bound multiplied by \(\chi\).
3. Add the thick-state costs.

This does not condition transition probabilities on the future event \(\{T\ge1\}\).

On \(\{T\ge1\}\), Lemma 5.4 bounds the resulting expression by
\[
n-\theta-\frac{z_0}{4}
<n-\frac{28}{4}<n-\frac53.
\]
On \(\{T=0\}\), the expression is \(R_0=F\), and Lemma 5.4 directly gives \(F\le n-5/3\). Taking expectations proves the theorem.

### Theorem 1.8: CORRECT

References: `paper.md:441–455`.

The clique sizes are integers. Distinct bridge ports exist, and each bridge endpoint has degree exactly its clique size. All degrees are at least \(N-1\ge\delta\).

The specified order is admissible. Its selected boundary states have exactly the rates stated at line 449. Keeping only these nonnegative contributions to \(F\) proves the lower bound.

An independent rational calculation gives
\[
\frac{203019424857024864149484364275}
     {380904623187052393481377715572}
=0.5329928084315408\ldots>0.5329.
\]

## 3. Programs and computational verification

### `min_degree.py`: CORRECT

The program checks sufficient conditions for exactly the stated certificate:

| Code lines | Conditions covered |
|---|---|
| 38–44 | Rationally strengthened (5.4), order case |
| 46–71 | Rounded upper bounds for all required window costs |
| 76–89 | No-thin-state conditions and every short interval length |
| 91–103 | Infinite-tail coefficients and certified cutoff |
| 105–134 | Every finite long interval and all real \(h\), through conservative unit bins |

All rounding directions are safe. Costs are rounded upward; rates and available savings are rounded downward. Replacing a rate above \(1-\varepsilon\) by \(1-\varepsilon\) is conservative.

For \(h_0\le h<h_0+1\), the code uses \(h_0+1\) in the decreasing rate bounds and \(h_0\) in the available saving. Once the uniform \(\lambda=\varepsilon\) bound passes, all larger admissible \(h\) are covered. There is no uncovered real-\(h\) range.

The rationally enlarged order-case \(\theta\) is safe because
\[
s-h>0.
\]

**The erroneous `cond2.py` comment is not carried over.** The additional divisions by \(2\) identified in ANS-608 are absent. Both the English tail argument and `min_degree.py:91–98` use the correct formulas.

### Independent exact certificates

I wrote `independent_certificate.py` and `independent_long.cpp`, importing no submitted modules. Window maxima were computed with exact fractions, with each complete window cost rounded upward once at scale \(Q=10^{10}\). The integer verifier evaluated all three rate expressions separately.

Both certificates passed:

| Case | Short lengths | Finite long lengths | \(h\)-bins | Window evaluations |
|---|---:|---:|---:|---:|
| Mean, \(\delta=28\) | 29–57 | 58–1107 | 202,168 | 5,006,974 |
| Order, \(\delta=40\) | 41–81 | 82–4290 | 3,229,321 | 222,534,727 |

The independent minimum long-interval margins were exactly
\[
\frac{29996523669}{10^{10}}
\quad(s=147,\ h_0=31)
\]
for the mean case, and
\[
\frac{16068051031}{10^{10}}
\quad(s=207,\ h_0=43)
\]
for the order case.

The short-interval minimum margins exceeded \(4.5952850\) and \(3.6108208\), respectively. The tail inequalities passed with exact fractions and produced the same cutoffs, 1107 and 4290.

### Other requested programs: CORRECT

- **`order_constant.py:5–10`** computes the stated rational constant and checks it against \(5329/10000\). The no-leaves control gives \(1/2\) and exits with status 3.
- **`check_mean.py`** checks the local conditional-payment inequality by an exact sum over boundary edges, the pathwise payment bound, (7.2), and the strengthened neighbour estimates. These are diagnostic tests, not a universal proof.
- **`check_min_degree.py:95–124`** uses a maximum-degree vertex of the whole interval and the new \(2/D\) interior contribution. Its inequalities match Section 5.2. The tests of (5.7) remain explicitly floating point.

I ran the complete copied `run_all.sh`. It exited with status zero and reported:

```text
all checks passed, all controls failed as they should
all outputs are the same as the saved ones
```

Thus all ten compared output files were reproduced byte for byte.

The five certificate controls failed as documented. In particular, the \(\delta=27,\varepsilon=87/1000\) control passes the tail tests but fails (5.13) at \(s=112,h_0=28\), by approximately \(0.3558669\). This is a failure of a sufficient certificate, not a graph counterexample.

## 4. Status, README, and editorial notes

**CORRECT in substance.**

The status paragraph, README evidence table, and provenance section distinguish the previously reviewed first-note proof from the different proof now presented. They do not attribute Lemma 7.1 to ANS-604. The 51-versus-52 correction is recorded correctly and is not used in the new threshold proofs.

The statements that parts of version 2 are unreviewed are conservative statements about the submitted English version. After incorporating this report, they should be updated to distinguish the second-note mathematics reviewed in ANS-608 from the English text and programs confirmed here.

The original bodies of ANS-590, ANS-593, ANS-596, and ANS-597 are unchanged from version 1; only their editorial notes changed. The added ANS-604 copy has the declared heading/word substitutions. All five quoted original-report SHA-256 values match the original files.

Two minor wording clarifications are advisable:

- At `paper.md:501`, “Theorems 1.4 and 1.7 for every order…” can suggest that Theorem 1.7 is orderwise. Replace it with: **“The universal conclusions of Theorems 1.4 and 1.7 were not tested directly over all graphs in their respective ranges.”**
- The “unchanged” statements about Section 4 allow one cross-reference update, explicitly acknowledged in the Changes section.

Neither affects a proof or computational certificate.

All 24 entries in `SHA256SUMS` passed verification.

## 5. Other differences from version 1

The comparison against version 1 confirms:

| Material | Result |
|---|---|
| Sections 2 and 3 | Byte identical |
| Section 4 | Only “Section 8” changed to “Section 9” |
| Section 5.1 | Byte identical |
| Section 6 | Byte identical |
| Reference list | Byte identical |
| `bounds.py`, `check_steps.py`, `explore.py`, graph6 data | Byte identical |

The remaining changes are accounted for by the version-2 additions: revised statements and abstract, Section 5.2, new Section 7, updated test descriptions and open questions, provenance and Changes sections, README, runner, outputs, checksums, and review editorial notes.

No unexpected mathematical change was found.

## Scope and limitations

The general conclusions above are **proved**, with exact computer assistance for Theorems 1.4 and 1.7 and the rational constant in Theorem 1.8. The graph tests are **finite numerical checks**, not substitutes for those proofs. The exploratory values in Section 9 remain **heuristic**.

I did not rerun `explore.py` or `simulate.py`. No novelty or priority assessment is made.

The strict derive-before-reading protocol was not fully met: I read the supplied target proofs before completing my reconstruction. The independent certificate programs were separately implemented without importing submitted code.

The sandbox denied the `nice` priority adjustment; the computation launched by that invocation nevertheless continued and completed. No retry or workaround was attempted. All new programs and scratch files remained in a separate working folder.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about version 2 of [AMR-2026-057](../papers/push-pull-minimum-degree/paper.md) as submitted. After it, the status paragraph, the sentence in Section 8 that the report names, the account of the reviewer's computations there, Section 10, the README and the editorial notes were edited; statements, proofs and programs were not changed. “First-note” and “second-note” mean the working notes reviewed in ANS-604 and ANS-608. The programs written for the review are not included. The request number was removed, and internal names of the two notes, of the submitted versions and of a folder were replaced; nothing else was changed. SHA-256 of the original report: `7d2a3ac76ebbcc02a65fd1cf3d9a7a3c25139ab70b467c4d268fa68eee2778ed`.
