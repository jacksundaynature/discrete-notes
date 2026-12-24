**ANS-522 — Referee report on NOTE6, Lemma A and Theorem F**

**Verdict: PROVED.** Lemma A, the stabilization bound in Theorem F, the period divisibility statement, and \(\ell\le(k+2)c\) follow by hand from the previously established state transitions. The balanced-word argument decides the surviving class without the earlier comparison of total lifetimes. The general closed formulas for the disagreement positions remain an **acknowledged GAP**, supported by computation; they are unnecessary for Theorem F.

All line references below refer to the frozen `NOTE6.md`, unless another file is named. All 16 entries in its `SHA256SUMS` were verified.

| Item | Verdict | References |
|---|---|---|
| Lemma A, including zero initial lifetime | **CORRECT / PROVED** | Lines 19–35 |
| Balanced-word property and weights | **CORRECT / PROVED** | Lines 39–45 |
| Extinction by \(T=2W-3\) | **CORRECT / PROVED** | Lines 47–53 |
| Stabilization on the surviving side | **CORRECT / PROVED** | Lines 55–59 |
| Nonextinction and surviving-class inequalities | **CORRECT / PROVED** | Lines 61–64 |
| Stabilization of the additional S index | **CORRECT / PROVED** | Lines 66–68 |
| Transfer to period divisibility and the preperiod bound | **CORRECT / PROVED** | Line 68; details below |
| General closed disagreement-position tables | **GAP, explicitly acknowledged** | Lines 15, 72–80, 92 |
| Recorded computational checks | **NUMERICAL: reproduced** | Lines 84–88 |
| Reference to “035’s Theorem 3” for the surviving-class table | **WRONG reference number** | Line 13; the published table is in Theorem 1 |

**1. Lemma A — PROVED.**

Fix particle \(n\), with initial class \(X_n\) and lifetime \(l\). At round \(t\ge1\), its incoming sign is term \(t-1\) of \(S_{n-1}\).

Let \(\theta\) be the number of incoming terms needed to encounter \(l\) signs opposite to \(X_n\). Set \(\theta=0\) when \(l=0\), and \(\theta=\infty\) if fewer than \(l\) opposite signs occur.

The output stream consists of \(\theta+1\) copies of \(X_n\), followed by the incoming stream starting at incoming index \(\theta\). The extra copy accounts for round 0. The visit that consumes the last unit of lifetime still writes the particle’s sign.

For \(X_n=\mathrm O\), this removes the first \(l\) incoming S symbols, giving
\[
B_n(t+1)=\max\{0,B_{n-1}(t)-l\}.
\]
For \(X_n=\mathrm S\), it converts the first \(l\) incoming O symbols into S and adds the round-0 S, giving
\[
B_n(t+1)=\min\{t+1,B_{n-1}(t)+l+1\}.
\]

These formulas also handle \(l=0\): the prescribed round-0 sign remains the first output term, and subsequent terms are inherited unchanged. Thus lines 27–35 are correct, including the \(+1\).

**2. The balanced-word argument — PROVED.**

Write
\[
l_O+l_S+1=W,\qquad
\delta_n=
\begin{cases}
-l_O,&X_n=\mathrm O,\\
l_S+1=W-l_O,&X_n=\mathrm S.
\end{cases}
\]

The balance assertion in line 44 follows directly from the rotation. If
\[
x_{n+1}=x_n-s\pmod a,\qquad 0\le x_n<a,
\]
then
\[
[x_n<s]=\frac{x_{n+1}-x_n+s}{a}.
\]
Consequently, the number of such indicators in any length-\(L\) block differs from \(Ls/a\) by less than 1. It is therefore either \(\lfloor Ls/a\rfloor\) or \(\lceil Ls/a\rceil\). Taking the complementary indicator gives the even-\(j\) S coding.

Thus every length-\(L\) block contains either \(\lfloor L\beta\rfloor\) or \(\lceil L\beta\rceil\) S symbols, and its weight sum is
\[
Wq-Ll_O,
\]
where \(q\) is its number of S symbols.

Set \(T=2W-3\).

**Extinction when \(W\beta\ge l_O\).** Let \(n\) be O. It dies by round \(T\) if
\[
B_{n-1}(T)\ge l_O.
\]
The preceding \(W-1\) particles, together with \(n\), contain at least \(l_O\) S symbols. Since \(n\) is O, the preceding \(W-1\) weights have sum at least
\[
Wl_O-(W-1)l_O=l_O.
\]

Unroll Lemma A through these \(W-1\) particles. If no upper truncation occurs, lower truncations only increase the result, proving the desired bound.

Otherwise, let the last upper truncation occur at particle \(n-1-h\), where \(0\le h\le W-2\). Its value is \(T-h\). If the remaining \(h\) particles contain \(q\) S symbols, balance applied after appending the O particle \(n\) gives
\[
q>(h+1)\beta-1.
\]
Hence
\[
Wq\ge(h+1)l_O-W+1,
\]
and therefore
\[
B_{n-1}(T)
 \ge T-h+Wq-hl_O
 \ge T-h+l_O-W+1
 \ge l_O.
\]
This proves lines 49–51. The boundary case \(W=2,T=1\) is valid.

Swapping O and S proves line 53: every S dies by round \(T\) when
\[
W\beta\le l_O+1.
\]

**Stabilization when \(W\beta<l_O\).** Define
\[
H_n=\max\left(0,\ \sum_{i=p}^{n}\delta_i:\ p\le n\right).
\]
Every length-\(W\) block has nonpositive sum. Removing initial blocks of length \(W\) cannot decrease an interval sum, so a positive maximum is attained on an interval of length at most \(W-1\). Moreover, balance gives, for every interval of length \(L\),
\[
Wq-Ll_O<W,
\]
so its integer weight sum is at most \(W-1\).

Removing the upper truncations from Lemma A gives the bound
\[
B_n(t)\le H_n.
\]
For \(t\ge T\), unroll the actual recurrence over an interval \([p,n]\) attaining \(H_n>0\). If no upper truncation occurs, the reverse inequality follows immediately.

If the last upper truncation occurs at \(j\in[p,n]\), put \(h=n-j\). Then
\[
B_n(t)\ge t-h+\sum_{j<i\le n}\delta_i.
\]
This is at least \(H_n\), because
\[
\sum_{p\le i\le j}\delta_i+h
 \le(W-1)+(W-2)=T\le t.
\]
The case \(H_n=0\) is immediate. Thus
\[
B_n(t)=H_n\qquad(t\ge T).
\]

It follows that all output signs from stream index \(T\) onward are O. An O particle encounters an opposite sign in round \(t\) only if \(t-1<T\), so its lifetime cannot decrease after round \(T\). This proves lines 55–57. The dual proves line 59.

**3. Surviving classes and full state stabilization — PROVED.**

The preceding arguments establish:

- If \(W\beta<l_O\), all S particles die by \(T\), and O lifetimes stop decreasing after \(T\).
- If \(l_O\le W\beta\le l_O+1\), both classes die by \(T\).
- If \(W\beta>l_O+1\), all O particles die by \(T\), and S lifetimes stop decreasing after \(T\).

The nonextinction argument in lines 61–62 is valid. In the first case, \(H_n\) is periodic in \(n\), with period \(N\). If every O died, then \(H_{n-1}\ge l_O\) at every O position. Its lower truncation would therefore have no effect. At S positions the upper truncation is eventually irrelevant because \(H_n\) is finite. Consequently,
\[
H_n-H_{n-1}=\delta_n
\]
everywhere. Summing around the orbit would give
\[
0=\sum_{n=1}^{N}\delta_n=N(W\beta-l_O)<0,
\]
a contradiction. The other surviving case follows by duality.

This uses local windows and periodicity, rather than the earlier identity comparing aggregate losses of the two classes.

Substitution gives exactly the surviving-class table:
\[
\begin{array}{c|c|c}
j&\mathrm S\text{ survives}&\mathrm O\text{ survives}\\ \hline
2i<k&(m+1)s<(m-i)a&(m+1)s>(m+1-i)a\\
2i+1&ms>(i+1)a&ms<ia\\
k&s>0&\text{never}.
\end{array}
\]
Equality at a boundary belongs to the extinction region.

For the additional S index, before saturation every surviving transition increases \(i+u\) by 1. Once \(i+u=m\), it remains \(m\). Initially,
\[
i=m+1-l_S,\qquad u=0,
\]
so saturation is reached by round \(l_S-1\), provided the particle survives that long. After its lifetime also stabilizes, its entire state is fixed.

Therefore:

- For even \(j<k\), \(W=m+1\), giving stabilization by \(2W-3=k-1\).
- For odd \(j\), \(W=m\), giving stabilization by \(2W-3=k-3\).
- For \(j=k\), every initial sign is S, no lifetime decreases, and S states saturate by \(m-1\le k-1\).
- For \(s=0\), the word is constant; the same elementary saturation argument applies.

This proves the state assertion of Theorem F.

The reference in line 13 needs correction: the published AMR-2026-035 puts the surviving-class table in **Theorem 1**. Its Theorem 3 concerns the explicit \(j=k\) family. Corollary G’s surviving-class decision agrees with the published table. Theorem F itself asserts period divisibility; this report does not strengthen that assertion to exact least-period equalities under its reduced threshold.

**4. The period and preperiod bounds — PROVED without the disagreement tables.**

Line 68 is a valid transfer from the existing particle argument. Here are explicit bounds verifying the smaller hypothesis.

Put \(T_0=k-1\), and let
\[
C=(T_0+2)(K+1)+(m+5)K+2.
\]
The hypothesis of Theorem F is precisely \(c>aC\).

Using the global bands from the published paper, Section 5, all changes in round \(t\) lie in
\[
J_t=
\left[
(t+1)c-aK,\,
(t+1)c+a\bigl(t(K+1)+(m+3)K+1\bigr)
\right].
\]
For \(t\le T_0+1\), their widths are at most \(aH\), where
\[
H=(T_0+1)(K+1)+(m+4)K+1.
\]
Since
\[
C-H=2K+2,
\]
successive bands have more than \(Ka\) places between them. The local transition lemmas therefore apply inductively through round \(T_0+1\).

After stabilization, surviving particles have fixed states and fixed local shifts: 1 for S, and \(k\) for O. Their subsequent bands translate by
\[
p_0=
\begin{cases}
c+a,&\mathrm S\text{ survives},\\
c+ka,&\mathrm O\text{ survives}.
\end{cases}
\]
Their spacing remains sufficient. The fixed-state identities and the signs between visits give the corresponding eventual period relation. If all particles die, every column eventually has constant type, giving the period \(Ka\).

For a conservative onset bound, take the right endpoint of \(J_{T_0+1}\):
\[
R=(T_0+2)c+
a\bigl((T_0+1)(K+1)+(m+3)K+1\bigr).
\]
The hypothesis implies that the second term is less than \(c\), so
\[
\ell\le R<(T_0+3)c=(k+2)c.
\]
The least eventual period consequently divides \(c+a\), \(c+ka\), or \(Ka\), according to the surviving class.

This argument uses the proven transition shapes and coarse support bounds. It uses neither the closed \(\lambda\) formulas nor the numerical round-0 contribution.

**5. What remains computational.**

Lines 15 and 92 correctly acknowledge the missing general proof of the closed disagreement-position formulas. Lines 75–77 give the proposed last-disagreement positions; line 80 computes the round-0 contribution numerically.

Their status is:

- **NUMERICAL:** the proposed \(\lambda\) formulas agree with local mex computation for \(m=2,\ldots,12\).
- **NUMERICAL:** the assembled preperiod formula agrees with direct computation in both stated ranges.
- **GAP if asserted universally:** these checks do not prove the closed tables for every \(m\), or supply a general proof of all contribution rules in Section 4.
- **PROVED independently:** Theorem F’s stabilization, divisibility, and preperiod bound remain valid without those tables.

Thus the computational material is correctly separated from Theorem F’s proof.

**6. Reproduced computations.**

I reran `stream.py`, `ell.py`, `bound.py`, and `lamcheck.py`, using the published paper’s programs for their imported dependencies. I also wrote separate checks from the sign process and the mex definition.

| Check | Range | Result |
|---|---|---|
| Lemma A, independent sign simulation | All 4,680 words of lengths 1–4 with either class and lifetime 0–3; through round 14 | No disagreement |
| Lemma A, independent random simulation | 4,000 words, seed 2, lengths 5–14, lifetimes 0–8; through round 40 | No disagreement |
| Negative control deleting \(+1\) | The same 8,680 words | 7,620 words fail |
| Surviving class, last lifetime change, and last state change | Even \(k=4,\ldots,20\); \(a\le23\) for \(k\le12\), \(a\le13\) thereafter; all \(j,s\) | 18,972 classes; no disagreement |
| Closed \(\lambda\) tables versus independent local mex | \(m=2,\ldots,12\), every nonzero state and both signs | 858 state/sign pairs; both relevant comparisons pass |
| Preperiod formula versus independent direct mex | \((k,a_{\max})=(4,7),(6,6),(8,5),(10,4),(12,3)\), all residues | 610 cases; no disagreement |
| Formula and theorem bound near the threshold | \((4,9),(6,6),(8,4),(10,2)\); \(Ka\) consecutive values starting at \(\lfloor aC\rfloor+1\) | 495 cases; no disagreement or bound violation |

The reproduced surviving-class counts are
\[
\mathrm S:9{,}250,\qquad
\mathrm O:6{,}203,\qquad
\text{extinction}:3{,}519.
\]

The replay of `bound.py` reproduced the maxima \(k-1\) for even \(j\) and \(k-3\) for odd \(j\), for even \(k=4,\ldots,16\) over its stated ranges. The independent 18,972-class check also attained these maxima for every even \(k=4,\ldots,20\). Attainment is a **numerical observation over these ranges**.

The original preperiod negative control also reproduced: reducing every applicable \(\lambda\) by 1 fails in **344 of 391** selected cases. The stronger observational bound in line 89 had no violation in the 495-case replay; no general proof is claimed.

The independent direct mex runs generated **3,830,793 letters** for the 610 cases and **2,878,636 letters** for the 495 cases. Each case retained at least \(c\) consecutive period equalities beyond heap \(c\), allowing continuation by induction through the mex recurrence. These checks therefore certify eventual periodicity for the individual tested cases.

Using the candidate period \(p_0\) also gives the least preperiod: if a tail is \(p_0\)-periodic and its least eventual period is \(p\mid p_0\), shifting sufficiently far by multiples of \(p_0\) shows that the \(p\)-periodicity starts at the same tail boundary.

The independent programs and logs are retained in the designated working folder: `check_independent.py`, `check_lambda.py`, `direct_check.cpp`, `prepare_cases.py`, `replay.py`, and their result files. No answer file was written manually.

The sandbox rejected `nice`’s priority adjustment; the launched commands automatically continued at ordinary priority. No workaround or priority-adjustment retry was used. No external literature search was performed for this review, and no novelty claim is made.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note in Japanese (`NOTE6.md`, not included), written before the text of [AMR-2026-041](../papers/subtraction-games-a-ka-c-preperiod/paper.md); its line numbers refer to that note. Lemma A is Lemma 4 of the paper, and Theorem F is the part of Theorem 2 on the bounds. The paper gives hand proofs for the general formulas that the report lists as a gap (Lemmas 5 and 6); they were reviewed in ANS-524. The wrong reference is not in the paper. The programs written for the review are not included. The report above is unchanged. SHA-256 of the original report: `0c8fc75fe1667621bbb9159e762634a07a3f5e113fe2e441545ae5dfe4ccb52f`.
