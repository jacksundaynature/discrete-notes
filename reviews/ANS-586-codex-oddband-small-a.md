**Referee report on NOTE18 and revised NOTE19**

The conclusions of Theorems 6 and 7 are **PROVED**, with one local repair to the range used in NOTE18’s proof of Lemma R. No counterexample to either theorem’s formulas was found.

References are to the submitted `NOTE18.md`, `NOTE19.md`, `NOTE17.md`, and, where specified, `paper.md`.

| Requested item | Verdict |
|---|---|
| NOTE18 Lemma Q | **PROVED** |
| NOTE18 Theorem 6, including both exceptions | **PROVED**, with the range repair below |
| NOTE18 Lemmas R and S | **GAP as written in Lemma R’s range; repaired below. Lemma S is PROVED with that repair** |
| NOTE19 Lemma C and the maximizing letters | **PROVED** |
| NOTE19 Theorem 7, including \(P=0\) and both \(T=t_1\) exceptions | **PROVED** |
| Exact attainment of NOTE17’s bound (28), and rederivation of \(T\le2N-3\) | **PROVED** |
| Dependence on the unrepaired parts identified in ANS-583 | **None** |

**Review limitation.** This was a non-blind review: I read the supplied proofs before completing every independent derivation. Thus I do not claim full compliance with the stronger proof-first independence protocol. The numerical checks below use definition-based referee programs and import none of the authors’ mathematical programs.

**1. NOTE18: inequalities (29)–(31) and Lemma Q**

**PROVED — lines 22–45.**

The three inequalities are correct:
\[
\begin{aligned}
A_i&\le x_{i-J-2}+Y+D+E &&(i\ge J+2),\\
A_i&\le x_{i-2}+D+e &&(i\ge2),\\
A_i+Y&\le x_{i+J-1}+D+e &&(i\ge0),
\end{aligned}
\]
where \(e=E\) for \(I\ge1\), and \(e=y\) for \(I=0\).

For (29), consider the three possible maximizing terms defining \(A_i\). The terms \(x_{i-1}\) and \(Q_i\) are bounded using (6). For \(P_i=x_{i-N}+D\), when \(i-N\ge J\),
\[
x_{i-N}\le A_{i-N-J}+Y
          \le x_{i-J-2}+E+Y
\]
by (8). Otherwise \(i\le J+N-1\), and the initial formula gives
\[
P_i=D\lfloor i/N\rfloor\le(M+1)D\le Y+D.
\]

The simultaneous induction for (30) and (31) is valid. In (30), the only term requiring the other inequality is \(Q_i\), for which (31) is invoked at the strictly earlier index \(i-J-1\). For (31), the three terms defining \(x_{i+J-1}\) are bounded below by
\[
A_i+Y,\qquad A_i+Y-D-e,\qquad A_i+Y-D,
\]
using (30) and (10). The initial cases \(i=0,1\) follow from (4).

Lemma Q then follows by induction on the game position. Lemma 4 supplies options of values \(0\) and \(1\) independently of \(a\ge2D\). To obtain the standard values, it suffices to exclude an option from \(B^\ast_K\) into an earlier \(B^\ast\)-block:

- For move \(b\), (11) supplies the needed bounds because \(D+E\le a\).
- For move \(a\), (30) supplies \(A_{K+1}\le x_{K-1}+a\).
- For move \(c\), (29) and (31) supply the two endpoint bounds.

Under either hypothesis of Lemma Q, \(D+e\le a\). Earlier \(B^\ast\)-blocks therefore have value \(2\), and earlier \(B\)-blocks value \(3\); the mex calculation closes the induction.

The replacement of the “maximum” comparison in paper §10.3 is also **CORRECT — NOTE18 line 47**. Ordering the candidate positions by their units avoids the additional use of \(a\ge2D\). Within a common unit, the relevant \(B\)-position precedes the relevant \(B^\ast\)-position.

Consequently \(\ell=f\) throughout the case covered by Lemma Q.

**2. NOTE18 Lemma R: range gap and repair**

There is a **GAP as written — lines 57–69**.

Line 57 says:

> “the formulas of Lemma P are true in all levels \(t\ge0\) for \(i\ge-1\).”

This must retain an upper restriction on the representation. It is false for unrestricted \(i\ge-1\).

For example, take
\[
N=3,\quad D=3,\quad I=0,\quad y=2,\quad M=5,\quad a=4.
\]
These parameters lie in the exceptional region under discussion. At
\[
v=v(1,0,6)=34,
\]
the unrestricted reading of the profile formula predicts
\[
\Phi(v)=\Psi(v)=34,
\]
whereas recurrence (3) gives
\[
\Phi(34)=\Psi(34)=33.
\]

There is also a boundary issue with applying line 69 using an arbitrary canonical representation. For the same parameters,
\[
v=v(3,0,4)=30,\qquad J=15,\qquad Y=17.
\]
Directly,
\[
\Phi(30)=30,\qquad \Psi(v-Y+D)=\Psi(16)=16,
\]
so
\[
\delta=16+15-30=1,
\]
rather than the asserted \(N=3\) for \(w>y\). This does not contradict Lemma R’s conclusion, but the displayed case calculation needs a representation convention.

A sufficient repair is to use the overlapping level windows
\[
\mathcal W_t=
[\,v(1,t,-1),\,v(1,t+1,-1)\,).
\]
Every integer in \(\mathcal W_t\) has a unique representation with
\[
-1\le i\le M-2,
\qquad\text{or}\qquad
i=M-1,\quad w\le y.
\]
These windows have length \(Y=MD+y\) and partition the integers from \((M-1)D+1\) onwards.

With this convention:

- Both \(v\) and the required \(v-D\), \(v-Y+D\) representations remain within the inherited upper range of Lemma P.
- In line 69, \(t=0,\ w>y\) implies \(i\le M-2\), which makes its initial-range calculation valid.
- In the numerical example above, \(30=v(1,1,-1)\); it is handled by the \(t\ge1\) calculation instead.

The extension to all subsequent windows is justified under Theorem 6’s threshold. In (H), the inverse profiles are final after level \(T\). In (A), the profile comparison and recurrence propagation from NOTE17 §§3–4 give invariance from level \(\max(T,N-2)\). Since
\[
M\ge\max(N,T)+2,
\]
these starting levels and the next level are within Lemma P’s proved finite range. Thus no unrestricted-\(i\) extension is needed.

**Lemma R is PROVED with this repair.**

For move \(a\), an overlap implies
\[
\Psi(v+D)-\Phi(v)\le1,
\qquad v=x_{K-1}+1.
\]
In the repaired windows, the expression in lines 61–65 is at least \(2\), except for \(t=0,i=-1\). There,
\[
\Phi(v)=J,\qquad \Psi(v+D)=J+1,
\]
which forces \(K=J\).

For move \(c\), an overlap implies
\[
\Psi(v-Y+D)+J-\Phi(v)\le0.
\]
The initial-window expressions are positive. In subsequent windows, line 72 is positive unless
\[
i=-1,\qquad t=1,\qquad c=N-1.
\]
In that case,
\[
\Phi(v)=2J+1,\qquad \Psi(v-Y+D)=J+1,
\]
and the two endpoint inequalities force \(K=2J\).

Thus the only possible \(B^\ast\)-to-\(B^\ast\) overlaps are exactly those stated in Lemma R.

**3. NOTE18 Lemma S and Theorem 6 for \(N\ge3\)**

**PROVED — lines 79–112, using the repaired Lemma R.**

Formula (32) is correct. In particular, all the intervals listed in Lemma S lie inside their stated blocks, and their lengths are positive because \(a<D+y\).

The induction describing nonstandard values is exhaustive:

- On \(B_K\), nonstandardness is inherited precisely from the \(a\)-option in \(B^\ast_{K-1}\).
- On \(B^\ast_K\), nonstandardness occurs precisely when an option has value \(2\): either a standard \(B^\ast\)-value or a nonstandard \(B\)-value.

Lemma R reduces the first source to units \(J\) and \(2J\). At \(J\), it creates
\[
m\in[a-Y,-(M-1)D).
\]
At \(2J\), the relevant earlier value in \(B^\ast_J\) is already nonstandard, hence is \(3\), so it creates no new nonstandard value.

Propagation through move \(a\) produces the first two families of Lemma S. Propagation through move \(b\) produces the third family only for \(e=1\); for \(e\ge2\), the target lies outside the relevant \(B^\ast\)-block.

The exclusion of propagation through move \(c\), line 102, is valid:
\[
\Psi(MD+Y+1)=2J+N
\]
implies
\[
A_{K+1}\le MD+Y
\]
throughout the index range where such propagation could occur.

Therefore the nonstandard positions are **exactly**
\[
\begin{array}{ll}
B^\ast_{J+e}:&
m\in[a-Y,-(M-1)D),\quad 0\le e\le N-2,\\[2mm]
B_{J+e}:&
m\in[-Y,-(M-1)D-a),\quad 1\le e\le N-2,\\[2mm]
B^\ast_{J+N}:&
m\in[a-Y-D,-MD).
\end{array}
\]

Their last position is
\[
n_1=2a(J+N)-MD-1,
\]
with value \(3\). Hence
\[
n_1+1=c+h+D-a+y.
\]

The preperiod argument in lines 106–110 is correct. From \(f\) onwards the block labels agree under translation by the stated period. At \(f-1\), the structural discrepancy remains a value at least \(2\) versus \(1\), regardless of standardness. If \(n_1\ge f\), then \(n_1+p>n_1\) is standard and belongs to the corresponding \(B^\ast\)-block, giving
\[
g(n_1)=3,\qquad g(n_1+p)=2.
\]
After both cutoffs, the words agree. Thus
\[
\boxed{\ell=\max(f,c+h+D-a+y)}.
\]

The comparison in line 112 is also correct:

- In (H), the initial positive packets have magnitude \(N-1\), so \(T\ge N-1\ge2\). The positive candidate for \(f\) is after unit \(J+N\).
- In late (A), \(T\ge N-1\) gives \(K^\ast\ge2J\), again after that unit.
- In early (A), \(N\ge4\) gives \(K^\ast\ge2J+2\).

Consequently **all nonstandard positions precede \(f\) when \(N\ge4\)**.

The only remaining case is \(N=3\), early (A), namely \(T\le1\). Here
\[
f=a+c+y,
\]
and
\[
(c+h+D-a+y)-f=h+D-2a=4a>0.
\]
After one step the one-bits occupy \(1,\ldots,\min(2y,D)\), so \(T\le1\) is equivalent to \(2y\ge D\). This proves precisely the second exception.

**4. NOTE18: \(N=2\)**

**PROVED — lines 116–132.**

Lemma P gives \(x=A\), so there are no \(B\)-blocks.

For \(0<y<D\), the first step either annihilates all positive packets in (H), or makes every bit \(1\) in (A). Thus \(T=1\). The structural cutoff is
\[
f=2a(J-1)+a-(M-1)D.
\]
The position
\[
n_1=f+a-1
\]
lies in \(B^\ast_J\), and its \(a\)-option is the last position of the standard block \(B^\ast_{J-1}\). Therefore \(g(n_1)=3\).

In (H), the overlap calculation leaves exactly the nonstandard part of \(B^\ast_J\) ending at \(n_1\). Hence
\[
\ell=n_1+1=f+a.
\]

In (A), the argument in lines 128–130 correctly proves
\[
g(n)=g(n+a+c)\qquad(n>n_1).
\]
If an intermediate option belongs to \(B^\ast\), its value is the complementary value \(5-g(n)\), and the second mex operation returns \(g(n)\). Otherwise the stated endpoint comparisons exclude an earlier \(B^\ast\)-option and both values are \(2\).

At the cutoff, \(x'_{J-1}=x_{J-1}+D-y>x_{J-1}\) excludes one possible high-valued option, and \(a>D\) excludes the other. Hence
\[
g(n_1+a+c)=2\ne g(n_1).
\]
The least-period divisibility argument then gives \(p=a+c\) and
\[
\ell=f+a.
\]

For \(y=D\), the same comparison applies from the beginning, giving
\[
T=0,\qquad \ell=0=f,\qquad p=a+c.
\]
Thus this endpoint is correctly excluded from the first exception.

This completes Theorem 6, including the sufficient threshold \(M\ge2N\).

**5. NOTE19 Lemma C**

**PROVED — lines 20–26.**

For \(z\in\mathbb Z\), membership in the J-interval modulo \(D'\) is expressed by
\[
[\,z\bmod D'\in\{1,\ldots,y'\}\,]
=
\left\lfloor\frac{z-1}{D'}\right\rfloor
-
\left\lfloor\frac{z-1-y'}{D'}\right\rfloor.
\]
Summing along \(z=v'+ky'\) telescopes and gives
\[
\mathrm{cnt}(v',L)
=
\left\lfloor\frac{u+Ly'}{D'}\right\rfloor
-\left\lfloor\frac{u}{D'}\right\rfloor,
\qquad u=v'-1-y'.
\]
Therefore
\[
\mathrm{cnt}(v',L)\ge\left\lfloor\frac{Ly'}{D'}\right\rfloor,
\]
with equality for every \(L\) at \(v'=y'+1\).

The backward version is correct as well. Subtracting \(y'\) is adding \(D'-y'\), and translating the O-interval gives equality for every window length at the normalized letter \(v'=1\).

Neither argument requires coprimality.

**6. NOTE19 Theorem 7 in row (H)**

**PROVED — lines 30–44.**

Use the normalized final state, after the prescribed exchange for type O, and write
\[
\lambda=j+P.
\]

The two exceptions are correct:

- If \(Q=0\), no packet survives the stop.
- If \(P\ge Q\) and \(2y'=D'\), J and O alternate, and every O is immediately followed by a J. Every negative packet has therefore vanished by \(t_1\); the disappearing J-packets establish \(T=t_1\).

Otherwise there are surviving negative O-packets.

For an allowed O-letter \(X\), let \(n_X(k)\) count the O-letters through its \(k\)-th subsequent J. Lemma C gives
\[
n_X(k)\le n_0(k),
\qquad X_0=y'+1.
\]
Consequently its first crossing satisfies \(k_X^\ast\le k_0^\ast\).

The extinction-time expression is
\[
\gamma_X(k^\ast)-o,\qquad
\gamma_X(k)=n_X(k)(Q+o)-kP.
\]
To compare at different crossing indices, monotonicity of \(\gamma_0\) is necessary. The revised proof supplies it correctly:

- If \(P=0\), \(\gamma_0(k)=n_0(k)(Q+o)\) is nondecreasing, including when J-letters are adjacent.
- If \(P>0\), the stop has \(2y'\le D'\), so successive J-letters are separated by an O. Also \(P<Q+o\), giving
  \[
  \gamma_0(k+1)-\gamma_0(k)\ge Q+o-P>0.
  \]

Thus \(X_0=y'+1\) maximizes the extinction time. It is allowed: when \(P\ge Q\), the excluded alternating case has already been removed, and \(X_0\) is followed by another O.

Along this letter, after \(L\) letters,
\[
m=\left\lfloor\frac{Ly'}{D'}\right\rfloor,\qquad n=L-m.
\]
The first passage is therefore exactly the least \(L\) with \(m\ge1\) and
\[
S=m\lambda-nQ\ge0.
\]
Lemma 13 yields
\[
\boxed{T=t_1+(n-1)o+mj-S}.
\]

The revision’s treatment of \(P=0\) is essential and sufficient; it removes the earlier unjustified use of \(2y'\le D'\).

**7. NOTE19 Theorem 7 in rows (A), (B), and equality in (28)**

**PROVED — lines 46–50.**

Consider normalized row (B), where negative packets persist and no positive packet remains after \(t_1\).

For a J-letter \(Z\), read backwards from its last one-bit. At the first O-letter \(X\) for which
\[
S(m,n)=m\lambda-nQ\le0,
\]
that last closing bracket is matched to an opening bracket belonging to \(X\).

This is an exact statement. Before reaching \(X\), the backward balance is positive, so the terminal closing bracket cannot yet be matched. On entering \(X\)’s opening brackets, the balance first reaches zero or becomes negative, locating its matching packet at \(X\).

The distance is
\[
(n-1)o+mj.
\]
In case (b1), the extra displacement \(e=P-Q\) of the last one-bit is exactly absorbed by
\[
\tau+Q+e=t_1,
\]
as in NOTE17 §7. Therefore its conversion time is **exactly**
\[
\boxed{t_1+(n-1)o+mj}.
\]
This proves attainment of NOTE17’s bound (28) for the first crossing associated with each terminal one-bit.

For maximization, let \(m_Z(k)\) count the J-letters read backwards through the \(k\)-th O. Backward Lemma C gives
\[
m_Z(k)\le m_1(k).
\]
Hence the first crossing for \(Z\) occurs no later in O-count than the crossing for letter \(1\). Since \(m_1(k)\) is nondecreasing, the time is maximized at letter \(1\).

At that letter,
\[
n=\left\lfloor\frac{L(D'-y')}{D'}\right\rfloor,\qquad m=L-n,
\]
and the first crossing is the least \(L\) with \(n\ge1\) and \(m\lambda-nQ\le0\). Thus
\[
\boxed{T=t_1+(n-1)o+mj}.
\]

Exchanging letters, signs and bits proves row (A). The maximizing letter \(1\) is understood in the normalized numbering after this exchange.

**8. First-passage bounds and \(T\le2N-3\)**

**PROVED — NOTE19 line 14, using paper (23), (24).**

In (H), the nonnegative total balance gives
\[
y'(\lambda+Q)\ge D'Q.
\]
Lemma C therefore guarantees a crossing within \(L\le\lambda+Q\). Immediately before and at the crossing,
\[
(m-1)\lambda<nQ\le m\lambda.
\]
Together with \(m+n\le\lambda+Q\), these imply
\[
m\le Q,\qquad n\le\lambda.
\]

In normalized (A), (B), the total balance is negative. Backward Lemma C again gives \(L\le\lambda+Q\), and the crossing inequalities are
\[
(n-1)Q<m\lambda\le nQ.
\]
They likewise imply \(n\le\lambda\) and \(m\le Q\).

Using
\[
N=jQ+oP+jo,\qquad t_1=N-1-Q,
\]
both formulas give
\[
\begin{aligned}
T
&\le t_1+(\lambda-1)o+Qj\\
&=t_1+N-o\\
&=2N-1-Q-o\\
&\le2N-3.
\end{aligned}
\]
In the exceptions,
\[
T=t_1\le N-1\le2N-3.
\]
Undoing normalization gives the equivalent row (A) bound \(2N-1-P-j\).

The first-passage search itself has length at most \(N\), since
\[
N-(\lambda+Q)
=Q(j-1)+(P+j)(o-1)\ge0.
\]

A minor wording clarification is advisable: “in all cases \(m\le Q,\ n\le\lambda\)” should say **“whenever the first-passage counts are used”**, since those counts are not defined in the \(T=t_1\) exceptions.

**9. Dependence on ANS-583’s gaps**

**No conclusion here depends on an unrepaired gap from ANS-583.**

The substantive gap identified there was recovery of a pair translation from supposedly nonempty zero runs when \(\sigma=+1,D=a\). The odd-Grundy-run repair resolves that case.

NOTE18 concerns \(\sigma=-1,D<a\). Its zero and one blocks have positive length, so the original translation-recovery argument is valid. In particular, NOTE18 line 130 may use NOTE17 §5’s least-period divisibility conclusion without invoking the problematic positive-sign assertion.

NOTE18 uses NOTE17’s proved profile comparisons and stabilization results. NOTE19 uses the packet rounds and bracket arguments of NOTE17 §7. Neither use depends on the zero-run gap or the unnecessary blanket nonemptiness assertion in NOTE17 line 136.

The range repair identified in Section 2 of this report is local to NOTE18’s extension of Lemma P.

**10. Independent numerical evidence**

These are **finite numerical checks**, separate from the proofs above.

| Check | Range | Result |
|---|---|---|
| Inequalities (29)–(31) | \(2\le N\le9,\ 1\le D\le10\), all \(I,y\), \(M\in\{2,3,N+3\}\) | 8,580 parameter sets; respectively 1,368,120, 1,670,760 and 1,687,920 inequalities; no failure |
| Theorem 6 against direct mex | Grid below, plus 461 random games | 34,174 games; no mismatch in \(\ell\) or least \(p\) |
| Lemma Q | All applicable games in that mex collection | 31,005 games; no nonstandard value |
| Lemma S | All exceptional-region games with \(N\ge3\) in that collection | 2,837 games; exact agreement over 28,820,218 positions |
| Lemma R overlap locations | Same collection | 8,668 move-\(a\) and 5,112 move-\(c\) overlaps; all at the stated units |
| Theorem 7 against packet updates | \(2\le N\le16,\ 2\le D\le60\), all \(I,\ 0<y<D\) | 105,623 (A), 105,623 (B), 27,704 (H); no mismatch |
| Maximizing-letter comparison | \(N\le10,\ D\le25\), every eligible final-state letter | 32,819 (A), 32,819 (B), 9,613 (H) comparisons; no failure |
| Lemma C and backward counts | \(2\le D'\le40\), all \(y',v'\), \(1\le L\le2D'\) | 1,300,520 windows; no failure |

The systematic mex grid used
\[
2\le N\le8,\quad 2\le D\le10,
\]
all \(I,y\), every integer \(D<a<2D\) satisfying (2), and
\[
M\in\{\max(N,T)+2,\ 2N,\ \max(N,T)+5\},
\]
with duplicates removed. The random games used \(N\le16,D\le60\).

The direct checker evaluated **420,485,641 Grundy values**; its largest individual sequence had 2,336,958 entries. It verified enough consecutive tail equalities to extend the period by mex induction, located the last disagreement, and rejected every prime-quotient candidate for a smaller period.

The correction to \(f\) was required in 242 checked \(N=2\) games and 443 checked \(N=3\) games, exactly as Theorem 6 specifies.

The NOTE19 grid included 13,220 normalized stops with \(P=0,\ 2y'>D'\), confirming that the revision addresses a nonvacuous case. The sharp bound \(T=2N-3\) occurred in 3,844 sets in each outer row and 3,372 sets in (H).

Working programs are `check18_independent.py`, `check19_independent.py`, `prior_independent.py`, and `mex18.cpp`, with corresponding logs in the working folder. All checkers were single-threaded, with storage well below 3 GB. All 28 submitted manifest entries matched their SHA-256 hashes.

The environment rejected the requested priority reduction with `nice: setpriority: Operation not permitted`. The launched checkers nevertheless ran to completion; no alternative priority-setting method was attempted.

No novelty claim or independent literature audit is made. NOTE19’s Farey observation remains **numerical/heuristic**, as labeled in the note.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about two notes (`NOTE18.md`, `NOTE19.md`, not included), written before the text of [AMR-2026-056](../papers/subtraction-games-near-odd-multiple-preperiods/paper.md); its line numbers refer to these notes. `NOTE17.md` is the note reviewed in [ANS-583](ANS-583-codex-oddband-outer-rows.md), and “`paper.md`” in the report is the text of [AMR-2026-048](../papers/subtraction-games-near-odd-multiple-odd-band/paper.md). The numbers of the statements changed: Theorems 6 and 7 of the notes are Theorems 2 and 3 of the paper, Lemmas Q, R, S, C are Lemmas 3, 4, 5, 6, (28) is (20), (29), (30), (31) are (15), (16), (17), and (32) is (18). The repair with the windows is used in the paper, with credit (Sections 3, 7 and 12). In Section 1 of the report the first of the three lower bounds for (31), “A_i + Y”, repeats a slip of the note: the term is A_(i−1) + Y, and its lower bound is A_i + Y − D. The conclusion is the same; the paper has the correct term, and ANS-592 checked it. The programs written for the review are not included. The names of internal folders were removed, and the word “frozen” with them; nothing else was changed. SHA-256 of the original report: `9191d5c96e0af3fa2e2ae35faf852f6370e44c0e3eadb151cf27ee8d224feead`.
