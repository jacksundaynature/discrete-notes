**ANS-601 — Referee report on frozen NOTE22 and the cited results of NOTE21**

**Overall verdict:** The principal claims are **PROVED**, with the finite-horizon interpretation of Theorem 4 made explicit below. Formula (1), Theorem 1(i), and the second half of Lemma 4 are correct. Theorem 5 proves its stated conditional divisibilities. Corollary 6 needs an additional argument if “determines the types” means determining the complete set of applicable letters; that gap is repaired below. Conjecture (E) remains unproved and is not used in these conditional results.

Line references refer to the supplied frozen files.

| Item | Verdict |
|---|---|
| NOTE21, Lemma 2, lines 14–15 | **PROVED** |
| NOTE21, Lemma 3 and Corollary 4, lines 26–29 | **PROVED** |
| NOTE22, Lemma 1 and Theorem 1(i)–(iv), lines 10–26 | **PROVED** |
| Lemmas 2–3, lines 28–36 | **PROVED** |
| Lemma 4, including its second half, lines 38–43 | **PROVED** |
| Lemma 5 and Theorem 2, lines 45–49 | **PROVED** |
| Corollary 3 and Lemma 6, lines 53–58 | **PROVED** |
| Theorem 4(A), including formula (1), lines 65–69 | **PROVED**, with the finite-horizon clarification below |
| Theorem 4(B), lines 70–72 | **PROVED**, with the convergence argument expanded below |
| Theorem 4(H), lines 63–64 | **PROVED** |
| Theorem 5, lines 74–80 | **PROVED** for the stated conditional divisibilities |
| Corollary 6, line 82 | **GAP** for complete type determination; **repaired below** |
| Conjecture (E), line 97 | **UNPROVED; correctly separated and unused** |

**1. Theorem 1 — PROVED**

The persistence lemma is correct: if \(z(n)=1\), then the positions \(n+a,n+b\) are winning, and the remaining option of \(n+h\) is \(n+h-c\).

The delicate part of Theorem 1(i), lines 22–23, correctly excludes a residue changing twice.

Suppose \(x\notin Y_t\), and its first new losing position in round \(t+1\) is \(n\). If the incoming value
\[
\phi(n)=z(n-c)
\]
subsequently changed from \(0\) to \(1\), then \(x\notin F_{t-1}\) and \(x\in F_t\). Theorem 1(iii) supplies a neighbor \(y=x\pm a\) in \(Y_t\).

The corresponding predecessor \(n-a\) or \(n-b\) lies in the interval beginning at \((t+1)c-h\). Its value is zero because \(z(n)=1\). Thus this neighbor has already changed from its initial value \(1\) to \(0\). By the preceding case of the induction, its incoming value must have changed to \(1\), so \(y\in F_t\). This contradicts independence of \(F_t\), since \(x,y\) are adjacent.

Consequently, once this residue becomes \(1\), its incoming value remains zero and persistence keeps it \(1\). A residue initially in \(Y_t\) can only stay \(1\), or change once from \(1\) to \(0\). This proves (i).

For (ii), the incoming values are constant by
\[
N_0=(t+1)c+th.
\]
Taking \(n\ge N_0+h\) ensures that both short-move predecessors lie at least at \(N_0\). Persistence then rules out both possible disagreements between \(z(n)\) and \(z(n+h)\). This gives precisely the claimed settling threshold.

Parts (iii) and (iv) follow as written. The bound on \(c\) supplies enough equal terminal rows to replace both short predecessors by their residue values. The argument uses no special form of \(b\), and no restriction on \(r\).

**2. Lemmas 2–5 and rule (R) — PROVED**

Lemma 2 is correct. Every component of \(\Gamma\) has at least three vertices: \(a<b\) excludes \(2a\equiv0\pmod h\). If a component missed \(Y_t\), maximality in Theorem 1(iii) would put its entire vertex set into the independent set \(F_{t-1}\), which is impossible. Translation permutes these components, so \(F_t\) meets each component too.

For Lemma 3, disjointness of \(K_t\) and \(V_t\) makes \(Y_t\) alternate along every free component having at least two vertices. Its surviving vertices are retained by Theorem 1(iv), and they already form a maximal independent set on that component. Singleton components are forced into \(Y_{t+1}\). This proves the stated formula for \(\Psi_r\).

The second half of Lemma 4 deserves the following explicit verification. Write
\[
x=w\oplus s(w),\qquad x-r=v\oplus s(v),
\qquad v,w\in V_t.
\]

If the signs agree, then \(w-r=v\), contradicting \(K_t\cap V_t=\varnothing\).

If \(s(v)=+1\), \(s(w)=-1\), then
\[
w-r=v\oplus2\in K_t.
\]
Since \(v\in Y_t\), this implies \(v\oplus1\in K_t\), hence \(w\ominus1\in V_t\). The three free vertices
\[
w\ominus1,\quad w,\quad w\oplus1
\]
alternate in \(Y_t\). Because \(w\oplus1\in Y_t\), Lemma 3 retains \(w\ominus1=x\) in \(Y_{t+1}\), contradicting \(x\in K_{t+1}\).

For the reverse signs, \(s(v)=-1\), \(s(w)=+1\), one obtains
\[
w-r=v\ominus2\in K_t.
\]
Now \(v\ominus1\in K_t\), so \(w\oplus1\in V_t\). Alternation along
\[
w,\quad w\oplus1,\quad w\oplus2
\]
retains \(w\oplus2=x\oplus1\) in \(Y_{t+1}\), again contradicting \(x\in K_{t+1}\).

Thus both opposite-sign cases work. In particular, line 43 gives a contradiction through the **second endpoint** of the proposed kink.

The initial kink intervals in Lemma 5 are correct:
\[
K_0=
\begin{cases}
[(2N-1)a,(2N-1)a+\delta),&\sigma=+1,\\
[(2N-2)a-\delta,(2N-2)a),&\sigma=-1.
\end{cases}
\]
A cyclic interval of length \(\delta<h/2\) is disjoint from its \(r\)-translate exactly when
\[
\delta\le r\le h-\delta.
\]
This proves Theorem 2 by induction. The endpoints \(r=\delta,h-\delta\) are included correctly.

**3. NOTE21 and the reflection — PROVED**

For NOTE21, Lemma 2, reflection preserves adjacency because
\[
\iota(x\pm a)=\iota(x)\mp a.
\]

For \(\sigma=+1\), it sends the losing block indexed by \(k\) to the block indexed by \(N-1-k\).

For \(\sigma=-1\), it pairs the complete blocks by \(k\mapsto N-2-k\) and preserves the final truncated block. In integer endpoints, that block is
\[
[2(N-1)a,(2N-1)a-\delta-1],
\]
and its reflected endpoints are the same.

The intertwining identity in NOTE21, Lemma 3,
\[
\Psi_{-r}(\iota Y)=\iota\Psi_r(Y),
\]
follows directly from
\[
\iota(Y+r)=\iota(Y)-r
\]
and the symmetric use of the two neighbors. Corollary 4 is therefore a valid induction.

There is a change of window convention between the notes: NOTE21 uses the penultimate row, whereas NOTE22 uses the ultimate row. This causes no problem. Under Theorem 1’s bound, these terminal rows agree by residue, and NOTE21’s settledness condition holds. Thus the invocation in NOTE22, Corollary 3, is justified.

Lemma 6 is also correct. Uniform positive signs exclude free components with three or more vertices, and select the first vertex of each remaining component:
\[
Y_{t+1}=F_t+a.
\]
The kink inclusion proves persistence of the positive signs. The negative case is its reflection. If \(K_t=\varnothing\), both translation formulas hold.

**4. Theorem 4: timing formulas and convergence — PROVED**

The phrase at line 60 concerning all rounds “where Theorem 1 applies” should be given an explicit finite interpretation. For a fixed \(c\), Theorem 1 does not provide settledness for arbitrarily large \(t\).

A sufficient formulation is:

> Set \(T=s+2h+10\). Assume the stated row translation for \(s\le t<T\), and take \(c\ge(T+4)h\). Then the corresponding period conclusion follows.

This deliberately loose bound depends only on \(a,b,s\). It permits all timing calculations and the final period certificate before the available settledness bound expires. Subsequent periodicity follows from the recurrence, rather than further applications of Theorem 1.

**Formula (1), line 67: correct.** Put
\[
A_t=Y_t\setminus Y_{t-1}.
\]
Under translation by \(a+r\), these gain sets translate by the same amount. A disappearing vertex \(x\in Y_t\cap F_t\) switches off at time
\[
\alpha_t(x-r),
\]
because \(x-r\in A_t\).

For a new vertex \(x=y+a+r\), the two possible blocking neighbors therefore give the thresholds
\[
\alpha_t(y)+a,\qquad \alpha_t(y+2a)+b,
\]
with exactly the conditions stated in (1).

The incoming \(c\)-option supplies no additional maximum term. When it starts at \(1\), put \(u=x-r\in Y_{t-1}\). The row translation forces \(x+a\in Y_t\); this neighboring vertex disappears at time \(\alpha_t(u+a)\). The gain at \(u+a\) could occur only after \(u\) disappeared, with a positive short-move delay. Hence this neighbor constraint already dominates the time when the incoming option clears.

At least one displayed term is present. If the incoming option initially forbids \(x\), the preceding argument supplies a neighbor; otherwise Theorem 1(iii) supplies one. No empty maximum is required.

All included thresholds have the required residue modulo \(h\), so no rounding term is missing.

**Convergence in (A), line 68: correct.** Identify the translating gain sets with a fixed set and normalize by
\[
f_t(y)=\alpha_t(y_t)-ta.
\]
The recurrence becomes
\[
f_{t+1}(y)=
\max\bigl\{
f_t(y)\ \text{when allowed},\
f_t(y+2a)+(b-a)\ \text{when allowed}
\bigr\}.
\]
The graph and its conditions are fixed.

A directed cycle of the non-self arrows would force an entire alternating half of a component of \(\Gamma\) into \(Y_t\). Independence then excludes the other half, leaving that component without a kink. The hypothesis on \(K_s\) excludes this. Thus the non-self arrows form chains ending at vertices with a zero-weight self-loop.

Backward induction along these chains proves finite stabilization. A loose bound of \(h\) updates suffices, independently of the initial timing values.

**Convergence in (B), line 72: correct.** Normalizing by \(tb\) gives the same construction with non-self arrow weight
\[
a-b<0.
\]
Here directed cycles may occur, but every vertex on such a cycle has a zero-weight self-loop.

Expanding an iterate as a maximum over walks makes convergence precise. Removing a traversal of a negative-weight cycle improves the walk’s weight; its length can be restored by waiting at a zero-weight self-loop. Consequently, for sufficiently long walks, the maximum is over finitely many simple paths with zero-weight waiting. The maximum becomes independent of the iteration number. Again, \(h\) updates suffice as a loose bound.

**Conversion to a genuine period, line 69: correct.** After stabilization, gain times shift by \(a\) in case (A), or by \(b\) in case (B). Loss times inherit the same shift one round later. Together with the row translations, this proves
\[
z(n+c+a)=z(n)
\quad\text{or}\quad
z(n+c+b)=z(n)
\]
on \(c\) consecutive positions. The boundary comparison uses the unchanged initial short segment of the next round, as described in the note.

Agreement on \(c\) consecutive positions propagates indefinitely because the largest recurrence lag is \(c\).

For (H), the constant-by-residue block has length \(c+h\), and hence supplies \(c\) consecutive comparisons \(z(n+h)=z(n)\). This is sufficient for the same propagation argument.

These arguments establish outcome periods. The passage to Grundy periods uses Low’s Theorem 1.1, whose stated hypotheses cover these ordinary three-move games. [Low, Theorem 1.1](https://arxiv.org/html/2612.36820v1)

**5. Theorem 5, complete types, and Conjecture (E)**

Theorem 5’s stated implications are **PROVED**. Reflection changes the sign of a translation:
\[
-(a+r)\equiv b+(h-r)\pmod h,
\]
and exchanges the kink signs. It also permutes the components of \(\Gamma\), preserving the condition that every component contains a kink.

The resulting conditional table is correct:

| Orbit condition | Game with residue \(r\) | Game with residue \(h-r\) |
|---|---|---|
| Fixed point | \(p\mid h\) | \(p'\mid h\) |
| All positive signs; every component has a kink | \(p\mid a+c\) | \(p'\mid b+c'\) |
| All negative signs; every component has a kink | \(p\mid b+c\) | \(p'\mid a+c'\) |
| Empty kink set | \(p\mid b+c\) | \(p'\mid b+c'\) |

The component condition in the positive case is essential.

**Numerical counterexample to omitting that condition.** For
\[
a=6,\quad b=22,\quad h=28,\quad \delta=4,
\]
take
\[
c=2533=90h+13,\qquad c'=2535=90h+15.
\]
Both residues are inner. Their kink sets become empty at round \(7\), and both row translations then hold. Independent mex computation gives
\[
p=2555=b+c,\qquad p'=2557=b+c'.
\]
Both games have type **B only**. Their triples are primitive, so \(\gcd(a,b,c)=1\) alone does not guarantee an A/B swap.

**Corollary 6, line 82: repair for complete type determination.** The phrase “the types … are determined” requires more than the sufficient divisibilities of Theorem 5. The following argument completes it.

First, in the certified periodic tail there is a settled interval supplying at least \(h\) consecutive comparisons \(z(n+h)=z(n)\). If the least outcome period satisfies \(p\le h\), these comparisons cover all residues modulo \(p\). Thus \(h\) preserves the period word, and
\[
p\mid h.
\]
The autonomous row orbit must then reach a fixed point.

Therefore, if the orbit does **not** reach a fixed point, \(p>h\). It cannot divide both \(a+c\) and \(b+c\), because that would imply
\[
p\mid b-a<h.
\]
Thus a nonfixed orbit covered by Theorem 5 has exactly its asserted outer type: A only or B only.

If the orbit reaches a fixed point \(Y\), compute
\[
d=\min\{k\ge1:Y+k=Y\}.
\]
Then \(d\mid h\) is the least outcome period, hence the least Grundy period. Its complete type set is
\[
\{H\}
\cup\{A:d\mid a+r\}
\cup\{B:d\mid b+r\}.
\]
Reflection preserves \(d\) and exchanges the two additional divisibility tests.

This repairs complete type determination without assuming Ward’s gcd formula. In particular, it does not assert \(p=a+c\) or \(p=b+c\) in a nonfixed outer case.

The coordinate identity in the second sentence of Corollary 6 is correct:
\[
h-(2Ia+z)=2(N-I)a+(\delta-z)
\]
for \(\sigma=+1\).

**Conjecture (E) is unused.** Theorems 2–4 do not invoke eventual arrival at an endpoint. Theorem 5 and Corollary 6 explicitly assume such arrival. Neither finite-state repetition nor the numerical endpoint observations are substituted for a proof of (E). Consequently, the unconditional conclusion for every inner residue remains open.

**6. Independent numerical verification**

I wrote `check.cpp` and `witnesses.py` in the designated working folder. They import no supplied programs.

| Check | Range | Result |
|---|---|---|
| Abstract kink and uniform-sign assertions | Every independent \(Y\), \(3\le h\le16\), \(1\le a<h/2\), every \(r\), subject to \(K(Y)\cap(K(Y)+r)=\varnothing\) | **69,652 cases; all pass** |
| Theorem 1(i)–(iv) | \(1\le a\le10\), \(a<b\le35\), every \(0\le r<h\); \(c=16h+r\); rounds \(0,\ldots,12\) | **7,620 games, 99,060 rounds; all pass** |
| Timing formulas when the requisite consecutive row translations hold | Same direct-computation range | **47,721 A-direction and 37,940 B-direction rounds; all pass**, including rounds with no gains |
| Initial kink intervals, reflection, actual rows versus \(\Psi_r\), and endpoint period predictions | \(2\le a\le9\), \(1\le\delta<a\), \(2\le N\le4\), both signs, \(h\le55\), every inner \(r\) | **4,923 games; all pass** |
| Candidate outcome-period certificates in the preceding family | \(R=e+2h+10\), where \(e\) is the first detected endpoint; \(c=(R+4)h+r\) | **5,616 candidate periods certified** |

Each candidate-period certificate checks equality over the full maximum lag \(c\), so it certifies an infinite periodic tail for the tested game.

The separate mex checker also certified these least Grundy periods:

| Moves | Least period | Complete type set |
|---|---:|---|
| \(\{6,22,2533\}\) | 2555 | B |
| \(\{6,22,2535\}\) | 2557 | B |
| \(\{3,11,1264\}\) | 7 | HA |
| \(\{3,11,1270\}\) | 7 | HB |
| \(\{3,11,1267\}\) | 2 | HAB |

These examples also illustrate why type letters must be treated as potentially overlapping.

The frozen NOTE22 manifest’s **12 files matched their recorded SHA-256 hashes**. I inspected the supplied checking programs and logs after writing the independent checker; I did not reproduce their full original numerical counts.

The requested priority adjustment was denied with `setpriority: Operation not permitted`; the launched computation nevertheless completed successfully. No elevated retry was made. No Lean process was run.

**7. Verified literature and scope of the symmetry claim**

The literature checks were made during this review on **2026-12-24**, completed by **22:09:37 JST**.

Ward’s Conjecture 1, Case II, asserts both pair-sum divisibility for \(c\ne a+b\) and the stronger gcd characterization. It does not itself establish the residue-reflection theorem under review. Even with (E), NOTE22 would establish the divisibility clause only in its stated large-\(c\), inner-residue domain. [Ward, Conjecture 1](https://arxiv.org/pdf/1606.04029)

A related proved symmetry appears in Low’s Lemma 6.1: the outcome recurrence on an eventual period circle can be read in reverse, using losing successors. Low attributes the cyclic argument to Manabe’s Lemma 48. This concerns a fixed game’s periodic tail; it does not by itself identify the games with residues \(r\) and \(h-r\). [Low, Lemma 6.1](https://arxiv.org/html/2612.36820v1)

Manabe’s classification determines pure periodicity and the least periods in those cases. It explicitly leaves general positive-preperiod eventual periods undetermined. It therefore does not supply the full transient-orbit symmetry needed here. [Manabe, scope and main result](https://arxiv.org/html/2609.05358v3)

I searched combinations of “subtraction games” with “Ward symmetry,” “reflection periods,” “residue symmetry,” “kink/kinks,” “inertia,” and “last row.” I did not verify an earlier theorem giving NOTE22’s complete inner-residue orbit conjugacy. The attempted access to the cited AIM2024 repository and summary source failed through the browsing tool; their contents were not independently verified here. No novelty claim is made.

**Review limitation.** This was not a blind review: I read the supplied proofs before completing the independent derivations. The numerical checkers were written independently from the game definition. Low’s theorem is an external dependency; I verified its statement and applicability, rather than conducting a complete referee review of that paper.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a working note in Japanese, NOTE22, and about results of an earlier one, NOTE21, both written before [AMR-2026-061](../papers/subtraction-games-large-third-move/paper.md). The notes are not included, and the line numbers refer to them. Of NOTE22, Theorem 1 is Proposition 2.2 of the paper, Lemmas 1 and 2 are Lemmas 2.1 and 2.3, and Theorem 4 is Proposition 5.1, where the finite number of laps is now stated. The results on the reflection of the residues, among them Theorem 5 and Corollary 6 with the gap that the report repairs, are not in the paper. The programs of the review are not included. The number in the title was replaced; nothing else was changed. SHA-256 of the original report: `be923b3f5ea6a5bd420941556279f64e299e9fa3e8ad617b70e85a3fc7a2800d`.
