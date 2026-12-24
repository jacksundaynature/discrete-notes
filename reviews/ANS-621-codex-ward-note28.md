**ANS-621 — Referee report on NOTE28**

**Overall verdict: Theorems 1 and 2 are PROVED, with one minor omission in Theorem 2’s proof repaired below.** The omission concerns an arc that occupies an entire horizontal line. The finite-arc arguments, especially steps (1) and (3), are correct. Proposition 3 is also proved. All numerical totals requested in the review were independently reproduced.

References to NOTE28 mean `NOTE28.md`. References to NOTE27 mean `NOTE27.md`.

| Item | Verdict |
|---|---|
| Definition of connectedness, lines 11 and 25 | **PROVED**, with the precise interpretation below |
| Checkerboard lift and rule (W), lines 15–25 | **PROVED** |
| Local properties (V), (I), (V′), (A), lines 31–34 | **PROVED** |
| Step (1), line 40 | **GAP as written:** whole-line arcs are omitted; **repaired below** |
| Step (2), line 42 | **PROVED** |
| Step (3), lines 44–46 | **PROVED** |
| Component correspondence and lattice quotient, line 48 | **PROVED**, including odd lattice translations |
| Initial connectedness, lines 54–56 | **PROVED** |
| Reduction from Theorem 2 to Theorem 1, lines 58–61 | **PROVED** |
| Proposition 3, lines 65–66 | **PROVED** |
| NOTE27 Theorem 1(a) as a special case | **PROVED** |
| Computations, lines 72–76 | **NUMERICAL: independently reproduced** |

**1. Exact graph and checkerboard lift**

The finite graph has vertex set
\[
D(Y,Z)=Y\mathbin{\triangle}Z.
\]
It is an undirected graph with:

- every edge \(x\!-\!(x+a)\) whose endpoints belong to \(D\);
- an edge \(x\!-\!(x+r)\) when both endpoints belong to \(D\) and
  \[
  1_Y(x)\ne1_Y(x+r).
  \]

Thus only some vertical edges are excluded. The vertical condition is symmetric in \(Y,Z\): at both endpoints of \(D\), the indicators of \(Z\) are the complements of those of \(Y\).

Write \(f=1_Y\), and use the lift
\[
\pi(n,j)=x_0+nr+ja\pmod h.
\]
After checkerboard complementation, a permitted vertical edge joins equal values of \(S\). Since its endpoints also lie in the disagreement set, it joins two \(P\)-points or two \(M\)-points.

Horizontal neighbors of opposite disagreement types cannot occur. Such an edge would give a wall in \(S\) or \(R\) with the forbidden orientation. Consequently, the lifted graph is precisely the ordinary nearest-neighbor graph within \(P\) and within \(M\), with no edges between them.

For
\[
\Lambda=\{(n,j):nr+ja\equiv0\pmod h\},
\]
components of the finite graph correspond to \(\Lambda\)-orbits of lifted components. An odd element of \(\Lambda\) exchanges \(P\) and \(M\), but preserves the unlabeled disagreement graph. This is why the quotient must use components of \(P\cup M\), allowing that exchange.

Rule (W), lines 21–23, follows directly from
\[
1_{\Psi_r(Y)}(x)
=(1-f(x-r))
\bigl(f(x)\lor(f(x-r-a)\land f(x-r+a))\bigr).
\]
After checkerboard complementation, a lower vertex without an incident wall copies its lower value; a vertex incident with a lower wall copies its current value. Both parity cases give the stated rule.

**2. Theorem 2: local properties and step (1)**

The properties in lines 31–34 are correct.

For (V), both possible values selected by (W) agree at the two vertically adjacent \(P\)-points.

For (I), the three consecutive \(P\)-points have no intervening wall in either field. Their middle value therefore propagates upward.

For (V′), consider either field separately. At the neighboring lower vertex, either its value already agrees with the upper \(P\)-value, or the intervening edge is a wall, forcing (W) to choose that upper value. This gives the asserted neighboring \(P'\)-point.

For (A), a neighbor outside a \(P\)-arc cannot be an \(M\)-point. Its pair of field values is therefore either \((0,0)\) or \((1,1)\). Exactly one field has a wall across the endpoint. Wall orientation determines the stated parity.

For step (1), the argument for finite arcs is valid:

- A singleton contributes at most two vertically adjacent points.
- For a two-point arc, a nonempty \(T_2\) forces both row-\(n\) points into \(P'\), by (V′); a nonempty \(T_3\) does so directly. These points connect any nonempty \(T_1\).
- For an arc of length at least three, (I) supplies the connected interior of \(T_1\). Interior \(T_2\)-points attach vertically; endpoint \(T_2\)-points attach through the neighbor supplied by (V′). Every \(T_3\)-pair includes an interior position and attaches there.

There is one omitted case in line 40: **\(J\) can be an entire horizontal line.** For example, complementary alternating rows produce such arcs in the checkerboard lift.

The repair is immediate. If \(J=\mathbb Z\) in row \(n\), then (I) places every \((n+1,j)\) in \(T_1(J)\). These points form one connected line. Every \(T_2\)- or \(T_3\)-point lies directly below this line and attaches vertically.

These cases exhaust the possibilities. The lifted fields are horizontally periodic, with period \(2h/\gcd(a,h)\), so a proper arc cannot be half-infinite.

Thus **step (1) is proved after this addition**.

**3. Theorem 2: steps (2), (3), and the component count**

Step (2), line 42, is correct. If vertically adjacent old arcs \(I,J\) belong to the same component, their joining vertex belongs to both \(T_1(I)\) and \(T_2(J)\). Therefore their nonempty images lie in the same new component.

For step (3), take
\[
z=(n,j)\in P'.
\]

If \((n-1,j)\in P\), then \(z\in T_1(I)\) for its lower arc \(I\).

The lower pair \((S,R)=(0,1)\) is impossible: producing the upper pair \((1,0)\) would require incident walls in both fields, but their orientations require opposite parities at the same lower vertex.

It remains to consider equal lower values. The case \((1,1)\) follows from \((0,0)\) by exchanging the fields and complementing both, together with the corresponding parity exchange.

Suppose therefore that the lower pair is \((0,0)\). Because \(S'(n,j)=1\), there is an \(S\)-wall from \(j\) to a neighbor \(k=j\pm1\). Rule (W) and nonoverlap give
\[
S(n,j)=S(n,k)=S(n-1,k)=S'(n,k)=1.
\]

There are two cases.

- If \(R(n-1,k)=0\), the lower vertex at \(k\) belongs to \(P\). Its parity, fixed by the \(S\)-wall, prevents any incident \(R\)-wall. Hence
  \[
  R'(n,k)=0.
  \]
  Thus \((n,k)\in T_1(I)\), and this point is horizontally adjacent to \(z\).

- If \(R(n-1,k)=1\), the lower edge is a wall of both fields. Since \(R(n,j)=0\), nonoverlap gives \(R(n,k)=0\). The two upper vertices consequently belong to one old \(P\)-arc, and \(z\in T_3(J)\).

Therefore every \(P'\)-component meets some \(T(J)\), as claimed.

Together, steps (1)–(3) give a surjection from the old components with nonempty image onto the new components. The construction is translation-equivariant. Odd lattice translations exchange the \(P\)- and \(M\)-constructions, so it remains equivariant on their union. Passing to lattice orbits proves
\[
\kappa(\Psi_r(Y),\Psi_r(Z))\le\kappa(Y,Z).
\]

No unresolved gap remains in Theorem 2.

**4. Why adding every vertical edge fails**

The exclusion of opposite checkerboard disagreement types is essential to this argument. Adding every vertical edge can merge old components that separate after one update.

The independently reproduced first counterexample is
\[
h=8,\qquad a=1,\qquad r=2,
\]
\[
Y=\{0,4\},\qquad Z=\{1,3,5,7\}.
\]
Both rows are admissible, and
\[
\Psi_r(Y)=\{0,4\},\qquad
\Psi_r(Z)=\{0,2,4,6\}.
\]

With all vertical edges, the old disagreement set
\[
\{0,1,3,4,5,7\}
\]
is connected, whereas the new disagreement set \(\{2,6\}\) has two components.

With the specified vertical condition, the old graph already has two components, and the count remains two.

**5. Initial connectedness**

Lines 54–56 are correct. Put
\[
E(x)=1_{Y_0}(x+1)-1_{Y_0}(x).
\]
Independence gives
\[
E(x)+E(x+a)=1_{K_0}(x)-1_{K_0}(x+1). \tag{*}
\]

The right side is nonzero at exactly two positions. Their difference is \(\delta\), and
\[
d=\gcd(a,b)\mid\delta,
\]
so both positions belong to one \(a\)-cycle \(C^*\).

On any other \(a\)-cycle, equation (*) makes the support of \(E\) either empty or the whole cycle. That cycle contains an initial kink \(x\) with \(x+1\) also a kink, giving \(E(x)=0\). Its support is therefore empty.

On \(C^*\), equation (*) preserves support status except at the two exceptional edges, where exactly one endpoint has nonzero \(E\). Hence the support is one nonempty proper arc in the \(a\)-cycle.

It is already connected using horizontal edges alone. Thus
\[
\kappa(D_0)=1.
\]
Theorem 2 then gives \(\kappa(D_t)\le1\) throughout the inner trajectory.

**6. Reduction to Theorem 1**

Let \(Y\) be the stationary, game-generated row, with nonempty kink set and uniform sign \(s\). Write
\[
e=\gcd(h,r+sa).
\]

Stationary kink transport permutes \(K\) by translation through \(r+sa\), so \(K+e=K\). Every \(a\)-cycle contains a kink by NOTE24. Alternation between kinks reconstructs \(Y\) uniquely, so \(Y+e=Y\), and therefore
\[
q\mid e.
\]

Also,
\[
\gcd(a,e)=1,
\]
because a common divisor would divide \(a,b,r\).

Project the final disagreement graph modulo \(e\). Its horizontal edges have displacement \(a\), while its vertical edges have displacement
\[
r\equiv-sa\pmod e.
\]
Thus every projected edge is an edge of the single \(a\)-cycle modulo \(e\). Since the final disagreement graph has at most one component, its projected support \(\overline D\) is empty, the whole cycle, or a proper arc.

The first two cases are impossible:

- If \(\overline D\) is empty, \(Y\) is invariant under translation by \(1\), hence constant, contradicting admissibility.
- If \(\overline D\) is the whole cycle, consecutive values of \(E\) are nonzero and have opposite signs by independence. Equation (*) then makes \(K\) invariant under translation by \(1\), hence empty or full. Both possibilities are excluded.

Therefore \(\overline D\) is a nonempty proper arc. Translation by \(q\) preserves it. A nonempty proper arc has trivial translation stabilizer, and \(a\) generates \(\mathbb Z/e\mathbb Z\), so
\[
e\mid q.
\]
Together with \(q\mid e\), this proves
\[
\boxed{q=\gcd(h,r+sa)}.
\]

The stronger assertion in line 59 also follows: equation (*) has nonzero right side at exactly the two boundary edges of \(\overline D\). Hence \(K\bmod e\) has exactly one start and one end in ordinary residue order—it is a nonempty proper interval.

This proof uses no preservation of kink labels or kink count. Earlier annihilations therefore cause no difficulty.

For sufficiently large \(c\), NOTE24 gives \(p=q\). When \(s=+1\),
\[
q=\gcd(h,a+c);
\]
when \(s=-1\),
\[
q=\gcd(h,b+c).
\]
The gcd of all pair sums divisible by \(q\) is consequently \(q\). This proves the stated part of the conjecture.

**7. Proposition 3 and NOTE27**

**Proposition 3 is proved.** The nonempty final disagreement lift is preserved by
\[
\Lambda'=\{(n,j):nr+ja\equiv0\pmod q\}.
\]
Since its finite quotient is connected, \(\Lambda\) acts transitively on its lifted components.

Choose a bounded component \(C\). For every \(\lambda'\in\Lambda'\), there is \(\lambda\in\Lambda\) such that
\[
\lambda'C=\lambda C.
\]
Thus \(\lambda'-\lambda\) stabilizes a nonempty bounded set by translation, which forces \(\lambda'=\lambda\). Hence \(\Lambda'=\Lambda\). Their indices are respectively \(q\) and \(h\), so \(q=h\).

**NOTE27 Theorem 1(a) is indeed a special case.** It assumes the same inner-residue, stationary, uniform-sign setting, and additionally assumes
\[
|K_T|=\delta.
\]
Since \(\delta\ge1\), its final kink set is nonempty. NOTE28 removes only the no-annihilation restriction. This comparison concerns part (a), not NOTE27’s mixed-sign part (b).

**8. Independent numerical verification**

I wrote separate checkers from the row-map definition and the ordinary win/loss recurrence. They import no author code. This was a nonblind review.

All **19 manifest entries** matched their recorded SHA-256 values.

| Experiment | Independent result |
|---|---:|
| Admissible rows, \(a=1,\ 3\le h\le14,\ 1\le r<h\) | 4,576 |
| Unordered distinct row pairs in that range | 226,516 |
| Failures of (W) | 0 |
| Failures of (A), (V), (V′), (I), or component monotonicity | 0 |
| Images failing independence or nonoverlap | 0 |
| Unconditional-copy control failures | 4,480 |
| `pair2.py` range: \(h\le15,\ 2\le r\le h-2\), excluding three consecutive kinks | 285,080 pairs |
| Component increases with specified edges | 0 |
| Component increases with all vertical edges | 22,878 |

The restriction \(2\le r\le h-2\) is the actual loop range in `pair2.py`, lines 24–28. Including the two endpoint residues gives **295,526** restricted pairs, also without a component-monotonicity counterexample. The header of `steps.py` says \(r=2,\ldots,h-2\), but its actual loop, correctly matching NOTE28’s count, uses \(r=1,\ldots,h-1\).

For the direct game computation I used exactly
\[
T=\min(h+8,40),\qquad c=(T+4)h+r,
\]
and read rows from the win/loss recurrence through lap \(T\).

| Direct-game check, \(h\le32\) | Independent result |
|---|---:|
| Inner triples with \(\gcd(a,b)=1\) | 2,584 |
| Inner triples with \(\gcd(a,b)>1\) | 480 |
| Inner triples connected at every computed lap | 3,064 |
| Inner uniform stationary cases | 370 |
| Of these, with earlier annihilation | 6 |
| Failures of \(q=e\) or the interval property | 0 |
| Edge-residue triples | 926 |
| Edge triples reaching two components | 55 |
| Edge uniform stationary cases | 35: 15 without annihilation, 20 with annihilation |
| Failures of \(q=e\) in those 35 cases | 0 |

The six inner uniform cases with annihilation are
\[
(8,17,12),\ (8,17,13),\
(5,21,8),\ (5,21,18),\
(9,19,12),\ (9,19,16).
\]

The additional row-map experiments also matched:

- For \(h\le90\), the experiment found **332 uniform** and **859 mixed** stationary cases with annihilation. All satisfied the respective identities \(q=e\) and \(q=h\).
- For \(h\le34\), the **277** coprime mixed stationary cases split into 19 with annihilation and 258 without. A bounded lift for \(u=1\) occurred in **2** and **248**, respectively, giving the reported **250** cases. Allowing other shifts added no cases.

The larger orbit experiment used a \(4h\)-step horizon. These are finite computations, not a general stabilization-time bound.

Verification sources and outputs are available in `verify_note28.py`, `verify_local.py`, `verify_games.cpp`, `independent_pairs.json`, `independent_local.json`, and `independent_games.log`.

The environment denied the requested `nice` priority adjustment; the invoked command nevertheless completed. No Lean run was needed. No novelty claim or new literature search is made in this review.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a working note in Japanese, NOTE28, written before [AMR-2026-063](../papers/subtraction-games-large-third-move-gcd/paper.md). The note is not included, and the line numbers refer to it. NOTE24 is the note of [ANS-607](ANS-607-codex-subtr-note24.md), and NOTE27 is the one of [ANS-618](ANS-618-codex-ward-note27.md). Theorem 1 of NOTE28 is Theorem 1.2 of the paper for the residues between δ and a + b − δ only. Theorem 2 corresponds to Theorem 3.1, which is about the rows of the game and covers all residues under the condition (∗). Proposition 3 is remark (b) at the end of Section 7. The case that the report supplies, an arc that is a whole line, is in Step 1 of the proof of Theorem 3.1. The programs and logs of the review are not included. The number in the title was replaced, the names of internal folders were removed, and links to local files were replaced by the names of the files; nothing else was changed. SHA-256 of the original report: `556b64390b93303f01d6a25b1c96cf9c46b07287d9641545bd0d3d6314af5bac`.
