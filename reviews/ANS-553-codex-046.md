# ANS-553: Review of AMR-2026-046

**Mathematical verdict: PROVED.** The corrections requested in ANS-546 are incorporated, and the extension to class (Z) for every \(1\le\delta<a\) is proved. I found no further mathematical correction necessary.

**Verification limitation: GAP in the requested numerical replay.** The execution attempt stopped before compilation or checker execution. The numerical results below are therefore identified as supplied results, not independently reproduced results.

All paper line references refer to the submitted `paper.md`.

| Requested item | Verdict |
|---|---|
| 1. ANS-546 corrections, coverage description, and least-period argument | **PROVED**, with numerical replay limitation below |
| 2. Class (Z) for arbitrary \(\delta\) | **PROVED** |
| 3. Corrected identity (F) and tail inequalities | **PROVED** |
| 4. Lemma 2, Lemma 12, and Section 8 induction | **PROVED** |
| 5. Attribution to Manabe and distinction from positive-preperiod formulas | **PROVED as a source comparison** |
| Requested program rerun | **GAP — execution blocked before the checks began** |

## 1. Scope and integrity

I read the paper, README, all six supplied program files, saved logs, the relevant earlier reports, and selected passages of the earlier note NOTE11. I also inspected Manabe’s current primary text.

All **11 entries** in the submitted `SHA256SUMS` matched. The paper’s SHA-256 is:

```text
82c87bf517ce5936b40da537fb5118f227b67cbc4d95111a17894761a9afe6d1
```

Proof-review independence limitation: I read supplied arguments before finishing every independent derivation. This was not a blind review.

The last recorded verification time was **2026-12-24 17:14:28 JST**.

## 2. ANS-546 corrections

### Lemma 3’s scope: PROVED

**Lines 142–148.** The section explicitly assumes \(T\ge1\), and the previously problematic \(T=0\) example is displayed separately.

The exponent formulas are nonincreasing in \(t\), and all their values are congruent to \(-\rho\) modulo \(\delta\). The terminal phases listed in line 146 give precisely formula (2). Immediately before termination, exactly one window exponent is \(\delta-\rho>0\); at termination, every window exponent is \(-\rho\).

Thus the restriction repairs the old false assertion about the tail parameter. Section 8 proves \(T=0\) without relying on that assertion.

### Scope of “no positive exponent”: PROVED

**Lines 272–274.** Lemma 8 now distinguishes the window and completed units from the tail. In particular, it explicitly allows
\[
\tau_T=\delta-\rho>0.
\]
The truncated tail nevertheless contains no \(3\). This is the required correction.

The effective marker lengths belong to
\[
\{0,\rho,\delta-\rho,\delta\}.
\]
The excluded value \(\delta+\rho\) would require a marked zero-exponent unit immediately after a negative unit, which Lemma 4 rules out. Hence Lemma 1 applies as claimed.

### Check-range correction: correct in the source and description

**Lines 427 and 431; `check_theorem.py`, lines 42–45.** The new enumeration ranges over every \(\delta<h\), rather than stopping at \(\delta=8\). The generator therefore includes the previously omitted 41 coprime classes.

The supplied logs distinguish:

| Family with \(h\le44\) | Supplied count |
|---|---:|
| Type (C), \(\gcd(a,\delta)=1\) | 1,605 |
| Type (C), \(\gcd(a,\delta)>1\) | 452 |
| Type (Z), both gcd categories combined | 82 |

The implementation and description now agree about the intended coverage. **These counts were not independently recomputed in this review.**

### Least period by counting gaps: PROVED

**Line 403.** The argument now establishes primitivity of the circular word.

Outside E2, nonempty \(2\)-runs and maximal \(0\)-runs are intrinsic features preserved by every period translation. Regular long rows give gaps of \(N\) zero-runs. The short-row region gives gaps at most \(N-1\).

Negative stretches retain each marked \(2\)-block, since \(\delta-\rho>0\). Their additional \(2^\rho\) blocks subdivide existing gaps; they do not introduce an internal gap of size \(N\). The terminal continuations displayed in lines 384–387 join this region directly to the regular long rows.

Both gap types occur. Consequently, there is exactly one circular transition from a gap \(N\) to a smaller gap. Every rotational symmetry fixes the corresponding run boundary and is therefore the identity.

In E2, the unique nonempty \(3\)-run gives the distinguished boundary instead. The same reasoning covers \(T=0\). Thus
\[
p=a+c.
\]

## 3. Class (Z) for arbitrary \(\delta\): PROVED

### Initial word

**Lemma 11, lines 310–322.** Substituting
\[
I=N-1,\qquad e=a+\delta
\]
gives
\[
r=h,\quad A_0=c-\delta,\quad Z_0=0,\quad
\tau_0=a-\delta,\quad i_0=1,\quad s^\ast=N-1.
\]
Every initial window exponent is \(a\).

The initial recurrence gives
\[
\bigl(2^{a-\delta}3^\delta3^{a-\delta}2^\delta\bigr)^{N-1}
\,2^{a-\delta}3^\delta\,0^a1^a\,3^\delta
\]
before the regular continuation. The claimed exchanges are exactly those producing this word.

The calculation does not require \(\delta=1\) or coprimality. In particular, when \(\delta>a/2\), every displayed block still has a valid nonnegative length, and the coordinate comparisons in lines 318–320 remain valid.

### Inequalities and first transition

**Lemma 5, lines 176 and 180.** At \(t=0,k=0\),
\[
\mu_0+E_0-E_{-1}^-=\delta+a>a.
\]
This is precisely the newly stated exception.

For \(1\le t<N\), the marked window exponent is \(a-\delta\); after the phase wraps, the decrease in \(\tau\) gives the same upper bound. Nonmarked window exponents are at most \(a\). The negative-predecessor cases are covered by Lemmas 3 and 4.

**Lemma 6, line 227.** The initial failure of (H) is explicitly repaired. At the affected output \(2\)-positions, the three options are
\[
\{\text{own},\text{up},\text{in}\}=\{1,0,3\},
\]
whose mex is \(2\). The unswapped input \(2\) would instead give mex \(3\). Thus the exchange in Lemma 11 is essential and sufficient.

### Termination and preperiod

Here
\[
Q=\left\lceil\frac a\delta\right\rceil,\qquad T=NQ-1\ge3.
\]
The penultimate state is therefore ordinary, so the general last-difference argument applies, as stated in line 395.

With the prescribed representative \(r=h\), the result is
\[
\ell=T(b+c)-h+(b-a-\rho)
     =T(b+c)-2a-\rho.
\]

The phase calculation and gap argument also apply. **Class (Z) is proved for every permitted \(\delta\).**

## 4. Identity and tail corrections

### Corrected identity (F): PROVED

**Lines 243–258.** For \(\sigma=+1\), direct substitution gives
\[
E_{j+1}
=\tau'+\delta[j+1\ge i']-\theta,
\qquad
E_j-\mu_{j+1}
=\tau'+\delta[j\ge i']-\theta.
\]
The different indices are necessary.

The old equality was **WRONG**, although the weaker inequality used at the critical boundary remained valid. For a concrete algebraic witness, take
\[
(a,N,\sigma,\delta,I,e)=(2,3,+1,1,0,1).
\]
Then \(T=1\). In \(X_1\), choose \(j=1\). We have
\[
\tau'=0,\quad i'=2,\quad s^\ast=1,\quad\theta=1,
\]
and the exponent table gives \(E_2=0\). The old expression with \([j\ge i']\) gives \(-1\); the corrected expression gives \(0\).

Accordingly, ANS-546’s unqualified endorsement of the old displayed identity was too strong. The revised identity is correct.

The separate \(j=0,\sigma=+1,o=0\) treatment is also valid:
\[
E_0^--\mu_1\le-\delta<-\rho\le\tau'.
\]
It supplies the needed bound without asserting an unavailable equality.

### Tail inequalities in Lemma 5: PROVED

The old NOTE11 Lemma 3 is now Lemma 5.

**Positive sign, line 180.** If the last window exponent is \(-\rho\), the table implies
\[
\tau=-\rho\quad(s^\ast=N-1),
\qquad
\tau\le\delta-\rho\quad(s^\ast<N-1).
\]
These are the bounds needed for the tail after a negative unit.

**Negative sign, \(N=2\), line 192.** A negative exponent at \(K-2\) would mean that the sole exponent of the preceding window was already negative, hence that preceding window was terminal. This would force \(t-1\ge T\), impossible for the states under consideration.

The revised arguments establish the stated inequalities.

## 5. Rewritten proofs

### Lemma 2 and \(T=0\): PROVED

**Lines 90–98.** Lemma 1 applies because adjacent \(W\)-units are either separated by \(U\), or satisfy \(2\delta\le a\). The two coordinate cases in Lemma 2 cover both options crossing into the preceding row and options remaining in the current row. In each case the \(b\)-option differs from the proposed letter.

The exclusion \(N=2,\sigma=-1,2\delta>a\) is necessary.

**Line 401.** For \(T=0\),
\[
r=q-a,\qquad M=\frac{a+c-q}{h}\in\mathbb Z.
\]
The proposed period consists of \(M\) long rows and one short row. It agrees with \(g_0\) below \(c\), and Lemma 2 proves its stationary recurrence.

In the excluded configuration, replacing the short \(W\) by \(W^\ast\) is justified by Lemma 12 with \(\tau=0\). The intervening long rows separate the modifications sufficiently for its local recurrence verification to apply to every copy.

Thus \(g\) is periodic from zero. Combined with the primitivity argument,
\[
(\ell,p)=(0,a+c).
\]

### Lemma 12’s table: PROVED

**Lines 326–365.** The relevant inequalities are
\[
0\le\tau\le a-\delta<\delta,\qquad r+\tau=a-\delta.
\]

The table covers the exceptional word, its preceding \(W\), the following \(V,W\), and the next \(U\). The remaining positions have the ordinary long-row comparisons.

Every listed option combination has the stated mex. The distinction between the two input columns preserves that mex: for example, the changes from input \(0\) to \(3\) at the preceding \(W\)’s \(2\)-positions leave the option sets \(\{1,0,0\}\) and \(\{1,0,3\}\), both with mex \(2\).

The first-turn calculation in line 363 gives the stated exceptional word. Hence both stationarity and the transition to \(S_\tau\) are proved.

The final mismatch counts in lines 397–399 consequently give the two exceptional preperiod formulas without alteration.

### Section 8’s induction: PROVED

**Lines 369–377.** The initialization and gluing now supply the previously necessary boundary argument.

Put \(L=a+c\). The bound on \(c\) gives
\[
\Phi_t<(T+2)h<L-3h.
\]
Moreover,
\[
\Phi_t\equiv r+a\equiv L\pmod h.
\]
Thus the right regular continuation of the old block agrees in phase with the far-left regular continuation of the next block. This supplies the seed on \([-3h,-h)\), including the case \(Z_0=-1\), whose disturbance is confined to the right of \(-2a\).

For the subsequent induction:

- The \(a\)- and \(b\)-options lie in already established output positions.
- If \(m<c-h\), the \(c\)-option is covered by the preceding block’s induction hypothesis.
- If \(c-h\le m<L-h\), it is covered by the current induction, since
  \[
  -h\le m-c<a-h<-2a.
  \]
  Both representations there belong to the aligned regular continuation.

Applying (R), or (S) after termination, proves (G) for every turn.

**Lines 379–399.** The last-difference calculation is also valid. In the ordinary penultimate state, the final \(3\) of the unique positive-exponent unit is the last mismatch. The displayed continuations prove equality thereafter. Substitution gives the six constants \(\kappa\); the exceptional initial words give E1 and E2.

## 6. Manabe attribution

**PROVED as a source comparison — lines 56 and 435–437.** I inspected Manabe’s v3, Table 1 and Theorem 54. For \(b>2a\), \(a\nmid b\), its rows assign least period \(a+b\) to \(r=a,b\), and \(a+c\) to \(r=b-2a\). These contain Proposition 2 and \(T=0\). [Manabe, Table 1](https://arxiv.org/html/2609.05358v3#S2).

For Proposition 3, substitute \(k=2N-1,e_{\mathrm M}=1\) for the positive sign, and \(k=2N-2,e_{\mathrm M}=a-1\) for the negative sign. The table’s \(b+c\) bands become exactly the stated O classes, with \(r=a\) excluded. Its primitive hypotheses match the paper’s qualification.

The table does **not** give the positive-preperiod formula of Theorem 1. Manabe explicitly distinguishes its pure-periodicity classification from the undetermined general eventual period when the preperiod is positive. The attribution and this limited distinction are accurate. [Manabe, introduction](https://arxiv.org/html/2609.05358v3#S1).

This review makes no novelty claim and does not certify an exhaustive literature search.

## 7. Numerical replay limitation

**GAP — requested rerun not completed.**

I copied the supplied programs into the authorized working folder and attempted a sequential replay with a 3,000,000,000-byte address-space limit. The attempt produced:

```text
nice: setpriority: Operation not permitted
```

The launcher then stopped at its memory-limit setup with:

```text
ValueError: current limit exceeds maximum limit
```

This happened **before compilation or checker execution**. Final inspection confirmed that no direct executable and no replay output files had been created. Following AGENTS.md, I did not bypass the rejected execution path.

The supplied logs report no failures, and their range descriptions agree with the revised source. Those remain **supplied numerical evidence**, not fresh reproduction by this reviewer.

**Disposition:** the hand proofs establish the requested mathematical claims, including arbitrary-\(\delta\) class (Z). No further mathematical repair was found. The outstanding limitation is independent numerical replay under the required execution constraints.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-046](../papers/subtraction-games-near-odd-multiple/paper.md) before its last changes. After it only the date line, the status note, one sentence in Section 10, one in Section 13 and the README were changed in version 1; the line numbers are the same. Version 2 only adds a sentence in Section 1 and a reference to AMR-2026-048, and says so in the status note and the README; up to the list of references the line numbers stay the same. This was not reviewed. The programs and their outputs were not changed. The report does not discuss the proofs of Propositions 2 and 3 (Section 9 of the paper). The reviewer did not run the programs (Section 7 of the report). The author ran all of them again in a copy of the published folder, with the commands of its README, and the outputs were the same as the saved ones; this is not an independent check. NOTE11 is the note in Japanese reviewed in ANS-546, which is not included. Names of internal folders were replaced in three places; nothing else was changed. SHA-256 of the original report: `e988e28a87bc30976fcfd18be1e26157c18717664ef31a683f6cf3160a8a45eb`.
