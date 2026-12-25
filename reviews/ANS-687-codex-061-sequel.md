# ANS-687 — Review of AMR-2026-076

**Theorems 1–3, Proposition 4, the conditional Theorem 5, and Theorem 6 are PROVED.** I found no mathematical counterexample. The new bound \(2hw+a\), the corrected interval decomposition, and the proof allowing several target orbits are valid.

The main correction concerns computational certification: `types.c` does not calculate every least period it claims to calculate. Its positive certificates are valid, but its unsuccessful searches are inconclusive. Independent computations confirm the reported numerical conclusions, including the 489 exceptional additive games.

All paper line references below refer to the submitted `paper.md`. I verified all **19 entries** in `SHA256SUMS`; the manifest hash is
`c28179c41d69fc79998bee78a1cd953933ab9cbfb183c981d608bec2facd53b9`.

This was a non-blind review. I read the submitted proofs and earlier reports; strict derive-before-reading independence was not maintained for every step. The independent programs described below generate their sequences directly from (R), without importing the supplied simulation code.

| Requested item | Verdict |
|---|---|
| 1. Theorem 1, including Lemma 2.6 for \(\gcd(a,b)\ge2\) | **PROVED** |
| 2. Theorems 2 and 3 | **PROVED** |
| 3. Lemma 5.2 and its use in Lemma 5.5(a) | **PROVED** |
| 4. Section 5 and the complete proof of Theorem 6 | **PROVED**, with a minor definition correction |
| 5. Proposition 4 and Zhang’s Proposition 2.5(6) | **PROVED / ADEQUATE** |
| 6. Programs, reproduction, and computational claims | **NEEDS FIX** in `types.c` certification and wording; numerical conclusions confirmed |
| 7. Abstract, Sections 1 and 8, and earlier corrections | **ADEQUATE**, subject to the corrections below |
| 8. Literature | **ADEQUATE** as a limited search; [ZEN] remains independently unverified |

## 1. Theorem 1 — PROVED

**Paper lines 161–168 and 274–290.**

The essential improvement is legitimate: the argument based only on **switch-on positions** gives the exclusion condition
\[
c>2S-P_0,
\]
rather than the earlier condition involving \(2S+P_0\).

### Lemma 2.6 does not require \(\gcd(a,b)=1\)

Its hypotheses require \(\gcd(a,b,r)=1\), which allows several neighbour circles. Its least-period argument concerns positions on the integer line and does not require those circles to form one connected circle.

In a sufficiently late non-(H) regime, (F5) gives
\[
A_{t+1}=A_t+r\pm a,\qquad m_{t+1}=m_t+P_0,
\]
where \(m_t=\min\alpha_t\). Consequently the switch-ons assigned to successive schedule laps lie in
\[
[n_0,n_0+S],\qquad[n_0+P,n_0+P+S],
\quad P=c+P_0.
\]

Strict own-channel comparisons ensure that every scheduled on-interval and intervening off-interval is nonempty. Thus the switch-ons are exactly the positions satisfying
\[
z(n)=1,\qquad z(n-h)=0.
\]
Every eventual period preserves this property.

If \(p=P/k\), \(k\ge2\), the \(k\) switch-ons
\[
n_0,\ n_0+p,\ldots,n_0+(k-1)p
\]
all belong to the first displayed interval: the preceding interval ends before \(n_0\), and the next begins at \(n_0+P\). Therefore
\[
(k-1)p\le S,
\]
and hence
\[
c\le\frac{k}{k-1}S-P_0\le2S-P_0.
\]
This proves Lemma 2.6(2), including its application when \(\gcd(a,b)\ge2\).

### The new threshold

Suppose \(\gcd(a,b,c)=1\) and \(d=\gcd(a,b)\ge2\). Then \(w\ge2\), so
\[
2hw+a>h(w+2).
\]
Theorem 3 supplies the schedule and strict event comparisons.

At sufficiently late laps there are no c-points, and Lemma 4.4 gives
\[
S\le S_0=b-1+\frac{(2h-3)w}{2}.
\]
Since \(P_0\ge a\),
\[
\begin{aligned}
2S-P_0
&\le2(b-1)+(2h-3)w-a\\
&=2hw+2a-b-2\\
&<2hw+a.
\end{aligned}
\]
Also \(S_0<c\). Thus Lemma 2.6 applies at the claimed inclusive threshold.

The coprime case at line 288 follows from Theorem 2(2). Both branches \(w=1\) and \(w\ge2\) have the required inequalities.

Finally, for \(g=\gcd(a,b,c)>1\),
\[
\frac cg\ge\frac{2hw+a}{g}
\ge2\frac hg\frac wg+\frac ag.
\]
The reduced residue and \(g=\gcd(a,b,r)\) depend only on \(r\). Repetition of each reduced symbol \(g\) times multiplies the least period by \(g\), so the residue-dependent classification transfers correctly.

**No gap remains in the improvement from \(2h(w+1)\) to \(2hw+a\).**

## 2. Theorems 2 and 3 — PROVED

**Paper lines 74–159, 172–200, and 206–272.**

The correspondence with the earlier reviews is correct:

- Theorem 2(1) is the schedule threshold reviewed in ANS-677.
- Theorem 2(2) is the improved least-period threshold reviewed in ANS-683.
- Theorem 3 is the primitive schedule threshold reviewed in ANS-680.

### Theorem 2

The formula for \(B\) at lines 178–181 correctly distinguishes the signs of \(n\). It gives
\[
q-q'\le
\frac{w(h-1+\tau)+kh}{2}.
\]

At event-lap separation \(g=1\), the sole exceptional table entry is
\[
(k,\tau)=(2,2).
\]
It permits equality at \(c=N_1\), but it is a neighbour-on/c-channel-off comparison, not a comparison between two own-channel events.

For every other entry,
\[
w(2-\tau)+(2-k)h
\ge2w+\tau(h-w)>0.
\]
Increasing \(g\) increases the available margin. Thus Lemma 2.4 applies, with strict own-channel comparisons.

For Theorem 2(2), eventual absence of c-points allows
\[
S\le\frac{w(h-1)}2.
\]
Therefore
\[
c\ge w(h-1)>2S-P_0,\qquad c\ge N_1>S.
\]
Lemma 2.6 gives the claimed least period. The optional \(P\)-or-\(P/2\) conclusion at line 200 follows by restricting the same argument to \(k\ge3\).

### Theorem 3

The line and displacement estimates remain valid:

- Lemma 4.1 uses a lift in \([2,L-1]\); for \(L=3\) this is a singleton, so there is no small-circle exception.
- Lemma 4.2 correctly allows an initially overlapping pair to separate, requiring the bound \(L+1\).
- Lemma 4.3 gives both persistence of a kinkless line and the \(L/2\) extinction deadline for the line behind it.
- Lemma 4.4 correctly combines the pre-extinction comparison with at most \(1+(d-1)L/2\) subsequent steps.

For two represented events, these results give
\[
q-q'\le
b-1+\frac{(2h-3+\tau)w+kh}{2}.
\]
At the exceptional entry, the difference between \(h(w+2)\) and this upper bound is
\[
\frac h2+1>0.
\]
Every other entry has a smaller upper bound. Increasing the event-lap separation cannot increase that upper bound.

Thus all required comparisons are strict, proving Theorem 3.

The finite-prefix interpretation of the infinite schedule at line 64 and the coverage argument in Lemma 2.4 correctly incorporate the repairs from ANS-677. They do not assume that one finite \(C\) realizes the entire infinite schedule.

## 3. Lemma 5.2 and Lemma 5.5(a) — PROVED

**Paper lines 312–317 and 366–378.**

The corrected endpoint is essential and is now used correctly.

### Positive final sign

Let \(v=x+r\), and let \(v''\) be the next kink of \(F_t\). Suppose that the arc \((v,v'']\) contains no kink of \(Y_t\). Then \(v\) and \(v''\) have the same first kink strictly after them.

Their distances to that kink are both odd. Their mutual distance would therefore be even, contradicting the odd distance between successive kinks of \(F_t\).

Every such arc consequently contains at least one kink of \(Y_t\). There are equally many arcs and kinks, so every arc contains exactly one. This proves that \(\hat\tau\) is a cyclic-order-preserving bijection.

Writing \(d(x)=2n_x+1\), alternation within the arc gives
\[
Y_t\cap F_t
=\bigsqcup_x\{v\oplus2,\ldots,v\oplus2n_x\}.
\]
Losslessness gives \(A_t+r=Y_t\cap F_t\), proving the positive interval formula.

### Negative final sign

There are no overlaps. Apply the same parity argument to the arcs ending at successive kinks of \(F_t\), using the preceding kink of \(Y_t\).

If \(z=\hat\tau(x)\), the common points are
\[
z\oplus2,\ldots,z\oplus2n_x=v\ominus1.
\]
After translation by \(-r\), these are exactly
\[
x\ominus1,x\ominus3,\ldots,x\ominus(2n_x-1).
\]
They form a disjoint partition of \(A_t\).

The one-kink case is valid with a full circuit where necessary.

For the previous counterexample \((a,b,r)=(3,5,0)\), the corrected positive intervals are \(\{1\}\) and \(\{2,0\}\). They exhaust \(A_t\), whereas the original overlap target would not.

### Use in Lemma 5.5(a)

There is no circular argument.

Under (K), the target map on kink labels is invariant:

- for non-overlaps, this is the imported target-invariance result;
- for overlaps, preservation of overlap status and cyclic order transports the successor of \(x+r\) to the successor of its image.

At a sufficiently late lap, Lemma 5.2 proves that this invariant map is an order-preserving bijection. Hence it is a rotation \(i\mapsto i+j\). Invariance transfers that conclusion to every earlier lap.

## 4. Section 5 and Theorem 6 — PROVED, with one definition correction

### The \(\Delta\)-based reduction

**Paper lines 296–360.**

The loss identity and its final consequence are correct:
\[
\sum_{s=0}^{t}\lambda_s=|F_t\setminus Y_t|,
\qquad
\nu+\Lambda=\frac{h-\kappa}{2}.
\]

Lemma 5.3 compares each lineage with two surviving ancestral kinks. The forbidden positions prevent the lifted offsets from wrapping around. This proves both inequalities in (6).

Subtracting the bounds gives
\[
E(q)-E(q')
\le\eta+\rho'-3+\Delta.
\]
This works for both final signs; the roles of the comparison kinks are exchanged in the negative case.

The subsequent estimates use \(\Delta\) directly. They require no mixed-sign lap count and no assumption (M). They yield
\[
S+G\le
\max\!\left(
w(\nu-1)+b,\
2b-1+w(\nu+\Delta-2)
\right).
\]

The special case where the maximum-to-minimum path stays in one interval is handled correctly: that path crosses every temporal switch-on gap, and all its drops are at most \(w\). Adding switch-offs only subdivides gaps.

The arithmetic at line 357 is exact:
\[
N_1-\left[2b-1+w(\nu+\Delta-2)\right]
=
1+w\left(\frac\kappa2+\frac32+\Lambda-\Delta\right).
\]
Under (D), this is at least \(1+w/2>0\). The other term and the kinkless case also give \(S+G<N_1\).

The final period-exclusion argument is valid. The exterior consecutive-change gap has length \(c-S>G\), and occurs exactly once modulo \(P\). A proper period \(P/k\) would produce distinct translates of this gap, a contradiction.

Thus **Theorem 5 is proved as a sufficient conditional reduction**.

### The complete proof of Theorem 6

**Paper lines 362–416.**

Lemma 5.5 correctly extends the target dynamics to the modified overlap target. In particular,
\[
V(\hat\tau x)-V(x)
=s_f(x)d_f(x)-s_0(x)d_0(x).
\]

Lemma 5.6’s packing argument is valid. The potentially reversed target order for two sources in one arc can occur only for \(\kappa=2\); it would force \(j=0\), contrary to the hypothesis. Consequently:

- a singly occupied non-overlap arc leaves at least two unused steps;
- a doubly occupied arc and an empty arc together leave at least four;
- an overlap occupies its arc alone.

This proves
\[
h-\sum_xd_0(x)\ge2\mu.
\]

All three steps of Theorem 6 are sound.

**Step 1.** Every target orbit contains a kink whose sign is always the final sign \(\sigma\). If its final distance exceeds one, its sign never changed. Otherwise, consider the first lap when all distances in the orbit equal one. From that lap onward the sign vector is permuted, so eventual uniformity forces uniformity already at that lap. A kink whose distance just reached one supplies the required representative.

**Step 2.** Such a representative has \(V=\sigma f\). For \(\sigma=+1\), every orbit attains the common global maximum \(f\); for \(\sigma=-1\), every orbit attains the common global minimum \(-f\). Therefore
\[
\Delta=\max_O\left(\max_{x\in O}V(x)-\min_{x\in O}V(x)\right).
\]
This justifies the comparison between different orbits.

**Step 3.** Telescoping around each orbit bounds its displacement range by the positive mass, equivalently the absolute negative mass, of the increments. Thus
\[
\Delta\le\Pi,\qquad
2\Pi=\sum_xd_0(x)-\sum_xd_f(x)+2M.
\]
Here \(M\) correctly counts kinks whose **initial sign differs from the final sign**.

The final interval partition and loss identity give
\[
\sum_xd_f(x)=h-2\Lambda.
\]
Hence
\[
2(\Lambda-\Pi)
=h-\sum_xd_0(x)-2M
\ge2(\mu-M)\ge0.
\]
An initial wrong-sign kink cannot be an overlap, so \(M\le\mu\). Therefore
\[
\boxed{\Delta\le\Pi\le\Lambda}.
\]

The \(j=0\) branch is also correct: no sign changes occur, eventual uniformity implies initial uniformity, and \(\Delta=0\).

### Definition correction — NEEDS FIX

**Paper lines 306–309:**
> “Let \(\Delta=\max_{y,y'}(V(y)-V(y'))\ge0\).”

For \(\kappa=0\), this maximum is over an empty set. The proofs correctly handle that case separately, but the definition should explicitly say:

> If \(\kappa>0\), define \(\Delta\) by the displayed maximum. The case \(\kappa=0\) is treated separately and does not use \(\Delta\).

This is the remaining literal definition issue identified in ANS-684. It does not invalidate either theorem.

## 5. Proposition 4 and Zhang — PROVED / ADEQUATE

**Paper lines 34–36 and 202.**

I checked the author-hosted text, revised **30 July 2025**. For even \(b=2k\ge6\), with \(c=t(b+1)+r\), Proposition 2.5(6) assumes
\[
c>b+1,\quad 0\le r\le b-4,\quad r\ \text{even},\quad t+r/2\le k-1.
\]
It gives
\[
\ell=t(c+b+2)-b,
\qquad
p=
\begin{cases}
c+b,&t+r/2<k-1,\\
b-1,&t+r/2=k-1.
\end{cases}
\]
The paper correctly uses the equality branch, rather than claiming \(p=b-1\) throughout part (6). Part (5) gives \(p=c+1\) when \(t+r/2\ge k\) under its stated conditions. [Zhang, Proposition 2.5, page 4](https://faculty.hfut.edu.cn/_resources/group1/M00/00/1A/rB_zSGjNVJmAM9NeAAGs09Bgpbw305.pdf#page=4).

Taking \(r=0\), \(t=k-1\), gives
\[
c=(k-1)(b+1)=\frac{h(w-1)}2,\qquad p=b-1.
\]
This period is neither \(c+1\) nor \(c+b\), and does not divide \(h=b+1\). Larger members of the residue class have period \(c'+1\).

Thus Proposition 4 is proved. It excludes \(C<1/2\) in a bound \(Chw+O(h)\) valid uniformly over all pairs, with a uniform implied constant.

The reference should preferably identify the revised author version used for the proposition. The journal metadata—*Theoretical Computer Science* **985** (2024), 114350—are correct. [Publisher record](https://www.sciencedirect.com/science/article/abs/pii/S0304397523006631).

## 6. Programs and computations

### Reproduction — ADEQUATE

I copied the programs into the designated working folder and ran the complete `run_all.sh` suite.

**All 11 output logs match the frozen logs byte for byte.**

The Section 6 totals and controls reproduce, including:

| Quantity | Reproduced total |
|---|---:|
| Period-search games in the three main ranges | 1,725,645 |
| Coprime triples through \(h=120\) | 175,587 |
| Case (H) | 32,207 |
| Kinkless non-(H) cases | 1,829 |
| Positive-kink non-(H) cases | 141,551 |
| Positive-kink cases satisfying (K) | 115,140 |
| Cases satisfying (K), with \(\Delta>0\) | 9,184 |
| Multiple-orbit cases satisfying (K), with \(\Delta>0\) | 1,528 |
| Cases failing (K), with \(\Delta>0\) | 12,837 |
| Failures of \(\Delta\le\Lambda\) | 0 |

The repaired formula in Lemma 5.4 is actually tested by `kinks.cpp`; the earlier missing-\(-2\) error has not survived into this version.

The new program also checks intermediate target rotations, distance/sign updates, and constant-sign orbit representatives. These address the earlier coverage problems in ANS-684.

### `types.c` certification — NEEDS FIX

**`types.c` lines 12–18 and 28–32; paper lines 54 and 424.**

The routine searches only divisors of
\[
h,\qquad a+c,\qquad b+c.
\]
A successful comparison of \(c\) consecutive entries is a valid eventual-period certificate. Searching divisors also establishes the least period in successful cases.

However, returning zero means only:

> No candidate period was certified within the chosen finite simulation horizon.

It does **not** establish that the least period divides none of the three sums. Nevertheless, line 28 counts every zero return that way.

A concrete example is
\[
(a,b,c)=(2,5,7).
\]
The supplied routine returns zero, while the actual least period is \(22\). Thus the routine does not calculate this period.

For other inputs, an unsuccessful bounded search could also reflect an insufficient simulation horizon. No applicable preperiod bound is established in this routine.

**Repair:** distinguish `UNRESOLVED` from a certified period outside the candidate list. For unresolved cases, calculate a period without restricting the candidates and provide a recurrence certificate. Alternatively, qualify the search description and report separate certified follow-up calculations.

The numerical assertion happens to be correct here: my independent unrestricted calculation confirmed all **870** additive games with \(h\le60\), and exactly **489** have periods dividing none of the three sums. The issue is the evidence supplied by the original routine, not a false total.

Also, several important failure counters are printed without determining the program’s exit status. For example, `kinks.cpp` does not include `Delta>Lambda` in its final failure return. The reproduced counter is zero, but `run_all.sh` exit status alone is insufficient to certify every advertised check.

### Other coverage descriptions — ADEQUATE

- `check_schedule.py` implements the stated finite-lap checks. Its compressed sequence comparison is correctly described as \(n<(T-1)c\).
- `table.py` checks the 28 entries and the endpoint choices of \(w\) described in the paper. Its internal docstring saying “all \(w\)” should be corrected; the paper’s description is accurate.
- `zhang.py` searches unrestricted small periods and obtains recurrence certificates for the reported examples.
- `kinks.cpp` correctly separates the kinkless case, uses the corrected overlap endpoint, and measures actual change gaps.

### Independent computations from (R)

I wrote two fresh programs:

- `independent.cpp`, with output (`independent40.log`);
- `periods.cpp`, with period output (`periods40.log`) and additive-game output (`periods_sums60.log`).

The schedule checker generates a sufficiently large-\(C\) Boolean sequence and extracts its rows and events. It does not generate rows using Lemma 2.1.

For every primitive triple with \(h\le40\), it used
\[
T=h+10,\qquad C=(T+6)h+r.
\]
It checked the relevant identities through these laps and four final row/time translations. It also compared compressed schedules directly with (R), through \(n<(T-1)c\), at the first member of each residue class reaching the appropriate theorem bound and at the next member.

**Numerical results:**

| Independent check | Scope/count | Failures |
|---|---:|---:|
| Primitive schedule triples, \(h\le40\) | 8,771 | 0 |
| Of these, \(\gcd(a,b)\ge2\) | 2,217 | 0 |
| Compressed schedule comparisons | 17,542 games | 0 |
| Lemma 2.3 | 36,944,979 comparisons | 0 |
| Lemma 4.1 | 478,809 comparisons | 0 |
| Lemma 4.2 | 660,970 comparisons | 0 |
| Lemma 4.3(a) | 147,686 checks | 0 |
| Lemma 4.3(b) | 78,757 checks | 0 |
| Lemma 4.4 | 75,495 laps | 0 |
| Positive-kink coprime final cases | 4,834 | 0 |
| Each one-sided inequality in (6) | 30,952 | 0 |
| Cases satisfying (K) | 4,251 | 0 |
| Distance/sign updates in Lemma 5.5 | 452,657 | 0 |
| Multiple-orbit cases with positive \(\Delta\) | 8 | 0 |

The period checker uses the prefix function to find the smallest period of a terminal word, without assuming a pair-sum candidate. It accepts a result only when the word contains at least \(c\) consecutive agreements with that shift, which propagates by (R). Minimality of the terminal-word period then establishes the least eventual period.

For all **380 pairs with \(h\le40\)**, it checked every
\[
b<c\le2hw+a+2h
\]
and two larger representatives per residue: **350,930 games**.

It found:

- no violation of Theorem 1 or Theorem 2;
- no coprime violation at the conjectured threshold \(N_1\);
- no non-additive exception above \(h(w-1)/2\);
- 66 pairs attaining the proposed last-exception bound;
- 201 periods dividing none of the three sums, all at \(c=h\).

These are finite numerical results, not proofs of the unrestricted conjectures.

### Status of the \(h\le120\) statement — ADEQUATE

**Paper lines 50–52 and 422–431.**

The text correctly distinguishes the general conjecture from the computation-dependent conclusion for all coprime pairs with \(h\le120\).

The supplied exhaustive computation was reproduced. My fresh implementation independently covers \(h\le40\); I do not claim an independent unrestricted-rule reimplementation through \(120\).

## 7. Claim status and earlier corrections

**Abstract, Sections 1 and 8 — ADEQUATE, with the preceding qualifications.**

The status distinctions are substantially correct:

- Theorems 1–3 are unconditional mathematical results.
- Theorem 5 is conditional.
- Theorem 6 proves the needed inequality under (K), allowing any number of target orbits.
- The unrestricted inequality remains a conjecture.
- The \(h\le120\) conclusion is explicitly computation-dependent.
- The exception-bound suggestion remains computational evidence.
- No explicit threshold for affine least preperiods is claimed.
- The stronger new bound and the newly written proofs/programs are identified as changes not covered by the earlier reviews.

The substantive earlier corrections have been incorporated:

| Earlier issue | Current treatment |
|---|---|
| One finite \(C\) cannot initially realize the infinite schedule | Corrected at line 64 |
| Lemma 2.4 must establish coverage as well as disjointness | Corrected at lines 123–127 |
| Least-period argument needed a precise cluster argument | Corrected in Lemma 2.6 and Theorem 5 |
| The old \(0.362\) numerical bound was false | Not repeated |
| Finite comparison range was overstated | Correctly stated at line 426 |
| Lines alone need not give a memoryless row update | Not asserted |
| Overlap target was the wrong interval endpoint | Corrected in Lemma 5.2 |
| Earlier program omitted \(-2\) | Corrected in `kinks.cpp` |
| Switch-on gaps were confused with actual change gaps | Actual \(G\) is used |
| Initial wrong-sign kinks were confused with all kinks that ever flip | Corrected at line 410 |
| Endpoint sign comparisons were presented as full histories | New program checks intermediate laps |
| Overlap stabilization was omitted from the later starting condition | Corrected at line 418 |
| Small cases \(h=3,4\) were omitted from totals | Included in the new totals |
| Several target orbits needed comparison | Steps 1 and 2 provide it |

Three editorial changes remain:

1. Restrict the definition of \(\Delta\) to \(\kappa>0\), as explained above.
2. Correct the descriptions implying that `types.c` calculates every least period.
3. Replace the report-number placeholder with **AMR-2026-076** when preparing the assigned version.

The provenance table accurately distinguishes previously reviewed material from the new English presentation and the contributed multiple-orbit argument.

## 8. Literature — ADEQUATE, with an access limitation

I independently checked the following distinctions:

- Low’s Theorem 1.1 states equality of least eventual outcome and Grundy periods for ordinary normal-play games with at most three moves, including positive preperiods. Its statement applies here. I did not re-review its complete proof. [Low, Theorem 1.1](https://arxiv.org/html/2612.36820v1).
- Manabe’s classification determines pure periodicity and its least periods; it expressly leaves the general positive-preperiod eventual-period problem undetermined. The description at line 439 is accurate. [Manabe, scope and main result](https://arxiv.org/html/2609.05358v3).
- Ward’s cited work is the relevant period-divisibility conjecture. [Ward](https://arxiv.org/abs/1606.04029).
- Zhang’s proposition supports the obstruction used here, as checked in item 5.

The following independent searches were performed on **2026-12-25**: the exact Zhang title and DOI; subtraction-game explicit bounds and large third moves; OEIS subtraction-game period entries; and site-restricted searches concerning `the-omega-institute/trureturing` and Left to Solve pull requests. They did not identify an additional general threshold that changes this review. These were limited searches, not an exhaustive priority investigation. I did not authenticate the historical search counts reported at line 441.

**Access limitation:** the DOI URL, Zenodo record URL, and DataCite endpoint for `10.5281/zenodo.24485894` were inaccessible through the available web tool. Therefore I could not independently verify the precise claim at line 440 that the archived note contains the stated theorem and a Lean proof. This citation is **unverified**, not disproved. Its contents are not needed for the proofs reviewed here.

The paper’s explicit refusal to claim novelty is appropriate. No MathOverflow page or Stack Exchange API was fetched.

All programs and scratch files were confined to the designated working folder. At most two computational jobs ran concurrently, with array sizes far below 4 GB per job. The environment rejected `nice` priority adjustment and attempts to impose an address-space limit; no enforced address-space cap or measured peak-RSS figure is claimed. Final verification was recorded at **2026-12-25 21:11:05 JST**.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about the text of [AMR-2026-076](../papers/subtraction-games-large-third-move-bound/paper.md) before the corrections that Section 8 of the paper lists, and the line numbers refer to that text. ANS-688 is about the corrected text. The programs of the reviewer are not included. In this copy the request number in the title is replaced, the name of an internal folder is removed and links to local files are replaced by file names. SHA-256 of the original report: `3a3f610c16d19a55c6ea88efa08941cbe3321d93d2a8f294a5b1e0292816351b`.
