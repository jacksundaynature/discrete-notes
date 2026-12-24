# ANS-625 — Review of NOTE29

**Verdict:** Theorem 1, the diagonal-edge connectivity theorem, Lemma 3 in every stated range, and Lemma 4(a)–(c) are **PROVED**. The whole-row arc omission identified in the previous review is repaired.

The principal numerical claims are independently reproduced. There is one qualification: §7, line 132, correctly identifies the remaining **unclassified signs**, but does not by itself give a complete reduction of condition (★).

All line references below refer to the frozen `NOTE29.md`.

| Item | Verdict |
|---|---|
| Facts (F1)–(F5), lines 28–32 | **PROVED** |
| Lifted update rules and graph, lines 38–46 | **PROVED** |
| Connectivity steps (1), (1′), including whole-row arcs | **PROVED** |
| Step (2), including exceptional diagonal edges | **PROVED** |
| Steps (3)–(4), under (★) | **PROVED** |
| Theorem 1, lines 91–99 | **PROVED** |
| Lemma 3(i)–(iv), lines 103–106 | **PROVED** |
| Lemma 4(a)–(c), lines 108–119 | **PROVED** |
| Remaining-type statement, line 132 | **PROVED as sign-classification bookkeeping; GAP if intended as a sufficient reduction of (★)** |
| Reported finite computations and both stated testing weaknesses | **Reproduced**, with the precise horizons below |

## 1. Preliminary facts and the lifted graph

**PROVED — lines 28–44.**

Facts (F1)–(F3) follow from the cited NOTE24 results. For (F2), when neither \(x\) nor \(x\ominus1\) is a kink:

- If \(x\in Y\), then \(x+r\in F_t\), so \(x+r\notin Y'\).
- Otherwise \(x\ominus1,x\oplus1\in Y\), making \(x+r\) a free singleton component, which maximality forces into \(Y'\).

For (F4), the second kink of an adjacent pair is an image with sign \(-\). If it belonged to an overlap, overlap ancestry would instead make it an image of a surviving equal-sign overlap, whose sign is \(+\). This is the required contradiction.

For (F5), a negative overlap cannot start at either member of an adjacent pair: the first member has sign \(+\), and the second is excluded by (F4). Its source is therefore isolated. NOTE24 then forces its target to be the first member of a pair.

Checkerboard complementation gives the stated wall orientation and rules (W0)–(W3). In particular,
\[
S'(n,j)\in\{S(n-1,j),S(n,j)\},
\]
and likewise for \(R\). This proves (V); together with wall orientation it also proves (I), (V′), and (A).

The finite quotient graph on the disagreement support has exactly these edges:
\[
\begin{aligned}
x&\sim x+a,\\
x&\sim x+r &&\text{if }1_Y(x)\ne1_Y(x+r),\\
x&\sim x+r+a &&\text{if }1_Y(x)=1_Y(x+r+a),
\end{aligned}
\]
provided both endpoints belong to the support. The parity conditions explain the different vertical and diagonal tests.

The component count must include both \(P\) and \(M\), allowing odd lattice translations to exchange them. Lines 46 and 87 provide this interpretation.

## 2. Connectivity under overlaps

### Steps (1) and (1′), including whole-row arcs

**PROVED — lines 62–64.**

For a singleton, all contributed points are identical or vertically adjacent. For a two-point arc, a nonempty \(T_2\) forces both corresponding row-\(n\) points into \(P'\), by (V′), connecting every \(T_1\)-point.

For a finite arc of length at least three, (I) supplies a connected interval above its interior. Every \(T_2\)-point attaches to that interval, directly or through the neighboring point supplied by (V′).

For an entire horizontal row \(J=\mathbb Z\), every point is an interior point. Consequently,
\[
\{(n+1,j):j\in\mathbb Z\}\subseteq T_1(J).
\]
This is one connected horizontal line, and every \(T_2\)-point attaches vertically. Thus the whole-row case is fully covered.

Step (1′) correctly uses the chosen diagonal orientation: the surviving left endpoint attaches to the first interior point above and to its right. The short-arc cases also hold.

### Step (2): ordinary and exceptional diagonal edges

**PROVED — lines 66–71.**

A diagonal edge with a \(P\)-corner can be replaced by horizontal and vertical edges. For a diagonal edge without either corner, the endpoint-wall argument in line 68 correctly identifies an overlap of one field.

The ordinary case gives the two adjacent \(P'\)-points claimed in line 69. Step (1′) then connects the upper endpoint to its arc image whenever that image is nonempty.

The exceptional case deserves an explicit justification because the numerical experiment does not exercise it. Assume the wall is an \(S\)-wall and write the upper endpoint as
\[
q=(n+1,j+1).
\]

1. The additional wall at \((j+1,j+2)\) makes its old arc the singleton \(\{q\}\).
2. Rule (W3) gives
   \[
   S'(n+2,j+1)=0,
   \]
   so \(T_1=\varnothing\).
3. Since \(S(n,j+1)=0\), there is no lower vertical \(P\)-neighbor, and \(T_2=\varnothing\).
4. There is no upper vertical \(P\)-neighbor either: together with \(q\in P\), such a neighbor would force \((n+2,j+1)\in P'\) by (V), contradicting item 2.
5. An upper diagonal neighbor would create another cornerless diagonal. Its overlap would start at the second kink of the upper adjacent pair, contrary to (F4).
6. The exceptional update also gives
   \[
   S'(n+1,j+1)=0,
   \]
   so the singleton contributes no same-row \(P'\)-point.

Thus this arc is genuinely a leaf and contributes no required image points. Removing these leaves does not disconnect the remaining arcs. This proves the exceptional branch without relying on its occurrence in computed trajectories.

### Steps (3) and (4)

**PROVED under (★) — lines 73–87.**

The lower disagreement type \((S,R)=(0,1)\) cannot produce an upper \(P'\)-point: doing so would require walls of both fields incident at a vertex where their required parities conflict.

After duality, the remaining lower type is \((0,0)\). The split according to \(R(n-1,k)\), followed by the four overlap possibilities in (3b), is exhaustive.

The important final subcase is correctly excluded in line 84. If both fields overlap, both have the next wall, and their overlap choices differ, their underlying kink coordinates are \(x\) and \(x+1\). Both are X-type, and their signs differ. This is precisely forbidden by (★).

The assembly in step (4) is also valid:

- Nonempty \(T_1\cup T_2\) sets attach as established earlier.
- If this set is empty, (I) forces the arc to have at most two points; its additional same-row points are connected.
- Exceptional singleton leaves contribute no such points.
- Every new component is reached by step (3).

The construction commutes with lattice translation, including the exchange of \(P\) and \(M\). Hence
\[
\boxed{\kappa^+_{t+1}\le\kappa^+_t}.
\]

## 3. Theorem 1

**PROVED — lines 91–99.**

The identity
\[
E(x)+E(x+a)=1_K(x)-1_K(x+1)
\]
is correct. Independence implies that two nonzero terms on the left have opposite signs.

Initially, the right side changes at exactly the two boundaries of the consecutive interval \(K_0\). Both boundary positions lie in one \(a\)-cycle because
\[
\gcd(a,b)\mid\delta.
\]
On the other cycles, a pair of consecutive ordinary residues in \(K_0\) supplies a zero of \(E\), and the identity propagates zero throughout that cycle. On the exceptional cycle, the support is one nonempty proper arc. Therefore
\[
\kappa^+(D_0)=1.
\]

At a stationary row, an overlap is impossible: NOTE24 forces one of \(x+r,x+r+a\) into \(Y'=Y\), whereas an overlap would make both absent. Every remaining diagonal edge can consequently be replaced by horizontal and vertical edges.

Put
\[
e=\gcd(h,r+sa).
\]
Stationary kink transport permutes \(K\) by translation through \(r+sa\), so \(K+e=K\). NOTE24 ensures that every \(a\)-cycle contains a kink. Alternation between kinks then reconstructs \(Y\) uniquely, giving \(Y+e=Y\), hence
\[
q\mid e.
\]

Also \(\gcd(a,e)=1\). Modulo \(e\), horizontal and vertical edges both become edges of the single \(a\)-cycle, since \(r\equiv-sa\pmod e\). The projected disagreement support is therefore empty, full, or a proper arc.

The empty case makes \(Y\) constant. The full case makes the right side of the displayed identity zero everywhere, so \(K\) is invariant under translation by \(1\), hence empty or full. All these possibilities are excluded.

Thus the projected support is a nonempty proper arc. Translation by \(q\) preserves it, and such an arc has trivial translation stabilizer. Therefore \(e\mid q\), proving
\[
\boxed{q=\gcd(h,r+sa)}.
\]

For sufficiently large \(c\equiv r\pmod h\), NOTE24 identifies this with the game period. It is the gcd of \(a+b\) and the relevant one of \(a+c,b+c\). Those two sums already force the stated gcd-of-divisible-sums conclusion.

## 4. Lemma 3: the proved ranges of (★)

**PROVED — lines 103–106.**

**(i) Inner residues.** There are no overlaps, so there are no X-types. Condition (★) is vacuous.

**(ii) \(r=0\).** Every kink overlaps itself. Initially all kinks are isolated, so NOTE24 gives sign \(+\). The row translates by \(a\), preserving this situation indefinitely. Adjacent kink pairs never arise, so X-types are again absent.

**(iv) \(2a<b<3a\), \(1\le r\le b-2a\).** Write
\[
b=2a+m,\qquad \delta=a-m.
\]
For \(r<\delta\), an initial kink is \(x=b-a+j\), \(0\le j<\delta\).

If \(j+r<\delta\), it is an isolated overlap and has sign \(+\). Otherwise,
\[
x+r=2a+(j+r-\delta),
\qquad
0\le j+r-\delta<r\le m,
\]
so \(x+r\in[2a,b)\subset Y_0\), again giving sign \(+\).

Thus every kink has sign \(+\), and
\[
Y_1=Y_0+r+a.
\]
This translation preserves isolation and the relevant membership tests. The same argument repeats at every lap. No adjacent kink pair, hence no X-type, appears. The remaining values \(r\ge\delta\) are covered by (i).

**(iii) \(b\ge3a\).** Lemma 4(b), verified next, applies to every X-type because \(\kappa_0<b\) implies
\[
\kappa_0+3a-b<b.
\]
All X-types have sign \(+\), proving (★).

## 5. Lemma 4 and the residual statement

### Ancestry and timing criterion

**PROVED — lines 108–113.**

An X-type source is isolated by (F4). Backward overlap ancestry gives
\[
x_u=x-(t-u)(r+a),\qquad \kappa_u=x_u+r,
\]
with both ancestral kinks surviving, isolated, and of sign \(+\) for \(u<t\).

The cited NOTE24 timing identity yields
\[
A_t=x_0+(t-1)a,\qquad B_0=x_0+a-b.
\]

At lap \(t+1\), the competing birth times are
\[
x_0+ta
\quad\text{for }v=x+r,
\qquad
B_{t-1}
\quad\text{for }v+a.
\]
The source and neighbor conditions in lines 111–112 justify these candidates. Their residues differ, so equality is impossible. The earlier birth persists and blocks the other. Therefore
\[
\boxed{s_t(x)=-1\iff B_{t-1}<x_0+ta}.
\]

### Lemma 4(b)

**PROVED — lines 115–117.**

The hypothesis gives \(\kappa_0\oplus2,\kappa_0\oplus4\in Y_0\), so the next initial kink after \(\kappa_0\) is at distance at least five. A surviving kink gap decreases by at most two per lap. Reaching the adjacent pair at lap \(t\) therefore requires \(t\ge2\).

The disappearance of \(x_1\oplus3\) gives
\[
B_1\ge x_0+3a.
\]
For subsequent laps,
\[
B_u\ge B_{u-1}+a.
\]
Consequently,
\[
B_{t-1}\ge x_0+(t+1)a>x_0+ta,
\]
and part (a) gives sign \(+\).

### Lemma 4(c)

**PROVED — line 119.**

Under its hypothesis, the competing birth is unobstructed as soon as the hand-\(a\) source disappears. The hand-\(b\) source stays zero; the hand-\(c\) source is already zero before the required time. Thus
\[
B_{u+1}=B_u+a.
\]
It follows that
\[
B_{t-1}=x_0+ta-b<x_0+ta,
\]
and part (a) gives sign \(-\). For \(t=1\), the hypothesis is empty and the same calculation uses \(B_0\).

### Qualification to §7, line 132

The sentence identifying the remaining X-types is **correct as a statement about unclassified individual signs**.

However, let \(A_t\) be the X-types covered by (b), \(C_t\) those covered by (c), and \(U_t\) the remaining X-types. Lemma 4 proves
\[
s=+\text{ on }A_t,\qquad s=-\text{ on }C_t.
\]
It does not itself prove that an \(A_t\)-type and a \(C_t\)-type cannot be adjacent.

Therefore a complete reduction of (★) must still address:

1. Adjacent pairs with one endpoint in \(A_t\) and the other in \(C_t\).
2. Adjacent pairs meeting \(U_t\).

**GAP if line 132 is intended to eliminate the first obligation.** No counterexample was found, but numerical absence is not a proof.

A precise replacement is:

> Lemma 4 classifies every X-type except those failing both (b) and (c). To establish (★), one must additionally exclude adjacency between the known positive and known negative classes and handle pairs meeting the unclassified class.

This qualification does not affect Theorem 1 or any range asserted in Lemma 3.

## 6. Independent numerical verification

The verifier was written separately from the supplied programs and imports none of them. Rows were computed directly from
\[
z(n)=1
\iff
z(n-a)=z(n-b)=z(n-c)=0,
\]
with unavailable moves omitted. All **20 manifest entries** matched their recorded SHA-256 values.

### Main experiments

| Experiment | Independently reproduced result |
|---|---:|
| `steps29` range, \(h\le30\) | 91,045 transitions |
| Edge / inner transitions | 21,329 / 69,716 |
| Component-image failures | 0 |
| New-component coverage failures | 0 |
| (V) instances, edge / inner | 73,203 / 164,106 |
| Cornerless diagonal edges | 53 |
| Ordinary / exceptional among those edges | 53 / 0 |
| No-diagonal control: failing edge transitions | 35 |
| Right-endpoint control failures | 0 |
| Edge triples, \(h\le110\), including noncoprime triples | 48,332 |
| X-type occurrences | 32,582 |
| Negative / positive X-types | 27,638 / 4,944 |
| Adjacent X-type pairs | 14,355 |
| Failures of (★) | 0 |
| Ordered distinct X-type pairs at any displacement | 54,596 |
| Unequal signs among those pairs | 0 |

The step experiment uses
\[
T=\min(h+8,30),\qquad c=(T+4)h+r,
\]
and tests transitions \(t=0,\ldots,T-1\).

**Horizon clarification:** `star2.c` computes rows through \(Y_{14}\), but tests X-type signs at
\[
1\le t\le13.
\]
Thus “through lap 14” should not be read as testing the signs at \(t=14\).

### Other reported counts

Using \(T=\min(h+8,40)\), I reproduced:

| Check, \(h\le30\) | Count |
|---|---:|
| (F1) | 249,050 |
| (F2) | 1,843,489 |
| (F3), (F4) | 598 each |
| (F5) | 102 |
| Final nonempty stationary cases without overlaps | 699 |
| Uniform stationary cases satisfying \(q=e\) | 355 |
| Edge cases among these | 33 |
| Cases with earlier annihilation | 24 |
| Failures of the converse control to (F5) | 12 of 114 |

For the diagonal experiment with \(h\le24\) and shifts \(1,\ldots,6\), all reported trajectory counts and control failures also matched:

- Chosen diagonal: no increase in component count.
- No diagonal: 13 failures for shift \(1\), 57 for larger shifts.
- Opposite diagonal: 13 failures for shift \(1\), 91 for larger shifts.

The \(h\le46\) timing experiment reproduced all **822** X-types and the winding counts
\[
716,\ 80,\ 17,\ 6,\ 3
\]
for \(k=0,1,2,3,4\), respectively. Lemma 4(a) held in every tested occurrence. All 621 “near” occurrences satisfied the stated chain condition.

The chain experiment reproduced **316** relevant chains: 312 with next-source distance \(3\), three with distance \(11\), and one with distance \(13\). The latter four persisted to the experiment’s finite horizon; this is not evidence of infinite persistence.

### The two stated testing weaknesses

Both are **correctly reported** in line 125.

- **Exceptional diagonal branch:** none of the 53 tested cornerless diagonals is exceptional. The experiment therefore does not validate that branch. Its justification is the leaf argument in §2 above.
- **Left/right control:** replacing left endpoints by right endpoints produces no failures in this sample. Hence this control does not distinguish the two choices. The written proof nevertheless establishes the left-endpoint attachment required by the chosen diagonal.

The stronger sign-threshold formula matched all 32,582 tested X-types. Its converse negative assertion remains **conjectural**, as NOTE29 states.

## 7. Verification record and limitations

The working folder contains `verify29.cpp` and the independent step, star, fact, diagonal, timing, and chain logs. The computations completed successfully and the headline counts were checked against the logs.

The requested `nice` priority adjustment was denied by the environment; the invoked computation nevertheless completed. No permission workaround was used.

This was a nonblind review: the supplied proofs were read before the independent rederivations were completed. The numerical verifier was independently written from the game recurrence. No novelty claim or new literature search is made.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a working note in Japanese, NOTE29, written before [AMR-2026-063](../papers/subtraction-games-large-third-move-gcd/paper.md). The note is not included, and the line numbers refer to it. NOTE24 is the note of [ANS-607](ANS-607-codex-subtr-note24.md). Theorem 1 of NOTE29 is Theorem 1.2 of the paper, and the condition (★) is (∗) there. The theorem on the connectivity is Theorem 3.1. Lemma 3 is Lemma 5.1, with its cases (i), (ii), (iii), (iv) as (2), (4), (1), (3), and Lemma 4 (a) and (b) are Lemma 5.2; Lemma 4 (c) is not in the paper. The remark on what is missing for the condition is taken into account in Section 8. The programs and logs of the review are not included. The number of the report was added to the title; nothing else was changed. SHA-256 of the original report: `bbfa087efca63c0fd1fa6b87f8e18f749482efe0e305df6a9e0b475386937a84`.
