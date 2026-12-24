**Referee report**

All references to `NOTE.md` below mean the submitted `NOTE.md`, unless another version is specified.

| Requested item | Verdict | Finding |
|---|---|---|
| 1. Proposition R, lines 30–37 | **PROVED** | The argument works for either orientation of the sides, throughout the stated domain \(a,b\ge2\). The \(H<w\) case correctly reduces to the last case of Lemma L. |
| 2. Counterexamples and their labels, lines 43–51 | **PROVED** | The witnesses, signs, and distinctions between auxiliary inequalities and (II) are correct. The source correctly labels the small-side (J) example as floating point; I additionally certified its \(a=800\) instance. |
| 3. Description of what remains open | **PROVED as a status summary** | The unequal-side problem remains unresolved even for core-by-core orders. One proposed direction needs a qualification: replacing \(G(y_z)\) universally by \(P(y_z)\) in R is **WRONG**, as shown below. |

All new computations were single-threaded. Exact comparisons, certified enclosures, and ordinary numerical results are distinguished below.

**1. Proposition R is proved.**

Write \(\alpha\ge2\) for the number of cores on \(z\)'s side, and put
\[
H^{-1}=\sum_{i=1}^{\alpha}y_i^{-1},\qquad h=c_z\ge1,\qquad y=y_z.
\]
Because \(z\) is the last core on its side,
\[
\rho_z=\frac{xh}{H},\qquad \kappa_z=\frac{hy}{H}.
\]

If \(h\ge H\), then \(\rho_z\ge x\), so \(\mathrm{cost}_z=0\). Lemma L gives the result.

Suppose henceforth that \(h<H\). Set
\[
\nu_i=y_i/H,\qquad \nu=\nu_z>1,\qquad \omega=w/H.
\]
Then
\[
\sum_i\nu_i^{-1}=1,\qquad \omega\le\nu_i,\qquad
\mathrm{cost}_z\le S_h(H):=
\sum_{r\ge0}\log^+\frac{H\nu}{r+h\nu}.
\]
The cores strictly between \(z\) and \(m\) have \(g=1,\ldots,h-1\).

If \(H\ge w\), the envelope estimate from Lemma L gives
\[
X_g^+\le\log(y/g).
\]
Also \(h\nu\ge h\), whence
\[
S_h(H)\le\sum_{r\ge h}\log^+(y/r).
\]
Adding the bounds for \(g=1,\ldots,h-1\) proves R.

Now suppose \(H<w\). Here \(\omega>1\), and
\[
T=\sum_{i\ne z}\log(\nu_i/\omega)\ge0
\]
is independent of \(g\). Thus \(X_g=\log(H/g)+G(\alpha)-T\), and its positive terms with \(g<h\) form an initial segment \(1,\ldots,n\), where \(0\le n\le h-1\). It suffices to prove
\[
\Phi(H)=G(H\nu)-S_h(H)+nT-n\log H+\log(n!)-nG(\alpha)\ge0.
\]

Keep \(\nu_i,\omega,h,n\) fixed and decrease \(H\) to \(h\). Away from breakpoints, the derivative with respect to \(\log H\) is
\[
\lfloor H\nu\rfloor-\lceil H\nu-h\nu\rceil-n.
\]
For any real \(u,\beta\),
\[
\lfloor u\rfloor-\lceil u-\beta\rceil\ge\lfloor\beta\rfloor-1.
\]
Consequently the derivative is at least
\[
\lfloor h\nu\rfloor-1-n\ge h-1-n\ge0.
\]
The functions are continuous and piecewise differentiable, so
\(\Phi(H)\ge\Phi(h)\). This supplies the precise interpretation of the “slope” in lines 35–36; differentiability at every integer is unnecessary. The integer \(n\) remains fixed during this deformation.

At \(H=h\), \(S_h(h)=0\), and
\[
\Phi(h)=G(h\nu)+n(T-G(\alpha))
-\bigl(n\log h-\log(n!)\bigr).
\]
Since \(n\le h\),
\[
n\log h-\log(n!)\le G(h).
\]
If \(T\ge G(\alpha)\), this immediately gives \(\Phi(h)\ge0\).

Otherwise,
\[
\Phi(h)\ge
G(h\nu)-G(h)+hT-hG(\alpha).
\tag{1}
\]
This is exactly Lemma L’s final scalar inequality, with its integer parameter equal to \(h\). For completeness:

- If \(\nu\ge\alpha\), monotonicity and
  \[
  G(\alpha h)\ge G(h)+hG(\alpha)
  \tag{K}
  \]
  prove (1).
- If \(1<\nu\le\alpha\), reciprocal AM–GM and \(\omega\le\nu\) give
  \[
  T\ge(\alpha-1)\log\frac{\alpha-1}{\nu-1}.
  \]
  The resulting lower bound for (1) has derivative
  \[
  \frac{\lfloor h\nu\rfloor}{\nu}
  -\frac{h(\alpha-1)}{\nu-1}\le0.
  \]
  Its minimum occurs at \(\nu=\alpha\), where (K) applies.

I also checked (K) independently: for
\[
q_\alpha=\frac{(\alpha h)!}{(\alpha!)^h h^{\alpha h}},
\]
one has
\[
\frac{q_{\alpha+1}}{q_\alpha}
=\prod_{i=1}^{h}\frac{\alpha h+i}{(\alpha+1)h}\le1.
\]
Thus \(q_\alpha\le q_1=h!/h^h\), which rearranges to (K).

Therefore
\[
\boxed{\mathrm{cost}_z+\Delta_+\le G(y_z)}
\]
is **PROVED**. No comparison between the two side sizes enters this argument.

**2. The counterexamples are correct.**

**Old (Z1): certified computation.** The witness in line 45 is the previously certified example from ANS-550. Reexecuting that report’s independent interval checker reproduced
\[
G(y_z)-\mathrm{net}_z-\sum\mathrm{def}_k
\in[-29.702115894,-29.702115890],
\]
and
\[
P(N)-C\in[67087.45549597,67087.45549600].
\]
Thus the “exact” label is justified as **certified computation**, rather than an ordinary floating-point sign test.

The stronger all-\(j\) assertion in line 51 is correctly attributed to ANS-550: that report certified every \(1\le j\le1{,}655{,}137\) for this specified order. I did not repeat that all-\(j\) run here.

**(J), \(z\) on the large side: exact.** For line 46, let
\[
u=\frac1{48}+\frac{46}{48002}+\frac13
=\frac{409121}{1152048},
\qquad
v=\frac{46}{48002}+\frac13+\frac12
=\frac{120143}{144006}.
\]
These are respectively the completed-star rates at \(B(1)\) and \(z=B(0)\).

All ordinary transfers vanish because the opposite-side donors have no leaves. The light-core cost and \(z\)-cost satisfy
\[
e^{\mathrm{cost}_{B(1)}}=\frac1{u(u+1/3)},\qquad
e^{\mathrm{cost}_z}=\frac1v.
\]
The light-core bound is \(G(3)-G(2)\). Therefore
\[
e^{\mathrm{cost}_z+\mathrm{def}_{B(1)}-G(2)}
=
\frac{14157545545729024}{12995027412202837}>1.
\]
The corresponding margin is
\[
-0.08568095854\ldots,
\]
as stated.

This is not a counterexample to (II) at \(j=N=2{,}208{,}050\). An exact sufficient bound is available: each of the 46 heavy-core costs is at most \(G(48002)\), while
\[
e^{\mathrm{cost}_{B(1)}+\mathrm{cost}_z}<8.
\]
Convexity of \(P\) gives
\[
46G(48002)\le P(N-3),\qquad
P(N)-P(N-3)\ge3\log2.
\]
Hence \(C<P(N)\).

**(J), \(z\) on the small side: the floating-point label is correct; the \(a=800\) witness is now additionally certified.**

The precise \(a=800\) witness uses \(b=3{,}200{,}000\), \(L=1000b\), 140 light \(B\)-cores with
\[
l_t=457-\left\lfloor\frac{269t}{139}\right\rfloor,
\qquad 0\le t<140,
\]
and the order specified in an earlier note (`NOTE.md:12`). Here
\[
N=10{,}239{,}548{,}806{,}446{,}018,\qquad j=N/2.
\]

Independent high-precision numerical evaluation reproduced the recorded margins:

| \(a\) | Recomputed margin of (J), numerical |
|---:|---:|
| 800 | \(-4982.838890935\ldots\) |
| 700 | \(-2504.884980506\ldots\) |
| 600 | \(-597.854170572\ldots\) |
| 400 | \(+1593.723063208\ldots\) |

For \(a=800\), I additionally used integer interval arithmetic to obtain
\[
\Delta_-\in[18724.472526,18724.472527],
\]
\[
G(y_z)-\mathrm{cost}_z
\in[13741.633635,13741.633636],
\]
and therefore
\[
\boxed{
G(y_z)-\mathrm{cost}_z-\Delta_-
\in[-4982.838891,-4982.838890].
}
\]
There are no intermediate cores after \(z\), so \(\Delta_+=0\).

The certification uses range reduction and 12 terms of the positive atanh series with an explicit remainder, with all rounding performed by integer arithmetic. It does not rely on the high-precision numerical evaluation.

The same witness satisfies \(C<P(j)\). I certified this using a coarse rational upper bound for \(C\), together with
\[
P(j)=G(j)\ge\lfloor j/2\rfloor\log2
>\frac{\lfloor j/2\rfloor}{2}.
\]
Thus it is also rigorously excluded as a counterexample to (II) at the displayed \(j\).

**(UB4) and (UB4′): exact recomputation of \(K_{2,30}\), \(j=3\).**

For
\[
A(4),\ B(0),\ z=A(8),\ B(0)^{29},
\]
we have
\[
N=43,\quad x=\frac3{43},\quad
y_{A(4)}=\frac{102}{43},\quad
w_A=\frac{90}{43},\quad
y_z=\frac{114}{43}.
\]
Every \(B\)-core has \(y=w=6/43<1\), so its assigned bound is zero. The first \(A\)-core makes a positive payment, and its bound is
\[
G(102/43)-G(90/43)=2\log(34/30).
\]
Consequently
\[
e^{\text{left side of (UB4)}}
=\left(\frac{34}{30}\right)^2
\frac{(114/43)^2}{2}
=\frac{208658}{46225}.
\]
On the other hand,
\[
e^{P(3)}=\frac92,
\qquad
\frac{208658}{46225}-\frac92
=\frac{1291}{92450}>0.
\]
Thus the margin is exactly
\[
\log\frac{416025}{417316}
=-0.003098373973658\ldots.
\]
Since \(\Delta_-=0\), this refutes both (UB4) and (UB4′), exactly as lines 48–50 state.

Direct enumeration of the graph’s stages shows that only one rate is below \(x\), namely \(18/323\). Hence
\[
e^C=\frac{323}{258},\qquad
P(3)-C=\log\frac{1161}{323}
=1.279384658475\ldots>0.
\]
I also checked the sorted-rate product inequality exactly for **all 43 values of \(j\)** for this order. There were no failures.

**3. The remaining-open description is accurate, with a qualification about \(P\).**

Lines 4 and 40–61 correctly distinguish the following:

- Scheme S’s small-side result and Lemma L remain valid.
- Proposition R is valid.
- The shared budget (J) fails with \(z\) on either side.
- Both (UB4) and (UB4′) fail.
- These failures do not disprove (II).
- Finite searches and hill-climbing observations do not establish a general replacement bound.

The scope must remain **core-by-core orders**. In particular, the reference to the balanced result in line 5 should retain that qualification; AMR-2026-043 does not establish unrestricted (II) for all orders.

The proposed direction in line 60 is explicitly unproved, so it is not a false theorem in the note. However, the straightforward universal strengthening
\[
\mathrm{cost}_z+\Delta_+\le P(y_z)
\tag{\(R_P\)}
\]
is **WRONG**.

An exact witness is \(K_{2,3}\), ordered as
\[
A(9998),\ B(0),\ B(0),\ z=A(2),\ m=B(0),
\]
with \(N=10004\), \(j=5002\), \(x=1/2\). Here
\[
y_z=\frac52,\qquad
\kappa_z=1+\frac5{10001}=\frac{10006}{10001},
\qquad \Delta_+=0.
\]
Exactly two terms contribute to \(z\)'s cost, giving
\[
e^{\mathrm{cost}_z}
=\frac{2500500025}{800760168}>3.
\]
But
\[
P(5/2)=\frac{G(2)+G(3)}2=\log3.
\]
Thus \(R_P\) fails. A successful use of \(P\) would require additional conditions, compensating slack, or a different allocation.

The asymptotic explanations and observed slack ratios in lines 53–60 should continue to be treated as heuristic or numerical observations within their recorded ranges. The task left open is a different combined estimate or redistribution that proves \(C\le P(j)\) for arbitrary unequal-side core-by-core orders.

**Verification record.**

The retained scratch programs are `independent.py` and `smallside_cert.py`, with corresponding output files. The submitted `check.py` also completed successfully and reproduced `check.out` byte for byte.

The operating system rejected the requested `nice` priority adjustment with `Operation not permitted`; its invoked finite recheck nevertheless completed automatically. No retry or workaround for that refusal was used.

No novelty claim is made, and no external priority search was performed.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note (`NOTE.md`) on unequal sides that was written before Appendix A of [AMR-2026-043](../papers/colonization-balanced-bipartite-core-by-core/paper.md), version 2; the note is not included, and the line numbers refer to it. Proposition R is Proposition A.3 of the appendix, and Lemma L is Lemma A.2; old (Z1) is (A.10), (J) is (A.8), (UB4) is (A.9) and (UB4′) is (A.7). The earlier note with the order for $a=800$ is not included; the order is written out in Section A.3. The program `check.py` of the note is not included; `programs/unequal_examples.py` was written new for the appendix. The programs and logs written for the review are not included. The request number was removed, and the names of internal folders were removed or replaced; nothing else was changed. SHA-256 of the original report: `746c6180c01ca08fa05762eeeb9f92b547975e7bd4c584288c89e20655d5ff2f`.
