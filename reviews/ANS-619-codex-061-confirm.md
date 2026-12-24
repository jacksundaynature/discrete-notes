# ANS-619 — Confirmation review of AMR-2026-061, version 1

**Overall mathematical verdict: CORRECT.** Theorem A, Corollary B, Theorem C, and the mathematical results in Sections 2–6 match the previously reviewed notes. The requested repairs are present. The new arguments in Propositions 5.1 and 6.6 are correct, and the count of 74 remaining triples is independently reproduced.

**NEEDS FIX:** distinguish Flammenkamp’s outcome-sequence conjecture from Ward’s Grundy-sequence conjecture. Independent verification of the two additional catalogue citations [ZE2] and [ZE3] remains blocked.

All manuscript line references below refer to `paper.md`.

## 1. Itemized mathematical verdicts

| Item | Lines | Verdict |
|---|---:|---|
| Lemma 2.1 | 55–57 | **CORRECT** |
| Proposition 2.2, including its finite horizon and exact switch-off assertion | 59–76 | **CORRECT** |
| Timing identities (2) and (3) | 78–90 | **CORRECT** |
| Lemmas 2.3 and 2.4 | 92–100 | **CORRECT** |
| Lemma 3.1, including the explicit initial kink interval | 106–114 | **CORRECT** |
| Lemma 3.2: signs and unique ancestors | 116–127 | **CORRECT** |
| Lemma 3.3: overlap ancestry | 129–135 | **CORRECT** |
| Lemma 3.4: induction order, timing inequality, and positive sign | 139–163 | **CORRECT** |
| Proposition 3.5: exact transport, pair cancellation, injectivity, and cyclic order | 165–167 | **CORRECT** |
| Stabilization and Lemmas 4.1–4.3 | 171–196 | **CORRECT** |
| Theorem 4.4 | 198–215 | **CORRECT** |
| Proposition 5.1(A): recurrence, explicit \(\psi_t\), and number of laps | 219–244 | **CORRECT**, as detailed below |
| Proposition 5.1(B), including kink-free classes | 246–252 | **CORRECT**, as detailed below |
| Proposition 5.1(H) | 222, 226 | **CORRECT** |
| Theorem A, including exact outer periods and gcd reduction | 254–258 | **CORRECT** |
| Corollary B | 260–266 | **CORRECT**; clarify the empty-mismatch convention |
| Lemma 6.1 | 282–284 | **CORRECT** |
| Lemma 6.2: symmetry versus the gcd statement | 286–290 | **CORRECT** |
| Theorem 6.3 and Theorem C | 292–298 | **CORRECT** |
| Lemma 6.4(a)–(e) | 300–310 | **CORRECT** |
| Theorem 6.5 and its actual-type qualification | 312–322 | **CORRECT** |
| Proposition 6.6, including the shorter proof | 324–328 | **CORRECT** |
| Coverage counts | 330 | **CORRECT — numerical**, independently reproduced |
| Mathematical remarks in Section 7 | 334–336 | **CORRECT** |

These verdicts retain the external dependency on Low’s period-equality theorem. Its statement covers ordinary normal-play games with at most three moves, including positive preperiods; I checked its applicability, not its complete proof. [Low, Theorem 1.1](https://arxiv.org/html/2612.36820v1)

## 2. Previously requested repairs

**Finite horizons: CORRECT.** Proposition 2.2 explicitly assumes \(c\ge(T+4)h\) and \(t\le T\). Lemma 2.4 then constructs the coherent infinite row sequence by agreement on every fixed finite horizon. The later argument does not apply Proposition 2.2 indefinitely to one fixed \(c\).

**Exact transport: CORRECT.** Proposition 3.5 supplies the missing equality of kink sets, the survivor criterion, and injectivity. The target argument consequently has the transport information requested in ANS-602.

**Sufficient size of \(c\): CORRECT.** Proposition 5.1 supplies a finite period certificate. Theorem A additionally states the sufficient Fine–Wilf bound
\[
c\ge2(t_3+1)h+b.
\]
Choosing \(c\) above both bounds is legitimate. The interval then contains a complete \(p\)-block and has period \(\gcd(p,h)\), forcing an \(h\)-periodic tail if \(p<P\).

**Outcome preperiod: CORRECT.** Lines 260–266 include the expanded boundary/interior argument from ANS-607. The availability of each candidate affine function is independent of sufficiently large representatives of the fixed residue class. Their maximum is eventually affine.

For clarity, replace the potentially ambiguous sentence at line 260 by
\[
\mu_z(c)=
\begin{cases}
0,&z(n)=z(n+p)\text{ for every }n\ge0,\\
1+\max\{n\ge0:z(n)\ne z(n+p)\},&\text{otherwise}.
\end{cases}
\]
This makes explicit that the preperiod, rather than \(n_{\max}\), is zero when there are no mismatches.

**Lemma 6.4(e): CORRECT.** Line 310 explicitly distinguishes ordinary residues from component coordinates. With
\[
D=\ell/d,\qquad M=h/\ell,
\]
a shift of \(D\) component positions is translation by \((a/d)\ell\). Coprimality makes this generate the same subgroup as translation by \(\ell\). Each fundamental arc therefore contains the claimed positive integer number \(m\) of kinks; the odd-gap argument gives its parity.

**Lemma 6.2: CORRECT.** The manuscript explicitly proves that divisibility by \(a+c\) forces uniform positive signs, while divisibility by \(b+c\) forces uniform negative signs. Thus the asserted uniform/mixed equivalences with the gcd statement are justified.

**Reachability: CORRECT.** Lines 274–280 identify the game-generated properties being used. The example at line 322 correctly shows that conditions (a)–(e) do not characterize reachable rows.

**Earlier literature qualifications: CORRECT.** Line 357 includes \(a\ge3\) for [ZEN]. Line 353 restricts the oddness assertion to moves normalized by their common gcd.

## 3. Proposition 5.1: the new explicit calculation

**Verdict: CORRECT / PROVED.**

For part (A), write \(R=r+a\). In coordinates moving by \(R\), subtracting \(ta\) gives
\[
\psi_{t+1}(y)=
\max\left\{
\psi_t(y)\ \text{if }y\in P,\quad
\psi_t(y\oplus2)+(b-a)\ \text{if }y\oplus2\in P
\right\}.
\]

Every permitted non-self step enters \(P\), where waiting by a zero-weight self-loop is permitted. Consequently, after \(k\) updates, the possible contributions are exactly
\[
\psi_{s+1}(y\oplus2i)+i(b-a),
\qquad
0\le i\le\min(k,m(y)),
\]
with \(i=0\) omitted when \(k>0\) and \(y\notin P\).

A non-self cycle would put an entire step-two orbit into the independent row. Such an orbit either contradicts independence on an odd component or fills an alternating half of an even component, leaving it kink-free. The hypothesis excludes both possibilities. Thus \(m(y)<h\), and stabilization by \(t=s+1+h\) follows.

The resulting thresholds are correctly indexed:

- activation times translate by \(a\) for \(t\ge s+h+1\);
- deactivation times translate by \(a\) for \(t\ge s+h+2=t_3\).

The treatment of the last \(a\) positions of lap \(t_3\) is valid: the corresponding positions lie before any change in lap \(t_3+2\). Equality over the resulting \(c\)-position window propagates forever by the recurrence.

For part (B), normalization by \(tb\) changes the non-self weight to \(a-b<0\). Cycles therefore contribute no improvement: deleting a complete cycle preserves its endpoint and increases its weight, and any required waiting can occur at a point of \(P\). Contributions using at least \(h\) non-self steps are dominated by shorter ones. The same stabilization bound holds without a kink hypothesis.

Finally,
\[
c\ge(s+h+10)h
\]
permits Proposition 2.2 through lap \(s+h+6\), covering every row and timing comparison used in the proof. The stated number of laps is sufficient.

## 4. Proposition 6.6: the shorter proof

**Verdict: CORRECT / PROVED.**

For \(r=a\) or \(r=b\equiv-a\pmod h\), independence gives
\[
Y_0\cap F_0=\varnothing.
\]
Proposition 2.2(4) therefore gives \(Y_0\subseteq Y_1\).

Proposition 2.2(3), with \(F_{-1}=\varnothing\), says that \(Y_0\) is a maximal independent set of the entire graph. Since \(Y_1\) is independent, this inclusion forces equality.

When \(\delta\ge1\), the nonempty proper interval \(K_0\) has trivial translation stabilizer. Therefore \(q=h\), and the gcd statement follows. This proof needs no overlap-free assumption.

## 5. Independent numerical verification and coverage

I wrote a separate C++ implementation directly from the outcome recurrence and mex definition. It imports no supplied code. It was written after inspecting the manuscript and supplied programs, so this is **independent implementation, not a blind review**.

For every
\[
1\le a<b,\qquad h=a+b\le34,\qquad 0\le r<h,
\]
I used
\[
T=2h+15,\qquad c=(3h+30)h+r.
\]

| Independent check | Result |
|---|---:|
| Parameter triples | 6,392 |
| Primitive triples | 5,388 |
| Certified infinite outcome and Grundy tails, with matching least periods | 6,392 |
| Proposition 5.1(A) finite-horizon instances | 2,913 |
| Proposition 5.1(B) finite-horizon instances | 2,895 |
| Explicit positive \(\psi\)-formula evaluations | 443,816 |
| Explicit negative \(\psi\)-formula evaluations | 382,329 |
| Invariant-divisor checks for Lemma 6.4 | 1,167 |
| Primitive triples satisfying Theorem C’s hypothesis | 2,796 |
| Initially stationary triples with \(\delta\ge1\) | 600 |
| Such triples with \(r=a\) or \(r=b\) | 326 |

All assertions passed.

I also repeated the applicable Proposition 5.1 checks for \(h\le24\) at
\[
c=(s+h+10)h+r,
\]
using the proposition’s stated bound. All 970 positive and 1,074 negative instances passed, including 50,477 comparisons of rows and activation/deactivation times against the larger representative.

The coverage partition is:

| First applicable result | Mixed | Uniform | Total |
|---|---:|---:|---:|
| Theorem C | 137 | 204 | 341 |
| Theorem 6.5, additional cases | 295 | 176 | 471 |
| Proposition 6.6, additional cases | 21 | 96 | 117 |
| Remaining | 69 | 5 | 74 |
| **Total with nonempty \(K\)** | **522** | **481** | **1,003** |

There are also 277 kink-free stationary cases, giving 1,280 primitive stationary cases altogether.

The five remaining uniform triples \((a,b,r)\) are
\[
(7,13,3),\ (9,19,5),\ (11,17,3),\ (11,19,4),\ (11,21,5).
\]
They all have positive sign.

The independent evidence is in `independent.cpp`, `independent.log`, and `remaining.csv`. These computations support the stated results over their finite ranges; they do not prove the unrestricted remaining gcd conjecture.

## 6. Programs and reproduction

**Verdict: CORRECT for the documented experiments.**

I ran the complete supplied `run_all.sh` in a workspace-local copy. It exited successfully, and **all eight generated logs are byte-for-byte identical** to the frozen logs. All **18 manifest entries** also match their SHA-256 hashes.

The renamed programs preserve their intended computations:

- `check_steps.py` and `check_random.py` retain the earlier algorithms, with changed descriptions and output labels.
- `check_periods.py` additionally updates its import to `check_steps`.
- `check_times.py` removes an unused import and updates descriptions and labels.
- `total.py` correctly replaces hard-coded log paths with command-line arguments.
- `direct.c` is unchanged.

In `check_symmetry.py`, lines 11–19 correctly implement conditions (a)–(e) and enumerate proper candidate divisors for the actual stationary type. Lines 35–46 correctly separate stationary rows, kink-free rows, the three successive coverage classes, and the remainder.

The fresh reproduction confirms the numerical statements in Section 8, including its controls. Three sampled values showing affine behavior remain finite numerical evidence, as the manuscript states.

## 7. Literature and required correction

| Item | Verdict |
|---|---|
| Flammenkamp’s attribution as a Grundy-sequence conjecture, lines 9 and 33 | **NEEDS FIX** |
| Normalized oddness qualification, line 353 | **CORRECT** |
| Ward’s conjecture and reported \(c\le4096\) verification | **CORRECT** |
| Zhang, Manabe, and the qualified [ZEN] comparison | **CORRECT** relative to the previously verified sources |
| Zhao–Zhang–Shi and Pan as counterexamples with a fixed three-move base | **CORRECT** |
| AIM odd-multiple attribution | **CORRECT as a statement recorded in those notes** |
| Parts I and II comparison | **CORRECT** |
| [ZE2] and [ZE3] | **NEEDS FIX: independent source verification remains incomplete** |

**Flammenkamp correction.** Line 9 attributes a conjecture about “the least period \(p\) of the Grundy values” to Flammenkamp’s thesis. Line 33 also leaves the sequence underlying his preperiod bound unspecified.

The cached original PostScript inspected in this review defines the binary outcome sequence; its \(p(L)\) and \(q(L)\) concern that sequence. Ward’s conjecture explicitly concerns nim values. Low identifies the least eventual periods, but does not identify the preperiods. [Ward, Conjecture 1](https://arxiv.org/pdf/1606.04029), [Low, Theorem 1.1](https://arxiv.org/html/2612.36820v1)

A suitable replacement is:

> Flammenkamp conjectured the pair-sum restrictions for the outcome period. Ward formulated the corresponding conjecture for the Grundy period. Low’s theorem identifies these periods for three-move games. Flammenkamp also conjectured that the outcome preperiod is less than \(bc\).

This corrects the historical scope without changing any proved theorem here.

**New arXiv comparisons.** Zhao–Zhang–Shi give fixed bases of three moves with quadratic Grundy preperiods or periods after adjoining a varying fourth move. Pan likewise gives quadratic periods for fixed three-move bases. These support the limited claim at line 355; they do not settle the arbitrary two-move-base result proved here. [Zhao–Zhang–Shi, Theorems 1.1 and 4.1](https://arxiv.org/html/2611.28065v2), [Pan, Theorem 1](https://arxiv.org/html/2611.31336v2)

**AIM comparison.** At the cited commit, the historical notes explicitly state the odd-multiple case’s period alternatives. They also label that case computationally verified with only parts proved. The manuscript’s word “stated” is therefore appropriate; it should not be strengthened to “proved” on this evidence. [AIM historical notes, Case 0](https://github.com/ZacharyHenderson111/AIM2024/blob/0083e70b/historical/subtraction28Oct2016.tex)

**Blocked catalogue verification.** The web tool could not retrieve the DataCite or Zenodo records for [ZE2] and [ZE3]. Shell retrieval was also unavailable because of the restricted network environment; that route was stopped.

The supplied earlier project notes agree with the manuscript’s abstract-only scope descriptions. However, an internal note additionally reports that [ZE2] was removed from Zenodo. I did not independently revalidate that removal. These citations should remain explicitly catalogue-only, with inspectable metadata retained if they are to be marked confirmed. No finding here establishes that either abstract attribution is false.

The source checks and searches in this review were completed by **2026-12-24 23:46:10 JST**, read from `TZ=Asia/Tokyo date`. They included the cited arXiv texts, selected AIM files at the specified commit, exact-title/identifier searches, and unsuccessful catalogue retrievals. **No novelty or priority conclusion is drawn.**

## 8. Review limits

No Lean process was run. External theorems were checked for statement and applicability, not fully refereed. The requested priority adjustment was denied; the commands themselves nevertheless executed and completed. No outward writes or answer-file writes were made.

The mathematical confirmation is complete. The remaining changes concern the historical distinction above, clearer bibliographic verification status, and updating the manuscript’s “English text has not been reviewed yet” notice to reflect this report.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about version 1 of [AMR-2026-061](../papers/subtraction-games-large-third-move/paper.md) as submitted, and the line numbers refer to that text. After it, the statements about the conjectures of Flammenkamp and Ward, the definition of the preperiod in the proof of Corollary B, a part of Section 9, and the statements about the reviews were changed. In Section 9 the entry [ZE2] was replaced by an entry for another record, so [ZE2] in this report is not the [ZE2] of the published text. These changes were not reviewed. The programs and the data were not changed. The programs, logs and tables of the review are not included. The number in the title was replaced, the names of internal folders were removed or replaced, and links to files that are not included were replaced by the names of the files; nothing else was changed. SHA-256 of the original report: `7fd2d7cd17c57f0ab624d6fc89db7d4005390919643a7fe56880bca411e22e51`.
