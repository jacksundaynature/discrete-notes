# ANS-797 — Adversarial audit of six published reports

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is an audit of the published texts of the six reports named in the title. The corrections that it asks for in [AMR-2026-075](../papers/connected-codes-regular-graphs/paper.md) and [AMR-2026-083](../papers/comparator-networks-one-displaced-element/paper.md) are made on 2026-12-26. No new version was made, and the corrections were not reviewed. The programs of the reviewer are not included. In this copy the request number in the title and the name of an internal folder are replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `47ca82fc951734aeb94b2b20f041988777e84d45bb73a4ca1b227172ac6f2712`.

**Audit completed:** 2026-12-26, 11:54:32 JST.  
**Repository commit inspected:** `8874dac5101b3dd5678d355f57cab9b7c808134f`.

I found **one reproducibility defect in AMR-2026-083** and **one convention-dependent boundary omission in AMR-2026-075**. I found no counterexample to the intended, nondegenerate main theorem of any report.

**No error found:** AMR-2026-076, AMR-2026-077, AMR-2026-085 and AMR-2026-089.

Throughout this answer:

- **PROVED** means supported by the argument given, with cited dependencies identified.
- **COMPUTED** means a finite calculation, with its scope stated.
- **CONJECTURED** means not proved by the report or this audit.

Line references are to the inspected versions of the files. Within each report’s section, an unqualified `paper.md` means that report’s paper.

## 1. Findings, ordered by severity

### 1.1 AMR-2026-083: optimized Python can report checks that never ran

**Verdict: GAP in the reproduction procedure; confirmed false acceptance under optimization. Low severity; the mathematical theorem is unaffected.**

The paper describes an independent exhaustive Python search:

> “An exhaustive search over networks, which works with permutations, finds no network of size \(f(n,d)-1\)…”  
> — `paper.md:105`

However, both calls that perform that search are inside assertions:

```python
assert minsize(C,n,f-1) is None
if n<=5: assert minsize(C,n,f)==f
```

— `programs/verify.py:74–75`.

Python removes these calls when optimization is enabled. Nevertheless, the program still prints the success messages at lines 76–77. The launcher neither clears `PYTHONOPTIMIZE` nor rejects optimized execution:

- `run_checks.sh:4–10`: launches Python without such a guard;
- `run_checks.sh:13–15`: accepts the resulting success messages.

**COMPUTED.** I ran the original launcher with `PYTHONOPTIMIZE=1`. It exited **0** and printed `ALL CHECKS PASSED`. An execution profile of the Python verifier reported:

```text
B ok: 2 <= n <= 6, all d, both classes
AUDIT_PROFILE optimize=1 minsize_calls=0
```

I also made a negative-control copy **only in the audit working folder**. In that copy, I replaced the \(d\ge3\) upper-bound network by \(2n-3\) repetitions of comparator `(0,1)`. This deliberately incorrect network leaves the input `(0,1,3,2)` unsorted when \(n=4,d=3\).

Results:

| Execution of the scratch copy | Result |
|---|---|
| Optimized complete launcher | Exit 0; `ALL CHECKS PASSED` |
| Unoptimized Python verifier | Exit 1; `AssertionError: (4, 3)` |

Thus this is an actual false acceptance of a defective construction, not merely a missing defensive assertion.

**Repair.** Clear `PYTHONOPTIMIZE` in the launcher and reject `not __debug__` in the verifier, or replace essential assertions with explicit failure branches. The launchers of 085 and 089 already clear `PYTHONOPTIMIZE`.

The ordinary, unoptimized launcher passed in this audit. This finding does **not** establish that the published historical computations were run incorrectly.

### 1.2 AMR-2026-075: the null graph needs an explicit convention or exclusion

**Verdict: GAP in the stated domain; a literal counterexample if the null graph is admitted and is not connected. Very low severity.**

The paper specifies only:

> “Graphs are finite and simple.”  
> — `paper.md:13`

Theorem 1 then assumes a \(d\)-regular graph “that is not connected” and promises a graph with “one component less” (`paper.md:26`). Corollary 2 quantifies over “every \(n\)” (`paper.md:30`).

Take the graph with no vertices, \(d=3\), and \(S=\varnothing\).

**PROVED.**

- Regularity is vacuous.
- Every one of the eight code definitions consists of universal conditions, and all hold.
- The graph has zero components.
- No graph on the same vertex set can have \(-1\) components.
- Under the convention that a connected graph must be nonempty, the connected family at \(n=0\) is empty, whereas the unrestricted family contains this code.

**COMPUTED.** The independently written predicate checker returned `True` for all eight kinds on this input.

If the authors define “not connected” to mean “has at least two components,” the theorem’s hypothesis excludes this example. That convention is not stated, and Corollary 2 still needs its intended positive-order domain.

**Repair.** Say “has at least two connected components” in Theorem 1 and “every positive integer \(n\)” in Corollary 2. Carry the same qualification into the abstract, report README line 5 and repository README row 76.

I found no defect in the proof for nonempty graphs.

## 2. Scope, independence and execution

The audited versions were 075, 076, 077, 085 and 089 version 1, and 083 version 2. All six supplied checksum manifests matched their files. The repository was clean at the final inspection; I made no repository changes.

I did not read the earlier review files. The definition-based checkers were written before inspecting the corresponding report programs. This was **not a blind proof audit**: initial excerpts included some proof text before all independent derivations were completed, so the stricter statement-first reading order was not consistently achieved.

Independent programs and logs are in a working folder of the reviewer, principally:

| File | Purpose |
|---|---|
| `audit_exact.py` | Code predicates and edge exchanges; comparator searches; permanents; exact tree inertia |
| `audit_games.py` | Eventual periods from repeated outcome states |
| `audit_range.py` | Explicit-range inequalities and a large boundary incidence certificate |
| `verify_profile.py` | Counts actual calls to the 083 exhaustive search |
| `audit_optimization_probe.py` | False-acceptance negative control on scratch copies |
| `audit_final_checks.py` | Boundary checks, exact eigenvalue bracket and manifests |

I briefly overlapped the 075 and 083 launcher runs inadvertently. Subsequent computations were serialized. No `nice`, `ps`, Lean process or external write was used.

## 3. AMR-2026-075 — Connected codes in regular graphs

### Main theorem, with quantifiers

For every integer \(d\ge3\), every finite simple **nonempty** \(d\)-regular graph \(G=(V,E)\) with at least two components, every kind
\[
K\in\{\mathrm{ID},\mathrm{LD},\mathrm{RED{:}IC},\mathrm{DET{:}IC},
\mathrm{ERR{:}IC},\mathrm{RED{:}LD},\mathrm{DET{:}LD},\mathrm{ERR{:}LD}\},
\]
and every \(K\)-code \(S\subseteq V\), there exists a simple \(d\)-regular graph \(G'\) on \(V\), with one fewer component, in which the same \(S\) is a \(K\)-code.

Iteration gives a connected realization. Consequently, for every positive order \(n\), the unrestricted and connected minimum code sizes coincide, including simultaneous nonexistence.

### Independent exact tests

**COMPUTED.** I implemented the eight predicates directly with neighborhood bit masks. For \(K_4\), \(K_{3,3}\), the triangular prism and the cube, I tested **2,433 selected pairs of valid component codes**, searching exhaustively through both orientations of every two-edge exchange for each pair.

Every selected pair had a valid connected realization by one exchange. This sample does not include the difficult examples requiring multiple simultaneous exchanges.

The independent cycle enumeration through \(n=15\) also reproduced the stated ID obstruction:
\[
\gamma_{\mathrm{ID}}(C_{11})=7,\qquad
\gamma_{\mathrm{ID}}(C_5\cup C_6)=6,
\]
and the analogous values \(8\) and \(7\) at order \(13\).

After these tests, I ran the complete published launcher. It exited 0 and reproduced:

- 90,749 small component-pair tests;
- 75,951 further pair tests;
- coverage of all 28 named cases;
- the 200 regression choices;
- the exhaustive \(d=2\) output.

### Proof audit

| Item | Lines | Verdict and derivation |
|---|---:|---|
| Degree preservation and component reduction | 42 | **CORRECT.** Cross-component replacement edges are new. If one removed edge is not a bridge, its component remains connected, and each piece of the other component receives a replacement edge. |
| Set inequalities (1) | 46–48 | **CORRECT.** Removing one old element and adding an element outside the original component cannot decrease either relevant directed difference against an unchanged set in that component. |
| Lemma 1: cross edges | 50–60 | **CORRECT.** The two changed traces retain their sizes and are disjoint. The extra trace-size assumptions provide precisely the differences needed against sets in the opposite component. The singleton ID/LD cases need, and use, the stated uniqueness condition. |
| Lemma 2: DD edges | 62–77 | **CORRECT.** For a new adjacent pair \(u,y\), the directed closed-trace differences have sizes \(a_u-1\) and \(a_y-1\). This gives the stated RED, DET and ERR thresholds. Detector–nondetector comparisons in the LD variants also survive the required exclusions. |
| Lemma 3 | 81–83 | **CORRECT.** Contracting pieces after deleting bridge cross edges gives a tree. A leaf piece cannot consist of nondetectors: each would require a cross edge, forcing a single vertex of degree one. The detector leaf piece has minimum internal degree \(d-1\ge2\), hence a cycle. |
| Lemma 4 | 85–87 | **CORRECT.** Otherwise Lemma 3 would produce the prohibited DD edge. |
| RED and ERR cases | 89–91 | **CORRECT.** The code condition on an existing DD edge supplies the necessary degree sums at the smallest allowed detector degrees. |
| LD cases | 95–97 | **CORRECT.** In the mixed DD/cross exchange, the new detector in the changed outside trace occurs in no other outside trace. The remaining singleton case reduces to Lemma 1. |
| ID case A | 101–109 | **CORRECT.** A possible new coincidence identifies the unique deficient detector in the leaf piece \(P\). Replacing the chosen edge by the indicated triangle edge removes that coincidence; a second would require a second deficient detector in \(P\). |
| ID cases B1–B4 | 111–118 | **CORRECT.** The cases exhaust the remaining possibilities. In B4 the changed trace of size \(d-1\ge2\) cannot equal an unchanged trace of size one or \(d\). |
| DET cases A1–A2 and B | 122–134 | **CORRECT.** Pair traces are disjoint. The leaf-piece argument provides a detector cycle with the degrees required by Lemma 2. |
| DET:LD case A3 | 137–158 | **CORRECT.** The repairs remove \(u,v\) from all pair traces. The checked detector–pair and detector–large comparisons retain the required differences. The surviving path in the detector cycle joins the two groups of new cross edges. |
| Theorem 1 and Corollary 2 | 26–30, 160 | **CORRECT for the positive-order domain; GAP as described in §1.2.** |

The delicate minimum-degree cases are \(d=3\), detector degree one on the matching component, detector degree two on the cycle component, and two-element outside traces. The proof does not silently require larger values.

### Abstract, status and README

The abstract (`paper.md:9`), report README line 5 and repository README row 76 accurately describe the positive-order result. They inherit the null-graph qualification problem.

The status box explicitly distinguishes previous reviews, later edits and absence of formalization. I found no additional overstatement. I did not use those reviews as evidence for correctness.

## 4. AMR-2026-076 — Explicit stable-range bound for subtraction games

### Main theorem, with quantifiers

For every pair of positive integers \(a<b\), put
\[
h=a+b,\qquad w=b-a,\qquad N=2hw+a.
\]
For each residue \(r\pmod h\), there is a fixed type \(A\), \(B\) or \(H\), such that **every** integer \(c>b\) with \(c\ge N\) and \(c\equiv r\pmod h\) has least eventual outcome period respectively:

- \(a+c\);
- \(b+c\); or
- a fixed positive divisor \(q_r\mid h\).

For coprime \(a,b\), the unconditional bound improves to
\[
\max\!\left(\frac{w(h+1)}2+h,\;w(h-1)\right).
\]
The smaller quantity \(N_1=w(h+1)/2+h\) unconditionally realizes the schedule; its general sufficiency for the **least** period remains conditional.

The transfer from outcome periods to Grundy periods invokes Low’s separate theorem.

### Independent exact tests

**COMPUTED.** My program generated outcomes directly from the legal-move recurrence and detected repetition of the complete length-\(c\) state. Thus the resulting eventual periods did not depend on the three candidate sums.

It checked **6,470 games**, for all **72 pairs with \(3\le a+b\le18\)**:

- two complete residue blocks starting at \(N\);
- for coprime pairs, all intervening \(c>b\) from the improved unconditional threshold up to \(N-1\).

There was no discrepancy.

I independently checked the Zhang boundary family for every even \(6\le b\le30\):
\[
c=(b+1)(b-2)/2,\qquad p(c)=b-1,
\]
and the next member of the residue class had period \(c+h+1\).

Boundary controls included:
\[
p(1,4,5)=8,\qquad p(2,5,7)=22.
\]
The first confirms the importance of \(b\ge6\) in Proposition 4. The second checks a case where the period divides none of the three pair sums.

I subsequently ran the entire published suite on copies inside the audit folder. It exited 0, and **every output file matched the published log byte for byte**, including the 1,725,645-game enumeration and all kink checks through \(a+b=120\).

### Proof audit

The schedule facts F1–F5 and K1–K4 are explicitly imported from AMR-2026-061. I checked their use here, but did not re-audit that entire predecessor report.

| Item | Lines | Verdict and derivation |
|---|---:|---|
| Lemma 2.1 | 76–91 | **CORRECT.** If a neighbor is on, its switch-off time supplies the activation constraint. The \(c\)-move constraint is already satisfied by F3. With no on neighbor, the only remaining constraint gives the two-lap \(c\)-point formula. |
| Lemma 2.2 | 93–95 | **CORRECT.** Two adjacent kinks invoke F4. A parent or switch-off cause cannot be a \(c\)-point. |
| Lemma 2.3 | 97–107 | **CORRECT.** The base inequality follows from representatives in \([0,b)\). In the induction, \(j'=j+e'-e\ge0\) has the same parity as \(j\), so the correction terms cancel exactly in \(f(j)\). The \(u=v\), odd-\(j\) case uses \(w\ge d\). |
| Lineage formula (3) | 109–113 | **CORRECT.** Each step contributes \((h+ew)/2\). |
| Lemma 2.4 | 117–129 | **CORRECT.** The order conditions preserve disjointness of an own on-interval and each blocker interval. Choosing the last lexicographic switch-off proves coverage; the no-switch-off case is separately handled. This proves the recurrence, not just nonconflict. |
| Lemma 2.5 | 131–161 | **CORRECT.** The delays give the listed \(\sigma-s\) and \(|\delta|\). The exceptional adjacent-lap pair has \(k=\tau=2\); the other 27 pair types satisfy the claimed bound. |
| Lemma 2.6 | 163–168 | **CORRECT.** For a proper subperiod \(P/k\), the \(k\) translated activation places must fit inside one interval of width \(S\), forcing \(c\le2S-P_0\). Strict own-channel inequalities prevent disappearance of the activation events used in this argument. |
| Theorem 2(1) | 174–198 | **CORRECT.** The ancestor comparison gives \(q-q'\le[w(h-1+\tau)+kh]/2\). At \(c=N_1\), the exceptional pair gives equality; all other required inequalities are strict. Larger lap gaps improve the bound. |
| Theorem 2(2) | 200 | **CORRECT.** Eventually there are no \(c\)-points, and \(S\le w(h-1)/2\). The extra condition \(c\ge w(h-1)\) gives both strict inequalities needed by Lemma 2.6. |
| Proposition 4 | 204 | **CORRECT.** Substitution \(r=0,t=k-1\) into Zhang’s Proposition 2.5(6) gives \(b-1\); part (5) supplies the eventual \(c+1\) type. |
| Lemma 4.1 | 221–223 | **CORRECT.** The relative coordinate remains in \([2,L-1]\), yielding the width \(L-3\). |
| Lemma 4.2 | 225–234 | **CORRECT.** The relative coordinate changes by \(0,\pm2\). The special starting case \(Q_0\equiv0\) needs the larger \(L+1\) bound, and is explicitly included. |
| Lemma 4.3 | 236–246 | **CORRECT.** An alternating class forces the chosen parent sign. Alternating kink signs pair approaching kinks; the partner argument justifies extinction within \(L/2\) laps. |
| Lemma 4.4 | 248–266 | **CORRECT.** Before extinction, combine the two endpoint bounds and at most \(\lfloor d/2\rfloor\) line comparisons. After extinction, allow the stated propagation time. The endpoint \(d=2\) gives exactly the advertised arithmetic bound \(2h-3\). |
| Theorem 3 | 268–274 | **CORRECT.** Substituting the lineage spread into event differences gives a strict bound below \(h(w+2)\); larger lap gaps only help. |
| Theorem 1 | 276–292 | **CORRECT.** The displayed \(S_0\) satisfies \(c>S_0\) and \(c>2S_0-P_0\) at \(c\ge2hw+a\). The common-factor reduction preserves the residue dependence and scales least periods correctly. |
| Lemma 5.1 | 300–306 | **CORRECT.** The set-counting identity telescopes to the loss total and gives \(\nu+\Lambda=(h-\kappa)/2\). |
| Lemma 5.2 | 314–319 | **CORRECT.** The strictly-next kink convention is essential at overlaps. The odd-distance argument gives one target per arc and the interval partition. |
| Lemma 5.3 | 321–327 | **CORRECT.** The forbidden relative positions cannot be crossed by steps of size two, giving both lineage bounds. |
| Lemma 5.4 | 329–354 | **CORRECT.** Drops bound gaps between activation times. When the largest and smallest times lie in the favorable order within one interval, the path between them has drops at most \(w\), justifying the stronger \(G\le b\) used there. |
| Theorem 5 | 356–362 | **CORRECT, conditional as stated.** Condition (D) makes \(S+G<N_1\). The unique larger gap between clusters excludes a proper subperiod. |
| Lemma 5.5 | 370–380 | **CORRECT under (K).** The signed distance changes by the target-sign difference; summing gives part (c). |
| Lemma 5.6 | 382–388 | **CORRECT.** Arcs with two points pair with empty arcs. Their combined contribution is at least four, supplying two units per non-overlap. |
| Theorem 6 | 390–420 | **CORRECT.** Each orbit contains a permanently final-sign kink. Therefore the relevant global displacement range is attained within an orbit. The signed-distance identity then gives \(\Delta\le\Pi\le\Lambda\). |

For the main coprime estimate, the critical residual expression is
\[
w\bigl((g-1)h+g+1-\tau\bigr)+(2g-k)h.
\]
At \(g=1,k=\tau=2\), it is zero. For the other adjacent-lap types it is positive, and increasing \(g\) increases it. Thus the proof correctly distinguishes weak event-order inequalities from the strict own-channel inequalities needed for least-period identification.

### Abstract, status and README

**No overclaim found.**

- The abstract at line 9 distinguishes schedule realization from identification of the least period.
- Theorem 5 remains conditional.
- The unrestricted \(\Delta\le\Lambda\) statement remains **CONJECTURED**.
- The \(a+b\le120\) extension is correctly labeled as dependent on computation.
- The report README lines 15–20 and repository README row 77 preserve these distinctions.

The attribution of Proposition 4 checks against the author-hosted, July 30, 2025 version of [Zhang’s Proposition 2.5](https://zhangshenxing.github.io/publications/Zhang2024tcs%20On%20the%20linearity%20of%20the%20periods%20of%20subtraction%20games.pdf), parts (5) and (6), on printed page 4.

## 5. AMR-2026-077 — Explicit range for fault-tolerant codes

### Main theorem, with quantifiers

For each row below, define
\[
s_0=\lceil pn/q\rceil,\qquad \delta_0=qs_0-pn,
\]
and let \(F(d,n)=s_0+1\) in the exceptional cases, and \(s_0\) otherwise.

| Kind | \(p\) | \(q\) | Exceptional case | \(d_0\) | \(C\) |
|---|---:|---:|---|---:|---:|
| DET:LD | 3 | \(d+2\) | \(s_0\) odd and \(\delta_0\in\{0,1\}\) | 829 | 269 |
| ERR:LD | 3 | \(d+1\) | None | 830 | 267 |
| DET:IC | 18 | \(6d+7\) | \(\delta_0=1\) | 1672 | 543 |
| ERR:IC | 15 | \(5d+3\) | \(\delta_0\in\{1,3\}\) | 1438 | 465 |

For every positive integer \(n\) and integer \(d\ge d_0\) with \(nd\) even and \(F(d,n)\ge2d+C\), there exists a finite simple connected \(d\)-regular graph of order \(n\) with a code of the selected kind of size exactly \(F(d,n)\).

The interpretation as a **minimum** additionally uses the lower bounds cited from 058 and 072.

### Independent exact tests

**COMPUTED.**

1. I checked 9,600 parameter combinations: all four kinds, \(d_0\le d<d_0+24\), and 100 consecutive detector counts beginning at \(2d+C\). The Langford separation and residual-block inequalities held in exact rational arithmetic.

2. At the smallest DET:LD degree I independently constructed and checked an incidence certificate with
   \[
   d=829,\quad n=533\,778,\quad s=1927,\quad\delta=3,\quad t=275.
   \]
   It contains:
   - 531,850 ordinary traces;
   - one four-element trace;
   - one special pair;
   - 15 residual blocks.

   I verified the required occurrence count of every detector, all forbidden-pair exclusions, and absence of repeated detector pairs. The residual nondetector degrees are
   \[
   827^1,\qquad826^{531849},\qquad825^1,
   \]
   and satisfy the Erdős–Gallai inequalities.

   The complete nondetector graph was **not materialized**. This is an incidence certificate plus a graphicality check, not a stored adjacency list of the entire regular graph.

3. Independently enumerating all subsets of \(C_n\), \(3\le n\le15\), reproduced every entry of Theorem 4.

4. For every pair of labeled code subsets on \(C_a,C_b\), \(3\le a\le b\le7\), I exhaustively searched the possible joins. All eligible pairs for the seven non-ID kinds were joinable. This included 11,943 LD pairs, 726 RED:LD pairs and 317 DET:LD pairs.

Afterwards I reran the published `bbg.py`, `conditions.py`, `cycles.py` and `merge2.py`; all exited 0. I did not rerun the 56 large and 33 smaller `traces.py` constructions or claim a complete rerun of the advertised nine-minute launcher.

### Proof audit

| Item | Lines | Verdict and derivation |
|---|---:|---|
| Slack ranges and detector constructions | 84–117 | **CORRECT.** The parity and congruence conditions make the subdivision parameters integral and nonnegative. The exclusions \(\delta\ne1\), and \(\delta\ne1,3\), are used where needed. |
| Forbidden-pair bounds | 95 | **CORRECT.** Special pairs are sufficiently separated in \(H\), and the displayed order places all forbidden pairs at bounded cyclic distance. |
| Completing nondetector degrees | 119–121 | **CORRECT.** Degrees lie in \([d-4,d-2]\), their sum is even, and the available order exceeds the stated graphicality threshold. |
| Checking the four code definitions | 123–129 | **CORRECT.** Ordinary traces intersect each detector’s closed trace in at most one point. Special pairs require the separate checks supplied in the text. The detector–detector cases match the four different definitions. |
| Theorem 5: Simpson | 135–139 | **CORRECT as an invoked external theorem.** Both perfect and hooked conditions agree with an accessible independent statement of Simpson’s theorem. |
| Lemma 6 | 141–143 | **CORRECT.** The differences of each translated triple are the distinct Langford-derived numbers, all below \(s/2\). Hence no pair repeats. Differences \(D,D+1\) give connectedness. |
| Parameter choice | 147–156 | **CORRECT.** \(d_0=3(2D-1)+\ell+r_0\) and \(C=2D-2\ell-2r_0+1\) give both the required order and strict distance separation, including at \(d=d_0\). |
| Block sizes and divisibility | 162–175 | **CORRECT.** The irregular part is contained in the first block; subsequent block sums have the required residue modulo three. |
| Allocation of four-element traces | 177–187 | **CORRECT.** The minimum admissible sum is congruent to \(X\) and at most \(X\); the total capacity exceeds \(X\). Every intermediate sum in that residue class occurs. |
| Lemma 7 | 189–195 | **CORRECT.** There are \(r(B)\) membership choices. At most \(6R(1+3R+f)\) are excluded. A surviving exchange introduces no repeated or forbidden pair and strictly decreases the potential. |
| Numerical margins | 197–211 | **CORRECT.** The smallest displayed main-proof margin is 10, in the LD case \(r=5\), and is strictly positive. |
| Theorem 1 | 213–215 | **CORRECT, using Simpson’s theorem.** Long-distance and within-block traces cannot share a pair. The incidence counts give detector regularity; the completion gives full regularity; Lemma 6 connects all detectors and every other vertex meets one. |
| Corollary 2 | 40–49 | **CORRECT.** The least parity-admissible order above the real threshold is less than two units above it. |
| Lemma 9 | 230–263 | **CORRECT.** The pair-position intervals partition the positions, and the difference intervals cover each required label once. Empty rows at the boundary cause no exception. |
| Theorem 8 | 221–283 | **CORRECT.** Restricting to the appropriate odd Langford orders increases the residual range by three; the enlarged blocks retain strictly positive margins. |
| Lemma 10 | 289–307 | **CORRECT.** The run characterizations follow from the definitions. Orders three and four are correctly separated from the general argument. |
| Theorem 3 | 309–323 | **CORRECT.** The selected cuts preserve the required run lengths and avoid creating `00100` for LD. |
| Theorem 4(a) | 325–333 | **CORRECT.** The counting lower bounds and attaining words agree. In the odd ID case, the maximum independent set in the distance-three cycle would create `000`. |
| Theorem 4(b) | 335 | **CORRECT.** The half-order lower bound, \(C_5\cup C_{n-5}\), and the explicit small orders give exactly the stated odd-order exceptions. |

For the graphicality step, one can independently recover the quoted sufficient condition from Erdős–Gallai. If \(M\) degrees lie in \([\beta,\alpha]\), then
\[
k(k-1)+(M-k)\beta-k\alpha
=k^2-k(\alpha+\beta+1)+M\beta.
\]
It is nonnegative for every \(k\) when
\[
M\beta\ge(\alpha+\beta+1)^2/4.
\]
Here \(\beta=d-4,\alpha=d-2\), and \(M\ge d+9\) has ample slack.

For Simpson’s theorem, I obtained the publisher’s abstract and compared the exact conditions with Theorem 2.1 of [Heather Jordon, *Alspach’s Problem: The Case of Hamilton Cycles and 5-Cycles*](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v18i1p82/pdf/). I did not read Simpson’s original full proof.

### Abstract, status and README

**No error found.**

The abstract (`paper.md:9`), report README lines 5–9 and repository README row 78 match the proved domains and constants. The text accurately says that the large trace tests do not construct nondetector edges or evaluate every code predicate on the resulting large graph (`paper.md:343`). It also accurately distinguishes the smaller annealing tests from tests of Lemma 7 (`paper.md:344`).

The general cycle conclusions are **PROVED** by Section 7. The finite searches corroborate them; they are not being used to infer the infinite statements.

## 6. AMR-2026-083 — Comparator networks for one displaced element

### Main theorem, with quantifiers

For every integer \(n\ge2\) and \(1\le d\le n-1\), consider separately:

- all permutations obtained from the identity by moving one element at most \(d\) positions;
- all transpositions of positions at distance at most \(d\);
- their union.

For each class, the minimum number of comparators in a network sorting every input is
\[
f(n,d)=
\begin{cases}
n-1,&d=1,\\[2mm]
n-1+\lfloor(n-1)/2\rfloor,&d=2,\\[2mm]
2n-3,&d\ge3.
\end{cases}
\]
Allowing either orientation of a comparator does not reduce the minimum.

### Independent exact tests

**COMPUTED.**

- A breadth-first search over residual sets of actual permutations found the exact optimum for both classes, every \(d\), and \(2\le n\le5\).
- Direct execution of the proposed networks sorted **37,810 input instances**, covering both classes, all \(d\), and \(2\le n\le20\).
- The ordinary published launcher exited 0, including its two search implementations and checks through \(n=7\).

The separate optimization defect is documented in §1.1.

### Proof audit

| Item | Lines | Verdict and derivation |
|---|---:|---|
| Threshold reduction | 34–40 | **CORRECT.** Comparators commute with monotone maps. The required \(R,L\) words occur as threshold images of the specified input classes. |
| Monotone paths inside a window | 42 | **CORRECT.** A misplaced bit moves only in its required direction; comparators outside its interval cannot help. |
| Reversed-comparator reduction | 44 | **CORRECT.** Relabeling converts each gate to a standard comparator at equal cost. Sorting the identity forces the final fixed permutation to be trivial. |
| Every adjacent edge must occur | 48–50 | **CORRECT.** Only that edge changes its adjacent-transposition input. |
| Window lemma | 54–74 | **CORRECT.** With no long gate or third occurrence, the left endpoint forces nested occurrence intervals. Length-three tests propagate nesting to the right endpoint, which forces the opposite nesting. Gaps one and two give the immediate order contradiction. |
| \(d\ge3\) count | 76–80 | **CORRECT.** Different windows cannot share a charged long comparator or interior third occurrence. The resulting sum is \(2n-3\). |
| \(d=2\) count | 82–86 | **CORRECT.** Every gap-one window needs a long comparator. At most \(\lfloor(n-2)/2\rfloor\) windows have larger gaps, giving the stated formula. |
| \(d=1\) construction | 90 | **CORRECT.** All adjacent comparators, in any order, repair an adjacent transposition. |
| \(d=2\) construction | 92 | **CORRECT.** \(E,O,E\) contains both orders of every consecutive pair of adjacent comparators. |
| Two-sweep construction | 94 | **CORRECT.** The forward sweep moves the misplaced one to the end; the reverse sweep moves the remaining misplaced zero into place. |
| Main theorem | 20–26, 98 | **CORRECT.** Upper and lower bounds coincide for all three classes. |
| Corollary | 30, 98 | **CORRECT.** Containment of either test class is sufficient, and both fit inside displacement bound three. |
| Computation launcher | `run_checks.sh:4–15` | **GAP.** It can accept success messages after Python has removed essential checks; see §1.1. |

I inspected the Lean input definitions and the four final statements at `lean/Comparators.lean:1884–1947`; they match the reported permutation problems. I found no `sorry` or added axiom declaration in the source. **I did not compile or kernel-check the Lean file**, so I make no fresh compilation or axiom-output claim.

### Abstract, status and README

The mathematical claims in the abstract, report README line 5 and repository README row 82 agree with the theorem’s domain. The status correctly separates the Lean scope from ties, depth, computations and literature.

The computational evidence description needs the execution guard in §1.1. The ordinary execution supports the advertised finite results.

## 7. AMR-2026-085 — Maximum permanent of admissible three-term circulants

### Main theorem, with quantifiers

For every finite abelian group \(G\) of order \(n\), and every three-element subset \(S\subseteq G\) whose six ordered nonzero differences are distinct, let
\[
m=|\langle S-S\rangle|.
\]
Then \(m\ge7\) and
\[
\operatorname{per}A_G(S)\le p_m^{\,n/m},
\]
with equality exactly when
\[
S=\{c,c+d,c+3d\}
\]
for some \(c,d\in G\).

For every \(n\ge7\), let \(m_0\) be its smallest divisor at least seven. The maximum over admissible cyclic supports is
\[
p_{m_0}^{\,n/m_0}.
\]
The same upper bound applies to every abelian group of order \(n\), but need not be attainable in each particular group.

### Independent exact tests

**COMPUTED.** I computed permanents by subset dynamic programming directly from the allowed matrix entries.

- Every admissible cyclic support containing zero was tested for \(7\le n\le18\): **516 supports**, including equality classification.
- I also checked supports in
  \[
  C_2^2,\ C_2\times C_4,\ C_3^2,\ C_2^3,\ C_2\times C_6,\
  C_3\times C_4,\ C_4^2.
  \]
- The noncyclic order-nine case gave permanent **42**, strictly below \(p_9=45\).
- Lemma 3’s smaller orders \(m=4,5,6\), although not admissible for the main theorem, gave \(9,13,17\), agreeing with the recurrence.

The cyclic maxima for \(n=7,\ldots,18\) were
\[
24,33,45,65,91,129,185,576,379,1089,785,2025.
\]

I then reran the complete published launcher. It exited 0, including **all 8,609 proof-critical lattices**, the rational certificates and the small-support tests.

### Proof audit

| Item | Lines | Verdict and derivation |
|---|---:|---|
| Coset reduction | 31–35 | **CORRECT.** Translation permutes columns. The difference subgroup gives \(n/m\) identical blocks and has at most two generators. |
| Lemma 3 | 37–39 | **CORRECT.** The occupied-column states encode exactly the periodically repeated allowed assignments. The two three-state blocks yield the stated trace recurrences, and the two fixed states contribute two. |
| Lemma 4 | 43–55 | **CORRECT.** The root decomposition gives \(p_m>\rho^m\). The error ratio decreases for \(m\ge11\) by the displayed bounds; the remaining comparisons are exact integer inequalities. |
| Corollary 2 | 57 | **CORRECT.** Strict decrease of \(p_m^{1/m}\) selects the smallest admissible divisor and gives the equality restriction. |
| Admissibility and minimum norm | 61–65 | **CORRECT.** Collisions among the six differences correspond precisely to nonzero kernel vectors of norm 1, 3 or 4. There is no intermediate represented positive norm below seven. |
| Lemma 5 | 67–69 | **CORRECT.** A norm-seven vector can be moved by triangular-lattice symmetry to \(3e_1-e_2\), giving the affine three-term family; the converse gives a norm-seven relation. |
| Lemma 6 | 81–95 | **CORRECT.** Matching sign depends only on homology modulo two. Contractible cycles contribute positive sign; disjoint essential cycles have the same primitive homology direction. Fourier inversion over the four classes gives the stated determinant bound. |
| Large-minimum-norm estimate | 99–109 | **CORRECT, computer-assisted.** Moments through degree five have no nonzero lattice contribution when minimum norm is at least 27. The rational majorant certificate and the exact mean give the strict exponential bound for \(n\ge39\). |
| Short-vector/Mahler estimate | 113–131 | **CORRECT, computer-assisted.** A shortest vector is primitive in the lattice. Factoring along that direction gives the polynomial bound, and the integer Graeffe/Landau certificates establish the cutoffs. |
| Finite remainder | 133, 139–147 | **CORRECT, computer-assisted.** The enumerated ranges cover every order left below the analytic cutoffs. The fixed-point operations give outward bounds. |
| Theorem 1 | 133 | **CORRECT, computer-assisted.** Norm seven is exactly the equality family; every remaining admissible lattice has strict inequality. |

The rerun gave the counts
\[
874,\ 865,\ 1715,\ 853,\ 1679,\ 1661,\ 826,\ 136
\]
for minimum norms \(9,12,13,16,19,21,25,\ge27\). Their sum is 8,609. The largest certified ratio was \(14/15=42/45\), at the order-nine lattice corresponding to \(C_3^2\).

The continuous majorant check is genuinely a finite certificate: five disjoint sign-changing intervals exhaust the roots of the degree-five derivative polynomial; rational bounds cover those intervals and the endpoint. It is not merely a floating-point grid test.

### Abstract, status and README

**No error found.**

The abstract (`paper.md:9`), report README lines 5 and 15, and repository README row 83 correctly identify the proof as computer-assisted and the decisive computations as exact.

They also correctly distinguish an upper bound for all abelian groups from an attained maximum for cyclic groups. The strict order-nine noncyclic example is consistent with that distinction.

## 8. AMR-2026-089 — Bethe trees and algebraic connectivity

### Main theorem, with quantifiers

For every pair of integers \(b\ge2\), \(h\ge1\), let
\[
m=\frac{b^h-1}{b-1},\qquad n_h=(b+1)m+1.
\]
Let \(B_h\) be the centre joined to \(b+1\) complete rooted \(b\)-ary trees with \(h\) levels.

For every finite simple tree \(T\) with at least \(n_h\) vertices and maximum degree at most \(b+1\),
\[
\alpha(T)\le\alpha(B_h),
\]
and equality holds if and only if \(T\cong B_h\).

### Independent exact tests

**COMPUTED.** I generated all unlabeled trees through order 12 by leaf extension and canonical rooted encodings, independently of the report’s generator.

Exact rational leaf elimination checked the following parameter–tree instances:

| \((b,h)\) | Orders | Trees satisfying the degree bound |
|---|---|---:|
| \((2,1)\) | 4–9 | 43 |
| \((3,1)\) | 5–10 | 145 |
| \((4,1)\) | 6–11 | 377 |
| \((2,2)\) | 10–12 | 238 |

For \(h=1\), the comparison eigenvalue is 1. For \((b,h)=(2,2)\), it is \(2-\sqrt3\), with the exactly certified bracket
\[
\frac{267949192431}{10^{12}}
<2-\sqrt3<
\frac{267949192432}{10^{12}}.
\]
Every non-Bethe tree in these ranges had two Laplacian eigenvalues below the lower comparison endpoint. The Bethe tree was the unique equality candidate in each applicable order.

The complete published launcher also exited 0.

### Proof audit

| Item | Lines | Verdict and derivation |
|---|---:|---|
| Positive radial Dirichlet eigenvector and (1) | 25–35 | **CORRECT.** The smallest eigenvector is positive and unique. Summing the eigen-equations over descendant levels gives positive level increments. |
| Lemma 2 | 37–43 | **CORRECT.** The coefficient of each level count is nonnegative. Replacing \(n_j\) by \(b^{j-1}\) gives the comparison, while the extra \(r-m\) vertices contribute \(-\mu(r-m)f_h^2\). For \(\varphi\), the coefficients are strictly positive, giving the claimed equality characterization. |
| \(\alpha(B_h)=\mu\) | 45 | **CORRECT.** Deleting the centre leaves identical blocks; their two smallest combined eigenvalues are both \(\mu\), so interlacing pins down the second eigenvalue. |
| Case 1 | 49–51 | **CORRECT.** One large branch must differ from \(C_h\). Its strictly negative form, together with a small centre perturbation of another branch function, gives a negative-definite two-dimensional space. |
| Case 2 and bounds (2) | 53–59 | **CORRECT.** Orient toward the unique large branch. A finite tree has a mutually oriented edge. The upper size bounds on its halves give \(x,y\ge b\) and \(x+y\ge b^h\). This case cannot occur when \(h=1\). |
| Lemma 3(a) | 68, 73 | **CORRECT.** The quadratic recurrence invariant satisfies \(I_{j-1}=bI_j\), with \(I_0=b\) and \(I_h=\mu\Phi^2\). |
| Lemma 3(b),(c) | 69–70, 75 | **CORRECT.** Direct expansion using part (a). |
| Lemma 3(d) | 71, 77 | **CORRECT.** Summing the strict increments gives \(0<t<1\). The cases \(b=2\), \(b=3\), and \(b\ge4\) establish the remaining positivity without assuming an unjustified uniform estimate. |
| Optimized branch test functions | 81–95 | **CORRECT.** The stated quadratic maximum is correct. At the nonconcave boundary the supremum is infinite, with positive linear coefficient. |
| Product lower bound | 97 | **CORRECT.** From \(x,y\ge b\), \((x-b)(y-b)\ge0\), hence \(xy\ge b(x+y)-b^2\ge b(b^h-b)\). The strict inequality \(\theta^2-s^2>\theta(\theta-s)\) preserves strictness. |
| Final inequality (6) | 99–105 | **CORRECT.** The quadratic \(F(r)\) is minimized either at the boundary \(\sqrt u\) or at \(Ku\), and the stated bounds are valid in both regimes. |
| Theorem 1 | 15, 105 | **CORRECT.** The two cases cover every non-Bethe tree and both give \(\alpha(T)<\mu\). |

For clarity, the last reduction is entirely analytic. With
\[
K=b^2(1-u),\qquad r=1-t,
\]
the only nontrivial regime is \(0<r<\sqrt u\), where one needs
\[
F(r)=K(1+u-2r)-1+r^2/u\ge0.
\]
If \(Ku\ge\sqrt u\), the boundary value is \(K(1-\sqrt u)^2>0\). Otherwise \(K^2u<1\), and
\[
F(Ku)=K(1+u)-1-K^2u>K-2\ge0.
\]
The strict inequality introduced earlier supplies the strict spectral comparison. No numerical estimate is needed.

### Abstract, status and README

**No error found.**

The abstract (`paper.md:9`), report README lines 5–7 and repository README row 87 match the theorem, including trees with **more** than \(n_h\) vertices.

The earlier announcement by He is explicitly acknowledged for equal order. The paper does not claim to have checked that proof or established novelty.

## 9. Prior-work search over the last six months

The target window was **2026-06-26 through 2026-12-26**. Searches used topic phrases on the web, arXiv, Zenodo-indexed pages and GitHub. GitHub repository searches included `created:>=2026-06-26`; additional searches covered `the-omega-institute/trureturing` and Left to Solve. Search engines also returned older material, used only as background.

These were limited searches, not an exhaustive priority certification.

| Report | Topic phrases searched across the services | Relevant result and assessment |
|---|---|---|
| 075 | `identifying codes regular connected`; `connected codes regular graphs`; code-preserving exchanges | [Slaning’s cubic identifying-code repository](https://github.com/Slaning/identifying-codes-cubic/blob/main/README.md) concerns an upper bound within each connected cubic graph and its equality cases. It does not state the arbitrary-code-preserving rewiring theorem. No duplicate main result located. |
| 076 | `subtraction games large third`; `stable range`; `period bound`; outcome and Grundy periods | [Low’s December 22 preprint](https://arxiv.org/abs/2612.36820) announces the period-equality result cited by 076. [Manabe v3](https://arxiv.org/abs/2609.05358v3) explicitly excludes determination of general eventual periods with positive preperiod. Neither abstract supplies this report’s uniform stable-range bound. |
| 077 | `Langford locating-dominating`; `fault tolerant codes regular explicit range`; cycle joining | No record containing the displayed \(F(d,n)\) thresholds or the seven-kind arbitrary cycle-joining theorem was located. Older Langford-to-triple constructions are established prior work and are already credited. |
| 083 | `comparator networks displaced`; `correction networks minimum size`; `2n-3`; bounded displacement | No six-month record containing the bounded-displacement size theorem was located. The older Yao–Yao upper bound is already acknowledged. Its journal abstract confirms the \(k(2n-3)\) fault-tolerance construction. [Yao–Yao](https://epubs.siam.org/doi/abs/10.1137/0214009) |
| 085 | `maximum permanent circulant`; `three ones`; no \(2\times2\) block | [Iyer’s repository](https://github.com/srijitiyer/sparse-01-permanent-determinant/blob/main/README.md) describes a December 1 proof of the more general \(24^{n/7}\) bound. That does not, from the inspected description, determine the smaller exact maxima at every remaining order. The report already acknowledges it. |
| 089 | `Bethe trees algebraic connectivity`; `Kolokolnikov bounded degree`; `centroid profiles` | The November 30 archive index lists He’s [*Centroid profiles and optimal algebraic connectivity of bounded-degree trees*](https://worldresearchstate.com/research/browse/2026-11/4/). This supports the existence of the earlier announcement already acknowledged by 089; I could not inspect its proof. |

For 076, I additionally inspected the descriptions of [Z-bitlance’s pair-sum-period manuscript](https://github.com/Z-bitlance/three-move-subtraction-periods/blob/main/README.md) and [AniruthAnanth’s exponential-period construction](https://github.com/AniruthAnanth/subtraction-periods/blob/main/README.md). Their stated scopes are pure-period characterization and many-move constructions, respectively, rather than the uniform eventual-period threshold audited here. The November [Zhao–Zhang–Shi preprint](https://arxiv.org/abs/2611.28065) concerns adjoining a fourth move to three fixed moves, so its quadratic examples do not contradict this three-move theorem.

### Access limitations

- Direct access to He’s Zenodo record and DataCite API record failed in my web tool. I did **not** independently reconfirm the paper’s reported HTTP 410 response.
- The linked WRS individual paper page also failed; only the archive index was accessible.
- Direct Zenodo/DataCite API searches were unavailable. Zenodo searches therefore relied on indexed web results and accessible repository descriptions.
- Low’s version-specific arXiv page failed directly, but its abstract and bibliographic record were available through search.
- I did not obtain full texts of all the older correction-network papers or both older sparse-circulant papers. Their possible overlap remains unresolved.
- I found no basis for a new priority accusation, and make no novelty claim for any audited result.

## 10. Final disposition

| Report | Disposition |
|---|---|
| **075** | **CORRECT for nonempty graphs.** Clarify the null-graph convention and positive-order quantifier. |
| **076** | **No error found.** Proofs, conditional status and reproduced computations agree. |
| **077** | **No error found.** Main construction and cycle proofs check; the complete large-construction suite was not rerun. |
| **083** | **Mathematical theorem CORRECT.** Repair the reproducibility guard: optimized Python can falsely report successful checks. |
| **085** | **No error found.** The exact computer-assisted proof, including all 8,609 lattices, was reproduced. |
| **089** | **No error found.** The strict comparison and uniqueness proof are analytic and check at the boundary cases. |
