**ANS-594 — Referee report on NOTE20**

**Overall verdict: PROVED (CORRECT) for all four requested items.** I found no mathematical error or unresolved proof gap in Theorem A or Proposition B. The exceptional formula for \(T=1\) is necessary.

All NOTE20 line references below refer to the version supplied with the request. “Part I” means AMR-2026-046, public `paper.md`.

| Requested item | Verdict |
|---|---|
| 1. Theorem A, including the first word, (H), (R), and \(T=1\) | **PROVED (CORRECT)** |
| 2. Filling the interval between cases (C) and (Z) | **PROVED (CORRECT)** |
| 3. Proposition B and its relationship to known pure-periodicity classification | **PROVED (CORRECT); contained in the classification** |
| 4. Independence from the unproved symmetry observations | **CORRECT; the observations are not used** |

**1. Theorem A — PROVED (CORRECT).**

Write
\[
u=e-a=\delta-f,\qquad e=a+\delta-f,\qquad 0<f<\delta<a.
\]
Then
\[
Q=\left\lceil\frac e\delta\right\rceil-1
 =\left\lceil\frac{a-f}{\delta}\right\rceil,\qquad
\rho=(Q+1)\delta-e,\qquad T=NQ-1.
\]
In particular, \(Q\ge1\), \(T\ge1\), and \(0\le\rho<\delta\).

**Exponents, lines 27–29: CORRECT.** For the indicated specialization,
\[
Z_t=t(N-1),\quad
\tau_t=e-2\delta-\delta\left\lfloor\frac tN\right\rfloor,\quad
i_t=1+(t\bmod N),
\]
and
\[
e_s(t)=\tau_t+\delta[s\ge i_t],
\qquad 1\le s\le N-1.
\]
At \(t=0\), every window exponent is
\[
e_s(0)=e-\delta=a-f>0.
\]
The arguments of Part I, Lemmas 3 and 4, therefore extend to this range. In particular, their use of nonnegative initial window exponents remains justified; nonnegativity of the initial tail exponent is not required.

**The exceptional inequality (H), lines 31–35: CORRECT.** At \(t=0,k=0\),
\[
\mu_0+E_0-E^-_{-1}=\delta+(e-\delta)=e>a.
\]
This is the only failure.

For a marked window unit at \(t\ge1\), the preceding exponent cannot be negative, by the same argument as in Part I, Lemma 5. Its exponent is at most \(e-2\delta\), giving
\[
\mu_k+E_k-E^-_{k-1}\le e-\delta=a-f<a.
\]
For an unmarked window unit, \(E_k\le e-\delta<a\). If its predecessor is negative, then \(E_k\le\delta-\rho\), so the left side of (H) is at most \(\delta\). The marked tail satisfies the same bound \(e-\delta<a\); when its predecessor is negative, its exponent is \(-\rho\), giving the left side exactly \(\delta\). Left of the window, Part I’s negative-run argument applies unchanged.

Thus the statement “only at \(t=0\), unit \(0\)” is valid, including \(\rho=0\).

**First-round word, lines 37–60: CORRECT.** An explicit form makes the exchange rule particularly transparent. Put
\[
U=0^a1^a,\qquad
V=2^{a-\delta}3^u0^f\,3^{a-\delta}2^u1^f.
\]
From the anchor onward, the claimed first-round word is
\[
\widetilde X_0=
2^\delta V^{N-1}
2^{a-\delta}3^u\,
U\,2^f3^u\,
U^N2^\delta U^N2^\delta\cdots.
\]
Its left side consists of the usual long rows.

Indeed,
\[
A_0=c-u,
\]
so the first \(u\) letters of the initial \(2^\delta\) precede \(c\), and the remaining \(f\) letters follow it. These letters are all correctly \(2\).

For each window unit, with the first unit beginning at \(c+f\), the six successive output intervals have lengths
\[
a-\delta,\quad u,\quad f,\quad a-\delta,\quad u,\quad f
\]
and values
\[
2,\quad3,\quad0,\quad3,\quad2,\quad1.
\]
Direct substitution in the mex rule gives exactly the table at lines 44–51. For unit \(0\), the first-half own values come from the preceding long row and its mark; for later units, they come from the preceding exchanged unit. Both give the displayed outputs.

After the window, the outputs are
\[
2^{a-\delta}3^u,\qquad 0^a,\qquad1^a,\qquad2^f3^u,
\]
as asserted at lines 56–59. The later \(U\)-blocks and the next \(2^\delta\) satisfy the required up-value inequalities described at line 60. Thereafter the two-move long-row calculation applies.

Every block to which the exchange is applied has at least \(u\) letters: the relevant lengths are \(a-f\), \(e\), or \(\delta\), and
\[
a-f-u=a-\delta>0.
\]
Thus “the last \(u\) letters” needs no additional truncation convention.

The first-round interval is also valid. Its upper endpoint gives
\[
n-c<A_0+a-h=c-u+a-h<c,
\]
so the incoming values throughout the claimed interval are still values of \(g_0\).

**One-turn recurrence (R), line 62: CORRECT.** Exchanging \(2\) and \(3\) preserves every incoming condition in Part I’s mex table except a condition already invalidated by the failure of (H). That failure concerns the \(2\)’s in the mark of unit \(0\), left of the window of \(X_1\).

Their coordinates are \(1-\delta\le y\le0\). The incoming coordinate in \(\widetilde X_0\) is
\[
y+a\in[a-\delta+1,a],
\]
where the incoming value is \(3\) through coordinate \(a-f\), and \(0\) thereafter. Own and up are \(1\) and \(0\). Consequently,
\[
\operatorname{mex}\{1,0,3\}
=\operatorname{mex}\{1,0,0\}=2.
\]
This repairs exactly the exceptional use of (H). All other parts of Part I, Lemma 6, apply. Hence both \(\widetilde X_0\to X_1\) and the later transitions are justified.

**Completion and least period, line 64: CORRECT.** The phase calculation becomes
\[
\Phi_0=2Na+e\equiv r+a\pmod h,\qquad \Phi_0<2h.
\]
The phase increments and length bounds from Part I remain valid. The proof that \(X_T\) satisfies (S) uses the valid final-state inequalities and the now-established final transition.

Therefore Part I, Section 8’s induction applies under the stated bound \(c\ge(T+6)h\). Its least-period argument also applies: in the final word, the gaps smaller than \(N\) form one nonempty consecutive group, while the ordinary long rows supply gaps equal to \(N\). Their unique cyclic boundary excludes a proper rotational period. Thus
\[
p=a+c.
\]

For \(T\ge2\), the preceding word \(X_{T-1}\) is unmodified. Part I’s last-difference calculation gives
\[
m_0+1=T(b-a)-a+\delta-\rho.
\]
Combining this with \(A_{T-1}=A_0+(T-1)(a+c)\) yields precisely
\[
\ell=T(b+c)-r+b-a-\rho.
\]

The alternative expression at lines 17–18 is also algebraically correct:
\[
\ell=(NQ-1)(a+c)+\bigl((N-1)Q-1\bigr)h+a.
\]

**The exceptional \(T=1\) formula, line 65: CORRECT and necessary.** Here \(N=2,Q=1\). The unmodified words \(X_0,X_1\) agree after the distinguished positive-exponent unit. The final exchange outside that unit is the block \(2^f3^u\), beginning at
\[
\Phi_0=4a+e.
\]
Since \(u>0\), its last letter is a genuine disagreement with \(X_1\). Hence
\[
m_0+1=4a+e+\delta
\]
and
\[
\ell=A_0+4a+e+\delta=c+a+h.
\]

The generic formula would instead give \(c+2a\), smaller by \(b\). For example, the admissible game
\[
\{a,b,c\}=\{3,11,111\}
\]
has
\[
(\ell,p)=(128,114);
\]
the generic formula would incorrectly give \(\ell=117\).

**2. The gap between (C) and (Z) — PROVED (CORRECT).**

Lines 8–9 correctly identify the change of notation:
\[
r=2Na+z=(2N-1)a+e,\qquad e=a+z.
\]
Thus
\[
0<z<\delta
\quad\Longleftrightarrow\quad
a<e<a+\delta.
\]

For \(I=N-1,\sigma=+1\), Part I’s case (C) reaches \(e=a\), while case (Z) is \(e=a+\delta\). Theorem A covers every intervening integer value. It therefore fills exactly this missing interval, with the stated separate preperiod formula when \(T=1\).

The corollary at line 23 is consistent with the previously established coverage by Part I, Part II, and the known pure-periodicity cases. It does not require the symmetry observations.

**3. Proposition B — PROVED (CORRECT), and already contained in the known classification.**

The proposed period word at line 69 is
\[
W=(0^a1^a2^\delta)^M\,2^{a-\delta}3^{\delta-f},
\]
whose length is
\[
Mh+a-f=a+c.
\]
It agrees with \(g_0\) on \([0,c)\).

The cyclic mex verification at lines 70–73 is correct. In particular, on the appended word, with \(1\le j\le a-f\), the incoming value is \(0\), the up value is \(1\), and the own value is \(1\) for \(j\le a-\delta\), then \(2\). This gives precisely
\[
2^{a-\delta}3^{\delta-f}.
\]
On the final \(2^\delta\) of the preceding long row, the incoming value is \(3\) or \(0\); together with own \(1\) and up \(0\), this correctly gives \(2\). The remaining blocks satisfy the displayed mex conditions, including across the period boundary.

Thus the periodic continuation satisfies (S), and
\[
w(n+a)=w(n-c).
\]
Agreement below \(c\) and induction give \(g=w\), so \(\ell=0\). There is exactly one nonempty cyclic block of \(3\)’s, proving that the least period is \(a+c\).

The literature identification can be made definite. Here
\[
a<b=a+\delta<2a,\qquad
c=(M-1)h+(h-f),
\]
and the standard residue \(\theta=h-f\) satisfies
\[
b<\theta<h.
\]
This is exactly the small-second-move row \(b<\theta<a+b\), with least period \(c+a\), in [Manabe, Table 1, arXiv:2609.05358v3](https://arxiv.org/html/2609.05358v3#S2).

This also covers nonprimitive triples by dilation. Their common divisor is
\[
d=\gcd(a,\delta,f)<a.
\]
After division, the smallest move remains at least \(2\), the same strict inequalities hold, and the classified period scales back to \(a+c\). See [Manabe, Lemma 4](https://arxiv.org/html/2609.05358v3#S3).

Accordingly, line 21’s tentative statement can be replaced by this explicit classification-row identification.

**4. Symmetry observations — CORRECTLY separated and unused.**

The symmetry statements at lines 85–92 are explicitly labelled numerical or conjectural. Neither proof in Sections 2–3 invokes \(r\mapsto h-r\), exchanges types A and B, or assumes a classification of the remaining even bands. The corollary uses previously established coverage and Theorem A.

No unproved symmetry statement enters either result.

**Independent numerical verification.**

I wrote separate checkers in the designated working folder. They import no supplied programs.

| Check | Range | Result |
|---|---|---|
| Theorem A: exact \((\ell,p)\) | \(3\le a\le24\), \(2\le\delta<a\), \(2\le N\le7\), every \(1\le f<\delta\); \(c=(T+7+j)h-f\), \(j=0,1,4\) | **36,432 games; all agree**, including 3,234 with \(T=1\) |
| Proposition B: exact \((\ell,p)\) | \(3\le a\le70\), \(2\le\delta<a\), every \(1\le f<\delta\); \(M=1,2,3,7\) | **218,960 games; all agree** |
| Independent local-word checks | \(3\le a\le18\), \(2\le\delta<a\), \(2\le N\le6\), \(h\le100\), every admissible \(f\) | **1,527 classes; all pass** |

The local checks included the literal exchange recipe, direct first-round values, exponent assertions, the unique failure of (H), phase and length bounds, final mismatch position, and consecutive short gaps. They checked **5,532 forward transitions and 1,527 final stationary recurrences**. The classes included **444 with \(T=1\)**.

The direct checker computes Grundy values from the legal-move definition. It certifies the infinite periodic tail using consecutive agreement over the maximum recurrence lag \(c\), checks the last mismatch, and tests primitivity of the period word. These are finite certificates for the tested games, rather than an assumption based on a long matching prefix.

Files retained are `check_direct.cpp`, `direct.log`, `check_local.py`, and `local.log`. Both checkers exited successfully. The supplied logs were inspected, but their original runs were not reproduced; the counts above describe my independent runs.

A `nice` priority adjustment was denied with `setpriority: Operation not permitted`; the command nevertheless executed and completed successfully. No elevated retry was made. Computations were single-threaded.

The cited Zenodo record 24606430 was unavailable through the browsing tool. The classification verdict above relies on the directly inspected Manabe paper. No novelty claim is made.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note in Japanese (NOTE20, not included), written before the text of [AMR-2026-059](../papers/subtraction-games-near-odd-multiple-supplement/paper.md); its line numbers refer to that note. The word at the end of the first turn that the report gives is the word (3) of the paper, with credit. The observations on a symmetry of the residues, to which the report refers, are not in the paper. The programs written for the review are not included. The number of the request in the title was replaced by the number of the report, and the word “frozen” was removed in two places; nothing else was changed. SHA-256 of the original report: `f0187abf1c6a8e0febf4cbad5dfd15e71573157a959d126dcd28558578d18893`.
