# Referee report: AMR-2026-048

**Overall verdict: Theorems 1, 2 and 3 are PROVED under their stated hypotheses.** The rewritten finite-to-infinite arguments close the earlier substantive gaps. Section 10’s enlarged range repairs the missing endpoint correctly.

There is one scope gap in the explanation at line 70: the two families with \(M=1\) do not establish that a threshold uniform in \(a\) is impossible under the present restriction \(M\ge2\). This does not affect the theorem, which correctly permits dependence on \(a\).

All line references below are to the submitted `paper.md`.

| Requested item | Verdict |
|---|---|
| 1. Section 10, including the corrected Lemma 11 and Theorem 2 | **PROVED / CORRECT** |
| 2. Lemma 3 and the \(a\ge2D\) part of Lemma 4 | **PROVED / CORRECT** |
| 3. Lemma 7(A) and finite-to-infinite transfer in all three cases | **PROVED / CORRECT** |
| 4. Incorporation of ANS-564/567/570 | **CORRECT**, with the scope qualification at line 70 described below |
| 6. Section 11, Theorem 3, and the sufficient threshold \(M\ge2N\) | **PROVED / CORRECT** |
| 5. Theorem 1, including equality rows and the preperiod increment | **PROVED / CORRECT** |

**Review limitation.** This was a non-blind textual review: I read supplied arguments before completing every independent derivation. Thus I do not claim full compliance with the stronger proof-first independence protocol. The independent numerical programs were written from the definitions and import none of the supplied mathematical programs.

## 1. Section 10 and Theorem 2

**PROVED — lines 624–760.**

### Inverse recurrence and the corrected range

The inverse recurrence (20), lines 624–635, is correct. The term \(\Phi(v)+1\) can be omitted from the minimum defining \(\Psi(v)\), since \(\Psi(v)\le\Phi(v)\). The omission of the long term from the maximum defining \(\Phi(v)\) when \(v\le Y\) is also necessary and correct.

The inverse functions exist: if the nondecreasing integer sequence \(x_K\) were bounded, it would eventually equal a constant \(L\). Then (3) would eventually give \(A_K=L+Y\), and subsequently \(x_K=L+Y\), a contradiction.

**Lemma 11’s added endpoint is the correct repair.** In line 659, rewriting a negative-\(i\) triple at the preceding level can give
\[
i'=M,\qquad w'=w+y-D\le y
\]
when \(i=-1\) and \(w+y>D\). Consequently, the endpoint \(i=M,\ w\le y\) is required for the induction to close. The enlarged range at lines 643–646 includes exactly this case.

The endpoint also works in the base case: at line 669, when \(i=M\) and \(w\le y\),
\[
v-Y=MD+w-y\le MD,
\]
so the initial inverse values used there remain valid.

### Lemma 11’s three packet cases

**CORRECT — lines 649–695.**

For a negative packet, the incoming packet is negative too. Substitution into (20) gives the stated transitions:
\[
\Phi:\ i=t,\qquad \Psi:\ i=t+1.
\]
The distinction between \(i<t\) and \(i\le t\) is correct.

For a positive packet, the drop recurrences at lines 682 and 688 give
\[
a_k=\bar a'_{k+1-\beta},\qquad
a'_1=a_1,\qquad
a'_k=\max(a_k,a_{k-1}+1).
\]
The bounds at line 693 establish
\[
\Lambda\le a_k\le\Lambda+k-1.
\]
In particular, both inverse functions have reached their new values once \(i\ge N-I-2\).

The zero-packet case correctly includes absorption of an incoming packet of magnitude one. The three possibilities listed at line 695 exhaust this case.

Formula (22), lines 697–703, is also correct. Tracing a surviving packet backwards uses its unchanged sign throughout its history. For packets that have already vanished, replacing their encountered bits by the bounds \(0\) and \(1\) gives precisely the stated one-sided estimates.

### The last nonfinal indices

**CORRECT — lines 707–740.**

At time \(T-1\), every surviving packet has magnitude one. Lemma 11 therefore gives the final discrepancies listed at lines 709–710, including the positive-packet cutoff
\[
i^\ast=N-I-3.
\]

The resulting indices
\[
K^-=T(J+N)-1,\qquad
K^+=T(J+1)+i^\ast N
\]
are correct. The monotonicity argument at line 720 justifies passing from the largest discrepant inverse level to finality of both \(x\) and \(A\) after \(\max(K^-,K^+)\). Its additional conclusion concerning \(x_{K^-}\) is valid.

All four endpoint evaluations (a)–(d) are correct. In particular, the predecessor needed for (d) can have \(i=i^\ast-1=-2\); the assumed bound on \(M\) includes it in the range.

### Conversion to the least preperiod

**CORRECT — lines 744–760.**

The final periodic word \(g_0\) has the least period already determined in Section 9. If \(n_0\) is the last place where \(g\ne g_0\), then
\[
g(n_0+p)=g_0(n_0+p)=g_0(n_0)\ne g(n_0),
\]
while every later place agrees with \(g_0\). Thus \(\ell=n_0+1\).

The four last-disagreement calculations at lines 752–758 give exactly the four entries in Theorem 2. The comparison at line 760 correctly selects the larger candidate when both packet signs survive until \(T-1\). Its use of \(a\ge2D\) for the negative sign is legitimate.

The explicit threshold also follows: Lemma 11 establishes the final inverse values beyond level \(T-1\), without requiring a further large-\(M\) invocation of Lemma 5. Hence
\[
M\ge\max(N,T)+2
\]
suffices for the asserted period and, within the stated sign-dependent scope, the preperiod formula.

The extension of the **period** conclusion to \(D<a<2D\) at line 744 is valid. The corresponding preperiod extension and exception remain numerical observations, as the paper states.

## 2. Grundy letters in Lemmas 3 and 4

**PROVED — lines 229–281.**

In Lemma 3, the argument for \(B_K\) supplies both a zero option and a one option. The comparison inequalities place this entire block between consecutive moved \(B\)-blocks, excluding an option of value \(2\). Its mex is therefore \(2\).

For \(B^\ast_K\), the short option \(n-a\) lies in \(B_K\), while the two cap/maximizer arguments supply options of values \(0\) and \(1\). Thus its options contain \(0,1,2\), and its value is \(3\).

The same-unit short option causes no induction problem: \(n-a<n\).

For Lemma 4, the additional argument at line 281 is correct when \(a\ge2D\):

- \(n\in B_K\) implies \(n-a\in B^\ast_{K-1}\), giving value \(2\) by induction and hence \(g(n)=3\).
- For \(n\in B^\ast_K\), the estimates exclude all moved \(B^\ast\)-blocks. Since the other block types have values \(0,1,3\), no option has value \(2\), and \(g(n)=2\).

Absent moved blocks at the birth of a delayed term are simply omitted. They create no missing option.

These stronger letter statements therefore support their uses in Sections 8 and 10.

## 3. Lemma 7 and the finite-to-infinite transfer

**PROVED — lines 355–457.**

### Case (H)

At line 363, Lemma 5 is used only through the fixed horizon \(T+1\). It supplies a consecutive interval longer than the recurrence memory on which \(x=A=u\).

The pair \((u,u)\) itself satisfies (3), because
\[
\alpha u\le u\le\beta u.
\]
Forward induction in \(K\) therefore extends the equality indefinitely. No infinite-horizon use of Lemma 5 remains.

### Case (B)

The earlier-region lower bounds in (13) are now explicit. The choice of \(T_1\) at line 365 is possible because \(\beta^N\) lowers every coordinate by the same positive integer.

The backward defect argument, lines 382–402, is valid. Each backward turn increases \(s\), whereas a defect with \(s\ge N\) would imply
\[
D<w_k-w'_k
  =w_k-w_{k-I}-y
  \le D-y,
\]
which is impossible.

Most importantly, Claim 2 now propagates Claim 1 and the late identities **together**, starting from finite seed intervals. The estimate at line 409 forces
\[
x_K=A_{K-J}+Y,
\]
then the maximum recurrence forces
\[
A_K=P_K=A_{K-J-N}+Y+D,
\]
and this supplies the next instance of \(A_K\le A_{K-N}+D\). This closes the finite-to-infinite gap.

### Case (A): the rewritten map

**CORRECT — lines 414–457.**

The map \(\Theta\) is well defined for \(N\ge2\), which is automatic in strict case (A). Its short dependencies precede \(k\), and its long dependencies belong to the input pair. Monotonicity preserves \(\mathcal W\).

The barrier inequalities at line 437 are correct, including the first block \(j=0\). Hence every iterate equals \(v\) beyond \(k_2\), and only the fixed finite interval \([k_0,k_2)\) can vary.

The actual-recurrence transfer at line 439 is the essential repair. The windows
\[
[\kappa,\kappa+J]
\]
have \(J+1\) integer places; their physical translates by successive multiples of \(J+1\) cover the subsequent indices consecutively. The sole input beyond the preceding window is correctly identified as
\[
B_{t-1}(\kappa+J+1)=B_t(\kappa)+Y.
\]
Its value has already been determined at the beginning of the current window. Thus the induction covers **all** later rounds for a fixed \(M\).

The extremal-chain argument excludes nonconstant cycles of \(\Theta\). In each exceptional combination that does not decrease the position, equality forces the purported nonzero extremum \(F_i(k)\) to be zero. The resulting contradiction is valid.

Finally, line 457 correctly removes dependence of the stabilization turn on \(M\): the active window, its normalized rule, and its initial profile are independent of sufficiently large \(M\), using Lemma 8(a).

## 4. Earlier corrections and the preperiod increment

### Threshold wording and the two families

**Theorem wording CORRECT; scope GAP in its motivation — lines 30 and 70.**

Theorem 1 now correctly allows
\[
C=C(a,N,\sigma,D,I,y).
\]

The two displayed \(M=1\) families have the correct values:
\[
\begin{aligned}
\{a,5a+1,7a+2\}:&\quad(\ell,p)=(9a+2,\,4a+1), &&a\ge1,\\
\{a,5a-1,7a-2\}:&\quad(\ell,p)=(8a-1,\,4a-1), &&a\ge2.
\end{aligned}
\]
The earlier reports supply word certificates for these identities.

However, line 70 says:

> “The bound \(C\) depends on \(a\).”

The examples following it have \(M=1\), whereas the present global assumptions require \(M\ge2\). They therefore do not prove necessity of that dependence **within the present restricted domain**.

A sufficient wording repair is:

> The threshold in Theorem 1 is allowed to depend on \(a\). If \(M=1\) is also allowed, the following two families show that no threshold uniform in \(a\) works.

No change to Theorem 1 or its proof is needed.

### Slope and Lemma 8

**CORRECT — lines 40–42, 461–477 and 533–535.**

The slope wording now distinguishes the integer slope in \(c\) from the increment, which is a multiple of \(h\).

Lemma 8(a) correctly normalizes the delayed terms to fixed offsets in the preceding turn. For Lemma 8(b), the additional negative-sign argument covers \(a<2D\): a high-valued short chain inside a clean stretch has bounded length, so its remaining dependence comes from the preceding turn. The boundary profile then follows from the mex recurrence.

At line 535, the last mismatch is localized to finitely many bounded neighborhoods of turn boundaries. Both the profiles and the comparison offsets are independent of sufficiently large \(M\). Consequently,
\[
\ell(M)=iMh+\nu+1
\]
eventually, or \(\ell=0\). This proves
\[
\ell(c+h)-\ell(c)=ih.
\]

For formal precision, lines 463–465 should restrict the assertions to indices where the original sequences are defined. This matters at \(t=0\) with negative \(k\) or \(\nu\); it is a domain clarification, not a substantive proof gap.

### Corrected examples

**CORRECT — line 847.**

| Game | \(\ell\) | Actual \(p\) | Table prediction |
|---|---:|---:|---:|
| \(\{3,16,23\}\) | 29 | 13 | 26 |
| \(\{3,28,97\}\) | 365 | 25 | 100 |

The actual and predicted periods are no longer reversed.

## 6. Section 11 and Theorem 3

**PROVED — lines 766–834.**

The round invariant
\[
N=jQ+oP+jo,\qquad \tau=N-1-P-Q
\]
is preserved by both round transformations. Therefore a type-J stop satisfies
\[
t_1=N-1-Q.
\]

### Bracket matching

**CORRECT — lines 786–792.**

Continuing the cycle periodically permits multiple circuits. At each cell, putting the closing bracket before its opening brackets correctly represents that the cell’s initial one can be consumed before the packet initially occupying that cell returns.

The matching is the usual stack matching: the closest still-active packet behind a one consumes it. The first opening bracket of \(X\) is matched last among \(X\)’s brackets. Its matching position is consequently the first positive \(s\) satisfying
\[
\sum_{i=1}^{s}b(z+iy)
=\sum_{i=0}^{s-1}|c(z+iy)|.
\]
Both endpoint conventions in (25) are correct.

### Lemma 13, especially (b1)

**CORRECT — lines 798–812.**

In (b1), put \(e=P-Q\), with \(0<e<o\). Starting at \(\tau+Q\), replacing the first \(e\) future zero cells ahead of each J-packet by ones in advance preserves every negative packet’s extinction time: a negative packet behind that J-packet reaches each such cell later, while the next packet ahead starts beyond those cells.

Each J then accounts for \(j+e\) ones, and its preceding O-packet has zero residual capacity. After a complete segment ending at J, the balance is
\[
m(j+e)-(n-m)Q=m(j+P)-nQ=S(m,n).
\]
The first zero lies \(S(m,n)\) cells before that segment’s end. Including the displacement \(e\) and using \(\tau+Q+e=t_1\) gives exactly (26), without an extra time step.

### Counting and the bound

**CORRECT — lines 816–834.**

Put \(\lambda_J=j+P\). The total balance gives
\[
y'(\lambda_J+Q)\ge D'Q.
\]
Starting from an O-letter, the first \(k\) letters contain at least \(\lfloor ky'/D'\rfloor\) J-letters. Thus a first nonnegative balance occurs by \(k=\lambda_J+Q\).

At that first crossing, the preceding negative balance gives
\[
(m-1)\lambda_J<nQ,
\]
and the argument at line 824 correctly yields
\[
m\le Q,\qquad n\le\lambda_J.
\]
Consequently,
\[
T\le t_1+(\lambda_J-1)o+Qj
  =t_1+N-o
  =2N-1-Q-o
  \le2N-3.
\]

The type-O exchange is valid. An explicit relabeling \(v'\mapsto D'+1-v'\) changes the rotation to addition by \(D'-y'\), so the same counting argument applies.

Therefore, for \(N\ge2\),
\[
\max(N,T)+2\le2N.
\]
Theorem 2 holds for \(M\ge2N\), retaining its negative-sign hypothesis \(a\ge2D\). The separate \(N=1\) calculation gives \(T=0\) and permits \(M\ge2\). Since \(0<r<h\), the stated sufficient condition \(c\ge2Nh\) follows.

## 5. Theorem 1 as stated

**PROVED — lines 30–40, with Sections 2–9.**

The repaired Lemma 7 gives the proposed eventual periods. Lemmas 3 and 4, together with the bounded-chain arguments for the remaining negative-sign range, establish periods of the full Grundy sequence.

The least-period arguments also close:

- In strict cases (A) and (B), the long clean stretch and Fine–Wilf argument force equality of adjacent regular states if a proper divisor were a period. Equation (17) justifies that equality, contradicting the strict row inequality.
- In case (H), zero runs recover the state translation (18).
- At the equality boundaries, the jump-grid lower bound matches the gcd upper bound.
- In the strict middle row, Lemma 10 and the translated inverse values force \(n=1\).

Lemma 8 and Section 8.5 prove the asserted integer preperiod increment. No unproved rotation-symmetry assertion or extension of Theorem 2 to \(a<2D\) is needed.

## Numerical verification and execution limits

**NUMERICAL evidence, separate from the proofs above.**

All **25** entries in `SHA256SUMS` matched. The paper’s SHA-256 is:

```text
ec89e6be79466983532d85c19d9f9efe8ce35e1c6dd3802b6f69a3cb6679a6f1
```

The independent checker passed all five modes with exit code zero.

| Check | Range and result |
|---|---|
| Inverse recurrence and Lemma 11 | \(N\le5,\ D\le6\), every \(I,y\) in (H), \(M=\max(N,T)+2\): **151 parameter sets**, **17,904 triples**, including **1,096 added-endpoint triples**; no failure |
| Section 10 extrema | All **76** sets with \(T>0\) in that range; no failure |
| Word lemmas | \(N\le4,\ D\le4\), every \(I,y\), \(M=2,3\), \(a\in\{D,D+1,2D\}\), retaining \(a\ge2D\) for the negative sign: **800 positive-sign and 252 negative-sign games**, **651,215 positions**; no failure |
| Theorem 2 by direct mex | \(N\le4,\ D\le4\), every (H) parameter, the same \(a\)-choices and sign restrictions, \(M=2N\): **234 games**; periods and preperiods all matched |
| Section 11 | \(2\le N\le10,\ D\le12,\ 0<y<D\), every (H) parameter: **700 sets**, **1,280 round states**, **1,316 packet extinction times**; (25), (26), and the bound all matched |
| Case (b1) coverage | **24 stopping cases**, including **38 surviving-packet checks** of (26); no failure |
| Theorem 1 and affine increment | \(2\le N\le4,\ D\le3\), every admissible \(I,y\), \(a\in\{D+1,2D\}\), both signs, \(M=4N+10,4N+11,4N+13\): **279 groups / 837 games**, including **54 groups with negative sign and \(a<2D\)**; no failure |
| Two \(M=1\) families | Positive sign \(1\le a\le100\); negative sign \(2\le a\le100\); all stated values matched |

Direct computations certified indefinite periodicity using a full recurrence-memory window, determined the primitive period, and located the last mismatch. The largest generated word in the increment check contained **24,448 values**.

The source and results are retained in `independent_check.py`, the `independent_*_verified.json` files, and `verification_summary.json`. All checks ran sequentially; measured maximum child RSS was below **13 MiB**. No subagents or Lean processes were used. No independent literature or priority audit was undertaken.

**Execution limitation:** the sandbox denied `nice`’s priority adjustment. The full supplied verification suite was therefore not replayed through that execution path, and the denied operation was not retried. The small independent checks above completed successfully.

Verification recorded at **2026-12-24 20:16:44 JST**.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-048](../papers/subtraction-games-near-odd-multiple-odd-band/paper.md) before its last changes; the SHA-256 in the report is that of the submitted text. After it the paragraph on the bound C in Section 1 was corrected as the report asks, the clause on the indices in Lemma 8 was added, and the statements on the review were brought up to date; the README of the paper lists all changes. No proof was changed. A table in Section 1 was removed, so that from line 84 of the submitted text on the line numbers of the published text are smaller by 11 than those in the report. The reports ANS-564, ANS-567 and ANS-570, which it mentions, are in this folder; they are about earlier notes. The notes and the programs of the reviewer are not included. The request number was removed from the title, and the name of an internal folder was replaced in one place; nothing else was changed. SHA-256 of the original report: `754a79d798c47ecf5b4a396cf43b021037574440bb3783bf8f658a011afbb206`.
