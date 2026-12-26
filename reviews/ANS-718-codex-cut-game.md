# ANS-718: Review of CUT games with \(1\in C\), \(2\notin C\)

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a working note (`NOTE.md`), from which [AMR-2026-087](../papers/cut-games-middle-odd-cut/paper.md) was written; the note is not included. The line numbers refer to the note, except where the report names another file, and `SHA256SUMS` refers to the folder of the note. The file `out/all.jsonl` is `certificates/all.jsonl` of the paper, byte by byte. The required edits were made; Section 8 of the paper lists the changes after the review, which were not reviewed. The programs and logs of the reviewer are not included. In this copy the request number in the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `37ce93f07c89a8c149a254673863eb9634c66a5e77576e62f01f4e7654a03ead`.

**Overall verdict: ADEQUATE, with minor textual corrections and a literature-access limitation.**

Theorems 1 and 3 are **PROVED**. The certificate argument (T1)–(T5) is sound, and Theorem 2 is **PROVED with exact computer assistance**: my independently written checker accepted **all 132 records**, comprising **28,499 windows**. I also independently verified the infinite parameter covering and the four displayed period–saltus formulas. No counterexample to a theorem was found.

References below are to line numbers in the frozen `NOTE.md`, unless another file is named.

**1. Independent counterexample search — NUMERICAL**

Before inspecting the supplied programs, I wrote `independent_game.cpp` from the legal-move definition. It computes reachable XOR values for positive compositions and then takes their mex. Positive compositions and unordered partitions produce the same set of option values. As a second implementation check, I compared this recurrence with direct enumeration of nondecreasing positive partitions through heap size \(18\).

The first search covered:

- Every even \(x\) with \(4\le x\le20\).
- Every odd \(y\) with \(3\le y\le3x+3\).
- Every heap size \(1\le n\le4x+24\).
- Both \(C=\{1,x,y\}\) and the maximal allowed set, containing \(1\), every even cut at least \(x\), and every odd cut at least \(y\), truncated only where cuts are illegal for the tested heap sizes.

Results:

| Check | Scope | Result |
|---|---:|---|
| Minimal versus maximal cut sets | 171 parameter pairs; 13,752 positions per choice of cut set | No mismatch |
| Theorem 1 formula | 8,088 positions with \(y\le2x-1\) | No mismatch |
| Theorem 1 sharpness | 72 parameter pairs with \(y\ge2x+1\) | Formula failed by \(n=2x+1\) |
| Direct partition enumeration versus composition recurrence | All 342 tested sequences through \(n=18\) | No mismatch |

After the certificate audit, I compared certificate predictions with the same definition-based program for all **54** pairs
\[
4\le x\le20,\qquad x\text{ even},\qquad 2x+1\le y\le3x-1,\qquad y\text{ odd}.
\]
The range was \(1\le n\le\min(2p+30,200)\). Both minimal and maximal cut sets agreed with the predictions at **10,268 positions each**.

These are finite computations, separate from the universal proofs below.

**2. Theorem 1 — PROVED; two notation corrections needed**

The statement at lines 28–29 is correct.

Write
\[
e=n-1,\qquad e=qx+r,\quad 0\le r<x,\qquad
h(e)=2q+(e\bmod2).
\]
Induct on \(e\).

To exclude \(h(e)\) from the option values, observe that
\[
h(a)\equiv a\pmod2.
\]
An odd cut \(c\) gives an option whose low bit is \(e-c\bmod2\), different from that of \(h(e)\).

For an even cut, \(c\ge x\). If its parts are \(e_i=q_ix+r_i\) and their XOR equals \(h(e)\), projection above the low bit gives
\[
\bigoplus_iq_i=q.
\]
Consequently \(\sum_iq_i\ge q\), and
\[
\sum_ir_i=e-c-x\sum_iq_i\le r-c<0,
\]
a contradiction.

For reachability, let \(v=2a+b<h(e)\), with \(b\in\{0,1\}\).

- If \(b=e\bmod2\), then \(a<q\). Use the \(x\)-cut with one part \(ax+r\) and \(x\) equal parts \(q-a-1\). Its excess sum is \(e-x\), and the equal parts cancel because \(x\) is even.
- If \(b\ne e\bmod2\), \(a=q\) is possible only when \(e\) is odd and \(b=0\). The \(1\)-cut \((e-1,0)\) reaches \(v\).
- If \(b\ne e\bmod2\) and \(a=q-1\), the \(1\)-cut
  \[
  (qx-1,r)
  \]
  has value \(2(q-1)+b\).
- If \(a\le q-2\), use a \(y\)-cut containing \(ax+b\), an equal pair \((t,t)\), and zeros, where
  \[
  2t=e-y-ax-b.
  \]
  This is even. If \(b=1\), it is at least \(2x-1-y\ge0\). If \(b=0\), then \(r\ge1\), so it is at least \(2x+1-y>0\). There are enough slots because \(y\ge3\).

Every constructed part is a legal nonnegative excess smaller than \(e\). Thus the induction proves \(g=h\).

The sharpness argument at lines 68–71 is also correct. In fact it can be strengthened:

\[
\boxed{\,y\ge2x+1\implies
G(n)=h(n-1)\text{ for }n\le2x,\quad G(2x+1)=1.\,}
\]

Below excess \(2x\), the reachability cases requiring a \(y\)-cut never arise. At excess \(2x\), the supplied argument excludes option value \(1\). Option value \(0\) is attained by an \(x\)-cut containing two parts of excess \(x/2\) and zeros. Hence the mex is exactly \(1\), whereas \(h(2x)=4\).

**NEEDS FIX — line 58.** The expression

> “\(h(e)=e\) mod \(2\)”

should be written
\[
h(e)\equiv e\pmod2.
\]
It is not an equality with the remainder: for example, \(x=4,e=4\) gives \(h(e)=2\), while \(e\bmod2=0\).

**NEEDS FIX — line 65.** Replace

> “\(x-1+r=e-1=b\) mod \(2\)”

by
\[
x-1+r\equiv e-1\equiv b\pmod2.
\]

Both corrections are local notation repairs; neither changes the proof.

**3. Theorem 3, the periodicity criterion — PROVED**

The statement and induction at lines 73–82 are valid.

For precision, hypothesis (ii) means that the option is
\[
M\quad\text{or}\quad M\uplus\{a,a\},
\]
where \(M\) is a **nonempty** multiset of excesses below \(p\). Every part outside the designated equal pair must be below \(p\). This is the natural reading of the existing wording; spelling it out would improve the statement.

Here is the complete induction, including the potential circularity issue.

Assume
\[
g(z)=s\lfloor z/p\rfloor+g(z\bmod p)
\]
for all \(z<e=qp+r\), where \(q\ge1\).

Take \(v=us+w<qs+g(r)\), \(0\le w<s\).

If \(u<q\), put \(e'=e-up\ge p\). Hypothesis (ii) supplies an option of \(e'\) of value \(w\). Choose a part \(m<p\) outside its equal pair and increase it by \(up\). This preserves the cut size and produces an option of \(e\). Moreover,
\[
m+up\le e-c<e,
\]
so induction applies, giving
\[
g(m+up)=us+g(m).
\]
Since \(s\) is a power of two and \(g(m)<s\), changing this part changes the option XOR from \(w\) to \(us+w\).

The optional equal pair cancels **using its actual Grundy values**. Its members need not lie below \(p\), and their values need not already have an arithmetic-periodic description. Thus this step is not circular.

If \(u=q\), then \(w<g(r)\). An option of \(r\) reaches \(w\); increasing one of its parts by \(qp\) gives an option of \(e\) reaching \(qs+w\). All modified parts remain below \(e\).

Conversely, suppose a \(c\)-cut of \(e\), with parts \(e_i=q_ip+r_i\), has value \(qs+g(r)\). Induction and \(g(r_i)<s\) imply
\[
\bigoplus_iq_i=q,\qquad \bigoplus_ig(r_i)=g(r).
\]
But
\[
p\sum_iq_i\le e-c<(q+1)p,
\]
so \(\sum_iq_i\le q\). Since XOR is at most ordinary sum, equality follows:
\[
\sum_iq_i=q,\qquad \sum_ir_i=r-c.
\]
Therefore the \(r_i\) form a legal \(c\)-cut of \(r\) with value \(g(r)\), contradicting the mex definition.

This proves the theorem. The restrictions involving \(x,y,1,2\) are stronger than necessary for this abstract criterion, but harmless.

**4. Certificate conditions (T1)–(T5) — PROVED**

The argument at lines 85–101 is sound.

**(T1) and (T2), lines 88–90 — PROVED.** The parity windows partition the base interval. The sum of two step-two integer intervals is exactly the corresponding step-two interval between their endpoint sums. Shifting by \(1\) therefore gives precisely the excesses admitting that \(1\)-cut construction. The separation inequalities exclude the proposed value.

**(T3), lines 91–95 — PROVED.** The lower-bound invariant follows by induction on multiset size. Start from \(0\in S(0,0)\). For a new element in a window with minimum \(l\), replace that element by \(l\), add \(l\) to the previous lower-bound label, and use closure to obtain a label in the new XOR/parity state.

Thus every relevant multiset sum is bounded below by a label in the required state. For an even cut, its sum is at most \(h-x\); for an odd cut other than \(1\), its sum is at most \(h-y\). The strict inequalities in (T3) exclude both possibilities.

There is no need to track multiset cardinality for this exclusion: allowing all cardinalities gives a stronger sufficient condition. This also explains why **all additional elements of \(C\)**, including infinitely many of them, are covered.

**(T4), lines 96–98 — PROVED.** Attainability must be kept separate from the lower-bound invariant. Given an attained label \(f\), with witness \(M\) of size \(m\le x-1\), set
\[
t=(e-x-f)/2.
\]
The threshold and parity conditions make \(t\) a nonnegative integer. The multiset
\[
M\uplus\{t,t\}\uplus\{\text{zeros}\}
\]
can be padded to exactly \(x+1\) parts and has the desired value. The \(y\)-cut version is identical with the opposite parity condition.

During base-interval induction, each part is automatically smaller than \(e\), because the total excess is \(e-c<e\).

**(T5), lines 99–101 — PROVED.** A \(1\)-cut constructed from windows has both parts below \(p\). In a padded \(x\)- or \(y\)-cut, every part outside the equal pair is a window minimum or zero. There are respectively \(x-1\) or \(y-1\) such parts, so this multiset is nonempty. Hence the constructions satisfy precisely Theorem 3(ii).

The infinite tail is covered by attained-label thresholds, not by extrapolating a finite numerical check.

**5. Theorem 2 and its certificates — PROVED with exact computer assistance**

I wrote `independent_certificates.py`, which imports **none** of the supplied programs. It recomputes lower-bound labels while retaining explicit witnesses as lists of window indices, then separately verifies closure against **every window**, including windows omitted during search pruning.

For every record, it checks:

- Parameter-domain and parity conditions.
- The window partition and value bounds.
- Every \(1\)-cut exclusion.
- Witness validity and the complete (T3) closure condition.
- Both longer-cut exclusions.
- Coverage of every smaller base value.
- Coverage of every value below the saltus throughout both parity tails.

**Result: all 132 records passed.** The records contain **28,499 windows**. Every retained witness in this independent construction used at most **two** window minima, so the cardinality restrictions in (T4)–(T5) also passed.

I inspected the supplied implementations as well. In `prove.py`, lines 84–88 explicitly verify closure after the label search; lines 89–120 perform exclusion and reachability checks. In `check2.py`, lines 28–41 construct the alternative closure, and lines 45–70 check exclusion and coverage. I found no unsound acceptance step affecting these frozen records.

The checker is part of the computer-assisted proof’s trusted implementation. This review does **not** claim Lean verification.

**Parameter covering, lines 103–108 — PROVED.** My separate `independent_geometry.py` verified the covering without importing the supplied geometry code.

The vectors
\[
u_k=(2k+2,2k),\qquad u_{k+1}=(2k+4,2k+2)
\]
have determinant \(4\) and generate \((2\mathbb Z)^2\). Reducing a point in the even/odd coset to the half-open fundamental parallelogram gives the stated semigroup representation for sector points. Some boundary representations also cover neighboring-sector points; this harmless overlap does not invalidate coverage.

For each of \(k=0,\ldots,7\), I verified positive recession directions, membership of the cone-tail starting point, all remaining line tails, and coverage of every finite leftover point. The independently recovered values of \(J\) were
\[
2,3,3,4,4,5,5,6.
\]
The 72 sector records consist of exactly 8 cones, 32 lines, and 32 points.

I also verified that the remaining 60 point records are exactly the admissible points
\[
4\le x\le60,\qquad x\text{ even},\qquad
1\le d<x,\qquad d\text{ odd},\qquad d/x\ge7/8.
\]
Together these establish the parameter range claimed in Theorem 2.

**Displayed formulas, lines 34–42 — PROVED.** Every record lies entirely in one displayed range or the remainder. The record counts are:

| Range | Records |
|---|---:|
| \(d=1\) | 1 |
| \(3\le d\le(x+2)/2\) | 7 |
| \((x+2)/2<d\le(2x+1)/3\) | 4 |
| \((2x+1)/3<d\le(3x+4)/4\) | 15 |
| Remainder | 105 |

In each displayed range, period and saltus agree identically on all generators. In particular,
\[
24x+4y+6=36x-4d+6.
\]
The disclaimer that these periods need not be minimal is appropriate.

**Corollary, lines 44–46 — ADEQUATE.** Combining the proved ranges with the cited literature leaves only the stated possible exception
\[
x\ge62,\qquad 2x+1\le y\le19x/9.
\]
This is an upper bound on the unresolved parameter set; it need not assert that every point in that strip remains unresolved.

**6. Proof status versus numerical evidence — ADEQUATE, with one reproducibility improvement**

The labels at lines 3–4 correctly distinguish hand proofs, exact certificates, numerical observations, and literature.

Theorem 2 is stronger than a finite numerical observation: exact inequalities establish whole parameter families, and Theorem 3 establishes every heap size. Conversely, the observations at lines 49–50 do not prove a formula for all sectors \(k=2^j-2\).

**NEEDS FIX — lines 49–50.** Supply the actual sampled \((x,d)\), search ranges, and method used to identify the reported periods. The present wording labels the claim numerical, correctly, but does not make that observation independently reproducible.

The frozen logs support the reported historical counts at lines 112–117, including 148 sequence comparisons and 427 rejected damaged inputs. I **did not rerun those exact historical experiments**. My independent counts and ranges are the ones reported above.

All **25 entries** in `SHA256SUMS` matched. For identification, the reviewed `out/all.jsonl` has SHA-256
`70e28381c03f21db62895f599405355204c5d7eca0bb6305a4f17bba9bba20dc`.

**7. Prior work — ADEQUATE as a bounded search; one reference unverified**

Literature-search audit timestamp: **2026-12-26 09:47:06 JST**.

I read the relevant parts of both cited arXiv papers. Dailly–Duchêne–Larsson–Paris state the quoted Conjecture 1, give the elementary solved families, and prove their finite-ruleset AP-test. Their Table 1 also includes finite families of small cut sets, rather than only isolated rulesets. Accordingly, lines 23–24 would be more precise if they said “fixed small parameter cases, sometimes with finitely many allowable additions.” [*Partition games*, especially §3 and §5](https://arxiv.org/pdf/1803.02621).

Ellis–Thanatipanonda prove the \(\{1,x\}\) sequence and preservation under extra even cuts. Their §7 states Family A Conjecture 1 and the \(y>3x\) Family B Conjecture 2; it does not state the intermediate-range formulas of this note. [*The Arithmetic-Periodicity of cut for \(C=\{1,2c\}\)*](https://arxiv.org/pdf/2203.02457).

I opened trureturing issue 19829. It contains the earlier public Family B proof and a sharpness example, so that priority attribution is supported. I also inspected the current Family A source dossier, which records the quantified formula and its formal theorem; I did not rebuild it. [Issue 19829](https://github.com/the-omega-institute/trureturing/issues/19829), [Family A dossier](https://github.com/the-omega-institute/trureturing/blob/dev/Problems/ellis-thanatipanonda-2022-cut-family-a-conjecture-1.md).

Davis’s repository explicitly acknowledges the earlier issue and states the converse for every \(y<3x\). This supports the note’s distinction between agreement above the threshold and discrepancy below it. Discrepancy alone does not determine the intermediate sequences. [Family B proof and priority correction](https://github.com/1337isnot1337/solved-conjectures/blob/main/results/cut-family-b/PROOF.md).

The additional bounded search included:

- Web searches using both arXiv identifiers, the author names, intermediate-threshold expressions, and the cited Zenodo DOI.
- OEIS-domain searches for Dailly/partition games and Ellis–Thanatipanonda/CUT.
- GitHub code and issue searches in trureturing and `solved-conjectures`.
- Left to Solve pull-request searches for the author names and both arXiv identifiers, plus a matching-filename screen of the local upstream statement/problem tree.

These searches did not identify an additional general intermediate-range theorem. This is **not** an exhaustive novelty determination; retaining “No claim of novelty” at line 123 is appropriate.

**GAP in reference verification — line 21.** I could not retrieve the cited Zenodo record, DOI landing page, or DataCite metadata. I therefore did not independently verify its contents or date. This access limitation does not affect the mathematical verdict, since the relevant large-\(y\) result is supported by the other accessible sources.

**8. Review artifacts and limitations**

The supplied working directory contains:

- `independent_game.cpp`, `independent_sequences.csv`, and `certificate_predictions.txt`.
- `independent_certificates.py`, its full log, and per-record JSON results.
- `independent_geometry.py` and its JSON results.

No frozen source was modified, no Lean process was run, and no outward write was made.

The initial excerpt of `NOTE.md` exposed the author’s proof text before my rederivation. Therefore I do **not** claim a blind hand-proof review. The definition-based game program was written before inspecting the supplied implementations, and the independent certificate and geometry checkers import no author code.

**Required edits:** repair the congruence notation at lines 58 and 65; document the numerical samples at lines 49–50; and verify or qualify the inaccessible Zenodo citation. No substantive repair to Theorems 1–3 or the certificate argument is required.
