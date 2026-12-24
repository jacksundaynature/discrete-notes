**Review of the hand bounds for two-length bar packings**

**Verdict:** Theorems A and B are **PROVED**. Lemma 2’s one-cell-gap construction and its injectivity argument are correct. The boundary terms can be justified as described below. The displayed numerical bounds are correct.

There are minor **GAPs in the computational checks**, not in the mathematical conclusions: some tests only print failures, and the annealing programs test a fractional assignment rather than the deterministic assignment in the proof. The request also interchanges the test counts: the submitted `ident.py` checks **660** random packings; `chains.py 300` checks **3000**.

References below are to the submitted `NOTE_ratio7.md` unless another file is named.

| Item | Verdict |
|---|---|
| Proposition 1, including its coefficients and exceptional case | **PROVED** |
| Theorem A, including \((3,3)\) | **PROVED** |
| Lemma 2: existence of the one-cell gap | **PROVED** |
| Lemma 2: injectivity for \(b\ge4\) | **PROVED** |
| Theorem B and its numerical values | **PROVED**; decimals independently reproduced |
| Equal-length specialization and comparison with 037 §3 | **PROVED**, with the distinction below |
| Recovery near a bad-chain endpoint | Correctly presented as **numerical evidence**, not a proof |

**1. Proposition 1 — PROVED (lines 11–28).**

Write \(c_1\) for the number of contacts across horizontal cell adjacencies and \(r_1\) for the number of horizontal empty runs. For periodic packings, counting the right neighbours of covered cells gives
\[
r_1=aH+bV-(a-1)H-c_1=H+bV-c_1.
\]
Consequently,
\[
E=A r_1-\delta_1.
\]

The side-component decomposition counts every horizontal contact exactly once:
\[
c_1=\sum_K c(K)+\varepsilon_1,
\qquad
\sum_K v(K)=2V.
\]
Thus
\[
P_1=A(c_1-2V)+\delta_1
\]
and hence
\[
E=ABV+A(H-V)-P_1.
\]
Transposition gives the other identity.

Subtracting gives
\[
P_1-P_2=(AB-A-B)(V-H)=\kappa(V-H).
\]
Also, \(T=ABX-(a+b)E\), so substitution gives
\[
T=bP_1+aP_2+(b-a)(H-V).
\]
Eliminating \(H-V\) when \(\kappa\ne0\) yields exactly the coefficients on line 24.

For \(a,b\ge3\), \(\kappa=0\) occurs only at \((3,3)\); otherwise \(\kappa\ge1\). If, for example, \(b\ge a\), then
\[
b-\frac{b-a}{\kappa}\ge a,
\qquad
a+\frac{b-a}{\kappa}\ge a.
\]
The opposite ordering follows by transposition. At \((3,3)\), the uneliminated identity gives
\[
T=3(P_1+P_2).
\]
The exceptional case is therefore handled correctly.

**2. Theorem A — PROVED (lines 30–36).**

For any finite side component, connectedness gives \(c(K)\ge v(K)-1\). Equality requires a tree with unit edge weights and no perpendicular end contacts. A singleton cannot attain equality in the full packing, since its long side must have a contact.

In the absence of bad chains, therefore, every component contributes \(c(K)-v(K)\ge0\). Since the other terms in \(P_1,P_2\) are nonnegative, the identities above give \(T\ge0\) in a periodic packing, including \((3,3)\).

For a nonperiodic packing, the omitted boundary argument is valid. In an \(N\times N\) square, retain complete bars and their side graph. Only \(O_{a,b}(N)\) sides have contacts affected by the boundary. A deficient component of the restricted graph that is not a genuine bad component must meet these affected sides. Each such component has deficit at most one, so their total negative contribution is \(O_{a,b}(N)\). This also handles infinite components cut into finite pieces.

Thus
\[
P_1,P_2\ge-O_{a,b}(N),\qquad T\ge-O_{a,b}(N),
\]
which proves the stated lower density.

The special observation on line 36 is also correct: without parallel contacts, each side component is a singleton supplied with at least one perpendicular end contact.

**3. Lemma 2: the one-cell gap — PROVED (lines 40–46).**

Let \(Z\) occupy column \(c\), rows \(s,\ldots,s+B\), and suppose both its sides belong to bad chains.

Every contact along either side is then a parallel contact of weight one. Two disjoint vertical bars of equal length can overlap in exactly one row only at their endpoints. Hence all these contacts occur at row \(s\) or \(s+B\).

Suppose a bottom contact exists. Its neighbouring bar \(Y\) starts at row \(s+B\).

Both neighbours of
\[
g=(s+b,c)
\]
are covered. On a side with a bottom contact, the neighbouring vertical bar covers the corresponding neighbour of \(g\). On a side without a bottom contact, rows \(s+1,\ldots,s+B\) of that neighbouring column are empty. Maximality forces the next cell, at row \(s+b\), to be covered.

The cell \(g\) itself is empty:

- A vertical bar covering it would start there, because the preceding cell belongs to \(Z\). It would overlap \(Y\) along \(B\) rows, contradicting the unit weight of the bad-chain edge.
- A horizontal bar covering it must avoid \(Y\)’s column. Its end would therefore touch \(Y\)’s side, contradicting the absence of perpendicular end contacts in that bad component.

Thus \(g\) is a horizontal empty run of length one. When no bottom contact exists, reflection gives the corresponding gap immediately above \(Z\).

**4. Lemma 2: injectivity and the inequality — PROVED (lines 48–50).**

Use exactly the deterministic assignment on line 48: choose the lower gap whenever there is a bottom contact; otherwise choose the upper gap.

Two different bars can receive the same assigned cell only if they lie in the same column, with that cell immediately below the upper bar \(Z\) and immediately above the lower bar \(Z''\). Then \(Z''\) starts at row
\[
s+b+1=s+B+2.
\]

The bar \(Y\) supplying the bottom contact to \(Z\) occupies rows
\[
s+B,\ldots,s+2B.
\]
For \(B\ge3\),
\[
s+B<s+B+2<s+2B.
\]
Therefore \(Z''\) would touch the side of \(Y\) at an interior row. That is impossible for a unit-weight parallel contact in a bad chain. This proves injectivity.

This is the precise use of \(b\ge4\). For \(b=3\), the indicated row is an endpoint, so this contradiction is unavailable. This establishes the scope of the argument; it does not by itself show that the final inequality is false for \(b=3\).

Each assigned gap contributes \(a-2\) to \(\delta_1\), so
\[
\delta_1\ge(a-2)G.
\]
There are at most \(V+G\) sides belonging to bad chains, while each bad chain uses at least two. Hence
\[
2\beta\le V+G.
\]
It follows that
\[
\begin{aligned}
P_1
&\ge-A\beta+(a-2)G\\
&\ge-\frac A2V+\frac{a-3}{2}G
\ge-\frac A2V.
\end{aligned}
\]
The transposed inequality follows identically.

For finite squares, discard a collar of fixed width depending only on \(a,b\). Only \(O_{a,b}(N)\) bars and local incidences are affected. The same argument gives the required inequalities with an \(O_{a,b}(N)\) error.

**5. Theorem B — PROVED (lines 52–54).**

Proposition 1 and Lemma 2 give
\[
E\le AH+A(B-\tfrac12)V,
\qquad
E\le B(A-\tfrac12)H+BV.
\]
Boundary errors are \(O_{a,b}(N)\).

Let \(t=bV/X\). Dividing the two right-hand sides by \(X=aH+bV\) gives
\[
f(t)=\frac Aa(1-t)+\frac{A(B-\tfrac12)}b\,t,
\]
\[
g(t)=\frac{B(A-\tfrac12)}a(1-t)+\frac Bb\,t.
\]
For \(a,b\ge4\), \(f\) increases and \(g\) decreases. At \(t=0\), \(f<g\); at \(t=1\), \(f>g\). Thus \(\min(f,g)\) has its maximum at their unique intersection.

The difference between the original right-hand sides is
\[
-pH+qV,
\]
where
\[
p=AB-A-\frac B2,\qquad q=AB-\frac A2-B.
\]
Both are positive, and equality occurs at \(V:H=p:q\). The intersection value is precisely
\[
\rho=\frac{A(B-\tfrac12)p+Aq}{aq+bp}.
\]
Therefore
\[
E\le\rho X+O_{a,b}(N),
\qquad
X\ge\frac{N^2}{1+\rho}-O_{a,b}(N).
\]
This proves the theorem without a ratio restriction.

**Numerical verification.** Exact arithmetic independently gives:

| \((a,b)\) | Exact lower bound | Decimal | Rounded value in the note |
|---|---:|---:|---:|
| \((4,29)\) | \(2161/7852\) | 0.275216505349 | 0.27522 |
| \((4,1000)\) | \(1112216/4435889\) | 0.250731251391 | 0.25073 |
| \((5,61)\) | \(3364/15799\) | 0.212924868663 | 0.21292 |
| \((6,91)\) | \(15418/87733\) | 0.175737749763 | 0.17574 |
| \((10,1000)\) | \(253700/2514437\) | 0.100897338052 | 0.10090 |

All five displayed values on lines 60–64 are correct. I also reran `bound.py`; its assertions passed and its output agreed with the submitted log.

**6. Equal lengths and comparison with 037 — PROVED, with a wording qualification (line 56).**

For \(a=b=m\), put \(M=m-1\). Then \(p=q\), and
\[
\rho=\frac{M(M+\tfrac12)}{2m}
=\frac{(m-1)(2m-1)}{4m}.
\]
Consequently,
\[
\frac1{1+\rho}=\frac{4m}{2m^2+m+1}.
\]

This is an unconditional hand proof for every \(m\ge4\).

It agrees exactly with the value in **037, line 92**. However, distinguish two claims:

- **037 §3’s contact argument** obtained this value conditionally on recovering half the bad-chain loss. The present argument removes that hypothesis for the numerical bound.
- **037 as a whole** already proves the stronger unconditional bound \(2m/(m^2+1)\), using computation; see its Theorem A(b), lines 17–29.

The present proof need not establish 037’s particular sufficient condition that the positive terms recover half of the *actual* bad-chain loss. Instead, it combines a bound on the number of bad chains with compensation from doubly bad bars. Its unconditional numerical conclusion is nevertheless exactly as stated.

**7. What the supplied identity tests actually check.**

**`ident.py`: correct identity; numerical check reproduced.** Its lines 2–3 and 34 test
\[
2T=bA(s_1-f_H)+aB(s_2-f_V)+2b\delta_1+2a\delta_2.
\]
This is genuinely related to Proposition 1, rather than an unrelated identity. Direct contact counting gives
\[
P_1=\frac A2(s_1-f_H)+\delta_1+A(H-V),
\]
\[
P_2=\frac B2(s_2-f_V)+\delta_2+B(V-H).
\]
Substitution into Proposition 1’s expression for \(T\) yields exactly the tested formula.

The program runs 60 random packings for each of 11 pairs, hence **660 random packings**, plus standard packings. My rerun reported zero mismatches.

**`chains.py`: correct component-based test; numerical check reproduced.** Lines 15–40 compute the side components and their contributions to \(P_1\). Lines 44–45 assert
\[
P_1-P_2=\kappa(V-H)
\]
and the eliminated identity for \(\kappa T\). Every tested pair has \(\kappa\ne0\), so the second assertion genuinely tests the stated formula for \(T\). Running it with argument `300` checks **3000 random packings**, plus standard packings. My rerun completed successfully.

The submitted note’s attribution on line 68 is correct; the attribution in the request should be corrected.

**GAP — test failure signalling.** In `ident.py`, line 39 accumulates random-test mismatches but does not assert that their number is zero. A random-test failure could therefore leave a successful exit status. Add an assertion for each tested identity.

**GAP — coverage of Lemma 2’s checks.** `chains.py` prints the ratios associated with the half bounds at lines 53–57, but does not assert those bounds. Also, `attack.py` and `attack2.py`, lines 27–31, distribute weight \(1/\lvert g\rvert\) over eligible gaps. They test a fractional assignment, not the deterministic assignment in the proof. Replace or supplement that check with the stated deterministic choice and a uniqueness assertion.

These are limitations of the tests. The hand proof above repairs the mathematical justification.

**8. Additional numerical checks and independence limitation.**

I wrote `review_checks.py` in the assigned working folder. It imports none of the submitted programs and separately constructs packings, verifies maximality, counts contacts and empty runs, and builds side components by graph traversal.

The completed run checked:

- **1470 random maximal packings:** 30 for every pair \(2\le a,b\le8\), on tori whose dimensions exceeded twice the corresponding bar lengths.
- Both original formulas for \(E\), the difference identity, and both expressions for \(T\), including \((3,3)\).
- Lemma 2 wherever its hypotheses hold, including the deterministic gap map and its injectivity. There were 10 eligible vertical and 6 eligible horizontal gap assignments in this sample.
- Theorem A’s inequality whenever neither orientation had a bad chain.
- Exact bound symmetry and comparison with \((a+b)/(ab+1)\) for \(4\le a,b\le100\), and the diagonal specialization for \(4\le a\le100\).

All assertions passed. These finite results are **numerical checks**, not substitutes for the proofs.

This was not a blind review: I read the note and supplied implementations before writing this checker. Its implementation is separate, but it does not satisfy the strongest “write before reading the author’s code” independence criterion.

**9. Recovery near the top of a bad chain — correctly classified as numerical evidence.**

The requested status check passes:

- Line 5 explicitly separates the hand proofs from Section 4’s computational evidence.
- Section 4’s heading, line 70, explicitly says it is not a proof.
- Line 82 qualifies the old-program values.
- Line 84 identifies floating-point HiGHS computations and the absence of rational verification.
- Lines 96–99 explicitly mark both proposed global ingredients, (U) and (S), as unproved.

I did not rerun or certify those optimization computations. They are not used in the proofs of Theorems A or B.

No novelty claim is made here, and no external literature search was undertaken for this review.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a working note in Japanese (`NOTE_ratio7.md`, not published) and its test programs, which are not published either. The note is the basis of Section 14 in version 4 of [AMR-2026-050](../papers/two-length-bar-packings/paper.md): Proposition 1, Theorem A, Lemma 2 and Theorem B of the note are Proposition 12, Theorem 13, Lemma 14 and Theorem 15 there. “037” is [AMR-2026-037](../papers/goddard-bar-packings/paper.md). The numbers called \(p\) and \(q\) in the report are half of those in the paper, and \(H,V\) are called \(n_h,n_v\) there. After the report the argument for the border was written into the text, and a new program, `test_contacts.py`, was written without the two defects in item 7. The English text and this program were reviewed in [ANS-640](ANS-640-codex-050v4-sec14.md). The recovery near the end of a bad chain, item 9, is not used in the paper. The script written for the review is not included. The request number was removed, and the word “frozen” was replaced by “submitted”; nothing else was changed. SHA-256 of the original report: `89d3a5a2464b29ba86567aa6f4ce33f78fd34be4ab4385a48cb240fafd3d2133`.
