# ANS-546: Referee report on NOTE11

**Verdict: PROVED after a minor correction to Lemma 1’s scope.** The initialization and phase repair are correct, including for negative exponents. The period and preperiod formulas require no change.

Two statements need correction:

- **WRONG as literally quantified:** Lemma 1, line 53, includes a \(T=0\) case in which \(\tau<-\rho\). Restrict the lemma to \(T\ge1\), and retain the separate \(T=0\) treatment.
- **WRONG coverage description:** line 198’s “all 1,564 classes with \(h\le44\)” means the coprime classes with **\(\delta\le8\)**. There are another 41 coprime classes with \(h\le44\). I checked those too; all passed.

All requested numerical results were reproduced with independently written checkers.

## 1. Scope and verification

I reviewed the submitted `NOTE11.md`, the relevant earlier material, and ANS-536. All 18 entries in the submitted `SHA256SUMS` matched. The note’s hash is:

```text
72f5cc096805b09e35239f5adbb7183fc52f5fc00b4e52093db7f03abe6a87f6
```

The executable checks import none of the supplied mathematical programs. They generate the Grundy sequence directly from the defining mex recurrence and construct the proposed words separately.

Proof-review independence limitation: I read the supplied arguments before completing every independent derivation. Thus this is not a blind proof derivation; the executable checks are independent.

The last recorded verification time was **2026-12-24 16:37:09 JST**.

## 2. Initialization and phase: CORRECT

**CORRECT — lines 90–92, the initialization corollary.**

Write
\[
Y(n)=X_{t+1}(n-a).
\]
The displayed round identity gives
\[
Y(n)=\operatorname{mex}\{Y(n-a),Y(n-b),X_t(n)\}.
\]
This is exactly the recurrence defining the next-round output \(v\).

Agreement sufficiently far left supplies at least \(b\) consecutive initial values. Forward induction then gives \(v=Y\). The argument does not require any exponent to be nonnegative.

The important distinction from the defective NOTE8 initialization is preserved: the seed is in the **far-left periodic region**, not throughout the entire region left of the anchor. The \(Z_0=-1\) disturbance can extend left of the anchor without reaching that seed.

**CORRECT — Lemma \(4'\), lines 94–97.**

Put \(L=N-1\). The ordinary coordinate origins of short-row units are
\[
B_+(k)=2ak+\delta\left(\left\lfloor\frac{k}{L}\right\rfloor+1\right),
\qquad
B_-(k)=2ak-\delta\left\lfloor\frac{k}{L}\right\rfloor.
\]
These formulas include \(k=-1\).

For tail index \(K=Z_t+L\), the right regular continuation starts at
\[
\Phi_t=
\begin{cases}
B_+(K)+\tau_t+2ai_t,&\sigma=+1,\\
B_-(K)+(2a-\tau_t)+2ai_t+(2a-\delta),&\sigma=-1.
\end{cases}
\]
Advancing one phase changes \(\Phi_t\) by \(h\); wrapping the phase changes it by zero. Substitution at \(t=0\) gives
\[
\Phi_t\equiv r+a\pmod h.
\]

To spell out the gluing: in the old anchor’s coordinates, the next output samples the old right continuation after translation by \(c\equiv r\pmod h\). Its regular-row origin is therefore
\[
\Phi_t-c\equiv a\pmod h,
\]
which is exactly the origin of \(X_{t+1}(n-a)\).

The E1 swaps preserve length. The separately displayed \(T=0\) and E2 words have the required phase as well.

**CORRECT — line 171, separation.** The stated bound leaves the recurrence memory and the far-left periodic seed between successive disturbed regions. Negative exponents move unit boundaries by at most \(\rho<\delta<h\); the \(Z_0=-1\) extension is also confined within one long row.

I independently checked phase and propagation in **6,449 states** from the requested 1,611-class word range, and another **1,412 states** from the gcd \(>1\) range, without discrepancy.

## 3. Exponent lemmas and the round calculation

### Lemma 1: one scope correction

**WRONG as written — line 53:** the assertion “\(0\le t\le T\) … \(\tau\ge-\rho\)” includes \(T=0\).

For example,
\[
(a,N,\sigma,\delta,I,e)=(2,2,+1,1,0,1)
\]
has
\[
T=0,\qquad \rho=0,\qquad \tau_0=e-2\delta=-1.
\]
Thus \(\tau_0<-\rho\).

**Repair:** begin Lemma 1 with “Assume \(T\ge1\).” The special \(T=0\) word is already handled in lines 153 and 175. None of the round-induction uses needs the false \(T=0\) assertion.

**CORRECT with that restriction — lines 53–56.** Monotonicity, congruence modulo \(\delta\), the first terminal phase, and the unique positive exponent \(\delta-\rho\) immediately before termination give the stated \(T\).

### Lemma 2: CORRECT

**CORRECT — lines 58–64, in the states used by the proof.**

The negative-unit propagation statements follow from the phase formulas and the fact that the only negative value before termination is \(-\rho\). The nonmarked \(s=1\) boundary requires the preceding-window values explicitly discussed in line 64; it cannot be justified solely by the interior identity.

The argument also handles \(\rho=0\): there are then no negative units.

### Lemma 3: CORRECT

**CORRECT — lines 66–81, including the cases after \(\sigma=-1\).**

The important distinctions are correctly retained:

- For \(N\ge3\), the unit two positions before the window can have exponent \(\tau-\delta\), rather than an exponent at least \(\tau\).
- The exceptional configuration is \(i=N-1,\ s^*\le N-2\).
- For \(N=2\), consecutive marked units require the separate argument.
- When \(N=2,\ 2\delta>a\), excluding E2 leaves \(I=1,\ T=1\). The terminal bound becomes
  \[
  2\delta-\rho=e\le a.
  \]

The sole E1 failure is precisely the second negative-sign inequality at \(t=0,k=0\), with left side \(e+\delta>a\).

My independent check reproduced:

| Check | States | Result |
|---|---:|---|
| Ordinary \((H)\) inequalities | 5,108 | All valid |
| E1 initial exception | 223 | Exactly the specified failure |

### Lemma 4, particularly (3) and (4): CORRECT

**CORRECT — lines 85–129.**

The calculation uses the appropriate boundary displacement when an option crosses a marked unit. This remains necessary for negative exponents.

For the tail:

- The input and output words coincide beyond the output tail in aligned coordinates.
- The own/input options already supply the required mex behavior.
- The remaining check is that the upper option differs from the proposed output.
- Identity \((\flat)\) gives the necessary upper-coordinate thresholds before and after the inserted \(2^\delta\).

**CORRECT — lines 125–127.** The \(j=0\) case, the wrap of \(i_t\), and the case where the upper option enters the tail are covered. In particular, \(\tau'=-\rho\) requires the negative-unit propagation argument; treating it as an ordinary nonnegative tail would leave a gap.

**CORRECT — line 129.** Beyond the inserted block, both the exponent threshold and the geometric displacement change by \(\delta\). The same comparisons therefore apply until the upper option reaches the regular continuation.

**CORRECT — line 134, E1’s first transition.** The exceptional input swap is essential. At the failed-\((H)\) boundary, the option set is
\[
\{1,0,0\}\quad\text{or}\quad\{1,0,3\},
\]
whose mex is \(2\). Keeping the nominal unswapped \(2\) would invalidate this step.

**CORRECT — Lemma 5, lines 131–132.** Its “no positive exponents” wording should refer to the window and completed units: the terminal tail parameter can still be \(\delta-\rho>0\). This does not create a \(3\), because the truncated tail has no \(3\)-part. The stationary recurrence argument is valid.

## 4. Initial words and E2: CORRECT

**CORRECT — Lemma 6, lines 139–143.** The starting coordinates and the substitutions into the round calculation agree with the original two-move sequence on the negative side and with the added \(c\)-option on the nonnegative side.

**CORRECT — Lemma 7, lines 145–151.** The E1 swaps have the stated lengths. The final \(W_0\) swap depends on the available preceding \(3\)-block length; the distinction \(2\delta\le a\) is necessary when \(N=2\).

**CORRECT — Section 5, lines 155–168.**

When \(N=2,\ 2\delta>a\), two consecutive nominal \(W_0\) blocks create an additional interaction. The stationary replacement
\[
W^*=0^{a-\delta}3^{2\delta-a}2^{a-\delta}1^{a-\delta}
\]
is correct.

Both displayed E2 words satisfy the required recurrence. For \(e=\delta\), the first word is already stationary; for \(e>\delta\), the second word is stationary.

For a concrete witness,
\[
(a,N,\sigma,\delta,I,e)=(3,2,-1,2,0,3),
\]
the terminal prefix is
```text
0321002110221
```
followed by repetitions of
```text
0001110221
```
in the displayed anchor coordinates. With \(c=70\), direct computation gives
\[
(\ell,p)=(81,73),
\]
as predicted.

Thus the correction of NOTE10 described in line 205 is mathematically necessary.

## 5. Least period and least preperiod

### Least period: CORRECT, with an explicit expansion

**CORRECT — lines 173–175.** The period \(a+c\) follows from stationarity, phase compatibility, and separation.

The \(p_1,p_2\) construction in line 173 crosses the short row: \(p_1\) lies in the preceding row and \(p_2\) in the following row. It should not be interpreted as two successive unit starts.

Here is a direct alternative proof of minimality that also handles negative exponents and gcd \(>1\).

Outside E2, the terminal word contains only \(0,1,2\). If \(m_k\) denotes the effective \(2\)-block length at a unit, its form is
\[
2^{m_k}0^a1^a\quad(\sigma=+1),
\]
or
\[
0^{a-m_k}2^{m_k}1^{a-m_k}\quad(\sigma=-1).
\]
In the terminal word,
\[
0\le m_k\le\delta<a.
\]
Every marked position retains a nonempty block of length at least \(\delta-\rho>0\). A negative stretch can split a nominal marker into blocks of lengths \(\delta-\rho\) and \(\rho\).

Consequently, the starts of maximal zero runs and maximal \(2\)-runs are intrinsic features of the letter sequence. Count the zero runs between consecutive nonempty \(2\)-runs.

- In the regular long-row region, this count is \(N\).
- Between short-row markers it is at most \(N-1\).
- Splitting a marker only subdivides a gap; it cannot create another gap of size \(N\).

Around one stationary circle, the counts equal to \(N\) form one nonempty block, and the smaller counts form one nonempty block. The terminal tail formulas join directly to the long-row block; they introduce no separated second block of long gaps. The lower bound on \(c\) ensures that the long block is nonempty.

A period translation must preserve these run starts and hence the unique transition between the two blocks. It fixes a distinguished position modulo \(a+c\), so the translation is zero modulo \(a+c\). Therefore the word is primitive.

In E2, the terminal word has exactly one nonempty \(3\)-run per circle, which gives the same conclusion immediately.

This proves
\[
p_{\min}=a+c.
\]
No coprimality assumption enters the argument.

Numerically, the marker-gap structure also held in all **1,983 non-E2 terminal words** in the two word-test families.

### Least preperiod: CORRECT

**CORRECT — lines 177–184.**

In the standard penultimate state, exactly one window exponent remains positive, with value \(\delta-\rho\). The terminal state replaces that old unit’s exponent by zero. Everything to its right agrees, so its last \(3\) is the last mismatch.

With
\[
A=c+A_0+(T-1)(c+a),
\]
the last-mismatch counts give
\[
\ell=
\begin{cases}
A+Kq-a+\delta-\rho,&\sigma=+1,\\
A+Kq-2a+\delta,&\sigma=-1,
\end{cases}
\]
where
\[
K=
\begin{cases}
T+1,&I=N-2,\\
T,&\text{otherwise}.
\end{cases}
\]
Substituting \(q=b-a\) and \(A_0\) gives exactly the table:

| \(\kappa\) | \(I\le N-3\) | \(I=N-2\) | \(I=N-1\) |
|---|---:|---:|---:|
| \(\sigma=+1\) | \(-2a-\rho\) | \(b-3a-\rho\) | \(b-a-\rho\) |
| \(\sigma=-1\) | \(-3a+\delta\) | \(b-4a+\delta\) | \(b-2a+\delta\) |

Thus
\[
\ell=T(b+c)-r+\kappa.
\]

For the exceptional first round, the last altered letters give
\[
\ell=c+h+\delta-r\qquad\text{(E1, \(T=1\))},
\]
and
\[
\ell=c+h+a-\delta-r\qquad\text{(E2, \(T=1\))}.
\]
For E1 with \(T\ge2\), the penultimate state is standard, so the table applies.

**CORRECT — line 175:** the separate stationary words for \(T=0\) agree periodically with the original prefix, giving \(\ell=0\).

## 6. Section 7: the role of \(-\rho\)

**CORRECT — lines 187–191, subject to the \(T\ge1\) scope above.**

The failed earlier control changed a clipping threshold without changing any exponent actually used. Since the genuine exponents are congruent to \(-\rho\pmod\delta\) and already satisfy the bound before termination, that control produced the same words.

The proof uses the bound through two concrete facts:

1. Before termination, the only negative exponent is \(-\rho\), so the negative-unit propagation has only two displacement values, \(0\) and \(\rho\).
2. Since \(\rho<\delta\), a marked negative unit retains a nonempty \(2\)-block.

The distinction between a **deduced bound** and an **imposed clipping operation** is correctly identified. Clipping is unnecessary for constructing the genuine states up to \(T\); the deduced bound remains part of their proof.

I independently reproduced both further checks:

| Check | Count | Result |
|---|---:|---|
| Actually lower negative output exponents by one | 1,575 | Every modified recurrence failed |
| Continue the raw formulas after \(T\) | 6,449 | Recurrence holds; same absolute letter sequence |

These computations do not prove that \(-\rho\) is a universal validity boundary for arbitrary states. The post-terminal re-encoding remains a numerical observation, as line 191 explicitly says, and is not needed for the theorem.

## 7. Independent numerical reproduction

The checkers and logs are in the working folder:

- `check.py`
- `direct.cpp`
- `details.py`
- `hypotheses.py`
- `check.log`, `details.log`, `hypotheses.log`

**NUMERICAL — words and recurrence.** I reproduced the exact 1,611-class range in line 195:

| Initial-word type | Classes | Discrepancies |
|---|---:|---:|
| Standard | 1,270 | 0 |
| E1 | 188 | 0 |
| E2 | 82 | 0 |
| Positive-sign \(T=0\) special word | 71 | 0 |
| **Total** | **1,611** | **0** |

The ranges were
\[
(\delta,H)=(1,34),(2,44),(3,48),(4,52),(5,54),(6,56),(7,58),(8,58),
\]
with \(h\le H\) and \(\gcd(a,\delta)=1\).

All **4,838 transitions** and **1,611 stationary checks** passed.

**NUMERICAL — direct \((\ell,p)\) verification.** I reproduced the same sampling order and seed \(1224\):

| Family | Cases | Discrepancies |
|---|---:|---:|
| \(h\le44,\ 1\le\delta\le8\), coprime classes | 1,564 | 0 |
| Sample from \(130<h\le190,\ 2\le\delta<20,\ a<40\) | 900 | 0 |
| All exceptional \(T\le1\) cases in that larger pool | 139 | 0 |
| Exceptional \(T\le1\) sample with \(44<h\le130\) | 700 | 0 |
| **Total** | **3,303** | **0** |

The direct checker generated **44,813,840 letters**. It verified \(p\)-periodicity over a recurrence-determining window, determined the primitive period of the proposed circular block, and located the last mismatch between \(g(n)\) and \(g(n+p)\). Thus the checks establish the exact least period and preperiod for each tested instance.

**Coverage correction — line 198.** Without the restriction \(\delta\le8\), there are **1,605**, rather than 1,564, coprime classes with \(h\le44\). The omitted 41 classes all passed an additional direct check. One omitted example is
\[
(a,b,\delta,N,\sigma,I,e)=(10,21,9,2,-1,0,9),
\]
with \(h=31\). At \(c=187\), the prediction and direct result are
\[
(\ell,p)=(0,197).
\]

**NUMERICAL — gcd \(>1\).** All **480 classes** from the stated additional ranges passed:

- the first-word comparison;
- 932 transitions and 480 stationary checks;
- exact direct \((\ell,p)\) verification.

The direct gcd checks generated another **658,898 letters**.

The attempted priority adjustment was denied with `setpriority: Operation not permitted`. The checker process nevertheless ran and completed; no successful priority adjustment is claimed.

## 8. Prior work and access limits

**CORRECT — the historical period-rule overlap in line 210.**

The cached historical note contains the explicit decomposition
\[
z+y=(y-x)i+(x+y)j
\]
and the rule assigning period \(x+z\) when
\[
2\le i\le (x+y+1)/2,\qquad j\ge1,
\]
in its \(\delta=1\) discussion. Later sections discuss the \(\pm2\) and \(\pm3\) cases. These are substantive antecedents for period classification, not merely the general pair-sum conjecture. The inspected passages state the rules without a proof. [Historical Ward-group note](https://github.com/ZacharyHenderson111/AIM2024/blob/0083e70bc0145e1aaef2cd77fa72fef20557fa6f/historical/KeanMingAndXueyaoAugust2009.tex).

**CORRECT — earlier preperiodic-word overlap.**

The relevant portions of `verifiedcases2023.tex` explicitly present patterns with prefixes and periodic tails, using tentative language. Its Case 1 and Case 2 therefore must be acknowledged as earlier word-pattern statements. They should not be presented as an established proof of the whole theorem reviewed here. [Earlier verified-case notes](https://github.com/ZacharyHenderson111/AIM2024/blob/0083e70bc0145e1aaef2cd77fa72fef20557fa6f/CollectiveNotes/oldVerifiedCases/verifiedcases2023.tex#L374).

**CORRECT — the limited interpretation of the handwritten maps.**

I inspected the eight-page scan of `triangleStuff.pdf` and the two-page scan of `triangles.pdf`.

They contain blue/yellow region labels, recursive subdivisions, and annotations distinguishing blue behavior for larger \(t\) from mixed behavior at \(t=0\). These support the historical-overlap description in line 210. They do not supply the arbitrary-\(\delta\) preperiod formula or its proof.

**GAP in external verification — the removed Zenodo record.**

The request and line 214 provide no title, DOI, or archived abstract identifying that record. I could not independently identify it or verify its removal. Consequently, its alleged restriction to least period \(b+c\) remains an unverified report here. It is not used as a mathematical premise or as evidence for a priority conclusion.

Live GitHub, raw-file, and API retrieval attempts failed through the web tool. The comparisons above used available local cached sources identified with commit `0083e70bc0145e1aaef2cd77fa72fef20557fa6f`; I did not compare their bytes with a live remote copy.

This was a targeted literature check, not a reproduction of the entire 306-file audit reported in NOTE11. **No novelty claim is made.**

## Final disposition

**The theorem is PROVED with the Lemma 1 scope correction and the explicit least-period argument above.** The repaired far-left initialization and phase lemma are valid, including for negative exponents. Both exceptional preperiod formulas and the E2 stationary words are correct.

The required textual changes are:

1. Restrict Lemma 1’s exponent-bound statement to \(T\ge1\).
2. Clarify that Lemma 5’s absence of positive exponents concerns the window and completed units.
3. Add \(\delta\le8\) to the 1,564-class coverage claim.
4. Keep the removed-record assertion explicitly unverified unless identifying evidence is supplied.

All requested finite checks passed; no counterexample to the theorem was found.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note in Japanese (`NOTE11.md`, not included), written before the text of [AMR-2026-046](../papers/subtraction-games-near-odd-multiple/paper.md); its line numbers refer to that note, and its class of parameters is the class (C) of the paper. NOTE8 and NOTE10 are earlier notes, also not included. The numbers of the statements changed: Lemmas 1, 2, 3, 4, 4', 5, 6, 7, 8 of the note are Lemmas 3, 4, 5, 6, 7, 8, 9, 10, 12 of the paper, and Section 5 of the note is Section 7. The corrections asked for were made. The report calls the use of the identity (♭) in part (3) of Lemma 4 correct; the identity had a wrong index for the positive sign, which was found later and corrected in the paper (identity (F)). Only an inequality that is also true for the correct identity had been used; see ANS-553, Section 4. The removed record discussed in Section 8 is not used in the paper. The programs written for the review are not included. Names of internal folders, links to local files and two file citations were replaced; nothing else was changed. SHA-256 of the original report: `bfb24f88f6e33fdbfaecbbe8148df2be6e2e8d4b9c309a16369102cd83a07e4e`.
