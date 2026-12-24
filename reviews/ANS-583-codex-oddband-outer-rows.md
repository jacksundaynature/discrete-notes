# Referee report on NOTE17

The mathematical conclusions of Theorems 4 and 5 are **PROVED**, with the local repair below. The short least-period proof has a **GAP as written**: its assertion that every zero run is nonempty is false when \(\sigma=+1\) and \(D=a\), which (1) permits. Using runs of odd Grundy values repairs the argument without strengthening the hypotheses.

References below are to the submitted `NOTE17.md` and, where explicitly stated, the submitted `paper.md`.

| Requested item | Verdict |
|---|---|
| 1. Theorem 4: reduction, formulas, and zero-preperiod cases | **PROVED**, with the nonemptiness assertion corrected as explained below |
| 2. Theorem 5: \(T\le 2N-3\) in (A), (B) | **PROVED** |
| 3. Short proof of the least periods | **GAP as written; repaired below** |
| 4. Lemma P | **PROVED** |

No counterexample to a displayed formula in Theorem 4 was found.

## 1. Theorem 4

### Stabilization and the last hits

The assertions in lines 62–64 are **CORRECT**.

In row (A), the condition defining \(T\) is exactly that all bits are \(1\). A negative packet at time \(T-1\) would leave a zero bit upon its next arrival, even if it became zero at that arrival. Thus no negative packet exists at time \(T-1\). Subsequently all packets are nonnegative, and after time \(T\) no bit changes.

The conserved sum gives
\[
\sum_w c^t(w)=Ny-(I+1)D>0\qquad(t\ge T),
\]
so positive packets persist. The argument in (B) is the same with signs and bits exchanged. There,
\[
\sum_w c^t(w)=Ny-ID<0\qquad(t\ge T).
\]
Minimality of \(T\) ensures that \(H\ne\varnothing\) when \(T\ge1\).

The translated-profile differences in lines 72–77 follow from Lemma P. In particular, the residual terms \(\mu(t)\) and \(\mu(t+1)\) in row (A) must be retained even after the bits have stabilized. They account for the early-\(T\) branch of the table.

### Reduction to the values at time \(T-1\)

Put
\[
R=N-I-2,\qquad k_A=J+1,\qquad k_B=J+N.
\]

The last-place calculations in lines 90–118 are **CORRECT**. Their essential content is as follows.

**Row (B), \(T\ge1\).** For a hit with \(c_w=-d<0\), the last \(\Psi\)-difference occurs at \(i=T-1\), with
\[
\Psi=T k_B-d,\qquad \Psi'=\Psi+1.
\]
Consequently the largest index at which \(A\) can differ from \(A'\) is
\[
K^\ast=T k_B-m.
\]
The \(\Phi\)-differences end earlier, so \(x_{K^\ast}=x'_{K^\ast}\). Monotonicity in the spatial variable gives
\[
\begin{aligned}
A_{K^\ast}
 &=T(Y+D)-y-D+\max\{w:c_w\le-m\},\\
A'_{K^\ast}
 &=T(Y+D)-y-D+\min H_m-1.
\end{aligned}
\]
In particular \(A'_{K^\ast}<A_{K^\ast}\).

**Row (A), \(T\ge R+1\).** Here \(\mu(T-1)=0\). A hit of value \(d>0\) has its last spatial difference at
\[
i=R-d.
\]
At that place the last discrepant index is
\[
T k_A+(R-d)N+d-1.
\]
This decreases strictly with \(d\), because \(N\ge2\). Hence the minimum hit magnitude \(m\) determines
\[
i_m=R-m,\qquad
K^\ast=T k_A+i_mN+m-1.
\]
At this index,
\[
\begin{aligned}
x_{K^\ast}=A_{K^\ast}
 &=TY+i_mD-y+\min\{w:c_w\ge m\}-1,\\
x'_{K^\ast}=A'_{K^\ast}
 &=TY+i_mD-y+\max H_m.
\end{aligned}
\]

**Row (A), \(T\le R\), \(R\ge1\).** Set \(q_0=R-1\). At time \(q_0\), every surviving positive packet has value at least \(2\). At \(i=q_0\), the positive packets give
\[
\Psi=K^\ast,\qquad
\Psi'=\Phi=\Phi'=K^\ast+1,
\]
where
\[
K^\ast=Rk_A+(R-1)N.
\]
The other differences end no later. Thus
\[
x_{K^\ast}=x'_{K^\ast},\qquad
A_{K^\ast}=RY+(R-1)D,\qquad
A'_{K^\ast}=A_{K^\ast}-y.
\]
This establishes why this branch depends on \(R\), rather than on the actual value of \(T\).

The finite-window extension in lines 79–84 is valid: equality on \(J+1\) consecutive indices propagates through (3). The bounds at the displayed \(v_0,v_1\) supply that window.

### Conversion to the preperiod

The endpoint comparisons in lines 138–148 are **CORRECT**. They give
\[
\begin{array}{c|cc}
&\sigma=+1&\sigma=-1\\ \hline
\text{(B), or early (A)}
&2aK^\ast+a+A_{K^\ast}
&2aK^\ast-A'_{K^\ast}\\
\text{late (A)}
&2a(K^\ast+1)+x'_{K^\ast}
&2aK^\ast+a-x_{K^\ast}.
\end{array}
\]
Substituting the preceding values, together with
\[
a+c=2ak_A+\sigma Y,\quad
b+c=2ak_B+\sigma(Y+D),\quad
h=2aN+\sigma D,
\]
gives exactly all four nonzero-preperiod entries in Theorem 4.

There is one incorrect auxiliary assertion in line 136:

> “\(Z_K\), \(O_K\) are never empty.”

It is false for \(\sigma=+1,D=a\); see Section 3 below. It is unnecessary for these endpoint comparisons. For example, in the first \(\sigma=+1\) case,
\[
x_K\le A'_K<A_K\le x_K+a
\]
ensures that \(a+A_K-1\) belongs to the original \(3\)-block and the translated \(1\)-block. This remains true when the original \(O_K\) is empty. The other displayed comparisons likewise follow from their endpoint inequalities.

Thus deleting that blanket nonemptiness assertion does not alter the preperiod formulas.

### The zero-preperiod cases

Lines 120 and 148 are **CORRECT**.

In (B), \(T=0\) means \(y=0\), so every packet is nonpositive and there are no hits. In (A), \(T=0\), \(I=N-2\) means \(y=D\), every packet has value \(1\), and \(\mu(i)=0\) for \(i\ge0\).

Lemma P proves equality of the translated inverse profiles beyond the initial range. On the initial range the explicit computation in line 120 proves the same equality. Therefore \(x=x'\) and \(A=A'\) everywhere, giving \(\ell=0\).

When \(T=0\) in (A) but \(I\le N-3\), the early-\(T\) formula correctly applies instead; pure periodicity is not asserted there.

## 2. Theorem 5

**Verdict: PROVED.** The proof in lines 152–168 is valid. The bracket argument deserves the following explicit explanation.

Consider row (B), with \(0<y<D\). The conserved balance is
\[
Ny-ID<0.
\]
The rounds therefore cannot terminate with no negative packet remaining. They stop with type J, and the last-state parameters satisfy
\[
Q\ge1,\qquad t_1=N-1-Q,\qquad
N=jQ+oP+jo.
\]
These identities do not require the middle-row balance assumption.

Let
\[
\lambda=j+P.
\]
After the stop, no positive packet remains. The bracket interpretation of paper §11.1 still applies: a one-bit is consumed by the negative packet whose opening bracket matches its closing bracket. Unmatched opening brackets are allowed; their presence causes no difficulty here.

Fix a letter \(Z\) of type J. Read backwards to the first letter \(X\) of type O for which
\[
S(m,n)=m\lambda-nQ\le0,
\]
counting both endpoints.

The counts from paper Lemma 13 apply to this segment: \(S\) is the number of closing brackets minus opening brackets through the last one belonging to \(Z\). There are no opening brackets after the first of those terminal one-bits. If any terminal closing bracket were unmatched when matching within this segment, all opening brackets in the segment would already have been consumed. There would then be more closing brackets than opening brackets, contradicting \(S\le0\).

Thus every one belonging to \(Z\) is consumed by a packet between \(X\) and \(Z\), by time
\[
t_1+(n-1)o+mj.
\]
The offset in case (b1) is correctly included by starting at \(\tau+Q\) and using \(\tau+Q+e=t_1\), as stated in line 160.

It remains to bound \(m,n\). Write \(L=D'-y'\). The negative balance gives
\[
L(\lambda+Q)>D'\lambda.
\]
Reading backwards adds \(L\) modulo \(D'\). If the starting label of \(Z\) is \(z\), the number of O letters among the first \(k\) letters is
\[
\left\lfloor\frac{z-1+kL}{D'}\right\rfloor.
\]
For \(k=\lambda+Q\), this is at least \(\lambda\). Hence the first crossing exists with
\[
m+n\le\lambda+Q.
\]
Immediately before the crossing,
\[
(n-1)Q<m\lambda,
\]
and at the crossing \(m\lambda\le nQ\). These inequalities imply
\[
n\le\lambda,\qquad m\le Q,
\]
exactly as in line 162.

Consequently
\[
\begin{aligned}
T
&\le t_1+(\lambda-1)o+Qj\\
&=t_1+N-o\\
&=2N-1-Q-o\\
&\le2N-3.
\end{aligned}
\]
If all bits were already zero by \(t_1\), the bound follows directly from \(t_1=N-1-Q\).

Exchanging J and O, the signs, and the bits proves the row (A) bound
\[
T\le2N-1-P-j\le2N-3.
\]
The endpoint cases \(y=0,D\) have \(T=0\).

Finally,
\[
\max(N,T)+2\le\max(N,2N-3)+2\le2N
\]
for every \(N\ge2\). Thus \(M\ge2N\) is sufficient in Theorem 4.

## 3. The short least-period proof

### The gap

Line 126 states:

> “The run \(Z_K\) is … and it is not empty.”

This assertion is **WRONG** under the stated hypotheses. Consequently the recovery of a fixed index translation from zero runs has a **GAP**.

Take
\[
N=2,\quad D=a=1,\quad I=1,\quad y=0,\quad M=4,\quad \sigma=+1.
\]
This is row (B), \(T=0\), and the game is
\[
\{1,4,23\}.
\]
The recurrence gives
\[
x_{10}=4,\qquad A_{10}=5,
\]
so
\[
Z_{10}=[25,25),\qquad O_{10}=[26,26).
\]
Both are empty. Moreover,
\[
x_{K+11}=x_K+5,\qquad A_{K+11}=A_K+5
\]
for every \(K\ge0\). This follows by checking the initial recurrence window \(K=0,\ldots,10\) and then inducting through (3). Thus the same obstruction occurs arbitrarily late.

This is a counterexample to the auxiliary nonemptiness assertion, not to the claimed least period.

### Repair for \(\sigma=+1\)

Use the parity of \(g\), rather than its zero runs.

By Lemma 3, the maximal runs of odd Grundy values are exactly
\[
[\,2aK+a+x_K,\ 2a(K+1)+x_K\,).
\]
Every such run has length \(a\). Consecutive odd runs are separated by an even run of length
\[
a+x_K-x_{K-1}\ge a.
\]
They therefore remain distinct and nonempty, including when \(D=a\).

Any late period \(p'\) translates these odd runs by a fixed number \(j\ge1\) of runs. Comparing their starting points gives
\[
p'=2aj+s',\qquad x_{K+j}=x_K+s'.
\]
Within the odd run indexed by \(K\), precisely its first \(A_K-x_K\) entries have value \(3\), and the remainder have value \(1\). This includes the cases where either portion is empty. Periodicity therefore also gives
\[
A_{K+j}=A_K+s'.
\]

This proves exactly the translation statement needed after line 126.

For \(\sigma=-1\), the original zero-run argument is valid: \(D<a\) guarantees that the zero runs and their separating one-blocks are nonempty. Their endpoints recover the same pair translation.

### Completion in row (B)

With the repaired translation recovery, line 128 is **CORRECT**.

Lemma P shows that, in each period of length \(k_B\), the indices with \(x_K<A_K\) form one nonempty interval of length
\[
\max_w|c_w^T|\le I\le N-1.
\]
The interval is proper. Translation by \(j\) preserves its starting indices, so \(k_B\mid j\).

Writing \(j=rk_B\), the established pair invariance forces
\[
s'=r(Y+D),\qquad p'=r(b+c).
\]
Since \(b+c\) is already a period, it is the least period.

### Completion in row (A)

Line 130 is **CORRECT** after translation recovery is repaired.

Take \(t=\max(T,R)\). In a fundamental spatial window, Lemma P gives
\[
\delta(v)=\Phi(v)+N-\Phi(v+D)
 =\min(c,\mu(i))-\min(c,\mu(i+1)).
\]
Thus \(\delta(v)=1\) exactly when \(1\le\mu(i)\le c\). The set
\[
E=\{v:\delta(v)=1,\ \delta(v+D)=0\}
\]
consists of the positions
\[
v(w,t,R-1)
\]
of positive packets. It is nonempty and lies within \(D\) consecutive integers.

If the least period were \((a+c)/n\), \(n\ge2\), the induced pair translation would satisfy
\[
nj=k_A,\qquad ns'=Y.
\]
Both \(Y\) and \(s'\) preserve the late set \(E\). If \(e\) is the last point of one cluster, then \(e+s'\) lies in a later cluster, yielding
\[
s'\ge Y-(D-1).
\]
But \(s'=Y/n\le Y/2\), whereas \(Y\ge MD\ge4D\), a contradiction.

The repaired proof therefore establishes the claimed least periods without Lemma 7, paper §8.3, or Fine–Wilf.

## 4. Lemma P

**Verdict: PROVED.** Lines 31–58 give a valid induction under the stated range conditions.

A positive packet starts at \(N-I-1\) and loses at most one unit per step. Hence
\[
N-I-1-t\le c\le N-I-1.
\]
For \(i<0\), one has \(\mu(i)\ge N-I-1\), so the claimed value is \(\mathrm{old}\). The conversion to time \(t-1\) in line 44 stays inside that induction range and has \(i'>t-1\) and \(\mu(i')=0\).

For \(i\ge0\):

- The nonpositive and zero-input cases of the referenced Lemma 11 proof use only (19), (20), and the fact that the input profile lies between its old and new values. These remain valid in every row.
- At \(t=0,w\le y\), (20) gives \(\Psi=\mathrm{new}\), while \(\Phi=\max(\mathrm{new},\mathrm{old}-1)\) at \(i=0\) and \(\Phi=\mathrm{new}\) thereafter. These are precisely Lemma P’s formulas.
- For \(t\ge1,c>0\), the input packet satisfies
  \[
  c_{\rm in}=c+1-\beta\in\{c,c+1\}.
  \]
  Substitution into (20) gives lines 51–56. The potentially delicate boundary is \(\Phi\) at \(i=t\). If \(\mu(t)>0\), then
  \[
  \mu(t)=N-I-2-t\le c-1,
  \]
  so the term \(\Psi_{i-1}-1\) supplies exactly the required residual \(\mu(t)\). If \(\mu(t)=0\), the value is already \(\mathrm{new}\).

The proof does not use the middle-row balance condition. Lemma P can therefore replace Lemma 11 in the proposed application.

## 5. Independent numerical verification

These are **numerical checks over the stated finite ranges**, separate from the proofs above. The implementations were written from the packet rules, recurrence (3), and mex definition without using the supplied programs.

| Check | Range | Result |
|---|---|---|
| Lemma P, every triple in its range | \(2\le N\le8\), \(1\le D\le10\), all \(I,y\), \(M=\max(N,T)+2\) | 2,275 parameter sets; 1,332,014 triples; no mismatch |
| Lemma P at its minimal \(M\) | \(2\le N\le7\), \(1\le D\le9\), all \(I,y\), \(M=N+1\) | 1,458 parameter sets; 441,210 triples; no mismatch |
| Theorem 5 in (A), (B) | \(2\le N\le16\), \(1\le D\le30\), all \(I,y\) in those rows | 29,421 sets per row; no violation |
| Theorem 4 against direct mex | Grid specified below | 24,752 games; no mismatch in \(\ell\) or least \(p\) |

The mex grid used \(2\le N\le8\), \(1\le D\le10\), all \(I,y\) in (A), (B), and
\[
\begin{array}{ll}
\sigma=+1:&a\in\{D,D+1,2D\},\\
\sigma=-1:&a\in\{2D,2D+1\},
\end{array}
\]
with duplicate values removed, and
\[
M\in\{\max(N,T)+2,\ 2N,\ \max(N,T)+5\}.
\]
The direct computations evaluated 262,022,827 Grundy values in total; the largest individual sequence contained 100,641 entries.

For each game, the checker verified a consecutive tail long enough to extend the proposed period by mex induction, located the last disagreement with that period, and rejected every prime-quotient candidate for a smaller period. Thus the check did not rely on an unverified choice of a “sufficiently long” tail.

The larger packet grid attained \(T=2N-3\) in 855 parameter sets in each row.

The working files are `independent.py`, `supplementary.py`, `mex_check.cpp`, and their logs. All checks were single-threaded, with storage well below 3 GB. The 15 submitted manifest entries matched their SHA-256 hashes; the submitted paper hash also matched the version identified in NOTE17.

Two optional environment operations were blocked: lowering process priority with `nice`, and byte-compilation into Python’s configured cache outside the working folder. No alternative priority-setting or external-cache write was attempted. Neither block affected the completed mathematical checks.

No novelty claim or independent literature audit is made in this report.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note (`NOTE17.md`, not included), written before the text of [AMR-2026-056](../papers/subtraction-games-near-odd-multiple-preperiods/paper.md); its line numbers refer to that note. “`paper.md`” in the report is the text of [AMR-2026-048](../papers/subtraction-games-near-odd-multiple-odd-band/paper.md). The numbers of the statements changed: Theorem 4 of the note is Theorem 1 of the paper, Theorem 5 is the bound for T in Corollary 4, Lemma P is Lemma 1, and (28) is (20). The repair with the runs of odd values is used in the paper, with credit (Sections 5 and 12). The comparison of x and x′, which the report accepts, is not valid in the note for K < N, where x′ can be negative; the paper has a condition for it (Section 3), which ANS-592 checked. No theorem is affected. The programs written for the review are not included. The names of internal folders were removed, and the word “frozen” was replaced by “submitted”; nothing else was changed. SHA-256 of the original report: `cc3393b8b5a2c2a61dd467167fbb6d7033167b2df263a9eadb7adad384e27074`.
