# REQ-510 — Confirmation of AMR-2026-037

**Verdict: the requested mathematics is CORRECT.** Lemma 7 and the constant \(2864N\), independent of \(m\), are **PROVED**. The shrinking argument and Proposition 6 are correct as written. The Status and evidence table accurately distinguish earlier verification from previously unreviewed additions.

All five README commands reproduce successfully. The failure status of `check_all_m.py` is fixed. There is one **nonblocking WRONG statement** in the README: its blanket assurance about every program’s failure status is false for `test_all_m.py`.

Line references below refer to the frozen `paper.md`, `README.md`, and programs.

| Requested item | Verdict |
|---|---|
| Lemma 7, `paper.md:192–219` | **CORRECT — PROVED** |
| Uniform constant \(2864\), `paper.md:221–241` | **CORRECT — PROVED**, using exactly computed table maxima |
| Shrinking and Proposition 6, `paper.md:157–170` | **CORRECT — computer-assisted proof** |
| Theorem A, Status, and evidence table | **CORRECT**, with the dependency on the separate \(m=3\) report retained |
| README reproduction commands | **CORRECT — reproduced** |
| `check_all_m.py` rejects failures with status 1 | **CORRECT — tested** |
| README’s guarantee for every program | **WRONG — nonblocking auxiliary-test issue**, detailed below |

**1. Lemma 7 — PROVED.**

Write \(H_P=\sum_Q\gamma\), and retain the notation \(X_v,E,e_v,e_1,u\) of the proof. The pair counting gives exactly
\[
H_P=2M(X_v+e_v)-2E-2e_1-Mu.
\]
Here \(|e_v|\le N\).

The bound \(|e_1|\le MN\) is correct. In each row, counting the complete empty runs whose closing cells lie in the square can add cells to the left of the square and omit an unfinished run at the right. Each contribution is at most \(M\), and their signs are opposite. Their difference therefore has absolute value at most \(M\).

The endpoint estimate in `paper.md:211` also covers small squares. In a column, complete vertical bars contribute zero to
\[
m(\text{number of ends})-2(\text{number of vertical-bar cells}).
\]
There are at most two bars cut by the boundary. A cut bar with one endpoint contributes absolute error at most \(m-2\). If a bar intersects the interval without either endpoint inside, it covers the entire interval, whose length is at most \(m-2\), and contributes error at most \(2(m-2)\). Consequently, before the horizontal shift, the total error is at most \(2(m-2)N\). The shift changes the endpoint count by at most \(N\), giving
\[
\left|u-\frac2mX_v\right|\le3N.
\]

Thus
\[
H_P=\left(2M-\frac{2M}{m}\right)X_v-2E+\eta_P,
\qquad |\eta_P|\le7MN.
\]
Apply the same argument to the transpose and add. Since
\[
2M+4-\frac{2M}{m}=\frac{2(m^2+1)}m,
\]
the result is precisely Lemma 7, with error \(14MN\).

**2. The \(m\)-independent constant — PROVED.**

The remaining boundary estimates in `paper.md:223–227` are correct:

- Replacing the strip costs by three times the one-row costs contributes at most \(24MN\) across both packings.
- Lemma 7 contributes \(42MN\) after multiplication by three.
- Transpose cancellation leaves at most \(4N\max|\varphi|\).
- The state potentials telescope, leaving at most \(4N\max|\Phi|\).

**NUMERICAL — exact computation:** parsing the certificate independently of the supplied checker reproduced
\[
a=\frac{99487401}{4},\qquad b=60688684.
\]
Symmetry expansion preserves the absolute coefficient bounds. Hence
\[
K=11+\frac{2(a+b)}{3D}
=\frac{343562137}{120000}
=2863.017808\ldots<2864.
\]
The coefficient of \(N\) in `paper.md:238` is
\[
\frac{m(m-1)}{m^2+1}K<K.
\]
This proves the claimed uniform error for every \(m\ge5\). The \(m=4\) estimate \(235N\) in Theorem B is stronger than required, completing Theorem A(b).

**3. Shrinking and Proposition 6 — CORRECT.**

The English proof correctly handles both source and target state classes. In particular, continuing fixed source clocks produce target clocks \(M-1\) or \(M-2\); these decrease together with newly introduced clocks. This preserves their small differences exactly. For an unlowered free source clock, the target clock is at most \(M-5\), so its difference from a new clock stays in the class “at least 2.”

For fixed types and state classes, the slack is affine in \(M\) and the free source clocks. Its contraction difference therefore depends only on the discrete data and the selected upper-clock set.

The representative construction in `paper.md:170` is valid: shorten every unchosen gap to at most 2, then give the chosen gap the remaining length needed for total 9. At most three unchosen gaps remain, so the chosen gap has length at least 3. The proposed sequence of contractions and inverse contractions preserves the required data.

Together with the finite comparisons, this proves Proposition 6 for every \(m\ge5\).

**4. Theorem A, Status, and evidence — CORRECT.**

The distinctions in `paper.md:5` and `README.md:9–19` accurately describe the earlier reports:

- ANS-500 verified both separate certificates and established constants 235 and 2714.
- ANS-501 verified the contact identities and bad-chain arguments.
- ANS-508 established the all-\(m\) induction and a plane bound with an unspecified \(C_mN\), rather than the new constant independent of \(m\).

The frozen text explicitly marks the new wording, Lemma 7, constant, and rewritten programs as previously unreviewed. This confirmation now supplies the requested proof review and reproduction checks; it is not a comprehensive source audit of every rewritten program.

The conclusion for \(m=3\) remains an explicitly cited dependency on AMR-2026-020. Its certificate was not reaudited here.

**5. Reproduction and exit statuses — numerical results.**

Using Python 3.9.6, all five README commands completed with exit status **0**.

| Command | Reproduced result |
|---|---|
| `check_all_m.py` | All six base-case counts agree; 258,437 comparisons; minimum slack and difference 0; no failures |
| `test_all_m.py` | Larger direct enumerations agree; 32 packings and 800 squares pass; controls agree |
| `check_strip.py`, \(m=4\) | 154,039 windows; 2,021 equalities; minimum 0 |
| `check_strip.py`, \(m=5\) | 2,137,010 windows; 16,436 equalities; minimum 0 |
| `check_contacts.py` | 240 random and 1,125 sparse packings pass; 705 bad chains |

All seven file hashes in the README match. The three certificate hashes also match those recorded in the earlier reviews.

For the failure-status regression, lowering one stored \(c_0\) by 1 produced negative steps, printed `REJECTED`, and made `check_all_m.py` exit **1**. The repair at `check_all_m.py:189–201` works.

**6. Nonblocking WRONG statement — README failure-status guarantee.**

`README.md:33` says:

> Each program ends with exit status 0 only if its checks succeed.

However, `test_all_m.py:120–121` prints the direct-enumeration results without asserting that their negative counts vanish.

I confirmed this with an actual one-integer certificate mutation, without changing the program. In the record
```text
S ..= ..> 01:-1,02:0,12:1 -17369302 3550394 0 20000000 0
```
replace `-17369302` by `-17369303`.

With `PYTHONHASHSEED=0`, `test_all_m.py` then reports **four negative steps, minimum −1**, for each directly enumerated \(m=11,12,13,14,16\), but finishes with
```text
RESULT: all tests passed
```
and exits **0**.

**Repair:** store each enumeration result and assert that its negative count is zero. Similarly, the controls in `check_strip.py:168–182` and `check_contacts.py:165–173` should assert their expected outcomes if the README retains its blanket guarantee. Alternatively, narrow that sentence.

This issue does **not** affect the original certificate or the proof of Theorem A.

*Environment limitation:* `nice` reported that its priority adjustment was not permitted; the launched Python checks nevertheless completed. All scratch files and logs were written only in the assigned working folder.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-037](../papers/goddard-bar-packings/paper.md) before its last changes; its line numbers refer to that version. After the report the programs `test_all_m.py`, `check_strip.py` and `check_contacts.py` were changed so that a failed test or control gives a nonzero exit status, and the statements about the review status and the list of hashes were changed. These changes were not reviewed. The altered certificates and the programs written for the review are not included. The report above is unchanged. SHA-256 of the original report: `6793d2b887ae5b62d347dfe902a1277a46d2b545aca608475a9fbbcd1c231194`.
