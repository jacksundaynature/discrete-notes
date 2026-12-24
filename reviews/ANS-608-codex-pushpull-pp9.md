# Referee report

**Verdict: Theorems C and D are PROVED, with exact finite computations.** Lemmas 1 and 2 are correct. The finite checks cover the required interval lengths and all admissible real values of \(h\), including the infinite tail.

I found one incorrect explanatory comment in `cond2.py`; the executed formulas are correct. Below I also make explicit the stochastic bookkeeping needed when there are no thin states.

References to `NOTE.md` and programs concern the submitted versions. References to the published paper concern AMR-2026-057.

| Item | Verdict | References |
|---|---|---|
| Interval setup and \(h_i\ge0\) | **PROVED** | `NOTE.md:10–11` |
| Lemma 1(a), conditional payment | **PROVED** | `NOTE.md:15–18` |
| Lemma 1(b), including its two cases | **PROVED** | `NOTE.md:19` |
| Lemma 1(c) and conversion to interval charges | **PROVED** | `NOTE.md:20–24` |
| Alternative proof of the first note Theorem A | **PROVED**, with a scope clarification below | `NOTE.md:26` |
| Lemma 2, including the \(2/D\) count | **PROVED** | `NOTE.md:29–36` |
| Finite and infinite-tail certificates | **PROVED** | `NOTE.md:38–43`; `cond2.py:10–52` |
| Transfer of the orderwise proof | **PROVED** | `NOTE.md:48–49`; `orderF.py:3–5` |
| Tail comment containing an additional `/2` | **WRONG, comment only** | `cond2.py:31` |

**1. Lemma 1(a): PROVED.**

At a thin state, every boundary edge has its informed endpoint in some class \(C\) and its uninformed endpoint in a different class \(C'\). Writing \(y=D_{C'}\), its rate satisfies
\[
w_e\ge \frac1{D_C}+\frac1y.
\]
Every payment in the definition is at least \(y/4\), so every boundary edge contributes at least \(1/4\) to \(\sum_e w_eg(e)\).

If \(r=1\), the unique boundary edge of \(Q\) has \(D_C=M\). Its contribution is at least
\[
\left(\frac1M+\frac1y\right)\frac{M+y}{4}\ge1.
\]
Thus the total is at least \(1+(b-1)/4\), which is sufficient.

If \(r\ge2\), a boundary edge of \(Q\) contributes at least \(1/2\): for \(y\le M\), use \(g=y/2\); for \(y>M\), its contribution is actually at least \(1\). Consequently,
\[
\sum_e w_eg(e)\ge \frac r2+\frac{b-r}{4}
\ge\frac{b+2}{4}.
\]
Dividing by \(A(S)\) proves the stated conditional expectation, including the cases \(b=1,2\).

**2. Lemma 1(b): PROVED. The distinction between cases 1 and 2 supports the stated telescoping argument.**

Let \(C'_j\) be the class of the next informed vertex. Since the next thin state is a union of whole classes, \(C'_j\) lies entirely in \(I_j\). Hence
\[
y_j=D_{C'_j}\le z_j.
\]

In case 1, adding \(C'_j\) removes the only edge of \(Q\) crossing the old class boundary. Thus an old informed class cannot remain on the frontier unless its new frontier neighbour belongs to a class added during \(I_j\). The frontier maximum at the next thin state is therefore at most \(z_j\).

In case 2, any class on that next frontier either was already on the old frontier or was added during \(I_j\). Thus its maximum is at most \(\max(M_j,z_j)\).

These facts give precisely
\[
M_{j+1}\le\max(\widehat M_j,z_j),\qquad
M_{j+1}-\widehat M_j\le z_j-y_j.
\]
The second inequality uses both \(\widehat M_j\ge y_j\) and \(z_j\ge y_j\).

For a fully explicit terminal convention, set \(M_{T+1}=0\). Also \(M_1\le z_0\). Since
\[
g_j=\frac{y_j}{2}+\frac{M_j-\widehat M_j}{4},
\]
telescoping yields
\[
\begin{aligned}
\sum_{j=1}^Tg_j
&\le \frac{z_0}{4}
 +\sum_{j=1}^T\left(\frac{y_j}{2}+\frac{z_j-y_j}{4}\right)\\
&\le \frac{z_0}{4}+\frac12\sum_{j=1}^Tz_j.
\end{aligned}
\]

In particular, when \(r=1\) but the next class is **not** the outside endpoint of that unique \(Q\)-edge, the old frontier need not disappear. Assigning that event to case 2 is exactly what makes this proof valid.

This does not establish that the alternative payment mentioned in `NOTE.md:53` is false. The note correctly refrains from making that claim.

**3. Lemma 1(c), interval charges, and Theorem C: PROVED.**

Although \(p_j\) depends on the subsequent interval, the comparison in `NOTE.md:20` is pathwise:
\[
p_j\le b,\qquad
\frac{(p_j-2)^+}{4\varepsilon}
\le \frac{(b-2)^+}{4A_{t_j}}.
\]
No measurability assumption about \(p_j\) is needed.

With \(\theta=1/[2(1-\varepsilon)]\), the conversion in line 22 is correct. The condition \(\varepsilon\le1/3\) is exactly what ensures
\[
\theta\le\frac1{4\varepsilon}.
\]
For \(i=0\), \(p_0=0\) gives the useful identity
\[
\frac{z_0}{4}=\theta(s_0-h_0)-\frac{z_0}{4}.
\]

Here is explicit bookkeeping for the random event \(B=\{T\ge1\}\). Sum the local conditional payment inequalities over thin states. Both the thin-state charges and the payments vanish on \(B^c\), so the pathwise bound from Lemma 1(b) may be used multiplied by \(\mathbf1_B\). There is no need to condition transition probabilities on the future event \(B\).

On \(B\), the resulting upper bound, including the thick-state costs, is
\[
\begin{aligned}
\sum_iR_i+\frac{z_0}{4}
+\sum_{j=1}^T
 \left(\frac{z_j}{2}-\frac{(p_j-2)^+}{4\varepsilon}\right)
&\le
\sum_{i=0}^T\bigl[\theta(s_i-h_i)+\theta+R_i\bigr]
-\theta-\frac{z_0}{4}\\
&\le n-\theta-\frac{z_0}{4}.
\end{aligned}
\]
For \(z_0\ge\delta\ge5\), the saving is at least \(5/3\). On \(B^c\), the separately verified no-thin-state conditions give \(R_0\le n-5/3\). Taking expectations proves Theorem C.

Thus the different treatments of \(T=0\) and \(T\ge1\) are legitimate; the indicator argument above makes the justification explicit.

**4. Alternative proof of the first note Theorem A: PROVED.**

Discarding the nonnegative correction in Lemma 1 and using
\[
(1-2\varepsilon)z_i<s_i
\]
gives
\[
\mathbb E\sum_{\text{thin }k}\frac1{A_k}
\le \frac{n}{2(1-2\varepsilon)}.
\]
Adding the published thick-state estimate gives the first note Theorem A without a Gomory–Hu tree.

There is a scope clarification: the first note allows every \(0<\varepsilon<1/2\), whereas this section initially assumes \(\varepsilon\le1/3\) and \(\varepsilon\delta>1\). Neither extra restriction is used in Lemma 1’s payment argument itself. They enter the later interval conversion and denominator estimates. Explicitly observing this extends the alternative proof to the first note’s full parameter range.

**5. Lemma 2: PROVED.**

The maximum must be taken over the **whole interval**. For \(x,u\in I_i\) with \(d(x)=D=\max_{v\in I_i}d(v)\),
\[
\frac1{d(x)}+\frac1{d(u)}\ge\frac2D.
\]
For neighbours outside \(I_i\), only the contribution \(1/D\) from \(x\) is used. The proof does not assume an upper degree bound outside the interval.

Write
\[
\beta=s-1-h=(1-\varepsilon)D-\bar p.
\]
Since \(\bar p<\varepsilon D\),
\[
\beta>(1-2\varepsilon)D>0.
\]

If \(x\notin S_k\), let \(a\) count its informed neighbours inside \(I_i\). Then
\[
a\ge D-p-q-(s-m-1),\qquad A_kD\ge2a+p,
\]
and therefore
\[
A_k\ge
(1-\varepsilon)\frac{2(m-h)+\bar p}{\beta+\bar p}.
\]
This fractional-linear function is monotone in \(\bar p\), with direction depending on its parameters. Taking the smaller endpoint value over
\[
1\le\bar p<\frac{\varepsilon\beta}{1-2\varepsilon}
\]
gives exactly the two expressions defining \(L_1\).

If \(x\in S_k\), the analogous count gives
\[
A_kD\ge2a'+q
\ge(2-\varepsilon)D-2(\bar p+m-1).
\]
When \(m-1<\beta\), minimizing over the same range gives \(L_2\). When \(m-1\ge\beta\), \(L_2\le\varepsilon\), so the basic bound \(A_k\ge\varepsilon\) suffices.

The monotonicity assertions in `NOTE.md:36` also hold: \(L_1\) increases with \(m\), \(L_2\) decreases with \(m\), and both decrease with \(h\) on the relevant domain.

**6. Theorem D and the change of representative vertices: PROVED.**

The justification in `NOTE.md:49` is sufficient.

In the published proof of (5.6), the required endpoint comparisons remain valid:
\[
d(u_l)\le D_a,\qquad d(w_l)\le D_l.
\]
At the current interval, the edges entering \(x_j\), together with \(u_jw_j\), still provide at least \(\bar p_j\) distinct edges with their relevant endpoints in \(I_j\). Every such endpoint has degree at most \(D_j\). The endpoint contributions remain disjoint from those assigned to other intervals.

Thus (5.6), and consequently (5.7)–(5.9), survive the replacement.

`orderF.py:3–4` correctly uses
\[
\varphi_+=\frac{6181}{10000}>\varphi,\qquad
\beta_-=\frac{4472}{10000}<\frac1{\sqrt5}.
\]
The strengthened rational check of (5.4) has exact positive margin
\[
\frac{12723091}{7705500}.
\]
Using the larger \(\theta=\varphi_+/(1-\varepsilon)\) in the finite conditions is conservative because
\[
s-h=\beta+1>0.
\]

**7. Audit of the finite conditions: PROVED.**

The conditions checked are sufficient for the proofs. They are sometimes stronger because of rounding and discarded information; they are not claimed to be necessary.

- **Window costs, `cond2.py:12–23`.** Selecting the smallest \(\ell-1\) values of \(c_m\) gives a valid upper bound for an incomplete window. The maximum over \(\mu\ge\lambda\) is attained at \(\lambda\) or at a breakpoint \(c_m/2\ge\lambda\). This remains correct above \(1/2\). The suffix maxima include all required candidates.
- **No thin states, lines 24–29.** These check the two long-case conditions corresponding to (5.11) and the direct short-case condition.
- **Short intervals, lines 27–30.** Every integer \(s\) from \(\delta+1\) through \(2\delta+1\) is checked. Omitting the favourable term \(-\theta h\) is conservative.
- **Finite long intervals, lines 38–50.** The windows partition precisely the positions \(\delta+1,\ldots,s-1-\delta\). The three lower-rate expressions are evaluated at the correct left and right endpoints.
- **Real \(h\), lines 41–50.** Each bin \(h_0\le h<h_0+1\) uses \(h_0+1\) for the decreasing rate bounds and \(h_0\) for the available saving. When the uniform \(\lambda=\varepsilon\) bound passes, every larger admissible \(h\) is covered. Thus this is not merely an integer-\(h\) test.
- **Rounding.** Costs and constants are rounded upward; rates and available savings are rounded downward. Capping a rate at \(1-\varepsilon\) is conservative.
- **Coverage.** The theorem invocations do not supply `smax`, so they check through the certified cutoff. The restricted `smax` used by `fine.py` is exploratory only.

For the infinite tail, put \(d=\delta+1\) and
\[
u=\frac{\ell}{2(1-\varepsilon)},\qquad
v=\frac{\ell-\varepsilon}{2(1-2\varepsilon)}.
\]
For \(\ell\le1-\varepsilon\), \(0\le v\le u\). Failure of the first component of \(L_1\) implies
\[
m_1<h+u(s-h)-\frac12,
\]
while failure of its second component implies
\[
m_1<h+v(s-1-h)\le h+u(s-h).
\]
Hence the stated relaxed left-window count is valid. The right-window count follows from
\[
s-m_2<h+v(s-1-h),
\]
with the additional \(1\) accounting for the final partial window.

Writing \(\Delta_k=g_{k-1}-g_k\ge0\) gives the upper bound
\[
R\le C_0+C_ss+C_hh.
\]
Lines 31–35 construct these coefficients correctly and verify
\[
C_h\le\theta Q,\qquad C_s<\lfloor(1-\theta)Q\rfloor,
\]
then choose a cutoff satisfying the required intercept inequality. Together with the finite checks, this leaves no uncovered interval length.

**Comment correction.** `cond2.py:31` says:

> `m1<h+u(s-h)/2, s-m2<h+v(s-1-h)/2`

With the definitions of \(u,v\) on line 33, those additional divisions by \(2\) are incorrect. The comment should read:

```python
# tail: m1<h+u(s-h), s-m2<h+v(s-1-h)
```

The coefficient calculations already use the correct formulas.

**8. Computations performed in this review.**

I reran both submitted theorem certificates. Both exited successfully and reproduced the recorded cutoffs and margins.

I also wrote `independent_conditions.py` and `independent_long.cpp`, importing no submitted code. The independent preparation computes window maxima as exact fractions, then rounds each complete window cost upward once, using \(Q=10^{10}\). The integer verifier evaluates the three rate expressions separately and checks every required \(h\)-bin.

| Certificate | Short lengths | Finite long lengths | Checked \(h\)-bins | Window evaluations |
|---|---:|---:|---:|---:|
| Mean, \(\delta=28,\ \varepsilon=9/100\) | 29–57 | 58–1107 | 202,168 | 5,006,974 |
| Orderwise, \(\delta=40,\ \varepsilon=33/500\) | 41–81 | 82–4290 | 3,229,321 | 222,534,727 |

The independent minimum margins were:

| Certificate | Short margin | Long margin | Worst long location |
|---|---:|---:|---|
| Mean 28 | \(45952850388/Q\) | \(29996523641/Q\) | \(s=147,\ h_0=31\) |
| Orderwise 40 | \(36108208593/Q\) | \(16068050998/Q\) | \(s=207,\ h_0=43\) |

All are strictly positive. The tail comparisons and cutoff inequalities were also checked with exact fractions.

I reran the specified lower-degree controls. They failed as recorded. In particular, \(\delta=27,\varepsilon=87/1000\) passes the tail coefficient tests but fails the finite condition at \(s=112,h_0=28\), by approximately \(0.356\). These are failures of sufficient certificates, not graph counterexamples.

**Numerical graph checks, separate from the proof.** My `independent_graphs.py` generated 80 admissible orders, 40 for each threshold, on trees of cliques and on clique arrangements with cycles. All graphs had minimum degree at least the corresponding threshold. The prescribed connectivity classes were certified from cut-rate bounds.

There were no failures in:

- 230 conditional-payment checks;
- 80 pathwise payment-sum checks;
- 310 interval-algebra checks;
- 39,250 applications of Lemma 2.

The cases included 80 thin states with multiple boundary edges of \(Q\), and 15 occurrences of case 2 with exactly one boundary edge of \(Q\).

The submitted tests having minimum degree only \(13\) therefore do not expose a missing proof assumption. The local arguments need their stated inequalities, including \(\varepsilon\delta>1\) where used. The final thresholds enter through the universal two-cut estimates and the exact scalar certificates, not through exhaustive graph testing.

I did not rerun the simulations or every exploratory epsilon scan. Those remain numerical diagnostics and are unnecessary for either theorem.

**Review limitations.** I read the supplied proof before completing my independent reconstruction, so the strict derive-before-reading protocol was not fully met. The independent computations above use separately written code. No novelty claim or new literature search is made.

The sandbox denied the requested `nice` priority adjustment; the launched computations nevertheless completed successfully. All new programs and scratch artifacts were kept in a separate working folder.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a working note in Japanese (`NOTE.md`) and its programs, written before version 2 of [AMR-2026-057](../papers/push-pull-minimum-degree/paper.md); the note is not included, and the line numbers refer to it and to its programs. Theorem C of the note is Theorem 1.7 of version 2 and Theorem D is Theorem 1.4; Lemma 1 is Lemma 7.1 and Lemma 2 is Lemma 5.3. “The first note” is the note of ANS-604, and its Theorem A is Theorem 1.6. “The published paper” means version 1. The programs `cond2.py` and `orderF.py` were combined into `min_degree.py`, which does not have the comment that the report corrects. The programs written for the review are not included. The request number was removed, and internal names of the first note, of the submitted version and of a folder were replaced; nothing else was changed. SHA-256 of the original report: `ec152867ee2ff336c8654494f733e153ffbae21525a5c1e1ef9488d806ed8660`.
