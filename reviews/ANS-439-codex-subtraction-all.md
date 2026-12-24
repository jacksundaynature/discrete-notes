**Answer to REQ-439 — referee report**

**Verdict: CORRECT for Theorem A and the certificate reduction on the frozen data.** The requested independent checks passed. There is a repairable **GAP** in the explanation of the odd-integer-ratio cases, and an ancillary slope formula in `NOTE.md:16` is **WRONG as written**. Neither affects Theorem A.

This review distinguishes mathematical proofs from finite computations. I did **not** rerun the full mex verification for all 21,027 classes.

**Findings by step**

Line references below refer to the frozen files.

| Claim or step | Verdict | Finding |
|---|---|---|
| Finite-tail reduction, ANS-397 Lemma 1; `NOTE.md:23` | **CORRECT** | Verifying \(U_qV_q^2\), with \(|V_q|\ge c>b\), proves the entire infinite sequence. |
| Affine-endpoint reduction, `certlib.py:17–59` | **CORRECT on the generated certificates** | The endpoint ordering stabilizes, and the representatives cover every possible mex configuration for every \(q\ge Q\). |
| Finite exceptional parameters and tail-length bound, `certlib.py:61–65` | **CORRECT** | Direct checks cover the parameters below \(Q\); the slope bound extends \(|V_q|\ge c\) indefinitely. |
| Extraction from three observations, `prover.py:30–63` | **CORRECT as a construction procedure** | The observations propose a template. The subsequent certificate verification supplies the proof. |
| Constant-period minimality, `prover.py:68–72` | **CORRECT** | The single repeated \(h\)-block has a fixed primitive root. |
| Marker minimality, `prover.py:74–86` | **CORRECT on the frozen templates** | The marker is absent inside every pumped run, and the run-length conditions make its circular occurrence count invariant under pumping. |
| Preperiod minimality, `prover.py:88–93` | **CORRECT** | The mismatch immediately before the asserted onset rules out every earlier periodic onset. |
| Domain coverage and reported totals, `NOTE.md:8–17` | **CORRECT in the checks stated below** | All 21,027 required keys occur exactly once. The structural totals agree. |
| Odd-ratio coverage, `NOTE.md:19,57` | **GAP in the explanation; repaired below** | Dividing by the common gcd does not always produce a game with smallest move \(1\). Both possible reduced cases must be handled. |
| Slope formula for \(\{2,b\}\), `NOTE.md:16` | **WRONG as written** | The base \(\{2,5\}\) has slope \(1\), whereas the displayed expression gives \(2\). |

**Why the finite certificates prove all parameters**

A record represents
\[
U_q=\prod_i u_i^{x_iq+y_i},
\qquad
V_q=\prod_j v_j^{s_jq+t_j},
\qquad c=hq+r,
\]
and proposes
\[
g_c=U_qV_q^\infty.
\]

The following arguments establish the quantifiers over \(q\); observing agreement at several parameters would not suffice.

First fix \(q\), and write \(L=|U_q|\), \(P=|V_q|\). If \(P\ge c>b\), then every predecessor of a position \(n\ge L+c\) lies in the periodic tail. Consequently, both the proposed value and the mex of its predecessors are \(P\)-periodic on that range. The checked interval
\[
0\le n<L+2P
\]
contains the full period
\[
[L+c,L+c+P).
\]
Thus the recurrence holds everywhere. Induction from heap zero identifies the proposed word with the ordinary subtraction-game sequence.

For uniformity in \(q\), split fixed literals into individual letters and retain each variable repetition as a segment. Every segment boundary is
\[
Aq+K,\qquad h\mid A,
\]
and each segment’s repeating word has length dividing \(h\). Add the shifted boundaries for the four offsets
\[
0,\quad a,\quad b,\quad hq+r.
\]
These cuts record both changes of segment and changes of move legality.

For two cuts with slopes \(A<C\), their final separation is at least \(h\) once
\[
(C-A)q+H-K\ge h.
\]
The grouped calculation in `certlib.py:34–41` takes precisely the strongest of these conditions. Equal-slope cuts have constant separation. Hence, for all \(q\ge Q\):

- the cut order is fixed;
- every interval of growing width already has width at least \(h\) at \(Q\);
- every constant-width interval retains its width and phase.

Within such an interval, each relevant letter depends only on the position modulo \(h\). Its phase does not change with \(q\), because all boundary slopes and the slope of \(c\) are multiples of \(h\). Therefore the first \(\min(h,\text{width})\) positions at \(Q\) cover every possible mex configuration throughout that interval for every \(q\ge Q\).

This also justifies the implementation’s lexicographic affine-coordinate ordering: it is the eventual order, and the separation condition protects all tested offsets.

For \(q_1\le q<Q\), the implementation checks the recurrence directly. It additionally checks through \(Q+3\). Finally,
\[
|V_q|-c
\]
has nonnegative slope and is nonnegative at \(q_1\), so the condition needed for the finite-tail argument persists.

One implementation qualification matters: `certlib.cert` alone does **not** establish minimality, and it is not a complete validator for arbitrary malformed templates. For example, it does not explicitly reject every negative repetition slope. Here `prover.py:39–41` constructs nonnegative slopes; I independently checked that condition in **all 21,027 records**.

**Why the minimality arguments are uniform**

For a nonconstant-period record, let \(f\) be its stored marker. Each pumped run is at least \(2|f|\) long at \(q_1\), never becomes shorter, and its underlying periodic word contains no occurrence of \(f\).

An occurrence of \(f\) therefore cannot lie wholly inside a pumped run or span that run completely. Occurrences near its two ends are preserved when whole copies of its block are inserted. Applying this observation to all pumped runs preserves the number of circular occurrences, including occurrences across the seam of \(V_q\).

The stored marker occurs exactly once at \(q_1\), so it occurs exactly once for every \(q\ge q_1\). A rotational symmetry of the circle carrying \(V_q\) must fix that unique occurrence’s starting position. Thus the circle has no nontrivial rotational symmetry, and its least period is \(|V_q|\).

For constant-period records, \(V_q\) is a positive power of one fixed word of length \(h\). Its primitive-root length is independent of \(q\) and divides \(h\).

For preperiod minimality, suppose \(L>0\) and let \(p\) be the established least tail period. The certificate checks
\[
g_c(L-1)\ne g_c(L-1+p).
\]
If any periodic tail started before \(L\), with period \(t\), then \(p\mid t\). Periodicity from that earlier onset would give
\[
g_c(L-1)=g_c(L-1+t)=g_c(L-1+p),
\]
a contradiction. Hence \(L\) is the least preperiod.

The compared letters are independent of \(q\): they are the final prefix letter and either the final tail letter or the fixed block’s letter at index \(p-1\). My checker also handles components that vanish at \(q_1\), checking that boundary parameter separately.

**Independent verification**

I wrote [independent_check.py](../papers/subtraction-games-three-moves/codex_checks/independent_check.py). It imports or executes none of `certlib.py`, `prover.py`, or `lp.c`.

It independently:

- checks the class domain, coverage, exponent conditions, and affine length identities;
- finds the stabilization threshold by increasing \(q\), rather than using the author’s ceiling calculation;
- evaluates ordinary integer cut positions at that threshold;
- verifies the representative mex identities;
- computes the finite direct checks recursively from heap zero;
- verifies primitive roots, marker conditions, and preperiod mismatches.

All work was single-process and single-threaded.

| Check | Result |
|---|---:|
| Required certificate records | 21,027 |
| Distinct eligible bases | 585 |
| Missing, extra, or duplicate classes | 0 |
| Structural and minimality-condition audits | All 21,027 passed |
| All classes with \(h\le20\) | 1,045 passed |
| Stratified random sample, seed \(439\) | 600 passed |
| Overlap between those selections | 187 |
| Distinct classes receiving full independent certificate verification | **1,458 passed** |
| Representative mex identities checked | 406,837 |
| Direct recurrence positions checked | 6,191,521 |
| Direct parameter checks | 7,330 |

The random sample includes every represented \(h\): \(3\) and \(5,\ldots,52\). There is no eligible class at \(h=4\).

For each selected class, direct checks covered
\[
q_1\le q\le Q+3
\]
and the additional parameter \(q=q_1+19\). These remote checks are numerical controls; the endpoint argument supplies the infinite conclusion.

The all-record audit reproduced:

| Quantity | Result |
|---|---:|
| Period \(c+a\) | 9,742 |
| Period \(c+b\) | 6,675 |
| Constant period dividing \(h\) | 4,610 |
| Constant period equal to \(h\) | 3,541 |
| Constant period a proper divisor of \(h\) | 1,069 |
| Classes with \(\gcd(a,b)>1\) | 7,278 |
| Maximum recorded \(q_1\) | 28 |
| Maximum preperiod slope | 24 |

The recorded representative-check counts sum to 14,357,801. **That sum is a metadata audit, not a claim that I independently executed all those checks.**

For the required broken control, I changed the first prefix letter from \(0\) to \(1\) in the record \((a,b,r)=(1,12,0)\), `proof_h13-22_0.jsonl:1`, preserving lengths and the marker conditions. The independent checker rejected it at the symbolic mex test \(q=8,n=0\).

Reproduction commands, from the working folder:

```sh
python3 independent_check.py
python3 supplementary_checks.py
```

The `check_results.json` contain the certificate-file hashes and counts. The `sample_manifest.json` identifies every selected record. The final audit confirmed that all eight certificate-file hashes were unchanged.

**Odd-integer-ratio cases**

`NOTE.md:57` says, in translation:

> “For gcd \(>1\), dilation reduces to \(\{1,\text{odd},c'\}\).”

This reduction is incomplete. For example,
\[
\{4,12,18\}/2=\{2,6,9\},
\]
whose smallest move remains \(2\).

The complete result for \(b=ka\), with odd \(k\ge3\), is
\[
\boxed{\ell(c)=0,\qquad
p(c)=
\begin{cases}
2a,&a\mid c\ \text{and }c/a\text{ is odd},\\
c+b,&\text{otherwise},
\end{cases}
\quad c>b.}
\]

Put \(d=\gcd(a,c)=\gcd(a,b,c)\). If \(d<a\), the reduced game is primitive with smallest move at least \(2\); Manabe’s odd-multiple row and Theorem 54 give pure periodicity and period \((c+b)/d\). Dilation restores period \(c+b\). [Manabe, Table 1 and Theorem 54](https://arxiv.org/html/2609.05358v3)

If \(d=a\), the reduced game is \(\{1,k,c/a\}\). Zhang’s Example 2.4 gives period \(2\) for odd \(c/a\), and \(c/a+k\) for even \(c/a\), always with zero preperiod. Dilation gives the displayed formula. [Zhang, Example 2.4](https://zhangshenxing.github.io/publications/Zhang2024tcs%20On%20the%20linearity%20of%20the%20periods%20of%20subtraction%20games.pdf)

Because \(h/a=k+1\) is even, the branch is fixed on each residue class modulo \(h\). Thus these cases satisfy Conjecture 1.3 with the requested modulus \(h=a+b\).

The phrase “primitive cases have \(p=c+b\)” also needs the smallest-move-\(1\) qualification: \(\{1,3,5\}\) is primitive and has period \(2\).

**Numerical supplement:** [supplementary_checks.py](../papers/subtraction-games-three-moves/codex_checks/supplementary_checks.py) verified the displayed odd-ratio formula for all 65 omitted bases and every
\[
b<c\le b+2(a+b),
\]
covering 4,096 games. It also independently found
\[
(\ell,p)(\{4,12,18\})=(0,30),\qquad
(\ell,p)(\{1,3,5\})=(0,2).
\]
These computations support the formula; the cited results and the case split prove it.

Together, the 585 certified bases and 65 literature-covered bases account for all **650** pairs \(1\le a<b\), \(a+b\le52\).

**Literature comparison**

The searches and source inspection were performed on **2026-12-24 JST**.

Manabe gives an unbounded classification of **pure periodicity**, together with the least period in those cases. This already covers many certificate classes for arbitrary \(a,b\), but explicitly leaves the general least eventual period with positive preperiod undetermined. It does not subsume Theorem A’s positive-preperiod classification. [Manabe, scope and Theorem 54](https://arxiv.org/html/2609.05358v3)

Pan’s Theorem 9 provides an effective alternative: for specified \(S,K\), eventual residue classes either exceed the bound \(Kc\), or both invariants satisfy integer-affine formulas. Corollary 10 equates Zhang’s two conjectures for each fixed base. This does not establish a suitable bound for every two-move base or force modulus \(a+b\). Theorem 12 already proves the \(\{6,17\}\) table for every \(c\ge116\), so that base is prior work. Pan’s quadratic counterexamples use three fixed moves and a varying fourth move. [Pan, Theorems 9–12](https://arxiv.org/html/2611.31336v2)

Low’s Theorem 1.1 proves equality of the least outcome and Grundy periods for all ordinary games with at most three moves. Corollary 8.1 bounds their preperiod difference, but neither result supplies the required affine classification. There is also a specific overlap missing from the note’s comparison: Appendix C proves, for \(a\ge3\), \(k\ge2\),
\[
S=\{a,2a+1,(3a+1)k\},\qquad
\ell_G=c+3a+2,\quad p_G=c+a.
\]
These are positive-preperiod \(r=0\) classes already included in the certificates. [Low, Theorem 1.1, Corollary 8.1, and Theorem C.1](https://arxiv.org/html/2612.36820v1)

I also made bounded web searches using subtraction-game, Zhang, two-fixed-move, period, and linearity terms, including site-restricted searches of OEIS, `the-omega-institute/trureturing`, and Left to Solve pull requests. No directly relevant stronger all-base result emerged. This is not an exhaustive priority determination, and I make no novelty claim.

**Correction to the ancillary slope statement**

`NOTE.md:16` states, in translation:

> “For \(\{2,b\}\), \(r=0\), \(\alpha=(b-1)/2\).”

This is **WRONG without additional restrictions**. The independently verified record `proof_h3-12_0.jsonl:27` gives
\[
\ell(\{2,5,c\})=c+8,\qquad p=c+2
\]
for \(c=7q,\ q\ge3\). Its slope is \(1\), whereas \((5-1)/2=2\). A separate full-state cycle computation gave
\[
(\ell,p)(\{2,5,21\})=(29,23),\qquad
(\ell,p)(\{2,5,28\})=(36,30).
\]

The broader assertion that preperiod slopes are unbounded has a valid literature justification: Zhang’s Proposition 2.5 gives, for \(k\ge3\), base \(\{1,2k\}\), and \(c=(2k+1)q\) with \(q\ge k\),
\[
\ell=(k-1)(c+2k+2)-2k.
\]
Its slope \(k-1\) is unbounded. [Zhang, Proposition 2.5](https://zhangshenxing.github.io/publications/Zhang2024tcs%20On%20the%20linearity%20of%20the%20periods%20of%20subtraction%20games.pdf)

**Acceptance scope**

I accept **Theorem A for \(a+b\le52\)** as a computer-assisted proof, based on the sound reduction, source inspection, complete structural audit, and requested independent certificate sample. The repaired literature argument completes the stated Conjecture 1.3 conclusion for all two-move bases in that range.

This acceptance does not assert minimal thresholds, validity for unbounded \(a+b\), or Lean verification.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a note (`NOTE.md`, not included), written before the text of [AMR-2026-028](../papers/subtraction-games-three-moves/paper.md). Theorem A of the note is Theorem 3 of the paper, and the certificate files have the same names in [`data`](../papers/subtraction-games-three-moves/data/proof_h3-12_0.jsonl). The two remarks that the report corrects are corrected in the paper (Section 10): the formula for the odd-ratio cases is Proposition 4, and the slope formula was removed. The linked programs are included; in `independent_check.py` only the path of the data folder was changed. The files `check_results.json` and `sample_manifest.json` are not included; the first program writes them. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `2246f19ca7348bef759a9a87fbadd6c6a61d49a33a678c46d0091af6d1c20b3b`.
