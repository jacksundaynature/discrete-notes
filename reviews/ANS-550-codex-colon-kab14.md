**Verdict:** The counterexample to old (Z1) is correct. Scheme S protects the small-side cores before \(z\), and Lemma L is proved under its stated hypotheses. Section 4 needs correction: it identifies a limiting sharpness family for the envelope \(X_g\), not necessarily for the actual deficits. The remaining work must include a **joint** budget for the deficits before and after \(z\).

References to `NOTE.md` below mean the submitted `NOTE.md`.

| Item | Verdict | Finding |
|---|---|---|
| Counterexample to old (Z1), lines 7–12 | **PROVED by certified computation** | The margin is \(-29.70211589\ldots\). |
| This example is not a counterexample to (II), line 9 | **PROVED for the specified order** | I certified (II) for every \(1\le j\le1{,}655{,}137\). |
| Small-side cores before \(z\) have no deficit under S, lines 15–18 | **PROVED** | The modified outgoing bound and receipt comparison give the required estimate. |
| Lemma L, lines 21–41 | **PROVED** | Both the tail estimate and the harmonic-mean argument are valid. |
| Near-equality classification, lines 43–46 | **GAP; first bullet literally WRONG** | The limiting statement is repairable for \(X_g\); it is not a classification of actual near-equality cases. |
| Remaining items (R), (R2), (UB4), lines 48–51 | **GAP as a complete formal reduction** | These are the correct locations of the remaining work, but (R2) must share the budget with (R). |

All computations were single-threaded and run sequentially. The checking programs do not import the submitted programs. The mathematical review was an audit of the supplied proof, not a blind derivation.

**1. The counterexample to old (Z1).**

**Certified numerical result.** I read the explicit order from `misc/ce.txt` and recomputed the rates through exact rational updates of occupied-to-unoccupied edges.

The input has \(14{,}002\) cores and \(1{,}641{,}136\) leaves, hence
\[
N=1{,}655{,}137.
\]
The order begins
\[
A(1{,}638{,}000),\quad B(0),\quad z=A(0),
\]
and the remaining \(B\)-cores carry \(3{,}136\) leaves in total.

At \(j=N\), so \(x=1\), the following are outward-rounded enclosures:

| Quantity | Certified enclosure |
|---|---:|
| \(G(y_z)\) | \([13994.30764920,\ 13994.30764922]\) |
| Old total deficit | \([14024.00976510,\ 14024.00976511]\) |
| Old \(G(y_z)-\mathrm{net}_z-\sum\mathrm{def}_k\) | \([-29.70211590,\ -29.70211588]\) |
| \(P(N)-C\) | \([67087.45549597,\ 67087.45549600]\) |
| Scheme S total deficit | \([181.64249920,\ 181.64249922]\) |
| Scheme S budget margin | \([13812.66514999,\ 13812.66515002]\) |

Here \(\mathrm{cost}_z=\mathrm{net}_z=0\) exactly in both schemes. Thus the negative margin in `NOTE.md:8` is correct, and the same example has substantial positive margin under S.

The logarithm enclosures use integer arithmetic, range reduction and the positive atanh series with an explicit remainder. Large factorial logarithms use the standard bounds
\[
\frac1{12n}-\frac1{360n^3}
<
\log(n!)-\Bigl(n+\frac12\Bigr)\log n+n-\frac12\log(2\pi)
<
\frac1{12n}.
\]
Subtracting the formula at the fixed anchor \(128\) eliminates the constant.

I also checked the stronger interpretation of “not a counterexample to (II)”: **every \(j\) for this fixed order**, rather than only \(j=N\).

Let \(A_{(1)}\le\cdots\le A_{(N)}\) be the sorted rates, and put
\[
M_j=\sum_{i=1}^j\log(NA_{(i)})-\log(j!).
\]
Exact rational sorting and interval logarithms certified
\[
M_j>4.78102060
\qquad(1\le j\le N),
\]
with the minimum at \(j=1\).

This required \(50{,}928\) interval checkpoints. To cover the intervening indices, the first star’s arithmetic sequence was merged with the other rates exactly. Within one uninterrupted block, the successive increments have the form
\[
M_j-M_{j-1}=\log\frac{N(j+u)}{dj}.
\]
Their signs are either always positive or change once from negative to positive. Consequently, the block endpoints and indices adjacent to that crossing cover its minimum.

Thus this graph/order supplies a counterexample to **old (Z1)**, while satisfying **(II) for all \(j\)**. This makes no assertion about other orders of the same graph.

**2. Scheme S: small-side cores before \(z\).**

The claim in `NOTE.md:17–18` is **PROVED**.

Write \(h(t)=\log^+t\). Under S, the ordinary payment from \(i\ne z\) to an eligible recipient \(k\) is
\[
h(y_i/g_k)-h(w_i/g_k).
\]
The recipient values \(g_k\) are distinct members of
\(\{1,\ldots,c_i-1\}\). Therefore
\[
p_i\le G_{c_i-1}(y_i)-G_{c_i-1}(w_i).
\tag{S1}
\]

Suppose \(w_i\le w_k\), and put \(\lambda_k=\max(1,w_k)\). Then
\[
h(y_i/g)-h(w_i/g)
\ge h\!\left(\frac{y_i}{g\lambda_k}\right).
\tag{S2}
\]
Indeed:

- If \(w_i\ge g\), the left side is \(\log(y_i/w_i)\), while \(g\lambda_k\ge w_i\).
- If \(w_i<g\), the left side is \(h(y_i/g)\), and \(\lambda_k\ge1\).

For \(a\le b\), a small-side recipient has \(w_k=xb\), whereas its opposite-side donors have \(w_i=xa\le xb\). Thus its receipts dominate the receipts used in AMR-2026-043, Lemma 3.2.

The outgoing estimate also adapts correctly. For \(w>1\), the middle term of that paper’s inequality (3.4) becomes
\[
G_{c-1}(y)
-\bigl[G_{c-1}(y)-G_{c-1}(w)\bigr]
=G_{c-1}(w).
\]
It is constant in \(\zeta=y/w\). The other terms remain nondecreasing, and at \(\zeta=1\) the scalar Lemma 3.1 supplies the required inequality. Hence
\[
\mathrm{net}_k\le G(y_k)-G(w_k)
\qquad(c_k\ge1).
\]

For \(w\le1\), (S1) and the tail of \(G\) directly give the same conclusion. If \(\rho_k\ge x\), the cost vanishes and (S1) alone suffices.

Every core strictly before \(z\) has \(c_k\ge1\): a core of the opposite side, namely \(z\) or \(m\), still occurs later. Also, excluding \(z\) as a donor removes no receipt from an earlier core.

Therefore every small-side core before \(z\) has zero deficit relative to its assigned bound. This argument does not establish zero deficit after \(z\).

**3. Lemma L and Section 4.**

Lemma L is **PROVED**, for either orientation of the sides, with the stated hypothesis that the side containing \(z\) has \(a\ge2\) cores.

Let
\[
H^{-1}=\sum_{i=1}^a\frac1{y_i},
\qquad y_i\ge w>0.
\]
After \(z\), the opposite-side cores satisfy \(c_k=0\), and
\[
\rho_k<x\iff g_k<H,\qquad
\kappa_k=\frac{y_k g_k}{H}.
\]
Since each \(y_i>H>g\), the omission of a positive-part sign from \(\log(y_i/g)\) in `NOTE.md:24` is valid.

The proof actually establishes the stronger bound
\[
\sum_{1\le g<H}X_g^+\le G(y_z),
\qquad
X_g=\log(H/g)+G(a)-\mathrm{pay}_g.
\tag{L*}
\]

*The estimate \(D_g\le X_g\), lines 27–30.*

The \(r=0\) cost term is \(\log(H/g)\). For the other terms, it suffices to show
\[
\sum_{r=1}^{l}\log^+(y/r)
\le P(y)-P(xa)+G(a).
\tag{T}
\]
This follows exactly by the two cases in the note.

If \(l\le\lfloor y\rfloor-1\), the omitted last term absorbs \(E(y)\), giving a bound by \(P(y)\); also \(P(xa)\le G(a)\).

If \(l\ge\lfloor y\rfloor\), the sum equals \(G(y)\). When \(xa\le1\), use \(P(xa)=0\) and \(E(y)<0.06<G(a)\). Otherwise \(xa>1\), and
\[
l>y-1
\quad\Longrightarrow\quad
\frac1y<\frac{1-x}{x(a-1)}.
\]
Since \(x>1/a\),
\[
E(y)\le\frac1{8y}
<
\frac{a(1-x)}{8(a-1)}
\le a(1-x)\log2
\le G(a)-P(xa).
\]
The final inequality uses the lower bound \(\log2\) on the slopes of \(P\) above \(1\). This proves (T), hence \(D_g\le X_g\).

*The case \(H\ge w\), lines 31–32.*

AM–GM applied to the reciprocals gives
\[
\sum_i\log(y_i/H)\ge a\log a.
\]
As \(H\ge\max(g,w)\), substitution yields
\[
X_g\le\log(y_z/g)-\log(a!)
\le\log(y_z/g).
\]
Summing positive parts over \(g<H<y_z\) proves (L*).

*The case \(H<w\), lines 33–41.*

Here
\[
\mathrm{pay}_g=\sum_{i\ne z}\log(y_i/w)
\]
is independent of \(g\). Thus the positive \(X_g\)’s form an initial segment \(g=1,\ldots,n\), with \(n<H\). If \(n=0\), there is nothing to prove. Otherwise (L*) is equivalent to
\[
\Psi=
G(y_z)+n\sum_{i\ne z}\log(y_i/w)
-n\log H+\log(n!)-nG(a)\ge0.
\]

On the region \(y_i\ge w,\ H\ge n\), its derivatives with respect to \(\log y_i\), away from breakpoints, are
\[
n(1-H/y_i)\quad(i\ne z),
\qquad
\lfloor y_z\rfloor-\frac{nH}{y_z}\quad(i=z).
\]
They are nonnegative. Lower all coordinates toward \(w\), stopping when either all reach \(w\) or \(H=n\). **Keep the original integer \(n\) fixed along this path**; no preservation of the positive set is required.

The key inequality in line 37 is correct:
\[
G(an)\ge G(n)+nG(a).
\tag{K}
\]
Indeed, for
\[
q_a=\frac{(an)!}{(a!)^n n^{an}},
\]
we have
\[
\frac{q_{a+1}}{q_a}
=\prod_{i=1}^n\frac{an+i}{(a+1)n}\le1,
\]
so \(q_a\le q_1=n!/n^n\), which rearranges to (K).

At the all-\(w\) endpoint, \(w\ge an\), and monotonicity reduces \(\Psi\ge0\) to (K).

At the endpoint \(H=n\), write \(y_i=n\nu_i\), \(w=n\omega\). Then
\[
\sum_i\nu_i^{-1}=1,\qquad 1\le\omega\le\nu_i.
\]
For \(\nu=\nu_z\ge a\), (K) suffices directly. For \(1<\nu\le a\), reciprocal AM–GM gives
\[
\sum_{i\ne z}\log(\nu_i/\omega)
\ge(a-1)\log\frac{a-1}{\nu-1}.
\]
The resulting lower bound for \(\Psi\) has derivative
\[
n\left[
\frac{\lfloor n\nu\rfloor}{n\nu}
-\frac{a-1}{\nu-1}
\right]\le0.
\]
Its minimum is consequently at \(\nu=a\), where it is again (K).

This completes the proof of Lemma L.

*Section 4 needs a distinction between the envelope and actual deficits.*

The first bullet, `NOTE.md:44`, says:

> “\(H\) slightly exceeds \(n\), all \(y_i=w=an\) …”

Literally this is **WRONG**, since those equalities force \(H=n\).

A correct limiting statement is obtained by setting
\[
y_i=w=a(1+\varepsilon),\qquad \varepsilon\downarrow0.
\]
Then \(H=1+\varepsilon\), and
\[
X_1=G(a)+\log(1+\varepsilon),\qquad
G(y_z)\longrightarrow G(a).
\]
This proves limiting sharpness of **(L*)**. For (K), equality holds when \(n=1\); it is strict for \(a,n\ge2\).

It does **not** prove limiting sharpness for the actual deficits. A concrete feasible family shows the difference. Take \(K_{2,3}\), order
\[
A(0),\ B(0),\ z=A(0),\ B(0),\ m=B(3M-4),
\]
and \(j=2M+1,\ N=3M\). With \(\varepsilon=1/(2M)\),
\[
H=1+\varepsilon,\qquad y_z=2(1+\varepsilon).
\]
There is one active core after \(z\), with actual deficit
\[
\Delta_+=\log(1+\varepsilon)\longrightarrow0.
\]
But
\[
X_1=\log2+\log(1+\varepsilon),\qquad
G(y_z)=\log2+2\log(1+\varepsilon).
\]
Thus the envelope approaches equality while the actual deficit remains far below the budget.

Accordingly, §4 is **GAP** as an exhaustive near-equality classification. Its first bullet can be repaired as a statement about \(X_g\); its second bullet is correct; the last bullet is supported for the displayed counterexample, without establishing a general classification.

**4. What remains: (R), (R2), and (UB4).**

These are the correct three areas of unfinished work, but a complete reduction needs an explicit shared budget.

Let
\[
B_k=
\begin{cases}
G(y_k)-G(w_k),&c_k\ge1,\\
P(y_k)-P(w_k),&c_k=0,
\end{cases}
\]
and define deficits using ordinary Scheme S transfers, before compensation by \(z\). Put
\[
\Delta_-=\sum_{\substack{k<z\\k\text{ on the large side}}}\mathrm{def}_k,
\qquad
\Delta_+=\sum_{z<k<m}\mathrm{def}_k.
\]
The small-side result proved above removes all other pre-\(z\) deficits.

The required payment condition is
\[
\boxed{\mathrm{cost}_z+\Delta_-+\Delta_+\le G(y_z).}
\tag{J}
\]

- **(R), line 49:** Correctly formulated as a sufficient envelope bound for \(\mathrm{cost}_z+\Delta_+\) when \(h=c_z<H\). If \(h\ge H\), then \(\mathrm{cost}_z=0\), and Lemma L controls \(\Delta_+\).
- **(R2), line 50:** A real additional obstruction. It must be controlled within **the same budget (J)**. Separate bounds by \(G(y_z)\) for (R) and (R2) would not suffice.
- **(UB4), line 51:** Remains an unproved summation inequality. With the indicated bounds, a sufficient version is
  \[
  \sum_{k\ne z,m}B_k+G(y_z)+G_{l_m}(y_m)\le P(j).
  \tag{UB4}
  \]
  One may instead use precisely specified zero bounds for inactive cores. The proof and computational specification must use the same version.

There is a small **exact** witness that (R2) cannot be discarded. Take
\[
K_{2,3},\qquad
A(0),\ B(16),\ B(0),\ z=B(30),\ m=A(30),
\]
with \(N=80,\ j=75,\ x=15/16\).

At the third core, \(c=1\), \(y=w=15/8\), and
\[
\rho=\frac13+\frac1{18}+\frac12=\frac89.
\]
Its cost is
\[
\log\frac{x}{\rho}=\log\frac{135}{128}>0.
\]
Its only earlier opposite-side donor has no leaves, hence pays zero under S. It makes no outgoing payment because the only later opposite-side core is \(m\). Its assigned bound is zero, so its deficit is exactly
\[
\boxed{\log(135/128)}.
\]

Thus (R), a **joint** treatment of (R2), and (UB4) would complete this proposed route for core-by-core orders. They remain unproved here; this report does not prove (II) for general unequal sides.

**Verification record.**

The retained programs and outputs are `independent.py`, `independent.out`, `all_j.out`, `local_checks.py`, `local_checks.out`, `lemma_probe.py`, and `lemma_probe.out` in the working folder.

In addition to the certified large example:

- **Exact sampled checks:** 3,000 orders on \(K_{2,3}\) and \(K_{4,9}\), with leaf counts in \(\{0,1,2,4,8,16,30\}\) and one sampled \(j\) per order. All 6,871 small-side comparisons passed.
- **Floating-point checks:** 12,000 Lemma L samples with \(2\le a\le12\), \(2\le b\le100\), giving 83,691 envelope terms and 418,455 comparisons \(D_g\le X_g\). No violation occurred. These tests are supplementary and are not used in the proof.

No novelty claim is made, and no external priority search was performed.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note (`NOTE.md`) on unequal sides that was written before Appendix A of [AMR-2026-043](../papers/colonization-balanced-bipartite-core-by-core/paper.md), version 2; the note is not included, and the line numbers refer to it. Scheme S is the payment rule (A.1) of the appendix; the statement about small-side cores before $z$ is Proposition A.1; Lemma L is Lemma A.2; old (Z1) is (A.10), (J) is (A.8), and (UB4) is (A.9). The order in `misc/ce.txt` is included as `programs/unequal_order.txt`. The near-equality classification that the report found incorrect (Section 4 of the note) is not in the appendix. (R) was proved later (Proposition A.3), and (J) and (UB4) were found to be false in general; see [ANS-557](ANS-557-codex-colon-propR.md). The programs and logs written for the review are not included. The names of internal folders were removed or replaced; nothing else was changed. SHA-256 of the original report: `4a2477bd537dbca7ed4b6d7af6c3dad4b80292f22654c69c951f1b7aadf95009`.
