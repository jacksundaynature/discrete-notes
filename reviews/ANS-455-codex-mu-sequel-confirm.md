# Confirmation report on REQ-455

**Verdict: CORRECT mathematical conclusions; minor editorial and review-status edits needed.** Section 8.2 and Corollary H through length 15 are confirmed. Lemma 4a and the corrected shift action are transcribed correctly.

Line references below concern the frozen files. “Exact verification” means acceptance by integer, rational, or outward-rounded rational interval arithmetic. Decimal approximations are labelled separately. Results previously reviewed in ANS-438, ANS-445, and ANS-448 remain explicit dependencies.

| Location | Verdict | Finding |
|---|---|---|
| `PAPER2.md:179–182`, periods 14 and 15 | **CORRECT** | Independent class enumeration, sampled exact certificate replay, and independent verification of the exceptional period-14 word pass. |
| `PAPER2.md:186–189`, Corollary H | **CORRECT** | The extension to length 15, including the exceptional square, follows under the stated dependencies. |
| `PAPER2.md:87–90`, Lemma 4a | **CORRECT** | The multi-cycle padding argument is transcribed correctly. |
| `PAPER2.md:188`, shift action | **CORRECT** | The positive diagonal factor repairs the earlier coordinate statement. |
| `PAPER2.md:24`, “1416 primitive ones” | **Needs clarification** | These are primitive classes of **lengths 2 through 15**. |
| `PAPER2.md:16–17,213–215,220` | **Needs updating** | Record this confirmation, distinguishing sampled replay from a complete independent replay of all 958 certificates. |
| `NOTE1415.md:11,16` | **Needs numerical clarification** | The margin is rounded; the long-cycle certificate has 98 auxiliary vectors and 135 total states. |

## 1. Period-14 and period-15 census

**Exactly verified in this round.** I independently enumerated primitive binary words and their orbits under rotation, reversal, and complementation, without using the supplied canonicalization function.

| Length | Primitive classes | Saved one-cycle certificates | Uncovered classes |
|---:|---:|---:|---|
| 14 | 352 | 351 | `00011001110011` |
| 15 | 607 | 607 | None |

The certificate collections contain no duplicate classes. Their saved witness keys agree with their certificate keys.

Independent enumeration also reproduced the counts for lengths 2 through 13:
\[
1,1,2,3,5,8,14,21,39,62,112,189.
\]
Consequently,
\[
457+352+607=1416
\]
primitive classes occur at lengths **2 through 15**. Including the single-letter class gives 1417 nonempty primitive classes through length 15. The abstract should state the length range explicitly.

### Random certificate replay

Using seed `45520261224`, I sampled **64 certificates from each period**, uniformly without replacement within each collection. All **128** passed exact replay using the saved rational combinations and the unchanged `check` function. The checker’s function ASTs agree with those from REQ-438.

The sample contains **5,334 contracting edges**. Its largest coefficient sum is exactly
\[
\frac{199999990281547}{200000000000000}<1.
\]

I additionally replayed the certificate for
\[
w=000001010010011,\qquad v=(000010)^6\,0.
\]
It passes, confirming the length-37 cycle reported at `PAPER2.md:180`. This saved certificate has **37 cycle states and 98 auxiliary states, hence 135 states in total**. Clarify “98” at `NOTE1415.md:16` accordingly.

Zeroing a saved contracting combination was rejected for each period. Replay used only the standard library. All **29** files listed in `SHA256SUMS` matched their recorded hashes.

**Scope:** this round independently replayed 128 random certificates plus the additional long-cycle certificate. It did not independently replay all 958. The complete replay remains attributed to Claude running Codex’s unchanged checker.

## 2. Independent verification of `00011001110011`

**Exactly verified.** I wrote `derive14.py` and `independent14.py`; neither imports `verify14.py`.

Starting directly from equation (1), the derivation factors each cycle product through a three-dimensional image. The complete reduced characteristic polynomials for `001011` and `001101` agree identically. Thus their analytic Perron eigenvalues, and hence \(\nu_j,\sigma_j^2,V_j\), agree.

At eigenvalue \(1\), both reduced determinants equal
\[
(t-1)^{12}F(t),
\]
where
\[
F(t)=t^6-1599t^5-99301t^4-613322t^3
      +5658t^2-423t+1.
\]

The independent verifier:

- isolates the unique root in \((0.0024,0.0025)\) to width below \(2^{-300}\);
- verifies polynomial left and right eigenvector identities exactly modulo \(F\);
- proves the required eigenvector positivity;
- normalizes \(\mathbf1^{\mathsf T}y_j=1\) and \(\ell_jy_j=1\);
- checks every contracting edge and all endpoint and bridge comparisons with outward-rounded dyadic intervals.

The root is **numerically**
\[
\tau\approx0.002421918842953655.
\]

| Certificate | Side | States | Contracting edges |
|---:|---|---:|---:|
| 0 | Left | 31 | 50 |
| 1 | Left | 31 | 50 |
| 2 | Right | 44 | 76 |
| 3 | Right | 44 | 76 |

All **252** contracting edges pass. Their largest coefficient sum is exactly
\[
\frac{562947152444893}{562949953421312}<1.
\]

For every rotation, all three sufficient comparisons for Theorem D(2) hold. The dominant cycles for rotations \(k=0,\ldots,13\) are:

| Rotations | Dominant cycle |
|---|---|
| \(0,1,9,10,11,12,13\) | `001101` |
| \(2,3,4,5,6,7,8\) | `001011` |

Every one of the **42** comparison ratios is strictly below
\[
0.998921712.
\]
Therefore the smallest certified relative margin exceeds
\[
\boxed{0.00107828}.
\]

The supplied `0.00108` is a rounded numerical display, not a rigorous lower bound. The weaker bound `0.0010` in the paper is safe. Prefer:

> The smallest certified relative margin exceeds \(0.00107828\), approximately \(0.00108\).

Independent controls rejected zeroed left and right combinations, a deleted edge, and weakened endpoint witnesses. Direct subsequence DP, direct transfer coefficients, and shifted-endpoint coefficients also agreed in **4,410 finite cases**: fourteen rotations, \(m=0,\ldots,4\), and binary patterns of lengths \(0,\ldots,5\).

These checks confirm `verify14.py`’s substantive verdict independently.

## 3. Corollary H and the exceptional square

**CORRECT under the stated dependencies.**

The previous results cover primitive lengths 2 through 13. The census and verification above cover primitive lengths 14 and 15. Constant words satisfy the conjecture directly.

If \(w=z^d\) and the conjecture holds for \(z\), its conclusion restricts to exponents \(dm\), since
\[
w^m=z^{dm}.
\]
The only nontrivial power of the exceptional length-seven class within length 15 is its square.

For that square, positive density of an arbitrary exceptional set would not suffice. The written argument correctly uses its specific irrational-rotation description:
\[
\mathcal M=\{n:(n-c')\bmod\nu\in I\},
\qquad \nu\notin\mathbb Q.
\]
Because \(2/\nu\) is irrational, the sequence
\[
(2m-c')\bmod\nu
\]
is equidistributed. Hence
\[
\{m:2m\in\mathcal M\}
\]
has density \(|I|/\nu>0\). For the explicit interval in Theorem E, this density is \(1/(10\nu)\).

Thus Theorem E excludes each fixed bounded-end periodic template for the square on infinitely many exponents. Rotations of squares are squares of rotations, and reversal and complementation preserve occurrence counts. The exceptional classes in Corollary H are therefore exactly those stated.

The qualification at `PAPER2.md:191` is also correct: this does not establish failure at every sufficiently large exponent.

## 4. Lemma 4a and shift action

### Lemma 4a

**CORRECT.** For \(u\) not a power of \(v_j\), primitivity excludes \(v_juv_j\) from \(v_j^\infty\). Sufficiently long padding \(v_j^R\) excludes every other advertised periodic class by Fine–Wilf.

Consequently each of the \(s-1\) disjoint padded connectors in
\[
(v_j^{2R}u)^s
\]
forces a noncycle step. The certificate gives
\[
\rho(\widetilde A_u\widetilde A_{v_j}^{2R})\le\theta.
\]
Taking \(R\to\infty\) yields
\[
\ell_j\widetilde A_uy_j\le\theta.
\]
This faithfully incorporates the repair supplied in ANS-448.

### Positive monomial conjugacy

**CORRECT.** With zero-based indices, let \(w^{(k)}\) be the left rotation by \(k\), and define
\[
(P_kz)_r=z_{(r+k)\bmod p},\qquad
D_{k,rr}=t^{-\lfloor(r+k)/p\rfloor}.
\]
Then
\[
\widetilde A_a^{\,w^{(k)}}
=(D_kP_k)\widetilde A_a^{\,w}(D_kP_k)^{-1}.
\]

The conjugating matrix and its inverse preserve nonnegativity. Applying it to certificate vectors preserves the cycle labels and all domination coefficients, including their sums. The statement at line 188 is therefore correct. The independent finite checks also verified this conjugacy entrywise at \(t=1/7\).

## 5. Review status and provenance

The draft correctly distinguishes the earlier reviews and explicitly disclaims novelty at line 3. No novelty assessment or new literature search was performed in this confirmation round.

Update the review table, verification section, and provenance to record:

> Codex independently confirmed the period-14/15 class counts, replayed 128 randomly selected saved certificates and the additional length-37-cycle certificate, independently verified the exceptional period-14 word by exact arithmetic, and confirmed Corollary H through length 15.

Replace “it has no independent check yet” at line 215. Retain attribution of the **complete 958-certificate replay** to Claude using Codex’s checker. Theorems A, B, D, E, Proposition G, and the earlier 455-certificate verification remain dependencies reviewed in the preceding reports; they were not all recomputed here.

The working folder contains the independent programs, spectral data, sample manifest, exact comparison results, and successful logs. Computation was serial and single-threaded. No requested component remains blocked.

Final verification checkpoint: **2026-12-24 11:01:25 JST**.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-026](../papers/most-frequent-subsequences-short-periods/paper.md) before its last changes (`PAPER2.md`) and a working note on the lengths 14 and 15 (`NOTE1415.md`), which are not included; its line numbers refer to them. The changes it asks for were made. The changes made after the report are listed at the end of Section 12 of the paper and were not reviewed. The programs `independent14.py` and `derive14.py` and their data are included in [`period14/codex`](../papers/most-frequent-subsequences-short-periods/period14/codex/independent14.py); only the paths of the input files were changed. The other programs written for the review are not included. The report above is unchanged. SHA-256 of the original report: `17eea5af57614399a6e0332ea096190bee01f93bfb3554386f0ee90eb3a83795`.
