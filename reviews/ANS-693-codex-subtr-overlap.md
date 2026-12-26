**Review of a working note for AMR-2026-078 — overlap bounds and the replacement for Lemma E**

> *Editorial note (2026-12-25; added on publication, not part of the report).* The notes are not published. Theorems 12 and 14 of the note are Theorems 2 and 4 of version 1 of AMR-2026-078, and Corollaries 13, 15 and 16 are Corollaries 3, 6 and 5 there. After this report the author found an error in the proof of Lemma I that the report, in its Section 3, accepts: the zero prefix can shorten by two per lap after the value-1 kink behind it has changed its value. So Theorem 14 and Corollary 15 were not proved as stated in the note. In version 1 of AMR-2026-078 the number w = 2c is replaced by min(2c, c+4); see Section 7 there. Version 2 has a proof that does not use Lemma I. The corrected proof was reviewed in [ANS-702](ANS-702-codex-subtr-overlaps.md). SHA-256 of the original report: `5c9735a2fbcfc008572b189416368de479ba4e68fef291c204f1d86b4f68fbe7`.

**Overall verdict: Lemma H, the accounting in Section 2, Lemma I, Theorems 12 and 14, and Corollaries 13, 15 and 16 are PROVED**, with the accounting and allocation details supplied below. The new argument successfully avoids the defective virtual-\(U\) construction of the earlier note.

**The program documentation NEEDS FIX:** the four principal checkers and `run12.sh` propagate failures correctly, but `comp.py`, `comp2.py` and `sgn.py` can record negative minima and still exit successfully.

All note references below are to the note `NOTE.md`; “N7” means the note reviewed in ANS-691. This was a non-blind review. The independent computations use the Boolean recurrence and import no submitted modules.

I verified all **50 manifest entries**, without a mismatch. The note’s SHA-256 is:

```text
02e4842c22d680d9540f899f1e2cb267b36f9602af16469199a22c4912d14522
```

| Item | Verdict |
|---|---|
| Lemma G, word rules | **PROVED** |
| Lemma H, zero paths | **PROVED** for cycles containing terminal survivors |
| Section 2 table and simultaneous nested deletion | **PROVED** |
| Lemma I and allocation through mergers | **PROVED**, with the explicit allocation below |
| Theorem 12 and Corollary 13 | **PROVED** |
| Theorem 14 | **PROVED** |
| Corollaries 15 and 16 | **PROVED** |
| Principal numerical checks | **ADEQUATE**, subject to the coverage distinctions below |
| Blanket failure-status assertion at line 120 | **NEEDS FIX** |
| Literature treatment without a novelty claim | **ADEQUATE as a limited search** |

**1. Lemmas G and H**

**Lemma G: PROVED.** References: lines 33–43.

For an interval incident to a \(v\)-mark, Lemma A(a) of N7 identifies its physical direction from the sign and orientation of the incident kink. This gives G(a).

For a \(P\)-interval, the two endpoint contributions are consequently
\[
|f(B)-g|+|g-f(F)|.
\]
This proves G(b), including a loss of 2 when both endpoints disagree with \(g\).

Across a \(vv\)-interval, the two orientations and signs are opposite, so the \(f\)-values agree. Consecutive deleted pairs connected by \(P\) have the same value as that \(P\); nested pairs connected by mixed intervals also have equal values. Contraction preserves the direction of the resulting interval. Thus G(c) holds, including equality of the values of merging \(P\)'s.

For G(d), the mixed-interval transition rule gives copying at length 1 and a loss when unequal values are retained across a longer interval. The deletion cases give the asserted boundary value \(\phi\). The paid-copy possibility at line 43 does not invalidate the rule: it supplies additional nonnegative contribution.

**Lemma H: PROVED.** References: lines 45–56.

Here and below, \(C\) must mean a cycle containing a terminal survivor. That is the scope in which its forward orientation and \(f\)-values were defined. Making this qualification explicit at line 45 would improve the wording.

The backward construction is valid. Suppose a zero path has already been constructed from lap \(t+1\), starting at \(y\).

If \(f_t(y)=0\), extend it backward along \(y\). Otherwise \(y\) changed from 1 to 0 and, by G(d), copied a neighboring kink \(n\) with \(f_t(n)=0\).

If \(n\) disappears in this transition, \(y\) is an adjacent remaining kink of its deleted block. Starting at \(n\), then transferring to \(y\), is an allowed extension.

If \(n\) remains, the mixed interval joining \(v_y\) to \(p_n\) has length 1. While both kinks remain, its endpoint pairing persists and
\[
f_{s+1}(y)=f_s(n).
\]
Moreover, \(y\) cannot disappear before \(n\): its \(v\)-mark remains paired with \(p_n\). The possible simultaneous disappearance is precisely the nested case.

There are therefore three possibilities:

- If \(n\) survives forever, then so does \(y\), and the displayed identity makes \(n\) zero throughout the required future.
- If \(n\) disappears while \(y\) remains, G(d) makes the new value of \(y\) equal to the deleted block’s value \(\phi\). Since the existing path is zero there, \(\phi=0\). Follow \(n\), then transfer to \(y\).
- If both disappear together, G(c) makes their values equal at deletion. Both are zero, and both belong to the same consecutive deleted block. The transfer already used by \(y\)'s path is therefore also available from \(n\).

This completes the induction. No implication involving a virtual value \(U=0\) is used.

In particular, the earlier example \((13,28,34)\), where an inner kink has virtual \(U=0\) but \(f=1\), is harmless here: such a kink is simply unavailable to a zero path at that lap.

**2. Section 2: the table, the cut, and nested deletion**

**PROVED.** References: lines 60–90, especially the table at lines 75–82 and the nested accounting at line 88.

Use the weights
\[
\begin{array}{c|rr}
 &F&B\\ \hline
\text{right of }x\text{, including }x&1&-1\\
\text{left of }x&-1&0
\end{array}
\]
on value-1 kinks.

The six rows of the submitted table have the correct lower bounds:

| Boundary event | Right side | Left side |
|---|---:|---:|
| Right \(F\)-boundary loses a 1 by copying | \(+1\) | \(-1\) |
| Right \(B\)-boundary gains a 1 by copying | \(+1\) | \(0\) |
| Right boundary immediately before \(P=0\) | \(+1\) | \(+1\) |
| Left \(F\)-boundary gains a 1 by copying | \(-1\) | \(+1\) |
| Left \(B\)-boundary loses a 1 by copying | \(-1\) | \(0\) |
| Left boundary immediately after \(P=0\) | \(+1\) | \(+1\) |

When copying does not occur, the charged loss supplies the required lower bound. Paid copying supplies at least as much as the corresponding copying entry.

Because the cut passes through a zero kink, it never splits a 1-run. When the path transfers after deletion, it crosses only its deleted zero block. Thus surviving kinks do not change sides. If the path reaches \(x\), one side becomes empty; continuing with that convention preserves the accounting.

For a value-1 deleted pair, the change in potential contributes:

- \(0\) on the right, since its two weights sum to \(1-1=0\);
- \(-1\) on the left, since its two weights sum to \(-1+0=-1\).

The delicate case is two nested pairs deleted in one transition. On the left their deletion contributes \(-2\). The left boundary contributes at least \(+1\), and the right boundary at least \(0\). The remaining \(+1\) is exactly the extra increase of \(L\) from the early-removal nested configuration.

This extra unit is charged **once**, for the outer early-removal event. The inner pair is an ordinary deletion; it does not generate a second extra unit.

More explicitly, let \(\ell_t(C)\) be the total In length belonging to \(C\). The local configurations in N7, Lemma C(b), give
\[
\frac{\ell_t(C)-\ell_{t+1}(C)}2
=\operatorname{loss}_t(C)+e_t(C),
\]
where \(e_t(C)\) counts the extra early-removal units, including one for the nested early-removal configuration. Consequently, for the \(q_t\) used at line 67,
\[
\sum_t q_t
\le \Lambda-L_0.
\]
This uses the detailed accounting in the proof of N7, C(b), rather than merely its weaker stated loss inequality.

The run cases now give:

- a run strictly to the right: contribution at least \(0\);
- a run strictly to the left: contribution at least \(0\), including either one deletion or two nested deletions;
- the run containing \(x\): contribution at least \(2\).

Hence
\[
q_t+\Pi_t-\Pi_{t+1}\ge2f_t(x).
\]
Since the terminal potential is zero,
\[
2U_0(x)\le\Lambda-L_0+\Pi_0
\le\Lambda-L_0+F_1(C).
\]
This proves Theorem 12.

**3. Lemma I and mergers**

**PROVED.** References: lines 102–110.

The unit being allocated is a **run at a specified lap**, counted in \(n_t\). Different \(P\)'s may use the same lap when they give different runs.

For an initial reversed \(P\), retain the notation \(b,c,w\) of the statement.

If the initial zero \(F\)-prefix is followed by an \(F\) of value 1, that prefix can shorten by at most one per lap. Its zero kinks cannot disappear through the intervening value-1 barrier: nested deletion also has a common value. Thus the first \(F\) after \(P\) remains zero for at least \(c=w/2\) laps, unless \(P\) is removed earlier from the left.

If the zero prefix reaches the \(F\)-to-\(B\) turn, the first \(F\) cannot acquire value 1 until the other \(c-1\) zero \(F\)'s have been removed. At most two can disappear per lap, through nesting. The number of zero laps is therefore at least
\[
1+\left\lceil\frac{c-1}{2}\right\rceil
\ge\frac{c+1}{2}=\frac w2.
\]

Now suppose \(P\) disappears or participates in a merger after lap \(d\).

If the contraction reaches \(P\) from the right, its adjacent \(F\) has value 1 at that contraction, because the deleted block and \(P\) have the same value. The preceding waiting requirement has therefore already been met.

If the contraction reaches it from the left, every original \(B\) in its preceding \(B\)-block has disappeared. At most two of those \(B\)'s disappear in one lap, so
\[
b\le2(d+1).
\]
Either the \(w/2\) waiting requirement has already been met, or the available zero laps \(0,\ldots,d\) number at least \(b/2\). In both cases there are at least \(\min(b,w)/2\) credited run-lap slots.

Here is an explicit way to eliminate ambiguity about repeated mergers:

> For each initial reversed \(P\), use only slots up to its **first** deletion or merger. Allocate no later slots to that initial \(P\).

The preceding argument already supplies its entire quota by that time. Before the first merger, distinct initial \(P\)'s have distinct descendants, and a stalled reversed \(P\) is the right endpoint of a distinct run. At the merger lap, the old \(P\)'s are still distinct. Afterward, no initial \(P\) participating in that merger needs further slots.

This proves the required allocation without counting a merged descendant twice.

**4. The stated bounds and their use in Theorem 5 of 076**

**Theorem 14: PROVED.** References: lines 17–23 and 94–112.

If there is no reversed \(P\), Theorem 12 applies and \(E(C)=0\).

Otherwise use the general weights
\[
\begin{array}{c|rr}
 &F&B\\ \hline
\text{right, including }x&1&-1\\
\text{left}&-1&1
\end{array}
\]
with weight zero on \(P\)'s.

Every deleted pair now has total weight zero on either side, including both pairs of a nesting. Ordinary run boundaries contribute at least zero in total, the run containing \(x\) contributes at least two, and a left-hand run ending at a \(P\)-boundary contributes at least two. Therefore
\[
2U_0(x)+2\sum_t n_t
\le\Lambda-L_0+\Pi_0. \tag{*}
\]

The zero cut cannot cross a reversed \(P\): a transfer uses a deleted zero block, whose adjacent \(P\)'s have value zero. Thus the reversed \(P\)'s initially left of \(x\) remain eligible for the left-hand accounting until contraction.

Initially,
\[
\Pi_0\le F_1(C)+
\#\{\text{value-1 backward kinks left of }x\}.
\]
Each such backward kink belongs to the block preceding a \(P\) left of \(x\). Lemma I reduces the charge for each reversed \(P\) from \(b\) to
\[
b-\min(b,w)=\max(0,b-w).
\]
Forward \(P\)'s retain their charge \(b\). Adding the remaining nonnegative terms over the other initial \(P\)'s gives exactly the stated \(E(C)\). Hence
\[
\boxed{2U_0(x)\le\Lambda-L_0+F_1(C)+E(C).}
\]

**Corollary 13: PROVED.** References: lines 13–15.

When the final sign is \(+\), a forward kink counted by \(F_1(C)\) has initial sign \(-\). Initial overlaps have sign \(+\), so none is counted. Therefore
\[
F_1(C)\le |K_0|-\#\{\text{initial overlaps}\}\le L_0.
\]
Apply Theorem 12 in every relevant cycle:
\[
2U_0(x)\le\Lambda.
\]
For terminal survivors,
\[
\Delta
=2\left(\max_x U_0(x)-\min_x U_0(x)\right)
\le2\max_x U_0(x),
\]
which proves \(\Delta\le\Lambda\).

**Corollary 15: PROVED.** References: lines 27 and 116.

The two hypotheses give, respectively,
\[
2U_0(x)\le\Lambda,
\qquad
2U_0(x)\le\Lambda+\frac{\kappa}{2}+1.
\]
The same bound on \(\Delta\) proves both conclusions.

**Corollary 16: PROVED.** References: lines 25 and 114.

Discard \(2\sum n_t\) from \((*)\). The initial potential is at most the number of initial value-1 kinks in \(C\). Consequently, with
\[
Q_0=\max_{C:\,C\text{ contains a terminal survivor}}
\left(
\#\{\text{forward kinks}:s_0\ne\sigma\}
+
\#\{\text{backward kinks}:s_0=\sigma\}
\right),
\]
we obtain
\[
\boxed{\Delta\le\Lambda-L_0+Q_0.}
\]
The maximum is over the **sum** of the two counts, including initial kinks that later disappear.

This establishes the general inequality formerly left with a gap in Theorem 11. It does not repair or require the earlier virtual-\(U\) lemmas.

**Application to 076: PROVED.**

Under the retained hypotheses \(\gcd(a,b)=1\), a non-(H) class, and \(c\ge N_1\):

- Corollary 13 and the first criterion of Corollary 15 imply condition (D).
- The second criterion of Corollary 15 gives condition (D) directly.
- Corollary 16 also gives (D) whenever \(Q_0\le L_0+\kappa/2+1\).

Theorem 5 of 076 then gives the stable least-period type in that class. In particular, Corollary 13 concerns the positive final sign and yields the positive type \(p=a+c\).

These results do **not** establish (D) for every class. The sufficient criteria can fail. The unrestricted assertion \(\Delta\le\Lambda\) remains a conjecture outside the proved cases.

**5. Programs and numerical verification**

**The principal checks are ADEQUATE, with specific coverage limitations.**

The submitted programs test the advertised numerical identities substantially more directly than the previous checker:

- `ledger.py`, lines 27–50, searches for the permitted zero path. Lines 74–94 test the per-lap ledger and the resulting cycle inequality.
- `cover.py` tests the copy and deletion rules, persistence of \(P\)-values, and the no-reversed-\(P\) bound.
- `ledger14.py`, lines 49–63, tests individual waiting quotas. Lines 107–112 test the strengthened per-lap ledger.
- `star3.py`, lines 35–43, computes the stated correction \(E(C)\) and tests Theorem 14.

Two distinctions should remain explicit:

1. `ledger.py` computes the extra charge but does not separately verify its total against the actual increase of \(L\). The independent checker does so using per-cycle In-length changes.
2. The individual waiting tests in `ledger14.py` do not themselves construct a simultaneous allocation of distinct run-lap slots. The proof above supplies that argument; the independent checker also tests an explicit first-merger allocation.

I reran the complete `run12.sh`. It returned **status 0**. All **15 regenerated logs are byte-for-byte identical** to the frozen logs and end in `RESULT ok`.

The rerun confirms the stated 3,686 overlap states with \(\Delta>0\), of which 3,645 satisfy the first Corollary 15 criterion and 41 do not. The latter split as stated: 21 positive-sign states and 20 negative-sign states. Failure of this sufficient criterion is not a counterexample to Theorem 14.

The “226 cycles” consist of **176 real-row cycles through \(a+b=60\)** and **50 arbitrary-start cycles** in the submitted logs.

**Independent Boolean-rule tests: no counterexample found.**

The independent generator evaluates
\[
z(n)=\neg z(n-a)\land\neg z(n-b)\land\neg z(n-C)
\]
with a sufficiently large representative \(C\equiv r\pmod{a+b}\). The geometric checker determines In intervals from agreement of the actual row bits, constructs the cycles, and uses actual changes of their total In length for the loss budget.

It checks zero paths, both per-lap ledgers, Theorems 12 and 14, the Corollary 15 implications, and Corollary 16. The waiting check allocates distinct slots and stops each initial \(P\)'s allocation at its first merger.

| Independent input family | Inputs | Non-(H), \(\kappa>0\) histories | Reversed-\(P\) cycles | Corollary 13 applicable | Failures |
|---|---:|---:|---:|---:|---:|
| Ordinary games, \(a+b\le44\) | 8,969 | 6,711 | 49 | 3,886 | 0 |
| Ordinary games, \(a+b\le60\), including the preceding row | 22,114 | 17,052 | 176 | 9,817 | 0 |
| Random maximal independent initial rows, \(5\le h\le40\) | 10,000 | 6,331 | 15 | 3,840 | 0 |
| Random rooted odd-gap initial rows, \(5\le h\le60\), seed 693 | 5,000 | 3,257 | 44 | 2,122 | 0 |

The arbitrary-start tests prescribe a periodic Boolean prehistory. They are additional tests of the circle dynamics, rather than ordinary subtraction games with zero prehistory.

The three nonduplicated families contain **235 reversed-\(P\) cycles**. The ordinary-game run through 60 audits 947,113 laps and 34 transitions containing nested deletion. The arbitrary families additionally exercise \(P\)-mergers.

Theorem 14 was checked for every terminal survivor, including **68,665 survivor-cycle instances** in the ordinary-game run through 60. The stronger unrestricted observation \(\Delta\le\Lambda\) also held throughout the independent runs. That remains **numerical evidence** outside the proved cases.

The retained scratch artifacts include:

- `direct.cpp`: independent Boolean generator;
- `geometry_base.py` and `audit.py`: independent geometry and accounting;
- `audit_real_44.json`, `audit_real_60.json`, `audit_arb_40.json`, `audit_dense_60.json`;
- `fault_injection.json` and `verification.json`;
- copied submitted programs and regenerated logs under `author/`.

**Failure exit status: NEEDS FIX in three programs.**

Line 120 says that each program returns status 1 when a relevant recorded minimum is negative. This is false for the three component/exploratory checkers.

I injected a negative recorded proof minimum into scratch copies:

| Program | Exit status |
|---|---:|
| `ledger.py` | 1 |
| `cover.py` | 1 |
| `ledger14.py` | 1 |
| `star3.py` | 1 |
| `comp.py` | **0** |
| `comp2.py` | **0** |
| `sgn.py` | **0** |

References:

- `comp.py` ends after printing at line 112.
- `comp2.py` ends after printing at line 196.
- `sgn.py` ends after printing at line 48.

These programs lack a final rejection of negative recorded minima. Assertions that are actually raised still propagate normally.

For `sgn.py`, a check of the same-cycle observation must also reject a positive “Delta across cycles” counter; checking minima alone would not test that observation.

The principal guards are present at `ledger.py` lines 114–115, `cover.py` lines 73–74, `ledger14.py` lines 136–137, and `star3.py` lines 51–52. Injecting child failures with status 7 into `run12.sh` made all 15 invocations report failure and the wrapper return **status 1**.

Either add explicit failure guards for the claimed observations in the three remaining programs, or narrow line 120 to the four principal checkers. This issue does not affect the mathematical proofs above.

**6. Literature and disposition**

**Literature: ADEQUATE as a limited search; no novelty claim is justified by this review.**

On **2026-12-25**, I searched for three-move subtraction-game periods, a varying third move, and the specific kink/overlap/\(\Delta,\Lambda\) argument. Searches included arXiv, OEIS, and targeted searches of `the-omega-institute/trureturing` and Left to Solve pull requests.

Relevant sources inspected were:

- Ward’s conjecture about three-move nim periods, providing the classification context. [Ward](https://arxiv.org/abs/1606.04029)
- Zhang’s fixed-set/varying-move results, including the July 30, 2025 author version and its special-family linearity theorems. [Zhang](https://zhangshenxing.github.io/publications/Zhang2024tcs%20On%20the%20linearity%20of%20the%20periods%20of%20subtraction%20games.pdf)
- Low’s result equating least eventual outcome and Grundy periods for at most three moves, including positive preperiods. [Low](https://arxiv.org/abs/2612.36820)
- Manabe’s **v3**, which gives the pure-periodicity classification and expressly distinguishes the remaining general positive-preperiod period problem. [Manabe](https://arxiv.org/abs/2609.05358v3)
- OEIS background on maximal eventual outcome periods, rather than the particular three-move bound reviewed here. [A389689](https://oeis.org/A389689)

The indexed Left to Solve record surfaced the Manabe-related result associated with PR 156164. Opening that result page failed, so I did not audit its Lean proof. Targeted repository searches produced no matching zero-path overlap estimate; this was not a comprehensive repository search. No MathOverflow or Stack Exchange API was accessed.

**Required disposition:** accept the mathematical results, retain the unresolved general case as unresolved, make the survivor-cycle scope of Lemma H explicit, expand the merger allocation as above, and correct the failure-status statement or the three remaining programs.

All writes were confined to the assigned working folder. At most two computational jobs ran concurrently, with small per-history working sets below 4 GB. No Lean process, `nice`, or outward write was used.

**Final verification: 2026-12-25 22:36:08 JST.**