# REQ-509 — Referee report on the K lemma

**Verdict: PROVED with the rigorous interval certificates supplied in this review.** The analytic reductions and case split are correct. The submitted justification of the floating-point error bound has a **GAP as written**; the independent outward-rounded computations below repair that gap.

Consequently, using the corrected conditional reduction established in ANS-505 and the previously established cases, Conjecture II holds for every complete graph \(K_m\), \(m\ge3\), with attached leaves.

References to line numbers below mean `NOTE18.md`, unless a program is named.

| Claim or step | Reference | Verdict |
|---|---|---|
| Corrections inherited from ANS-505 | Line 9 | **CORRECT** |
| Reduction of the last-core inequality to \(n=c,\ a=M\) | Line 19 | **PROVED** |
| Treatment of \(u\le1\) | Line 23 | **PROVED** |
| Reduction to \(a=1,a^*,M\) | Line 25 | **PROVED** |
| Continuous comparison and bounds J1–J3 | Lines 27–36 | **PROVED** |
| Lemma 2.1 | Lines 40–45 | **PROVED** |
| Lemma 2.2(i), including the finite computation | Lines 49–52 | **PROVED**, with interval recertification |
| Lemma 2.2(ii), arbitrary windows near \(y\) | Lines 53–55 | **PROVED**; details below |
| Completion of the small-\(c\) case | Lines 57–59 | **PROVED** |
| Large-\(c\) cases §3.1–§3.4 | Lines 67–96 | **PROVED** |
| \(M=2,3,4,\ u\ge14\) | Line 100 | **PROVED** |
| Finite-domain reductions, elimination of \(x\), corner bounds | Lines 103–105 | **PROVED** |
| Submitted floating-point error argument | Line 106; `cert4.py:14–18,47` | **GAP as written; repaired here** |
| Theorem 18.1 | Line 5 | **PROVED with that repair** |

No counterexample to the stated inequalities was found.

**1. Reductions and completeness of the cases**

At \(n=c,\ a=M\),
\[
L(c,M)\le u-xM=xc.
\]
Therefore \(L(c,M)-J(c)\ge\theta\) implies the required last-core inequality. The implication has the correct direction.

For \(u\le1\), the costs and received claims described at line 23 vanish. Thus \(C_l\ge xc_l\). Also \(P\) is nonincreasing: where its linear correction has nonzero derivative, every logarithmic summand is active and has derivative less than \(-1\). Hence
\[
C_l\ge\theta+P(\zeta+n/u)-P(\zeta).
\]
This handles these cores without invoking the K inequality.

For fixed remaining parameters, \(L\) is concave in \(a\) separately on
\[
[1,a^*],\qquad [a^*,M],
\qquad a^*=1+x(M-1).
\]
The three-point reduction is therefore valid.

The case split is exhaustive, including its boundaries:

- \(u\le1\): §1.1.
- \(M\ge5,\ c\le3M/4\): §2.
- \(M\ge5,\ c>3M/4,\ u\le M-1\): §3.1.
- \(M\ge5,\ c>M,\ u>M-1\): §3.2.
- \(M\ge5,\ 3M/4<c\le M,\ u>M-1\): §3.3 when \(x\ge0.59\), and §3.4 otherwise.
- \(M=2,3,4\): §4.1 and §4.2, overlapping at \(u=14\).

In particular, \(c=3M/4\), \(c=M\), \(u=M-1\), and \(x=0.59\) are all assigned.

**2. Continuous comparison, the hand estimates, and endpoint arguments**

The comparison at lines 27–28 is correct. For the untruncated logarithm, the unit-cell midpoint error decreases with the cell centre. Summing from centres \(1,2,\ldots\) gives the limiting error
\[
\frac{\log\pi-1}{2}
\]
by Stirling’s formula. The cell containing the truncation point contributes at most the additional
\[
\frac1{8(y-1/2)}.
\]
Thus the stated bound for \(P^c-P\), and consequently the error allowances used in J1–J3, are valid.

The density calculation at line 34 is also correct. Bounding its positive part gives J1 and J3. For J2, the function
\[
k(s)=\log^+\frac1{\zeta+s}
-\log^+\frac1{\zeta+n/u+s}
\]
is nonnegative and nonincreasing. Since \(y\ge u\),
\[
y\int_0^{(M-1)/y}k(s)\,ds
\ge
u\int_0^{(M-1)/u}k(s)\,ds.
\]
Substitution gives the claimed shifted \(T\)-difference.

Lemma 2.1 is correct. Concavity is used on the appropriate intervals, including the joint concavity of \(s\log(u/s)\). The exceptional alternative
\[
k=0,\qquad x\ge\tfrac34,\qquad
E\ge-\frac{0.25}{11.5}
\]
is necessary; it cannot simply be omitted.

The endpoint arguments in §3 are valid. Some details worth making explicit are:

- In §3.2, the difference of the two shifted \(T\)-terms is concave in \(n\) when the smaller shift is at most \(M-1\). The claim term is also concave in \(n\). This justifies the specified endpoints.
- At the endpoint \(n=c<u\), a loss can occur only if
  \[
  (M-1)(1-x)>\tfrac12>(c+1)(1-x).
  \]
  This is impossible when \(c>M\), exactly as required in §3.2.
- In §3.3, writing
  \[
  \delta=\tfrac12-(1-x)(c+1),
  \]
  the possible loss is bounded by
  \[
  u-T(u-\delta)
  \le\frac{\delta^2}{2(u-\delta)}.
  \]
  The stated conditions \(u>9,\ \delta<1/8\) imply the claimed \(0.002\) allowance.
- In §3.4, for \(\sigma<1\),
  \[
  \frac{d^2}{d\omega^2}
  \bigl(\tau(\sigma)-q(\omega)\bigr)
  =1-\frac1{\sigma}\le0
  \qquad(\omega<x).
  \]
  For \(\omega>x\), the expression is increasing. Thus the listed endpoints suffice.
- The chord estimate at line 95 follows from concavity on
  \([5/12,5/12+0.3]\). Its required constant comparison is included among the certified comparisons below.

For §4.1, the bound \(xr+x\omega\le x\) is valid. The \(a=a^*\) lower bound is concave in \(x\), with endpoints equal to the \(a=1\) and \(a=M\) expressions. This proves the large-\(u\) cases for \(M=2,3,4\).

All 65 comparisons in `consts18.py` were reevaluated with outward rounding. Every lower endpoint exceeded \(10^{-6}\); the smallest exceeded
\[
2.2222\cdot10^{-5}.
\]

**3. Lemma 2.2(i): the finite computation is now rigorous**

Put
\[
H(p)=\sum_{r=1}^{M-1}\frac1{p+r-1/2},
\qquad D_*=\left\lfloor\frac{7M}{4}\right\rfloor,
\qquad N_0=2M+1.
\]
After the reductions in lines 49–50, it suffices to control
\[
\phi(p)=
\frac{N_0H(p)-(M-1)}{D_*}
-\log(N_0/p)+1
\]
until \(N_0H(p)=D_*\).

These reductions are correct. Before replacing \(D\), the numerator
\(d_fH-(M-1)\) is positive in region (i), so increasing \(D\) lowers the expression. Minimizing over \(d_f\ge N_0\) gives either \(d_f=N_0\), or
\[
2-\frac{M-1}{D_*}
+\log\frac{pH(p)}{D_*}.
\]
The latter is increasing in \(p\), because each summand of \(pH(p)\) is increasing. It therefore suffices to certify through the switching point.

On every interval \([a,b]\), the rigorous lower bound is
\[
\phi(p)\ge
\frac{N_0H(b)-(M-1)}{D_*}
-\log(N_0/a)+1.
\]
My separate interval implementation adaptively certified these bounds for every integer \(5\le M\le100\), and stopped only after an outward-rounded upper bound established \(N_0H(b)<D_*\).

The completed run used **9,754 interval evaluations**. Every accepted lower bound exceeded \(0.11\); the smallest exceeded
\[
0.11000578
\]
and occurred for \(M=78\). This minimum concerns my partition, so it need not equal the frozen program’s \(0.1212\).

For \(M>100\), the hand argument is correct. The correction represented by \(0.0165\) can explicitly be bounded by
\[
\frac{8}{7(M-1/2)}+\frac1{2M}
\le
\frac{8}{7(100.5)}+\frac1{202}
<0.0165.
\]
The three ranges \(p\le1\), \(1\le p\le2\), and \(p\ge2\) then give the claimed \(0.11\) lower bound using the certified constant comparisons.

Thus the whole of Lemma 2.2(i), including the computed range, is **PROVED**.

**4. Lemma 2.2(ii): the arbitrary-window estimate**

The argument at lines 53–54 works, including for windows whose endpoints lie inside different half-cells.

Write
\[
B(p)=\log(y/p)-\frac87H'(p),\qquad
v=y-p=k+\varphi,\quad 0\le\varphi<1,
\]
and set
\[
\Delta=\frac87-1.04=\frac{18}{175}>0.
\]
Here \(p\ge y-M+1>1\), so all relevant midpoint centres satisfy \(q>1.5\). The estimate
\[
\log\frac{q+1/2}{q-1/2}\le\frac{1.04}{q}
\]
is valid: multiplying by \(q\) gives a decreasing function, whose value at \(1.5\) is \(1.5\log2<1.04\).

When \(0\le\varphi\le1/2\), summing over the \(k\) complete cells gives
\[
B(y-k-\varphi)
\le
\log\frac{y}{y-\varphi}-\Delta H'(p)
\le
\log\frac{y}{y-\varphi}.
\]
Consequently, the integral over any portion of this half-cell is at most
\[
\int_0^{1/2}\log\frac{y}{y-\varphi}\,d\varphi
\le\frac1{8(y-1/2)}=\alpha.
\]

When \(1/2<\varphi<1\), summing over \(k+1\) complete cells instead gives
\[
B(y-k-\varphi)
\le
-\log\frac{y+1-\varphi}{y}
-\Delta H'(p).
\]
This is pointwise negative, and \(H'(p)\ge(k+1)/y\). Its integral over the complete half-cell is therefore at most
\[
-\frac1{8y}+\frac1{48y^2}-\frac{\Delta}{2y}
<-\alpha.
\]
For the last inequality, it suffices that
\[
\frac{\Delta}{2}>
\frac1{48y}+\frac1{16(y-1/2)},
\]
which follows from \(y>5\).

An arbitrary window meeting \(r\) potentially positive half-cells contains the \(r-1\) complete intervening negative half-cells. Its integral is at most
\[
r\alpha-(r-1)\alpha=\alpha.
\]
Partial negative pieces only decrease it. This proves the claimed window estimate, and multiplying by \(u/y\) gives exactly \(e_2\).

Together with region (i), this establishes Lemma 2.2. The conclusions at lines 57–59 then follow. In the small-\(x\) conclusion, the alternative \(L\ge1.39\) is covered by the separately certified logarithmic-target comparison.

**5. The four-variable certificate: reductions and corner bounds**

The reductions at lines 103–105 are correct.

For \(n\ge u\), every expression is independent of \(n\), while increasing \(n\) only decreases the allowed upper bound on \(x\). Thus \(n=u\) covers this range. For \(\zeta\ge1\), the terminal difference and both \(P\)-terms vanish, so \(\zeta=1\) suffices.

For fixed \((u,s,\zeta,n)\), where \(s=1/y\), the allowed range is contained in
\[
0\le x\le X,\qquad
X=\min\left(1,\frac{u}{M+n},
\frac1{(2M+1)s}\right).
\]
At each of \(a=1,a^*,M\), the left-hand side is concave in \(x\). For \(a=a^*\), the relevant terms are a concave \(T\)-term, linear terms, and the nonpositive quadratic
\[
-(M-1)x^2r.
\]

The linear target needs only endpoint checks. For the logarithmic target, its tangent at \(X\) is a valid affine upper bound. Subtracting either affine target preserves concavity, so the two endpoint checks suffice.

For the corner bounds, define
\[
G(u,\zeta,n,a)
=T(n+a-\tfrac12)
-u\bigl[\tau(\zeta+n/u)-\tau(\zeta)\bigr].
\]
It is increasing in \(\zeta\) and in \(u\). For the latter assertion, the derivative in \(u\) of the terminal integral is at most \(\min(n/u,1)\), whereas
\[
\partial_uT(n+a-\tfrac12)
=\min((n+a-\tfrac12)/u,1).
\]
Also,
\[
\partial_nG
=\log^+\frac{u}{n+a-1/2}
-\log^+\frac{u}{u\zeta+n},
\]
whose sign is fixed by \(u\zeta-a+1/2\). Taking the smaller of the two \(n\)-endpoint values is therefore valid.

Each logarithmic supply difference is decreasing in
\(\zeta,s,u\) and increasing in \(n\). The upper bounds used for the linear correction and \(r\) have the stated directions.

For a box, the enlarged endpoint
\[
X_B=\min\left(1,\frac{u_+}{M+n_-},
\frac1{(2M+1)s_-}\right)
\]
is valid. The logarithmic target is bounded using
\[
h_B(x)=\frac12\log\!\left(1+(u_+-Mx)s_+\right)+\eta.
\]
Its tangent at \(X_B\) bounds the target throughout the box. Its logarithm is well-defined because \(u_+-MX_B\ge0\).

Thus the mathematical box bounds used by the certificate are sound.

**6. The rounding GAP and its repair**

Line 106 asserts:

> “the error of one logarithm is less than \(10^{-13}\), [and] the error of one box lower bound is less than \(10^{-8}\).”

The logarithmic series and its truncation estimate are suitable. However, the supplied argument does not fully prove the second assertion.

In particular, `cert4.py:16–17` bounds the error by counting operations and bounding magnitudes, without explicitly propagating errors through the complete expressions. Moreover, the runtime assertion at line 47 checks only `v0` and `vX`; it does not check all the intermediate bounds invoked in that explanation. Continuity alone does not establish the proposed quantitative error bound.

**Verdict: GAP in the written certification argument.** This does not show that the \(10^{-8}\) bound is false.

I repaired this by implementing the box bounds separately in `interval_audit.py`, using **128-bit MPFR interval arithmetic with directed rounding**:

- every arithmetic operation and logarithm is enclosed outward;
- rational constants, including \(\eta\), are enclosed directly;
- \(\tau(0)=0\) is handled exactly, without `TINY`;
- domain pruning uses exact rational comparisons;
- every subdivision midpoint is checked to equal the exact rational midpoint;
- a box is accepted only when the computed lower endpoint is strictly positive.

The initial covering differs from the submitted covering: it uses unit \(u,n\) intervals, \(1/32\) intervals in \(s\), and \(1/16\) intervals in \(\zeta\), followed by adaptive bisection. No author logarithm or bound-evaluation function is imported.

The completed final run gave:

| \(M\) | Boxes evaluated | Boxes accepted | Certified minimum accepted lower bound | Maximum subdivision depth |
|---:|---:|---:|---:|---:|
| 2 | 41,382 | 24,401 | \(>1.2677\cdot10^{-6}\) | 17 |
| 3 | 25,201 | 16,427 | \(>2.7087\cdot10^{-5}\) | 12 |
| 4 | 24,921 | 16,084 | \(>1.3980\cdot10^{-5}\) | 11 |

All pending boxes were exhausted. These are uniform finite certificates for the stated continuous domains, rather than sampled tests. The displayed minima are certificate bounds, not estimates of the true minimum slack.

**7. The corrections from ANS-505**

Both corrections are correctly recorded at line 9:

1. Replace \(C_q=xc_q\) by
   \[
   C_q\ge xc_q.
   \]
   Outgoing claims can make the inequality strict.

2. Exclude \(f\) from the cores “outside \(K\)” after the supplier contribution has funded the telescoping:
   \[
   q\notin K\cup\{f\}.
   \]
   Choose equal-degree terminal ties so that \(f\) is removed last among its peers.

These repairs preserve the conditional reduction. With the K lemma certified above, that reduction now yields the claimed unconditional conclusion.

**8. Reproducibility and scope**

The working folder contains:

- `interval_audit.py`: separate box and slope certificates;
- `interval_final.out`: completed \(M=2,3,4\) certificate output;
- `slope_interval.out`: completed \(5\le M\le100\) slope certificate;
- `const_interval.py` and `const_interval.out`: outward-rounded evaluation of all 65 submitted constant comparisons.

Reproduction commands are:

```sh
python3 -B interval_audit.py 2 3 4
python3 -B interval_audit.py slope
python3 -B const_interval.py
```

The environment used `gmpy2 2.3.2` and MPFR `4.2.2`. The interval primitives additionally passed **4,490 exact-rational containment checks**; these are implementation checks, separate from the domain certificates.

The hand conclusions above are **proved**; the finite-domain conclusions are **proved by outward-rounded computation**, subject to the usual correctness assumptions for Python, GMP/MPFR, and their bindings. The frozen random searches were not rerun and are not used as proof.

Methodological limitation: I read NOTE18’s justifications before completing the independent derivations, and inspected the submitted certificate before writing the replacement. Thus this review did not fully satisfy the requested derive-before-reading protocol. The replacement uses a separate implementation and covering, but the same analytic corner-bound strategy.

No novelty claim or external literature search was made.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note in Japanese (`NOTE18.md`, not included), from which Sections 7 to 10 of [AMR-2026-038](../papers/colonization-complete-graphs-leaves/paper.md) were written. The certificates of the report are the basis of the computed part of the proof (Section 11.1). The programs [`interval_audit.py`](../papers/colonization-complete-graphs-leaves/programs/codex_intervals/interval_audit.py) and [`const_interval.py`](../papers/colonization-complete-graphs-leaves/programs/codex_intervals/const_interval.py) and the three outputs that the report lists are included; in `const_interval.py` one path was made relative. The program `cert4.py` of the note, whose error estimate the report found insufficient, is not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `49f51e6489ca8dbaa52c2f56649ad8b17f126ce71fa0b240218b9a3cca30fd75`.
