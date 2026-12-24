# REQ-505 — Referee report

**Verdict: Theorem 17.1 is PROVED as a conditional reduction, after the two local corrections below. Both unconditional cases are PROVED. The K lemma remains an unproved conjecture; the numerical searches do not establish it.**

References below use the line numbers of `NOTE17.md`, unless another file is named.

| Claim or step | Reference | Verdict |
|---|---|---|
| Final-phase bound, Lemma 17.2 | Lines 14–15 | **CORRECT / PROVED** |
| Unconditional case (a) | Line 17 | **CORRECT / PROVED** |
| Unconditional case (b) | Line 19 | **CORRECT / PROVED** |
| Choice of supplier and \(a_f\ge M\) | Lines 21–25 | **CORRECT** |
| Allocation inequality | Lines 27–32 | **CORRECT** |
| Nonnegativity of \(P\) | Lines 34–38 | **CORRECT / PROVED** |
| Supplier bound, Lemma 17.3 | Lines 40–41 | **CORRECT / PROVED**, choosing equal-degree ties as explained below |
| Equality in the first case of Lemma 17.4 | Line 43 | **WRONG literally**; replace equality by \(\ge\) |
| Remaining bound in Lemma 17.4 | Lines 43–44 | **CORRECT / PROVED** |
| Local bounds, Lemma 17.5 | Lines 46–49 | **CORRECT / PROVED** |
| K lemma | Lines 53–58 | **Clearly marked CONJECTURE**; its parameter types should be explicit |
| Telescoping | Lines 60–61 | **CORRECT provided “outside \(K\)” excludes \(f\)** |
| Final comparison with \(R(y,j)\) | Lines 62–64 | **CORRECT / PROVED** after those corrections |
| Numerical evidence | Lines 66–74 | **Numerical evidence only**, with the implementation qualifications below |

## 1. Two local corrections

### 1.1 Lemma 17.4: outgoing claims prevent the stated equality

Line 43 states that
\[
a_q\ge xd_q,\qquad \mu_q\le1
\quad\Longrightarrow\quad C_q=xc_q.
\]
The costs and incoming claims vanish, but outgoing claims need not vanish under the definition at line 27.

An exact counterexample is
\[
M=2,\qquad c=(0,4,3),\qquad n=(0,0,3),\qquad
j=5,\quad N=9,\quad x=\frac59.
\]
Using one-based indices,
\[
d=(2,6,5),\qquad f=2.
\]
For \(q=1\), the two intermediate values are \(1\) and \(2/3\), so
\[
e_1=2,\qquad b_1=1,\qquad
a_1=\frac43\ge xd_1=\frac{10}{9},\qquad
\mu_1=\frac59\le1.
\]
There are no leaf costs, the assigned core cost is zero, and no claim is received. However, core \(1\) claims
\[
x-\frac{d_1}{d_2}
=\frac59-\frac13=\frac29
\]
from \(f\). Consequently,
\[
C_1=\frac29>0=xc_1.
\]

**Repair:** replace the first conclusion of Lemma 17.4 by
\[
\boxed{C_q\ge xc_q.}
\]
This is all the final argument needs. It also explains why the frozen numerical checker did not detect the false equality: its `free` predicate tests a lower bound, not equality.

### 1.2 The supplier must be excluded from “outside \(K\)”

Since \(f\notin K\), the ordinary set complement of \(K\) contains \(f\). But \(C_f\) has already funded the telescoping. Thus line 61 must read
\[
\boxed{
\sum_{q=1}^{m}C_q
\ge
\sum_{l\in K}
\min\!\left(\frac{xc_l}{3},
\frac12\log(1+c_l/d_f)+\eta\right)
+
\sum_{q\notin K\cup\{f\}}C_q.
}
\]
The same convention is required subsequently when classifying the remaining cores.

If “outside \(K\)” is interpreted literally, the displayed inequality can fail. Take
\[
M=2,\quad c=(3,3,1),\quad n=(0,0,1),\quad x=1.
\]
Then \(f=2\), \(K=\{3\}\), and
\[
C_3=1-\log3<0,
\]
whereas its proposed minimum contribution is positive. Including \(C_f\) on the right of line 61 would require \(C_3\) to exceed that positive contribution.

The intended exclusion is already suggested by Lemma 17.4’s hypothesis \(q\ne f\). This is a repair of the summation notation, not a missing estimate.

## 2. Allocation and the maximal-degree supplier

Put
\[
W_e=u_e+X_e,\qquad V_q=\min_{q\le e<m}W_e.
\]
For each \(q<m\), \(V_q\le W_q\), hence
\[
\phi(V_q)\ge\phi(W_q).
\]
Let \(\widetilde B\) be \(B\) with its intermediate core costs replaced by these possibly larger assigned costs. Then
\[
\widetilde B\ge B.
\]

All outgoing claims are credited once and debited once. Since
\[
N=d_f+\sum_{q\ne f}c_q,
\]
their cancellation gives
\[
\sum_q C_q
=g(y)+(j-y)-\widetilde B
\le g(y)+(j-y)-B.
\]
Therefore
\[
\sum_q C_q\ge R(y,j)
=(j-y)-(g(j)-g(y))
\]
indeed implies \(B\le g(j)\). The inequality direction in line 32 is correct.

For the supplier,
\[
a_f
=b_f+\sum_{\substack{s\le e_f\\s\ne f}}
(b_f+n_s)\frac{d_f}{d_s}
\ge b_fe_f\ge M.
\]
The last inequality is \(e(m-e)\ge m-1\) for \(1\le e<m\).

Equal-degree ties in the terminal leaf ordering may be chosen freely. Choose \(f\) first in the **descending** degree list, equivalently last among its equal-degree peers in the terminal removal order. Then \(Z_f=0\). This convention should be stated explicitly; it is permitted by Proposition 15.2 and does not change the terminal cost.

Write
\[
L(r)=\log^+(y/r).
\]
Lowering \(a_f\) to \(M\) increases the upper bound on early leaf costs. Thus
\[
g(y)-(\text{all leaf costs at }f)
\ge
\sum_{r=n_f+1}^{n_f+M}L(r).
\]
Indeed, the omitted tail vanishes because
\[
c_f+M=d_f\ge y.
\]
The assigned core cost is at most \(L(n_f+M)\), leaving the first \(M-1\) terms.

Each incoming claim is at most
\[
x\left(1-\frac{(1+n_f)M}{y}\right)^+,
\]
and there are at most \(M-1\) such claims. Since
\[
(1+n_f)M\ge n_f+M-\frac12,
\]
this proves
\[
C_f\ge P\!\left(\frac{n_f+1/2}{y}\right).
\]
This argument includes \(n_f=0\).

For completeness, \(P\ge0\) follows directly. Put
\[
H(z)=\left(1-z-\frac{M-1}{y}\right)^+.
\]
For every \(1\le r\le M-1\),
\[
\log^+\frac1{z+(r-1/2)/y}
\ge
\left(1-z-\frac{r-1/2}{y}\right)^+
\ge H(z).
\]
Consequently,
\[
P(z)\ge(M-1)(1-x)H(z)\ge0.
\]

## 3. The local bounds and the role of degree ordering

The received-claim count remains valid with nonzero leftovers.

A positive claim from \(i\) to \(q\) implies
\[
(b_i+n_q)\frac{d_i}{d_q}<x\le1,
\]
and hence \(d_i<d_q\). If \(i\le e_q\), its summand in
\[
a_q=b_q+
\sum_{\substack{s\le e_q\\s\ne q}}
(b_q+n_s)\frac{d_q}{d_s}
\]
exceeds \(b_q\), and therefore exceeds or equals \(1\). If there are \(F\) such claimants, \(a_q\ge b_q+F\). There are at most \(b_q-1\) later claimants. Thus the total number is at most \(a_q-1\), as well as at most \(M-1\).

Also,
\[
a_q-xM+\text{outgoing claims}
\ge b_q(1-x),
\]
because adding the positive parts cancels every negative summand in
\[
a_q-xM
=b_q(1-x)+
\sum_{\substack{s\le e_q\\s\ne q}}
\left((b_q+n_s)\frac{d_q}{d_s}-x\right).
\]
These facts supply the extension of the NOTE16 argument used in Lemma 17.4. In its first case, costs and incoming claims vanish, giving the corrected conclusion \(C_q\ge xc_q\).

For Lemma 17.5, let \(\alpha=d_lZ_l\). With the descending degree ordering and the tie convention above,
\[
u\zeta_l=\alpha+\frac{d_l}{2d_f}\le\alpha+\frac12.
\]
This is the precise reason that a single evolving \(\zeta\) can bound each terminal loss.

The function \(T\) is increasing and concave, with
\[
T'(s)=\log^+(u/s).
\]
Convexity of the logarithmic cost gives
\[
\text{early leaf cost}
\le u-T(n+a_l+1/2)
\]
and
\[
\text{terminal leaf cost}
\le T(\alpha+n+1/2)-T(\alpha+1/2)
\le T(u\zeta+n)-T(u\zeta).
\]
Moreover,
\[
\phi(V_l)
\le\log^+\frac{u}{n+a_l}
\le T(n+a_l+1/2)-T(n+a_l-1/2).
\]
Combining these inequalities with the outgoing-claim estimate yields the asserted bound when \(a_l<M\).

When \(a_l\ge M\), use monotonicity of \(T\), nonnegative outgoing claims, and the count \(M-1\). This gives the displayed formula with \(a=M\) and \(w=M(1-x)\). For \(l=m\), there are only terminal leaves, giving line 47 directly.

Thus both local bounds are proved independently of the K conjecture.

## 4. A precise statement of the remaining conjecture

Lines 55–58 are understandable using the inherited notation, and they clearly identify the assertion as a conjecture. For a standalone statement, specify that degrees and leaf counts are integers, while \(a\) is real.

An explicit formulation is as follows. Let
\[
M,d_f,d\in\mathbb Z,\qquad
M\ge2,\quad d\ge M+1,\quad
d_f\ge\max(d,2M+1),
\]
and put
\[
c=d-M,\quad M/d_f<x\le1,\quad
y=xd_f,\quad u=xd,\quad
\zeta\ge\frac1{2y}.
\]
Use \(P,T,\eta\) as defined in NOTE17, and write
\[
Q(c)=\min\!\left(\frac{xc}{3},
\frac12\log(1+c/d_f)+\eta\right).
\]

The conjecture consists of these two inequalities:

- **Last core**, with \(n=c\):
  \[
  xc-[T(u\zeta+c)-T(u\zeta)]
  +P(\zeta)-P(\zeta+c/u)\ge Q(c).
  \]

- **Earlier core**, for every integer \(1\le n\le c\) and every real \(1\le a\le M\):
  \[
  \begin{aligned}
  &T(n+a-\tfrac12)-a+w
  -(a-1)x\left(1-\frac{(1+n)M}{u}\right)^+\\
  &\quad-[T(u\zeta+n)-T(u\zeta)]
  +P(\zeta)-P(\zeta+n/u)
  \ge Q(c),
  \end{aligned}
  \]
  where \(w\) is the piecewise expression in line 48.

Every application in the proposed reduction satisfies these hypotheses: positive \(n_l\) implies \(d_l\ge M+1\), the heavy-core assumption implies \(d_f\ge2M+1\), and \(a=\min(a_l,M)\in[1,M]\).

**Neither inequality has been proved here.**

## 5. Telescoping and completion of the conditional reduction

Let \(K=\{l_1,\ldots,l_k\}\) in descending degree order and set
\[
\zeta_{i+1}=\zeta_i+\frac{n_{l_i}}{xd_{l_i}}.
\]
Assuming the K lemma,
\[
C_{l_i}\ge Q(c_{l_i})+P(\zeta_{i+1})-P(\zeta_i).
\]
Adding the supplier bound gives
\[
C_f+\sum_{i=1}^k C_{l_i}
\ge\sum_{i=1}^kQ(c_{l_i})+P(\zeta_{k+1})
\ge\sum_{i=1}^kQ(c_{l_i}).
\]
This also handles \(K=\varnothing\).

Partition the nonsupplier cores into those paid through the linear alternative and the remaining set \(H\), as intended in line 62. Let
\[
Z=\sum_{\text{linear cores}}xc_q.
\]
Their contribution is at least \(Z/3\). Because \(y>M\),
\[
\frac{\{t\}}t\le\frac1{M+1}\le\frac13
\qquad(t\ge y),
\]
so
\[
R(y,j)\le Z/3+R(y+Z,j).
\]

If \(H=\varnothing\), then \(y+Z=j\). Otherwise, Lemma 16.2 gives
\[
R(y+Z,j)
\le\frac12\log\frac{j}{y+Z}+\eta
\le\sum_{q\in H}\frac12\log(1+c_q/d_f)+\eta.
\]
Here \(\lfloor y+Z\rfloor\ge M\), \(j\ge M+1\), and
\[
\frac{j}{y+Z}
=1+\frac{\sum_Hc_q}{d_f+\sum_{\text{linear}}c_q}
\le\prod_{q\in H}(1+c_q/d_f).
\]

It remains to supply the logarithmic terms and one total surplus \(\eta\).

For \(x\le1/2\), every outside-\(K\) core in \(H\) has
\[
C_q\ge\frac12-\kappa_1.
\]
This exceeds its logarithmic target plus \(\eta\). For example, the weaker elementary bounds
\[
\kappa_1\le\frac1{16},\qquad
\eta<0.052,\qquad
\frac12\log2<0.35
\]
already suffice. Every member of \(H\cap K\) supplies its logarithmic target plus \(\eta\) by construction. Thus nonempty \(H\) supplies the required surplus.

For \(x>1/2\), the transferred NOTE16 bound gives
\[
C_q\ge\frac12\log(d_q/M)+h(x)
-\kappa_1[\mu_q>1],\qquad h(x)\ge0.
\]
If \(c_q=0\), its contribution is nonnegative. If \(c_q\ge1\), then
\[
\frac{1+c_q/M}{1+c_q/d_f}
\ge1+\frac1{2M}
>1+\frac1{4M}=e^{2\kappa_1}.
\]
Hence its logarithmic target is covered.

Choose a heavy core \(h\ne f\), which exists by hypothesis.

- If \(h\in K\), including \(h=m\), then
  \[
  \frac{xc_h}{3}>\frac{M+1}{6}\ge\frac12,
  \]
  while its logarithmic alternative plus \(\eta\) is below \(0.402\). Thus it belongs to the logarithmic group and supplies \(\eta\).

- If \(h\notin K\), it is not a zero-cost core, since \(xd_h/M>1\). Its surplus is at least
  \[
  \frac12\log\frac{(M+c_h)^2}{M(M+2c_h)}-\kappa_1.
  \]
  For \(M=2\), this is at least
  \[
  \frac12\log(25/18)\ge\frac7{50}>0.052>\eta.
  \]
  For \(M\ge3\), it exceeds
  \[
  \frac12\log(4/3)-\frac1{24}
  \ge\frac1{12}>0.052>\eta.
  \]

Therefore \(\sum C_q\ge R(y,j)\), and the allocation inequality proves Conjecture 15.3.

Together with the previously established small-\(j\), small-second-leaf-count, and tree cases, this proves the claimed implication to Conjecture II for every complete graph with leaves.

## 6. The two unconditional cases

**Case (a), last occupied core of maximal degree — PROVED.**

Replacing \(n_i\) by zero for \(i<m\) increases the intermediate cost bound: the relevant stage values decrease, and the early-leaf summation ranges increase. Lemma 17.2 bounds the terminal cost by \(g(xd_m)\). The proof of equation (1) in NOTE16 establishes the stronger envelope
\[
(\text{zero-leftover intermediate costs})+g(xd_m)\le g(j).
\]
It therefore applies even when earlier cores actually retain leaves. No K inequality is needed.

**Case (b), \(jd_f/N\le M\) — PROVED.**

For every \(1\le e<m\),
\[
u_e=(m-e)S_e
\ge\frac{e(m-e)}{d_f}
\ge\frac M{d_f}\ge x.
\]
All intermediate core and leaf costs vanish. Hence
\[
B=F\le g(xd_f)\le g(j),
\]
using \(d_f\le N\) and monotonicity of \(g\). This proves the stated result without the K lemma.

## 7. Verification and numerical limitations

**Fresh numerical verification performed:**

- The frozen `steps17.py` was rerun for all **60,000 baseline cases**. Its baseline output was byte-identical to the corresponding frozen block.
- All four **10,000-case controls** were rerun. Every displayed control record in the frozen output was reproduced exactly.
- Independently written `audit.py` checked **20,362 parameter cases**:
  - 5,502 cases exhausting ordered \(c\in\{0,\ldots,4\}^3\), with two heavy cores, every allowed \(n\), and every \(M<j\le N\);
  - 13,360 analogous cases for ordered \(c\in\{0,1,4\}^4\);
  - 1,500 seeded samples with \(M\in\{2,3,4,5,6,8,12,20\}\) and \(c_i\le12M\).

  Geometry, minimizing witnesses, and claims were computed with exact rational arithmetic; logarithmic costs used floating point. The audit checked **23,582 applications of Lemma 17.5 and the explicit K inequality**. No discrepancy below \(-2\cdot10^{-9}\) occurred for the corrected claims. The false equality in Lemma 17.4 failed in **339 cases**.

- Independent `local_k_audit.py` tested **50,000 free parameter tuples**, hence **100,000 branch inequalities**, for
  \[
  M\in\{2,3,4,5,6,8,10,15,25\},
  \]
  integer \(1\le c\le100M\), sampled degrees up to \(100\max(d,2M+1)\), real \(a\in[1,M]\), and admissible \(x,\zeta\). No violation below \(-10^{-9}\) occurred. This search also found a negative numerical margin for the stronger \(xc\) target.

Two implementation qualifications matter:

1. `steps17.py:18–19` uses the assigned core costs \(\phi(V_q)\), so its variable `B` is the larger envelope \(\widetilde B\), rather than exactly Proposition 15.2’s \(B\). Its “identity” checks the cancellation for that envelope.
2. `steps17.py:38` tests the K lemma’s consequence for the actual allocation \(C_l\), not the explicit lower-bound expression in Lemma 17.5. The latter is what `klem3.py` tests.

The frozen timed searches `klem2.py` and `klem3.py` were inspected but not rerun. Their double-precision results, and all additional numerical results above, are evidence only. They provide no uniform certification over the conjectured domain.

No novelty claim or external literature search was made. Methodological limitation: NOTE17’s proof was initially read together with its statement before the argument was reconstructed, so this review did not satisfy the requested derive-before-reading protocol. The audit code was written independently of the author’s implementation.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note in Japanese (`NOTE17.md`, not included), from which Section 6 of [AMR-2026-038](../papers/colonization-complete-graphs-leaves/paper.md) was written, with the two corrections of the report. The K lemma, a conjecture in the note, corresponds to the inequality for one core that is proved in Sections 7 to 10 of the paper; see ANS-509. The programs written for the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `bbf9148a24a53c135d79222c0f6efae594fa7b9a9d5b3b42247e86f9ac0dad4d`.
